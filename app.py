import os
from functools import wraps

import psycopg2
from dotenv import load_dotenv
from flask import Flask, flash, g, redirect, render_template, request, session, url_for
from psycopg2.extras import RealDictCursor
from werkzeug.security import check_password_hash, generate_password_hash

load_dotenv()

app = Flask(__name__)
app.config["SECRET_KEY"] = os.getenv("SECRET_KEY", "dev-only-change-me")
app.config["DATABASE_URL"] = os.getenv(
    "DATABASE_URL", "postgresql://postgres:postgres@localhost:5432/movie_tracker"
)


def get_db():
    if "db" not in g:
        g.db = psycopg2.connect(app.config["DATABASE_URL"], cursor_factory=RealDictCursor)
    return g.db


@app.teardown_appcontext
def close_db(_error=None):
    db = g.pop("db", None)
    if db is not None:
        db.close()


def query(sql, params=(), one=False):
    with get_db().cursor() as cur:
        cur.execute(sql, params)
        rows = cur.fetchall()
    return (rows[0] if rows else None) if one else rows


def execute(sql, params=()):
    db = get_db()
    try:
        with db.cursor() as cur:
            cur.execute(sql, params)
        db.commit()
    except Exception:
        db.rollback()
        raise


def login_required(view):
    @wraps(view)
    def wrapped(**kwargs):
        if "user_id" not in session:
            flash("Please log in first.", "warning")
            return redirect(url_for("login"))
        return view(**kwargs)

    return wrapped


@app.context_processor
def inject_user():
    return {"current_user": session.get("username")}


@app.route("/")
def index():
    q = request.args.get("q", "").strip()
    media_type = request.args.get("type", "").strip()
    sql = """
        SELECT m.m_id, m.m_title, m.m_type, m.m_director, m.m_year,
               m.m_description, ROUND(AVG(r.r_rating), 2) AS average_rating,
               COUNT(r.r_id) AS review_count
        FROM media m
        LEFT JOIN review r ON r.m_id = m.m_id
        WHERE (%s = '' OR m.m_title ILIKE %s)
          AND (%s = '' OR m.m_type = %s)
        GROUP BY m.m_id
        ORDER BY m.m_title
    """
    items = query(sql, (q, f"%{q}%", media_type, media_type))
    return render_template("index.html", media=items, q=q, media_type=media_type)


@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        username = request.form["username"].strip()
        email = request.form["email"].strip().lower()
        password = request.form["password"]
        if not username or not email or not password:
            flash("All fields are required.", "danger")
        elif query(
            "SELECT u_id FROM users WHERE u_username = %s OR u_email = %s",
            (username, email), one=True,
        ):
            flash("That username or email is already registered.", "danger")
        else:
            execute(
                "INSERT INTO users (u_username, u_email, u_password) VALUES (%s, %s, %s)",
                (username, email, generate_password_hash(password)),
            )
            flash("Account created. You can now log in.", "success")
            return redirect(url_for("login"))
    return render_template("register.html")


@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        user = query(
            "SELECT * FROM users WHERE u_username = %s",
            (request.form["username"].strip(),), one=True,
        )
        if user and check_password_hash(user["u_password"], request.form["password"]):
            session.clear()
            session["user_id"] = user["u_id"]
            session["username"] = user["u_username"]
            flash("Welcome back!", "success")
            return redirect(url_for("index"))
        flash("Invalid username or password.", "danger")
    return render_template("login.html")


@app.post("/logout")
def logout():
    session.clear()
    flash("You have been logged out.", "info")
    return redirect(url_for("index"))


@app.route("/media/<int:media_id>")
def media_detail(media_id):
    item = query("""
        SELECT m.*, ROUND(AVG(r.r_rating), 2) AS average_rating,
               COUNT(r.r_id) AS review_count
        FROM media m LEFT JOIN review r ON r.m_id = m.m_id
        WHERE m.m_id = %s GROUP BY m.m_id
    """, (media_id,), one=True)
    if not item:
        return ("Media not found", 404)
    reviews = query("""
        SELECT r.*, u.u_username FROM review r
        JOIN users u ON u.u_id = r.u_id
        WHERE r.m_id = %s ORDER BY r.r_review_date DESC, r.r_id DESC
    """, (media_id,))
    lists = []
    my_review = None
    if session.get("user_id"):
        lists = query(
            "SELECT DISTINCT wl_list_title FROM watchlist WHERE u_id = %s ORDER BY wl_list_title",
            (session["user_id"],),
        )
        my_review = query(
            "SELECT * FROM review WHERE u_id = %s AND m_id = %s",
            (session["user_id"], media_id), one=True,
        )
    return render_template("media_detail.html", item=item, reviews=reviews,
                           lists=lists, my_review=my_review)


@app.post("/media/<int:media_id>/watchlist")
@login_required
def add_to_watchlist(media_id):
    title = request.form["list_title"].strip()
    status = request.form["status"]
    if not title or status not in {"Planning", "Watching", "Completed"}:
        flash("Enter a list name and valid status.", "danger")
    elif query("SELECT wl_id FROM watchlist WHERE u_id = %s AND m_id = %s AND wl_list_title = %s",
               (session["user_id"], media_id, title), one=True):
        flash("That title is already in this watchlist.", "warning")
    else:
        execute("""INSERT INTO watchlist (u_id, m_id, wl_list_title, wl_watch_status)
                   VALUES (%s, %s, %s, %s)""",
                (session["user_id"], media_id, title, status))
        flash("Added to watchlist.", "success")
    return redirect(url_for("media_detail", media_id=media_id))


@app.route("/watchlists")
@login_required
def watchlists():
    entries = query("""
        SELECT w.*, m.m_title, m.m_type, m.m_year
        FROM watchlist w JOIN media m ON m.m_id = w.m_id
        WHERE w.u_id = %s ORDER BY w.wl_list_title, w.wl_date_added DESC, w.wl_id DESC
    """, (session["user_id"],))
    return render_template("watchlists.html", entries=entries)


@app.post("/watchlists/rename")
@login_required
def rename_watchlist():
    old = request.form["old_title"]
    new = request.form["new_title"].strip()
    if new:
        execute("UPDATE watchlist SET wl_list_title = %s WHERE u_id = %s AND wl_list_title = %s",
                (new, session["user_id"], old))
        flash("Watchlist renamed.", "success")
    else:
        flash("List name cannot be empty.", "danger")
    return redirect(url_for("watchlists"))


@app.post("/watchlists/delete")
@login_required
def delete_watchlist():
    execute("DELETE FROM watchlist WHERE u_id = %s AND wl_list_title = %s",
            (session["user_id"], request.form["list_title"]))
    flash("Watchlist deleted.", "success")
    return redirect(url_for("watchlists"))


@app.post("/watchlists/entry/<int:entry_id>/status")
@login_required
def update_status(entry_id):
    status = request.form["status"]
    if status in {"Planning", "Watching", "Completed"}:
        execute("UPDATE watchlist SET wl_watch_status = %s WHERE wl_id = %s AND u_id = %s",
                (status, entry_id, session["user_id"]))
        flash("Watch status updated.", "success")
    return redirect(url_for("watchlists"))


@app.post("/watchlists/entry/<int:entry_id>/delete")
@login_required
def remove_watchlist_entry(entry_id):
    execute("DELETE FROM watchlist WHERE wl_id = %s AND u_id = %s",
            (entry_id, session["user_id"]))
    flash("Title removed from watchlist.", "success")
    return redirect(url_for("watchlists"))


@app.post("/media/<int:media_id>/reviews")
@login_required
def create_review(media_id):
    rating = request.form.get("rating", type=int)
    if rating is None or rating not in range(1, 6):
        flash("Rating must be between 1 and 5.", "danger")
    elif query("SELECT r_id FROM review WHERE u_id = %s AND m_id = %s",
               (session["user_id"], media_id), one=True):
        flash("You already reviewed this title. Edit your existing review.", "warning")
    else:
        execute("""INSERT INTO review (u_id, m_id, r_rating, r_review_text)
                   VALUES (%s, %s, %s, %s)""",
                (session["user_id"], media_id, rating, request.form["review_text"].strip()))
        flash("Review posted.", "success")
    return redirect(url_for("media_detail", media_id=media_id))


@app.post("/reviews/<int:review_id>/edit")
@login_required
def edit_review(review_id):
    rating = request.form.get("rating", type=int)
    media_id = request.form.get("media_id", type=int)
    if rating is not None and rating in range(1, 6):
        execute("""UPDATE review SET r_rating = %s, r_review_text = %s,
                   r_review_date = CURRENT_DATE WHERE r_id = %s AND u_id = %s""",
                (rating, request.form["review_text"].strip(), review_id, session["user_id"]))
        flash("Review updated.", "success")
    else:
        flash("Rating must be between 1 and 5.", "danger")
    return redirect(url_for("media_detail", media_id=media_id))


@app.post("/reviews/<int:review_id>/delete")
@login_required
def delete_review(review_id):
    media_id = request.form.get("media_id", type=int)
    execute("DELETE FROM review WHERE r_id = %s AND u_id = %s",
            (review_id, session["user_id"]))
    flash("Review deleted.", "success")
    return redirect(url_for("media_detail", media_id=media_id))


@app.route("/users")
def users():
    people = query("""
        SELECT u.u_id, u.u_username, COUNT(DISTINCT w.wl_list_title) AS list_count
        FROM users u LEFT JOIN watchlist w ON w.u_id = u.u_id
        GROUP BY u.u_id ORDER BY u.u_username
    """)
    return render_template("users.html", users=people)


@app.route("/users/<int:user_id>/watchlists")
def public_watchlists(user_id):
    user = query("SELECT u_id, u_username FROM users WHERE u_id = %s", (user_id,), one=True)
    if not user:
        return ("User not found", 404)
    entries = query("""
        SELECT w.*, m.m_title, m.m_type, m.m_year
        FROM watchlist w JOIN media m ON m.m_id = w.m_id
        WHERE w.u_id = %s ORDER BY w.wl_list_title, w.wl_date_added DESC
    """, (user_id,))
    return render_template("public_watchlists.html", user=user, entries=entries)


@app.post("/account/delete")
@login_required
def delete_account():
    execute("DELETE FROM users WHERE u_id = %s", (session["user_id"],))
    session.clear()
    flash("Account deleted. Related watchlist entries and reviews were cascade-deleted.", "info")
    return redirect(url_for("index"))


if __name__ == "__main__":
    app.run(debug=True)

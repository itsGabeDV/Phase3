# Movie Tracker

Movie Tracker is a small Flask/PostgreSQL course project for browsing movies and TV shows, maintaining named watchlists, and writing 1–5 star reviews. It intentionally uses direct, parameterized `psycopg2` SQL so the database operations remain visible and easy to discuss.

## Windows setup

1. Install Python 3.11 or newer and PostgreSQL.
2. Open PowerShell in the folder containing `app.py`.
3. Create a virtual environment and install the Python dependencies.

   ```powershell
   py -m venv .venv
   .\.venv\Scripts\python.exe -m pip install -r requirements.txt
   ```

4. Create a local PostgreSQL database named `phase3`.

   ```powershell
   createdb -U postgres phase3
   ```

5. Load the schema, then the sample data.

   ```powershell
   psql -U postgres -d phase3 -v ON_ERROR_STOP=1 -f phase2_schema.sql
   psql -U postgres -d phase3 -v ON_ERROR_STOP=1 -f seed.sql
   ```

   If PowerShell cannot find `createdb` or `psql`, create `phase3` in pgAdmin and run the two SQL files in that order using its Query Tool. Rerunning `seed.sql` replaces all data in the four project tables, including records added through the app.

6. Copy `.env.example` to `.env` and open it for editing.

   ```powershell
   Copy-Item .env.example .env
   .\.venv\Scripts\python.exe -c "import secrets; print(secrets.token_hex(32))"
   notepad .env
   ```

   Replace `your_password` with the password for your PostgreSQL user. If the password contains URL-reserved characters, percent-encode them (for example, use `%40` for `@`). Replace the `SECRET_KEY` placeholder with the generated value.

7. Start the application.

   ```powershell
   .\.venv\Scripts\python.exe -m flask --app app run
   ```

8. Visit `http://127.0.0.1:5000`.

## Demo accounts

Use any of these accounts to log in after loading `seed.sql`. The database stores the demo passwords as Werkzeug scrypt hashes.

| Username | Demo password |
| --- | --- |
| `gabriel_davalley` | `password1` |
| `joanna_gdog` | `password2` |
| `manya_coder` | `password3` |
| `prithinator` | `password4` |
| `casey_ngu` | `password5` |
| `jor_kim` | `password6` |
| `riley_smith` | `password7` |
| `avery_jones` | `password8` |
| `quinn_davis` | `password9` |
| `skyler_wilson` | `password10` |

## Project structure

```text
app.py                       Flask routes and SQL
phase2_schema.sql            authoritative supplied schema
seed.sql                     50 media, 10 users, 50 entries, 50 reviews
templates/                   Jinja HTML templates
static/style.css             dark theme additions to Bootstrap
requirements.txt             Python dependencies
.env.example                 environment variable example
```

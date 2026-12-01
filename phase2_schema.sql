-- =============================================
-- Media Review / Watchlist Database
-- ER Diagram -> PostgreSQL Relational Schema
-- =============================================


-- =============================================
-- USER
-- =============================================

CREATE TABLE users (
    u_id SERIAL PRIMARY KEY,
    u_username VARCHAR(50) NOT NULL UNIQUE,
    u_email VARCHAR(255) NOT NULL UNIQUE,
    u_password VARCHAR(255) NOT NULL
);


-- =============================================
-- MEDIA
-- =============================================

CREATE TABLE media (
    m_id SERIAL PRIMARY KEY,
    m_title VARCHAR(255) NOT NULL,
    m_type VARCHAR(50) NOT NULL,
    m_director VARCHAR(150),
    m_year INTEGER,
    m_description TEXT,
    m_average_rating NUMERIC(3,2)
        CHECK (m_average_rating >= 0 AND m_average_rating <= 5)
);


-- =============================================
-- WATCHLIST
--
-- USER 1:N WATCHLIST
-- MEDIA 1:N WATCHLIST
-- =============================================

CREATE TABLE watchlist (
    wl_id SERIAL PRIMARY KEY,
    u_id INTEGER NOT NULL,
    m_id INTEGER NOT NULL,
    wl_list_title VARCHAR(100) NOT NULL,
    wl_watch_status VARCHAR(30) NOT NULL,
    wl_date_added DATE NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT fk_watchlist_user
        FOREIGN KEY (u_id)
        REFERENCES users(u_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_watchlist_media
        FOREIGN KEY (m_id)
        REFERENCES media(m_id)
        ON DELETE CASCADE
);


-- =============================================
-- REVIEW
--
-- Represents the "Post Review" relationship
-- between USER and MEDIA.
-- =============================================

CREATE TABLE review (
    r_id SERIAL PRIMARY KEY,
    u_id INTEGER NOT NULL,
    m_id INTEGER NOT NULL,
    r_rating INTEGER NOT NULL
        CHECK (r_rating BETWEEN 1 AND 5),
    r_review_text TEXT,
    r_review_date DATE NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT fk_review_user
        FOREIGN KEY (u_id)
        REFERENCES users(u_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_review_media
        FOREIGN KEY (m_id)
        REFERENCES media(m_id)
        ON DELETE CASCADE,

    CONSTRAINT unique_user_media_review
        UNIQUE (u_id, m_id)
);
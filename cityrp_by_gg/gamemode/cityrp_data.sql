CREATE TABLE IF NOT EXISTS players (
    steamid TEXT PRIMARY KEY,
    money INTEGER DEFAULT 0,
    name TEXT DEFAULT ''
);
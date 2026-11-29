PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS roots (
    id          INTEGER PRIMARY KEY,
    path        TEXT NOT NULL,
    path_key    TEXT NOT NULL UNIQUE,
    indexed_at  INTEGER
);

CREATE TABLE IF NOT EXISTS entries (
    id          INTEGER PRIMARY KEY,
    root_id     INTEGER NOT NULL,
    parent_id   INTEGER,
    name        TEXT NOT NULL,
    name_key    TEXT NOT NULL,
    path        TEXT NOT NULL,
    path_key    TEXT NOT NULL,
    extension   TEXT,
    type        INTEGER NOT NULL,
    size        INTEGER,
    modified_at INTEGER,

    FOREIGN KEY (root_id) REFERENCES roots(id)
        ON DELETE CASCADE,

    FOREIGN KEY (parent_id) REFERENCES entries(id)
        ON DELETE CASCADE,

    UNIQUE (root_id, path_key)
);

CREATE INDEX IF NOT EXISTS idx_entries_name
    ON entries(name_key);

CREATE INDEX IF NOT EXISTS idx_entries_extension
    ON entries(extension);

CREATE INDEX IF NOT EXISTS idx_entries_parent
    ON entries(parent_id);

CREATE INDEX IF NOT EXISTS idx_entries_size
    ON entries(size);

CREATE INDEX IF NOT EXISTS idx_entries_modified
    ON entries(modified_at);
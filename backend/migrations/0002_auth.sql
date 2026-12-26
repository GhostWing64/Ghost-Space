CREATE TABLE IF NOT EXISTS login_tickets (token_hash TEXT PRIMARY KEY, user_id TEXT NOT NULL, expires_at INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS sessions (token_hash TEXT PRIMARY KEY, user_id TEXT NOT NULL, expires_at INTEGER NOT NULL);
CREATE INDEX IF NOT EXISTS login_ticket_expiry ON login_tickets(expires_at);
CREATE INDEX IF NOT EXISTS session_expiry ON sessions(expires_at);

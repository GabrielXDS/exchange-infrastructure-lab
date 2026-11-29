CREATE TABLE IF NOT EXISTS orders (
    id text PRIMARY KEY,
    symbol text NOT NULL,
    quantity numeric(20,8) NOT NULL CHECK (quantity > 0),
    created_at timestamptz NOT NULL DEFAULT now()
);

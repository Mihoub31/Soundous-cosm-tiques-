CREATE TABLE IF NOT EXISTS deals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lead_id UUID NOT NULL REFERENCES leads(id) ON DELETE CASCADE,
    customer_id UUID REFERENCES customers(id) ON DELETE SET NULL,
    stage VARCHAR(100) NOT NULL DEFAULT 'new',
    value NUMERIC(12,2) DEFAULT 0,
    probability NUMERIC(5,2) DEFAULT 0,
    expected_close_date TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
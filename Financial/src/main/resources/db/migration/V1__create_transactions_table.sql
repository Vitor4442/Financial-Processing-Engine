CREATE TABLE transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    external_id VARCHAR(255) NOT NULL,
    account_id UUID NOT NULL,
    amount NUMERIC(19, 4) NOT NULL,
    currency CHAR(3) NOT NULL,
    type VARCHAR(16) NOT NULL,
    status VARCHAR(32) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_transactions_amount_positive CHECK (amount > 0),
    CONSTRAINT chk_transactions_type CHECK (type IN ('CREDIT', 'DEBIT'))
);

-- Índices úteis para consultas frequentes por conta, histórico e identificador externo
CREATE INDEX idx_transactions_account_id_created_at
    ON transactions (account_id, created_at DESC);

CREATE INDEX idx_transactions_external_id
    ON transactions (external_id);

CREATE INDEX idx_transactions_status
    ON transactions (status);
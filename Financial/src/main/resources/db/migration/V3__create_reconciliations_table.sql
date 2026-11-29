CREATE TABLE reconciliations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    transaction_id UUID NOT NULL,
    expected_amount NUMERIC(19, 4) NOT NULL,
    actual_amount NUMERIC(19, 4) NOT NULL,
    difference NUMERIC(19, 4) NOT NULL,
    reconciled BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_reconciliations_transaction
        FOREIGN KEY (transaction_id) REFERENCES transactions (id),
    CONSTRAINT chk_reconciliations_expected_non_negative
        CHECK (expected_amount >= 0),
    CONSTRAINT chk_reconciliations_actual_non_negative
        CHECK (actual_amount >= 0)
);

CREATE INDEX idx_reconciliations_transaction_id
    ON reconciliations (transaction_id);

CREATE INDEX idx_reconciliations_reconciled
    ON reconciliations (reconciled);
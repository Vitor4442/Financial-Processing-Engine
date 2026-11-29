CREATE TABLE batch_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    file_name VARCHAR(255) NOT NULL,
    total_records INTEGER NOT NULL DEFAULT 0,
    processed_records INTEGER NOT NULL DEFAULT 0,
    rejected_records INTEGER NOT NULL DEFAULT 0,
    status VARCHAR(32) NOT NULL,
    started_at TIMESTAMP,
    finished_at TIMESTAMP,

    CONSTRAINT chk_batch_jobs_total_non_negative CHECK (total_records >= 0),
    CONSTRAINT chk_batch_jobs_processed_non_negative CHECK (processed_records >= 0),
    CONSTRAINT chk_batch_jobs_rejected_non_negative CHECK (rejected_records >= 0),
    CONSTRAINT chk_batch_jobs_counts_consistent CHECK (processed_records + rejected_records <= total_records),
    CONSTRAINT chk_batch_jobs_finished_after_started CHECK (
        finished_at IS NULL OR started_at IS NULL OR finished_at >= started_at
    )
);

CREATE INDEX idx_batch_jobs_status
    ON batch_jobs (status);

CREATE INDEX idx_batch_jobs_started_at
    ON batch_jobs (started_at DESC);
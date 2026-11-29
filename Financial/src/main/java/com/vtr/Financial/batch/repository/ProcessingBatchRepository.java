package com.vtr.Financial.batch.repository;

import com.vtr.Financial.batch.entity.ProcessingBatch;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface ProcessingBatchRepository extends JpaRepository<ProcessingBatch, UUID> {
}

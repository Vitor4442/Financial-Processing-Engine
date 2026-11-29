package com.vtr.Financial.batch.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;


import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "processing_batches")
@Getter
@Setter
@NoArgsConstructor
public class ProcessingBatch {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "file_name", nullable = false)
    private String fileName;

    private Integer totalRecords = 0;

    private Integer processedRecords = 0;

    private Integer rejectedRecords = 0;

    @Enumerated(EnumType.STRING)
    private BatchStatus status = BatchStatus.PENDING;

    private LocalDateTime startedAt;

    private LocalDateTime finishedAt;
}
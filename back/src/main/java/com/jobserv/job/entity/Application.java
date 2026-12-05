package com.jobserv.job.entity;

import com.fasterxml.jackson.annotation.JsonView;
import com.jobserv.job.view.ApplicationView;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.LocalDateTime;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Application {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @JsonView(ApplicationView.Id.class)
    private Long id;

    @Column(nullable = false)
    @JsonView(ApplicationView.AppliedForAt.class)
    private LocalDateTime appliedForAt;

    @Column(nullable = false, updatable = false)
    @CreationTimestamp
    private LocalDateTime createdAt;

    @Column(nullable = false)
    @UpdateTimestamp
    @JsonView(ApplicationView.LastUpdatedAt.class)
    private LocalDateTime lastUpdatedAt;

    @ManyToOne(optional = false)
    @JoinColumn(nullable = false)
    @JsonView(ApplicationView.Status.class)
    private Status status;
}

package com.jobserv.job.entity;

import com.fasterxml.jackson.annotation.JsonView;
import com.jobserv.job.view.StatusView;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Status {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @JsonView(StatusView.Id.class)
    private Long id;

    @Column(nullable = false)
    @JsonView(StatusView.Title.class)
    private String title;

    @OneToMany(mappedBy = "status")
    @JsonView(StatusView.Applications.class)
    private List<Application> applications;
}

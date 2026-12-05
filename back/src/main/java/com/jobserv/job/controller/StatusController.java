package com.jobserv.job.controller;

import com.fasterxml.jackson.annotation.JsonView;
import com.jobserv.job.entity.Status;
import com.jobserv.job.service.interfaces.IStatusService;
import com.jobserv.job.view.StatusView;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@AllArgsConstructor
@RestController
@RequestMapping("/api/status")
public class StatusController {

    private final IStatusService statusService;

    @GetMapping("/{id}")
    @JsonView(StatusView.StatusDetail.class)
    public Status getStatusById(@PathVariable String id){
        return statusService.getById(id);
    }

    @GetMapping
    @JsonView(StatusView.StatusList.class)
    public List<Status> getStatus(){
        return statusService.getCollection();
    }
}

package com.jobserv.job.controller;

import com.jobserv.job.entity.Status;
import com.jobserv.job.service.interfaces.IStatusService;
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
    public Status getStatusById(@PathVariable String id){
        return statusService.getById(id);
    }

    @GetMapping
    public List<Status> getStatus(){
        return statusService.getCollection();
    }
}

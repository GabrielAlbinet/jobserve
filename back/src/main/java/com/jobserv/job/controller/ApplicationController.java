package com.jobserv.job.controller;

import com.jobserv.job.entity.Application;
import com.jobserv.job.service.interfaces.IApplicationService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@AllArgsConstructor
@RestController
@RequestMapping("/api/application")
public class ApplicationController {

    private final IApplicationService applicationService;

    @GetMapping("/{id}")
    public Application getApplicationById(@PathVariable String id){
        return applicationService.getById(id);
    }

    @GetMapping
    public List<Application> getApplications(){
        return applicationService.getCollection();
    }
}

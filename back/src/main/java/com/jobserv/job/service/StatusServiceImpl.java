package com.jobserv.job.service;

import com.jobserv.job.entity.Status;
import com.jobserv.job.repository.StatusRepository;
import com.jobserv.job.service.interfaces.IStatusService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class StatusServiceImpl implements IStatusService {

    private StatusRepository statusRepository;

    @Override
    public List<Status> getCollection() {
        return statusRepository.findAll();
    }

    @Override
    public Status getById(String id) {
        return statusRepository.findById(Long.parseLong(id)).orElse(null);
    }
}

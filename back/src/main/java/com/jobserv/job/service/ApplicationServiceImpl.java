package com.jobserv.job.service;

import com.jobserv.job.dto.ApplicationDTO;
import com.jobserv.job.entity.Application;
import com.jobserv.job.repository.ApplicationRepository;
import com.jobserv.job.service.interfaces.IApplicationService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class ApplicationServiceImpl implements IApplicationService {

    private ApplicationRepository applicationRepository;

    @Override
    public List<Application> getCollection() {
        return applicationRepository.findAll();
    }

    @Override
    public Application create(ApplicationDTO dto) {
        return null;
    }

    @Override
    public boolean delete(String id) {
        return false;
    }

    @Override
    public Application getById(String id) {
        return applicationRepository.findById(Long.parseLong(id)).orElse(null);
    }

    @Override
    public Application update(String id, ApplicationDTO dto) {
        return null;
    }
}

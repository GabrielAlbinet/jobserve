package com.jobserv.job.service;

import com.jobserv.job.dto.CompanyDTO;
import com.jobserv.job.entity.Company;
import com.jobserv.job.repository.CompanyRepository;
import com.jobserv.job.service.interfaces.ICompanyService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class CompanyServiceImpl implements ICompanyService {

    private CompanyRepository companyRepository;

    @Override
    public List<Company> getCollection() {
        return companyRepository.findAll();
    }

    @Override
    public Company create(CompanyDTO dto) {
        return null;
    }

    @Override
    public boolean delete(String id) {
        return false;
    }

    @Override
    public Company getById(String id) {
        return companyRepository.findById(Long.parseLong(id)).orElse(null);
    }

    @Override
    public Company update(String id, CompanyDTO dto) {
        return null;
    }
}

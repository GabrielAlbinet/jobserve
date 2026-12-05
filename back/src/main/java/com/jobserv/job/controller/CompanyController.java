package com.jobserv.job.controller;

import com.fasterxml.jackson.annotation.JsonView;
import com.jobserv.job.entity.Company;
import com.jobserv.job.service.interfaces.ICompanyService;
import com.jobserv.job.view.CompanyView;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@AllArgsConstructor
@RestController
@RequestMapping("/api/company")
public class CompanyController {

    private final ICompanyService companyService;

    @GetMapping("/{id}")
    @JsonView(CompanyView.CompanyViewDetails.class)
    public Company getCompanyById(@PathVariable String id){
        return companyService.getById(id);
    }

    @GetMapping
    @JsonView(CompanyView.CompanyViewList.class)
    public List<Company> getCompanies(){
        return companyService.getCollection();
    }
}

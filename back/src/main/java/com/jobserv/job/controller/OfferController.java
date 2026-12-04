package com.jobserv.job.controller;

import com.jobserv.job.entity.Offer;
import com.jobserv.job.service.interfaces.IOfferService;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@AllArgsConstructor
@RestController
@RequestMapping("/api/offer")
public class OfferController {

    private final IOfferService offerService;

    @GetMapping("/{id}")
    public Offer getOfferById(@PathVariable String id){
        return offerService.getById(id);
    }

    @GetMapping
    public List<Offer> getOffers(){
        return offerService.getCollection();
    }
}

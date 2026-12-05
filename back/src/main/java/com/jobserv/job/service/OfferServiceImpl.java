package com.jobserv.job.service;

import com.jobserv.job.dto.OfferDTO;
import com.jobserv.job.entity.Offer;
import com.jobserv.job.repository.OfferRepository;
import com.jobserv.job.service.interfaces.IOfferService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@AllArgsConstructor
public class OfferServiceImpl implements IOfferService {

    private OfferRepository offerRepository;

    @Override
    public List<Offer> getCollection() {
        return offerRepository.findAll();
    }

    @Override
    public Offer create(OfferDTO dto) {
        return null;
    }

    @Override
    public boolean delete(String id) {
        return false;
    }

    @Override
    public Offer getById(String id) {
        return offerRepository.findById(Long.parseLong(id)).orElse(null);
    }

    @Override
    public Offer update(String id, OfferDTO dto) {
        return null;
    }
}

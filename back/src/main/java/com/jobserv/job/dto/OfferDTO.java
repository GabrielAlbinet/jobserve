package com.jobserv.job.dto;

import jakarta.validation.constraints.NotBlank;

public class OfferDTO {

    @NotBlank(message = "rating cannot be null")
    public Integer rating;

    @NotBlank(message = "probability cannot be null")
    public Integer probability;

    public Boolean isSpeculative;

    public Boolean hasConnection;

    public Boolean hasCorrectDiplomaLevel;

    public Boolean gotJobInterview;

    @NotBlank(message = "companyId cannot be null")
    public String companyId;
}

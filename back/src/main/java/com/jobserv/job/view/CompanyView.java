package com.jobserv.job.view;

public class CompanyView {
    public interface Id {}
    public interface Name {}
    public interface City {}
    public interface Offers {}

    public interface CompanyViewList extends Id, Name, City {}
    public interface CompanyViewDetails extends CompanyViewList,
            Offers, OfferView.OfferViewList {}
}

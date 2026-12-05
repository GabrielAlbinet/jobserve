package com.jobserv.job.view;

public class ApplicationView {
    public interface Id {}
    public interface AppliedForAt {}
    public interface LastUpdatedAt {}
    public interface Status {}

    public interface ApplicationViewList extends Id, AppliedForAt {}
    public interface ApplicationViewDetails extends ApplicationViewList,
            LastUpdatedAt, Status {}
}

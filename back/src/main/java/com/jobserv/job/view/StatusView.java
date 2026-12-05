package com.jobserv.job.view;

public class StatusView {
    public interface Id {}
    public interface Title {}
    public interface Applications {}

    public interface StatusList extends Id, Title {}
    public interface StatusDetail extends StatusList, Applications, ApplicationView.ApplicationViewList {}
}

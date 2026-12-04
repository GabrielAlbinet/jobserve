package com.jobserv.job.view;

public class UserView {
    public interface Id {}
    public interface Email {}
    public interface Firstname {}
    public interface Lastname {}
    public interface Username {}
    public interface Companies {}
    public interface Offers {}

    public interface UserDetail extends Id, Email, Firstname, Lastname, Username {}
}

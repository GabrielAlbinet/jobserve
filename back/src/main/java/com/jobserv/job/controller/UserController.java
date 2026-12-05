package com.jobserv.job.controller;

import com.fasterxml.jackson.annotation.JsonView;
import com.jobserv.job.entity.User;
import com.jobserv.job.service.interfaces.IUserService;
import com.jobserv.job.view.UserView;
import lombok.AllArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@AllArgsConstructor
@RestController
@RequestMapping("/api/user")
public class UserController {

    private final IUserService userService;

    @GetMapping("/{id}")
    @JsonView(UserView.UserDetail.class)
    public User getUserById(@PathVariable String id){
        return userService.getById(id);
    }
}

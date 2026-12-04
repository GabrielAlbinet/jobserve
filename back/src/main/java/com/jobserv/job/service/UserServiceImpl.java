package com.jobserv.job.service;

import com.jobserv.job.dto.UserDTO;
import com.jobserv.job.dto.UserPostDTO;
import com.jobserv.job.entity.User;
import com.jobserv.job.repository.UserRepository;
import com.jobserv.job.service.interfaces.IUserService;
import lombok.AllArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@AllArgsConstructor
public class UserServiceImpl implements IUserService {

    private UserRepository userRepository;

    @Override
    public User create(UserDTO dto) {
        User user = new User();
        user.setEmail(dto.email);
        user.setFirstname(dto.firstname);
        user.setLastname(dto.lastname);
        user.setUsername(dto.username);
        user.setPassword(dto.password);
        userRepository.saveAndFlush(user);
        return user;
    }

    @Override
    public boolean delete(String id) {
        try{
            userRepository.deleteById(Long.parseLong(id));
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    @Override
    public User getById(String id) {
        return userRepository.findById(Long.parseLong(id)).orElse(null);
    }

    @Override
    public User update(String id, UserPostDTO dto) {
        User user = getById(id);
        if(user != null){
            user.setFirstname(dto.firstname);
            user.setLastname(dto.lastname);
            user.setUsername(dto.username);
            userRepository.saveAndFlush(user);
        }
        return user;
    }
}

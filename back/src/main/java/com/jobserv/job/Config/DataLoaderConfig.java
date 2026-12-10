package com.jobserv.job.Config;

import com.github.javafaker.Faker;
import com.jobserv.job.entity.Status;
import com.jobserv.job.entity.User;
import com.jobserv.job.repository.StatusRepository;
import com.jobserv.job.repository.UserRepository;
import lombok.AllArgsConstructor;
import org.jspecify.annotations.NonNull;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.Locale;

@Component
@AllArgsConstructor
public class DataLoaderConfig implements CommandLineRunner {
    private final UserRepository userRepository;
    private final StatusRepository statusRepository;
    private final PasswordEncoder passwordEncoder;

    @Override
    public void run(String @NonNull ... args) {
        createUsers();
        createStatus();
    }
    private void createStatus(){
        if(statusRepository.count() == 0){
            Faker faker = new Faker(Locale.of("fr"));
            for (int i = 0; i < 50; i++){
                Status status = new Status();
                status.setTitle(faker.job().title());
                statusRepository.save(status);
            }
            statusRepository.flush();
        }
    }

    private void createUsers() {
        if (userRepository.count() == 0) {
            Faker faker = new Faker(Locale.of("fr"));

            for (int i = 0; i < 25; i++) {
                User user = new User();
                user.setFirstname(faker.name().firstName());
                user.setLastname(faker.name().lastName());
                user.setUsername(faker.name().username());
                String email = faker.internet().emailAddress(
                        (user.getFirstname() + "." + user.getLastname()).toLowerCase());
                user.setEmail(email);
                user.setPassword(passwordEncoder.encode("123"));
                user.setCreatedAt(getRandomDate(faker, 0, 5));
                userRepository.save(user);
            }

            userRepository.flush();
        }
    }

    private LocalDateTime getRandomDate(Faker faker, int min, int max) {
        return new java.sql.Date(faker.date().birthday(min, max).getTime()).toLocalDate().atTime(0, 0);
    }
}
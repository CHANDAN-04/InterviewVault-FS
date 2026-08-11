package com.interviewvault.config;

import com.interviewvault.entity.Role;
import com.interviewvault.entity.User;
import com.interviewvault.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

/**
 * Public self-registration (AuthController) always creates STUDENT accounts,
 * so there needs to be one way to get the first ADMIN into the system.
 * On startup, if no user exists with this email yet, one ADMIN account is created
 * from the configured (or default) credentials below. Change these via env vars
 * before any real deployment.
 */
@Component
@RequiredArgsConstructor
public class DataSeeder implements CommandLineRunner {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Value("${interviewvault.admin.email:admin@interviewvault.com}")
    private String adminEmail;

    @Value("${interviewvault.admin.password:Admin@123}")
    private String adminPassword;

    @Override
    public void run(String... args) {
        if (userRepository.existsByEmail(adminEmail)) {
            return;
        }
        User admin = User.builder()
                .name("Platform Admin")
                .email(adminEmail)
                .passwordHash(passwordEncoder.encode(adminPassword))
                .role(Role.ADMIN)
                .build();
        userRepository.save(admin);
        System.out.println("[InterviewVault] Seeded default admin account: " + adminEmail);
    }
}

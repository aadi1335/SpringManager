package com.aadi1335.ProductManager.controller;

import java.util.Map;
import java.util.Optional;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.aadi1335.ProductManager.models.User;
import com.aadi1335.ProductManager.repository.UserRepository;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final UserRepository userRepository;
    private final BCryptPasswordEncoder passwordEncoder;

    public AuthController(UserRepository userRepository) {
        this.userRepository = userRepository;
        this.passwordEncoder = new BCryptPasswordEncoder();
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody LoginRequest request) {
        // Basic validation
        if (request.email() == null || request.email().isBlank() || request.password() == null || request.password().isBlank()) {

            return ResponseEntity
                    .badRequest()
                    .body(Map.of(
                            "success", false,
                            "message", "Email and password are required"
                    ));
        }

        // Find user by email
        Optional<User> userOptional =
                userRepository.findByEmail(
                        request.email().trim().toLowerCase()
                );

        if (userOptional.isEmpty()) {

            return ResponseEntity
                    .status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of(
                            "success", false,
                            "message", "Invalid email or password"
                    ));
        }

        User user = userOptional.get();

        // Verify password
        if (!passwordEncoder.matches(
                request.password(),
                user.getPassword()
        )) {
            return ResponseEntity
                    .status(HttpStatus.UNAUTHORIZED)
                    .body(Map.of(
                            "success", false,
                            "message", "Invalid email or password"
                    ));
        }

        // Never return password
        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "message", "Login successful",
                        "user", Map.of(
                                "id", user.getId(),
                                "name", user.getName(),
                                "email", user.getEmail(),
                                "role", user.getUserRole()
                        )
                )
        );
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(
            @RequestBody RegisterRequest request) {

        // Basic validation
        if (request.name() == null || request.name().isBlank()
                || request.email() == null || request.email().isBlank()
                || request.password() == null || request.password().isBlank()) {

            return ResponseEntity
                    .badRequest()
                    .body(Map.of(
                            "success", false,
                            "message", "Name, email and password are required"
                    ));
        }

        // Clean input
        String name = request.name().trim();
        String email = request.email().trim().toLowerCase();
        String password = request.password();

        // Basic password validation
        if (password.length() < 8) {

            return ResponseEntity
                    .badRequest()
                    .body(Map.of(
                            "success", false,
                            "message", "Password must be at least 8 characters long"
                    ));
        }

        // Check whether email already exists
        if (userRepository.existsByEmail(email)) {

            return ResponseEntity
                    .status(HttpStatus.CONFLICT)
                    .body(Map.of(
                            "success", false,
                            "message", "Email is already registered"
                    ));
        }

        // Hash password using BCrypt
        String hashedPassword =
                passwordEncoder.encode(password);

        // Create user
        User user = new User();

        user.setName(name);
        user.setEmail(email);
        user.setPassword(hashedPassword);
        user.setUserRole("user");

        // Save user
        User savedUser = userRepository.save(user);

        // Never return password
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(Map.of(
                        "success", true,
                        "message", "Registration successful",
                        "user", Map.of(
                                "id", savedUser.getId(),
                                "name", savedUser.getName(),
                                "email", savedUser.getEmail(),
                                "role", savedUser.getUserRole()
                        )
                ));
    }


    public record LoginRequest(
            String email,
            String password
    ){}

    public record RegisterRequest(
            String name,
            String email,
            String password
    ) {}
}

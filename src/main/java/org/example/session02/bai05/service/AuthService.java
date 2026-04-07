package org.example.session02.bai05.service;

import org.springframework.stereotype.Service;

import java.util.Map;

@Service
public class AuthService {

    private static final Map<String, String> CREDENTIALS = Map.of(
            "hr_manager", "hr123",
            "hr_staff", "staff456"
    );

    public boolean isValidCredentials(String username, String password) {
        String expectedPassword = CREDENTIALS.get(username);
        return expectedPassword != null && expectedPassword.equals(password);
    }

    public String resolveRole(String username) {
        if ("hr_manager".equals(username)) {
            return "hr_manager";
        }
        return "hr_staff";
    }
}


package com.interviewvault.service;

import com.interviewvault.dto.request.LoginRequest;
import com.interviewvault.dto.request.RegisterRequest;
import com.interviewvault.dto.response.AuthResponse;
import com.interviewvault.dto.response.UserProfileResponse;

public interface AuthService {

    AuthResponse register(RegisterRequest request);

    AuthResponse login(LoginRequest request);

    UserProfileResponse getProfile(Long userId);
}

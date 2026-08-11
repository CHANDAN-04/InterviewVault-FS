package com.interviewvault.security;

import com.interviewvault.entity.User;
import com.interviewvault.repository.UserRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.Authentication;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;
import org.springframework.web.util.UriComponentsBuilder;

import java.io.IOException;

/**
 * Fires once Google/GitHub have authenticated the user and CustomOAuth2UserService
 * has find-or-created the matching local User. Issues our own JWT (so the rest of
 * the API - which only understands Bearer tokens - doesn't need to know OAuth2
 * happened at all) and redirects back to the Angular app with the token in the URL.
 */
@Component
@RequiredArgsConstructor
public class OAuth2AuthenticationSuccessHandler implements AuthenticationSuccessHandler {

    private final UserRepository userRepository;
    private final JwtUtil jwtUtil;

    @Value("${interviewvault.frontend.base-url}")
    private String frontendBaseUrl;

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response,
                                         Authentication authentication) throws IOException, ServletException {
        OAuth2User oAuth2User = (OAuth2User) authentication.getPrincipal();
        String email = oAuth2User.getAttribute("email");

        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new IllegalStateException("OAuth2 user was not provisioned: " + email));

        String token = jwtUtil.generateToken(user.getUserId(), user.getEmail(), user.getRole().name());

        String redirectUrl = UriComponentsBuilder.fromUriString(frontendBaseUrl + "/oauth2/redirect")
                .queryParam("token", token)
                .build()
                .toUriString();

        response.sendRedirect(redirectUrl);
    }
}

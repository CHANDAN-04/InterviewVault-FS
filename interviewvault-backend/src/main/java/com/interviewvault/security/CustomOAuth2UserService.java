package com.interviewvault.security;

import com.interviewvault.entity.AuthProvider;
import com.interviewvault.entity.Role;
import com.interviewvault.entity.User;
import com.interviewvault.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.oauth2.client.userinfo.DefaultOAuth2UserService;
import org.springframework.security.oauth2.client.userinfo.OAuth2UserRequest;
import org.springframework.security.oauth2.core.OAuth2AuthenticationException;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Map;

/**
 * Runs after Google/GitHub authenticate the user but before Spring Security
 * finishes the OAuth2 login. Normalizes the provider-specific attributes
 * (Google vs GitHub shape their user info differently) and find-or-creates
 * the matching local User row, so the rest of the app (JWT, roles, progress
 * tracking) works identically regardless of how someone logged in.
 */
@Service
@RequiredArgsConstructor
public class CustomOAuth2UserService extends DefaultOAuth2UserService {

    private final UserRepository userRepository;

    @Override
    @Transactional
    public OAuth2User loadUser(OAuth2UserRequest userRequest) throws OAuth2AuthenticationException {
        OAuth2User oAuth2User = super.loadUser(userRequest);
        String registrationId = userRequest.getClientRegistration().getRegistrationId(); // "google" | "github"
        Map<String, Object> attributes = oAuth2User.getAttributes();

        String email = extractEmail(registrationId, attributes);
        String name = extractName(registrationId, attributes);

        if (email == null || email.isBlank()) {
            throw new OAuth2AuthenticationException(
                    "Could not read an email address from " + registrationId + ". " +
                    "Please make sure your account's email is public/verified.");
        }

        AuthProvider provider = "google".equals(registrationId) ? AuthProvider.GOOGLE : AuthProvider.GITHUB;

        User user = userRepository.findByEmail(email).orElseGet(() ->
                userRepository.save(User.builder()
                        .name(name != null ? name : email)
                        .email(email)
                        .passwordHash("")                 // OAuth2 users have no local password
                        .provider(provider)
                        .role(Role.STUDENT)
                        .build())
        );

        return new org.springframework.security.oauth2.core.user.DefaultOAuth2User(
                new CustomUserDetails(user).getAuthorities(),
                attributes,
                "email");
    }

    private String extractEmail(String registrationId, Map<String, Object> attributes) {
        Object email = attributes.get("email");
        return email != null ? email.toString() : null;
    }

    private String extractName(String registrationId, Map<String, Object> attributes) {
        if ("github".equals(registrationId)) {
            Object name = attributes.get("name");
            return name != null ? name.toString() : String.valueOf(attributes.get("login"));
        }
        Object name = attributes.get("name");
        return name != null ? name.toString() : null;
    }
}

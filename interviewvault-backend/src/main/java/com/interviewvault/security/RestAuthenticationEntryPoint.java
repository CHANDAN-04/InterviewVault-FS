package com.interviewvault.security;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.interviewvault.dto.response.ApiError;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

/**
 * Without this, Spring Security's default behaviour - once oauth2Login() is
 * configured - is to redirect any unauthenticated request to an auto-generated
 * "/login" HTML page (the same page a browser would see with "Login with Google" /
 * "Login with GitHub" links). That's correct for a traditional server-rendered app,
 * but wrong for a REST API: Postman, curl, and the Angular HttpClient all need a
 * plain JSON 401, not an HTML redirect. This entry point makes that happen.
 */
@Component
public class RestAuthenticationEntryPoint implements AuthenticationEntryPoint {

    private final ObjectMapper objectMapper = new ObjectMapper().findAndRegisterModules();

    @Override
    public void commence(HttpServletRequest request, HttpServletResponse response,
                          AuthenticationException authException) throws java.io.IOException {
        response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        response.setContentType(MediaType.APPLICATION_JSON_VALUE);

        ApiError body = ApiError.builder()
                .timestamp(LocalDateTime.now())
                .status(HttpStatus.UNAUTHORIZED.value())
                .error(HttpStatus.UNAUTHORIZED.getReasonPhrase())
                .message("Authentication is required to access this resource. " +
                        "Include a valid 'Authorization: Bearer <token>' header.")
                .path(request.getRequestURI())
                .build();

        response.getWriter().write(objectMapper.writeValueAsString(body));
    }
}

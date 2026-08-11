package com.interviewvault.entity;

/**
 * How this user's identity was established. OAuth2 users have no local
 * password - authentication happens entirely at the provider.
 */
public enum AuthProvider {
    LOCAL,
    GOOGLE,
    GITHUB
}

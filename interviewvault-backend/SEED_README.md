# Database Seed Guide

Your current dummy data has been extracted and added as:

- `src\main\resources\data.sql`

This file is now auto-executed by Spring Boot on startup.

## 1. Friend setup

1. Create DB:
   ```sql
   CREATE DATABASE interviewvault;
   ```
2. In `src\main\resources\application.properties`, set:
   - `spring.datasource.url`
   - `spring.datasource.username`
   - `spring.datasource.password`
3. Run the app:
   ```powershell
   mvn spring-boot:run
   ```

When the app starts, Hibernate creates/updates tables, then `data.sql` loads the same dummy data automatically.

## 2. Duplicate-safe behavior

- Seed uses `INSERT ... ON CONFLICT DO NOTHING`
- If the same row already exists, it is skipped
- App startup does not fail because of duplicate inserts

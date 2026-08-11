# InterviewVault — Backend (MVP)

Spring Boot backend for InterviewVault, matching the SRS's HLD / ERD / LLD exactly:
**Controller → Service → Repository → Entity**, secured with Spring Security + JWT, persisted to PostgreSQL.

## Package structure (mirrors the LLD)

```
com.interviewvault
├── InterviewVaultApplication.java
├── config/            SecurityConfig, DataSeeder (bootstraps the first admin)
├── controller/         REST controllers only — no business logic here
├── service/            interfaces
│   └── impl/           business logic (approval workflow, duplicate checks, mapping)
├── repository/         Spring Data JPA interfaces + QuestionSpecification (dynamic filters)
├── entity/              JPA @Entity classes + enums (Role, Difficulty, QuestionStatus, ProgressStatus)
├── dto/
│   ├── request/         input payloads, bean-validated
│   └── response/        output payloads — entities never leave the service layer
├── mapper/              Entity <-> DTO conversion, one mapper per aggregate
├── security/             JwtUtil, JwtAuthFilter, CustomUserDetails(Service)
└── exception/            custom exceptions + GlobalExceptionHandler (-> consistent JSON errors)
```

Every request flows strictly one direction: `Controller → Service → Repository → PostgreSQL`,
exactly as shown in Figure 1 (HLD) of the SRS.

## Database Schema & Entity Mappings

### Core Tables

#### `users` (Users)
| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| `user_id` | BIGINT | PK, auto-increment | |
| `name` | VARCHAR(100) | NOT NULL | User's display name |
| `email` | VARCHAR(150) | NOT NULL, UNIQUE | Login identifier |
| `password_hash` | VARCHAR | NULLABLE | NULL for OAuth2 users |
| `provider` | VARCHAR(20) | NOT NULL, DEFAULT 'LOCAL' | LOCAL \| GOOGLE \| GITHUB |
| `role` | VARCHAR(20) | NOT NULL | STUDENT \| ADMIN |
| `created_at` | TIMESTAMP | NOT NULL, auto-set | |

**Entity Class**: `com.interviewvault.entity.User`
```java
@Entity @Table(name = "users", uniqueConstraints = @UniqueConstraint(columnNames = "email"))
```
**Java Enums**: 
- `Role`: STUDENT, ADMIN
- `AuthProvider`: LOCAL, GOOGLE, GITHUB

---

#### `topics` (Interview Topics)
| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| `topic_id` | BIGINT | PK, auto-increment | |
| `name` | VARCHAR(100) | NOT NULL, UNIQUE | e.g., "Arrays", "Trees" |
| `description` | TEXT | NULLABLE | Markdown or plain text |

**Entity Class**: `com.interviewvault.entity.Topic`
**Sample Data**: LinkedList, Arrays, Trees, Graphs, DP, Strings, etc. (loaded via `data.sql`)

---

#### `companies` (Hiring Companies)
| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| `company_id` | BIGINT | PK, auto-increment | |
| `name` | VARCHAR(150) | NOT NULL, UNIQUE | e.g., "Google", "Amazon" |
| `logo_url` | VARCHAR | NULLABLE | Company logo image URL |
| `description` | TEXT | NULLABLE | Company overview |

**Entity Class**: `com.interviewvault.entity.Company`
**Sample Data**: Amazon, Google, Microsoft, Meta, Apple (loaded via `data.sql`)

---

#### `questions` (Interview Questions)
| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| `question_id` | BIGINT | PK, auto-increment | |
| `title` | VARCHAR(250) | NOT NULL | Question headline |
| `topic_id` | BIGINT | FK → topics, NOT NULL | Which topic (e.g., Arrays) |
| `difficulty` | VARCHAR(20) | NOT NULL | EASY \| MEDIUM \| HARD |
| `description` | TEXT | NULLABLE | Full problem statement |
| `input_format` | TEXT | NULLABLE | Input specification |
| `output_format` | TEXT | NULLABLE | Expected output format |
| `constraints` | TEXT | NULLABLE | e.g., "1 ≤ n ≤ 10^5" |
| `solution_text` | TEXT | NULLABLE | Approach or code solution |
| `external_link` | VARCHAR | NULLABLE | Link to LeetCode, HackerRank, etc. |
| `status` | VARCHAR(20) | NOT NULL, DEFAULT 'PENDING' | PENDING \| APPROVED \| REJECTED |
| `submitted_by` | BIGINT | FK → users, NOT NULL | Student who submitted |
| `approved_by` | BIGINT | FK → users, NULLABLE | Admin who approved (NULL if pending) |
| `created_at` | TIMESTAMP | NOT NULL, auto-set | |
| `updated_at` | TIMESTAMP | NULLABLE | Auto-updated on each edit |

**Entity Class**: `com.interviewvault.entity.Question`
```java
@ManyToOne(fetch = FetchType.LAZY)
@JoinColumn(name = "topic_id", nullable = false)
private Topic topic;

@ManyToOne(fetch = FetchType.LAZY)
@JoinColumn(name = "submitted_by", nullable = false)
private User submittedBy;

@ManyToOne(fetch = FetchType.LAZY)
@JoinColumn(name = "approved_by")
private User approvedBy;

@OneToMany(mappedBy = "question", cascade = CascadeType.ALL, orphanRemoval = true)
private List<CompanyQuestion> companyLinks = new ArrayList<>();
```
**Java Enums**:
- `Difficulty`: EASY, MEDIUM, HARD
- `QuestionStatus`: PENDING, APPROVED, REJECTED

---

#### `company_question` (Many-to-Many Join Table)
| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| `company_question_id` | BIGINT | PK, auto-increment | |
| `company_id` | BIGINT | FK → companies, NOT NULL | |
| `question_id` | BIGINT | FK → questions, NOT NULL | |
| | | UNIQUE(company_id, question_id) | One pair per company-question combo |

**Entity Class**: `com.interviewvault.entity.CompanyQuestion`
```java
@ManyToOne(fetch = FetchType.LAZY, optional = false)
@JoinColumn(name = "company_id", nullable = false)
private Company company;

@ManyToOne(fetch = FetchType.LAZY, optional = false)
@JoinColumn(name = "question_id", nullable = false)
private Question question;
```
**Purpose**: Resolves the many-to-many relationship. The same question can appear in multiple companies' interview databases.

---

#### `user_progress` (Student Question Progress)
| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| `progress_id` | BIGINT | PK, auto-increment | |
| `user_id` | BIGINT | FK → users, NOT NULL | Student |
| `question_id` | BIGINT | FK → questions, NOT NULL | Question being tracked |
| `status` | VARCHAR(20) | NOT NULL | ATTEMPTED \| SOLVED \| BOOKMARKED |
| `updated_at` | TIMESTAMP | NOT NULL, auto-updated | Last status change |
| | | UNIQUE(user_id, question_id) | One row per (user, question) pair |

**Entity Class**: `com.interviewvault.entity.UserProgress`
```java
@ManyToOne(fetch = FetchType.LAZY, optional = false)
@JoinColumn(name = "user_id", nullable = false)
private User user;

@ManyToOne(fetch = FetchType.LAZY, optional = false)
@JoinColumn(name = "question_id", nullable = false)
private Question question;
```
**Java Enums**:
- `ProgressStatus`: ATTEMPTED, SOLVED, BOOKMARKED

**Purpose**: Tracks a student's progress on each question (e.g., "I've solved this", "I'm bookmarking for later").

---

### Entity Relationship Diagram (Text Form)

```
┌──────────────────────────────────────────────────────────────┐
│                    CORE ENTITIES                              │
└──────────────────────────────────────────────────────────────┘

                              ┌─────────┐
                              │  User   │
                              │ (users) │
                              └────┬────┘
                                   │
                    ┌──────────────┼──────────────┐
                    │              │              │
         SUBMITTED_BY         APPROVED_BY   (1 user → many progresses)
                    │              │              │
                    ▼              ▼              ▼
            ┌──────────────────────────┐    ┌──────────────────┐
            │       Question           │    │  UserProgress    │
            │     (questions)          │    │ (user_progress)  │
            │                          │    │                  │
            │ ├─ title                 │    │ ├─ user_id (FK)  │
            │ ├─ status                │    │ ├─ question_id   │
            │ ├─ topic_id (FK) ───┐   │    │ └─ status        │
            │ ├─ difficulty       │   │    └──────────────────┘
            │ ├─ submitted_by (FK)│   │
            │ └─ approved_by (FK) │   │
            └─────────┬───────────┘   │
                      │               │
                      │ (1 question → many progresses)
                      │
                  ┌───┴────┐
                  │         │
                  ▼         ▼
            ┌─────────┐  ┌──────────────────┐
            │  Topic  │  │ CompanyQuestion  │
            │(topics) │  │(company_question)│
            │         │  │                  │
            │ ├─ name │  │ ├─ company_id    │
            │ └─ desc │  │ └─ question_id   │
            └─────────┘  └────────┬─────────┘
                                  │
                                  ▼
                           ┌────────────────┐
                           │   Company      │
                           │  (companies)   │
                           │                │
                           │ ├─ name        │
                           │ ├─ logo_url    │
                           │ └─ description │
                           └────────────────┘
```

### Key Relationships

| From | To | Type | Notes |
|------|----|----|--------|
| `Question.topic_id` | `Topic.topic_id` | Many-to-One | Each Q has 1 topic; each topic has many Q's |
| `Question.submitted_by` | `User.user_id` | Many-to-One | Each Q submitted by 1 user |
| `Question.approved_by` | `User.user_id` | Many-to-One | Each Q approved by ≤1 admin (NULL = pending) |
| `Question` → `CompanyQuestion` | `Company` | One-to-Many (indirect) | Via join table; each Q → many companies |
| `UserProgress.user_id` | `User.user_id` | Many-to-One | Each user has many progress records |
| `UserProgress.question_id` | `Question.question_id` | Many-to-One | Each Q has many progress records (one per student) |

---

## DTO Request/Response Mappings

### Example: Question Submission Flow

**1. Frontend sends `QuestionCreateRequest`** (JSON):
```json
{
  "title": "Two Sum",
  "description": "Given an array of integers nums...",
  "topicId": 2,
  "difficulty": "EASY",
  "companyId": 1,
  "externalLink": "https://leetcode.com/..."
}
```

**2. Backend Controller** (`QuestionController.createQuestion()`)
- Receives `@RequestBody QuestionCreateRequest request`
- Routes to `QuestionService.create(request)`

**3. Backend Service** (`QuestionServiceImpl.create()`)
- Creates `Question` entity
- Sets `submitted_by = currentUser`, `status = PENDING`
- If `companyId` provided: creates `CompanyQuestion` join record
- Saves to database (PostgreSQL via Hibernate)

**4. Service returns `QuestionResponse`** (JSON):
```json
{
  "questionId": 42,
  "title": "Two Sum",
  "topicId": 2,
  "difficulty": "EASY",
  "description": "Given an array...",
  "submittedBy": "john@example.com",
  "approvedBy": null,
  "status": "PENDING",
  "companies": [
    { "companyId": 1, "name": "Amazon" }
  ],
  "createdAt": "2024-01-15T10:30:00"
}
```

### Common Request/Response Types

| Class | Location | Purpose |
|-------|----------|---------|
| `QuestionCreateRequest` | `dto/request/` | User submits a new question |
| `QuestionUpdateRequest` | `dto/request/` | Admin/author edits a question |
| `QuestionResponse` | `dto/response/` | API returns question details |
| `QuestionDetail` | `dto/response/` | Enhanced response with nested objects |
| `UserAuthRequest` | `dto/request/` | Login credentials or OAuth token |
| `UserAuthResponse` | `dto/response/` | JWT token + user profile |
| `CompanyResponse` | `dto/response/` | Company details (id, name, logo, desc) |
| `ProgressUpdateRequest` | `dto/request/` | Student marks question as "solved" or "attempted" |

---

## Data Flow Examples

### Example 1: Admin Approves a Question
```
1. Frontend (admin console): admin clicks "Approve" on a pending question (Q#42)
   → PATCH /api/questions/42/approve

2. Controller: receives approval request
   → calls questionService.approve(42, adminUser)

3. Service:
   - Loads Question(42) from database
   - Sets approvedBy = adminUser
   - Sets status = APPROVED
   - Saves to database
   - Returns QuestionResponse with updated fields

4. Database:
   UPDATE questions 
   SET status='APPROVED', approved_by=<admin_id>, updated_at=NOW()
   WHERE question_id=42;

5. Frontend receives response, updates UI
```

### Example 2: Admin Links Question to Company
```
1. Frontend (admin console): admin selects a company from dropdown on question
   → PUT /api/questions/42 with:
   {
     "title": "Two Sum",
     "topicId": 2,
     "companyId": 1,  ← company link request
     ...
   }

2. Backend Service: update(42, QuestionUpdateRequest)
   - If companyId provided:
     * Delete all existing CompanyQuestion rows where question_id=42
     * Insert new CompanyQuestion(company_id=1, question_id=42)
   - Saves Question entity
   - Returns updated QuestionResponse

3. Database:
   DELETE FROM company_question WHERE question_id=42;
   INSERT INTO company_question(company_id, question_id) VALUES(1, 42);

4. Frontend receives response, displays "Linked to Amazon"
```

### Example 3: Student Marks Question as Solved
```
1. Frontend: student clicks "Mark as Solved" on question view
   → POST /api/questions/42/progress with:
   {
     "status": "SOLVED"
   }

2. Backend Service: updateProgress(42, userId, "SOLVED")
   - Loads or creates UserProgress record for (userId, question_id=42)
   - Sets status = SOLVED
   - Saves to database

3. Database:
   INSERT INTO user_progress(user_id, question_id, status, updated_at)
   VALUES(<userId>, 42, 'SOLVED', NOW())
   ON CONFLICT(user_id, question_id) DO UPDATE SET
     status='SOLVED', updated_at=NOW();

4. Frontend updates progress badge/chart
```

---

## Configuration & Environment

All database and security settings are in `src/main/resources/application.properties`:

```properties
# PostgreSQL Connection
spring.datasource.url=jdbc:postgresql://localhost:5432/interviewvault
spring.datasource.username=postgres
spring.datasource.password=9481

# Hibernate Schema Auto-Update
spring.jpa.hibernate.ddl-auto=update  # On startup, auto-create missing tables/columns

# JWT Token
interviewvault.jwt.secret=<YOUR_SECRET_KEY>
interviewvault.jwt.expiration-ms=86400000  # 24 hours

# OAuth2 Credentials (Google & GitHub)
spring.security.oauth2.client.registration.google.client-id=<YOUR_GOOGLE_CLIENT_ID>
spring.security.oauth2.client.registration.github.client-id=<YOUR_GITHUB_CLIENT_ID>
```

On first run:
- **Hibernate** creates all tables automatically (via `ddl-auto: update`)
- **`data.sql`** loads sample topics, companies, and questions
- **`DataSeeder`** creates the first admin account

---

## Querying Patterns

### Spring Data JPA Repositories
```java
public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findByTopic(Topic topic);
    List<Question> findByStatusAndTopic(QuestionStatus status, Topic topic);
    Page<Question> findAll(Specification<Question> spec, Pageable pageable);
}

public interface CompanyQuestionRepository extends JpaRepository<CompanyQuestion, Long> {
    List<CompanyQuestion> findByQuestion_QuestionId(Long questionId);
    List<CompanyQuestion> findByCompany_CompanyId(Long companyId);
}

public interface UserProgressRepository extends JpaRepository<UserProgress, Long> {
    UserProgress findByUser_UserIdAndQuestion_QuestionId(Long userId, Long questionId);
    List<UserProgress> findByUser_UserId(Long userId);
}
```

### Dynamic Filtering Example
Questions can be filtered by topic, difficulty, company, and status using `QuestionSpecification`:
```java
Specification<Question> spec = QuestionSpecification
    .withTopic(2)
    .and(QuestionSpecification.withDifficulty(Difficulty.MEDIUM))
    .and(QuestionSpecification.withCompany(1));
Page<Question> results = questionRepository.findAll(spec, PageRequest.of(0, 20));
```

## Prerequisites

- Java 17+
- Maven 3.9+
- PostgreSQL 14+ running locally (or update `application.yml`)

## Setup

1. Create the database:
   ```sql
   CREATE DATABASE interviewvault;
   ```
2. Set environment variables (or edit `application.yml` directly):
   ```
   DB_USERNAME=postgres
   DB_PASSWORD=postgres
   JWT_SECRET=<any-long-random-string>
   ADMIN_EMAIL=admin@interviewvault.com
   ADMIN_PASSWORD=Admin@123
   ```
3. Run it:
   ```
   mvn spring-boot:run
   ```
   Hibernate `ddl-auto: update` will create all tables automatically on first run.
   `src/main/resources/data.sql` is also executed on startup to load the shared dummy dataset.
   `DataSeeder` will also create the first ADMIN account on startup (see credentials above) —
   public `/api/auth/register` only ever creates STUDENT accounts, so this is the one bootstrap
   admin you use to log in and start approving/curating content.

## OAuth2 (Google + GitHub) setup

InterviewVault supports three ways to sign in: local email/password, Google, and GitHub.
OAuth2 users are auto-provisioned as STUDENT accounts on first login (no separate register step).

1. **Google** — create an OAuth Client ID at https://console.cloud.google.com/apis/credentials
   (type: Web application). Authorized redirect URI:
   `http://localhost:8080/login/oauth2/code/google`
2. **GitHub** — create an OAuth App at https://github.com/settings/developers.
   Authorization callback URL: `http://localhost:8080/login/oauth2/code/github`
3. Set the four env vars: `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET`.
4. Also set `FRONTEND_URL` (defaults to `http://localhost:4200`) — after a successful OAuth2
   login the backend redirects the browser to `${FRONTEND_URL}/oauth2/redirect?token=<jwt>`.
   The Angular app's `Oauth2RedirectComponent` reads that `token` query param, stores it exactly
   like a normal login, and calls `GET /api/auth/me` to load the profile.

> Note: GitHub only exposes an account's email in the OAuth profile if the user has a
> public (or "primary, verified") email on their GitHub account. If it's private, login
> will fail with a clear error asking them to make it public, or to use Google/local login instead.

## Troubleshooting: "many errors" / admin panel broken / Postman shows an HTML page

If you added the OAuth2 update to a database that already had data (e.g. your seeded
admin account), you may be hitting one or both of these:

**1. Postman/curl showing an HTML login form instead of JSON on a 401.**
Fixed as of this version — `RestAuthenticationEntryPoint` and `RestAccessDeniedHandler`
now make every unauthenticated/unauthorized request return plain JSON, never the
auto-generated OAuth2 login page. Make sure you've pulled the latest `SecurityConfig`,
`RestAuthenticationEntryPoint`, and `RestAccessDeniedHandler`.

**2. Almost everything failing (pending approvals, all questions, admin panel, etc.)**
This version added a `provider` column to `users` as `NOT NULL`. If your `users` table
already had rows before this change, Hibernate's `ddl-auto: update` **cannot** add a
`NOT NULL` column to a non-empty table — Postgres rejects it, and depending on your
Hibernate version this can either fail startup outright or leave the schema out of sync,
breaking anything that touches `users` (which includes every question read, since
questions carry `submitted_by`/`approved_by`).

Fix it by hand, once, with:
```sql
ALTER TABLE users ADD COLUMN IF NOT EXISTS provider VARCHAR(20) NOT NULL DEFAULT 'LOCAL';
ALTER TABLE users ALTER COLUMN password_hash DROP NOT NULL;
```
Then restart the backend. (If this is still throwaway dev data, it's also fine to just
`DROP TABLE users CASCADE;` — or drop the whole database — and let Hibernate recreate
everything cleanly on next startup, then re-add your companies/topics/questions.)

**3. Deleting a Company or Topic fails / does nothing visible.**
This is expected if that company or topic is still referenced by an existing question
(a foreign key constraint blocks the delete). As of this version, that now surfaces as a
clear 409 error message instead of a generic 500 — remove or reassign the linked
question(s) first, then delete the company/topic.

**4. Google/GitHub login "not working".**
This is expected until you set real credentials — the defaults in `application.yml` are
placeholder strings (`your-google-client-id`, etc.). See the OAuth2 setup section above.

**5. Global search / dashboard showing nothing.**
Usually a symptom of #2 above (broken `users` schema making all question reads throw).
Fix the schema first, then re-check.

## API Reference

### Auth
| Method | Endpoint | Description |
|---|---|---|
| POST | `/api/auth/register` | Student self-registration (local) |
| POST | `/api/auth/login` | Local email/password login, returns a JWT |
| GET | `/api/auth/me` *(auth required)* | Current user's profile — used to rehydrate on refresh / after OAuth2 |
| GET | `/oauth2/authorization/google` | Redirect the browser here to start Google login |
| GET | `/oauth2/authorization/github` | Redirect the browser here to start GitHub login |

### Companies (public read)
| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/companies` | List all companies |
| GET | `/api/companies/search?keyword=` | Search companies by name |
| GET | `/api/companies/{companyId}` | Company detail |

### Topics (public read)
| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/topics` | List all topics |

### Questions (public read + authenticated submit)
| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/companies/{companyId}/questions?topicId=&difficulty=` | Approved questions for a company, filterable by topic & difficulty |
| GET | `/api/questions/search?keyword=` | Search approved questions by title |
| GET | `/api/questions/{questionId}` | Full LeetCode-style detail view |
| POST | `/api/questions` *(auth required)* | Student submits a new question → status `PENDING` |

### Progress (authenticated)
| Method | Endpoint | Description |
|---|---|---|
| POST | `/api/progress` | Mark a question `ATTEMPTED` / `SOLVED` / `BOOKMARKED` |
| GET | `/api/progress/me` | Current user's full progress list |
| GET | `/api/progress/me/summary` | Counts by status |
| DELETE | `/api/progress/{questionId}` | Remove a progress entry |

### Admin (`ROLE_ADMIN` only)
| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/admin/questions` | Every question regardless of status - for direct admin management |
| POST | `/api/admin/questions` | Admin authors a question directly - status `APPROVED` immediately, no review queue |
| GET | `/api/admin/questions/pending` | Review queue |
| PUT | `/api/admin/questions/{id}/approve` | Approve (blocked if a duplicate is detected) |
| PUT | `/api/admin/questions/{id}/reject` | Reject, with optional `{ "reason": "..." }` body |
| PUT | `/api/admin/questions/{id}` | Direct edit — no approval workflow needed |
| DELETE | `/api/admin/questions/{id}` | Remove a question |
| POST | `/api/admin/questions/{id}/link-company/{companyId}` | Link an existing question to another company that also asks it |
| POST / PUT / DELETE | `/api/admin/companies[/**]` | Company CRUD |
| POST / PUT / DELETE | `/api/admin/topics[/**]` | Topic CRUD |

### Auth header
```
Authorization: Bearer <jwt-token-from-login-or-register>
```

## Notes / MVP scope reminders

- No compiler integration — `externalLink` on a Question is meant to be surfaced by the
  frontend as a "Solve" button that opens LeetCode/Codeforces/HackerEarth in a new tab.
- Duplicate detection (FR-10) is a simple title+company match against already-approved
  questions, checked at approval time — not AI-based, by design, per the SRS scope.
- `ddl-auto: update` is fine for the 2-week MVP; swap to Flyway/Liquibase migrations
  before any production use.

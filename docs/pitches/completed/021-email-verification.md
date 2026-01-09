---
pitch_id: "021"
title: "Email Verification on Signup"
created_at: "2025-01-06"
author: "product-planner"
track: "standard"
branch: "pitch/021-email-verification"
worktree: "../signal-flare-pitch-021"

workflow:
  phase: "INTEGRATION"
  steps_completed:
    - "problem-definition"
    - "appetite-setting"
    - "solution-design"
    - "rabbit-holes"
    - "no-gos"
    - "planning-complete"
    - "architecture-design"
    - "ui-design"
    - "backend-implementation"
    - "frontend-implementation"
  current_step: "integration"
  current_agent: "integrator"
  last_updated: "2026-01-07T01:00:00"

input_documents:
  - path: "docs/pitches/completed/001-user-auth.md"
    type: "reference"
---
# Email Verification on Signup Pitch

> **Pitch ID**: 021
> **Created**: 2025-01-06
> **Author**: product-planner
> **Track**: 📋 Standard

## Status

- [X] Shaping (Planning)
- [X] Shaped (Planning Complete)
- [X] Building (Development) ← **CURRENT**
- [ ] Shipped (Deployed)

---

## Problem (Problem Definition)

**Why is this feature needed?**

### Current Situation

- Users can sign up with any email address without verification
- No validation that users own the email addresses they register with
- Potential for fake accounts or typos in email addresses

### User Pain Points

- Organization owners cannot trust that invited members are who they claim to be
- Password reset functionality (future) would be insecure without email verification
- No way to communicate with users if email is incorrect

### What happens if not resolved?

- **Security Risk**: Malicious actors could create accounts with other people's emails
- **Data Integrity**: Typos in emails lead to orphaned accounts
- **Trust Issue**: Organization owners lack confidence in member authenticity
- **Future Blockers**: Cannot implement password reset, email notifications, or other email-dependent features

---

## Appetite (Investment Scope)

| Item                 | Content                |
| -------------------- | ---------------------- |
| **Scale**      | Small Batch (1-2 days) |
| **Priority**   | P1 (High)              |
| **Complexity** | Medium                 |
| **Track**      | Standard (1-3 days)    |

### Key Decisions Made

| Decision                    | Choice        | Rationale                                      |
| --------------------------- | ------------- | ---------------------------------------------- |
| **Verification Flow** | Blocking      | Email verification required before login       |
| **Token Expiration**  | 24 hours      | Balance between security and user convenience  |
| **Resend Cooldown**   | 5 minutes     | Prevent spam while allowing legitimate retries |
| **Existing Users**    | Auto-verified | No disruption to current users                 |
| **Email Service**     | Resend        | External service for reliable delivery         |

---

## Solution (Solution)

### Core Features

1. **Email Verification Link**: Send verification link via Resend service on signup
2. **Blocking Verification Flow**: Users cannot login until email is verified
3. **Verification Pending Screen**: Show clear instructions after signup
4. **Resend Functionality**: Allow resending with 5-minute cooldown
5. **Token Expiration Handling**: Clear messaging when link expires (24h)
6. **Existing User Migration**: Auto-mark existing users as verified

### User Flow (Detailed)

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        SIGNUP FLOW (Blocking)                           │
└─────────────────────────────────────────────────────────────────────────┘

[User visits Signup Page]
          │
          ▼
[Fills form: email, password, name, etc.]
          │
          ▼
[Submits signup form]
          │
          ▼
┌─────────────────────────────────────┐
│ Backend:                            │
│ 1. Create user (email_verified=false)│
│ 2. Generate verification token      │
│ 3. Send email via Resend            │
│ 4. Return success (no JWT issued)   │
└─────────────────────────────────────┘
          │
          ▼
[Redirect to Verification Pending Page]
          │
          ├──────────────────────────────────┐
          │                                  │
          ▼                                  ▼
[User checks email]              [User clicks "Resend"]
          │                                  │
          │                        ┌────────────────────┐
          │                        │ Cooldown check:    │
          │                        │ - If < 5min: show  │
          │                        │   remaining time   │
          │                        │ - If >= 5min: send │
          │                        │   new email        │
          │                        └────────────────────┘
          │                                  │
          ▼                                  │
[Clicks verification link]◄──────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ Backend validates token:            │
│ - Token exists?                     │
│ - Not expired (24h)?                │
│ - Not already used?                 │
└─────────────────────────────────────┘
          │
          ├─── Invalid/Expired ───► [Show Error Page with Resend option]
          │
          ▼ Valid
┌─────────────────────────────────────┐
│ Backend:                            │
│ 1. Set email_verified = true        │
│ 2. Invalidate token                 │
│ 3. Redirect to success page         │
└─────────────────────────────────────┘
          │
          ▼
[Verification Success Page]
          │
          ▼
[User clicks "Go to Login"]
          │
          ▼
[Login Page] → [Normal login flow] → [Dashboard]
```

### Login Flow (With Verification Check)

```
[User attempts login]
          │
          ▼
[Backend validates credentials]
          │
          ├─── Invalid credentials ───► [Show error: "Incorrect email or password"]
          │
          ▼ Valid
[Check email_verified status]
          │
          ├─── Not verified ───► [Return error: "EMAIL_NOT_VERIFIED"]
          │                              │
          │                              ▼
          │                     [Frontend shows "Email not verified" message]
          │                     [Link to Resend Verification page]
          │
          ▼ Verified
[Issue JWT token]
          │
          ▼
[Redirect to Dashboard]
```

### Text Wireframes

#### 1. Signup Form (Modified)

```
┌─────────────────────────────────────────────────────────────────┐
│ [Logo]                                                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                    Create New Organization                      │
│                    Get started in just 2 steps                  │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │  Step 1: Account    ●────────○  Step 2: Organization │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │ Email                                               │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ 📧  your@email.com                              │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │ ⓘ You'll need to verify this email before logging in│     │
│     │                                                     │     │
│     │ Password                                            │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ 🔒  ••••••••                                    │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ Name                                                │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ 👤  John Doe                                    │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ Title (optional)                                    │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │     Engineering Manager                         │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │              [ Next ]                           │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │                    ← Back                           │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

Interactions:
- Email field: Shows hint about verification requirement
- Form submission: Redirects to Verification Pending page (not dashboard)

State Changes:
- Loading: Button shows spinner, form disabled
- Error: Inline error messages under fields
```

#### 2. Verification Pending Page (NEW)

```
┌─────────────────────────────────────────────────────────────────┐
│ [Logo]                                                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                         ┌─────────┐                             │
│                         │  ✉️📬   │                             │
│                         └─────────┘                             │
│                                                                 │
│                    Check Your Email                             │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │                                                     │     │
│     │  We've sent a verification link to:                 │     │
│     │                                                     │     │
│     │          john.doe@example.com                       │     │
│     │                                                     │     │
│     │  Click the link in the email to verify your         │     │
│     │  account and start using Signal Flare.              │     │
│     │                                                     │     │
│     │  ─────────────────────────────────────────────────  │     │
│     │                                                     │     │
│     │  ⓘ The link will expire in 24 hours                 │     │
│     │                                                     │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │ Didn't receive the email?                           │     │
│     │                                                     │     │
│     │ • Check your spam folder                            │     │
│     │ • Make sure john.doe@example.com is correct         │     │
│     │                                                     │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │          [ Resend Verification Email ]          │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │        Wrong email? Start over                      │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
│                    Already verified? Log in                     │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

URL: /verify-email/pending?email=john.doe@example.com

Interactions:
- "Resend Verification Email" button:
  - If cooldown active: Show "Resend available in X:XX" (disabled)
  - If cooldown passed: Send new email, show success toast
- "Start over" link: Returns to signup page
- "Log in" link: Goes to login page

State Changes:
- Resend Loading: Button shows spinner
- Resend Success: Toast "Verification email sent!"
- Resend Cooldown: Button disabled with countdown timer
- Resend Error: Toast "Failed to send email. Please try again."
```

#### 3. Verification Success Page (NEW)

```
┌─────────────────────────────────────────────────────────────────┐
│ [Logo]                                                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                         ┌─────────┐                             │
│                         │   ✅    │                             │
│                         └─────────┘                             │
│                                                                 │
│                    Email Verified!                              │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │                                                     │     │
│     │  Your email has been successfully verified.         │     │
│     │                                                     │     │
│     │  You can now log in and start using Signal Flare.   │     │
│     │                                                     │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │              [ Go to Login ]                    │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

URL: /verify-email/success

Interactions:
- "Go to Login" button: Redirects to /login
- Auto-redirect after 5 seconds (optional enhancement)
```

#### 4. Verification Failed/Expired Page (NEW)

```
┌─────────────────────────────────────────────────────────────────┐
│ [Logo]                                                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                         ┌─────────┐                             │
│                         │   ⚠️    │                             │
│                         └─────────┘                             │
│                                                                 │
│                  Verification Link Expired                      │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │                                                     │     │
│     │  This verification link has expired or is invalid.  │     │
│     │                                                     │     │
│     │  Verification links are valid for 24 hours.         │     │
│     │                                                     │     │
│     │  Please request a new verification email below.     │     │
│     │                                                     │     │
│     │ ─────────────────────────────────────────────────── │     │
│     │                                                     │     │
│     │ Email                                               │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ 📧  your@email.com                              │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │          [ Send New Verification Link ]         │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
│                    Back to Login                                │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

URL: /verify-email/expired?token=xxx (token for pre-filling email if possible)

Interactions:
- Email input: Required for resend (pre-filled if available from token)
- "Send New Verification Link" button: Triggers resend flow
- "Back to Login" link: Returns to login page

State Changes:
- Loading: Button shows spinner
- Success: Redirect to Verification Pending page
- Error (email not found): "No account found with this email"
- Error (already verified): "This email is already verified. Go to login."
- Cooldown: "Please wait X minutes before requesting another email"
```

#### 5. Login Page (Modified - Error State)

```
┌─────────────────────────────────────────────────────────────────┐
│ [Logo]                                                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                       Welcome Back                              │
│                    Sign in to continue                          │
│                                                                 │
│     ┌─────────────────────────────────────────────────────┐     │
│     │                                                     │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ ⚠️ Email not verified                           │ │     │
│     │ │                                                 │ │     │
│     │ │ Please verify your email before logging in.    │ │     │
│     │ │ Check your inbox or [resend verification email] │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ Email                                               │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ 📧  john.doe@example.com                        │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ Password                                            │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │ 🔒  ••••••••                                    │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     │ ┌─────────────────────────────────────────────────┐ │     │
│     │ │              [ Sign In ]                        │ │     │
│     │ └─────────────────────────────────────────────────┘ │     │
│     │                                                     │     │
│     └─────────────────────────────────────────────────────┘     │
│                                                                 │
│              Don't have an account? Sign up                     │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘

State: EMAIL_NOT_VERIFIED error from backend

Interactions:
- "resend verification email" link:
  - Opens modal or redirects to resend page with email pre-filled
- Error alert: Shown only when EMAIL_NOT_VERIFIED error received
```

#### 6. Verification Email Template

```
┌─────────────────────────────────────────────────────────────────┐
│ From: Signal Flare <noreply@signalflare.app>                    │
│ Subject: Verify your email for Signal Flare                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│                      [Signal Flare Logo]                        │
│                                                                 │
│  ───────────────────────────────────────────────────────────── │
│                                                                 │
│  Hi John,                                                       │
│                                                                 │
│  Welcome to Signal Flare! Please verify your email address      │
│  to complete your registration.                                 │
│                                                                 │
│           ┌────────────────────────────────┐                    │
│           │    [ Verify Email Address ]    │                    │
│           └────────────────────────────────┘                    │
│                                                                 │
│  Or copy and paste this link into your browser:                 │
│  https://signal-flare.koyeb.app/verify-email?token=abc123...    │
│                                                                 │
│  This link will expire in 24 hours.                             │
│                                                                 │
│  If you didn't create an account with Signal Flare, you can     │
│  safely ignore this email.                                      │
│                                                                 │
│  ───────────────────────────────────────────────────────────── │
│                                                                 │
│  Need help? Contact us at support@signalflare.app               │
│                                                                 │
│  © 2025 Signal Flare. All rights reserved.                      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Rabbit Holes (Pitfalls to Avoid)

> Areas that can become complex or time-consuming during development

### Must Avoid

- **Custom Email Server**: Do NOT build custom SMTP integration. Use Resend API only.
- **Email Template Engine**: Keep email templates simple (HTML string). No complex templating system.
- **Token Encryption Complexity**: Use simple secure random token (UUID + secrets). No JWT for verification tokens.
- **Rate Limiting Infrastructure**: Simple in-memory or DB-based cooldown tracking. No Redis dependency for MVP.
- **Email Change Flow**: Out of scope. Users cannot change email in this pitch.
- **Multiple Email Support**: One email per account only. No secondary emails.

### Time Traps to Watch

- **Email Deliverability Testing**: Trust Resend's deliverability. Don't spend time on SPF/DKIM configuration.
- **Perfect Email Design**: Use simple, functional email template. No complex responsive design.
- **Edge Case Over-engineering**: Focus on happy path first. Handle edge cases minimally.

---

## No-gos (Out of Scope)

> Items **explicitly excluded** from this Pitch

| Exclusion                                  | Reason                                     |
| ------------------------------------------ | ------------------------------------------ |
| SMS verification                           | Email only for this phase                  |
| Magic link login                           | Separate feature, different security model |
| Email change verification                  | Requires additional flow, future pitch     |
| Password reset                             | Separate feature (Pitch TBD)               |
| Welcome email (separate from verification) | Can be added later                         |
| Email preferences/unsubscribe              | No other emails yet                        |
| Custom email domains per organization      | Enterprise feature                         |
| Verification reminder emails               | Keep simple for MVP                        |
| Admin force-verify users                   | Manual DB operation if needed              |

---

## Technical Notes

> **Architecture Document**: `docs/architecture/021-email-verification.md` - Complete technical design with ADRs, API contracts, and implementation details.

### Data Model Changes

#### 1. User Model (Modify)

```python
# backend/app/models/user.py

class User(Base):
    __tablename__ = "users"

    # ... existing fields ...

    # NEW FIELD
    email_verified: Mapped[bool] = mapped_column(
        Boolean,
        default=False,
        nullable=False,
        server_default="false"
    )
```

#### 2. EmailVerificationToken Model (NEW)

```python
# backend/app/models/email_verification.py

class EmailVerificationToken(Base):
    __tablename__ = "email_verification_tokens"

    id: Mapped[int] = mapped_column(primary_key=True, index=True)
    user_id: Mapped[int] = mapped_column(ForeignKey("users.id"), nullable=False)
    token: Mapped[str] = mapped_column(String(255), unique=True, index=True, nullable=False)
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True),
        default=lambda: datetime.now(UTC),
        nullable=False
    )
    expires_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True),
        nullable=False
    )
    used_at: Mapped[datetime | None] = mapped_column(
        DateTime(timezone=True),
        nullable=True
    )

    # Relationship
    user: Mapped["User"] = relationship("User", back_populates="verification_tokens")
```

#### 3. Database Schema

```sql
-- Alembic migration

-- Modify users table
ALTER TABLE users ADD COLUMN email_verified BOOLEAN NOT NULL DEFAULT false;

-- Update existing users to be verified (migration)
UPDATE users SET email_verified = true WHERE id > 0;

-- Create verification tokens table
CREATE TABLE email_verification_tokens (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    token VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    used_at TIMESTAMP WITH TIME ZONE
);

CREATE INDEX ix_email_verification_tokens_token ON email_verification_tokens(token);
CREATE INDEX ix_email_verification_tokens_user_id ON email_verification_tokens(user_id);
```

### API Endpoints

| Method | Endpoint                                | Description               | Auth Required               |
| ------ | --------------------------------------- | ------------------------- | --------------------------- |
| GET    | `/api/v1/auth/verify-email?token=xxx` | Verify email with token   | No                          |
| POST   | `/api/v1/auth/resend-verification`    | Resend verification email | No (requires email in body) |

#### API Contracts

```python
# POST /api/v1/auth/register (MODIFIED)
# Request: Same as before
# Response: Changed - no token returned

class RegisterResponse(BaseModel):
    message: str = "Verification email sent"
    email: str  # For display on pending page

# Response changes:
# - 201: User created, verification email sent (no JWT)
# - 400: EMAIL_ALREADY_EXISTS


# GET /api/v1/auth/verify-email?token=xxx
# Response:

class VerifyEmailResponse(BaseModel):
    message: str = "Email verified successfully"

# Response codes:
# - 200: Email verified
# - 400: INVALID_TOKEN (malformed)
# - 400: TOKEN_EXPIRED
# - 400: TOKEN_ALREADY_USED
# - 400: EMAIL_ALREADY_VERIFIED


# POST /api/v1/auth/resend-verification
# Request:

class ResendVerificationRequest(BaseModel):
    email: EmailStr

# Response:

class ResendVerificationResponse(BaseModel):
    message: str = "Verification email sent"
    cooldown_seconds: int = 0  # 0 if no cooldown, >0 if need to wait

# Response codes:
# - 200: Email sent (or already verified - same response for security)
# - 429: COOLDOWN_ACTIVE (with retry_after header)


# POST /api/v1/auth/login (MODIFIED)
# New error response:
# - 403: EMAIL_NOT_VERIFIED (new error code)
```

### Resend Service Integration

```python
# backend/app/services/email.py

from resend import Resend
from app.core.config import settings

class EmailService:
    def __init__(self):
        self.client = Resend(api_key=settings.RESEND_API_KEY)
        self.from_email = settings.EMAIL_FROM  # "Signal Flare <noreply@signalflare.app>"

    async def send_verification_email(
        self,
        to_email: str,
        user_name: str,
        verification_url: str
    ) -> bool:
        """Send email verification link via Resend."""
        html_content = self._render_verification_template(user_name, verification_url)

        try:
            self.client.emails.send({
                "from": self.from_email,
                "to": to_email,
                "subject": "Verify your email for Signal Flare",
                "html": html_content
            })
            return True
        except Exception as e:
            logger.error(f"Failed to send verification email: {e}")
            return False
```

#### Environment Variables (NEW)

```env
# .env
RESEND_API_KEY=re_xxxxxxxxxxxx
EMAIL_FROM="Signal Flare <noreply@signalflare.app>"
FRONTEND_URL=https://signal-flare.koyeb.app
VERIFICATION_TOKEN_EXPIRY_HOURS=24
VERIFICATION_RESEND_COOLDOWN_MINUTES=5
```

### Migration Strategy for Existing Users

```python
# Alembic migration: versions/xxx_add_email_verification.py

def upgrade():
    # 1. Add email_verified column with default false
    op.add_column('users', sa.Column('email_verified', sa.Boolean(),
                                      nullable=False, server_default='false'))

    # 2. Update ALL existing users to verified=true
    op.execute("UPDATE users SET email_verified = true")

    # 3. Create verification tokens table
    op.create_table('email_verification_tokens', ...)

def downgrade():
    op.drop_table('email_verification_tokens')
    op.drop_column('users', 'email_verified')
```

### Frontend Routes (NEW)

| Route                     | Component              | Description                |
| ------------------------- | ---------------------- | -------------------------- |
| `/verify-email/pending` | `VerifyEmailPending` | Post-signup waiting screen |
| `/verify-email/success` | `VerifyEmailSuccess` | Verification success       |
| `/verify-email`         | `VerifyEmail`        | Token verification handler |
| `/verify-email/expired` | `VerifyEmailExpired` | Expired token + resend     |

### Security Considerations

1. **Token Generation**: Use `secrets.token_urlsafe(32)` for cryptographically secure tokens
2. **Token Storage**: Store hashed token in DB (optional for MVP, plain is acceptable)
3. **Rate Limiting**: 5-minute cooldown between resend requests per email
4. **Information Disclosure**: Same response for "email not found" and "email sent" to prevent enumeration
5. **Token Single Use**: Mark token as used after verification (prevent replay)

---

## UI Design

> **Design System Reference**: `docs/design-system.md` (Sections 5.1-5.6, 6.1)
> **Existing Pattern Reference**: `frontend/src/views/Login.tsx`, `frontend/src/views/NewOrgSignup.tsx`

### Design Principles for Email Verification Flow

1. **Clear Communication**: Every screen clearly explains what the user needs to do
2. **Helpful Feedback**: Success, error, and waiting states all have appropriate visual cues
3. **Consistent Patterns**: Reuse existing auth page components and styles
4. **Accessible**: All states meet WCAG AA standards for contrast and keyboard navigation

---

### 1. SignupPage - Modified (Email Verification Notice)

**Component**: Existing `NewOrgSignup.tsx` (Step 1)

**Modification**: Add verification notice under email field

#### Ant Design Component Mapping

| UI Element          | Ant Design Component | Props/Config                                              | Design System Ref                      |
| ------------------- | -------------------- | --------------------------------------------------------- | -------------------------------------- |
| Email Input         | Input                | size="large", prefix={MailOutlined}                       | 5.2 Input Field                        |
| Verification Notice | Alert                | type="info", showIcon, message="You'll need to verify..." | 5.6 Notification Banner (Info variant) |

#### Component Structure

```tsx
<Form.Item
  label="Email"
  name="email"
  rules={[...]}
>
  <Input
    prefix={<MailOutlined />}
    placeholder="your@email.com"
    size="large"
  />
  <Alert
    type="info"
    showIcon
    message="You'll need to verify this email before logging in"
    style={{ marginTop: 8 }}
    banner
  />
</Form.Item>
```

#### State Management

- **Default**: Show info alert below email field
- **No change to form submission flow** (modification happens on backend)

---

### 2. VerifyEmailPending - NEW Page

**Purpose**: Post-signup waiting screen - shows after successful signup

**Route**: `/verify-email/pending?email={email}`

**Layout**: Auth page container (centered card, 400px width)

#### Ant Design Component Mapping

| UI Element      | Ant Design Component    | Props/Config                             | Design System Ref  |
| --------------- | ----------------------- | ---------------------------------------- | ------------------ |
| Page Container  | div.auth-page-container | (existing pattern)                       | 6.1 Auth Pages     |
| Card Container  | Card                    | className="auth-card"                    | 5.4 Card           |
| Icon            | MailOutlined            | style={{ fontSize: 64, color: primary }} | -                  |
| Title           | Typography.Title        | level={2}                                | 3.2 Heading 2      |
| Email Display   | Typography.Text         | strong, style={{ fontSize: 16 }}         | 3.2 Body Large     |
| Description     | Typography.Paragraph    | type="secondary"                         | 3.2 Body           |
| Resend Button   | Button                  | type="primary", size="large", block      | 5.1 Primary Button |
| Countdown Badge | Badge                   | count={remainingTime}, showZero          | -                  |
| Links           | Typography.Link         | -                                        | 5.1 Text Button    |

#### Screen Layout

```
┌─────────────────────────────────────┐
│  [MailOutlined 64px, color #1677FF] │
│                                     │
│  Check Your Email                   │ ← H2 (30px)
│                                     │
│  We've sent a verification link to: │ ← Paragraph
│  john.doe@example.com               │ ← Text (16px, strong)
│                                     │
│  Click the link in the email to     │ ← Paragraph
│  verify your account and start      │
│  using Signal Flare.                │
│                                     │
│  ────────────────────────────────── │ ← Divider
│                                     │
│  ⓘ The link will expire in 24 hours │ ← Alert (info, small)
│                                     │
│  ────────────────────────────────── │ ← Divider
│                                     │
│  Didn't receive the email?          │ ← Text (secondary)
│                                     │
│  • Check your spam folder           │ ← ul list
│  • Make sure email is correct       │
│                                     │
│  [Resend Verification Email]        │ ← Primary Button (large)
│  (Resend available in 4:35)         │ ← Caption (Gray 500, 12px)
│                                     │
│  Wrong email? Start over            │ ← Link
│                                     │
│  Already verified? Log in           │ ← Link
└─────────────────────────────────────┘

Width: 400px
Padding: 48px 40px
```

#### State-based UI Definitions

**Default State**:

- Icon: MailOutlined, size 64px, color Primary 500 (#1677FF)
- Title: "Check Your Email"
- Email: Pre-filled from query param, strong text
- Resend button: Enabled if cooldown expired
- Countdown: Hidden if no cooldown

**Cooldown Active State** (< 5 minutes since last send):

- Resend button: `disabled={true}`
- Show countdown: "Resend available in X:XX" (Caption, Gray 500)
- Button appearance: Gray background (disabled state)

**Resend Loading State**:

- Button: `loading={true}`, text changes to "Sending..."
- All other buttons disabled

**Resend Success State**:

- Show Toast/Message: "Verification email sent!" (Success variant, 3s auto-dismiss)
- Reset countdown to 5:00
- Button disabled again

**Resend Error State**:

- Show Toast/Message: "Failed to send email. Please try again." (Error variant)
- Button re-enabled
- User can retry immediately

#### Interaction Specifications

**Resend Button Click**:

- Trigger: Button click or Enter key
- Action: POST `/api/v1/auth/resend-verification` with email
- Animation: Button loading spinner (0.15s transition)
- Feedback: Success toast or error toast
- Cooldown: Start 5-minute countdown on success

**Countdown Timer**:

- Format: "M:SS" (e.g., "4:35")
- Update: Every second
- Completion: Re-enable button, hide countdown text

**"Start over" Link**:

- Action: Navigate to `/signup`
- Behavior: Opens signup flow from beginning

**"Log in" Link**:

- Action: Navigate to `/login`
- Behavior: Opens login page

#### Accessibility Notes

- Icon has aria-label: "Email verification pending"
- Resend button has aria-label: "Resend verification email"
- Countdown has aria-live="polite" for screen reader updates
- Tab order: Resend button → Start over link → Log in link
- Focus indicator: 2px outline on all interactive elements

---

### 3. VerifyEmailSuccess - NEW Page

**Purpose**: Email verification success confirmation

**Route**: `/verify-email/success`

**Layout**: Auth page container (centered card, 400px width)

#### Ant Design Component Mapping

| UI Element     | Ant Design Component    | Props/Config                             | Design System Ref  |
| -------------- | ----------------------- | ---------------------------------------- | ------------------ |
| Page Container | div.auth-page-container | (existing pattern)                       | 6.1 Auth Pages     |
| Card Container | Card                    | className="auth-card"                    | 5.4 Card           |
| Icon           | CheckCircleFilled       | style={{ fontSize: 64, color: success }} | -                  |
| Title          | Typography.Title        | level={2}                                | 3.2 Heading 2      |
| Description    | Typography.Paragraph    | -                                        | 3.2 Body           |
| CTA Button     | Button                  | type="primary", size="large", block      | 5.1 Primary Button |

#### Screen Layout

```
┌─────────────────────────────────────┐
│  [CheckCircleFilled 64px, #52C41A]  │
│                                     │
│  Email Verified!                    │ ← H2 (30px)
│                                     │
│  Your email has been successfully   │ ← Paragraph
│  verified.                          │
│                                     │
│  You can now log in and start using │ ← Paragraph
│  Signal Flare.                      │
│                                     │
│  [Go to Login]                      │ ← Primary Button (large, block)
└─────────────────────────────────────┘

Width: 400px
Padding: 48px 40px
Center alignment for all text
```

#### State-based UI Definitions

**Default State**:

- Icon: CheckCircleFilled, size 64px, color Success 500 (#52C41A)
- Title: "Email Verified!"
- Description: Success message
- Button: "Go to Login", Primary, large, block

**Button Hover State**:

- Background: Primary 600 (#0958D9)
- Box Shadow: 0 2px 4px rgba(0,0,0,0.1)

**Button Loading State** (during navigation):

- Button: `loading={true}` (optional, for smooth transition)

#### Interaction Specifications

**"Go to Login" Button Click**:

- Trigger: Button click or Enter key
- Action: `navigate('/login')`
- Animation: Button scale 0.98 on active (Design System 5.1)
- Feedback: Immediate navigation (no loading needed)

#### Optional Enhancement (Future)

- Auto-redirect to login after 5 seconds
- Show countdown: "Redirecting in 5 seconds..."

#### Accessibility Notes

- Icon has aria-label: "Email verified successfully"
- Button has clear label: "Go to Login"
- Tab order: Button is first focusable element
- Enter key submits form

---

### 4. VerifyEmailExpired - NEW Page

**Purpose**: Token expired or invalid - allow user to request new email

**Route**: `/verify-email/expired?token={token}`

**Layout**: Auth page container (centered card, 400px width)

#### Ant Design Component Mapping

| UI Element     | Ant Design Component      | Props/Config                             | Design System Ref       |
| -------------- | ------------------------- | ---------------------------------------- | ----------------------- |
| Page Container | div.auth-page-container   | (existing pattern)                       | 6.1 Auth Pages          |
| Card Container | Card                      | className="auth-card"                    | 5.4 Card                |
| Icon           | ExclamationCircleOutlined | style={{ fontSize: 64, color: warning }} | -                       |
| Title          | Typography.Title          | level={2}                                | 3.2 Heading 2           |
| Description    | Typography.Paragraph      | type="secondary"                         | 3.2 Body                |
| Email Input    | Input                     | size="large", prefix={MailOutlined}      | 5.2 Input Field         |
| Submit Button  | Button                    | type="primary", size="large", block      | 5.1 Primary Button      |
| Error Alert    | Alert                     | type="error", showIcon, closable         | 5.6 Notification Banner |
| Back Link      | Typography.Link           | -                                        | 5.1 Text Button         |

#### Screen Layout

```
┌─────────────────────────────────────┐
│  [ExclamationCircleOutlined 64px]   │
│  Color: #FAAD14 (Warning 500)       │
│                                     │
│  Verification Link Expired          │ ← H2 (30px)
│                                     │
│  This verification link has expired │ ← Paragraph (secondary)
│  or is invalid.                     │
│                                     │
│  Verification links are valid for   │ ← Paragraph (secondary)
│  24 hours.                          │
│                                     │
│  Please request a new verification  │ ← Paragraph (secondary)
│  email below.                       │
│                                     │
│  ────────────────────────────────── │ ← Divider
│                                     │
│  Email                              │ ← Label
│  [your@email.com]                   │ ← Input (large)
│                                     │
│  [Send New Verification Link]       │ ← Primary Button (large, block)
│                                     │
│  Back to Login                      │ ← Link
└─────────────────────────────────────┘

Width: 400px
Padding: 48px 40px
```

#### State-based UI Definitions

**Default State**:

- Icon: ExclamationCircleOutlined, size 64px, color Warning 500 (#FAAD14)
- Title: "Verification Link Expired"
- Email input: Pre-filled if token can be decoded, otherwise empty
- Button: "Send New Verification Link", enabled
- No error messages

**Input Focus State**:

- Border: Primary 500 (#1677FF)
- Box Shadow: 0 0 0 2px rgba(22,119,255,0.1)

**Form Validation Error State**:

- Email input: Border color Error 500 (#FF4D4F)
- Error message: "Please enter a valid email address" (below input, Red text, 12px)

**Submit Loading State**:

- Button: `loading={true}`, text: "Sending..."
- Input: `disabled={true}`

**Submit Success State**:

- Show Success Message: "Verification email sent!" (Toast, 3s)
- Action: Redirect to `/verify-email/pending?email={email}`

**Submit Error State - Email Not Found**:

- Show Alert: "No account found with this email" (Error Alert, closable)
- Input border: Error 500
- Button: Re-enabled
- User can edit email and retry

**Submit Error State - Already Verified**:

- Show Alert: "This email is already verified. Go to login." (Info Alert with link)
- Button: Disabled
- Show "Go to Login" link prominently

**Submit Error State - Cooldown Active**:

- Show Alert: "Please wait X minutes before requesting another email" (Warning Alert)
- Button: Disabled
- Show countdown: "Resend available in X:XX"

#### Interaction Specifications

**Form Submit**:

- Trigger: Button click or Enter key in input
- Validation: Email format validation (required, valid email)
- Action: POST `/api/v1/auth/resend-verification` with email
- Animation: Button loading spinner (0.15s transition)
- Feedback: Success redirect or error alert

**"Back to Login" Link**:

- Action: Navigate to `/login`
- Behavior: Opens login page

#### Form Validation Rules

```tsx
<Form.Item
  label="Email"
  name="email"
  rules={[
    { required: true, message: 'Please enter your email' },
    { type: 'email', message: 'Please enter a valid email address' },
  ]}
>
  <Input
    prefix={<MailOutlined />}
    placeholder="your@email.com"
    size="large"
    autoFocus
  />
</Form.Item>
```

#### Accessibility Notes

- Icon has aria-label: "Verification link expired"
- Form has proper label associations (for/id)
- Error messages have role="alert" for screen readers
- Tab order: Email input → Submit button → Back link
- Enter key submits form

---

### 5. Login Page - Modified (EMAIL_NOT_VERIFIED Error State)

**Component**: Existing `Login.tsx` + `LoginForm.tsx`

**Modification**: Add error alert when backend returns `EMAIL_NOT_VERIFIED` (403)

#### Ant Design Component Mapping

| UI Element  | Ant Design Component | Props/Config                       | Design System Ref                 |
| ----------- | -------------------- | ---------------------------------- | --------------------------------- |
| Error Alert | Alert                | type="warning", showIcon, closable | 5.6 Notification Banner (Warning) |
| Resend Link | Typography.Link      | onClick handler                    | 5.1 Text Button                   |

#### Component Structure

```tsx
// In LoginForm.tsx, above form
{emailNotVerifiedError && (
  <Alert
    type="warning"
    showIcon
    closable
    onClose={() => setEmailNotVerifiedError(false)}
    message="Email not verified"
    description={
      <>
        Please verify your email before logging in.
        Check your inbox or{' '}
        <Typography.Link onClick={handleResendClick}>
          resend verification email
        </Typography.Link>
      </>
    }
    style={{ marginBottom: 16 }}
  />
)}
```

#### State-based UI Definitions

**Default State** (No error):

- No alert shown
- Login form displayed normally

**EMAIL_NOT_VERIFIED Error State**:

- Show Warning Alert above form
- Alert: type="warning", closable, with icon
- Message: "Email not verified"
- Description: Multi-line with resend link
- Margin bottom: 16px

**Resend Link Click**:

- Action: Redirect to `/verify-email/pending?email={enteredEmail}`
- Behavior: Navigate with email pre-filled

#### Interaction Specifications

**Backend Error Handling**:

```typescript
// In LoginForm ViewModel
try {
  const response = await authService.login({ email, password });
  // ... success handling
} catch (error) {
  if (error.response?.status === 403 &&
      error.response?.data?.detail?.includes('EMAIL_NOT_VERIFIED')) {
    setEmailNotVerifiedError(true);
    setEmail(email); // Store for resend
  } else {
    message.error('Invalid email or password');
  }
}
```

**Resend Link Handler**:

```typescript
const handleResendClick = () => {
  navigate(`/verify-email/pending?email=${encodeURIComponent(email)}`);
};
```

#### Error Alert Styling

- Background: Warning 100 (#FFFBE6)
- Border Left: 4px solid Warning 500 (#FAAD14)
- Icon: ExclamationCircleOutlined, color Warning 500
- Text: Gray 900 (rgba(0,0,0,0.85))
- Link: Primary 500, underline on hover

#### Accessibility Notes

- Alert has role="alert" for screen readers
- Resend link is keyboard accessible (Tab, Enter)
- Closable "X" button has aria-label: "Close alert"
- Alert message clearly explains action needed

---

### 6. VerifyEmail - NEW Component (Token Handler)

**Purpose**: Backend handler route - validates token and redirects

**Route**: `/verify-email?token={token}`

**Component Type**: Route handler (not a full page UI)

#### Ant Design Component Mapping

| UI Element      | Ant Design Component | Props/Config                                 | Design System Ref |
| --------------- | -------------------- | -------------------------------------------- | ----------------- |
| Loading Spinner | Spin                 | size="large", tip="Verifying..."             | -                 |
| Container       | div                  | style={{ textAlign: 'center', padding: 80 }} | -                 |

#### Screen Layout (Loading State Only)

```
┌─────────────────────────────────────┐
│                                     │
│         [Spin Indicator]            │ ← Ant Design Spin (large)
│                                     │
│         Verifying...                │ ← Caption text
│                                     │
└─────────────────────────────────────┘

Center-aligned
Padding: 80px vertical
```

#### Component Logic Flow

```typescript
// VerifyEmail.tsx
useEffect(() => {
  const token = searchParams.get('token');

  if (!token) {
    navigate('/verify-email/expired');
    return;
  }

  verifyEmailToken(token)
    .then(() => {
      navigate('/verify-email/success');
    })
    .catch((error) => {
      if (error.response?.data?.detail?.includes('TOKEN_EXPIRED')) {
        navigate(`/verify-email/expired?token=${token}`);
      } else if (error.response?.data?.detail?.includes('EMAIL_ALREADY_VERIFIED')) {
        message.info('Email already verified. Please log in.');
        navigate('/login');
      } else {
        navigate(`/verify-email/expired?token=${token}`);
      }
    });
}, []);
```

#### State-based UI Definitions

**Loading State** (API call in progress):

- Show: Spin component with "Verifying..." text
- Duration: Until API response (typically < 1s)

**Success** (API returns 200):

- Action: Immediate redirect to `/verify-email/success`
- No UI shown (transition happens immediately)

**Error - Token Expired** (API returns TOKEN_EXPIRED):

- Action: Redirect to `/verify-email/expired?token={token}`

**Error - Already Verified** (API returns EMAIL_ALREADY_VERIFIED):

- Action: Show info message "Email already verified. Please log in."
- Redirect: Navigate to `/login` after 1s

**Error - Invalid Token** (API returns other error):

- Action: Redirect to `/verify-email/expired?token={token}`

#### Accessibility Notes

- Spin component has aria-label: "Verifying email address"
- Loading state announced to screen readers
- No user input required (automatic redirect)

---

### 7. Email Template (Visual Reference)

**Note**: This is an HTML email template, not a React component. Implemented in backend service.

#### Design Specifications

**Layout**: Single-column, max-width 600px, centered

**Color Palette**:

- Background: #FAFAFA (Gray 50)
- Card Background: #FFFFFF
- Primary CTA: #1677FF (Primary 500)
- Text: rgba(0,0,0,0.85)
- Secondary Text: rgba(0,0,0,0.65)

**Typography**:

- Heading: 24px, Weight 600, Color Gray 900
- Body: 16px, Weight 400, Line Height 1.6
- Footer: 12px, Color Gray 500

**Spacing**:

- Container Padding: 40px 24px
- Section Gaps: 24px
- Button Padding: 12px 32px

#### Component Structure

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Verify your email for Signal Flare</title>
</head>
<body style="margin: 0; padding: 0; background-color: #FAFAFA; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;">
  <table width="100%" cellpadding="0" cellspacing="0" style="padding: 40px 0;">
    <tr>
      <td align="center">
        <table width="600" cellpadding="0" cellspacing="0" style="background-color: #FFFFFF; border-radius: 8px; padding: 40px; max-width: 600px;">

          <!-- Logo/Header -->
          <tr>
            <td style="text-align: center; padding-bottom: 24px;">
              <h1 style="font-size: 24px; font-weight: 600; color: rgba(0,0,0,0.85); margin: 0;">
                Signal Flare
              </h1>
            </td>
          </tr>

          <!-- Divider -->
          <tr>
            <td style="border-top: 1px solid #F0F0F0; padding: 24px 0;"></td>
          </tr>

          <!-- Greeting -->
          <tr>
            <td style="padding-bottom: 16px;">
              <p style="font-size: 16px; color: rgba(0,0,0,0.85); margin: 0;">
                Hi {{user_name}},
              </p>
            </td>
          </tr>

          <!-- Body -->
          <tr>
            <td style="padding-bottom: 24px;">
              <p style="font-size: 16px; line-height: 1.6; color: rgba(0,0,0,0.85); margin: 0;">
                Welcome to Signal Flare! Please verify your email address to complete your registration.
              </p>
            </td>
          </tr>

          <!-- CTA Button -->
          <tr>
            <td style="text-align: center; padding: 24px 0;">
              <a href="{{verification_url}}"
                 style="display: inline-block; background-color: #1677FF; color: #FFFFFF; text-decoration: none; padding: 12px 32px; border-radius: 6px; font-size: 16px; font-weight: 600;">
                Verify Email Address
              </a>
            </td>
          </tr>

          <!-- Alternative Link -->
          <tr>
            <td style="padding: 16px 0;">
              <p style="font-size: 14px; line-height: 1.6; color: rgba(0,0,0,0.65); margin: 0;">
                Or copy and paste this link into your browser:
              </p>
              <p style="font-size: 14px; line-height: 1.6; color: #1677FF; word-break: break-all; margin: 8px 0 0 0;">
                {{verification_url}}
              </p>
            </td>
          </tr>

          <!-- Expiration Notice -->
          <tr>
            <td style="padding: 16px 0;">
              <p style="font-size: 14px; line-height: 1.6; color: rgba(0,0,0,0.65); margin: 0;">
                This link will expire in <strong>24 hours</strong>.
              </p>
            </td>
          </tr>

          <!-- Ignore Notice -->
          <tr>
            <td style="padding: 16px 0;">
              <p style="font-size: 14px; line-height: 1.6; color: rgba(0,0,0,0.65); margin: 0;">
                If you didn't create an account with Signal Flare, you can safely ignore this email.
              </p>
            </td>
          </tr>

          <!-- Divider -->
          <tr>
            <td style="border-top: 1px solid #F0F0F0; padding: 24px 0;"></td>
          </tr>

          <!-- Footer -->
          <tr>
            <td style="text-align: center;">
              <p style="font-size: 12px; color: rgba(0,0,0,0.45); margin: 0;">
                Need help? Contact us at support@signalflare.app
              </p>
              <p style="font-size: 12px; color: rgba(0,0,0,0.45); margin: 8px 0 0 0;">
                © 2025 Signal Flare. All rights reserved.
              </p>
            </td>
          </tr>

        </table>
      </td>
    </tr>
  </table>
</body>
</html>
```

#### Email Accessibility

- **Plain text alternative**: Include plain text version in email
- **Button alt text**: CTA button has clear text label
- **Link visibility**: Full URL shown for copy-paste
- **Dark mode support**: Uses inline styles (no external CSS)
- **Mobile responsive**: Max-width 600px, scales down on mobile

#### Template Variables (Backend)

```python
# backend/app/services/email.py
def _render_verification_template(
    user_name: str,
    verification_url: str
) -> str:
    """Render email template with variables."""
    template = """..."""  # HTML above
    return template.replace('{{user_name}}', user_name) \
                   .replace('{{verification_url}}', verification_url)
```

---

### Design System Updates (if needed)

**No new design system updates required**. All components use existing patterns:

- ✅ Auth page layout: Section 6.1 (existing)
- ✅ Button styles: Section 5.1 (existing)
- ✅ Input styles: Section 5.2 (existing)
- ✅ Alert/Banner: Section 5.6 (existing)
- ✅ Card layout: Section 5.4 (existing)
- ✅ Typography: Section 3.2 (existing)
- ✅ Color system: Section 2.3 (Semantic Colors - Success, Warning, Error)

**Reused CSS Classes**:

- `.auth-page-container` (from Login.tsx)
- `.auth-card` (from Login.tsx, NewOrgSignup.tsx)
- Ant Design theme tokens (already configured)

---

### Responsive Behavior

**Desktop (1024px+)**: All screens display at 400px card width, centered

**Mobile (< 768px)**:

- Card width: 100% (minus 16px padding on each side)
- Font sizes: Maintain desktop sizes (no scaling)
- Button: Full width (block)
- Spacing: Reduce padding from 48px to 32px

**Mobile-specific adjustments**:

```css
@media (max-width: 767px) {
  .auth-card {
    padding: 32px 24px; /* Reduce from 48px 40px */
    margin: 16px;       /* Side margins */
  }

  .auth-page-container {
    padding: 24px 16px; /* Reduce container padding */
  }
}
```

---

### Accessibility Checklist

- [X] All pages have clear focus indicators (2px outline)
- [X] Tab order is logical: Primary CTA → Secondary actions → Links
- [X] Color contrast meets WCAG AA (4.5:1 minimum)
- [X] Icons have aria-labels for screen readers
- [X] Form labels properly associated (for/id)
- [X] Error messages have role="alert"
- [X] Loading states announced to screen readers (aria-live)
- [X] All buttons have clear text labels (no icon-only)
- [X] Touch targets minimum 44px height (large buttons)
- [X] Email input has type="email" for mobile keyboard
- [X] Enter key submits forms where appropriate
- [X] Esc key closes dismissable alerts

---

### Animation & Transitions

**Page Transitions**:

- Fade in: 200ms ease-out
- Used when: Navigating between verification screens

**Button States**:

- Hover: 150ms ease (background color change)
- Active: 100ms ease (scale to 0.98)
- Loading: Spinner rotation 1s linear infinite

**Alert Animations**:

- Enter: Slide down 250ms ease-out
- Exit: Fade out 150ms ease-in

**Countdown Updates**:

- No animation (instant text update)
- Updates every 1 second

**Spinner**:

- Ant Design default Spin animation (smooth rotation)

---

### Frontend Implementation Notes

**New Routes to Add**:

```tsx
// In frontend/src/App.tsx
<Route path="/verify-email/pending" element={<VerifyEmailPending />} />
<Route path="/verify-email/success" element={<VerifyEmailSuccess />} />
<Route path="/verify-email/expired" element={<VerifyEmailExpired />} />
<Route path="/verify-email" element={<VerifyEmail />} />
```

**New Component Files**:

- `frontend/src/views/VerifyEmailPending.tsx`
- `frontend/src/views/VerifyEmailSuccess.tsx`
- `frontend/src/views/VerifyEmailExpired.tsx`
- `frontend/src/views/VerifyEmail.tsx`
- `frontend/src/views/VerifyEmailPending.css` (optional, reuse auth styles)

**Updated Files**:

- `frontend/src/views/NewOrgSignup.tsx` (add Alert under email field)
- `frontend/src/components/Auth/LoginForm.tsx` (add EMAIL_NOT_VERIFIED error handling)

**TypeScript Interfaces Needed** (in `frontend/src/models/auth.ts`):

```typescript
export interface ResendVerificationRequest {
  email: string;
}

export interface ResendVerificationResponse {
  message: string;
  cooldown_seconds: number;
}

export interface VerifyEmailResponse {
  message: string;
}
```

---

## Implementation Checklist

### Planning (product-planner)

- [X] Problem definition
- [X] Appetite setting
- [X] Solution (user flow, wireframe)
- [X] Rabbit Holes & No-gos definition

### Design (software-architect + ui-ux-designer)

- [X] Architecture document
- [X] API Contract definition
- [X] UI spec
- [X] Design system update (not needed - reusing existing patterns)

### Backend (fastapi-backend)

- [x] User model update (email_verified field)
- [x] EmailVerificationToken model creation
- [x] Alembic migration (with existing user update)
- [x] Email service (Resend integration)
- [x] Verification token service
- [x] API endpoints implementation
- [x] Login flow modification
- [x] Signup flow modification
- [x] Basic unit tests (happy path) - 13 tests passing

### Frontend (frontend-senior-react)

- [X] TypeScript interface definition
- [X] VerifyEmailPending page
- [X] VerifyEmailSuccess page
- [X] VerifyEmailExpired page
- [X] VerifyEmail handler component
- [X] Login page modification (error handling)
- [X] Signup flow modification
- [X] Resend cooldown UI logic
- [ ] Basic component tests (optional)

### Integration (integrator)

- [ ] Contract verification (Backend - Frontend)
- [ ] Mock - Real API transition
- [ ] Resend service integration test
- [ ] Integration Report

### Testing (test-engineer)

- [ ] Token expiration tests
- [ ] Cooldown logic tests
- [ ] Login blocking tests
- [ ] Edge case unit tests
- [ ] Integration tests
- [ ] E2E tests (signup - verify - login flow)

### QA (qa-engineer)

- [ ] Test scenario creation
- [ ] Manual exploratory testing
- [ ] Email delivery testing (Resend)
- [ ] QA report
- [ ] Release checklist verification

---

## Agent Handoff Log

> Record of agent handoffs (auto-updated)

| Timestamp        | From            | To                  | Notes                                     |
| ---------------- | --------------- | ------------------- | ----------------------------------------- |
| 2025-01-06 12:00 | -               | product-planner     | Pitch 021 started, PLANNING phase         |
| 2025-01-06 14:00 | product-planner | architect+designer  | PLANNING complete, ready for DESIGN phase |
| 2025-01-06 15:45 | architect+designer | backend+frontend | DESIGN complete, ready for IMPLEMENTATION |
| 2026-01-07 01:00 | backend+frontend | integrator        | IMPLEMENTATION complete, ready for INTEGRATION |

---

## References

- Related Pitch: `docs/pitches/completed/001-user-auth.md`
- Resend Documentation: https://resend.com/docs
- Existing Auth Router: `backend/app/routers/auth.py`
- Existing User Model: `backend/app/models/user.py`

# Google Play Reviewer Access Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a Supabase reviewer account with premium access for Google Play testers to use during app review process.

**Architecture:** No code changes required. Create a special Supabase user account with is_premium = true flag set in the profiles table. Provide credentials via Play Store submission notes for testers to sign in and access unlimited scanning and premium features.

**Tech Stack:** Supabase (PostgreSQL), Supabase Flutter SDK

---

### Task 1: Create reviewer user account

**Files:**
- Create: `supabase/reviewer_setup.sql`
- Modify: None
- Test: Manual verification via Supabase dashboard or CLI

- [ ] **Step 1: Write the SQL script to create reviewer account**

```sql
-- Create reviewer user for Google Play testing
-- This creates a user with premium access for review purposes
-- Script deletes existing reviewer user then creates fresh one to avoid conflicts

-- Delete existing reviewer user if any (CASCADE will handle related data in profiles, tickets, etc.)
DELETE FROM auth.users WHERE email = 'reviewer@ticketscan.com';

-- Create the user in auth.users
INSERT INTO auth.users (
  instance_id,
  id,
  aud,
  role,
  email,
  encrypted_password,
  email_confirmed_at,
  recovery_sent_at,
  last_sign_in_at,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at,
  confirmation_token,
  email_change,
  email_change_token_new,
  recovery_token
)
VALUES (
  '00000000-0000-0000-0000-000000000000',
  gen_random_uuid(),
  'authenticated',
  'authenticated',
  'reviewer@ticketscan.com',
  crypt('reviewer_secure_password_2026', gen_salt('bf')),
  now(),
  now(),
  now(),
  '{"provider":"email","providers":["email"]}',
  '{"name":"Google Play Reviewer"}',
  now(),
  now(),
  '',
  '',
  '',
  ''
);

-- Update the profile to set is_premium to true
-- The handle_new_user trigger ensures a profile exists for every auth user
UPDATE public.profiles
SET is_premium = true,
    updated_at = now()
WHERE id = (
  SELECT id FROM auth.users WHERE email = 'reviewer@ticketscan.com'
);
```

- [ ] **Step 2: Run the SQL script via Supabase CLI**

Run: `supabase db execute --linked --file supabase/reviewer_setup.sql`
Expected: Success message showing 1 row deleted from auth.users (if existed) and 1 row inserted, plus 1 row updated in profiles

- [ ] **Step 3: Verify the account was created correctly**

Run: `supabase db execute --linked --sql "SELECT id, email, is_premium FROM auth.users AU JOIN public.profiles P ON AU.id = P.id WHERE AU.email = 'reviewer@ticketscan.com';"`
Expected: Returns the reviewer user with is_premium = true

- [ ] **Step 4: Commit the SQL script for reproducibility**

```bash
git add supabase/reviewer_setup.sql
git commit -m "setup: add SQL script for creating Google Play reviewer account"
```

### Task 2: Document credentials for Play Store submission

**Files:**
- Create: `docs/reviewer-credentials.md`
- Modify: None
- Test: None

- [ ] **Step 1: Create credentials documentation file**

```markdown
# Google Play Reviewer Account Credentials

## Account Information
- **Email:** reviewer@ticketscan.com
- **Password:** reviewer_secure_password_2026
- **Account Type:** Google Play Reviewer (internal testing only)

## Access Granted
- Unlimited ticket scanning (beyond free limit of 3)
- All premium features enabled
- Valid for duration of Google Play review process

## Usage Instructions
1. Install the app from the internal testing track on Google Play
2. On first launch, use the email and password above to sign in
3. The app will recognize the account as premium and grant full access
4. No additional setup required

## Security Notes
- This account is for Google Play review purposes only
- Do not use for personal receipt scanning
- Consider rotating password after review process completes
- Access can be revoked by deleting the user from Supabase auth
```

- [ ] **Step 2: Commit the documentation**

```bash
git add docs/reviewer-credentials.md
git commit -m "docs: add reviewer account credentials for Google Play submission"
```

### Task 3: Optional - Test the reviewer account

**Files:**
- Modify: None
- Create: None
- Test: Manual verification

- [ ] **Step 1: Instructions for manual testing**

```
To test the reviewer account:
1. Run the app on a device or emulator
2. Navigate to sign-in screen
3. Enter email: reviewer@ticketscan.com
4. Enter password: reviewer_secure_password_2026
5. Verify sign-in succeeds
6. Check that scanning allows more than 3 tickets
7. Verify premium features are accessible
```

- [ ] **Step 2: Record test results (to be filled by tester)**

```
Test Date: ____________
Tester: ____________
Results:
- Sign-in successful: [ ] Yes [ ] No
- Unlimited scanning works: [ ] Yes [ ] No
- Premium features accessible: [ ] Yes [ ] No
- Notes: ________________________________________________________
```

- [ ] **Step 3: Commit test documentation (if applicable)**

```bash
git add docs/reviewer-credentials.md
git commit -m "docs: add testing instructions for reviewer account"
```
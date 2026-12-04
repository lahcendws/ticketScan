-- Create reviewer user for Google Play testing
-- This creates a user with premium access for review purposes
-- Script is safe to run multiple times

-- Delete existing reviewer user if any (CASCADE will handle related data)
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
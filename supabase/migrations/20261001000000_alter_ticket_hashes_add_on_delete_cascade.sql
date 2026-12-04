-- Alter ticket_hashes foreign key to add ON DELETE CASCADE
-- This ensures that when a user is deleted, their ticket_hashes are also deleted
-- preventing foreign key constraint errors.

DO $$
BEGIN
  -- Drop the existing foreign key constraint
  IF EXISTS (
    SELECT 1
    FROM information_schema.table_constraints
    WHERE constraint_name = 'ticket_hashes_user_id_fkey'
      AND table_name = 'ticket_hashes'
      AND table_schema = 'public'
  ) THEN
    EXECUTE 'ALTER TABLE public.ticket_hashes DROP CONSTRAINT ticket_hashes_user_id_fkey';
  END IF;

  -- Add the foreign key constraint with ON DELETE CASCADE
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.table_constraints
    WHERE constraint_name = 'ticket_hashes_user_id_fkey'
      AND table_name = 'ticket_hashes'
      AND table_schema = 'public'
  ) THEN
    EXECUTE 'ALTER TABLE public.ticket_hashes ADD CONSTRAINT ticket_hashes_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE';
  END IF;
END $$;
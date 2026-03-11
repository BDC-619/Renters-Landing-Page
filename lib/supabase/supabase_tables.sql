-- Waitlist Registrations Table
-- Stores renter waitlist registrations from the landing page
CREATE TABLE IF NOT EXISTS waitlist_registrations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  suburb TEXT NOT NULL,
  phone TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Create index for email lookups (to prevent duplicates)
CREATE UNIQUE INDEX IF NOT EXISTS idx_waitlist_email_unique ON waitlist_registrations(email);

-- Create index for suburb searches
CREATE INDEX IF NOT EXISTS idx_waitlist_suburb ON waitlist_registrations(suburb);

-- Create index for created_at (for sorting)
CREATE INDEX IF NOT EXISTS idx_waitlist_created_at ON waitlist_registrations(created_at DESC);

-- Create renter_waitlist table
-- Stores renter waitlist registrations with email uniqueness enforced at DB level
CREATE TABLE IF NOT EXISTS renter_waitlist (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  suburb TEXT NOT NULL,
  phone TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Create index for suburb searches
CREATE INDEX IF NOT EXISTS idx_renter_waitlist_suburb ON renter_waitlist(suburb);

-- Create index for created_at (for sorting)
CREATE INDEX IF NOT EXISTS idx_renter_waitlist_created_at ON renter_waitlist(created_at DESC);

-- Enable Row Level Security
ALTER TABLE renter_waitlist ENABLE ROW LEVEL SECURITY;

-- Policy: Allow anonymous users to insert into renter_waitlist (public registration)
CREATE POLICY "Allow anon insert on renter_waitlist"
ON renter_waitlist
FOR INSERT
TO anon, authenticated
WITH CHECK (true);

-- Policy: Allow anonymous users to select from renter_waitlist (for duplicate checking)
CREATE POLICY "Allow anon select on renter_waitlist"
ON renter_waitlist
FOR SELECT
TO anon, authenticated
USING (true);

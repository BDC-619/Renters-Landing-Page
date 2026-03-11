-- Enable Row Level Security
ALTER TABLE waitlist_registrations ENABLE ROW LEVEL SECURITY;

-- Policy: Allow anyone to insert into waitlist (public registration form)
CREATE POLICY "Allow public insert on waitlist_registrations"
ON waitlist_registrations
FOR INSERT
TO anon, authenticated
WITH CHECK (true);

-- Policy: Allow authenticated users to read all waitlist entries
CREATE POLICY "Allow authenticated read on waitlist_registrations"
ON waitlist_registrations
FOR SELECT
TO authenticated
USING (true);

-- Policy: Allow authenticated users to update waitlist entries
CREATE POLICY "Allow authenticated update on waitlist_registrations"
ON waitlist_registrations
FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

-- Policy: Allow authenticated users to delete waitlist entries
CREATE POLICY "Allow authenticated delete on waitlist_registrations"
ON waitlist_registrations
FOR DELETE
TO authenticated
USING (true);

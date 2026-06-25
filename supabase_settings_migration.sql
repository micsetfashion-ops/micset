-- Run this in your Supabase SQL Editor to create the site settings table and add the toggles

CREATE TABLE IF NOT EXISTS site_settings (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  enable_unisex_collection boolean DEFAULT false,
  enable_solid_collection boolean DEFAULT false,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Insert a default row if the table is empty
INSERT INTO site_settings (enable_unisex_collection, enable_solid_collection)
SELECT false, false
WHERE NOT EXISTS (SELECT 1 FROM site_settings);

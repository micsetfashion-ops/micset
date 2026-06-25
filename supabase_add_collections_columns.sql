-- Run this in your Supabase SQL Editor to add the required product columns

ALTER TABLE products 
ADD COLUMN IF NOT EXISTS is_unisex BOOLEAN DEFAULT false,
ADD COLUMN IF NOT EXISTS is_solid BOOLEAN DEFAULT false;

-- This updates the schema cache just in case
NOTIFY pgrst, 'reload schema';

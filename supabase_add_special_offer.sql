-- Run this in your Supabase SQL Editor to add the required product column

ALTER TABLE products 
ADD COLUMN IF NOT EXISTS is_special_offer BOOLEAN DEFAULT false;

-- This updates the schema cache just in case
NOTIFY pgrst, 'reload schema';

-- Run this in your Supabase SQL Editor to add tracking columns to the orders table

ALTER TABLE orders
ADD COLUMN IF NOT EXISTS tracking_id TEXT;

ALTER TABLE orders
ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'Order Placed';

-- Note: The tracking_id can be populated automatically upon order insertion via a trigger or in backend code.
-- For now, if the tracking_id is empty, users can just use their `order_id` (the short id like ORD-XXX).
-- If you update `status` in the orders table, make sure to reload the schema:
NOTIFY pgrst, 'reload schema';

-- In this fork the Razorpay columns (razorpay_webhook_secret, razorpay_filter_ids) are added by 0008_razorpay.sql,
-- which deployed databases have already applied, so they aren't added again here (SQLite has no ADD COLUMN IF NOT EXISTS).
-- Razorpay payments are now stored as razorpay:pay_… / razorpay:rfnd_… (Dodo also uses pay_ ids). Rename rows the
-- earlier version stored without the prefix, so later refunds and repeat events still find them.
UPDATE payments SET id = 'razorpay:' || id WHERE provider = 'razorpay' AND id NOT LIKE 'razorpay:%';

USE paywave;
SHOW TABLES;




SELECT 'merchants' AS table_name, COUNT(*) AS total_rows FROM merchants
UNION ALL
SELECT 'campaigns', COUNT(*) FROM campaigns
UNION ALL
SELECT 'users', COUNT(*) FROM users
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'refunds', COUNT(*) FROM refunds;
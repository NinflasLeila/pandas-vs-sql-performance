-- active l'affichage du temps d'exécution
\timing on; 

-- 1. Filter age > 40
SELECT * FROM bank_marketing WHERE age > 40;

-- 2. Filter balance > 5000
SELECT * FROM bank_marketing WHERE balance > 5000;

-- 3. Filter deposit = 'yes'
SELECT * FROM bank_marketing WHERE deposit = 'yes';

-- 4. Average balance
SELECT AVG(balance) FROM bank_marketing;

-- 5. Median age (approximation pour SQLite)
SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY age) AS median_age
FROM bank_marketing;

-- 6. Group by job -> count
SELECT job, COUNT(*) FROM bank_marketing GROUP BY job;

-- 7. Group by marital -> average balance
SELECT marital, AVG(balance) FROM bank_marketing GROUP BY marital;

-- 8. Sort by balance descending
SELECT * FROM bank_marketing ORDER BY balance DESC;

-- 9. Top 10 highest duration
SELECT * FROM bank_marketing ORDER BY duration DESC LIMIT 10;

-- 10. Filter age > 30 AND balance > 3000
SELECT * FROM bank_marketing WHERE age > 30 AND balance > 3000;

-- 11. Count clients per education
SELECT education, COUNT(*) FROM bank_marketing GROUP BY education;

-- 12. Filter housing = 'yes'
SELECT * FROM bank_marketing WHERE housing = 'yes';

-- 13. Filter loan = 'yes'
SELECT * FROM bank_marketing WHERE loan = 'yes';

-- 14. Average duration per contact
SELECT contact, AVG(duration) FROM bank_marketing GROUP BY contact;

-- 15. Max balance
SELECT MAX(balance) FROM bank_marketing;

-- 16. Min age
SELECT MIN(age) FROM bank_marketing;

-- 17. Filter previous > 2
SELECT * FROM bank_marketing WHERE previous > 2;

-- 18. Filter poutcome = 'success'
SELECT * FROM bank_marketing WHERE poutcome = 'success';

-- 19. Count deposit per month
SELECT month, deposit, COUNT(*) FROM bank_marketing GROUP BY month, deposit;

-- 20. Filter campaign > 3
SELECT * FROM bank_marketing WHERE campaign > 3;

-- 21 Average balance of clients who have housing and personal loans, grouped by marital status.
SELECT marital , AVG(balance) AS avg_balance FROM bank_marketing 
WHERE housing = 'yes' AND loan = 'yes' 
GROUP BY marital ;

-- 22 Select clients whose balance is above the average balance of all clients.
SELECT * 
FROM bank_marketing
WHERE balance > (SELECT AVG(balance) FROM bank_marketing)

-- 23 For each job, calculate: The total number of clients  &  The percentage of those who subscribed to a deposit  &Then return only the top 5 jobs by subscription rate.
SELECT job , 
       COUNT(*) AS total_clients,
       SUM(CASE WHEN deposit = 'yes' THEN 1 ELSE 0 END) * 100.0 /COUNT(*) AS deposit_rate

FROM bank_marketing
GROUP BY job 
ORDER BY deposit_rate DESC
LIMIT 5;

-- 24 Average campaign duration per month for clients over 40 with previous contact > 1 and no default.
SELECT month, AVG(duration) AS avg_duration
FROM bank_marketing
WHERE age > 40
  AND previous > 1
  AND default_status = 'no'
GROUP BY month
ORDER BY avg_duration DESC;

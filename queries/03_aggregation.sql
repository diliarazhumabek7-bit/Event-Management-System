-- 03_aggregation.sql
-- 1. Әр іс-шараға тіркелгендер саны
SELECT e.event_name, COUNT(r.registration_id) AS registrations
FROM events e LEFT JOIN registrations r USING(event_id)
GROUP BY e.event_id, e.event_name ORDER BY registrations DESC;

-- 2. Билет түрлері бойынша орташа баға
SELECT e.event_name, ROUND(AVG(tt.price),2) AS avg_ticket_price
FROM events e JOIN ticket_types tt USING(event_id)
GROUP BY e.event_id, e.event_name;

-- 3. Төлем мәртебесі бойынша сомалар
SELECT payment_status, COUNT(*) AS payment_count, SUM(amount) AS total_amount
FROM payments GROUP BY payment_status;

-- 4. Санат бойынша іс-шаралар саны
SELECT c.category_name, COUNT(e.event_id) AS event_count
FROM event_categories c LEFT JOIN events e USING(category_id)
GROUP BY c.category_id, c.category_name;

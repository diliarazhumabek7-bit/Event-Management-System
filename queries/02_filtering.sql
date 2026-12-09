-- 02_filtering.sql
-- 1. Жоспарланған іс-шаралар
SELECT * FROM events WHERE status='planned';

-- 2. Бағасы 10 000 теңгеден жоғары билеттер
SELECT e.event_name, tt.type_name, tt.price
FROM ticket_types tt JOIN events e USING(event_id)
WHERE tt.price > 10000 ORDER BY tt.price DESC;

-- 3. Алматы қаласындағы орындар
SELECT * FROM venues WHERE city='Алматы';

-- 4. 2026 жылдың екінші жартысындағы іс-шаралар
SELECT event_name, start_at FROM events
WHERE start_at >= '2026-07-01' AND start_at < '2027-01-01';

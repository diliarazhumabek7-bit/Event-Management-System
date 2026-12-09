-- 01_basic_queries.sql
-- 1. Барлық іс-шаралар
SELECT * FROM events ORDER BY start_at;

-- 2. Қатысушылар тізімі
SELECT participant_id, first_name, last_name, email FROM participants;

-- 3. Билет түрлері мен бағалары
SELECT e.event_name, tt.type_name, tt.price, tt.quantity_available
FROM ticket_types tt JOIN events e ON e.event_id = tt.event_id
ORDER BY e.event_name, tt.price;

-- 4. Іс-шара өтетін орындар
SELECT e.event_name, v.venue_name, h.hall_name, v.city
FROM events e JOIN halls h ON h.hall_id=e.hall_id
JOIN venues v ON v.venue_id=h.venue_id;

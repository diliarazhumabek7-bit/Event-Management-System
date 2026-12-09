-- 04_joins.sql
-- 1. Қатысушы, іс-шара және билет
SELECT p.first_name, p.last_name, e.event_name, tt.type_name, t.ticket_code
FROM tickets t
JOIN registrations r USING(registration_id)
JOIN participants p USING(participant_id)
JOIN ticket_types tt USING(ticket_type_id)
JOIN events e ON e.event_id=r.event_id;

-- 2. Іс-шаралар және демеушілер
SELECT e.event_name, s.sponsor_name, es.investment_amount, es.sponsorship_type
FROM event_sponsors es JOIN events e USING(event_id)
JOIN sponsors s USING(sponsor_id)
ORDER BY e.event_name;

-- 3. Қызметкерлердің іс-шарадағы рөлі
SELECT e.event_name, emp.first_name, emp.last_name, emp.job_title, st.assigned_role
FROM event_staff st JOIN events e USING(event_id)
JOIN employees emp USING(employee_id);

-- 4. Іс-шара шығындары
SELECT e.event_name, ex.expense_category, ex.description, ex.amount
FROM event_expenses ex JOIN events e USING(event_id);

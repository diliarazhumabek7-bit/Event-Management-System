-- 06_business_analysis.sql
-- 1. Әр іс-шараның билет сатылымынан түскен нақты табысы
SELECT e.event_id, e.event_name,
       COALESCE(SUM(p.amount) FILTER (WHERE p.payment_status='paid'),0) AS ticket_revenue
FROM events e
LEFT JOIN registrations r USING(event_id)
LEFT JOIN payments p USING(registration_id)
GROUP BY e.event_id, e.event_name
ORDER BY ticket_revenue DESC;

-- 2. Айлар бойынша билет сатылымының динамикасы
SELECT DATE_TRUNC('month', p.payment_date)::date AS sale_month,
       SUM(p.amount) AS revenue
FROM payments p
WHERE p.payment_status='paid'
GROUP BY DATE_TRUNC('month', p.payment_date)
ORDER BY sale_month;

-- 3. Демеушілердің жалпы инвестициясы және үлесі
WITH sponsor_totals AS (
  SELECT s.sponsor_name, SUM(es.investment_amount) AS investment
  FROM sponsors s JOIN event_sponsors es USING(sponsor_id)
  GROUP BY s.sponsor_id, s.sponsor_name
)
SELECT sponsor_name, investment,
       ROUND(100.0 * investment / NULLIF(SUM(investment) OVER(),0),2) AS share_percent
FROM sponsor_totals ORDER BY investment DESC;

-- 4. Әр іс-шараның табысы, шығыны және ROI
WITH ticket_income AS (
  SELECT r.event_id, SUM(p.amount) AS amount
  FROM registrations r JOIN payments p USING(registration_id)
  WHERE p.payment_status='paid' GROUP BY r.event_id
),
sponsor_income AS (
  SELECT event_id, SUM(investment_amount) AS amount
  FROM event_sponsors GROUP BY event_id
),
costs AS (
  SELECT event_id, SUM(amount) AS amount
  FROM event_expenses GROUP BY event_id
)
SELECT e.event_name,
       COALESCE(t.amount,0) + COALESCE(s.amount,0) AS total_revenue,
       COALESCE(c.amount,0) AS total_expenses,
       ROUND(
         ((COALESCE(t.amount,0)+COALESCE(s.amount,0)-COALESCE(c.amount,0))
          / NULLIF(COALESCE(c.amount,0),0))*100, 2
       ) AS roi_percent
FROM events e
LEFT JOIN ticket_income t USING(event_id)
LEFT JOIN sponsor_income s USING(event_id)
LEFT JOIN costs c USING(event_id)
ORDER BY roi_percent DESC NULLS LAST;

-- 5. Қатысушылардың орташа бағасы
SELECT e.event_name, ROUND(AVG(f.rating),2) AS average_rating,
       COUNT(f.feedback_id) AS feedback_count
FROM events e LEFT JOIN feedback f USING(event_id)
GROUP BY e.event_id, e.event_name ORDER BY average_rating DESC NULLS LAST;

-- 6. Билет түрлері бойынша сатылған билет саны
SELECT e.event_name, tt.type_name, COUNT(t.ticket_id) AS tickets_sold
FROM ticket_types tt JOIN events e USING(event_id)
LEFT JOIN tickets t USING(ticket_type_id)
GROUP BY e.event_name, tt.ticket_type_id, tt.type_name
ORDER BY e.event_name, tickets_sold DESC;

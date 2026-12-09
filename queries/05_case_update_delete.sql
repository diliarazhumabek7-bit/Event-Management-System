-- 05_case_update_delete.sql
-- CASE: төлем жағдайын мәтінмен көрсету
SELECT payment_id, amount,
CASE
  WHEN payment_status='paid' THEN 'Төленді'
  WHEN payment_status='pending' THEN 'Күтуде'
  WHEN payment_status='failed' THEN 'Қате'
  ELSE 'Қайтарылды'
END AS status_kz
FROM payments;

-- UPDATE мысалы (қажет болса, жеке орындаңыз)
-- UPDATE events SET status='ongoing' WHERE event_id=5;

-- DELETE мысалы (тек тестілік, байланысы жоқ жазбаға қолданыңыз)
-- DELETE FROM feedback WHERE feedback_id=999;

-- Транзакциямен қауіпсіз өзгерту үлгісі
BEGIN;
UPDATE ticket_types SET price = price * 1.05 WHERE event_id=5;
-- Нәтижені тексергеннен кейін COMMIT; орнына ROLLBACK; орындауға болады.
ROLLBACK;

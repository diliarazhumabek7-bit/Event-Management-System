-- 02_insert_data.sql
INSERT INTO event_categories (category_name, description) VALUES
('Концерт', 'Музыкалық концерттер'),
('Конференция', 'Кәсіби және ғылыми конференциялар'),
('Форум', 'Қоғамдық және бизнес форумдар'),
('Көрме', 'Тақырыптық көрмелер');

INSERT INTO venues (venue_name, city, address, phone) VALUES
('Almaty Arena', 'Алматы', 'Нұркент шағынауданы, 7', '+7 727 000 00 01'),
('Congress Hall', 'Астана', 'Достық көшесі, 1', '+7 717 000 00 02'),
('Atakent Expo', 'Алматы', 'Тимирязев көшесі, 42', '+7 727 000 00 03');

INSERT INTO halls (venue_id, hall_name, capacity, hall_type) VALUES
(1, 'Main Arena', 5000, 'Arena'),
(2, 'Grand Hall', 1200, 'Conference'),
(3, 'Expo Hall A', 800, 'Exhibition');

INSERT INTO events (category_id, hall_id, event_name, description, start_at, end_at, status, budget) VALUES
(1, 1, 'Summer Music Fest', 'Жазғы музыка фестивалі', '2026-06-15 18:00', '2026-06-15 23:00', 'completed', 12000000),
(2, 2, 'Digital Future 2026', 'Цифрлық технологиялар конференциясы', '2026-07-10 09:00', '2026-07-10 18:00', 'completed', 6500000),
(3, 3, 'Business Leaders Forum', 'Кәсіпкерлер форумы', '2026-08-20 10:00', '2026-08-20 17:00', 'completed', 4000000),
(1, 1, 'Autumn Jazz Night', 'Джаз музыкасының кеші', '2026-10-12 19:00', '2026-10-12 22:00', 'completed', 5000000),
(2, 2, 'Future of Education', 'Білім беру технологиялары форумы', '2027-02-18 09:00', '2027-02-18 17:00', 'planned', 3000000);

INSERT INTO participants (first_name, last_name, email, phone) VALUES
('Aruzhan', 'Sadykova', 'aruzhan@example.com', '+77010000001'),
('Dias', 'Nurgali', 'dias@example.com', '+77010000002'),
('Amina', 'Serik', 'amina@example.com', '+77010000003'),
('Alikhan', 'Bek', 'alikhan@example.com', '+77010000004'),
('Madina', 'Omarova', 'madina@example.com', '+77010000005'),
('Timur', 'Askar', 'timur@example.com', '+77010000006'),
('Dana', 'Kairat', 'dana@example.com', '+77010000007'),
('Nurlan', 'Ilyas', 'nurlan@example.com', '+77010000008'),
('Kamila', 'Ermek', 'kamila@example.com', '+77010000009'),
('Arman', 'Tulegen', 'arman@example.com', '+77010000010');

INSERT INTO registrations (event_id, participant_id, registration_status) VALUES
(1,1,'confirmed'), (1,2,'confirmed'), (1,3,'confirmed'), (1,4,'confirmed'),
(2,1,'confirmed'), (2,5,'confirmed'), (2,6,'confirmed'),
(3,2,'confirmed'), (3,7,'confirmed'), (3,8,'confirmed'),
(4,3,'confirmed'), (4,9,'confirmed'), (4,10,'confirmed'),
(5,5,'confirmed'), (5,6,'pending');

INSERT INTO ticket_types (event_id, type_name, price, quantity_available) VALUES
(1,'Standard',8000,4000), (1,'VIP',25000,500),
(2,'Student',5000,500), (2,'Business',15000,500),
(3,'Regular',7000,700), (3,'Premium',18000,100),
(4,'Standard',10000,700), (4,'VIP',30000,100),
(5,'Early Bird',6000,600), (5,'Standard',9000,600);

INSERT INTO tickets (registration_id, ticket_type_id, ticket_code) VALUES
(1,1,'EVT-1001'), (2,1,'EVT-1002'), (3,2,'EVT-1003'), (4,2,'EVT-1004'),
(5,3,'EVT-2001'), (6,4,'EVT-2002'), (7,3,'EVT-2003'),
(8,5,'EVT-3001'), (9,6,'EVT-3002'), (10,5,'EVT-3003'),
(11,7,'EVT-4001'), (12,8,'EVT-4002'), (13,7,'EVT-4003'),
(14,9,'EVT-5001'), (15,10,'EVT-5002');

INSERT INTO payments (registration_id, amount, payment_method, payment_status, transaction_code) VALUES
(1,8000,'card','paid','TRX-001'), (2,8000,'card','paid','TRX-002'),
(3,25000,'online','paid','TRX-003'), (4,25000,'card','paid','TRX-004'),
(5,5000,'card','paid','TRX-005'), (6,15000,'online','paid','TRX-006'),
(7,5000,'cash','paid','TRX-007'), (8,7000,'card','paid','TRX-008'),
(9,18000,'online','paid','TRX-009'), (10,7000,'card','paid','TRX-010'),
(11,10000,'card','paid','TRX-011'), (12,30000,'online','paid','TRX-012'),
(13,10000,'card','paid','TRX-013'), (14,6000,'card','paid','TRX-014'),
(15,9000,'card','pending','TRX-015');

INSERT INTO sponsors (sponsor_name, contact_person, email, phone) VALUES
('TechNova', 'A. Karimov', 'contact@technova.kz', '+77020000001'),
('Qazaq Telecom', 'B. Sapar', 'info@qtelecom.kz', '+77020000002'),
('City Bank', 'D. Alim', 'partners@citybank.kz', '+77020000003'),
('Fresh Drinks', 'M. Ali', 'hello@freshdrinks.kz', '+77020000004');

INSERT INTO event_sponsors (event_id, sponsor_id, investment_amount, sponsorship_type, agreement_date) VALUES
(1,1,2500000,'Gold','2026-04-01'),
(1,4,1000000,'Silver','2026-04-10'),
(2,1,1500000,'Gold','2026-05-01'),
(2,2,1000000,'Silver','2026-05-05'),
(3,3,1800000,'Title','2026-06-01'),
(4,4,700000,'Silver','2026-08-01');

INSERT INTO employees (first_name, last_name, email, job_title, phone) VALUES
('Aidar','Kassen','aidar@ems.kz','Event Manager','+77030000001'),
('Laura','Murat','laura@ems.kz','Speaker','+77030000002'),
('Miras','Ospan','miras@ems.kz','Technical Specialist','+77030000003'),
('Aigerim','Sultan','aigerim@ems.kz','Host','+77030000004'),
('Ruslan','Akhmet','ruslan@ems.kz','Finance Manager','+77030000005'),
('Zarina','Bolat','zarina@ems.kz','Speaker','+77030000006');

INSERT INTO event_expenses (event_id, expense_category, description, amount, expense_date) VALUES
(1,'Venue','Аренда алаңы',3000000,'2026-06-01'),
(1,'Marketing','Жарнама және SMM',1200000,'2026-06-05'),
(1,'Production','Сахна және дыбыс',2500000,'2026-06-10'),
(2,'Venue','Конференц-зал',1200000,'2026-07-01'),
(2,'Catering','Кофе-брейк',800000,'2026-07-10'),
(2,'Marketing','Жарнама',500000,'2026-07-02'),
(3,'Venue','Көрме залы',700000,'2026-08-01'),
(3,'Marketing','PR науқаны',400000,'2026-08-05'),
(4,'Production','Музыкалық жабдық',1500000,'2026-10-01'),
(4,'Marketing','Жарнама',600000,'2026-10-02');

INSERT INTO event_staff (event_id, employee_id, assigned_role) VALUES
(1,1,'Coordinator'), (1,3,'Sound engineer'), (1,4,'Host'), (1,2,'Speaker'),
(2,1,'Coordinator'), (2,2,'Keynote speaker'), (2,5,'Finance'),
(3,1,'Coordinator'), (3,6,'Speaker'), (4,1,'Coordinator'), (4,4,'Host');

INSERT INTO feedback (event_id, participant_id, rating, comments) VALUES
(1,1,5,'Керемет ұйымдастырылған концерт!'),
(1,2,4,'Музыка жақсы, кіру кезегі ұзақ болды.'),
(2,1,5,'Пайдалы баяндамалар.'),
(2,5,4,'Ұйымдастыру деңгейі жоғары.'),
(3,2,5,'Кездесулер өте пайдалы болды.'),
(4,3,5,'Атмосфера тамаша!');

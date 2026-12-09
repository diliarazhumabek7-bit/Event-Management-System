-- 03_constraints.sql
-- Run after 01_create_tables.sql and 02_insert_data.sql.
ALTER TABLE halls
  ADD CONSTRAINT chk_halls_capacity CHECK (capacity > 0);

ALTER TABLE events
  ADD CONSTRAINT chk_events_dates CHECK (end_at > start_at),
  ADD CONSTRAINT chk_events_budget CHECK (budget >= 0),
  ADD CONSTRAINT chk_events_status CHECK (status IN ('planned','ongoing','completed','cancelled'));

ALTER TABLE registrations
  ADD CONSTRAINT uq_event_participant UNIQUE (event_id, participant_id),
  ADD CONSTRAINT chk_registration_status CHECK (registration_status IN ('pending','confirmed','cancelled'));

ALTER TABLE ticket_types
  ADD CONSTRAINT chk_ticket_price CHECK (price >= 0),
  ADD CONSTRAINT chk_ticket_quantity CHECK (quantity_available >= 0);

ALTER TABLE tickets
  ADD CONSTRAINT chk_ticket_status CHECK (ticket_status IN ('valid','used','cancelled'));

ALTER TABLE payments
  ADD CONSTRAINT chk_payment_amount CHECK (amount >= 0),
  ADD CONSTRAINT chk_payment_method CHECK (payment_method IN ('card','online','cash','bank_transfer')),
  ADD CONSTRAINT chk_payment_status CHECK (payment_status IN ('pending','paid','failed','refunded'));

ALTER TABLE event_sponsors
  ADD CONSTRAINT chk_sponsor_investment CHECK (investment_amount >= 0);

ALTER TABLE event_expenses
  ADD CONSTRAINT chk_expense_amount CHECK (amount >= 0);

ALTER TABLE feedback
  ADD CONSTRAINT chk_feedback_rating CHECK (rating BETWEEN 1 AND 5);

CREATE INDEX idx_events_start_at ON events(start_at);
CREATE INDEX idx_registrations_event ON registrations(event_id);
CREATE INDEX idx_payments_status ON payments(payment_status);
CREATE INDEX idx_expenses_event ON event_expenses(event_id);

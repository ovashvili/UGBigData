CREATE USER dbz WITH PASSWORD 'dbz' REPLICATION;

CREATE TABLE public.payments (
  payment_id SERIAL PRIMARY KEY,
  account_id  INT NOT NULL,
  amount      NUMERIC(12,2) NOT NULL,
  method      TEXT NOT NULL,
  status      TEXT NOT NULL,
  created_at  TIMESTAMP DEFAULT now()
);

INSERT INTO public.payments (account_id, amount, method, status)
VALUES
  (101, 150.00, 'CARD', 'NEW'),
  (102, 75.50,  'CASH', 'NEW'),
  (103, 220.00, 'CARD', 'PAID'),
  (104, 35.25,  'BANK_TRANSFER', 'FAILED'),
  (105, 410.00, 'CARD', 'PAID');

CREATE TABLE public.customers (
  customer_id SERIAL PRIMARY KEY,
  full_name   TEXT NOT NULL,
  country     TEXT NOT NULL,
  city        TEXT NOT NULL,
  segment     TEXT NOT NULL,
  status      TEXT NOT NULL,
  created_at  TIMESTAMP DEFAULT now()
);

INSERT INTO public.customers (full_name, country, city, segment, status)
VALUES
  ('Giorgi Maisuradze', 'GE', 'Tbilisi', 'RETAIL', 'ACTIVE'),
  ('Nino Beridze', 'GE', 'Batumi', 'VIP', 'ACTIVE'),
  ('John Smith', 'US', 'New York', 'RETAIL', 'ACTIVE'),
  ('Anna Brown', 'UK', 'London', 'CORPORATE', 'INACTIVE'),
  ('Mariam Kapanadze', 'GE', 'Kutaisi', 'RETAIL', 'ACTIVE');

CREATE SCHEMA debezium_info;

CREATE TABLE debezium_info.heartbeat (
  ts TIMESTAMP NOT NULL
);

GRANT USAGE ON SCHEMA public TO dbz;
GRANT SELECT ON public.payments TO dbz;
GRANT SELECT ON public.customers TO dbz;

GRANT USAGE ON SCHEMA debezium_info TO dbz;
GRANT INSERT, SELECT ON debezium_info.heartbeat TO dbz;

ALTER TABLE public.payments REPLICA IDENTITY FULL;
ALTER TABLE public.customers REPLICA IDENTITY FULL;

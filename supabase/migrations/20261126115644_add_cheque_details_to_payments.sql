ALTER TABLE public.payments
ADD COLUMN bank_name TEXT,
ADD COLUMN cheque_amount NUMERIC(12,2),
ADD COLUMN cheque_date DATE;
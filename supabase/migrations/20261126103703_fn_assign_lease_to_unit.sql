

CREATE OR REPLACE FUNCTION assign_lease_to_unit(
    p_lease_id UUID,
    p_unit_id UUID
)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
    v_lease RECORD;
    v_interval_months INTEGER;
    v_regular_amount NUMERIC(12,2);
    v_last_amount NUMERIC(12,2);
    v_due_date DATE;
    i INTEGER;
BEGIN

    -- 1. Fetch and lock lease
    SELECT *
    INTO v_lease
    FROM leases
    WHERE id = p_lease_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Lease not found';
    END IF;

    -- 2. Validate lease status
    IF v_lease.status <> 'draft' THEN
        RAISE EXCEPTION 'Only draft leases can be assigned';
    END IF;

    -- 3. Validate lease details
    IF v_lease.number_of_cheques < 1 THEN
        RAISE EXCEPTION 'Number of installments must be at least 1';
    END IF;

    IF v_lease.annual_rent <= 0 THEN
        RAISE EXCEPTION 'Annual rent must be greater than zero';
    END IF;

    IF v_lease.start_date IS NULL
       OR v_lease.end_date < v_lease.start_date THEN
        RAISE EXCEPTION 'Invalid lease dates';
    END IF;

    -- 4. Determine payment frequency
    CASE v_lease.payment_frequency

        WHEN 'monthly' THEN
            v_interval_months := 1;

        WHEN 'quarterly' THEN
            v_interval_months := 3;

        WHEN 'semi_annual' THEN
            v_interval_months := 6;

        WHEN 'annual' THEN
            v_interval_months := 12;

        ELSE
            RAISE EXCEPTION 'Invalid payment frequency: %',
                v_lease.payment_frequency;

    END CASE;

    -- 5. Assign and activate lease
    UPDATE leases
    SET
        unit_id = p_unit_id,
        status = 'active',
        updated_at = NOW()
    WHERE id = p_lease_id;

    -- 6. Generate security deposit payment
    IF COALESCE(v_lease.security_deposit, 0) > 0 THEN

        INSERT INTO payments (
            payment_number,
            lease_id,
            due_date,
            amount,
            payment_type,
            status,
            description,
            org_id
        )
        VALUES (
            v_lease.lease_number || '-SEC',
            p_lease_id,
            v_lease.start_date,
            v_lease.security_deposit,
            'cheque',
            'draft',
            'Security Deposit',
            v_lease.org_id
        );

    END IF;

    -- 7. Calculate rent installments
    v_regular_amount := TRUNC(
        v_lease.annual_rent / v_lease.number_of_cheques,
        2
    );

    -- Adjust final installment for rounding
    v_last_amount := v_lease.annual_rent -
        (
            v_regular_amount *
            (v_lease.number_of_cheques - 1)
        );

    -- 8. Generate rent installment payments
    FOR i IN 1..v_lease.number_of_cheques LOOP

        v_due_date := (
            v_lease.start_date +
            (
                (i - 1) * v_interval_months
                * INTERVAL '1 month'
            )
        )::DATE;

        INSERT INTO payments (
            payment_number,
            lease_id,
            due_date,
            amount,
            payment_type,
            status,
            description,
            org_id
        )
        VALUES (
            v_lease.lease_number || '-RENT-' ||
                LPAD(i::TEXT, 2, '0'),
            p_lease_id,
            v_due_date,
            CASE
                WHEN i = v_lease.number_of_cheques
                    THEN v_last_amount
                ELSE v_regular_amount
            END,
            'cheque',
            'draft',
            'Rent Installment ' || i || ' of ' ||
                v_lease.number_of_cheques,
            v_lease.org_id
        );

    END LOOP;

END;
$$;

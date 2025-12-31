insert into roshan(name,salary)
values('office',5000),
('bonus',3000);

insert into himashu(name,salary)
values('office',3000),
('bonus',2000);

BEGIN;

-- Deduct only if salary is sufficient
UPDATE roshan
SET salary = salary - 1000
WHERE id = 1 AND salary >= 1000;

-- Check if deduction happened
-- If no row updated → rollback
DO $$
BEGIN
    IF NOT FOUND THEN
        RAISE NOTICE 'Insufficient balance';
        ROLLBACK;
        RETURN;
    END IF;
END $$;

-- Add money
UPDATE himashu
SET salary = salary + 1000
WHERE id = 1;

COMMIT;
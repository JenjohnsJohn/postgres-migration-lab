BEGIN;
CREATE TEMP TABLE demo_order(id integer PRIMARY KEY, shipped boolean NOT NULL);
INSERT INTO demo_order VALUES (1,true),(2,false);
SAVEPOINT before_status;
ALTER TABLE demo_order ADD COLUMN state text;
UPDATE demo_order SET state = CASE WHEN shipped THEN 'sent' ELSE 'open' END;
ALTER TABLE demo_order ALTER COLUMN state SET NOT NULL;
ALTER TABLE demo_order ADD CHECK(state IN ('sent','open'));
DO $$
BEGIN
    IF (SELECT count(*) FROM demo_order WHERE state='sent' AND shipped) <> 1
        OR (SELECT count(*) FROM demo_order WHERE state='open' AND NOT shipped) <> 1 THEN
        RAISE EXCEPTION 'incorrect backfill';
    END IF;
END $$;
ROLLBACK TO before_status;
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_attribute WHERE attrelid='pg_temp.demo_order'::regclass
        AND attname='state' AND NOT attisdropped) THEN
        RAISE EXCEPTION 'schema was not restored';
    END IF;
    IF (SELECT count(*) FROM demo_order) <> 2 THEN RAISE EXCEPTION 'lost rows'; END IF;
END $$;
SELECT count(*) FROM demo_order;
ROLLBACK;

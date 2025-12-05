CREATE OR REPLACE TRIGGER trg_audit_readings
AFTER INSERT ON sensor_readings
FOR EACH ROW
BEGIN
  INSERT INTO audit_log VALUES (
    seq_audit.NEXTVAL,
    'SENSOR_READINGS',
    'INSERT',
    USER,
    SYSTIMESTAMP,
    'Inserted reading ID=' || :NEW.reading_id
  );
END;
/

create or replace TRIGGER trg_day_restriction_delete BEFORE DELETE ON fields
DECLARE
    v_day VARCHAR2(1);
BEGIN
    v_day := TO_CHAR(SYSDATE, 'D', 'NLS_DATE_LANGUAGE=ENGLISH');
    IF v_day BETWEEN '2' AND '6' THEN
        RAISE_APPLICATION_ERROR(-20003, 'DELETE not allowed from Monday to Friday.');
    END IF;
END;
/

create or replace TRIGGER trg_day_restriction_insert BEFORE INSERT ON fields
DECLARE
    v_day VARCHAR2(1);
BEGIN
    v_day := TO_CHAR(SYSDATE, 'D', 'NLS_DATE_LANGUAGE=ENGLISH');
    IF v_day BETWEEN '2' AND '6' THEN
        RAISE_APPLICATION_ERROR(-20001, 'INSERT not allowed from Monday to Friday.');
    END IF;
END;
/

create or replace TRIGGER trg_day_restriction_update BEFORE UPDATE ON fields
DECLARE
    v_day VARCHAR2(1);
BEGIN
    v_day := TO_CHAR(SYSDATE, 'D', 'NLS_DATE_LANGUAGE=ENGLISH');
    IF v_day BETWEEN '2' AND '6' THEN
        RAISE_APPLICATION_ERROR(-20002, 'UPDATE not allowed from Monday to Friday.');
    END IF;
END;


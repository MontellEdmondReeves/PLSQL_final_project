
CREATE OR REPLACE PROCEDURE proc_insert_reading(
  p_sensor_id NUMBER,
  p_moisture NUMBER,
  p_temperature NUMBER,
  p_ph NUMBER,
  p_battery NUMBER
) IS
  v_id NUMBER;
BEGIN
  v_id := seq_readings.NEXTVAL;

  INSERT INTO sensor_readings
  VALUES (v_id, p_sensor_id, SYSTIMESTAMP, p_moisture, p_temperature, p_ph, p_battery, SYSDATE);

  IF p_moisture < 20 THEN
    INSERT INTO alerts VALUES (
      seq_alerts.NEXTVAL, p_sensor_id, v_id, SYSTIMESTAMP,
      'LOW MOISTURE', 'HIGH', 'Moisture below threshold', 'NO'
    );
  END IF;

  COMMIT;
END;
/

create or replace PROCEDURE proc_add_farmer(
    p_name VARCHAR2,
    p_location VARCHAR2,
    p_contact VARCHAR2
)
IS
    v_id NUMBER;
BEGIN
    v_id := seq_farmers.NEXTVAL;

    INSERT INTO farmers(farmer_id, full_name, location, contact)
    VALUES (v_id, p_name, p_location, p_contact);

    COMMIT;

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Duplicate farmer ID error.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
        ROLLBACK;
END;
/

create or replace PROCEDURE proc_delete_field(p_field_id NUMBER)
IS
BEGIN
    DELETE FROM fields WHERE field_id = p_field_id;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Field not found.');
    END IF;

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unable to delete field: ' || SQLERRM);
        ROLLBACK;
END;
/

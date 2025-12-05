CREATE OR REPLACE FUNCTION fn_avg_moisture_for_field(p_field_id NUMBER) RETURN NUMBER IS
  v_avg NUMBER;
BEGIN
  SELECT AVG(moisture) INTO v_avg
  FROM sensor_readings r
  JOIN sensors s ON r.sensor_id = s.sensor_id
  WHERE s.field_id = p_field_id AND r.moisture IS NOT NULL;

  RETURN NVL(v_avg, 0);
END;
/

create or replace FUNCTION fn_get_latest_reading(p_sensor_id NUMBER)
RETURN NUMBER
IS
    v_moisture NUMBER;
BEGIN
    SELECT moisture
    INTO v_moisture
    FROM sensor_readings
    WHERE sensor_id = p_sensor_id
    ORDER BY reading_ts DESC
    FETCH FIRST 1 ROWS ONLY;

    RETURN v_moisture;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
    WHEN OTHERS THEN
        RETURN NULL;
END;
/

create or replace FUNCTION fn_is_sensor_active(p_sensor_id NUMBER)
RETURN VARCHAR2
IS
    v_status VARCHAR2(20);
BEGIN
    SELECT status INTO v_status
    FROM sensors
    WHERE sensor_id = p_sensor_id;

    RETURN v_status;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'NOT FOUND';
    WHEN OTHERS THEN
        RETURN 'ERROR';
END;
/

create or replace FUNCTION fn_moisture_category(p_value NUMBER)
RETURN VARCHAR2
IS
BEGIN
    IF p_value IS NULL THEN
        RETURN 'NO DATA';
    ELSIF p_value < 20 THEN
        RETURN 'LOW';
    ELSIF p_value BETWEEN 20 AND 40 THEN
        RETURN 'MODERATE';
    ELSE
        RETURN 'GOOD';
    END IF;
END;
/

create or replace FUNCTION fn_sensor_count(p_field_id NUMBER)
RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM sensors
    WHERE field_id = p_field_id;

    RETURN v_count;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
    WHEN OTHERS THEN
        RETURN -1;
END;
/
--Retrieving all data
SELECT * FROM farmers;
SELECT * FROM fields;
SELECT * FROM sensors;
SELECT * FROM sensor_readings;
SELECT * FROM alerts;
SELECT * FROM recommendations;
SELECT * FROM audit_logs;

--Joins
SELECT farmers.farmer_id, fields.field_id FROM fields JOIN farmers ON fields.farmer_id = farmers.farmer_id;

SELECT sensors.sensor_id, sensor_readings.reading_id from sensors INNER JOIN sensor_readings ON sensors.sensor_id = sensor_readings.sensor_id;

SELECT sensors.sensor_id, sensor_readings.reading_id from sensors LEFT JOIN sensor_readings ON sensors.sensor_id = sensor_readings.sensor_id;

SELECT sensors.sensor_id, sensor_readings.reading_id from sensors RIGHT JOIN sensor_readings ON sensors.sensor_id = sensor_readings.sensor_id;

SELECT sensors.sensor_id, sensor_readings.reading_id from sensors FULL JOIN sensor_readings ON sensors.sensor_id = sensor_readings.sensor_id;
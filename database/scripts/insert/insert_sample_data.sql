INSERT INTO farmers VALUES (seq_farmers.NEXTVAL, 'Alice Nkurunziza', 'Gisenyi', '+250780000001', SYSDATE);
INSERT INTO farmers VALUES (seq_farmers.NEXTVAL, 'Brian Uwimana', 'Butare', '+250780000002', SYSDATE);
INSERT INTO farmers VALUES (seq_farmers.NEXTVAL, 'Cecile Mukamana', 'Kigali', '+250780000003', SYSDATE);
INSERT INTO farmers VALUES (seq_farmers.NEXTVAL, 'Fabrice Irakunda', 'Kabeza', '+250780000004', SYSDATE);
INSERT INTO farmers VALUES (seq_farmers.NEXTVAL, 'Eloge Mugabo', 'Kanombe', '+250780000005', SYSDATE);

INSERT INTO fields VALUES (seq_fields.NEXTVAL, 1000, 'North Plot', 'Maize', 1.5, 'Loam', SYSDATE);
INSERT INTO fields VALUES (seq_fields.NEXTVAL, 1001, 'Slope Farm', 'Tomato', 0.8, 'Sandy', SYSDATE);
INSERT INTO fields VALUES (seq_fields.NEXTVAL, 1002, 'Backyard', 'Potato', 0.6, 'Clay', SYSDATE);
INSERT INTO fields VALUES (seq_fields.NEXTVAL, 1003, 'Little Garden', 'Rice', 0.6, 'Loam', SYSDATE);
INSERT INTO fields VALUES (seq_fields.NEXTVAL, 1004, 'Crops Paradise', 'Onion', 0.8, 'Loam', SYSDATE);

INSERT INTO sensors VALUES (seq_sensors.NEXTVAL, 2000, 'moisture', 'MT-100', SYSDATE, 'ACTIVE');
INSERT INTO sensors VALUES (seq_sensors.NEXTVAL, 2001, 'temperature', 'TMP-20', SYSDATE, 'ACTIVE');
INSERT INTO sensors VALUES (seq_sensors.NEXTVAL, 2002, 'ph', 'PH-7', SYSDATE, 'ACTIVE');
INSERT INTO sensors VALUES (seq_sensors.NEXTVAL, 2003, 'moisture', 'MT-100', SYSDATE, 'ACTIVE');
INSERT INTO sensors VALUES (seq_sensors.NEXTVAL, 2004, 'temperature', 'TMP-20', SYSDATE, 'ACTIVE');

INSERT INTO sensor_readings VALUES (seq_readings.NEXTVAL, 3000, SYSTIMESTAMP, 0.8, 0.8, 0.8, 0.8, SYSDATE);
INSERT INTO sensor_readings VALUES (seq_readings.NEXTVAL, 3001, SYSTIMESTAMP, 0.6, 0.6, 0.6, 0.6, SYSDATE);
INSERT INTO sensor_readings VALUES (seq_readings.NEXTVAL, 3002, SYSTIMESTAMP, 0.5, 0.5, 0.5, 0.5, SYSDATE);
INSERT INTO sensor_readings VALUES (seq_readings.NEXTVAL, 3003, SYSTIMESTAMP, 0.6, 0.6, 0.6, 0.6, SYSDATE);
INSERT INTO sensor_readings VALUES (seq_readings.NEXTVAL, 3004, SYSTIMESTAMP, 0.7, 0.7, 0.7, 0.7, SYSDATE);

INSERT INTO recommendations VALUES (seq_recs.NEXTVAL, 2000, SYSDATE, 1.0, 'Yummy fert', 'You should add water');
INSERT INTO recommendations VALUES (seq_recs.NEXTVAL, 2001, SYSDATE, 1.1, 'Extra boost', 'Reduce the water');
INSERT INTO recommendations VALUES (seq_recs.NEXTVAL, 2003, SYSDATE, 0.9 , 'Sweet fert', 'It is okay');
INSERT INTO recommendations VALUES (seq_recs.NEXTVAL, 2002, SYSDATE, 0.8, 'Yummy fert', 'Reduce the temperature');
INSERT INTO recommendations VALUES (seq_recs.NEXTVAL, 2004, SYSDATE, 0.9, 'Extra boost', 'Increase the water');

INSERT INTO alerts VALUES (seq_alerts.NEXTVAL, 3000, 4000, SYSTIMESTAMP, 'High moisture level', 'Critical', 'Reduce the moisture', 'NO');
INSERT INTO alerts VALUES (seq_alerts.NEXTVAL, 3001, 4001, SYSTIMESTAMP, 'Low temperature', 'Not severe', 'Increase the temperature', 'NO');
INSERT INTO alerts VALUES (seq_alerts.NEXTVAL, 3002, 4002, SYSTIMESTAMP, 'High ph level', 'Critical', 'Reduce the ph level', 'YES');
INSERT INTO alerts VALUES (seq_alerts.NEXTVAL, 3003, 4003, SYSTIMESTAMP, 'Low moisture level', 'Not severe', 'Increase the moisutre', 'NO');
INSERT INTO alerts VALUES (seq_alerts.NEXTVAL, 3004, 4004, SYSTIMESTAMP, 'High temperature', 'Critical', 'Reduce the temperature', 'NO');


COMMIT;

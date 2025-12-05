# Data Dictionary

## FARMERS
farmer_id - (PK)NUMBER
full_name - VARCHAR2 
location - VARCHAR2 
contact - VARCHAR2 
created_at - DATE

## FIELDS
field_id - (PK)NUMBER
farmer_id - (FK)NUMBER
field_name  - VARCHAR2
crop_type  - VARCHAR2
area_ha  - NUMBER
soil_type  - VARCHAR2
created_at - DATE

## SENSORS
sensor_id  - (PK)NUMBER
field_id  - (FK)NUMBER
sensor_type  - VARCHAR2
model  - VARCHAR2
installed_on - DATE

## SENSOR_READINGS
reading_id  - (PK)NUMBER
sensor_id  - (FK)NUMBER
reading_ts - TIMESTAMP
moisture  - NUMBER
temperature  - NUMBER
ph  - NUMBER
battery_level - NUMBER 
created_at - DATE

## RECOMMENDATIONS
rec_id - (PK)NUMBER
field_id - (FK)NUMBER
rec_date - DATE
water_liters - NUMBER
fertilizer - VARCHAR2
note - VARCHAR2

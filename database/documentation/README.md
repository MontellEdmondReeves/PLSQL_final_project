# Documentation
## Create script
The script starts with dropping all the tables that will be created if they exist. After all the existing tables have been dropped, the tables were created. 
### farmers
The farmers table has the primary key farmer_id. This is where all the data of farmers are kept.
### fields
The fields table has the primary key field_id and the foreign key referencing the farmers table through farmer_id. It stores the data of all the fields.
### sensors
This table references the field table through the foreign key field_id. Its primary key is sensor_id. It stores the data of all the sensors used in the fields.
### sensors_reading
This table references the sensors table through the foreign key sensor_id. It stores all the readings of the sensors. 
### recommendations
This table stores all the recommendations needed. 

## Insert
These values were inserted into the tables created.

## Procedures
The procedure sends information to the alert table when a user inputs some values concerning the sensors. It tells the farmer what needs to be done. 

## Function
The function calculates the moisture. 

## Triggers
The first trigger inserts data into the audit log table. The rest restricts the user from modifying data in the fields table on weekdays. 
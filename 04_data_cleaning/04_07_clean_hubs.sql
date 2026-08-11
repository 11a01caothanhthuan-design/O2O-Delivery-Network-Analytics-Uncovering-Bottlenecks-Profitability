/******************************************************************************
Project : Delivery Center Analysis
File    : 04_07_clean_hubs.sql
******************************************************************************/
USE DeliveryCenter;
GO
TRUNCATE TABLE clean.Hubs;
GO
INSERT INTO clean.Hubs (hub_id, hub_name, hub_city, hub_state, hub_latitude, hub_longitude)
SELECT hub_id, hub_name, hub_city, hub_state, hub_latitude, hub_longitude FROM raw.Hubs;
GO
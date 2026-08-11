/******************************************************************************
Project : Delivery Center Analysis
File    : 04_06__clean_channels.sql
******************************************************************************/
USE DeliveryCenter;
GO
TRUNCATE TABLE clean.Channels;
GO
INSERT INTO clean.Channels (channel_id, channel_name, channel_type)
SELECT channel_id, channel_name, channel_type FROM raw.Channels;
GO
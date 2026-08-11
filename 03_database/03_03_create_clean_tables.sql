/*==============================================================
    DROP CLEAN TABLES
    Drop child tables before parent tables
==============================================================*/

DROP TABLE IF EXISTS clean.Deliveries;
DROP TABLE IF EXISTS clean.Payments;
DROP TABLE IF EXISTS clean.Orders;
DROP TABLE IF EXISTS clean.Stores;
DROP TABLE IF EXISTS clean.Drivers;
DROP TABLE IF EXISTS clean.Hubs;
DROP TABLE IF EXISTS clean.Channels;
GO

/******************************************************************************
Project : Delivery Center Analysis
File    : 04_create_clean_tables.sql
Author  : Thuận Cao Thành

Purpose
------------------------------------------------------------------------------
Create all CLEAN tables for the Delivery Center project.

The CLEAN layer (Staging) stores standardized data.
Anomalies, duplicates, and missing critical values have been handled.
Feature engineering (like delivery_time_minutes) is added here.
******************************************************************************/

USE DeliveryCenter;
GO

/*==============================================================================
    TABLE: clean.Channels
==============================================================================*/
CREATE TABLE clean.Channels (
    channel_id      BIGINT          NOT NULL PRIMARY KEY,
    channel_name    NVARCHAR(100)   NULL,
    channel_type    NVARCHAR(50)    NULL
);
GO

/*==============================================================================
    TABLE: clean.Hubs
==============================================================================*/
CREATE TABLE clean.Hubs (
    hub_id          BIGINT          NOT NULL PRIMARY KEY,
    hub_name        NVARCHAR(100)   NULL,
    hub_city        NVARCHAR(100)   NULL,
    hub_state       NVARCHAR(30)    NULL,
    hub_latitude    DECIMAL(9,6)    NULL,
    hub_longitude   DECIMAL(9,6)    NULL
);
GO

/*==============================================================================
    TABLE: clean.Drivers
==============================================================================*/
CREATE TABLE clean.Drivers (
    driver_id       BIGINT          NOT NULL PRIMARY KEY,
    driver_modal    NVARCHAR(50)    NULL,
    driver_type     NVARCHAR(50)    NULL
);
GO

/*==============================================================================
    TABLE: clean.Stores
==============================================================================*/
CREATE TABLE clean.Stores (
    store_id            BIGINT          NOT NULL PRIMARY KEY,
    hub_id              BIGINT          NULL,
    store_name          NVARCHAR(255)   NULL,
    store_segment       NVARCHAR(50)    NULL,
    store_plan_price    DECIMAL(12,2)   NULL,
    store_latitude      DECIMAL(9,6)    NULL,
    store_longitude     DECIMAL(9,6)    NULL
);
GO

/*==============================================================================
    TABLE: clean.Orders
==============================================================================*/
CREATE TABLE clean.Orders (
    order_id                            BIGINT          NOT NULL PRIMARY KEY,
    store_id                            BIGINT          NULL,
    channel_id                          BIGINT          NULL,
    payment_order_id                    BIGINT          NULL,
    delivery_order_id                   BIGINT          NULL,
    order_status                        NVARCHAR(30)    NULL,
    
    order_amount                        DECIMAL(12,2)   NULL,
    order_delivery_fee                  DECIMAL(12,2)   NULL,
    -- Ép kiểu NOT NULL vì đã được xử lý bằng COALESCE/ISNULL
    order_delivery_cost                 DECIMAL(12,2)   NOT NULL DEFAULT 0, 

    order_created_hour                  TINYINT         NULL,
    order_created_minute                TINYINT         NULL,
    order_created_day                   TINYINT         NULL,
    order_created_month                 TINYINT         NULL,
    order_created_year                  SMALLINT        NULL,

    order_moment_created                DATETIME2       NULL,
    order_moment_accepted               DATETIME2       NULL,
    order_moment_ready                  DATETIME2       NULL,
    order_moment_collected              DATETIME2       NULL,
    order_moment_in_expedition          DATETIME2       NULL,
    order_moment_delivering             DATETIME2       NULL,
    order_moment_delivered              DATETIME2       NULL,
    order_moment_finished               DATETIME2       NULL,

    order_metric_collected_time         DECIMAL(8,2)    NULL,
    order_metric_paused_time            DECIMAL(8,2)    NULL,
    order_metric_production_time        DECIMAL(8,2)    NULL,
    order_metric_walking_time           DECIMAL(8,2)    NULL,
    order_metric_expediton_speed_time   DECIMAL(8,2)    NULL,
    order_metric_transit_time           DECIMAL(8,2)    NULL,
    order_metric_cycle_time             DECIMAL(8,2)    NULL,
    
    -- CỘT MỚI (FEATURE ENGINEERING): Tính sẵn thời gian giao hàng
    delivery_time_minutes               DECIMAL(10,2)   NULL 
);
GO

/*==============================================================================
    TABLE: clean.Payments
==============================================================================*/
CREATE TABLE clean.Payments (
    payment_id          BIGINT          NOT NULL PRIMARY KEY,
    payment_order_id    BIGINT          NULL,
    payment_amount      DECIMAL(12,2)   NULL,
    -- Đã làm sạch lỗi NULL
    payment_fee         DECIMAL(12,2)   NOT NULL DEFAULT 0, 
    payment_method      NVARCHAR(50)    NULL,
    payment_status      NVARCHAR(30)    NULL
);
GO

/*==============================================================================
    TABLE: clean.Deliveries
==============================================================================*/
CREATE TABLE clean.Deliveries (
    delivery_id                 BIGINT          NOT NULL PRIMARY KEY,
    -- Đã loại bỏ trùng lặp, nên gán luôn UNIQUE constraint để bảo vệ dữ liệu
    delivery_order_id           BIGINT          NULL UNIQUE, 
    driver_id                   BIGINT          NULL,
    delivery_distance_meters    INT             NULL,
    delivery_status             NVARCHAR(30)    NULL
);
GO

PRINT '========================================================';
PRINT 'CLEAN tables have been created successfully.';
PRINT '========================================================';
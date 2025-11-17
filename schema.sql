CREATE DATABASE IF NOT EXISTS mapping_tem
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gps_collection;

CREATE TABLE gps_points (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    point_code VARCHAR(50) NULL,

    collection_date DATE NOT NULL,
    collection_time TIME NOT NULL,

    latitude DECIMAL(10,8) NOT NULL,
    longitude DECIMAL(11,8) NOT NULL,
    altitude DECIMAL(8,2) NULL,
    gps_accuracy DECIMAL(5,2) NULL,
    gps_source VARCHAR(50) NULL,

    province VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL,
    district VARCHAR(100) NOT NULL,
    municipality VARCHAR(100) NOT NULL,
    fokontany VARCHAR(100) NOT NULL,
    neighborhood VARCHAR(100) NULL,

    church VARCHAR(150) NULL,
    church_synod VARCHAR(150) NULL,
    territory VARCHAR(150) NULL,
    group_name VARCHAR(150) NULL,
    reference_number VARCHAR(50) NULL,
    contact VARCHAR(100) NULL,

    collector_name VARCHAR(150) NULL,
    collector_comment TEXT NULL,

    sync_status ENUM('local','pending','synced','error') DEFAULT 'local',
    sync_date DATETIME NULL,

    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    INDEX idx_gps_points_location (province, region, district, municipality, fokontany),
    INDEX idx_gps_points_latlong (latitude, longitude)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

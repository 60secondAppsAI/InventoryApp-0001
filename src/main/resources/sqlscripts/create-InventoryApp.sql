CREATE DATABASE IF NOT EXISTS InventoryApp;

CREATE TABLE InventoryApp.inventory_items (
    `inventory_item_id` INT AUTO_INCREMENT,
    `location_id` INT,
    `ingredient_id` INT,
    `quantity_on_hand` DOUBLE,
    `unit` VARCHAR(255),
    `reorder_level` DOUBLE,
PRIMARY KEY (inventory_item_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE InventoryApp.inventory_transactions (
    `inventory_transaction_id` INT AUTO_INCREMENT,
    `inventory_item_id` INT,
    `transaction_type` VARCHAR(255),
    `quantity` DOUBLE,
    `occurred_at` DATETIME,
PRIMARY KEY (inventory_transaction_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE InventoryApp.inventory_counts (
    `inventory_count_id` INT AUTO_INCREMENT,
    `location_id` INT,
    `count_date` DATETIME,
    `employee_id` INT,
    `status` VARCHAR(255),
PRIMARY KEY (inventory_count_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE InventoryApp.inventory_count_items (
    `inventory_count_item_id` INT AUTO_INCREMENT,
    `inventory_count_id` INT,
    `inventory_item_id` INT,
    `expected_quantity` DOUBLE,
    `actual_quantity` DOUBLE,
PRIMARY KEY (inventory_count_item_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

USE drcvelocity;

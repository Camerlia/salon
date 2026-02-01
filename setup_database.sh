#!/bin/bash

psql --username=freecodecamp --dbname=postgres << 'SQL'
DROP DATABASE IF EXISTS salon;
CREATE DATABASE salon;
\c salon
CREATE TABLE services (    service_id SERIAL PRIMARY KEY,    name VARCHAR(50) NOT NULL);
CREATE TABLE customers (    customer_id SERIAL PRIMARY KEY,    phone VARCHAR(20) UNIQUE NOT NULL,    name VARCHAR(50) NOT NULL);
CREATE TABLE appointments (    appointment_id SERIAL PRIMARY KEY,    customer_id INT NOT NULL,    service_id INT NOT NULL,    time VARCHAR(20) NOT NULL,    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,    FOREIGN KEY (service_id) REFERENCES services(service_id) ON DELETE CASCADE);
INSERT INTO services (name) VALUES ('cut'), ('color'), ('perm'), ('style'), ('trim');
SQL

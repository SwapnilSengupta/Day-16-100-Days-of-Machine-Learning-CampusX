-- ==============================
-- Create Database
-- ==============================

DROP DATABASE IF EXISTS world;
CREATE DATABASE world;
USE world;

-- ==============================
-- Create country table
-- ==============================

CREATE TABLE country (
    Code CHAR(3) NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Continent VARCHAR(50) NOT NULL,
    Region VARCHAR(100) NOT NULL,
    SurfaceArea FLOAT NOT NULL,
    IndepYear SMALLINT,
    Population INT NOT NULL,
    LifeExpectancy FLOAT,
    GNP FLOAT,
    GovernmentForm VARCHAR(100) NOT NULL,
    PRIMARY KEY (Code)
);

-- ==============================
-- Create city table
-- ==============================

CREATE TABLE city (
    ID INT NOT NULL AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    CountryCode CHAR(3) NOT NULL,
    District VARCHAR(100) NOT NULL,
    Population INT NOT NULL,
    PRIMARY KEY (ID),
    FOREIGN KEY (CountryCode) REFERENCES country(Code)
);

-- ==============================
-- Insert Countries
-- ==============================

INSERT INTO country VALUES
('IND','India','Asia','Southern Asia',3287263,1947,1400000000,69.7,3000,'Republic'),
('USA','United States','North America','North America',9833517,1776,331000000,78.9,21000,'Federal Republic'),
('FRA','France','Europe','Western Europe',551695,843,67000000,82.5,2600,'Republic'),
('JPN','Japan','Asia','Eastern Asia',377975,660,125000000,84.6,5000,'Constitutional Monarchy'),
('BRA','Brazil','South America','South America',8515767,1822,214000000,75.9,1800,'Federal Republic');

-- ==============================
-- Insert Cities
-- ==============================

INSERT INTO city (Name, CountryCode, District, Population) VALUES
('Mumbai','IND','Maharashtra',12400000),
('Delhi','IND','Delhi',11000000),
('Bengaluru','IND','Karnataka',8400000),

('New York','USA','New York',8500000),
('Los Angeles','USA','California',4000000),
('Chicago','USA','Illinois',2700000),

('Paris','FRA','Ile-de-France',2100000),
('Lyon','FRA','Auvergne-Rhone-Alpes',500000),

('Tokyo','JPN','Tokyo Prefecture',13900000),
('Osaka','JPN','Osaka Prefecture',2700000),

('Sao Paulo','BRA','Sao Paulo',12300000),
('Rio de Janeiro','BRA','Rio de Janeiro',6700000);
DROP DATABASE IF EXISTS fade_and_co;
CREATE DATABASE fade_and_co CHARACTER SET utf8mb4;
USE fade_and_co;

CREATE TABLE services (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  category VARCHAR(50) NOT NULL,
  price_pence INT UNSIGNED NOT NULL CHECK (price_pence > 0),
  duration_minutes INT UNSIGNED NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  CHECK (duration_minutes > 0 AND duration_minutes % 30 = 0)
);

CREATE TABLE barbers (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  slug VARCHAR(100) NOT NULL UNIQUE,
  bio TEXT,
  specialties VARCHAR(255),
  photo_url VARCHAR(255),
  is_active BOOLEAN NOT NULL DEFAULT TRUE
);
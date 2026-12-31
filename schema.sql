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


CREATE TABLE working_hours(
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    barber_id INT UNSIGNED NOT NULL,
    weekday TINYINT UNSIGNED NOT NULL CHECK(weekday <=6),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL, 
    FOREIGN KEY (barber_id) REFERENCES barbers(id),
    UNIQUE (barber_id, weekday),
    CHECK(end_time > start_time)

);

CREATE TABLE days_off (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  barber_id INT UNSIGNED NOT NULL,
  day_off DATE NOT NULL,
  FOREIGN KEY (barber_id) REFERENCES barbers(id),
  UNIQUE (barber_id, day_off)
);

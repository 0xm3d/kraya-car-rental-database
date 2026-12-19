CREATE DATABASE IF NOT EXISTS kraya_db;
USE kraya_db;
CREATE TABLE IF NOT EXISTS Customers (
    phone VARCHAR(10) NOT NULL PRIMARY KEY,
    lastName VARCHAR(100) NOT NULL,
    firstName VARCHAR(100) NOT NULL,
    email VARCHAR(254),
    city VARCHAR(100),
    licenceDate DATE NOT NULL
);
CREATE TABLE IF NOT EXISTS Vehicles (
    registrationNumber VARCHAR(9) NOT NULL PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year SMALLINT NOT NULL,
    fuelType ENUM('diesel', 'petrol', 'hybrid') NOT NULL,
    color VARCHAR(30) NOT NULL,
    dailyPriceCents INT NOT NULL,
    mileage INT NOT NULL,
    CHECK (
        dailyPriceCents BETWEEN 20000 AND 80000
    ),
    CHECK (year > 0),
    CHECK (mileage >= 0)
);
CREATE TABLE IF NOT EXISTS Reservations (
    reservationId INT AUTO_INCREMENT PRIMARY KEY,
    customerPhone VARCHAR(10) NOT NULL,
    vehicleRegistrationNumber VARCHAR(9) NOT NULL,
    startDate DATE NOT NULL,
    endDate DATE NOT NULL,
    dailyPriceCents INT NOT NULL,
    depositCents INT NOT NULL,
    status ENUM(
        'pending',
        'confirmed',
        'in_progress',
        'completed',
        'cancelled'
    ) NOT NULL DEFAULT 'pending',
    createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customerPhone) REFERENCES Customers(phone),
    FOREIGN KEY (vehicleRegistrationNumber) REFERENCES Vehicles(registrationNumber) ON DELETE RESTRICT,
    UNIQUE (customerPhone, startDate),
    CHECK (endDate > startDate),
    CHECK (
        dailyPriceCents BETWEEN 20000 AND 80000
    ),
    CHECK (
        depositCents BETWEEN 0 AND 500000
    )
);
CREATE TABLE IF NOT EXISTS Payments (
    paymentId INT AUTO_INCREMENT PRIMARY KEY,
    reservationId INT NOT NULL,
    paymentDate DATE NOT NULL,
    amountCents INT NOT NULL,
    paymentMethod ENUM('cash', 'card', 'bank_transfer') NOT NULL,
    FOREIGN KEY (reservationId) REFERENCES Reservations(reservationId) ON DELETE CASCADE,
    CHECK (amountCents > 0)
);
CREATE TABLE IF NOT EXISTS Maintenances (
    maintenanceId INT AUTO_INCREMENT PRIMARY KEY,
    vehicleRegistrationNumber VARCHAR(9) NOT NULL,
    maintenanceType ENUM(
        'oil_change',
        'tires',
        'service',
        'brakes',
        'technical_inspection',
        'timing_belt',
        'insurance'
    ) NOT NULL,
    scheduledDate DATE NOT NULL,
    completionDate DATE,
    costCents INT NOT NULL,
    FOREIGN KEY (vehicleRegistrationNumber) REFERENCES Vehicles(registrationNumber) ON DELETE RESTRICT,
    CHECK (costCents >= 0)
);
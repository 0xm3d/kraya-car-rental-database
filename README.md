# Kraya – Car Rental Database

## Project Description

Kraya is a database project designed to manage a car rental agency. It organizes customer information, vehicles, reservations, payments, and vehicle maintenance.

## Technologies

- MySQL
- SQL

## Database Structure

The database contains five main tables:

- **Customers:** Stores customer information.
- **Vehicles:** Stores vehicle details, registration numbers, fuel types, and daily rental prices.
- **Reservations:** Manages customer reservations and vehicle rental periods.
- **Payments:** Records payments associated with reservations.
- **Maintenances:** Tracks vehicle maintenance operations and costs.

## Project Structure

```text
kraya/
├── data/
│   ├── clients_brut.csv
│   ├── vehicules_brut.csv
│   ├── reservations_brut.csv
│   ├── paiements_brut.csv
│   └── entretiens_brut.csv
├── schema.sql
├── seed.sql
├── queries.sql
└── README.md
```

## Installation and Usage

### Prerequisites

- MySQL Server
- MySQL command-line client

### Setup

1. Clone or download the repository.
2. Open a terminal in the project directory.
3. Execute the SQL files in the following order:

**1. Create the database and tables**

```bash
mysql -u root -p < schema.sql
```

**2. Insert sample data**

```bash
mysql -u root -p < seed.sql
```

**3. Execute the required queries**

```bash
mysql -u root -p < queries.sql
```

## SQL Concepts Implemented

- Database and table creation
- Primary Keys (PK) and Foreign Keys (FK)
- NOT NULL, UNIQUE, DEFAULT, and CHECK constraints
- ON DELETE CASCADE and ON DELETE RESTRICT
- INNER JOIN and LEFT JOIN
- Aggregate functions (COUNT, SUM, AVG)
- GROUP BY and HAVING
- Subqueries
- ORDER BY and LIMIT
- Data validation and relational integrity


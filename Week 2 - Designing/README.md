# Week 2 - Designing
- [Link to Problem Set 2](https://cs50.harvard.edu/sql/psets/2/)

## Index
- Commands:
  - .schema
  - .quit
  - .read `file.sql`
- Statements:
  - CREATE TABLE
  - DROP TABLE
- Data Types vs. Storage Classes
- Type Affinities
- Table Constraints
  - PRIMARY KEY
  - FOREIGN KEY
- Column Constraints
  - CHECK
  - DEFAULT
  - NOT FULL
  - UNIQUE
- Altering tables
  - DROP TABLE
- ALTER TABLE
  - RENAME  TO
  - ADD COLUMN
  - RENAME COLUMN

## Notes from lecture

A small schema for a metro system database:

````
CREATE TABLE "riders" (
    "id",
    "name"
);
````

````
CREATE TABLE "stations" (
    "id",
    "name",
    "line"
);
````

````
CREATE TABLE "visits" (
    "rider_id",
    "stations_id"
),
````

### Storage Classes
- NULL
- INTEGER
- REAL
- TEXT
- BLOB (Binary Large Object). Used to store video/image files, something with a structure we don't want to change.
  
### Type Affinities
Columns in SQLite don't always store one particular type, instead they have type affinities, meaning that they'll try to convert the value inserted into a given cell to the type they have the affinity for.

- TEXT
- NUMERIC
- INTEGER
- REAL
- BLOB

### Table Constraints
- PRIMARY KEY
- FOREIGN KEY

### Column Constraints
- CHECK
- DEFAULT
- NOT FULL
- UNIQUE

### Altering tables
- DROP TABLE
````
DROP TABLE "riders";
````
- ALTER TABLE
  - RENAME  TO
````
ALTER TABLE "visits" RENAME TO "swipes";
````
  - ADD COLUMN
````
ALTER TABLE "swipes" ADD COLUMN "ttps";
````
  - RENAME COLUMN
````
ALTER TABLE "swipes" RENAME COLUMN "ttps" TO "type";
````
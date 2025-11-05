
-- *** The Lost Letter ***
-- Since trying to retrieve the id of addresses in Finnegan Street gives no results:
SELECT "id" FROM "addresses" WHERE "address" LIKE '%Finnegan Street';
-- I tried something else, assuming 'Finnegan' was misspelled:
SELECT * FROM "addresses" WHERE "address" LIKE '%Fin%Street';
-- The address is actually: 2 Finnigan Street

-- The following query retrieves the id of the package sent
SELECT "id"
FROM "packages"
WHERE "from_address_id" = (SELECT "id"
                           FROM "addresses"
                           WHERE "address" = '900 Somerville Avenue')
    AND "to_address_id" = (SELECT "id"
                           FROM "addresses"
                           WHERE "address" LIKE '%Fin%Street');

-- We can use it a subquery to find what happened with the delivery:
SELECT *
FROM "scans"
WHERE "package_id" = (SELECT "id"
                      FROM "packages"
                      WHERE "from_address_id" = (SELECT "id"
                                               FROM "addresses"
                                               WHERE "address" = '900 Somerville Avenue')
                        AND "to_address_id" = (SELECT "id"
                                               FROM "addresses"
                                               WHERE "address" LIKE '%Fin%Street'));

-- Since that query gives as the pick and drop information, we can use the drop address id to find the address where it was delivered:
SELECT *
FROM "addresses"
WHERE "id" = (SELECT "address_id"
              FROM "scans"
              WHERE "package_id" = (SELECT "id"
                                    FROM "packages"
                                    WHERE "from_address_id" = (SELECT "id"
                                                               FROM "addresses"
                                                               WHERE "address" = '900 Somerville Avenue')
                                         AND "to_address_id" = (SELECT "id"
                                                                FROM "addresses"
                                                                WHERE "address" LIKE '%Fin%Street'))
                    AND "action" = 'Drop');


-- *** The Devious Delivery ***
-- Packages without a 'from' address:
SELECT *
FROM "packages"
WHERE "from_address_id" IS NULL;
-- There's only one, and the contents fit the description of the report ("Duck debugger").

-- We can see where the package was delivered with a similar process as before:
SELECT *
FROM "addresses"
WHERE "id" = (SELECT "address_id"
              FROM "scans"
              WHERE "package_id" = (SELECT "id"
                                    FROM "packages"
                                    WHERE "from_address_id" IS NULL)
                AND "action" = 'Drop');
-- Or the same with joins instead of subqueries:
SELECT a.type
FROM addresses AS a
INNER JOIN scans AS s
    ON s.address_id = a.id
INNER JOIN packages AS p
    ON p.id = s.package_id
WHERE p.from_address_id IS NULL AND s.action = 'Drop';


-- *** The Forgotten Gift ***
-- Find package info
SELECT *
FROM "packages"
WHERE "to_address_id" = (SELECT "id"
                         FROM "addresses"
                         WHERE "address" = '728 Maple Place');

-- Content was flowers. Let's find where it is now:
SELECT *
FROM "scans"
WHERE "package_id" = (SELECT "id"
                    FROM "packages"
                    WHERE "to_address_id" = (SELECT "id"
                                                FROM "addresses"
                                                WHERE "address" = '728 Maple Place'));

-- The package was delivered, but then it picked up again a few days later by a different driver.
-- Let's find out who the driver is:
SELECT *
FROM "drivers"
WHERE "id" = (SELECT "driver_id"
              FROM "scans"
              WHERE "package_id" = (SELECT "id"
                                    FROM "packages"
                                    WHERE "to_address_id" = (SELECT "id"
                                                             FROM "addresses"
                                                             WHERE "address" = '728 Maple Place'))
              ORDER BY "timestamp" DESC
              LIMIT 1);

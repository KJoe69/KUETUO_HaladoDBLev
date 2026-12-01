/*
    1. Task
*/
-- a
CREATE TABLE Zoo (
    ID NUMBER PRIMARY KEY,
    Nev VARCHAR2(100),
    Fajta VARCHAR2(100),
    Szuletett DATE,
    Suly NUMBER(10, 2),
    Ertek NUMBER(12, 2),
    Gondozo VARCHAR2(100)
);

CREATE TABLE ZooLogs (
    DATUM DATE,
    EVENT CHAR(100),
    ADAT CHAR(1000)
);

-- b

-- triggerek külön fájlokban

-- TESZT ADATOK
INSERT INTO Zoo (ID, Nev, Fajta, Szuletett, Suly, Ertek, Gondozo)
VALUES (1, 'Szimba', 'Oroszlán', DATE '2020-05-15', 190.50, 2500000, 'Kiss János');

INSERT INTO Zoo (ID, Nev, Fajta, Szuletett, Suly, Ertek, Gondozo)
VALUES (2, 'Dumbo', 'Afrikai elefánt', DATE '2018-09-10', 3200.00, 8500000, 'Nagy Éva');

INSERT INTO Zoo (ID, Nev, Fajta, Szuletett, Suly, Ertek, Gondozo)
VALUES (3, 'Kowalski', 'Pingvin', DATE '2022-01-20', 4.20, 450000, 'Tóth Péter');

-- MÓDOSÍTÁS
UPDATE Zoo
SET Suly = 198.00, Gondozo = 'Kovács Béla'
WHERE ID = 1;

-- TÖRLÉS
DELETE FROM Zoo
WHERE ID = 3;

SELECT * FROM Zoo;

SELECT * FROM ZooLogs;

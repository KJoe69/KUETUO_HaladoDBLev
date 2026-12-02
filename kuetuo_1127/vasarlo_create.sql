CREATE TABLE Vasarlo (
    VID     CHAR(3 BYTE),
    NEV     VARCHAR2(30 BYTE) NOT NULL,
    CIM     VARCHAR2(30 BYTE),
    FIZMOD  NUMBER(3, 0)
);

INSERT INTO Vasarlo (VID, NEV, CIM, FIZMOD)
VALUES
    ('v01', 'Kovács Anna',   'Budapest, Fő utca 12.',     1),
    ('v02', 'Nagy Péter',    'Eger, Kossuth utca 8.',     2),
    ('v03', 'Szabó Éva',     'Miskolc, Petőfi utca 25.',  3),
    ('v04', 'Tóth Gábor',    'Pécs, Béke utca 4.',        1),
    ('v05', 'Kiss Dóra',     'Szeged, Arany utca 17.',    2),
    ('v06', 'Varga Tamás',   'Győr, Tavasz utca 6.',      4),
    ('v07', 'Molnár Eszter', 'Debrecen, Csapó utca 9.',   3),
    ('v08', 'Farkas Bence',  'Sopron, Vár utca 3.',       2),
    ('v09', 'Balogh Réka',   'Szolnok, Virág utca 11.',   1),
    ('v10', 'Lakatos Ádám',  'Veszprém, Domb utca 7.',    4),
    ('v11', 'Horváth Júlia', 'Kaposvár, Nap utca 15.',    3);
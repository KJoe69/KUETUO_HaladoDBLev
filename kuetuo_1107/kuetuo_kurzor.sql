-- auto2 tábla újra feltöltése
-- törlés
TRUNCATE TABLE auto2;

-- adatok feltöltése
INSERT INTO AUTO2 (ID, RENDSZAM, TIPUS, SZIN, KOR, AR, MUSZAKI_ERV)
VALUES
    (8, 'NCO927', 'Tesla Y', 'Fehér', 3, 26000000, DATE '2024-03-12'),
    (7, 'MUX312', 'Suzuki Swift', 'Piros', 8, 1600000, DATE '2025-09-05'),
    (6, 'MNS418', 'Skoda Karoq', 'Kék', 2, 7000000, DATE '2025-11-25'),
    (5, 'RWE611', 'Ford Focus', 'Sárga', 4, 5300000, DATE '2025-12-05'),
    (3, 'PHD229', 'Skoda Scala', 'Fehér', 1, 6800000, DATE '2025-06-10'),
    (2, 'QWJ612', 'Suzuki Alto', 'Kék', 15, 500000, DATE '2024-12-03'),
    (1, 'ABC123', 'Opel Corsa', 'Piros', 6, 3200000, DATE '2024-08-05');

-- 1. feladat
CREATE OR REPLACE PROCEDURE KurzMintPld (
    p_szin    IN AUTO2.SZIN%TYPE,
    p_emeles  IN AUTO2.AR%TYPE
) IS
BEGIN
    -- Az adott színű autók árának növelése (implicit kurzor nyitása)
    UPDATE AUTO2
       SET AR = AR + p_emeles
     WHERE UPPER(SZIN) = UPPER(p_szin);

    -- Implicit kurzor attribútumok ellenőrzése IF...ELSIF...END IF szerkezettel
    IF SQL%FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Sikeres módosítás! A(z) "' || p_szin || '" színű autók ára ' || 
            p_emeles || ' Ft-tal emelkedett. Érintett sorok száma: ' || SQL%ROWCOUNT || ' db.'
        );
    ELSIF SQL%NOTFOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Nem található "' || p_szin || '" színű autó az AUTO2 táblában, nem történt módosítás.'
        );
    END IF;
END KurzMintPld;

BEGIN
    KurzMintPld('Piros', 100000);
    KurzMintPld('Hupilila', 100000);
END;

-- 2. feladat
CREATE OR REPLACE PROCEDURE KurzMintPld1 (
    p_szin        IN AUTO2.SZIN%TYPE,
    p_csokkentes  IN AUTO2.AR%TYPE
) IS
    -- kurzor deklaráció
    CURSOR c_autok IS
        SELECT ID, RENDSZAM, TIPUS, AR
          FROM AUTO2
         WHERE UPPER(SZIN) = UPPER(p_szin)
           FOR UPDATE OF AR;

    -- változó deklaráció
    v_auto_rec c_autok%ROWTYPE;
    v_uj_ar    AUTO2.AR%TYPE;
BEGIN
    OPEN c_autok;

    LOOP
        FETCH c_autok INTO v_auto_rec;
        EXIT WHEN c_autok%NOTFOUND;

        v_uj_ar := v_auto_rec.AR - p_csokkentes;

        -- Aktuális kurzor-sor frissítése
        UPDATE AUTO2
           SET AR = v_uj_ar
         WHERE CURRENT OF c_autok;

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || v_auto_rec.ID || ' (' || v_auto_rec.RENDSZAM || ' - ' || 
            v_auto_rec.TIPUS || ') | Régi ár: ' || v_auto_rec.AR || 
            ' Ft -> Új ár: ' || v_uj_ar || ' Ft'
        );
    END LOOP;

    IF c_autok%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nem található "' || p_szin || '" színű autó a táblában.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Összesen ' || c_autok%ROWCOUNT || ' db "' || p_szin || '" színű autó ára csökkent.');
    END IF;

    CLOSE c_autok;
END;

BEGIN
    KurzMintPld1('Piros', 100000);
    KurzMintPld1('Hupilila', 100000);
END;

-- 3. feladat
CREATE OR REPLACE PROCEDURE KurzMintPld2 (
    p_szin        IN AUTO2.SZIN%TYPE,
    p_csokkentes  IN AUTO2.AR%TYPE
) IS
    CURSOR c_autok IS
        SELECT ID, RENDSZAM, TIPUS, AR
          FROM AUTO2
         WHERE UPPER(SZIN) = UPPER(p_szin)
           FOR UPDATE OF AR;

    v_uj_ar   AUTO2.AR%TYPE;
    v_darab   NUMBER := 0;
BEGIN
    FOR r_auto IN c_autok LOOP
        v_uj_ar := r_auto.AR - p_csokkentes;
        v_darab := v_darab + 1;

        UPDATE AUTO2
           SET AR = v_uj_ar
         WHERE CURRENT OF c_autok;

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || r_auto.ID || ' (' || r_auto.RENDSZAM || ' - ' || 
            r_auto.TIPUS || ') | Régi ár: ' || r_auto.AR || 
            ' Ft -> Új ár: ' || v_uj_ar || ' Ft'
        );
    END LOOP;

    IF v_darab = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nem található "' || p_szin || '" színű autó a táblában.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Összesen ' || v_darab || ' db "' || p_szin || '" színű autó ára csökkent.');
    END IF;
END ;

BEGIN
    KurzMintPld2('Fehér', 100000);
    KurzMintPld1('Hupilila', 100000);
    KurzMintPld2('Fehér', -100000);
END;

-- 4. feladat
CREATE OR REPLACE PROCEDURE DataOut (
    p_tipus IN AUTO2.TIPUS%TYPE
) IS
    v_talalat NUMBER := 0;
BEGIN
    FOR r_auto IN (
        SELECT RENDSZAM, TIPUS, AR
          FROM AUTO2
         WHERE UPPER(TIPUS) LIKE '%' || UPPER(p_tipus) || '%'
    ) LOOP
        v_talalat := v_talalat + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Rendszám: ' || r_auto.RENDSZAM || 
            ' | Típus: ' || r_auto.TIPUS || 
            ' | Ár: ' || r_auto.AR || ' Ft'
        );
    END LOOP;

    IF v_talalat = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nem található "' || p_tipus || '" típusú autó az AUTO2 táblában.');
    END IF;
END;

BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Keresés: Skoda ---');
    DataOut('Skoda');

    DBMS_OUTPUT.PUT_LINE('--- Keresés: Opel Corsa ---');
    DataOut('Opel Corsa');

    DBMS_OUTPUT.PUT_LINE('--- Keresés: Velorex ---');
    DataOut('Velorex');
END;

-- 5. feladat
CREATE OR REPLACE PROCEDURE DataOutFor (
    p_tipus IN AUTO2.TIPUS%TYPE
) IS
    v_talalat NUMBER := 0;
BEGIN
    FOR r_auto IN (
        SELECT RENDSZAM, TIPUS, AR
          FROM AUTO2
         WHERE UPPER(TIPUS) LIKE '%' || UPPER(p_tipus) || '%'
    ) LOOP
        v_talalat := v_talalat + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Rendszám: ' || r_auto.RENDSZAM || 
            ' | Típus: ' || r_auto.TIPUS || 
            ' | Ár: ' || r_auto.AR || ' Ft'
        );
    END LOOP;

    IF v_talalat = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nem található "' || p_tipus || '" típusú autó az AUTO2 táblában.');
    END IF;
END;

BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Keresés: Skoda ---');
    DataOutFor('Skoda');

    DBMS_OUTPUT.PUT_LINE('--- Keresés: Opel Corsa ---');
    DataOutFor('Opel Corsa');

    DBMS_OUTPUT.PUT_LINE('--- Keresés: Velorex ---');
    DataOutFor('Velorex');
END;

-- 6. feladat
CREATE OR REPLACE PROCEDURE ArtartList (
    p_min_ar IN AUTO2.AR%TYPE,
    p_max_ar IN AUTO2.AR%TYPE
) IS
    v_talalat NUMBER := 0;
BEGIN
    FOR r_auto IN (
        SELECT RENDSZAM, KOR, AR FROM AUTO2
         WHERE AR BETWEEN p_min_ar AND p_max_ar
         ORDER BY AR ASC
    ) LOOP
        v_talalat := v_talalat + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Rendszám: ' || r_auto.RENDSZAM || 
            ' | Kor: ' || r_auto.KOR || ' év' || 
            ' | Ár: ' || r_auto.AR || ' Ft'
        );
    END LOOP;

    IF v_talalat = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nem található autó a(z) ' || p_min_ar || ' - ' || p_max_ar || ' Ft ártartományban.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Összesen ' || v_talalat || ' db autó található ebben az ártartományban.');
    END IF;
END;

BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Ártartomány: 3M - 6.5M Ft ---');
    ArtartList(3000000, 6500000);

    DBMS_OUTPUT.PUT_LINE('--- Ártartomány: 10M - 20M Ft ---');
    ArtartList(10000000, 20000000);
END;

-- 7. feladat
CREATE OR REPLACE PROCEDURE ArtartDesc IS
    v_talalat NUMBER := 0;
BEGIN
    -- Az autók bejárása ár szerint csökkenő sorrendben
    FOR r_auto IN (
        SELECT RENDSZAM, AR
          FROM AUTO2
         ORDER BY AR DESC
    ) LOOP
        v_talalat := v_talalat + 1;

        DBMS_OUTPUT.PUT_LINE(
            'Rendszám: ' || r_auto.RENDSZAM || 
            ' | Ár: ' || r_auto.AR || ' Ft'
        );
    END LOOP;

    IF v_talalat = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Az AUTO2 tábla üres, nincs megjeleníthető autó.');
    END IF;
END ArtartDesc;

BEGIN
    ArtartDesc;
END;

/*
    5a Task
*/
-- 1. feladat (UjRekord.sql)
CREATE OR REPLACE PROCEDURE UjAutoFelvitelB (
    p_rendszam    IN auto2.rendszam%TYPE,
    p_tipus       IN auto2.tipus%TYPE,
    p_szin        IN auto2.szin%TYPE,
    p_kor         IN auto2.kor%TYPE,
    p_ar          IN auto2.ar%TYPE,
    p_muszaki_erv IN auto2.muszaki_erv%TYPE
) AS
    v_uj_id auto2.id%TYPE;
BEGIN
    SELECT NVL(MAX(id), 0) + 1 INTO v_uj_id FROM auto2;

    INSERT INTO auto2 (id, rendszam, tipus, szin, kor, ar, muszaki_erv) VALUES (v_uj_id, UPPER(TRIM(p_rendszam)), p_tipus, p_szin, p_kor, p_ar, p_muszaki_erv);

    DBMS_OUTPUT.PUT_LINE('Sikeres beszúrás! Az új autó azonosítója: ' || v_uj_id);
END;

Begin
    UjAutoFelvitelB('XYZ789', 'Toyota Corolla', 'Kék', 3, 2500000, TO_DATE('2025-12-31', 'YYYY-MM-DD'));
End;

Select * from auto2;

-- 2. feladat (AutoModosit.sql)
CREATE OR REPLACE PROCEDURE AutoSzinModositB (
    p_id      IN auto2.id%TYPE,
    p_uj_szin IN auto2.szin%TYPE
) AS
BEGIN
    UPDATE auto2 SET szin = p_uj_szin WHERE id = p_id;

    DBMS_OUTPUT.PUT_LINE('Sikeres módosítás: ' || p_id || ' azonosítójú autó színe módosítva lett: ' || p_uj_szin);
END ;

Begin
    AutoSzinModositB(9, 'Világoskék');
End;

Select * from auto2 where id = 9;

-- 3. feladat (AutoTorol.sql)
CREATE OR REPLACE PROCEDURE AutoTorolB (p_id IN auto2.id%TYPE) AS
BEGIN
    delete from auto2 WHERE id = p_id;

    DBMS_OUTPUT.PUT_LINE('Sikeres törlés: ' || p_id || ' azonosítójú autó törölve lett.');
END ;

Begin
    AutoTorolB(9);
End;

Select * from auto2 where id = 9;

/*
    5b Task
*/
-- 1. feladat
CREATE OR REPLACE FUNCTION AtlagSzinB (p_szin IN varchar2) return number AS
    v_atlag_ar NUMBER;
BEGIN
    SELECT AVG(ar) INTO v_atlag_ar FROM auto2 WHERE szin = p_szin;

    RETURN v_atlag_ar;
END ;

begin 
    DBMS_OUTPUT.PUT_LINE('A(z) Kék színű autók átlagára: ' || ROUND(AtlagSzinB('Kék'), 2) || ' Ft');
end;

Select ROUND(AtlagSzinB('Kék'), 2) as atlag_ar from dual;

-- 2. feladat (AutoIDRsz.sql)
CREATE OR REPLACE FUNCTION AutoIdRszB (p_id IN NUMBER) RETURN VARCHAR2 AS
    v_rendszam VARCHAR2(50);
BEGIN
    SELECT TRIM(rendszam) INTO v_rendszam FROM auto2 WHERE id = p_id;

    RETURN v_rendszam;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Nem létezik';
END;

Begin
    DBMS_OUTPUT.PUT_LINE('A(z) ' || 8 || ' ID-jú autó rendszáma: ' || AutoIdRszB(8));
    DBMS_OUTPUT.PUT_LINE('A(z) ' || 9 || ' ID-jú autó rendszáma: ' || AutoIdRszB(9));
End;

-- 3. feladat (AutoArTartomany.sql)
CREATE OR REPLACE FUNCTION ArTartomanyDb (
    p_min_ar IN auto2.ar%TYPE,
    p_max_ar IN auto2.ar%TYPE
) RETURN NUMBER AS
    v_darab NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_darab FROM auto2 WHERE ar BETWEEN p_min_ar AND p_max_ar;

    RETURN v_darab;
END ArTartomanyDb;

Begin
    DBMS_OUTPUT.PUT_LINE('A(z) ' || 1000000 || ' és ' || 2000000 || ' közötti árú autók darabszáma: ' || ArTartomanyDb(1000000, 2000000));
    DBMS_OUTPUT.PUT_LINE('A(z) ' || 2000000 || ' és ' || 5500000 || ' közötti árú autók darabszáma: ' || ArTartomanyDb(2000000, 5500000));
End;

-- 4. feladat (AutoSzinAuto.sql alapján)
CREATE OR REPLACE FUNCTION VanSzinB (p_szin IN varchar2) RETURN varchar2 AS
    v_darab NUMBER;
    b_van BOOLEAN;
BEGIN
    SELECT COUNT(*) INTO v_darab FROM auto2 WHERE UPPER(szin) = UPPER(p_szin);
    b_van := (v_darab > 0);
    if b_van then
        RETURN 'Van ilyen színű autó: ' || p_szin;
    else
        RETURN 'Nincs ilyen színű autó: ' || p_szin;
    end if;
END;

BEGIN
    DBMS_OUTPUT.PUT_LINE(VanSzinB('piros'));
    DBMS_OUTPUT.PUT_LINE(VanSzinB('hupilila'));
END;

Select VanSzinB('piros') as piros, VanSzinB('hupilila') as hupilila from dual;
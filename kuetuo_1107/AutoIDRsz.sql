CREATE OR REPLACE FUNCTION AutoIdRsz (p_id IN NUMBER) RETURN VARCHAR2 AS
    v_rendszam VARCHAR2(50);
BEGIN
    SELECT TRIM(rendszam) INTO v_rendszam FROM auto2 WHERE id = p_id;

    RETURN v_rendszam;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Nem létezik';
END;

Begin
    DBMS_OUTPUT.PUT_LINE('A(z) ' || 8 || ' ID-jú autó rendszáma: ' || AutoIdRsz(8));
    DBMS_OUTPUT.PUT_LINE('A(z) ' || 9 || ' ID-jú autó rendszáma: ' || AutoIdRsz(9));
End;
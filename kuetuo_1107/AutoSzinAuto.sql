CREATE OR REPLACE FUNCTION VanSzin (p_szin IN varchar2) RETURN BOOLEAN AS
    v_darab NUMBER;
    b_van BOOLEAN;
BEGIN
    SELECT COUNT(*) INTO v_darab FROM auto2 WHERE UPPER(szin) = UPPER(p_szin);
    b_van := (v_darab > 0);
    RETURN b_van;
END;

BEGIN
    IF VanSzin('piros') THEN
        DBMS_OUTPUT.PUT_LINE('Van ilyen színű autó: piros');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Nincs ilyen színű autó: piros');
    END IF;

    IF VanSzin('hupilila') THEN
        DBMS_OUTPUT.PUT_LINE('Van ilyen színű autó: hupilila');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Nincs ilyen színű autó: hupilila');
    END IF;
END;
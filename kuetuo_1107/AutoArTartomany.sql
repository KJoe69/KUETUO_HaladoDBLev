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

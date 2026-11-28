CREATE OR REPLACE PROCEDURE Atlag AS
    v_atlag_ar NUMBER;
BEGIN
    SELECT AVG(ar) INTO v_atlag_ar FROM auto2;

    DBMS_OUTPUT.PUT_LINE(
        'Az autók átlagára: ' || 
        TO_CHAR(ROUND(v_atlag_ar), 'FM999G999G999', 'NLS_NUMERIC_CHARACTERS='', ''') || 
        ' Ft'
    );
END Atlag;

begin 
    Atlag();
end;
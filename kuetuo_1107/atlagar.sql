CREATE OR REPLACE PROCEDURE Atlag AS
    v_atlag_ar NUMBER;
BEGIN
    SELECT AVG(ar) INTO v_atlag_ar FROM auto2;

    DBMS_OUTPUT.PUT_LINE('Az autók átlagára: ' || ROUND(v_atlag_ar, 2) || ' Ft');
END Atlag;

begin 
    Atlag();
end;
CREATE OR REPLACE PROCEDURE AtlagSzin (p_szin IN varchar2) AS
    v_atlag_ar NUMBER;
BEGIN
    SELECT AVG(ar) INTO v_atlag_ar FROM auto2 WHERE szin = p_szin;

    DBMS_OUTPUT.PUT_LINE('A(z) ' || p_szin || ' színű autók átlagára: ' || ROUND(v_atlag_ar, 2) || ' Ft');
END ;

begin 
    AtlagSzin('Kék');
end;
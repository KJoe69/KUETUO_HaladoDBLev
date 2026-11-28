CREATE OR REPLACE PROCEDURE AutoTorol (p_id IN auto2.id%TYPE) AS
BEGIN
    delete from auto2 WHERE id = p_id;

    DBMS_OUTPUT.PUT_LINE('Sikeres törlés: ' || p_id || ' azonosítójú autó törölve lett.');
END ;

Begin
    AutoTorol(9);
End;

Select * from auto2 where id = 9;
CREATE OR REPLACE PROCEDURE AutoSzinModosit (
    p_id      IN auto2.id%TYPE,
    p_uj_szin IN auto2.szin%TYPE
) AS
BEGIN
    UPDATE auto2 SET szin = p_uj_szin WHERE id = p_id;

    DBMS_OUTPUT.PUT_LINE('Sikeres módosítás: ' || p_id || ' azonosítójú autó színe módosítva lett: ' || p_uj_szin);
END ;

Begin
    AutoSzinModosit(9, 'Világoskék');
End;

Select * from auto2 where id = 9;

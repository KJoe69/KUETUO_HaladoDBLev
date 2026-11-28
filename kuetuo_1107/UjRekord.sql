CREATE OR REPLACE PROCEDURE UjAutoFelvitel (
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
    UjAutoFelvitel('XYZ789', 'Toyota Corolla', 'Kék', 3, 2500000, TO_DATE('2025-12-31', 'YYYY-MM-DD'));
End;

Select * from auto2;
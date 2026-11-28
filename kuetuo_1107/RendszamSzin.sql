CREATE OR REPLACE FUNCTION RendszamSzin (p_rendszam IN VARCHAR2) RETURN VARCHAR2 AS
    v_szin varchar2(20);
BEGIN
    SELECT szin INTO v_szin FROM auto2 WHERE TRIM(UPPER(rendszam)) = TRIM(UPPER(p_rendszam));

    RETURN v_szin;
END;

begin
    DBMS_OUTPUT.PUT_LINE(RendszamSzin('ABC123'));
    DBMS_OUTPUT.PUT_LINE(RendszamSzin('MNS418'));
end;

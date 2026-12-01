-- a
CREATE OR REPLACE PROCEDURE UjAuto (
    p_id          IN AUTO2.ID%TYPE,
    p_rendszam    IN AUTO2.RENDSZAM%TYPE,
    p_tipus       IN AUTO2.TIPUS%TYPE,
    p_szin        IN AUTO2.SZIN%TYPE,
    p_kor         IN AUTO2.KOR%TYPE,
    p_ar          IN AUTO2.AR%TYPE,
    p_muszaki_erv IN AUTO2.MUSZAKI_ERV%TYPE
)
IS
BEGIN
    INSERT INTO AUTO2 (ID, RENDSZAM, TIPUS, SZIN, KOR, AR, MUSZAKI_ERV)
    VALUES (p_id, p_rendszam, p_tipus, p_szin, p_kor, p_ar, p_muszaki_erv);
END;

-- b
create or replace procedure AutoModosit (idbe in number, szinbe in char) as
begin
    update auto2 set szin = szinbe where id = idbe;
end;
    
-- c
create or replace procedure AutoTorol (idbe in number) as
begin
    delete from auto2 where id = idbe;
end;

-- 4
create or replace package AutoCsomag as
    procedure UjAuto (
        p_id          IN AUTO2.ID%TYPE,
        p_rendszam    IN AUTO2.RENDSZAM%TYPE,
        p_tipus       IN AUTO2.TIPUS%TYPE,
        p_szin        IN AUTO2.SZIN%TYPE,
        p_kor         IN AUTO2.KOR%TYPE,
        p_ar          IN AUTO2.AR%TYPE,
        p_muszaki_erv IN AUTO2.MUSZAKI_ERV%TYPE
    );
    procedure AutoModosit (idbe in number, szinbe in char);
    procedure AutoTorol (idbe in number);
end AutoCsomag;

-- 5
create or replace package body AutoCsomag as
    procedure UjAuto (
        p_id          IN AUTO2.ID%TYPE,
        p_rendszam    IN AUTO2.RENDSZAM%TYPE,
        p_tipus       IN AUTO2.TIPUS%TYPE,
        p_szin        IN AUTO2.SZIN%TYPE,
        p_kor         IN AUTO2.KOR%TYPE,
        p_ar          IN AUTO2.AR%TYPE,
        p_muszaki_erv IN AUTO2.MUSZAKI_ERV%TYPE
    ) is
    begin
        INSERT INTO AUTO2 (ID, RENDSZAM, TIPUS, SZIN, KOR, AR, MUSZAKI_ERV)
        VALUES (p_id, p_rendszam, p_tipus, p_szin, p_kor, p_ar, p_muszaki_erv);
    end;

    procedure AutoModosit (idbe in number, szinbe in char) is
    begin
        update auto2 set szin = szinbe where id = idbe;
    end;

    procedure AutoTorol (idbe in number) is
    begin
        delete from auto2 where id = idbe;
    end;
end AutoCsomag;

begin
    AutoCsomag.UjAuto(15, 'BBB222', 'Suzuki', 'Barna', 2, 20000, to_date('2025-12-31', 'YYYY-MM-DD'));
    AutoCsomag.UjAuto(16, 'CCC333', 'Toyota', 'Fekete', 3, 30000, to_date('2026-12-31', 'YYYY-MM-DD'));
end; 

begin
    AutoCsomag.AutoTorol(16);
end;


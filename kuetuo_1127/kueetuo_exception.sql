-- 0. task

declare
    x auto2.tipus%type;
begin
    select TIPUS into x from auto2 where rendszam = 'ABC123';
    dbms_output.put_line('A keresett autó típusa: ' || x);
end;

-- 1. task
-- a
create or replace procedure TipushozRendszam (betip IN char) as
rsz auto2.rendszam%type;
begin
    select rendszam into rsz from auto2 where tipus = betip;
    dbms_output.put_line('A keresett autó rendszáma: ' || rsz);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        dbms_output.put_line('Nincs ilyen típusú autó az adatbázisban!');
    WHEN TOO_MANY_ROWS THEN
        dbms_output.put_line('Több ilyen típusú autó is van az adatbázisban!');
end;

select * from auto2;

begin
    TipushozRendszam('Mercédesz');
    TipushozRendszam('Opel Corsa');
end;

-- b
create or replace procedure TorolRendszam (rszbe IN char) as
    db int;
    rsz_kivetel exception;
begin
    select count(*) into db from auto2 where rendszam = rszbe;
    if db = 0 then
        raise rsz_kivetel;
    else
        delete from auto2 where rendszam = rszbe;
        commit;
        dbms_output.put_line('A törlés sikeres!');
    end if;
EXCEPTION
    WHEN rsz_kivetel THEN
        dbms_output.put_line('Nincs ilyen rendszámú autó az adatbázisban! ' || rszbe);
end;

begin
    TorolRendszam('abc999');
end;

-- c
create or replace procedure Szamol (a IN int, muv in varchar, b in int) is
    ert float;
    jel char(1);
    hibas_muvelet exception;
begin
    case muv
        when 'meg' then
            jel := '+';
            ert := a + b;
        when 'bol' then
            jel := '-';
            ert := a - b;
        when 'szor' then
            jel := '*';
            ert := a * b;
        when 'oszt' then
            jel := '/';
            ert := a / b;
        else
            raise hibas_muvelet;
    end case;
    dbms_output.put_line('A művelet eredménye: ' || a || ' ' || jel || ' ' || b || ' = ' || ert);
EXCEPTION
    WHEN hibas_muvelet THEN
        dbms_output.put_line('Hibás művelet! ' || a || ' ' || muv || ' ' || b);
end;

begin
    Szamol(9, 'x', 10);
    Szamol(9, 'meg', 10);
end;


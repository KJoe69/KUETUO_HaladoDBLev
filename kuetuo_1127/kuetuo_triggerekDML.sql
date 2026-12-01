-- a

-- b
CREATE TABLE AUTONAPLO (
    DATUM   TIMESTAMP(6),
    ESEMENY VARCHAR2(30),
    ADAT    VARCHAR2(150)
);

-- c
CREATE OR REPLACE TRIGGER TriggerAutoInsert
AFTER INSERT ON AUTO2
FOR EACH ROW
BEGIN
    INSERT INTO AUTONAPLO (DATUM, ESEMENY, ADAT)
    VALUES (
        SYSTIMESTAMP,
        'Beszúrás',
        'ID: ' || :NEW.ID || ', Rendszám: ' || :NEW.RENDSZAM || ', Típus: ' || :NEW.TIPUS || ', Ár: ' || :NEW.AR
    );
END;





-- d

create or replace trigger TriggerAutoUpdate
AFTER UPDATE ON AUTO2
FOR EACH ROW
BEGIN
    INSERT INTO AUTONAPLO (DATUM, ESEMENY, ADAT)
    VALUES (
        SYSTIMESTAMP,
        'Módosítás',
        'ID: ' || :NEW.ID || ', Rendszám: ' || :NEW.RENDSZAM || ', Típus: ' || :NEW.TIPUS || ', Ár: ' || :NEW.AR
    );
END;


-- e
create or replace trigger TriggerAutoDelete
AFTER DELETE ON AUTO2
FOR EACH ROW
BEGIN
    INSERT INTO AUTONAPLO (DATUM, ESEMENY, ADAT)
    VALUES (
        SYSTIMESTAMP,
        'Törlés',
        'ID: ' || :OLD.ID || ', Rendszám: ' || :OLD.RENDSZAM || ', Típus: ' || :OLD.TIPUS || ', Ár: ' || :OLD.AR
    );
END;

-- f
BEGIN
    AutoCsomag.UjAuto(20, 'GHI222', 'BMW 3 Series', 'Kék', 3, 7500000, DATE '2025-12-15');
    AutoCsomag.AutoModosit(20, 'Piros');
    AutoCsomag.AutoTorol(20);
END;
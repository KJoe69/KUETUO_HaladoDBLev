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

-- BEGIN
--     AutoCsomag.UjAuto(15, 'BBB222', 'Suzuki', 'Barna', 2, 20000, to_date('2025-12-31', 'YYYY-MM-DD'));
-- END;

-- select * from autonaplo;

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

-- BEGIN
--     AutoCsomag.AutoModosit(15, 'Zöld');
-- END;

-- select * from autonaplo;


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
    AutoCsomag.UjAuto(16, 'GHI222', 'BMW 3 Series', 'Kék', 3, 7500000, DATE '2025-12-15');
    AutoCsomag.AutoModosit(16, 'Piros');
    AutoCsomag.AutoTorol(16);
END;

select * from autonaplo;

/*
    2. TASK
*/
-- előző triggerek törlése
DROP TRIGGER TriggerAutoInsert;
DROP TRIGGER TriggerAutoUpdate;
DROP TRIGGER TriggerAutoDelete;

-- univerzális trigger
CREATE OR REPLACE TRIGGER trg_Auto2_Naplo
AFTER INSERT OR UPDATE OR DELETE ON Auto2
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO AutoNaplo (DATUM, ESEMENY, ADAT)
        VALUES (
            SYSDATE,
            'INSERT',
            'ID: ' || :NEW.ID ||
            ', szín: ' || NVL(:NEW.Szin, 'NULL')
        );

    ELSIF UPDATING THEN
        INSERT INTO AutoNaplo (DATUM, ESEMENY, ADAT)
        VALUES (
            SYSDATE,
            'UPDATE',
            'ID: ' || :OLD.ID || ' -> ' || :NEW.ID ||
            ', régi szín: ' || NVL(:OLD.Szin, 'NULL') ||
            ', új szín: ' || NVL(:NEW.Szin, 'NULL')
        );

    ELSIF DELETING THEN
        INSERT INTO AutoNaplo (DATUM, ESEMENY, ADAT)
        VALUES (
            SYSDATE,
            'DELETE',
            'ID: ' || :OLD.ID ||
            ', törölt autó színe: ' || NVL(:OLD.Szin, 'NULL')
        );
    END IF;
END;
/

BEGIN
    AutoCsomag.UjAuto(16, 'GHI222', 'BMW 3 Series', 'Kék', 3, 7500000, DATE '2025-12-15');
    AutoCsomag.AutoModosit(16, 'Piros');
    AutoCsomag.AutoTorol(16);
END;

select * from autonaplo;

/*
    3. TASK
*/
-- tábla létrehozása
CREATE TABLE Table4 (
    ID   NUMBER(30) NOT NULL,
    ADAT VARCHAR2(40)
);

-- trigger létrehozása
CREATE OR REPLACE TRIGGER AutoIdGen FOR INSERT ON Table4
COMPOUND TRIGGER

    v_kovetkezo_id Table4.ID%TYPE;

    BEFORE STATEMENT IS
    BEGIN
        SELECT NVL(MAX(ID), 0) + 1 AS ID
        INTO v_kovetkezo_id
        FROM Table4;
    END BEFORE STATEMENT;

    BEFORE EACH ROW IS
    BEGIN
        :NEW.ID := v_kovetkezo_id;
        v_kovetkezo_id := v_kovetkezo_id + 1;
    END BEFORE EACH ROW;

END AutoIdGen;


INSERT INTO Table4 (ADAT) VALUES ('OneData');
INSERT INTO Table4 (ADAT) VALUES ('TwoData_1'), ('TwoData_2');

SELECT * FROM Table4;

/*
    4. TASK
*/
-- tábla létrehozása 
CREATE TABLE Table5 (
    KOD  NUMBER(38) NOT NULL,
    ADAT VARCHAR2(10),

    CONSTRAINT chk_Table5_Adat
        CHECK (ADAT IN ('igen', 'nem'))
);

-- trigger létrehozása
CREATE OR REPLACE TRIGGER T5_Javitas
BEFORE INSERT OR UPDATE OF ADAT ON Table5
FOR EACH ROW
BEGIN
    :NEW.ADAT := LOWER(:NEW.ADAT);
END;

INSERT INTO Table5 (KOD, ADAT) VALUES (1, 'IGEN');

INSERT INTO Table5 (KOD, ADAT) VALUES (2, 'NeM');

INSERT INTO Table5 (KOD, ADAT) VALUES (2, 'talán');

SELECT * FROM Table5;


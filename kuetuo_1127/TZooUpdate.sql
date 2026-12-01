CREATE OR REPLACE TRIGGER TZooUpdate
AFTER UPDATE ON Zoo
FOR EACH ROW
BEGIN
    INSERT INTO ZooLogs (DATUM, EVENT, ADAT)
    VALUES (
        SYSDATE,
        'UPDATE',
        'OLD: ID=' || :OLD.ID || '; Nev=' || :OLD.Nev || '; Fajta=' || :OLD.Fajta ||
        '; Szuletett=' || TO_CHAR(:OLD.Szuletett, 'YYYY-MM-DD') ||
        '; Suly=' || :OLD.Suly || '; Ertek=' || :OLD.Ertek || '; Gondozo=' || :OLD.Gondozo ||
        ' | NEW: ID=' || :NEW.ID || '; Nev=' || :NEW.Nev || '; Fajta=' || :NEW.Fajta ||
        '; Szuletett=' || TO_CHAR(:NEW.Szuletett, 'YYYY-MM-DD') ||
        '; Suly=' || :NEW.Suly || '; Ertek=' || :NEW.Ertek || '; Gondozo=' || :NEW.Gondozo
    );
END;
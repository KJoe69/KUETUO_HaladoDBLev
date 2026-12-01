CREATE OR REPLACE TRIGGER TZooInsert
AFTER INSERT ON Zoo
FOR EACH ROW
BEGIN
    INSERT INTO ZooLogs (DATUM, EVENT, ADAT)
    VALUES (
        SYSDATE,
        'INSERT',
        'ID=' || :NEW.ID || '; Nev=' || :NEW.Nev || '; Fajta=' || :NEW.Fajta ||
        '; Szuletett=' || TO_CHAR(:NEW.Szuletett, 'YYYY-MM-DD') ||
        '; Suly=' || :NEW.Suly || '; Ertek=' || :NEW.Ertek || '; Gondozo=' || :NEW.Gondozo
    );
END;
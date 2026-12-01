CREATE OR REPLACE TRIGGER TZooDelete
AFTER DELETE ON Zoo
FOR EACH ROW
BEGIN
    INSERT INTO ZooLogs (DATUM, EVENT, ADAT)
    VALUES (
        SYSDATE,
        'DELETE',
        'ID=' || :OLD.ID || '; Nev=' || :OLD.Nev || '; Fajta=' || :OLD.Fajta ||
        '; Szuletett=' || TO_CHAR(:OLD.Szuletett, 'YYYY-MM-DD') ||
        '; Suly=' || :OLD.Suly || '; Ertek=' || :OLD.Ertek || '; Gondozo=' || :OLD.Gondozo
    );
END;
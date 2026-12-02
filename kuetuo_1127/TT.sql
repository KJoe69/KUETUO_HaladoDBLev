CREATE OR REPLACE TRIGGER TT
AFTER DELETE ON Vasarlo
FOR EACH ROW
BEGIN
    INSERT INTO Naplo5 (Esemeny, Adat, Datum)
    VALUES (
        'Törlés',
        :OLD.VID || ', ' || SYS_CONTEXT('APEX$SESSION', 'APP_USER'),
        LOCALTIMESTAMP
    );
END;


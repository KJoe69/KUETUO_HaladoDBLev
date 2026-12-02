CREATE OR REPLACE TRIGGER TB
AFTER INSERT ON Vasarlo
FOR EACH ROW
BEGIN
    INSERT INTO Naplo5 (Esemeny, Adat, Datum)
    VALUES (
        'Beszúrás',
        :NEW.VID || ' - ' || :NEW.NEV || ' - ' || :NEW.CIM,
        LOCALTIMESTAMP
    );
END;

CREATE OR REPLACE TRIGGER TM
AFTER UPDATE ON Vasarlo
FOR EACH ROW
BEGIN
    INSERT INTO Naplo5 (Esemeny, Adat, Datum)
    VALUES (
        'Módosítás',
        :OLD.VID || '_' || :NEW.VID || ', ' ||
        :OLD.NEV || '_' || :NEW.NEV || ', ' ||
        :OLD.CIM || '_' || :NEW.CIM || ', ' ||
        TO_CHAR(:OLD.FIZMOD) || '_' || TO_CHAR(:NEW.FIZMOD),
        LOCALTIMESTAMP
    );
END;

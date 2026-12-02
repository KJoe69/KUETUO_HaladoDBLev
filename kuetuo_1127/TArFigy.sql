CREATE OR REPLACE TRIGGER TArFigy
BEFORE UPDATE OF AR ON Termek
FOR EACH ROW
BEGIN
    IF :OLD.AR IS NOT NULL
       AND :NEW.AR IS NOT NULL
       AND :NEW.AR <> :OLD.AR
       AND (
           :NEW.AR >= :OLD.AR * 1.20
           OR :NEW.AR <= :OLD.AR * 0.80
       )
    THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Nem megengedett mértékű a módosítás.'
        );
    END IF;
END;

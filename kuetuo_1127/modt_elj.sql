CREATE OR REPLACE PROCEDURE ModT (
    p_tkod IN Termek.TKOD%TYPE,
    p_ar   IN Termek.AR%TYPE
)
IS
BEGIN
    UPDATE Termek
    SET AR = p_ar
    WHERE TKOD = p_tkod;
END ModT;

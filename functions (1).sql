CREATE OR REPLACE FUNCTION oblicz_sume_punktow(id_gracza INT)
RETURNS INT AS $$
DECLARE
    suma INT;
BEGIN
    SELECT COALESCE(SUM(punkty), 0) INTO suma
    FROM historiapunktow
    WHERE gracz_id = id_gracza;
    RETURN suma;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION sprawdz_wiek_gracza_w_zgloszeniu(id_gracza INT, id_turnieju INT)
RETURNS INT AS $$
DECLARE
    data_urodzenia DATE;
    data_zgloszenia TIMESTAMP;
    wiek INT;
BEGIN
    SELECT g.data_urodzenia INTO data_urodzenia
    FROM gracz g
    WHERE g.id_gracz = id_gracza;

    SELECT z.data_zgloszenia INTO data_zgloszenia
    FROM zgloszenie z
    WHERE z.gracz_id = id_gracza AND z.turniej_id = id_turnieju
    ORDER BY z.data_zgloszenia LIMIT 1;

    IF data_urodzenia IS NULL OR data_zgloszenia IS NULL THEN
        RETURN NULL;
    END IF;

    wiek := DATE_PART('year', age(data_zgloszenia, data_urodzenia));
    RETURN wiek;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION dodaj_punkty_dla_nowego_gracza()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO historiapunktow (gracz_id, data, punkty)
    VALUES (NEW.id_gracz, CURRENT_DATE, 0);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_dodaj_punkty_po_graczu
AFTER INSERT ON gracz
FOR EACH ROW
EXECUTE FUNCTION dodaj_punkty_dla_nowego_gracza();

CREATE OR REPLACE FUNCTION sprawdz_unikalny_pesel()
RETURNS TRIGGER AS $$
DECLARE
    liczba_graczy INT;
    liczba_sedziow INT;
BEGIN
    SELECT COUNT(*) INTO liczba_graczy FROM gracz WHERE pesel = NEW.pesel;
    SELECT COUNT(*) INTO liczba_sedziow FROM sedzia WHERE pesel = NEW.pesel;

    IF (TG_TABLE_NAME = 'gracz' AND liczba_sedziow > 0)
    OR (TG_TABLE_NAME = 'sedzia' AND liczba_graczy > 0) THEN
        RAISE EXCEPTION 'PESEL musi być unikalny wśród graczy i sędziów';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_unikalny_pesel_gracz
BEFORE INSERT OR UPDATE ON gracz
FOR EACH ROW
EXECUTE FUNCTION sprawdz_unikalny_pesel();

CREATE TRIGGER trg_unikalny_pesel_sedzia
BEFORE INSERT OR UPDATE ON sedzia
FOR EACH ROW
EXECUTE FUNCTION sprawdz_unikalny_pesel();

BEGIN ISOLATION LEVEL SERIALIZABLE;

SELECT punkty FROM historiapunktow
WHERE gracz_id = 1
ORDER BY data DESC
LIMIT 1
FOR UPDATE;

INSERT INTO historiapunktow (gracz_id, data, punkty)
VALUES (1, CURRENT_DATE, 2);

COMMIT;

---------------------------------
BEGIN;

SELECT * FROM turniej WHERE id_turniej = 1 FOR UPDATE;

INSERT INTO nagroda (turniej_id, nazwa, wartosc)
VALUES (1, 'Nagroda za Fair Play', 200.00);

COMMIT;

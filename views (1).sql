CREATE VIEW widok_partii AS
SELECT
    p.id_partia,
    t.nazwa AS nazwa_turnieju,
    gb.imie || ' ' || gb.nazwisko AS gracz_bialy,
    gc.imie || ' ' || gc.nazwisko AS gracz_czarny,
    p.zwyciezca,
    p.data_gry,
    tz.nazwa AS typ_zakonczenia
FROM partia p
JOIN turniej t ON p.turniej_id = t.id_turniej
JOIN gracz gb ON p.gracz_bialy_id = gb.id_gracz
JOIN gracz gc ON p.gracz_czarny_id = gc.id_gracz
JOIN typzakonczeniapartii tz ON p.typ_zakonczenia = tz.id_typ_zakonczenia;


CREATE VIEW widok_zgloszen AS
SELECT
    z.id_zgloszenie,
    g.imie || ' ' || g.nazwisko AS gracz,
    t.nazwa AS turniej,
    z.data_zgloszenia,
    z.status_zgloszenia
FROM zgloszenie z
JOIN gracz g ON z.gracz_id = g.id_gracz
JOIN turniej t ON z.turniej_id = t.id_turniej;


CREATE VIEW ranking_graczy AS
SELECT
    g.id_gracz,
    g.imie,
    g.nazwisko,
    SUM(h.punkty) AS suma_punktow
FROM gracz g
JOIN historiapunktow h ON g.id_gracz = h.gracz_id
GROUP BY g.id_gracz, g.imie, g.nazwisko
ORDER BY suma_punktow DESC;

-- Adresy
INSERT INTO adres (ulica, miasto, kod_pocztowy, wojewodztwo) VALUES
('Szachowa 1', 'Warszawa', '00-001', 'Mazowieckie'),
('Hetmańska 3', 'Kraków', '30-002', 'Małopolskie'),
('Gambitowa 7', 'Gdańsk', '80-003', 'Pomorskie');

-- Kluby
INSERT INTO klub (nazwa, adres_id) VALUES
('Szach Mat', 1),
('Hetmani Polski', 2);

-- Miejsca
INSERT INTO miejsce (nazwa, adres_id) VALUES
('Hala Szachowa', 1),
('Centrum Turniejowe', 2);

-- Typy turniejów
INSERT INTO typturnieju (nazwa, opis) VALUES
('Klasyczny', 'Standardowy turniej szachowy'),
('Błyskawiczny', 'Turniej z krótkim czasem gry');

-- Poziomy ligi
INSERT INTO poziomligi (nazwa) VALUES
('Ekstraklasa'),
('I Liga');

-- Turnieje
INSERT INTO turniej (nazwa, data_rozpoczecia, data_zakonczenia, liczba_rund, typ_turnieju_id, miejsce_id, poziom_id) VALUES
('Turniej Noworoczny', '2025-01-10', '2025-01-15', 7, 1, 1, 1),
('Turniej Wiosenny', '2025-03-05', '2025-03-10', 5, 2, 2, 2);

-- Sędziowie
INSERT INTO sedzia (imie, nazwisko, pesel, data_urodzenia, id_turniej) VALUES
('Jan', 'Kowalski', '90010112345', '1990-01-01', 1),
('Anna', 'Nowak', '85050567890', '1985-05-05', 2);

-- Gracze
INSERT INTO gracz (imie, nazwisko, pesel, data_urodzenia, klub_id) VALUES
('Krzysztof', 'Maj', '01020345678', '2001-02-03', 1),
('Piotr', 'Lis', '99040512345', '1999-04-05', 2),
('Zofia', 'Nowicka', '95030598765', '1995-03-05', 1);

-- Typy zakończeń partii
INSERT INTO typzakonczeniapartii (nazwa, opis) VALUES
('Mat', 'Zakończenie przez mata'),
('Czas', 'Zakończenie przez upływ czasu'),
('Remis', 'Zakończenie remisem');

-- Partie
INSERT INTO partia (turniej_id, gracz_bialy_id, gracz_czarny_id, zwyciezca, data_gry, typ_zakonczenia) VALUES
(1, 1, 2, 'bialy', '2025-01-11 10:00:00', 1),
(1, 2, 3, 'czarny', '2025-01-12 12:00:00', 2),
(2, 1, 3, 'remis', '2025-03-06 14:00:00', 3);

-- Zgłoszenia
INSERT INTO zgloszenie (gracz_id, turniej_id, data_zgloszenia, status_zgloszenia) VALUES
(1, 1, '2024-12-20 10:00:00', 'zaakceptowane'),
(2, 1, '2024-12-21 11:00:00', 'zaakceptowane'),
(3, 2, '2025-02-15 09:00:00', 'oczekujące');

-- Nagrody
INSERT INTO nagroda (turniej_id, nazwa, wartosc) VALUES
(1, 'I miejsce', 1000.00),
(1, 'II miejsce', 500.00),
(2, 'Nagroda specjalna', 300.00);

-- Historia punktów
INSERT INTO historiapunktow (gracz_id, data, punkty) VALUES
(1, '2025-01-15', 5),
(2, '2025-01-15', 4),
(3, '2025-03-10', 3);

-- Rodzaje kar
INSERT INTO rodzaj_kary (nazwa, opis) VALUES
('Spóźnienie', 'Gracz spóźnił się na partię'),
('Nieobecność', 'Gracz nie stawił się do gry');

-- Kary
INSERT INTO kara (gracz_id, rodzaj_kary_id, data) VALUES
(2, 1, '2025-01-12'),
(3, 2, '2025-03-06');

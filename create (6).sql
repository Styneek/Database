
CREATE TABLE adres (
    id_adres SERIAL PRIMARY KEY,
    ulica VARCHAR(100) NOT NULL,
    miasto VARCHAR(50) NOT NULL,
    kod_pocztowy VARCHAR(10) NOT NULL,
    wojewodztwo VARCHAR(50) NOT NULL
);

CREATE TABLE klub (
    id_klub SERIAL PRIMARY KEY,
    nazwa VARCHAR(100) NOT NULL,
    adres_id INTEGER REFERENCES adres(id_adres) ON DELETE SET NULL
);

CREATE TABLE miejsce (
    id_miejsce SERIAL PRIMARY KEY,
    nazwa VARCHAR(100) NOT NULL,
    adres_id INTEGER REFERENCES adres(id_adres) ON DELETE SET NULL
);

CREATE TABLE typturnieju (
    id_typ SERIAL PRIMARY KEY,
    nazwa VARCHAR(50) NOT NULL,
    opis VARCHAR(100)
);

CREATE TABLE poziomligi (
    id_poziom SERIAL PRIMARY KEY,
    nazwa VARCHAR(50) NOT NULL
);

CREATE TABLE turniej (
    id_turniej SERIAL PRIMARY KEY,
    nazwa VARCHAR(100) NOT NULL,
    data_rozpoczecia DATE NOT NULL,
    data_zakonczenia DATE NOT NULL,
    liczba_rund INTEGER NOT NULL CHECK (liczba_rund > 0),
    typ_turnieju_id INTEGER REFERENCES typturnieju(id_typ),
    miejsce_id INTEGER REFERENCES miejsce(id_miejsce),
    poziom_id INTEGER REFERENCES poziomligi(id_poziom)
);

CREATE TABLE sedzia (
    id_sedzia SERIAL PRIMARY KEY,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    pesel VARCHAR(11) UNIQUE NOT NULL,
    data_urodzenia DATE NOT NULL,
    id_turniej INTEGER REFERENCES turniej(id_turniej) ON DELETE CASCADE
);

CREATE TABLE gracz (
    id_gracz SERIAL PRIMARY KEY,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    pesel VARCHAR(11) UNIQUE NOT NULL,
    data_urodzenia DATE NOT NULL,
    klub_id INTEGER REFERENCES klub(id_klub)
);

CREATE TABLE typzakonczeniapartii (
    id_typ_zakonczenia SERIAL PRIMARY KEY,
    nazwa VARCHAR(50) NOT NULL,
    opis VARCHAR(100)
);

CREATE TABLE partia (
    id_partia SERIAL PRIMARY KEY,
    turniej_id INTEGER REFERENCES turniej(id_turniej) ON DELETE CASCADE,
    gracz_bialy_id INTEGER REFERENCES gracz(id_gracz),
    gracz_czarny_id INTEGER REFERENCES gracz(id_gracz),
    zwyciezca VARCHAR(10) CHECK (zwyciezca IN ('bialy', 'czarny', 'remis')),
    data_gry TIMESTAMP NOT NULL,
    typ_zakonczenia INTEGER REFERENCES typzakonczeniapartii(id_typ_zakonczenia)
);

CREATE TABLE zgloszenie (
    id_zgloszenie SERIAL PRIMARY KEY,
    gracz_id INTEGER REFERENCES gracz(id_gracz) ON DELETE CASCADE,
    turniej_id INTEGER REFERENCES turniej(id_turniej) ON DELETE CASCADE,
    data_zgloszenia TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status_zgloszenia VARCHAR(50) NOT NULL
);

CREATE TABLE nagroda (
    id_nagroda SERIAL PRIMARY KEY,
    turniej_id INTEGER REFERENCES turniej(id_turniej) ON DELETE CASCADE,
    nazwa VARCHAR(100) NOT NULL,
    wartosc DECIMAL(10,2) NOT NULL CHECK (wartosc >= 0)
);

CREATE TABLE historiapunktow (
    id_punkty SERIAL PRIMARY KEY,
    gracz_id INTEGER REFERENCES gracz(id_gracz) ON DELETE CASCADE,
    data DATE NOT NULL,
    punkty INTEGER NOT NULL
);

CREATE TABLE rodzaj_kary (
    id_rodzaj SERIAL PRIMARY KEY,
    nazwa VARCHAR(50) NOT NULL,
    opis VARCHAR(150)
);

CREATE TABLE kara (
    id_kara SERIAL PRIMARY KEY,
    gracz_id INTEGER REFERENCES gracz(id_gracz) ON DELETE CASCADE,
    rodzaj_kary_id INTEGER REFERENCES rodzaj_kary(id_rodzaj),
    data DATE NOT NULL
);

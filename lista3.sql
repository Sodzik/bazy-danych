DROP DATABASE IF EXISTS Biblioteka;

CREATE DATABASE Biblioteka
CHARACTER SET utf8mb4
COLLATE utf8mb4_polish_ci;

USE Biblioteka;

CREATE TABLE Czytelnicy (
    id_czytelnika INT AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(50) NOT NULL,
    nazwisko VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    data_rejestracji DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE Ksiazki (
    id_ksiazki INT AUTO_INCREMENT PRIMARY KEY,
    tytul VARCHAR(100) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    rok_wydania INT NOT NULL,
    dostepna BOOLEAN NOT NULL DEFAULT TRUE,
    CHECK (rok_wydania >= 1450 AND rok_wydania <= 2026)
);

CREATE TABLE Wypozyczenia (
    id_czytelnika INT NOT NULL,
    id_ksiazki INT NOT NULL,
    data_wypozyczenia DATE NOT NULL,
    data_zwrotu DATE DEFAULT NULL,

    PRIMARY KEY (
        id_czytelnika,
        id_ksiazki,
        data_wypozyczenia
    ),

    FOREIGN KEY (id_czytelnika)
        REFERENCES Czytelnicy(id_czytelnika)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    FOREIGN KEY (id_ksiazki)
        REFERENCES Ksiazki(id_ksiazki)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Czytelnicy
(imie, nazwisko, email)
VALUES
('Anna', 'Wyżlińska', 'anna@gmail.com'),
('Jan', 'Duduś', 'jan@yahoo.com'),
('Maria', 'Magdalena', 'maria@onet.pl'),
('Piotr', 'Żyła', 'piotr@wp.pl');

INSERT INTO Ksiazki
(tytul, autor, rok_wydania)
VALUES
('Lalka', 'Boleslaw Prus', 1890),
('Pan Tadeusz', 'Adam Mickiewicz', 1834),
('Quo Vadis', 'Henryk Sienkiewicz', 1896),
('Ferdydurke', 'Witold Gombrowicz', 1937);

INSERT INTO Wypozyczenia
(id_czytelnika, id_ksiazki, data_wypozyczenia, data_zwrotu)
VALUES
(1, 1, '2026-10-01', '2026-10-10'),
(1, 2, '2026-10-12', NULL),
(2, 3, '2026-10-05', '2026-10-15'),
(3, 4, '2026-10-10', NULL),
(4, 1, '2026-10-15', NULL);




CREATE VIEW Widok_Wypozyczenia AS
SELECT
    Czytelnicy.imie,
    Czytelnicy.nazwisko,
    Ksiazki.tytul,
    Wypozyczenia.data_wypozyczenia,
    Wypozyczenia.data_zwrotu
FROM Wypozyczenia
JOIN Czytelnicy
    ON Wypozyczenia.id_czytelnika =
       Czytelnicy.id_czytelnika
JOIN Ksiazki
    ON Wypozyczenia.id_ksiazki =
       Ksiazki.id_ksiazki;
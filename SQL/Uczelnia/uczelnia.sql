
-- =====================================================================
-- Baza ćwiczeniowa UCZELNIA — tworzenie zapytań, składnia, aliasy (MySQL 8)
-- 6 tabel: Wydzialy, Kierunki, Prowadzacy, Studenci, Przedmioty, Oceny
-- Kilka tabel ma kolumny o tych samych nazwach (nazwa, imie, nazwisko, email,
-- id_kierunku, id_wydzialu) — przy złączeniach trzeba używać aliasów.
-- Uruchom skrypt w całości na pustej bazie:
--   CREATE DATABASE Uczelnia CHARACTER SET utf8mb4;
--   USE Uczelnia;
-- =====================================================================

-- MySQL: ta linia sprawia, że polskie litery zapiszą się poprawnie
SET NAMES utf8mb4;

DROP TABLE IF EXISTS Oceny;
DROP TABLE IF EXISTS Przedmioty;
DROP TABLE IF EXISTS Studenci;
DROP TABLE IF EXISTS Prowadzacy;
DROP TABLE IF EXISTS Kierunki;
DROP TABLE IF EXISTS Wydzialy;

CREATE TABLE Wydzialy (
    id_wydzialu  INT          NOT NULL PRIMARY KEY,
    nazwa        VARCHAR(60)  NOT NULL,
    budynek      CHAR(1)      NOT NULL
);

CREATE TABLE Kierunki (
    id_kierunku   INT          NOT NULL PRIMARY KEY,
    nazwa         VARCHAR(60)  NOT NULL,
    id_wydzialu   INT          NOT NULL,
    stopien       VARCHAR(3)   NOT NULL,
    limit_miejsc  INT          NOT NULL,
    FOREIGN KEY (id_wydzialu) REFERENCES Wydzialy(id_wydzialu)
);

CREATE TABLE Prowadzacy (
    id_prowadzacego  INT          NOT NULL PRIMARY KEY,
    tytul            VARCHAR(20)  NOT NULL,
    imie             VARCHAR(40)  NOT NULL,
    nazwisko         VARCHAR(40)  NOT NULL,
    email            VARCHAR(80)  NULL,
    id_wydzialu      INT          NOT NULL,
    id_kierownika    INT          NULL,
    FOREIGN KEY (id_wydzialu)   REFERENCES Wydzialy(id_wydzialu),
    FOREIGN KEY (id_kierownika) REFERENCES Prowadzacy(id_prowadzacego)
);

CREATE TABLE Studenci (
    id_studenta     INT           NOT NULL PRIMARY KEY,
    nr_albumu       INT           NOT NULL UNIQUE,
    imie            VARCHAR(40)   NOT NULL,
    nazwisko        VARCHAR(40)   NOT NULL,
    email           VARCHAR(80)   NULL,
    data_urodzenia  DATE          NOT NULL,
    miasto          VARCHAR(40)   NOT NULL,
    id_kierunku     INT           NOT NULL,
    rok_studiow     INT           NOT NULL,
    stypendium      DECIMAL(7,2)  NULL,
    FOREIGN KEY (id_kierunku) REFERENCES Kierunki(id_kierunku)
);

CREATE TABLE Przedmioty (
    id_przedmiotu    INT          NOT NULL PRIMARY KEY,
    nazwa            VARCHAR(60)  NOT NULL,
    ects             INT          NOT NULL,
    liczba_godzin    INT          NOT NULL,
    semestr          INT          NOT NULL,
    id_kierunku      INT          NOT NULL,
    id_prowadzacego  INT          NOT NULL,
    FOREIGN KEY (id_kierunku)     REFERENCES Kierunki(id_kierunku),
    FOREIGN KEY (id_prowadzacego) REFERENCES Prowadzacy(id_prowadzacego)
);

-- tabela łącząca Studenci <-> Przedmioty: klucz główny z dwóch kolumn
CREATE TABLE Oceny (
    id_studenta       INT           NOT NULL,
    id_przedmiotu     INT           NOT NULL,
    ocena             DECIMAL(2,1)  NOT NULL,
    data_wystawienia  DATE          NOT NULL,
    PRIMARY KEY (id_studenta, id_przedmiotu),
    FOREIGN KEY (id_studenta)   REFERENCES Studenci(id_studenta),
    FOREIGN KEY (id_przedmiotu) REFERENCES Przedmioty(id_przedmiotu)
);


-- Wydzialy: 4 wierszy
INSERT INTO Wydzialy (id_wydzialu, nazwa, budynek) VALUES
(1, 'Informatyki i Zarządzania', 'A'),
(2, 'Ekonomii i Finansów', 'B'),
(3, 'Nauk Społecznych', 'C'),
(4, 'Prawa i Administracji', 'D');

-- Kierunki: 7 wierszy
INSERT INTO Kierunki (id_kierunku, nazwa, id_wydzialu, stopien, limit_miejsc) VALUES
(1, 'Informatyka', 1, 'I', 120),
(2, 'Zarządzanie', 1, 'I', 90),
(3, 'Informatyka', 1, 'II', 40),
(4, 'Finanse i rachunkowość', 2, 'I', 80),
(5, 'Ekonomia', 2, 'I', 60),
(6, 'Psychologia', 3, 'I', 100),
(7, 'Pedagogika', 3, 'II', 50);

-- Prowadzacy: 10 wierszy
INSERT INTO Prowadzacy (id_prowadzacego, tytul, imie, nazwisko, email, id_wydzialu, id_kierownika) VALUES
(1, 'prof. dr hab.', 'Andrzej', 'Nowakowski', 'a.nowakowski@uczelnia.edu.pl', 1, NULL),
(2, 'dr inż.', 'Karolina', 'Wilk', 'k.wilk@uczelnia.edu.pl', 1, 1),
(3, 'dr', 'Tomasz', 'Pawlik', 't.pawlik@uczelnia.edu.pl', 1, 1),
(4, 'mgr inż.', 'Joanna', 'Krupa', 'j.krupa@uczelnia.edu.pl', 1, 2),
(5, 'prof. dr hab.', 'Elżbieta', 'Majewska', 'e.majewska@uczelnia.edu.pl', 2, NULL),
(6, 'dr', 'Marcin', 'Sobczak', 'm.sobczak@uczelnia.edu.pl', 2, 5),
(7, 'mgr', 'Anna', 'Głowacka', NULL, 2, 6),
(8, 'dr hab.', 'Piotr', 'Zając', 'p.zajac@uczelnia.edu.pl', 3, NULL),
(9, 'dr', 'Magdalena', 'Wróblewska', 'm.wroblewska@uczelnia.edu.pl', 3, 8),
(10, 'mgr', 'Kamil', 'Rutkowski', NULL, 3, 9);

-- Studenci: 40 wierszy
INSERT INTO Studenci (id_studenta, nr_albumu, imie, nazwisko, email, data_urodzenia, miasto, id_kierunku, rok_studiow, stypendium) VALUES
(1, 45007, 'Dawid', 'Wójcik', 'dawid.wojcik@student.uczelnia.edu.pl', '2006-11-14', 'Bytom', 1, 1, NULL),
(2, 45014, 'Paulina', 'Michalska', 'paulina.michalska@student.uczelnia.edu.pl', '2005-08-20', 'Bytom', 1, 3, NULL),
(3, 45021, 'Kacper', 'Wieczorek', 'kacper.wieczorek@student.uczelnia.edu.pl', '2007-11-08', 'Zabrze', 1, 1, NULL),
(4, 45028, 'Karolina', 'Nowak', 'karolina.nowak@student.uczelnia.edu.pl', '2004-06-01', 'Gliwice', 1, 3, 1200.00),
(5, 45035, 'Anna', 'Piotrowska', 'anna.piotrowska@student.uczelnia.edu.pl', '2006-03-19', 'Zabrze', 1, 2, NULL),
(6, 45042, 'Wiktoria', 'Kozłowska', 'wiktoria.kozlowska@student.uczelnia.edu.pl', '2006-12-24', 'Chorzów', 1, 2, NULL),
(7, 45049, 'Dawid', 'Zieliński', 'dawid.zielinski@student.uczelnia.edu.pl', '2007-01-06', 'Katowice', 1, 1, NULL),
(8, 45056, 'Szymon', 'Szymański', 'szymon.szymanski@student.uczelnia.edu.pl', '2005-06-04', 'Gliwice', 1, 3, NULL),
(9, 45063, 'Wiktoria', 'Krawczyk', 'wiktoria.krawczyk@student.uczelnia.edu.pl', '2005-02-10', 'Katowice', 2, 3, NULL),
(10, 45070, 'Paulina', 'Mazur', 'paulina.mazur@student.uczelnia.edu.pl', '2005-05-14', 'Gliwice', 2, 3, NULL),
(11, 45077, 'Martyna', 'Wiśniewska', 'martyna.wisniewska@student.uczelnia.edu.pl', '2004-06-18', 'Katowice', 2, 3, NULL),
(12, 45084, 'Adam', 'Lewandowski', 'adam.lewandowski@student.uczelnia.edu.pl', '2004-05-16', 'Kraków', 2, 3, NULL),
(13, 45091, 'Filip', 'Pawłowski', 'filip.pawlowski@student.uczelnia.edu.pl', '2005-04-22', 'Chorzów', 2, 3, 1000.00),
(14, 45098, 'Oskar', 'Krawczyk', 'oskar.krawczyk@student.uczelnia.edu.pl', '2003-08-02', 'Tychy', 3, 2, NULL),
(15, 45105, 'Adam', 'Wieczorek', 'adam.wieczorek@student.uczelnia.edu.pl', '2003-08-24', 'Kraków', 3, 2, NULL),
(16, 45112, 'Adam', 'Grabowski', 'adam.grabowski@student.uczelnia.edu.pl', '2004-01-21', 'Kraków', 3, 1, NULL),
(17, 45119, 'Adam', 'Dąbrowski', 'adam.dabrowski@student.uczelnia.edu.pl', '2002-12-08', 'Katowice', 3, 2, NULL),
(18, 45126, 'Aleksandra', 'Nowak', 'aleksandra.nowak@student.uczelnia.edu.pl', '2007-01-25', 'Katowice', 4, 1, NULL),
(19, 45133, 'Zofia', 'Krawczyk', NULL, '2006-10-02', 'Zabrze', 4, 2, NULL),
(20, 45140, 'Oskar', 'Lewandowski', 'oskar.lewandowski@student.uczelnia.edu.pl', '2006-09-07', 'Zabrze', 4, 2, NULL),
(21, 45147, 'Łukasz', 'Szymański', 'lukasz.szymanski@student.uczelnia.edu.pl', '2005-07-08', 'Katowice', 4, 3, NULL),
(22, 45154, 'Anna', 'Zielińska', 'anna.zielinska@student.uczelnia.edu.pl', '2005-12-28', 'Gliwice', 4, 2, 800.00),
(23, 45161, 'Julia', 'Grabowska', 'julia.grabowska@student.uczelnia.edu.pl', '2007-04-20', 'Bytom', 5, 1, NULL),
(24, 45168, 'Martyna', 'Kowalczyk', 'martyna.kowalczyk@student.uczelnia.edu.pl', '2006-03-16', 'Katowice', 5, 1, NULL),
(25, 45175, 'Katarzyna', 'Nowak', 'katarzyna.nowak@student.uczelnia.edu.pl', '2005-03-17', 'Gliwice', 5, 2, 600.00),
(26, 45182, 'Katarzyna', 'Zielińska', 'katarzyna.zielinska@student.uczelnia.edu.pl', '2005-10-06', 'Chorzów', 5, 2, NULL),
(27, 45189, 'Patryk', 'Grabowski', 'patryk.grabowski@student.uczelnia.edu.pl', '2007-09-13', 'Tychy', 6, 1, NULL),
(28, 45196, 'Maja', 'Król', 'maja.krol@student.uczelnia.edu.pl', '2006-12-22', 'Bytom', 6, 1, 800.00),
(29, 45203, 'Natalia', 'Kozłowska', 'natalia.kozlowska@student.uczelnia.edu.pl', '2005-02-21', 'Katowice', 6, 2, NULL),
(30, 45210, 'Natalia', 'Dąbrowska', 'natalia.dabrowska@student.uczelnia.edu.pl', '2004-01-08', 'Katowice', 6, 3, 1200.00),
(31, 45217, 'Karolina', 'Kozłowska', 'karolina.kozlowska@student.uczelnia.edu.pl', '2007-11-10', 'Katowice', 6, 1, NULL),
(32, 45224, 'Oliwia', 'Grabowska', 'oliwia.grabowska@student.uczelnia.edu.pl', '2007-10-15', 'Gliwice', 6, 1, 600.00),
(33, 45231, 'Aleksandra', 'Wieczorek', 'aleksandra.wieczorek@student.uczelnia.edu.pl', '2006-01-06', 'Gliwice', 6, 2, NULL),
(34, 45238, 'Aleksandra', 'Szymańska', NULL, '2004-08-05', 'Chorzów', 7, 1, NULL),
(35, 45245, 'Dawid', 'Mazur', 'dawid.mazur@student.uczelnia.edu.pl', '2003-05-05', 'Katowice', 7, 1, NULL),
(36, 45252, 'Paulina', 'Wójcik', 'paulina.wojcik@student.uczelnia.edu.pl', '2004-12-24', 'Gliwice', 7, 1, NULL),
(37, 45259, 'Maja', 'Mazur', 'maja.mazur@student.uczelnia.edu.pl', '2005-01-06', 'Katowice', 1, 3, NULL),
(38, 45266, 'Hubert', 'Szymański', 'hubert.szymanski@student.uczelnia.edu.pl', '2005-11-12', 'Katowice', 2, 2, NULL),
(39, 45273, 'Igor', 'Kowalski', NULL, '2006-12-10', 'Zabrze', 4, 2, NULL),
(40, 45280, 'Oskar', 'Kamiński', 'oskar.kaminski@student.uczelnia.edu.pl', '2006-06-14', 'Katowice', 6, 2, NULL);

-- Przedmioty: 16 wierszy
INSERT INTO Przedmioty (id_przedmiotu, nazwa, ects, liczba_godzin, semestr, id_kierunku, id_prowadzacego) VALUES
(1, 'Podstawy programowania', 6, 60, 1, 1, 3),
(2, 'Bazy danych', 5, 45, 2, 1, 2),
(3, 'Sieci komputerowe', 4, 30, 3, 1, 4),
(4, 'Analiza danych', 5, 45, 1, 3, 2),
(5, 'Uczenie maszynowe', 6, 60, 2, 3, 1),
(6, 'Podstawy zarządzania', 4, 30, 1, 2, 1),
(7, 'Marketing', 3, 30, 2, 2, 4),
(8, 'Rachunkowość finansowa', 6, 60, 1, 4, 6),
(9, 'Matematyka finansowa', 5, 45, 2, 4, 7),
(10, 'Mikroekonomia', 5, 45, 1, 5, 5),
(11, 'Statystyka', 4, 30, 2, 5, 6),
(12, 'Psychologia ogólna', 6, 60, 1, 6, 8),
(13, 'Statystyka', 4, 30, 2, 6, 9),
(14, 'Psychologia rozwojowa', 5, 45, 3, 6, 9),
(15, 'Pedagogika ogólna', 5, 45, 1, 7, 10),
(16, 'Metodologia badań', 3, 15, 2, 7, 8);

-- Oceny: 57 wierszy
INSERT INTO Oceny (id_studenta, id_przedmiotu, ocena, data_wystawienia) VALUES
(2, 1, 4.5, '2025-02-11'),
(2, 2, 5.0, '2025-06-28'),
(2, 3, 5.0, '2026-02-20'),
(4, 1, 3.5, '2025-02-08'),
(4, 2, 2.0, '2025-06-21'),
(4, 3, 5.0, '2026-02-11'),
(5, 1, 4.0, '2026-02-15'),
(5, 2, 4.0, '2026-06-20'),
(6, 1, 4.0, '2026-02-01'),
(6, 2, 4.0, '2026-06-13'),
(8, 1, 4.5, '2025-02-06'),
(8, 2, 4.0, '2025-06-24'),
(8, 3, 5.0, '2026-02-18'),
(9, 6, 2.0, '2025-02-20'),
(9, 7, 5.0, '2025-06-19'),
(10, 6, 2.0, '2025-02-13'),
(10, 7, 3.0, '2025-06-30'),
(11, 6, 3.5, '2025-02-02'),
(11, 7, 4.5, '2025-06-30'),
(12, 6, 2.0, '2025-02-01'),
(12, 7, 2.0, '2025-06-28'),
(13, 6, 3.0, '2025-02-05'),
(13, 7, 3.0, '2025-06-17'),
(14, 4, 5.0, '2026-02-04'),
(14, 5, 3.0, '2026-06-11'),
(15, 4, 3.0, '2026-02-18'),
(15, 5, 2.0, '2026-06-16'),
(17, 4, 4.0, '2026-02-06'),
(17, 5, 2.0, '2026-06-17'),
(19, 8, 3.5, '2026-02-07'),
(19, 9, 4.5, '2026-06-12'),
(20, 8, 3.0, '2026-02-06'),
(20, 9, 3.0, '2026-06-25'),
(21, 8, 5.0, '2025-02-01'),
(21, 9, 3.5, '2025-06-11'),
(22, 8, 5.0, '2026-02-13'),
(22, 9, 3.5, '2026-06-23'),
(25, 10, 3.0, '2026-02-11'),
(25, 11, 3.5, '2026-06-18'),
(26, 10, 4.5, '2026-02-12'),
(26, 11, 3.5, '2026-06-24'),
(29, 12, 4.5, '2026-02-03'),
(29, 13, 3.5, '2026-06-19'),
(30, 12, 4.0, '2025-02-11'),
(30, 13, 3.5, '2025-06-19'),
(30, 14, 3.5, '2026-02-15'),
(33, 12, 3.0, '2026-02-11'),
(33, 13, 3.0, '2026-06-11'),
(37, 1, 3.5, '2025-02-05'),
(37, 2, 3.0, '2025-06-17'),
(37, 3, 3.5, '2026-02-05'),
(38, 6, 5.0, '2026-02-06'),
(38, 7, 5.0, '2026-06-21'),
(39, 8, 3.5, '2026-02-09'),
(39, 9, 4.5, '2026-06-10'),
(40, 12, 3.0, '2026-02-12'),
(40, 13, 3.5, '2026-06-19');

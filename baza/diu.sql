insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Jakov', 'Culo', 'jculo@gmail.com', 'patka',0);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Ellary', 'Cornelissen', 'ecornelissen0@gmpg.org', 'zF7$)|XM13Pvnaaa',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Angelique', 'Mateescu', 'amateescu1@abc.net.au', 'vC6#(eN$rw,B',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Waring', 'Flukes', 'wflukes2@domainmarket.com', 'nK1"=)$a8sq',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Dionysus', 'Margeram', 'dmargeram3@shareasale.com', 'wG2=|Kdt11F',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Luella', 'Arne', 'larne4@chronoengine.com', 'dR7,E/a3egPOF',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Enrichetta', 'Espie', 'eespie5@paypal.com', 'bX9"WW|zM',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Klaus', 'Bazoge', 'kbazoge6@list-manage.com', 'oM0<bKq+{',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Selie', 'Capstack', 'scapstack7@furl.net', 'sH1=G({hQ/',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Hugues', 'Copnell', 'hcopnell8@mac.com', 'qS4|>2P`#G2 X5v',1);
insert into Korisnici (ime, prezime, email, lozinka, tipKorisnika) values ('Justinian', 'Adriaan', 'jadriaan9@goo.ne.jp', 'gM6#al#%9w',1);


insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('Audi', 'A3', '1FTSW3A54AE873688', 1985, 196036, 'slobodno', 'Gasoline', 169.28, './cars/audiA3.jfif');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('Audi', 'A5', '1D7RB1CP1BS398560', 1950, 235754, 'servis', 'Gasoline', 819.8, './cars/audiA5.jfif');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('Audi', 'Q5', '1FTSW4J54AE873688', 1985, 196036, 'slobodno', 'Gasoline', 169.28, './cars/audiQ5.webp');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('Audi', 'RS3', '1D7RB1CP1CSF98560', 1950, 235754, 'servis', 'Gasoline', 819.8, './cars/audiRS3.jfif');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('BMW', '330d', '1D7RG1CP1AS398561', 2020, 13000, 'slobodno', 'Dizel', 819.8, './cars/bmw330d.jpg');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('BMW', '220i', '1G7RB1CP1BS398560', 2022, 5700, 'slobodno', 'Gasoline', 819.8, './cars/bmw220i.jpg');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('BMW', '135i', '1S7GF7CP1BS398560', 2010, 235754, 'slobodno', 'Gasoline', 819.8, './cars/bmw135i.jpg');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('BMW', 'X4', '1S7GF8CP17S398560', 2021, 121000, 'slobodno', 'Gasoline', 819.8, './cars/bmwX4.jpg');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('Toyota', 'C-HR', '7S7GF8CP17S398561', 2020, 60374, 'slobodno', 'Hybrid', 500.8, './cars/toyotaCHRhy.jpg');
insert into Vozila (proizvodac, model, regOznaka, godProizvodnje, trKm, stanje, tipMotora, cijena, slika) values ('Tesla', 'Model 3', '1S7VF8HP17S398535', 2019, 145473, 'slobodno', 'Electric', 450.8, './cars/tesla3.jpg');


INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (1, 3, TO_DATE('2024-02-01', 'YYYY-MM-DD'), TO_DATE('2024-02-10', 'YYYY-MM-DD'), 'aktivna');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (2, 5, TO_DATE('2024-02-05', 'YYYY-MM-DD'), TO_DATE('2024-02-12', 'YYYY-MM-DD'), 'zavrsena');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (3, 7, TO_DATE('2024-02-08', 'YYYY-MM-DD'), TO_DATE('2024-02-15', 'YYYY-MM-DD'), 'aktivna');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (4, 2, TO_DATE('2024-02-10', 'YYYY-MM-DD'), TO_DATE('2024-02-18', 'YYYY-MM-DD'), 'otkazana');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (5, 8, TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2024-02-20', 'YYYY-MM-DD'), 'aktivna');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (6, 1, TO_DATE('2024-02-18', 'YYYY-MM-DD'), TO_DATE('2024-02-25', 'YYYY-MM-DD'), 'aktivna');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (7, 6, TO_DATE('2024-02-22', 'YYYY-MM-DD'), TO_DATE('2024-03-01', 'YYYY-MM-DD'), 'zavrsena');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (8, 9, TO_DATE('2024-02-25', 'YYYY-MM-DD'), TO_DATE('2024-03-05', 'YYYY-MM-DD'), 'aktivna');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (9, 10, TO_DATE('2024-02-28', 'YYYY-MM-DD'), TO_DATE('2024-03-07', 'YYYY-MM-DD'), 'otkazana');
INSERT INTO Rezervacije (korisnikID, voziloID, datRez, datZavrsetka, stanje) VALUES (10, 4, TO_DATE('2024-03-02', 'YYYY-MM-DD'), TO_DATE('2024-03-10', 'YYYY-MM-DD'), 'aktivna');


INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (2, TO_DATE('2024-01-10', 'YYYY-MM-DD'), TO_DATE('2024-01-20', 'YYYY-MM-DD'), 'zavrseno');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (4, TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2024-01-25', 'YYYY-MM-DD'), 'u toku');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (5, TO_DATE('2024-01-12', 'YYYY-MM-DD'), TO_DATE('2024-01-22', 'YYYY-MM-DD'), 'zavrseno');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (7, TO_DATE('2024-01-18', 'YYYY-MM-DD'), TO_DATE('2024-01-28', 'YYYY-MM-DD'), 'zavrseno');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (9, TO_DATE('2024-01-22', 'YYYY-MM-DD'), TO_DATE('2024-02-01', 'YYYY-MM-DD'), 'u toku');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (1, TO_DATE('2024-02-02', 'YYYY-MM-DD'), TO_DATE('2024-02-12', 'YYYY-MM-DD'), 'u toku');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (3, TO_DATE('2024-02-06', 'YYYY-MM-DD'), TO_DATE('2024-02-16', 'YYYY-MM-DD'), 'u toku');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (6, TO_DATE('2024-02-10', 'YYYY-MM-DD'), TO_DATE('2024-02-20', 'YYYY-MM-DD'), 'zavrseno');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (8, TO_DATE('2024-02-14', 'YYYY-MM-DD'), TO_DATE('2024-02-24', 'YYYY-MM-DD'), 'u toku');
INSERT INTO Odrzavanje (voziloID, datPocetka, datZavrsetka, stanje) VALUES (10, TO_DATE('2024-02-18', 'YYYY-MM-DD'), TO_DATE('2024-02-28', 'YYYY-MM-DD'), 'zavrseno');


INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (1, TO_DATE('2025-02-10', 'YYYY-MM-DD'), 'slobodno');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (2, TO_DATE('2025-02-11', 'YYYY-MM-DD'), 'servis');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (3, TO_DATE('2025-02-12', 'YYYY-MM-DD'), 'slobodno');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (4, TO_DATE('2025-02-13', 'YYYY-MM-DD'), 'rezervirano');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (5, TO_DATE('2025-02-14', 'YYYY-MM-DD'), 'slobodno');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (6, TO_DATE('2025-02-15', 'YYYY-MM-DD'), 'servis');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (7, TO_DATE('2025-02-16', 'YYYY-MM-DD'), 'slobodno');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (8, TO_DATE('2025-02-17', 'YYYY-MM-DD'), 'rezervirano');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (9, TO_DATE('2025-02-18', 'YYYY-MM-DD'), 'slobodno');
INSERT INTO Raspolozivost (voziloID, datPocetka, stanje) VALUES (10, TO_DATE('2025-02-19', 'YYYY-MM-DD'), 'slobodno');


UPDATE Rezervacije --postavljanje statusa rezervacije u zavrsena nakon isteka termina
SET stanje = 'zavrsena' 
WHERE datZavrsetka < SYSDATE AND stanje = 'aktivna';


UPDATE Vozila --postavljanje svih statusa vozila u slobodno nakoj sto je zavrseno odrzavanje
SET stanje = 'slobodno' 
WHERE ID IN (SELECT voziloID FROM Odrzavanje WHERE stanje = 'zavrseno');


DELETE FROM Rezervacije --brisanje svih rezervacija starijih od 30 dana
WHERE stanje = 'otkazana' AND datRez < SYSDATE - 30;



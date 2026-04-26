SELECT * FROM Vozila;
SELECT * FROM Rezervacije;
SELECT * FROM Korisnici;
SELECT * FROM Odrzavanje;
SELECT * FROM Raspolozivost;
SELECT * FROM Vozila WHERE tipMotora='Electric';
SELECT * FROM Vozila WHERE tipMotora='Gasoline';
SELECT * FROM Vozila WHERE stanje = 'slobodno';
SELECT * FROM Rezervacije WHERE stanje = 'aktivna';
SELECT * FROM Vozila WHERE godProizvodnje > 2015;


SELECT  --sve rezervacije
    k.ID AS korisnik_id,
    k.ime,
    k.prezime,
    k.email,
    v.ID AS vozilo_id,
    v.proizvodac,
    v.model,
    v.regOznaka,
    v.godProizvodnje,
    v.trKm,
    v.stanje AS stanje_vozila,
    v.tipMotora,
    v.cijena,
    r.ID AS rezervacija_id,
    r.datRez,
    r.datZavrsetka,
    r.stanje AS stanje_rezervacije
FROM Rezervacije r
JOIN Korisnici k ON r.korisnikID = k.ID
JOIN Vozila v ON r.voziloID = v.ID;

SELECT -- sva trenutno reztervirana vozila i podaci o korisnicima 
    V.proizvodac, V.model, V.regOznaka, K.ime, K.prezime, R.datRez, R.datZavrsetka 
FROM Rezervacije R
JOIN Vozila V ON R.voziloID = V.ID
JOIN Korisnici K ON R.korisnikID = K.ID
WHERE 
    R.stanje = 'aktivna';

SELECT  --sva vozila trenutno na odrzavanju
    V.proizvodac, V.model, O.datPocetka, O.datZavrsetka
FROM Odrzavanje O
JOIN Vozila V ON O.voziloID = V.ID
WHERE 
    O.stanje = 'u toku';

SELECT  --ukupna zarada ako se sva vozila iznajme
    SUM(cijena) AS potencijalna_zarada
FROM Vozila
WHERE 
    stanje = 'slobodno';


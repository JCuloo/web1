create or replace NONEDITIONABLE PACKAGE BODY DOHVATI AS
--dohvati body
------------------------------------------------------------
--p_login
  procedure p_login(l_obj in out JSON_OBJECT_T) AS
  l_string varchar2(4000);  
   l_email    Korisnici.email%type;
   l_password    Korisnici.lozinka%type;
   l_id          Korisnici.ID%type;
   l_record      VARCHAR2(4000);
   l_out         json_array_t := json_array_t('[]');
BEGIN
   l_string := l_obj.TO_STRING; 
   l_email := JSON_VALUE(l_string, '$.email' RETURNING VARCHAR2);
   l_password := JSON_VALUE(l_string, '$.lozinka' RETURNING VARCHAR2);

   IF (l_email IS NULL OR l_password is NULL) THEN
      l_obj.put('h_message', 'Molimo unesite korisničko ime i zaporku');
      l_obj.put('h_errcod', 101);
      RAISE e_iznimka;
   ELSE   
      SELECT 
         COUNT(1)
      INTO 
         l_id
      FROM 
         Korisnici
      WHERE 
         email = l_email AND 
         lozinka = l_password;


      IF l_id = 0 THEN
         l_obj.put('h_message', 'Nepoznato korisničko ime ili zaporka');
         l_obj.put('h_errcode', 96);
         RAISE e_iznimka;
      END IF;

      IF l_id > 1 THEN
         l_obj.put('h_message', 'Molimo javite se u Informatiku');
         l_obj.put('h_errcode', 42);
         RAISE e_iznimka;
      END IF;

      SELECT
         JSON_OBJECT( 
            'ID' VALUE k.ID, 
            'email' VALUE k.email, 
            'password' VALUE k.lozinka)
      INTO 
         l_record
      FROM
          Korisnici k
      where 
          email = l_email AND 
          lozinka = l_password;


      l_out.append(json_object_t(l_record));
      l_obj.put('data', l_out);
   END IF; 
EXCEPTION
   when e_iznimka then
      raise;
   when OTHERS THEN
      common.p_errlog('p_main', dbms_utility.format_error_backtrace, sqlcode, sqlerrm, l_string);
      l_obj.put('h_message', 'Greška u obradi podataka');
      l_obj.put('h_errcode', 91);
      raise; 
END p_login;
------------------------------------------------------------------------------------------------------------------------------------------------------
--p_cars
procedure p_cars(l_obj in out JSON_OBJECT_T) AS
    l_string varchar2(4000);
    l_out               json_array_t := json_array_t('[]');
    l_id                Vozila.ID%type;
    l_proizvodac        Vozila.proizvodac%type;
    l_model             Vozila.model%type;
    l_regOznaka         Vozila.regOznaka%type;
    l_godProizvodnje    Vozila.godProizvodnje%type;
    l_trKm              Vozila.trKm%type;
    l_stanje            Vozila.stanje%type;
    l_tipMotora         Vozila.tipMotora%type;
    l_cijena            Vozila.cijena%type;
    l_slika             Vozila.slika%type;
BEGIN
   l_string := l_obj.to_string;
   FOR x IN (
       SELECT 
           JSON_OBJECT( 
            'ID' VALUE voz.ID, 
            'proizvodac' VALUE voz.proizvodac, 
            'model' VALUE voz.model, 
            'regOznaka' VALUE voz.regOznaka, 
            'godProizvodnje' VALUE voz.godProizvodnje,
            'trKm' VALUE voz.trKm,
            'stanje' VALUE voz.stanje,
            'tipMotora' VALUE voz.tipMotora,
            'cijena' VALUE voz.cijena,
            'slika' VALUE voz.slika) as izlaz
       FROM
          Vozila voz)
   LOOP 
      l_out.append(JSON_OBJECT_T(x.izlaz));
   END LOOP;
   l_obj.put('data', l_out);  
EXCEPTION
   when OTHERS THEN
      common.p_errlog('p_main', dbms_utility.format_error_backtrace, sqlcode, sqlerrm, l_string);
      l_obj.put('h_message', 'Greška u obradi podataka');
      l_obj.put('h_errcode', 90);
      raise; 
END p_cars;

--p_tipMotora
PROCEDURE p_tipMotora(l_obj IN OUT JSON_OBJECT_T) AS
    l_string VARCHAR2(4000);
    l_tip_motora VARCHAR2(100); 
    l_out JSON_ARRAY_T := JSON_ARRAY_T('[]');
BEGIN
    -- Pretvaramo ulazni JSON objekat u string
    l_string := l_obj.TO_STRING; 

    -- Izvlačimo vrednost 'tip_motora' iz JSON-a
    l_tip_motora := JSON_VALUE(l_string, '$.tip_motora' RETURNING VARCHAR2);

    -- Ako nije unesen tip motora, vraćamo grešku
    IF l_tip_motora IS NULL THEN
        l_obj.put('h_message', 'Molimo unesite tip motora');
        l_obj.put('h_errcode', 101);
        RAISE e_iznimka;
    END IF;

    -- Uzimamo sve automobile sa zadatim tipom motora
    FOR x IN (
        SELECT 
            JSON_OBJECT( 
                'ID' VALUE voz.ID, 
                'proizvodac' VALUE voz.proizvodac, 
                'model' VALUE voz.model, 
                'regOznaka' VALUE voz.regOznaka, 
                'godProizvodnje' VALUE voz.godProizvodnje,
                'trKm' VALUE voz.trKm,
                'stanje' VALUE voz.stanje,
                'tipMotora' VALUE voz.tipMotora,
                'cijena' VALUE voz.cijena,
                'slika' VALUE voz.slika) AS izlaz
        FROM Vozila voz
        WHERE voz.tipMotora = l_tip_motora -- Filtriramo po tipu motora
    )
    LOOP 
        l_out.append(JSON_OBJECT_T(x.izlaz));
    END LOOP;

    -- Vraćamo podatke
    l_obj.put('data', l_out);

EXCEPTION
    WHEN e_iznimka THEN
        RAISE;
    WHEN OTHERS THEN
        common.p_errlog('p_tipMotora', dbms_utility.format_error_backtrace, sqlcode, sqlerrm, l_string);
        l_obj.put('h_message', 'Greška u obradi podataka');
        l_obj.put('h_errcode', 91);
        RAISE; 
END p_tipMotora;


END DOHVATI;
--dohvati
create or replace NONEDITIONABLE PACKAGE DOHVATI AS 
 e_iznimka exception;
 PRAGMA EXCEPTION_INIT(e_iznimka, -20001); 

  procedure p_login(l_obj in out JSON_OBJECT_T);
  procedure p_cars(l_obj in out JSON_OBJECT_T);
  PROCEDURE p_tipMotora(l_obj IN OUT JSON_OBJECT_T);

END DOHVATI;
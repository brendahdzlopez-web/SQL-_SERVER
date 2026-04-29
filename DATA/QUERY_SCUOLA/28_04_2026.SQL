SELECT * FROM Aule; -- 30
SELECT * FROM Corsi; --30
SELECT * FROM Docenti; --30
SELECT * FROM DocentiCorso; --30 Corso
SELECT * FROM Lezioni; --26 Corsi e Aule
SELECT * FROM Studenti; --37
SELECT * FROM Iscrizioni; --28 Studenti e corsi 

SELECT * FROM Aule WHERE AulaId = 10;
SELECT NomeAula FROM Aule WHERE Capacita > 30;
SELECT * FROM Studenti;
SELECT TOP 10 * FROM Studenti;
SELECT * FROM Corsi WHERE Crediti < 7 AND Durata >= 30;
SELECT DISTINCT * FROM Studenti WHERE DataNascita IS NULL;
SELECT 
	StudenteId,
	Nome + ' - ' + Cognome AS 'Nome Completo',
	ISNULL(CONVERT(NVARCHAR, DataNascita, 103), 'DD/MM/YYYY') AS DataNascita,
	ISNULL(CONVERT(NVARCHAR, YEAR(DataNascita), 105), 'N/D') AS Anno,
	ISNULL(CONVERT(NVARCHAR, Month(DataNascita), 107),'--') AS Mese
FROM Studenti;

--- studenti scritti ad corso
SELECT * FROM Corsi;
SELECT * FROM 


SELECT
    s.Nome + ' - ' + s.Cognome AS [Nome Completo],
    ISNULL(c.NomeCorso, 'Non presente') AS [Nome corso],
    ISNULL(c.Durata, 0) AS Durata,
    COUNT(s.StudenteId) AS [Totale Studenti]
FROM Studenti AS s
LEFT JOIN Iscrizioni i 
    ON s.StudenteId = i.StudenteId 
LEFT JOIN Corsi c                  
    ON i.CorsoId = c.CorsoId
GROUP BY 
    s.Nome + ' - ' + s.Cognome, 
    c.NomeCorso, 
    c.Durata;   
ORDER BY s.Nome ASC

UPDATE Iscrizioni
SET CorsoID = 1
WHERE StudenteId < 10

--0. USO SCUOLADB per capire il funzionamento tra tabelle
--1. TUTTI I JOIN (LEFT, RIGHT, INNER, FULL)

--2. CONDICIONI IF/ELSE (CASE THEN) == se / ALTRIMENTI
IF  EXISTS(SELECT 1 FROM Studenti)
BEGIN
	SELECT * FROM Studenti 
	WHERE StudenteId = 15
END
ELSE
BEGIN
	PRINT 'Studente non trovato'
END;
-------------- otro Ejercicio

IF EXISTS(
    SELECT 1 
    FROM Studenti 
    WHERE DataNascita IS NULL
)
BEGIN
    SELECT 
        Nome,
        Cognome,
        ISNULL(CONVERT(NVARCHAR, DataNascita, 107), 'DD/MM/YYYY') AS DataNascita,
        CASE -- CONDIZIONE VERIFICA SE CI SONO DATA DI NASCITA
            WHEN DataNascita IS NULL THEN 'Manca la data di nascita'
            ELSE 'Data presente'
        END AS Stato
    FROM Studenti ;
END
ELSE
BEGIN
    PRINT 'Tutti gli studenti hanno la data di nascita'
END;

--3. DATA IBN SQL SERVER
--4. STORE PROCEDURE
--5. BACK-UP STANDARD E AUTOMATIZZATA DEL DB
--9. VIEW = VISTE
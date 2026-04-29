USE AziendaDb;
GO

/*
SUM, AVG, COUNT, MIN e MAX
permettono calcoli su gruppi di dati in sql server

+ - / * %

*/

--- Contare le rigue della tabella (Count)

SELECT
  COUNT(*) AS 'Totale rigue'
FROM Assegnazioni;

SELECT 
    COUNT(A.Ruolo) AS 'Tot righe'
FROM Assegnazioni a;

SELECT 
  COUNT(C.Email) AS 'Email'
FROM Clienti c;

SELECT
  COUNT(Email) AS 'Email Totali'
FROM Clienti;

---- AVG = per la media

SELECT 
     AVG(Stipendio) as 'Stipendio media' ---- yo
FROM Dipendenti;

SELECT 
    COUNT(*) AS NumRighe,
    MIN(Stipendio) AS 'Stipendio minimo',
    AVG(Stipendio) AS 'Stipendio media',  
    MAX(Stipendio) AS 'Stipendio massimo',
    SUM(Stipendio) AS 'Totale Stipendio'
FROM Dipendenti;

--- Sum 
SELECT
     SUM(Stipendio) AS 'Totale Stipendio'
FROM Dipendenti

-- Min

SELECT
     MIN(Stipendio) AS 'Stipendio minimo'
FROM Dipendenti

--- Max

SELECT
     MAX(Stipendio) AS 'Stipendio massimo'
FROM Dipendenti

-- analisis de datos

SELECT 
    COUNT(*) AS NumRighe,
    MIN(Stipendio) AS 'Stipendio minimo'
    AVG(Stipendio) as 'Stipendio media'  
    MAX(Stipendio) AS 'Stipendio massimo'
    SUM(Stipendio) AS 'Totale Stipendio'
FROM Dipendenti;

---Esempio: stipendio per reparto
/* Nome completo del dipendete
Salario
Stipendio media
Nome del reparto
Sede
*/

SELECT
    d.Nome + ' - ' + d.Cognome AS 'Nome completo del dipendente',
    d.Stipendio,
    AVG(d.Stipendio) AS 'Stipendio medio reparto',
    r.Nome AS 'Nome del Reparto',
    r.Sede
FROM Dipendenti AS d
INNER JOIN Reparti AS r ON d.RepartoID = r.RepartoID
GROUP BY d.Nome, d.Cognome, d.Stipendio, r.Nome, r.Sede
ORDER BY r.Nome DESC;


    --- 






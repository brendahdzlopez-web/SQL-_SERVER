USE AziendaDb;
GO
--1.SUBQUERY (SOTTORAQUERY)
/*
SELECT
--------
FROM----
WHERE CONDIZIONE(
    SELECT
     --------
    FROM----
)

*/
SELECT 
    AVG(Totale) AS Media
FROM Ordini --- 805.000000

---- Ordini sopra la media del clienti
SELECT
     *
FROM Ordini
WHERE Totale > ( 
   SELECT 
    AVG(Totale) AS Media
FROM Ordini
);

---- Ordini Soto la media
SELECT
     *
FROM Ordini
WHERE Totale < ( 
   SELECT 
    AVG(Totale) AS Media
FROM Ordini
);

--- Clienti senza ordini CON (NOT IN)

SELECT ClienteID FROM Ordini;

SELECT *
FROM Clienti
WHERE ClienteID NOT IN ( 
    SELECT ClienteID FROM Ordini
                                              
 ); 

 ---- Ordini Soto la media
   SELECT 
    AVG(Totale) AS Media
    FROM Ordini
    WHERE Totale < ( 
        SELECT
           AVG(Totale) AS Media 
        FROM Ordini
);

---

SELECT *
FROM Ordini o
INNER JOIN Clienti c --- pendiente de explicar
    ON c.ClienteID = o.ClienteID

SELECT
    *
FROM Ordini AS o 
WHERE Totale > (
    SELECT
      AVG(Totale) AS 'sopra Media'
    FROM Ordini oo
    WHERE o.ClienteID = oo.ClienteID

);

SELECT
    o.OrdineID,
    o.ClienteID,
    o.Totale,
    M.MediaCliente
FROM Ordini AS o 
INNER JOIN (
    SELECT 
    AVG(oo.Totale) AS MediaCliente
FROM Ordini oo
GROUP BY oo.ClienteID
) as M ON o.Totale > M.MediaCliente

UPDATE Ordini
SET Totale = 10000
WHERE OrdineID = 36;

SELECT * FROM Ordini WHERE OrdineID = 36;

SELECT 
    ClienteID,
    AVG(Totale) AS Media
FROM Ordini
GROUP BY ClienteID    


--2. WHERE E HAVING
/*
SELECT
   --------
FROM----
GROUP BY ---
HAVING ---
*/
SELECT
   Prodotto,
   SUM(Quantita) as Quantita
FROM DettagliOrdine
GROUP BY Prodotto
HAVING SUM(Quantita) > 5;

--3. DATA IBN SQL SERVER
SELECT 
   *
FROM Ordini
WHERE DataOrdine >= DATEADD(DAY, -30, GETDATE());

--- Ordini per mese 
SELECT
    CONVERT(nvarchar, YEAR(DataOrdine)) AS Anno, 
    CONVERT(nvarchar, MONTH(DataOrdine)) AS Mese,
    CONVERT(nvarchar, DAY(DataOrdine)) AS Giorno
FROM Ordini

--- Ordine cliente con colona data, mese, giorno, Nome completo 

--4. TUTTI I JOIN (LEFT, RIGHT, INNER, FULL)


--5. CONDICIONI IF/ELSE (CASE THEN) == se / ALTRIMENTI
--6. DATA IBN SQL SERVER
--7. STORE PROCEDURE
--8. BACK-UP STANDARD E AUTOMATIZZATA DEL DB
--9. VIEW = VISTE
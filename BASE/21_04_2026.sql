SELECT * FROM Dipendenti;

-- UPDATE CON CONDIZIONI (IMPORTANTISSIMO)
-- Aumenta stipendio solo a chi guadagna meno di 2500
UPDATE Dipendenti
SET Stipendio = Stipendio + 200
WHERE Stipendio < 2500;

ALTER TABLE Dipendenti --- se agrega la columna de telefono
ADD Telefono NVARCHAR(30);

ALTER TABLE Dipendenti --- se agrega la columna de telefono
ADD Indirizzo NVARCHAR(30);

Alter Table Dipendenti -- sirve para cancelar una columna
DROP COLUMN Telefono;


UPDATE Dipendenti
SET Stipendio = Stipendio + 200
WHERE DipendentiID=12;

UPDATE Dipendenti
SET Stipendio = Stipendio*1.10;

UPDATE Dipendenti
SET repartoID=2
WHERE DipendenteID=1002;





SELECT * FROM Dipendenti
SELECT * FROM Assegnazioni;
SELECT * FROM Progetti;
SELECT * FROM Assegnazioni;
SELECT * FROM Reparti
SELECT * FROM Clienti
SELECT * FROM Ordini
SELECT * FROM Detaglio del Ordini


--- Modifica el Nome della Tabella
EXEC sp_rename 'Clienti', 'ClientiAzienda';

--AS => Alias  per cambiare i nomi delle colone e tabelle (Dare un altro nome alla colonna)
/*--- INNER JOIN, LEFT JOIN: recupera todos los valores de la tabla derecha e izquierda 
tambien los que son nulos. RIGHT JOIN: parte de izquierda.

SELECT Colonne da visualizzare
FROM Tabella
INNER JOIN: recupoera.. Tabella 2
ON Condizione
*/
---SOLO dipendenti que hanno un reparto valido
--Colonne da visualizare(Nome completo del Dipendente, Mail, Nome del reparto, sede)


SELECT
    d.Nome AS 'Nome Dipendente',
    d.Cognome AS 'Cognome del Dipendente',
    d.Email,
    r.Nome AS 'Nome del Reparto',
    r.Sede
FROM Dipendenti AS d
INNER JOIN Reparti AS r ON d.RepartoID = r.RepartoID


SELECT * FROM Dipendenti
SELECT * FROM Progetti;
SELECT * FROM Assegnazioni;
SELECT * FROM Reparti
SELECT * FROM Clienti
SELECT * FROM Ordini
SELECT * FROM Detaglio del Ordini

-- Clienti (Nome, telefono), 
-- Ordini( data totale), 
--Detaglio del ordine (Prodotto, Quantita, prezzo unitario)

SELECT
    cl.Nome AS 'Nome del Cliente',
    cl.Telefono AS Contatto,
    o.DataOrdine AS 'Data dell''ordine',
    d.Prodotto AS 'Nome del prodotto',
    d.Quantita AS 'Quantita del prodotto',
    d.PrezzoUnitario AS 'Prezzo Unitario',
    o.Totale AS 'Prezzo totale'
FROM Clienti AS cl 
INNER JOIN Ordini AS o ON o.ClienteID = cl.ClienteID
INNER JOIN DettagliOrdine AS d ON d.OrdineID = o.OrdineID;
-- a condizzione che il ClienteID della tabella ordini è uguale al Cliente de
--Clienti.ClienteID=1
--- Ordini.ClienteID=1
INNER JOIN DettagliOrdine AS d ON d.OrdineID = o.OrdineID


---Concattenazione (+): la conbinacion de un insieme de caracteres--
--Recupera il Ruolo, Nome e Cognome, se unen dos columnas 

SELECT
    d.Nome + ' ' + d.Cognome AS 'Nome completo del Dipendente',
    d.Email,
    r.Nome AS 'Nome del Reparto',
    r.Sede
FROM Dipendenti AS d
INNER JOIN Reparti AS r ON d.RepartoID = r.RepartoID;






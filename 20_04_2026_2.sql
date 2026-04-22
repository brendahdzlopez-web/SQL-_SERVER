Use AziendaDb
Select * from Assegnazioni;
Select * from Progetti

-- Modifca della Tipo della colonna Nome aumentando la lughezza del tipo a 150
ALTER TABLE Progetti
ALTER COLUMN Nome Nvarchar(150) NULL;



Select * from Assegnazioni;
Select * from Assegnazioni;
Select * from Assegnazioni;

ALTER TABLE Clienti
ALTER COLUMN Email NVARCHAR (150);
Select * From Clienti

SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Clienti'
AND COLUMN_NAME = 'Email';

Select * From Dipendenti

ALTER TABLE Dipendenti
ALTER COLUMN Stipendio decimal(10,2) not null;


Stipendio(decimal(10,2),null)


ALTER TABLE Dipendenti
ADD Telefono NVARCHAR (50) NULL;

INSERT INTO Dipendente (None, Cognome, Email, Stipendio, Telefono)

SELECT * FROM dipendenti;









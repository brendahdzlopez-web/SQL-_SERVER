-- Creazione del Data base
CREATE DATABASE ScuolaDb;
--Elimina il database esistete
-- DROP DATABASE Demo;
-- Uso del database
use ScuolaDb; 
-- Creazione del Database
CREATE DATABASE ScuolaDb;

-- Elimina il Database esistente
-- DROP DATABASE Demo;


-- Uso del Database
use ScuolaDb;
/*

| Tipo             | Quando usarlo                    |
| ---------------- | -------------------------------- |
| INT   = INTERGER           | numeri interi (ID, età) = 100 000000         |
| DECIMAL(10,2)    | soldi (precisione!)              |
| NVARCHAR         | testo (sempre meglio di VARCHAR) |
| DATE             | solo data                        |
| DATETIME         | data + ora                       |
| BIT              | booleano (0/1)  VERO O FALSO                 |
                            |

*/
CREATE TABLE Studenti(
    StudenteId INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(150) NOT NULL,
    Cognome NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NULL, 
    Genere CHAR(1) NOT NULL
);

-- Visualiza la lista degli studenti
SELECT Nome, cognome, Email, Genere FROM Studenti
-- inserimento dei dati nella tabella studenti
Select * from Studenti;
insert into Studenti 
    (Nome, cognome, Genere)
values 
    ('Emanuela','Pippo','F'),
    ('Melania','Todaro','F');   


   
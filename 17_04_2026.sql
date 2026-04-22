CREATE DATABASE AziendaDb;
USE AziendaDb;
USE master;
DROP DATABASE AziendaDb;
-- =========================
-- TABELLA REPARTI
-- =========================
CREATE TABLE Reparti(
	RepartoID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Nome NVARCHAR(100) NOT NULL,
	Sede NVARCHAR(100) NULL,
);
DROP TABLE Reparti;
-- =========================
-- TABELLA PROGETTI
-- =========================
CREATE TABLE Progetti (
	ProgettoId INT NOT NULL PRIMARY KEY IDENTITY (1,1),
	Nome NVARCHAR (100) NOT NULL,
	Budget DECIMAL (10,2),
	DataInizio DATE,
	DataFine DATE);
-- =========================
-- TABELLA PROGETTI
-- =========================
 CREATE TABLE Reparti ( RepartoID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Nome NVARCHAR(100) NOT NULL, 
	Sede NVARCHAR(100) NULL );
-- =========================
-- TABELLA DIPENDENTI
-- =========================
CREATE TABLE Dipendenti (
	DipendenteID INT NOT NULL PRIMARY KEY IDENTITY (1,1),
	Nome NVARCHAR (100) NOT NULL,
	Cognome NVARCHAR (100) NOT NULL,
	Email NVARCHAR (100) UNIQUE NULL,
	Stipendio DECIMAL (10,2),
	DataAssunzione DATE,
	RepartoID INT,
	FOREIGN KEY (RepartoID) REFERENCES Reparti(RepartoID)
);
SELECT* FROM Dipendenti;
-- =========================
-- TABELLA ASSEGNAZIONI
-- =========================
CREATE TABLE Assegnazioni (
	DipendenteID INT,
	ProgettoID INT,
	RUOLO NVARCHAR (50),
	PRIMARY KEY (DipendenteID, ProgettoID),
	FOREIGN KEY (DipendenteID) REFERENCES Dipendenti (DipendenteID),
	FOREIGN KEY (ProgettoID) REFERENCES Progetti (ProgettoID)
);
CREATE TABLE Clienti (
    ClienteID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Telefono NVARCHAR(20) NOT NULL
);

CREATE TABLE Ordini (
	OrdineID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	DettaglioID INT,
	ClienteID INT,
	DataOrdine DATE,
	Totale DECIMAL(10,2),
	FOREIGN KEY (ClienteID) REFERENCES Clienti(ClienteID)
);
SELECT * FROM Clienti

CREATE TABLE DettagliOrdine (
    DettaglioID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    OrdineID INT,
    Prodotto NVARCHAR(100),
    Quantita INT,
    PrezzoUnitario DECIMAL(10,2),
    FOREIGN KEY (OrdineID) REFERENCES Ordini(OrdineID)
);


/*--la foreign key la chiave esterna servono a collegare tra di loro le tabelle
-- e mantenere il collegamento dei dati - (dipendenteid ) --> fa rioferimento dipendenti (DipendentiID)
-- dipendenti.progettoid è una proprietà di dipendenti
	dipendenti.progettoid deve esistere  nella tabella progetti (progettoID)
non può assegnare un dipendente a un progetto.
---Progetti ha ProgettoID come PRIMARY KEY
--Dipendenti ha DipendenteID come PRIMARY KEY

--Assegnazioni ha due PRIMARY KEY (ProgettoID, DipendenteID)
--FOREIGN KEY (DipendenteID) REFERENCES Dipendenti (DipendenteID),
--FOREIGN KEY (ProgettoID) CHIAVE ESTERNA fa riferimento alla tabella Dipendenti

SELECT* FROM Reparti;
-- =================================
-- INSERIRE NELLA TABELLA: REPARTI
-- =================================
INSERT INTO Reparti
	( Nome, Sede)
values
	('EUA', 'New York'),
	('ITALA', 'Torino');
--------------
INSERT INTO Reparti (Nome, Sede) VALUES
('IT','Roma'),('HR','Milano'),('Vendite','Napoli'),('Marketing','Torino'),('Finanza','Bologna'),
('Logistica','Genova'),('Supporto','Firenze'),('Produzione','Bari'),('Ricerca','Parma'),('Qualità','Verona'),
('Sicurezza','Trieste'),('Acquisti','Padova'),('Legale','Modena'),('Formazione','Perugia'),('Controllo','Pisa'),
('Innovazione','Catania'),('Sviluppo','Palermo'),('Design','Venezia'),('Testing','Lecce'),('HelpDesk','Salerno'),
('Cloud','Aosta'),('AI','Trento'),('Data','Bolzano'),('Networking','Ancona'),('Mobile','Taranto'),
('Web','Rimini'),('Backend','Ferrara'),('Frontend','Siena'),('DevOps','Lucca'),('QA','Udine');
-----
INSERT INTO Reparti  
(Nome, Sede)
VALUES  
('IT','USA'),
('HR','Roma'),
('Finance','Milano'),
('Operation','Venezia'),
('Marketing','Bologna'),
('Sales','Torino'),
('Support','Napoli'),
('HQ','Oslo'),
('Research','Londra'),
('Customer','Bankok'),
('Produzione','Bari'),
('Management','Roma');
------
INSERT INTO Reparti
(Nome, Sede)
VALUES
('IT','Roma'),
('USA','Washington'),
('UK','Londra'),
('IT','Palermo'),
('Ufficio Raccomandazioni','Milano'),
('Reparto Licenziamenti','Roma')
-------
INSERT INTO Reparti(Nome, Sede)
VALUES 
('Communication', 'Milano'),
('IT', 'Roma'),
('Technologist','Florida'),
('Human Resources', 'Roma'),
('Vendite', 'Napoli'),
('Engineering', 'Milano'),
('Manager', 'Roma'),
('Food Technologist','Napoli'),
('CEO', 'Roma'),
('Legal', 'Napoli'),
('Accountant', 'Napoli');
------
INSERT INTO Reparti 
    (Nome, Sede) 
VALUES
    ('IT','Roma'),
    ('HR','Milano'),
    ('Vendite','Napoli'),
    ('Marketing','Torino'),
    ('Finanza','Bologna'),
    ('Logistica','Genova'),
    ('Supporto','Firenze'),
    ('Produzione','Bari'),
    ('Ricerca','Parma'),
    ('Qualità','Verona'),
    ('Sicurezza','Trieste'),
    ('Acquisti','Padova'),
    ('Legale','Modena'),
    ('Formazione','Perugia'),
    ('Controllo','Pisa'),
    ('Innovazione','Catania'),
    ('Sviluppo','Palermo'),
    ('Design','Venezia'),
    ('Testing','Lecce'),
    ('HelpDesk','Salerno'),
    ('Cloud','Aosta'),
    ('AI','Trento'),
    ('Data','Bolzano'),
    ('Networking','Ancona'),
    ('Mobile','Taranto'),
    ('Web','Rimini'),
    ('Backend','Ferrara'),
    ('Frontend','Siena'),
    ('DevOps','Lucca'),
    ('QA','Udine'),
    ('IT','USA'),
    ('HR','Roma'),
    ('Finance','Milano'),
    ('Operation','Venezia'),
    ('Marketing','Bologna'),
    ('Sales','Torino'),
    ('Support','Napoli'),
    ('HQ','Oslo'),
    ('Research','Londra'),
    ('Customer','Bankok'),
    ('','Bari'),
    ('Management',''),
    ('Communication', 'Milano'),
('IT', 'Roma'),
('Technologist','Florida'),
('Human Resources', 'Roma'),
('Vendite', 'Napoli'),
('Engineering', 'Milano'),
('Manager', 'Roma'),
('Food Technologist','Napoli'),
('CEO', 'Roma'),
('Legal', 'Napoli'),
('Accountant', 'Napoli');
-- =================================
-- INSERIRE NELLA TABELLA: DIPENDENTI
-- =================================
INSERT INTO Dipendenti 
(Nome, Cognome, Email, RepartoId)
VALUES  
('Mario','RossI','mario.rossI@email.com', 1),
('Luca','Bianchi','luca.bianchi@email.com', 2),
('Giulia','Neri','giulia.neri@email.com', 3),
('Francesca','Verdi','francesca.verdi@email.com', 4),
('Marco','Rossi','marco.rossi@email.com', 5),
('Laura','Bianchi','laura.bianchi@email.com', 6),
('Andrea','Neri','andrea.neri@email.com', 7),
('Simona','Verdi','simona.verdi@email.com', 8),
(' Stefano','Rossi','stefano.rossi@email.com', 9),
('Elena','Bianchi','elena.bianchi@email.com', 10),
('Davide','Neri','davide.neri@email.com', 11),
('Sara','Verdi','sara.verdi@email.com', 12);

--------
INSERT INTO Dipendenti (Nome, Cognome, Email, Stipendio, RepartoID, DataAssunzione) VALUES
('Mario','Rossi','m1@mail.com',2500,1,'2022-01-01'),
('Luigi','Verdi','m2@mail.com',2300,2,'2022-01-02'),
('Anna','Bianchi','m3@mail.com',2700,3,'2022-01-03'),
('Paolo','Neri','m4@mail.com',2100,4,'2022-01-04'),
('Sara','Gialli','m5@mail.com',3000,5,'2022-01-05'),
('Luca','Blu','m6@mail.com',2400,6,'2022-01-06'),
('Elena','Rosa','m7@mail.com',2600,7,'2022-01-07'),
('Marco','Viola','m8@mail.com',2800,8,'2022-01-08'),
('Giulia','Grigi','m9@mail.com',2300,9,'2022-01-09'),
('Davide','Marrone','m10@mail.com',2900,10,'2022-01-10'),
('Alessio','Nero','m11@mail.com',2500,11,'2022-01-11'),
('Franco','Bianco','m12@mail.com',2600,12,'2022-01-12'),
('Chiara','Blu','m13@mail.com',2700,13,'2022-01-13'),
('Andrea','Rossi','m14@mail.com',2200,14,'2022-01-14'),
('Simone','Verdi','m15@mail.com',2100,15,'2022-01-15'),
('Irene','Bianchi','m16@mail.com',2800,16,'2022-01-16'),
('Fabio','Neri','m17@mail.com',3000,17,'2022-01-17'),
('Laura','Gialli','m18@mail.com',2400,18,'2022-01-18'),
('Matteo','Blu','m19@mail.com',2500,19,'2022-01-19'),
('Stefano','Rosa','m20@mail.com',2600,20,'2022-01-20'),
('Valentina','Viola','m21@mail.com',2700,21,'2022-01-21'),
('Giorgio','Grigi','m22@mail.com',2800,22,'2022-01-22'),
('Silvia','Marrone','m23@mail.com',2900,23,'2022-01-23'),
('Davide','Nero','m24@mail.com',2200,24,'2022-01-24'),
('Alberto','Bianco','m25@mail.com',2300,25,'2022-01-25'),
('Martina','Blu','m26@mail.com',2400,26,'2022-01-26'),
('Riccardo','Rossi','m27@mail.com',2500,27,'2022-01-27'),
('Francesca','Verdi','m28@mail.com',2600,28,'2022-01-28'),
('Claudio','Bianchi','m29@mail.com',2700,29,'2022-01-29'),
('Beatrice','Neri','m30@mail.com',2800,30,'2022-01-30');

SELECT* FROM Reparti;
SELECT* FROM Reparti WHERE RepartoID =1;
SELECT* FROM Reparti WHERE Nome = 'EUA';
SELECT* FROM Reparti WHERE Nome LIKE '%A';
SELECT* FROM Reparti WHERE Sede LIKE 'N%';
-- =========================
-- TABELLA CLIENTI
-- =========================
CREATE TABLE Cliente(
	ClienteID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Nome NVARCHAR(150) NOT NULL,
	Cognome NVARCHAR(150) NOT NULL,
	Email NVARCHAR(150) NULL,
	Genere CHAR(1) NOT NULL
);
-- =========================
-- TABELLA ORDINI
-- =========================
CREATE TABLE Ordini (
	OrdineID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	DettaglioID INT,
	ClienteID INT,
	DataOrdine DATE,
	Totale DECIMAL(10,2),
	FOREIGN KEY (ClienteID) REFERENCES Cliente(ClienteID)
);
-- =========================
-- TABELLA DETTAGLI ORDINE
-- =========================
CREATE TABLE DettagliOrdine (
    DettaglioID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    OrdineID INT,
    Prodotto NVARCHAR(100),
    Quantita INT,
    PrezzoUnitario DECIMAL(10,2),
    FOREIGN KEY (OrdineID) REFERENCES Ordini(OrdineID)
);
-- =================================
-- INSERIRE NELLA TABELLA: PROGETTI
-- =================================	
INSERT INTO Progetti (Nome, Budget, DataInizio, DataFine) VALUES
('Proj1',1000,'2024-01-01','2024-02-01'),
('Proj2',2000,'2024-01-02','2024-02-02'),
('Proj3',3000,'2024-01-03','2024-02-03'),
('Proj4',4000,'2024-01-04','2024-02-04'),
('Proj5',5000,'2024-01-05','2024-02-05'),
('Proj6',6000,'2024-01-06','2024-02-06'),
('Proj7',7000,'2024-01-07','2024-02-07'),
('Proj8',8000,'2024-01-08','2024-02-08'),
('Proj9',9000,'2024-01-09','2024-02-09'),
('Proj10',10000,'2024-01-10','2024-02-10'),
('Proj11',11000,'2024-01-11','2024-02-11'),
('Proj12',12000,'2024-01-12','2024-02-12'),
('Proj13',13000,'2024-01-13','2024-02-13'),
('Proj14',14000,'2024-01-14','2024-02-14'),
('Proj15',15000,'2024-01-15','2024-02-15'),
('Proj16',16000,'2024-01-16','2024-02-16'),
('Proj17',17000,'2024-01-17','2024-02-17'),
('Proj18',18000,'2024-01-18','2024-02-18'),
('Proj19',19000,'2024-01-19','2024-02-19'),
('Proj20',20000,'2024-01-20','2024-02-20'),
('Proj21',21000,'2024-01-21','2024-02-21'),
('Proj22',22000,'2024-01-22','2024-02-22'),
('Proj23',23000,'2024-01-23','2024-02-23'),
('Proj24',24000,'2024-01-24','2024-02-24'),
('Proj25',25000,'2024-01-25','2024-02-25'),
('Proj26',26000,'2024-01-26','2024-02-26'),
('Proj27',27000,'2024-01-27','2024-02-27'),
('Proj28',28000,'2024-01-28','2024-02-28'),
('Proj29',29000,'2024-01-29','2024-03-01'),
('Proj30',30000,'2024-01-30','2024-03-02');

SELECT * FROM Assegnazioni;
SELECT * FROM Reparti;
SELECT * FROM Progetti
SELECT * FROM Dipendenti;


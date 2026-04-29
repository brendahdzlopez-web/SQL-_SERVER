-- Creazione Database
CREATE DATABASE AziendaDb;
GO
USE AziendaDb;
GO
 
-- =========================
-- TABELLA REPARTI
-- =========================
CREATE TABLE Reparti (
    RepartoID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100) NOT NULL,
    Sede NVARCHAR(100) NULL
);

INSERT INTO Reparti (Nome, Sede) VALUES
('IT','Roma'),('HR','Milano'),('Vendite','Napoli'),('Marketing','Torino'),('Finanza','Bologna'),
('Logistica','Genova'),('Supporto','Firenze'),('Produzione','Bari'),('Ricerca','Parma'),('Qualità','Verona'),
('Sicurezza','Trieste'),('Acquisti','Padova'),('Legale','Modena'),('Formazione','Perugia'),('Controllo','Pisa'),
('Innovazione','Catania'),('Sviluppo','Palermo'),('Design','Venezia'),('Testing','Lecce'),('HelpDesk','Salerno'),
('Cloud','Aosta'),('AI','Trento'),('Data','Bolzano'),('Networking','Ancona'),('Mobile','Taranto'),
('Web','Rimini'),('Backend','Ferrara'),('Frontend','Siena'),('DevOps','Lucca'),('QA','Udine');

-- =========================
-- TABELLA DIPENDENTI
-- =========================
CREATE TABLE Dipendenti (
    DipendenteID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(50) NOT NULL,
    Cognome NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Stipendio DECIMAL(10,2),
    RepartoID INT,
    DataAssunzione DATE,
    FOREIGN KEY (RepartoID) REFERENCES Reparti(RepartoID)
);

INSERT INTO Dipendenti (Nome, Cognome, Email, Stipendio, RepartoID, DataAssunzione) VALUES
('Mario','Rossi','m1@mail.com',2500,1,'2022-01-01'),
('Luigi','Verdi','m2@mail.com',2300,2,'2022-01-02'),
('Anna','Bianchi','m3@mail.com',2700,3,'2022-01-03'),
('Paolo','Neri','m4@mail.com',2100,4,'2022-01-04'),
('Sara','Gialli','m5@mail.com',3000,5,'2022-01-05');

-- =========================
-- TABELLA PROGETTI
-- =========================
CREATE TABLE Progetti (
    ProgettoID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100) NOT NULL,
    Budget DECIMAL(10,2),
    DataInizio DATE,
    DataFine DATE
);

INSERT INTO Progetti (Nome, Budget, DataInizio, DataFine) VALUES
('Proj1',1000,'2024-01-01','2024-02-01'),
('Proj2',2000,'2024-01-02','2024-02-02');

-- =========================
-- TABELLA ASSEGNAZIONI
-- =========================
CREATE TABLE Assegnazioni (
    DipendenteID INT,
    ProgettoID INT,
    Ruolo NVARCHAR(50),
    PRIMARY KEY (DipendenteID, ProgettoID),
    FOREIGN KEY (DipendenteID) REFERENCES Dipendenti(DipendenteID),
    FOREIGN KEY (ProgettoID) REFERENCES Progetti(ProgettoID)
);

INSERT INTO Assegnazioni VALUES (1,1,'Dev'),(2,2,'Tester');

-- =========================
-- TABELLA CLIENTI (Spostata sopra Ordini!)
-- =========================
CREATE TABLE Clienti (
    ClienteID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    Nome NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    Telefono NVARCHAR(20) NOT NULL
);

INSERT INTO Clienti (Nome, Email, Telefono) VALUES
    ('Acme SRL','acme@mail.com','3331111111'),
    ('Beta Spa','beta@mail.com','3332222222'),
    ('Gamma Srl','gamma@mail.com','3333333333'),
    ('Delta Srl','delta@mail.com','3334444444'),
    ('Omega Spa','omega@mail.com','3335555555');

-- =========================
-- TABELLA ORDINI
-- =========================
CREATE TABLE Ordini (
    OrdineID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
    ClienteID INT,
    DataOrdine DATE,
    Totale DECIMAL(10,2),
    FOREIGN KEY (ClienteID) REFERENCES Clienti(ClienteID)
);

INSERT INTO Ordini (ClienteID, DataOrdine, Totale) VALUES
    (1,'2025-01-01',1500),
    (1,'2025-01-10',2000),
    (2,'2025-02-01',500),
    (3,'2025-02-10',1200),
    (4,'2025-03-01',800),
    (5,'2025-03-10',3000);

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

INSERT INTO DettagliOrdine (OrdineID, Prodotto, Quantita, PrezzoUnitario) VALUES
    (1,'Laptop',1,1500),
    (2,'Server',1,2000);

-- =========================
-- MODIFICHE FINALI (Sincronizzate per Lunedì)
-- =========================

-- Cambiamo la colonna Email per essere obbligatoria
ALTER TABLE Clienti ALTER COLUMN Email NVARCHAR(150) NOT NULL;

-- Aggiungiamo il vincolo per nomi reparti non vuoti
ALTER TABLE Reparti ADD CONSTRAINT CK_Reparti_Nome CHECK (Nome <> '');

-- Verifiche finali
SELECT * FROM Clienti;
SELECT * FROM Ordini;
SELECT * FROM Reparti;
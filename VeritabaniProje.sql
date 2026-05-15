CREATE DATABASE kanbagisitakip;
USE KanBagisiTakip;

CREATE TABLE Bagisci (
    BagisciID INT AUTO_INCREMENT PRIMARY KEY,
    Ad VARCHAR(50),
    Soyad VARCHAR(50),
    Telefon VARCHAR(15),
    KanGrubu VARCHAR(5),
    SonBagisTarihi DATE,
    BagisSayisi INT DEFAULT 0
);

INSERT INTO Bagisci (Ad, Soyad, Telefon, KanGrubu, SonBagisTarihi, BagisSayisi)
VALUES 
('Ahmet', 'Yılmaz', '5551234567', 'A+', '2024-01-15', 3),
('Fatma', 'Kara', '5559876543', 'B-', '2023-12-10', 5),
('Mustafa', 'Öztürk', '5553332222', 'AB+', '2024-01-05', 2),
('Ayşe', 'Demir', '5554441111', '0-', '2023-11-20', 1),
('Kemal', 'Şahin', '5556668888', 'A-', '2024-02-01', 4);

CREATE TABLE BagisIslemi (
    BagisID INT AUTO_INCREMENT PRIMARY KEY,
    BagisciID INT,
    BagisTarihi DATE,
    KanMiktari FLOAT,
    FOREIGN KEY (BagisciID) REFERENCES Bagisci(BagisciID)
);

INSERT INTO BagisIslemi (BagisciID, BagisTarihi, KanMiktari)
VALUES 
(1, '2024-01-15', 0.5),
(2, '2023-12-10', 0.45),
(3, '2024-01-05', 0.5), 
(4, '2023-11-20', 0.6),
(5, '2024-02-01', 0.4);

CREATE TABLE Hasta (
    HastaID INT AUTO_INCREMENT PRIMARY KEY,
    Ad VARCHAR(50),
    Soyad VARCHAR(50),
    KanGrubu VARCHAR(5),
    IhtiyacMiktari FLOAT,
    IhtiyacDurumu VARCHAR(20)
);

INSERT INTO Hasta (Ad, Soyad, KanGrubu, IhtiyacMiktari, IhtiyacDurumu)
VALUES 
('Mehmet', 'Demir', 'A+', 1.0, 'Acil'),
('Zeynep', 'Çelik', 'B-', 0.5, 'Normal'),
('Ali', 'Kurt', 'AB+', 0.8, 'Acil'),
('Elif', 'Yıldırım', '0-', 1.2, 'Kritik'),
('Merve', 'Arslan', 'A-', 0.6, 'Normal');

CREATE TABLE KanStok (
    KanGrubu VARCHAR(5) PRIMARY KEY,
    StokMiktari FLOAT
);

INSERT INTO KanStok (KanGrubu, StokMiktari)
VALUES 
('A+', 5.0),
('B-', 3.5),
('AB+', 2.0),
('0-', 4.0),
('A-', 3.5);

CREATE TABLE Hastane (
    HastaneID INT AUTO_INCREMENT PRIMARY KEY,
    HastaneAdi VARCHAR(100),
    Adres VARCHAR(200)
);

INSERT INTO Hastane (HastaneAdi, Adres)
VALUES 
('Şehir Hastanesi', 'Bursa'),
('Devlet Hastanesi', 'Ankara'),
('Eğitim ve Araştırma Hastanesi', 'İstanbul'),
('Özel Sağlık Hastanesi', 'İzmir'),
('Yenişehir Devlet Hastanesi', 'Adana');

CREATE TABLE BagisHastane (
    BagisID INT,
    HastaneID INT,
    PRIMARY KEY (BagisID, HastaneID),
    FOREIGN KEY (BagisID) REFERENCES BagisIslemi(BagisID),
    FOREIGN KEY (HastaneID) REFERENCES Hastane(HastaneID)
);

INSERT INTO BagisHastane (BagisID, HastaneID)
VALUES 
(1, 1),
(2, 2),
(3, 1),
(4, 3),
(5, 4),
(2, 3),
(1, 5);

CREATE VIEW BagisciDurum AS
SELECT Ad, Soyad, KanGrubu, SonBagisTarihi, BagisSayisi
FROM Bagisci;

START TRANSACTION;
UPDATE KanStok
SET StokMiktari = StokMiktari + 0.5
WHERE KanGrubu = 'A+';

INSERT INTO BagisIslemi (BagisciID, BagisTarihi, KanMiktari)
VALUES (1, '2024-01-20', 0.5);

COMMIT;

DELIMITER 

CREATE TRIGGER BagisSonrasiGuncelle
AFTER INSERT ON BagisIslemi
FOR EACH ROW
BEGIN
    UPDATE Bagisci
    SET BagisSayisi = BagisSayisi + 1
    WHERE BagisciID = NEW.BagisciID;
END 

DELIMITER ;

DELIMITER 

CREATE PROCEDURE KanStokKontrol(IN kanGrubu VARCHAR(5), OUT mevcutStok FLOAT)
BEGIN
    SELECT StokMiktari INTO mevcutStok
    FROM KanStok
    WHERE KanGrubu = kanGrubu;
END 

DELIMITER ;

CREATE INDEX IDX_KanGrubu ON Hasta (KanGrubu);



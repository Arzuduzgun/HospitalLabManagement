CREATE DATABASE lab_takip;
USE lab_takip;
CREATE TABLE hastalar(
	hastaID BIGINT PRIMARY KEY ,
    adi VARCHAR(25),
    soyadi VARCHAR(25),
    TCkimlikno VARCHAR(25),
    dogumtarihi BIGINT,
    cinsiyet VARCHAR(10),
    telefon VARCHAR(20),
    email VARCHAR(50));
    
CREATE TABLE department(
	departmentID BIGINT PRIMARY KEY,
    departmentadi VARCHAR(30));
    
CREATE TABLE doktorlar(
	doktorID BIGINT PRIMARY KEY ,
    dadi VARCHAR(25),
    dsoyadi VARCHAR(25),
    bolum VARCHAR(25) ,
    telefon VARCHAR(20),
    email VARCHAR(50),
    departmentID BIGINT,
    FOREIGN KEY (departmentID) REFERENCES department(departmentID));
    
CREATE TABLE testler(
	testID BIGINT PRIMARY KEY,
    testadi VARCHAR(30));
    
CREATE TABLE sonuclar(
	sonucID BIGINT PRIMARY KEY,
    testID BIGINT,
    hastaID BIGINT,
    doktorID BIGINT,
    sonucdegeri BIGINT,
    referansdegeri VARCHAR(10),
    sonuctarihi VARCHAR(10),
    FOREIGN KEY (testID) REFERENCES testler(testID),
    FOREIGN KEY (hastaID) REFERENCES hastalar(hastaID),
    FOREIGN KEY (doktorID) REFERENCES doktorlar(doktorID));
    

INSERT INTO department (departmentID,departmentadi) VALUES (1,'Çocuk Hastalıkları');
INSERT INTO department (departmentID,departmentadi) VALUES (2,'Dahiliye');
INSERT INTO department (departmentID,departmentadi) VALUES (3,'Göğüs Hastalıkları');
INSERT INTO department (departmentID,departmentadi) VALUES (4,'Kadın Hastalıkları ve Doğum');
INSERT INTO department (departmentID,departmentadi) VALUES (5,'Kulak Burun Boğaz');

INSERT INTO doktorlar (doktorID,dadi,dsoyadi,bolum,telefon,email,departmentID) VALUES (1,'Zeynep','Çelik','Çocuk Hastalıkları',05381373456,'zeynepc@mail.com',1);
INSERT INTO doktorlar (doktorID,dadi,dsoyadi,bolum,telefon,email,departmentID) VALUES (2,'Ahmet','Çiçek','Dahiliye',05352435896,'ahmetc@mail.com',2);
INSERT INTO doktorlar (doktorID,dadi,dsoyadi,bolum,telefon,email,departmentID) VALUES (3,'Erdem','Kiraz','Göğüs Hastalıkları',05443527820,'erdemk@mail.com',3);
INSERT INTO doktorlar (doktorID,dadi,dsoyadi,bolum,telefon,email,departmentID) VALUES (4,'Hilal','Demir','Kadın Hastalıklar Doğum',05374914951,'hilald@mail.com',4);
INSERT INTO doktorlar (doktorID,dadi,dsoyadi,bolum,telefon,email,departmentID) VALUES (5,'Yusuf','Yıldız','Kulak Burun Boğaz',05325149387,'yusufy@mail.com',5);

INSERT INTO testler (testID,testadi) VALUES (1,'Kalsiyum');
INSERT INTO testler (testID,testadi) VALUES (2,'CRP');
INSERT INTO testler (testID,testadi) VALUES (3,'Potasyum');
INSERT INTO testler (testID,testadi) VALUES (4,'Demir');
INSERT INTO testler (testID,testadi) VALUES (5,'Kolestrol');
INSERT INTO testler (testID,testadi) VALUES (6,'Ürik Asit');
INSERT INTO testler (testID,testadi) VALUES (7,'FSH');
INSERT INTO testler (testID,testadi) VALUES (8,'LH');

INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (1,'Ayşe','Yaşar',89562345782,15/04/1965,'K',05325647895,'aysey@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (2,'Hakan','Yaşar',65487345782,13/01/1960,'E',05324562195,'hakany@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (3,'Senem','Aydın',12365487258,24/07/1980,'K',05458327895,'senema@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (4,'Kemal','Dönmez',27439915782,03/12/1985,'E',05325659632,'kemald@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (5,'Özge','Tunç',87845216394,11/06/2000,'K',05322315695,'ozget@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (6,'Osman','Eymen',35748956128,30/07/1989,'E',05378547895,'osmane@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (7,'Sıla','Halit',78965412346,02/02/2001,'K',05378410295,'silah@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (8,'Mehmet','Sarı',95284175620,26/10/1991,'E',05325512485,'mehmets@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (9,'Funda','Karaca',20154870376,15/04/1976,'K',05325647895,'fundak@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (10,'Ramiz','Polat',15647896388,10/09/1967,'E',05323148995,'ramizp@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (11,'Nuran','Gündüz',25845689116,12/03/1983,'K',05469527895,'nurang@mail.com');
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (12,'Burhan','Altın',59334785162,28/08/1987,'E',05385412895,'burhana@mail.com');

INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (1,5,1,2,220,0-200,12032024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (2,3,2,3,4,3-5,13052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (3,6,3,2,3,2-5,02052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (4,2,4,1,4,0-5,15052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (5,1,5,5,12,8-10,26052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (6,5,6,3,180,0-200,27052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (7,8,3,4,70,14-95,30052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (8,4,7,2,150,60-180,11052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (9,4,8,2,160,60-180,12052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (10,3,9,1,3,3-5,17052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (11,2,10,5,1,0-5,19052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (12,7,5,4,17,4-21,09052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (13,8,9,4,62,14-95,16052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (14,1,12,1,7,8-10,04052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (15,1,11,2,6,8-10,23052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (16,5,7,2,210,0-200,21052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (17,4,6,3,90,60-180,22052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (18,2,2,3,3,0-5,30052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (19,3,12,5,5,3-5,08052024);
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (20,6,10,2,4,2-5,12052024);

SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri
FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID  
WHERE  sonuclar.doktorID=1;

SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri
FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID  
WHERE  sonuclar.testID=1;

USE lab_takip;
SELECT hastalar.hastaID, hastalar.adi,hastalar.soyadi,testler.testadi,sonuclar.sonucdegeri FROM hastalar 
JOIN sonuclar ON hastalar.hastaID=sonuclar.hastaID
JOIN testler ON sonuclar.testID=testler.testID WHERE hastalar.hastaID=2;

SELECT sonuclar.sonucID,hastalar.adi,hastalar.soyadi,testler.testadi,sonuclar.sonucdegeri,sonuclar.sonuctarihi FROM sonuclar
JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID
JOIN testler ON sonuclar.testID=testler.testID
WHERE sonuclar.sonuctarihi=12052024;

SELECT sonuclar.sonucID,sonuclar.hastaID,hastalar.adi,hastalar.soyadi,sonuclar.doktorID,doktorlar.dadi,doktorlar.dsoyadi,doktorlar.bolum,testler.testadi,sonuclar.sonucdegeri 
FROM sonuclar JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID
JOIN doktorlar ON sonuclar.doktorID=doktorlar.doktorID
JOIN testler ON sonuclar.testID=testler.testID WHERE testler.testadi='Demir';

USE lab_takip;
CREATE TRIGGER poliklinik_ekle AFTER INSERT 
ON department AS 
BEGIN
	SELECT 'Yeni poliklinik eklendi.'
END

CREATE TRIGGER test_ekle AFTER INSERT 
ON testler AS
BEGIN
	SELECT 'Yeni test eklendi.'
END

CREATE TRIGGER doktor_ekle AFTER INSERT 
ON doktorlar AS 
BEGIN
	SELECT 'Yeni doktor eklendi.'
END

SELECT * FROM sonuclar ORDER BY doktorID ASC;

SELECT COUNT(hastaID), doktorID FROM sonuclar GROUP BY doktorID;

SELECT * FROM sonuclar ORDER BY testID ASC;

SELECT COUNT(testID) AS testsayisi, doktorID FROM sonuclar GROUP BY doktorID;

CREATE PROCEDURE hasta_ıd 
AS
SELECT * FROM hastalar WHERE hastaID>8

EXECUTE hasta_ıd

CREATE PROCEDURE hasta_cinsiyet 
AS
SELECT * FROM hastalar WHERE cinsiyet='K'

EXECUTE hasta_cinsiyet

CREATE PROCEDURE sonuc_ıd 
AS
SELECT * FROM sonuclar WHERE sonucID>5 AND sonucID<16

EXECUTE sonuc_ıd




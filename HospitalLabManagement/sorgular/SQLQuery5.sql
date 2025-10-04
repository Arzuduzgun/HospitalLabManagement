USE lab_takip;
--Belirli doktora ait test sonuclarý
SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.sonucdegeri
FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID  
WHERE  sonuclar.doktorID=1;

--Belirli testi yaptýran hastalarýn sonuclarý
SELECT hastalar.adi,hastalar.soyadi, testler.testadi,sonuclar.referansdegeri,sonuclar.sonucdegeri
FROM sonuclar INNER JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID INNER JOIN testler ON sonuclar.testID=testler.testID  
WHERE  sonuclar.testID=1;

--Belirli bir hastanýn yaptýrdýðý testlerin sonuçlarý
SELECT hastalar.hastaID, hastalar.adi,hastalar.soyadi,testler.testadi,sonuclar.sonucdegeri FROM hastalar 
JOIN sonuclar ON hastalar.hastaID=sonuclar.hastaID
JOIN testler ON sonuclar.testID=testler.testID WHERE hastalar.hastaID=2;

--Verilen tarihte yapýlan testlerin sonuclarý
SELECT sonuclar.sonucID,hastalar.adi,hastalar.soyadi,testler.testadi,sonuclar.sonucdegeri,sonuclar.sonuctarihi FROM sonuclar
JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID
JOIN testler ON sonuclar.testID=testler.testID
WHERE sonuclar.sonuctarihi=12052024;

--Verilen testin adýndaki sonuclar
SELECT sonuclar.sonucID,sonuclar.hastaID,hastalar.adi,hastalar.soyadi,sonuclar.doktorID,doktorlar.dadi,doktorlar.dsoyadi,doktorlar.bolumu,testler.testadi,
sonuclar.sonucdegeri 
FROM sonuclar JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID
JOIN doktorlar ON sonuclar.doktorID=doktorlar.doktorID
JOIN testler ON sonuclar.testID=testler.testID WHERE testler.testadi='Demir';

SELECT * FROM sonuclar ORDER BY doktorID ASC;

SELECT COUNT(hastaID), doktorID FROM sonuclar GROUP BY doktorID;

SELECT * FROM sonuclar ORDER BY testID ASC;

SELECT COUNT(testID) AS testsayisi, doktorID FROM sonuclar GROUP BY doktorID;

CREATE TRIGGER poliklinik ON department
AFTER INSERT 
AS 
BEGIN
	SELECT 'Yeni poliklinik eklendi.'
END

CREATE TRIGGER test_ekle ON testler
AFTER INSERT 
AS 
BEGIN
	SELECT 'Yeni test eklendi.'
END

CREATE TRIGGER doktor_ekle ON doktorlar
AFTER INSERT 
AS 
BEGIN
	SELECT 'Yeni doktor eklendi.'
END

CREATE PROCEDURE hasta_ýd 
AS
SELECT * FROM hastalar WHERE hastaID>8

EXECUTE hasta_ýd

CREATE PROCEDURE hasta_cinsiyet 
AS
SELECT * FROM hastalar WHERE cinsiyet='K'

EXECUTE hasta_cinsiyet

CREATE PROCEDURE sonuc_ýd 
AS
SELECT * FROM sonuclar WHERE sonucID>5 AND sonucID<16

EXECUTE sonuc_ýd

USE lab_takip;
CREATE VIEW [erkek hastalar] AS
SELECT adi,soyadi
FROM hastalar
WHERE cinsiyet = 'E';

SELECT * FROM [erkek hastalar];

SELECT sonuclar.sonucID,hastalar.adi,hastalar.soyadi,testler.testadi,sonuclar.sonucdegeri,sonuclar.sonuctarihi FROM sonuclar
JOIN hastalar ON sonuclar.hastaID=hastalar.hastaID
JOIN testler ON sonuclar.testID=testler.testID
WHERE sonuclar.sonuctarihi=12052024;

EXECUTE hasta_cinsiyet;
























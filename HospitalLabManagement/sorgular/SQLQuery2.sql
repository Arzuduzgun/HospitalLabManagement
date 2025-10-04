USE lab_takip;
INSERT INTO department (departmentID,departmentadi) VALUES (1,'Çocuk Hastalýklarý')
INSERT INTO department (departmentID,departmentadi) VALUES (2,'Dahiliye')
INSERT INTO department (departmentID,departmentadi) VALUES (3,'Göðüs Hastalýklarý')
INSERT INTO department (departmentID,departmentadi) VALUES (4,'Kadýn Hastalýklarý ve Doðum')
INSERT INTO department (departmentID,departmentadi) VALUES (5,'Kulak Burun Boðaz')


INSERT INTO doktorlar (doktorID,adi,soyadi,bolumu,telefon,email,departmentID) VALUES (1,'Zeynep','Çelik','Çocuk Hastalýklarý',05381373456,'zeynepc@mail.com',1)
INSERT INTO doktorlar (doktorID,adi,soyadi,bolumu,telefon,email,departmentID) VALUES (2,'Ahmet','Çiçek','Dahiliye',05352435896,'ahmetc@mail.com',2)
INSERT INTO doktorlar (doktorID,adi,soyadi,bolumu,telefon,email,departmentID) VALUES (3,'Erdem','Kiraz','Göðüs Hastalýklarý',05443527820,'erdemk@mail.com',3)
INSERT INTO doktorlar (doktorID,adi,soyadi,bolumu,telefon,email,departmentID) VALUES (4,'Hilal','Demir','Kadýn Hastalýklarý ve Doðum',05374914951,'hilald@mail.com',4)
INSERT INTO doktorlar (doktorID,adi,soyadi,bolumu,telefon,email,departmentID) VALUES (5,'Yusuf','Yýldýz','Kulak Burun Boðaz',05325149387,'yusufy@mail.com',5)

INSERT INTO testler (testID,testadi) VALUES (1,'Kalsiyum')
INSERT INTO testler (testID,testadi) VALUES (2,'CRP')
INSERT INTO testler (testID,testadi) VALUES (3,'Potasyum')
INSERT INTO testler (testID,testadi) VALUES (4,'Demir')
INSERT INTO testler (testID,testadi) VALUES (5,'Kolestrol')
INSERT INTO testler (testID,testadi) VALUES (6,'Ürik Asit')
INSERT INTO testler (testID,testadi) VALUES (7,'FSH')
INSERT INTO testler (testID,testadi) VALUES (8,'LH')

ALTER TABLE hastalar ALTER COLUMN dogumtarihi VARCHAR(15);
ALTER TABLE hastalar ALTER COLUMN TCkimlikno VARCHAR(15);

INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (1,'Ayþe','Yaþar',89562345782,15/04/1965,'K',05325647895,'aysey@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (2,'Hakan','Yaþar',65487345782,13/01/1960,'E',05324562195,'hakany@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (3,'Senem','Aydýn',12365487258,24/07/1980,'K',05458327895,'senema@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (4,'Kemal','Dönmez',27439915782,03/12/1985,'E',05325659632,'kemald@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (5,'Özge','Tunç',87845216394,11/06/2000,'K',05322315695,'ozget@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (6,'Osman','Eymen',35748956128,30/07/1989,'E',05378547895,'osmane@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (7,'Sýla','Halit',78965412346,02/02/2001,'K',05378410295,'silah@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (8,'Mehmet','Sarý',95284175620,26/10/1991,'E',05325512485,'mehmets@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (9,'Funda','Karaca',20154870376,15/04/1976,'K',05325647895,'fundak@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (10,'Ramiz','Polat',15647896388,10/09/1967,'E',05323148995,'ramizp@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (11,'Nuran','Gündüz',25845689116,12/03/1983,'K',05469527895,'nurang@mail.com')
INSERT INTO hastalar (hastaID,adi,soyadi,TCkimlikno,dogumtarihi,cinsiyet,telefon,email) VALUES (12,'Burhan','Altýn',59334785162,28/08/1987,'E',05385412895,'burhana@mail.com')



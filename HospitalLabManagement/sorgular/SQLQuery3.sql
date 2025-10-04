USE lab_takip;
ALTER TABLE sonuclar ALTER COLUMN sonuctarihi VARCHAR(15);

INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (1,5,1,2,220,0-200,12032024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (2,3,2,3,4,3-5,13052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (3,6,3,2,3,2-5,02052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (4,2,4,1,4,0-5,15052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (5,1,5,5,12,8-10,26052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (6,5,6,3,180,0-200,27052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (7,8,3,4,70,14-95,30052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (8,4,7,2,150,60-180,11052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (9,4,8,2,160,60-180,12052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (10,3,9,1,3,3-5,17052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (11,2,10,5,1,0-5,19052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (12,7,5,4,17,4-21,09052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (13,8,9,4,62,14-95,16052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (14,1,12,1,7,8-10,04052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (15,1,11,2,6,8-10,23052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (16,5,7,2,210,0-200,21052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (17,4,6,3,90,60-180,22052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (18,2,2,3,3,0-5,30052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (19,3,12,5,5,3-5,08052024)
INSERT INTO sonuclar (sonucID,testID,hastaID,doktorID,sonucdegeri,referansdegeri,sonuctarihi) VALUES (20,6,10,2,4,2-5,12052024)


USE lab_takip;
SELECT *FROM sonuclar;
CREATE DATABASE lab_takip;
USE lab_takip;

CREATE TABLE hastalar(
	hastaID INT NOT NULL PRIMARY KEY,
	adi VARCHAR(25),
	soyadi VARCHAR(25),
	TCkimlikno INT,
	dogumtarihi DATE,
	cinsiyet CHAR(5),
	telefon VARCHAR(11),
	email VARCHAR(50));

CREATE TABLE department(
	departmentID INT NOT NULL PRIMARY KEY,
	departmentadi VARCHAR(30));

CREATE TABLE doktorlar(
	doktorID INT NOT NULL PRIMARY KEY,
	adi VARCHAR(25),
	soyadi VARCHAR(25),
	bolumu VARCHAR(30),
	telefon VARCHAR(11),
	email VARCHAR(50),
	departmentID INT FOREIGN KEY REFERENCES department(departmentID));

CREATE TABLE testler(
	testID INT NOT NULL PRIMARY KEY,
	testadi VARCHAR(25));

CREATE TABLE sonuclar(
	sonucID INT NOT NULL PRIMARY KEY,
	testID INT FOREIGN KEY REFERENCES testler(testID),
	hastaID INT FOREIGN KEY REFERENCES hastalar(hastaID),
	doktorID INT FOREIGN KEY REFERENCES doktorlar(doktorID),
	sonucdegeri VARCHAR(20),
	referansdegeri VARCHAR(20),
	sonuctarihi DATE);








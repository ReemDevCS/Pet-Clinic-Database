CREATE TABLE owner (
    OwnerID INTEGER PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Street VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE ownerphone (
    ownerid INTEGER,
    phonenumber VARCHAR(30),
    PRIMARY KEY (ownerid, phonenumber),
    FOREIGN KEY (ownerid) REFERENCES owner(ownerid)
);

CREATE TABLE pet (
    petid INTEGER PRIMARY KEY,
    petname VARCHAR(30) NOT NULL,
    species VARCHAR(30) NOT NULL,
    breed VARCHAR(50),
    dateofbirth DATE,
    ownerid INTEGER NOT NULL,
    FOREIGN KEY (ownerid) REFERENCES owner(ownerid)
);

CREATE TABLE veterinarian (
    vetid INTEGER PRIMARY KEY,
    vetname VARCHAR(50) NOT NULL,
    specialization VARCHAR(50),
    hiredate DATE,
    monthlysalary NUMERIC(10,2) CHECK (monthlysalary > 0)
);

CREATE TABLE appointment (
    appointmentid INTEGER PRIMARY KEY,
    appointmentdate DATE NOT NULL,
    appointmenttime VARCHAR(10) NOT NULL,
    reason VARCHAR(200),
    fee NUMERIC(10,2) CHECK (fee > 0),
    petid INTEGER NOT NULL,
    vetid INTEGER NOT NULL,
    FOREIGN KEY (petid) REFERENCES pet(petid),
    FOREIGN KEY (vetid) REFERENCES veterinarian(vetid)
);

CREATE TABLE medicine (
    medicinecode INTEGER PRIMARY KEY,
    medicinename VARCHAR(50) NOT NULL,
    unitprice NUMERIC(10,2) CHECK (unitprice > 0),
    quantityinstock INTEGER CHECK (quantityinstock >= 0)
);

CREATE TABLE prescription (
    appointmentid INTEGER,
    medicinecode INTEGER,
    dosage VARCHAR(100) NOT NULL,
    numberofdays INTEGER NOT NULL CHECK (numberofdays > 0),
    PRIMARY KEY (appointmentid, medicinecode),
    FOREIGN KEY (appointmentid) REFERENCES appointment(appointmentid),
    FOREIGN KEY (medicinecode) REFERENCES medicine(medicinecode)
);
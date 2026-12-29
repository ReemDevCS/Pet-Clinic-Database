--Display all cats
SELECT *
FROM pet
WHERE species = 'Cat'
ORDER BY petname;


--Display pets with their owners' names
SELECT
    p.petname,
    o.firstname,
    o.lastname
FROM pet p
JOIN owner o
ON p.ownerid = o.ownerid;


--Display pets belonging to Reem
SELECT
    p.petname,
    p.species,
    o.firstname,
    o.lastname
FROM pet p
JOIN owner o
ON p.ownerid = o.ownerid
WHERE o.firstname = 'Reem';


--Display appointments with pet and veterinarian names
SELECT
    a.appointmentid,
    a.appointmentdate,
    p.petname,
    v.vetname,
    a.reason,
    a.fee
FROM appointment a
JOIN pet p
ON a.petid = p.petid
JOIN veterinarian v
ON a.vetid = v.vetid;


--Count appointments for each veterinarian
SELECT
    v.vetname,
    COUNT(a.appointmentid) AS total_appointments
FROM veterinarian v
JOIN appointment a
ON v.vetid = a.vetid
GROUP BY v.vetname;


--Display medicines with stock below 20
SELECT
    medicinename,
    quantityinstock
FROM medicine
WHERE quantityinstock < 20
ORDER BY quantityinstock ASC;


--Calculate total appointment revenue
SELECT
    SUM(fee) AS total_revenue
FROM appointment;
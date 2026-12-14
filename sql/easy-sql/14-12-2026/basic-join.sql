
SELECT P1.firstName, P1.lastName, Adddr.city as city, Adddr.state as state
FROM Person P1 
LEFT JOIN Address Adddr
ON P1.personId = Adddr.personId;


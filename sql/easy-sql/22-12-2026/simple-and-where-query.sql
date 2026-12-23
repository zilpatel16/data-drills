SELECT *
FROM reviews 
WHERE stars > 2 AND stars<=4
AND user_id IN (123, 265, 362);
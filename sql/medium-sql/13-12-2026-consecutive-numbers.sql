WITH numHistory as (
    SELECT num,
    LAG(num,1) OVER (ORDER BY id) as previous_num,
    LAG(num,2) OVER (ORDER BY id) as p_previous_num
    FROM Logs
)
SELECT DISTINCT num AS ConsecutiveNums
FROM numHistory
WHERE num = previous_num AND
previous_num = p_previous_num;
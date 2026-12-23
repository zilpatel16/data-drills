SELECT ticker, MIN(open) as min 
FROM stock_prices
GROUP BY ticker
ORDER BY min DESC;

# Link to question: https://datalemur.com/questions/sql-group-by-practice-exercise-easy
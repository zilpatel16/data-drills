SELECT ticker, COUNT(ticker)
FROM stock_prices s
WHERE ABS((s.close - s.open) / s.open) > 0.1
GROUP BY ticker
ORDER BY s.count DESC;

#Link to que: https://datalemur.com/questions/sql-math-practice-exercise-big-mover-months

# Instead of using or and mentioning about 10 + / - change separately, used ABS function and simple groupby
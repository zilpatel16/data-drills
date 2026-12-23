SELECT manufacturer, drug, units_sold
FROM pharmacy_sales
WHERE (units_sold BETWEEN 100000 AND 105000) AND
manufacturer IN ('Biogen', 'AbbVie', 'Eli Lilly');

#Link to question: https://datalemur.com/questions/sql-between-practice-exercise
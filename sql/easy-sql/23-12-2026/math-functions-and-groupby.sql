SELECT drug, CEIL(SUM(total_sales) / SUM(units_sold)) as unit_cost
FROM pharmacy_sales
WHERE manufacturer = 'Merck'
GROUP BY drug
ORDER BY unit_cost;

#Link to the question: https://datalemur.com/questions/sql-ceil-practice-exercise

'''Division in SQL has more ends to it than any other math operation, you can typecast the divided numbers in different format.
There are three ways to type cast a number in SQL:

- CAST() - where you use the function to change the types
    eg. - CAST(10 as DECIMAL) / 4
        - CAST(10 as float) / 4
- using:: - where you use teh double colons to change the type. 
    eg. - 10::DECIMAL / 4
        - 10 / 4::FLOAT
- by multiplying it with 1.0
    eg. - 10 * 1.0 / 6
        - 10 / 6* 1.0
'''

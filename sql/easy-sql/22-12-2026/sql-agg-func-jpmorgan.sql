SELECT card_name, MAX(issued_amount) - MIN(issued_amount) AS difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;

#Link to question: https://datalemur.com/questions/cards-issued-difference

#group by card_name and calculate the arithmetic difference followed by sorting using order bY
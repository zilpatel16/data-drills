SELECT actor, character, platform, avg_likes,
  CASE 
    WHEN avg_likes >=15000 THEN 'Super Likes'
    WHEN avg_likes BETWEEN 5000 AND 14999 THEN 'Good Likes'
    WHEN avg_likes <5000 THEN 'Low Likes'
  END as like_category
FROM marvel_avengers
ORDER BY avg_likes DESC;

#Link to question: https://datalemur.com/questions/sql-case-marvel-avengers

'''The above question is an example of using CASE ELSE statement with SELECT, 
 - With SELECT it is used to create new columns and categorise already available data'''

 '''Also BETWEEN is inclusive of BOTH the VALUES'''

 SELECT 
  actor, 
  character, 
  platform
FROM marvel_avengers
WHERE 
  CASE 
    WHEN platform = 'Instagram' THEN followers >= 500000
    WHEN platform = 'Twitter' THEN followers >= 200000
    ELSE followers >= 100000
  END;

'''Above mentioned is the usage of CASE statement with WHERE clause
    - With WHERE clause we can use it to set customisations in filtering criteria based on different conditions

    You can see above how there is a different filtering criteria based upon different platforms available'''

SELECT 
COUNT(CASE 
  WHEN device_type in ('tablet', 'phone') THEN 1
  ELSE NULL
  END) AS mobile_views,
COUNT(CASE 
  WHEN device_type = 'laptop' THEN 1
  ELSE NULL 
  END  ) AS laptop_views
FROM viewership;

#Link to question: https://datalemur.com/questions/laptop-mobile-viewership

'''Above example of using CASE ELSE with aggregate function
- Didnt use ELSE part in the starting due to which there was error
- Also grouped by user_id, dont know why - which separated the result into 5 rows for each user.
- USE CASE inside an aggregate function, because we are giving conditions inside aggregation and not the other way around
'''
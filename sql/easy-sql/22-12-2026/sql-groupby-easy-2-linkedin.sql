SELECT candidate_id
FROM candidates
WHERE skill in ('Python', 'Tableau', 'PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(skill)>=3;

#link to question: https://datalemur.com/questions/matching-skills

#Approach: Filter out on rows having skills in (python, tableau, postgresql) then use group by and having to filter out on count >=3
# OR =3 for precise result
SELECT part, assembly_step
FROM parts_assembly 
WHERE finish_date IS NULL;

#Link to que: https://datalemur.com/questions/tesla-unfinished-parts

'''NULL cant be operated along with WHERE hence it has altogether different function / operand in IS NULL and IS NOT NULL'''

'''Difference between COALESCE() and IFNULL(column_name, 'expression')

- Coalesce can take N number of arguments and return the first non-null value from it, whilst it can also take 'expression' as a
final argument and return that if all the preceeding arguments are null. 

- IFNULL takes only two arguments, the column_name and the expression which is to be returned when the column is null.'''
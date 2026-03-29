Ans no 01: SELECT * FROM employee WHERE salary = (SELECT MAX(salary) FROM (SELECT salary FROM employee) 
 						AS temp WHERE salary < (SELECT MAX(salary) FROM employee))
						LIMIT 3;

Ans no 02: SELECT MAX(salary) AS second_highest_salary
			      FROM employee
			      WHERE salary < (
    			      SELECT MAX(salary)
    			      FROM employee
				);

Ans no 03: SELECT OPEN_BRANCH_ID,
    			  AVG(pending_balance) AS avg_pending_balance
			  FROM account
			  WHERE status = 'ACTIVE'
			  GROUP BY OPEN_BRANCH_ID
			  HAVING AVG(pending_balance) < 4300;

Ans no 04: SELECT * FROM employee
			LIMIT 10 OFFSET 0;


	LIMIT controll how many rows to return. Above query will return 10 records per page.
	OFFSET skips rows before starting result. If 'LIMIT 10 OFFSET 10' then it will skip first 10 records.

Ans no 05: SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS total_branches
			FROM account;
	
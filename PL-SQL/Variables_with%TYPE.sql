DECLARE
  -- two variables anchored to employees.last_name and employees.salary
  lname employees.last_name%TYPE;
  sal employees.salary%TYPE;
BEGIN
  -- SELECT ... INTO ... FROM employees WHERE employee_id = 131;
  SELECT last_name, salary INTO lname, sal 
  FROM employees
  WHERE employee_id = 131;
  DBMS_OUTPUT.PUT_LINE(lname || ' earns ' || sal);
END;
/
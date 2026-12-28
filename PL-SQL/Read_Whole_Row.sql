DECLARE
  -- a record anchored to the employees table
  emp_rec employees%ROWTYPE;
BEGIN
  SELECT * INTO emp_rec 
  FROM employees
  WHERE employee_id = 150;
  DBMS_OUTPUT.PUT_LINE(emp_rec.first_name ||' ' || emp_rec.last_name || ' (' || emp_rec.job_id || '), hired ' ||
    emp_rec.hire_date || ', earns ' || emp_rec.salary);
END;
/
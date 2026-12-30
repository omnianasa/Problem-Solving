DECLARE
  v_id    employees.employee_id%TYPE;
  v_first employees.first_name%TYPE;
  v_last  employees.last_name%TYPE;
  v_title jobs.job_title%TYPE;
BEGIN
  SELECT employee_id INTO v_id FROM emp_input;
  -- one SELECT … INTO with a join
  SELECT e.first_name , e.last_name, j.job_title
  INTO   v_first, v_last, v_title
  FROM   employees e
  JOIN   jobs j ON j.job_id = e.job_id
  WHERE  e.employee_id = v_id;
  DBMS_OUTPUT.PUT_LINE(v_first || ' ' || v_last || ', ' || v_title);
  
   
END;
/
DECLARE
  v_first  employees.first_name%TYPE;
  v_last   employees.last_name%TYPE;
  v_job    employees.job_id%TYPE;
  v_salary employees.salary%TYPE;
BEGIN
  SELECT first_name, last_name INTO v_first, v_last FROM name_input;
  SELECT job_id, salary
  INTO   v_job, v_salary
  FROM   employees
  WHERE  last_name = v_last
   AND first_name = v_first;
  DBMS_OUTPUT.PUT_LINE(v_first || ' ' || v_last || ': ' || v_job || ', ' || v_salary);
  END;
/
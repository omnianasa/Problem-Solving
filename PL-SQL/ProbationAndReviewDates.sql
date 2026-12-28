DECLARE
  v_hired     employees.hire_date%TYPE;
  v_probation DATE;
BEGIN
  SELECT hire_date INTO v_hired FROM employees WHERE employee_id = 125;
  -- probation end and first review
  v_probation := ADD_MONTHS(v_hired, 6);
  DBMS_OUTPUT.PUT_LINE('Hired '||v_hired||', probation ends '||v_probation||', first review '||LAST_DAY(v_probation)); 
END;
/
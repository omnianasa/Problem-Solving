DECLARE
  v_last   employees.last_name%TYPE;
  v_job_id employees.job_id%TYPE;
  v_area   VARCHAR2(20);
BEGIN
  SELECT last_name, job_id INTO v_last, v_job_id FROM employees WHERE employee_id = 133;
  -- CASE v_job_id … END CASE;
  CASE v_job_id
  WHEN 'SA_MAN' THEN v_area := 'Sales';
  WHEN 'SA_REP' THEN v_area := 'Sales';
  WHEN 'DEV'    THEN v_area := 'Technology';
  WHEN 'IT_MGR'    THEN v_area := 'Technology';
  WHEN 'FIN_MGR'    THEN v_area := 'Finance';
  WHEN 'ACCOUNTANT'    THEN v_area := 'Finance';
  ELSE               v_area := 'Other';
END CASE;
  DBMS_OUTPUT.PUT_LINE(v_last || ' works in ' || v_area);
END;
/
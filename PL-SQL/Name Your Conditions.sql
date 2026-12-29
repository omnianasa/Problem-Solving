DECLARE
  c_as_of      CONSTANT DATE := DATE '2026-06-30';
  v_last       employees.last_name%TYPE;
  v_hired      employees.hire_date%TYPE;
  v_reports    PLS_INTEGER;
  v_is_senior  BOOLEAN;
  v_is_manager BOOLEAN;
BEGIN
  SELECT last_name, hire_date INTO v_last, v_hired FROM employees WHERE employee_id = 130;
  SELECT COUNT(*) INTO v_reports FROM employees WHERE manager_id = 130;
  v_is_senior  := MONTHS_BETWEEN(c_as_of, v_hired) >= 60;
  v_is_manager := v_reports > 0;
   DBMS_OUTPUT.PUT_LINE(v_last
    || ': senior '   || CASE WHEN v_is_senior THEN 'YES' ELSE 'NO' END
    || ', manager '  || CASE WHEN v_is_manager THEN 'YES' ELSE 'NO' END
    || ', eligible ' || CASE WHEN v_is_senior AND v_is_manager THEN 'YES' ELSE 'NO' END);
END;
/
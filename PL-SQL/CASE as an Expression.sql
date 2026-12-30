DECLARE
  c_as_of CONSTANT DATE := DATE '2026-06-30';
  v_last  employees.last_name%TYPE;
  v_hired employees.hire_date%TYPE;
  v_years PLS_INTEGER;
  v_label VARCHAR2(12);
BEGIN
  SELECT last_name, hire_date INTO v_last, v_hired FROM employees WHERE employee_id = 142;
  v_years := TRUNC(MONTHS_BETWEEN(c_as_of, v_hired) / 12);
  v_label := CASE WHEN v_years >= 5 THEN 'veteran' WHEN v_years >= 2 THEN 'established' ELSE 'new' END;
  DBMS_OUTPUT.PUT_LINE(v_last || ': ' || v_years || ' years, ' || v_label);
END;
/
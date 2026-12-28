DECLARE
  c_as_of   CONSTANT DATE := DATE '2026-06-30';
  v_last    employees.last_name%TYPE;
  v_hired   employees.hire_date%TYPE;
  v_months  PLS_INTEGER;
BEGIN
  SELECT last_name, hire_date INTO v_last, v_hired FROM employees WHERE employee_id = 134;
  v_months := TRUNC(MONTHS_BETWEEN(c_as_of, v_hired));
  DBMS_OUTPUT.PUT_LINE(v_last || ': '|| TRUNC(v_months/12) || ' years, ' || MOD(v_months, 12) || ' months');
END;
/
DECLARE
  v_dept    raise_input.department_id%TYPE;
  v_pct     raise_input.pct%TYPE;
  v_changed PLS_INTEGER;
BEGIN
  SELECT department_id, pct INTO v_dept, v_pct FROM raise_input;
  -- UPDATE, then report SQL%ROWCOUNT
  UPDATE employees SET salary = salary * (1 + v_pct / 100) WHERE department_id = v_dept;
  v_changed := SQL%ROWCOUNT;  
   DBMS_OUTPUT.PUT_LINE('Raised '|| v_changed || ' salaries in department ' || v_dept || ' by ' || v_pct || '%');
END;
/
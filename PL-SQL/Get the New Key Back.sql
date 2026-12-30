DECLARE
  r_hire   new_hire%ROWTYPE;
  v_email  employees.email%TYPE;
  v_new_id employees.employee_id%TYPE;
BEGIN
  SELECT * INTO r_hire FROM new_hire;
  v_email := UPPER(SUBSTR(r_hire.first_name, 1, 1) || r_hire.last_name);
  -- INSERT … RETURNING employee_id INTO v_new_id;
  INSERT INTO employees( employee_id, first_name, last_name, email, hire_date, job_id, salary, manager_id, department_id)
    VALUES(employees_seq.NEXTVAL, r_hire.first_name, r_hire.last_name, v_email, r_hire.start_date, 'DEV', r_hire.salary, 130, 40)
     RETURN employee_id INTO v_new_id;
   DBMS_OUTPUT.PUT_LINE('Hired ' || r_hire.first_name || ' ' || r_hire.last_name || ' as employee ' || v_new_id || ' (' || v_email || ')');
END;
/
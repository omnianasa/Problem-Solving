DECLARE
  r_old departments%ROWTYPE;
  r_new departments%ROWTYPE;
BEGIN
  -- read, copy, adjust, print
  SELECT * INTO r_old 
  FROM departments 
  WHERE department_id = 60;
  r_new := r_old;
  r_new.department_id := 61;
  r_new.department_name := r_new.department_name || ' Europe';
  r_new.location := 'Paris';
  DBMS_OUTPUT.PUT_LINE(r_old.department_id || ' ' || r_old.department_name || ', ' || r_old.location || ', manager ' || r_old.manager_id);
  DBMS_OUTPUT.PUT_LINE(r_new.department_id || ' ' || r_new.department_name || ', ' || r_new.location || ', manager ' || r_new.manager_id);
END;
/
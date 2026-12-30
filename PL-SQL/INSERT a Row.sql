DECLARE
  v_id       departments.department_id%TYPE;
  v_name     departments.department_name%TYPE;
  v_location departments.location%TYPE;
BEGIN
  SELECT department_name, location INTO v_name, v_location FROM dept_request;
  -- new id from the sequence, then the INSERT
   v_id:= departments_seq.NEXTVAL;
   INSERT INTO departments(department_id, department_name,manager_id, location)
   values( v_id, v_name,NULL, v_location);
   DBMS_OUTPUT.PUT_LINE('Created department ' || v_id || ': ' || v_name || ' (' || v_location || ')');
END;
/
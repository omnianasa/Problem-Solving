DECLARE
  v_id    employees.employee_id%TYPE;
  v_phone employees.phone_number%TYPE;
  v_last  employees.last_name%TYPE;
BEGIN
  SELECT employee_id, phone_number INTO v_id, v_phone FROM phone_change;
  -- UPDATE … RETURNING last_name INTO v_last; then SQL%NOTFOUND
  UPDATE employees
  SET    phone_number = v_phone
  WHERE  employee_id = v_id;
  SELECT last_name INTO v_last FROM employees WHERE employee_id = v_id ;
 
  IF SQL%NOTFOUND THEN
    DBMS_OUTPUT.PUT_LINE('No employee ' || v_id);
END IF;
   DBMS_OUTPUT.PUT_LINE('Phone of ' || v_last || ' is now ' || v_phone);
 EXCEPTION 
   WHEN NO_DATA_FOUND THEN 
    DBMS_OUTPUT.PUT_LINE('No employee with id ' || v_id);
END;
/
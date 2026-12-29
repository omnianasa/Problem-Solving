DECLARE
  v_name     departments.department_name%TYPE;
  v_location departments.location%TYPE;
  v_region   VARCHAR2(10);
BEGIN
  SELECT department_name, location INTO v_name, v_location FROM departments WHERE department_id = 70;
  CASE v_location
    WHEN 'London'    THEN v_region := 'EMEA';
    WHEN 'Berlin'    THEN v_region := 'EMEA';
    WHEN 'Toronto'   THEN v_region := 'AMER';
    WHEN 'Austin'    THEN v_region := 'AMER';
    WHEN 'Singapore' THEN v_region := 'APAC';
    ELSE                  v_region := 'UNKNOWN';
  END CASE;
  DBMS_OUTPUT.PUT_LINE(v_name || ' (' || v_location || '): ' || v_region);
END;
/
DECLARE
  v_name raw_companies.typed_name%TYPE;
BEGIN
  SELECT typed_name INTO v_name FROM raw_companies WHERE company_id = 1;
  -- clean v_name, then print it in square brackets
   v_name := INITCAP(TRIM(v_name));
   v_name := REGEXP_REPLACE(v_name, ' {2,}', ' ') ;
   DBMS_OUTPUT.PUT_LINE('[' || v_name || ']');
  
END;
/
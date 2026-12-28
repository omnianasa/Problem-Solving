DECLARE
  v_year NUMBER(4);
BEGIN
  SELECT yr INTO v_year FROM year_input;
  -- leap year or not?
  IF (MOD(v_year, 4) = 0 AND MOD(v_year, 100) <> 0) OR MOD(v_year, 400) = 0 THEN
    DBMS_OUTPUT.PUT_LINE(v_year || ' is a leap year');
  ELSE 
    DBMS_OUTPUT.PUT_LINE(v_year || ' is not a leap year');
  END IF;
END;
/
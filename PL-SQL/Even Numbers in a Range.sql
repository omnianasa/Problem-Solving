DECLARE
  v_lo    NUMBER;
  v_hi    NUMBER;
  v_found PLS_INTEGER := 0;
BEGIN
  SELECT lo, hi INTO v_lo, v_hi FROM range_input;
  DBMS_OUTPUT.PUT('Even numbers from ' || v_lo || ' to ' || v_hi || ':');
  -- the numbers, or none
  FOR i IN v_lo .. v_hi LOOP
  IF MOD(i, 2) = 0 THEN
    DBMS_OUTPUT.PUT(' ' || i);
    v_found := v_found + 1;      -- only even i
  END IF;
END LOOP;
IF v_found = 0 THEN
    DBMS_OUTPUT.PUT(' none');
  END IF;
  
  DBMS_OUTPUT.NEW_LINE;
END;
/
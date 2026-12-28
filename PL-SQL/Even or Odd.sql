DECLARE
  v_n NUMBER;
BEGIN
  SELECT n INTO v_n FROM number_input;
  -- even or odd?
  IF MOD(v_n, 2) = 0 THEN
    DBMS_OUTPUT.PUT_LINE(v_n || ' is even');
  ELSE
    DBMS_OUTPUT.PUT_LINE(v_n || ' is odd');
  END IF;
END;
/
DECLARE
  v_start NUMBER;
  v_n     NUMBER;
  v_steps PLS_INTEGER := 0;
BEGIN
  SELECT n INTO v_start FROM collatz_input;
  v_n := v_start;
  -- apply the rule until v_n is 1
  LOOP
  EXIT WHEN v_n = 1;
  IF MOD(v_n, 2) = 0 THEN
    v_n := v_n / 2;
  ELSE
    v_n := 3 * v_n + 1;
  END IF;
  v_steps := v_steps + 1;
END LOOP;
  DBMS_OUTPUT.PUT_LINE(v_start || ' reaches 1 in ' || v_steps || ' steps');
END;
/
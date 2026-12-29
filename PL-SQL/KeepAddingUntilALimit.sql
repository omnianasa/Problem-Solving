DECLARE
  v_limit NUMBER;
  v_n     PLS_INTEGER := 0;
  v_sum   NUMBER := 0;
BEGIN
  SELECT lim INTO v_limit FROM limit_input;
  -- add 1, 2, 3, … until the sum passes the limit
  LOOP 
    v_n := v_n + 1;
    v_sum := v_sum + v_n;
    EXIT WHEN v_sum > v_limit;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('n = ' || v_n || ', sum = ' || v_sum);
END;
/
DECLARE
  v_target NUMBER;
  v_found  BOOLEAN := FALSE;
  v_i      PLS_INTEGER;
  v_j      PLS_INTEGER;
BEGIN
  SELECT target INTO v_target FROM pair_input;
  -- labelled nested loops
  <<rows>>
  FOR i IN 1 .. 9 LOOP
  FOR j IN i .. 9 LOOP
    IF i * j = v_target THEN
      v_found := TRUE;
      v_i := i;
      v_j := j;
      EXIT rows;                  -- leaves BOTH loops
    END IF;
  END LOOP;
  END LOOP rows;
 IF v_found THEN 
   DBMS_OUTPUT.PUT_LINE(v_target || ' = ' || v_i || ' x ' || v_j);
ELSE
  DBMS_OUTPUT.PUT_LINE('No pair for ' || v_target);
END IF;
  
END;
/
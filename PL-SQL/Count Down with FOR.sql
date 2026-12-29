DECLARE
  v_n NUMBER;
BEGIN
  SELECT n INTO v_n FROM countdown_input;
  -- count down, then Liftoff!
  FOR i IN REVERSE 1 .. v_n LOOP
  DBMS_OUTPUT.PUT_LINE(i);       -- v_n, v_n-1,.., 2, 1
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('Liftoff!');
END;
/
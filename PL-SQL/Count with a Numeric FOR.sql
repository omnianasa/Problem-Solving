DECLARE
  v_n NUMBER;
BEGIN
  SELECT n INTO v_n FROM n_input;
  FOR i IN 1 .. v_n LOOP
    DBMS_OUTPUT.PUT_LINE(i || ' squared is ' || i * i);
  END LOOP;
END;
/
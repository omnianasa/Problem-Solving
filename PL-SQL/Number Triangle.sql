DECLARE
  v_n NUMBER;
BEGIN
  SELECT n INTO v_n FROM triangle_input;
  -- row r holds 1 .. r
  FOR r IN 1 .. v_n LOOP
  FOR c IN 1 .. r LOOP          -- row r has r entries
    DBMS_OUTPUT.PUT(c || ' ');
  END LOOP;
  DBMS_OUTPUT.NEW_LINE;
  END LOOP;
END;
/
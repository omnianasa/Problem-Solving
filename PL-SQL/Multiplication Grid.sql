DECLARE
  v_n NUMBER;
BEGIN
  SELECT n INTO v_n FROM grid_input;
  -- one row per r, one cell per c
  FOR r IN 1 .. v_n LOOP              -- rows
  FOR c IN 1 .. v_n LOOP            -- columns of this row
    DBMS_OUTPUT.PUT(LPAD(r * c, 4));
  END LOOP;
  DBMS_OUTPUT.NEW_LINE;           -- end of the row
  END LOOP;
  
END;
/
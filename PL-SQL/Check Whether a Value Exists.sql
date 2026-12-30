DECLARE
  v_login   email_input.requested%TYPE;
  v_matches PLS_INTEGER;
BEGIN
  SELECT requested INTO v_login FROM email_input;
  SELECT COUNT(*)
  INTO   v_matches
  FROM   employees
  WHERE  UPPER(email) = UPPER(v_login);
 
  IF v_matches > 0 THEN
     DBMS_OUTPUT.PUT_LINE('Login ' || v_login || ' is taken' );
ELSE
   DBMS_OUTPUT.PUT_LINE('Login ' || v_login || ' is available' );
END IF;
END;
/
DECLARE
  v_email mailing_list.email%TYPE;
  v_at    PLS_INTEGER;
BEGIN
  SELECT email INTO v_email FROM mailing_list WHERE subscriber_id = 1;
  -- find the @, then print the user and the domain
  v_at := INSTR(v_email, '@');
  DBMS_OUTPUT.PUT_LINE('User: ' || SUBSTR(v_email, 0, v_at-1));
  DBMS_OUTPUT.PUT_LINE('Domain: ' || SUBSTR(v_email, v_at + 1));
END;
/
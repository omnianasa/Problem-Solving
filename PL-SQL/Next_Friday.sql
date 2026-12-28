DECLARE
  v_d DATE;
BEGIN
  SELECT d INTO v_d FROM calendar_input;
  -- next Friday; first Monday of the next month
  DBMS_OUTPUT.PUT_LINE('Next Friday: '|| NEXT_DAY(v_d, 'Friday'));
  DBMS_OUTPUT.PUT_LINE('First Monday of next month: '|| NEXT_DAY(LAST_DAY(v_d), 'Monday'));
END;
/
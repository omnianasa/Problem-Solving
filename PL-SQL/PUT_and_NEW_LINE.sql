BEGIN
  -- three PUT calls, then NEW_LINE
  
  -- then a line that says Done
  DBMS_OUTPUT.PUT('1-');
  DBMS_OUTPUT.PUT('2-');
  DBMS_OUTPUT.PUT('3');
  DBMS_OUTPUT.NEW_LINE;
  DBMS_OUTPUT.PUT_LINE('Done');

END;
/
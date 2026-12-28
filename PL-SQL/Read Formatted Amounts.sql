DECLARE
  v_text1 bank_import.amount_text%TYPE;
  v_text2 bank_import.amount_text%TYPE;
BEGIN
  SELECT amount_text INTO v_text1 FROM bank_import WHERE line_no = 1;
  SELECT amount_text INTO v_text2 FROM bank_import WHERE line_no = 2;
  -- convert both and print the total
  DBMS_OUTPUT.PUT_LINE('Total: ' || (TO_NUMBER(v_text1, '999,999.99') + TO_NUMBER(v_text2, '999,999.99')));
END;
/
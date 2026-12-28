DECLARE
  v_card   payment_cards.card_number%TYPE;
  v_digits VARCHAR2(30);
  v_masked VARCHAR (30);
BEGIN
  SELECT card_number INTO v_card FROM payment_cards WHERE card_id = 1;
  -- remove the spaces, keep the last four digits, mask the rest
  v_digits := REPLACE(v_card, ' ');
  v_masked := LPAD(SUBSTR(v_digits, -4), LENGTH(v_digits), '*');
  DBMS_OUTPUT.PUT_LINE('Card: '||v_masked);
   
END;
/
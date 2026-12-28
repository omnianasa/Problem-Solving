DECLARE
  v_text   card_payments.amount_text%TYPE;
  v_amount NUMBER(10,2);
BEGIN
  SELECT amount_text INTO v_text FROM card_payments WHERE payment_id = 1;
  v_amount := TO_NUMBER(TRIM(REPLACE(v_text, 'EUR')));
  DBMS_OUTPUT.PUT_LINE('Payment 1: ' || v_amount || ' net, ' || v_amount * 1.2 || ' with VAT');

END;
/
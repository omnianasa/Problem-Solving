DECLARE
  v_text  imported_orders.order_date%TYPE;
  v_date  DATE;
BEGIN
  SELECT order_date INTO v_text FROM imported_orders WHERE order_ref = 'A-17';
  -- convert v_text, then print the line
   v_date := TO_DATE(v_text, 'DD/MM/YYYY');
  DBMS_OUTPUT.PUT_LINE('Order A-17 placed on ' || v_date || ', ' || 
    (DATE '2026-07-31' - v_date) || ' days before month end');
END;
/
DECLARE
  v_total    orders.order_total%TYPE;
  v_country  customers.country%TYPE;
  v_shipping NUMBER(6,2);
BEGIN
  SELECT o.order_total, c.country
  INTO   v_total, v_country
  FROM   orders o
  JOIN   customers c ON c.customer_id = o.customer_id
  WHERE  o.order_id = 5003;
 
  IF v_country = 'GB' THEN
    IF v_total >= 100 THEN
      v_shipping := 0;
    ELSE
      v_shipping := 4.99;
    END IF;
  ELSIF v_country IN ('IE', 'DE', 'FR') THEN
    IF v_total >= 500 THEN
      v_shipping := 0;
    ELSE
      v_shipping := 9.99;
    END IF;
  ELSE
    v_shipping := 24.99;
  END IF;
 
  DBMS_OUTPUT.PUT_LINE('Order 5003 to ' || v_country || ': shipping ' || v_shipping);
END;
/
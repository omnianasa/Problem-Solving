DECLARE
  v_text us_shipments.ship_date%TYPE;
  v_date DATE;
BEGIN
  SELECT ship_date INTO v_text FROM us_shipments WHERE shipment_id = 1;
  v_date := TO_DATE(v_text, 'MM/DD/YYYY');
  DBMS_OUTPUT.PUT_LINE('Shipment 1 left on ' || TO_CHAR(v_date, 'DD-MON-YYYY'));
END;
/
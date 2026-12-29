DECLARE
  v_d    DATE;
  v_kind VARCHAR2(10);
BEGIN
  SELECT d INTO v_d FROM date_input;
  -- weekday or weekend?
 v_kind := CASE WHEN TO_CHAR(v_d, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN ('SAT', 'SUN')
               THEN 'weekend' ELSE 'weekday' END;
 DBMS_OUTPUT.PUT_LINE( TO_CHAR(v_d) || ' is a ' || TO_CHAR(v_d, 'fmDay', 'NLS_DATE_LANGUAGE=ENGLISH')  || ': '|| v_kind);
END;
/
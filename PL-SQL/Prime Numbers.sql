DECLARE
  v_n        NUMBER;
  v_is_prime BOOLEAN;
  v_count    PLS_INTEGER := 0;
BEGIN
  SELECT n INTO v_n FROM prime_input;
  DBMS_OUTPUT.PUT('Primes up to ' || v_n || ':');
  FOR k IN 2 .. v_n LOOP
    v_is_prime := TRUE;
    FOR d IN 2 .. TRUNC(SQRT(k)) LOOP
      IF MOD(k, d) = 0 THEN
        v_is_prime := FALSE;
        EXIT;
      END IF;
    END LOOP;
    IF v_is_prime THEN
      DBMS_OUTPUT.PUT(' ' || k);
      v_count := v_count + 1;
    END IF;
  END LOOP;
  IF v_count = 0 THEN
    DBMS_OUTPUT.PUT(' none');
  END IF;
  DBMS_OUTPUT.NEW_LINE;
END;
/
BEGIN
 DBMS_OUTPUT.PUT_LINE('Start of report');

 BEGIN
   DBMS_OUTPUT.PUT_LINE('Inside the inner block');
END;

 DBMS_OUTPUT.PUT_LINE('End of report');
 
END;
/
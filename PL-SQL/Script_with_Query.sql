SET SERVEROUTPUT ON 
SELECT department_name 
FROM departments
WHERE LOCATION = 'London'
ORDER BY department_id;

BEGIN 
DBMS_OUTPUT.PUT_LINE('Query finished');
end;
/
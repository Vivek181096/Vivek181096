DECLARE
	v_count NUMBER;
	v_dep_id NUMBER := 10;
BEGIN
	SELECT COUNT(*)
	INTO v_count
	FROM employees
	WHERE dep_id = v_dep_id;

	IF v_count >= 10 THEN
		RAISE_APPLICATION_ERROR(
			-20001,
			'Error: Department cannot have more than 10 employees'
		);
	ELSE
		INSERT INTO employees (emp_id, emp_name, dep_id)
		VALUES (101, 'John', v_dep_id);

		DBMS_OUTPUT.PUT_LINE('Employee inserted successfully');
	END IF;

EXCEPTION
	WHEN OTHERS THEN
		DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

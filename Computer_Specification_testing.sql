-- valid 
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer_specification(
        p_computer_id               => NULL,
        p_ram_size                  => '  16 GB DDR4  ',
        p_processor                 => '  Intel Core i5-12400  ',
        p_storage_size              => '  512 GB SSD  ',
        p_computer_specification_id => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Specification ID: ' || v_id);
END;
/
 
 -- sarii FK or field NULL ka sth
 DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer_specification(
        p_computer_specification_id => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Specification ID: ' || v_id);
END;
/

-- 
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer_specification(
        p_computer_id               => 2,
        p_ram_size                  => '8 GB DDR4',
        p_processor                 => 'Intel Core i5-6300U',
        p_storage_size              => '256 GB SSD',
        p_computer_specification_id => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Specification ID: ' || v_id);
END;
/
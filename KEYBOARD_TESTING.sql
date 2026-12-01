-- validate query:
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_keyboard(
        p_brand          => '  Logitech  ',
        p_connector_type => '  USB  ',
        p_status_id      => NULL,
        p_computer_id    => NULL,
        p_keyboard_id    => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Keyboard ID: ' || v_id);
END;
/
-- only keyboard_id ka sth:
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_keyboard(
        p_keyboard_id => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Keyboard ID: ' || v_id);
END;
/
 -- FK ko same id Assign ka sth:
 DECLARE
    v_id NUMBER;
BEGIN
    sp_add_keyboard(
        p_brand          => 'Dell',
        p_connector_type => 'Wireless',
        p_status_id      => 1,
        p_computer_id    => 1,
        p_keyboard_id    => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Keyboard ID: ' || v_id);
END;
/
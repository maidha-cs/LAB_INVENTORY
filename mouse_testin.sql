-- valid query:
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_mouse(
        p_brand          => '  Logitech  ',
        p_connector_type => '  Wireless  ',
        p_status_id      => NULL,
        p_computer_id    => NULL,
        p_mouse_id       => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Mouse ID: ' || v_id);
END;
/

-- all field Null ka sth:
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_mouse(
        p_mouse_id => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Mouse ID: ' || v_id);
END;
/
-- FK Assign ka sth:
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_mouse(
        p_brand          => 'Dell',
        p_connector_type => 'USB',
        p_status_id      => 1,
        p_computer_id    => 1,
        p_mouse_id       => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Mouse ID: ' || v_id);
END;
/

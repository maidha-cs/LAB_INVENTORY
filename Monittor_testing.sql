-- Valid CHeckinh
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_monitor(
        p_model       => '  Dell P2422H  ',
        p_screen_size => '  24 inch  ',
        p_status_id   => NULL,
        p_computer_id => NULL,
        p_monitor_id  => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Monitor ID: ' || v_id);
END;
/
--
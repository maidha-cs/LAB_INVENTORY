-- Valid check
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer(
        p_computer_name     => '  LAB1-PC-01  ',
        p_ip_address        => '  192.168.10.11  ',
        p_serial_number     => '  SN-COMP-001  ',
        p_installation_date => SYSDATE,
        p_location_id       => NULL,
        p_status_id         => 1,
        p_stock_batch_id    => NULL,
        p_computer_id       => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Computer ID: ' || v_id);
END;
/

-- yanhaa Agar FK null ho tu run hoga
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer(
        p_computer_name => 'LAB1-PC-02',
        p_ip_address    => '192.168.10.12',
        p_serial_number => 'SN-COMP-002',
        p_computer_id   => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Computer ID: ' || v_id);
END;
/
-- Agar computer_name null hai tu error ajyaa gaa  
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer(
        p_computer_name => NULL,
        p_ip_address    => '192.168.10.13',
        p_serial_number => 'SN-COMP-003',
        p_computer_id   => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Computer ID: ' || v_id);
END;
/
-- Agaar ip_addsress or seial_num null haii tu error a jyaa ga
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_computer(
        p_computer_name => 'LAB1-PC-04',
        p_ip_address    => NULL,
        p_serial_number => 'SN-COMP-004',
        p_computer_id   => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Computer ID: ' || v_id);
END;
/
-- Agaar FK Or Screen Size Null haii tu bbhii chala gaa
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_monitor(
        p_model      => 'HP EliteDisplay E243',
        p_monitor_id => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Monitor ID: ' || v_id);
END;
/

-- Agaar FK ko same id daein tu bhii chalaa gaa
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_monitor(
        p_model       => 'Lenovo ThinkVision',
        p_screen_size => '22 inch',
        p_status_id   => 1,
        p_computer_id => 1,
        p_monitor_id  => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Monitor ID: ' || v_id);
END;
/
--  Agaar Model Null hai tu erroe ayaa gaa
DECLARE
    v_id NUMBER;
BEGIN
    sp_add_monitor(
        p_model       => NULL,
        p_screen_size => '24 inch',
        p_monitor_id  => v_id
    );
    DBMS_OUTPUT.PUT_LINE('Inserted Monitor ID: ' || v_id);
END;
/
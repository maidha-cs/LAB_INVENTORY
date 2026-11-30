CREATE TABLE computer (
    computer_id       NUMBER PRIMARY KEY,
    computer_name     VARCHAR2(50) NOT NULL,
    ip_address        VARCHAR2(50) UNIQUE NOT NULL, 
    serial_number     VARCHAR2(50) UNIQUE NOT NULL,
    installation_date DATE DEFAULT SYSDATE,
    location_id       NUMBER REFERENCES location (location_id),
    status_id         NUMBER REFERENCES status (status_id),
    stock_batch_id    NUMBER REFERENCES stock_batch (stock_batch_id)
);
CREATE SEQUENCE seq_computer_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
--procedure
CREATE OR REPLACE PROCEDURE sp_add_computer (
    p_computer_name      IN  VARCHAR2,
    p_ip_address         IN  VARCHAR2,
    p_serial_number      IN  VARCHAR2,
    p_installation_date  IN  DATE     DEFAULT NULL,
    p_location_id        IN  NUMBER   DEFAULT NULL,
    p_status_id          IN  NUMBER   DEFAULT NULL,
    p_stock_batch_id     IN  NUMBER   DEFAULT NULL,
    p_computer_id        OUT NUMBER
) AS
    v_computer_name VARCHAR2(50);
    v_ip_address    VARCHAR2(50);
    v_serial_number VARCHAR2(50);
BEGIN
    IF p_computer_name IS NULL THEN
        RAISE_APPLICATION_ERROR(-20050, 'Computer name cannot be empty.');
    END IF;

    IF p_ip_address IS NULL THEN
        RAISE_APPLICATION_ERROR(-20051, 'IP address cannot be empty.');
    END IF;

    IF p_serial_number IS NULL THEN
        RAISE_APPLICATION_ERROR(-20052, 'Serial number cannot be empty.');
    END IF;

    v_computer_name := TRIM(p_computer_name);
    v_ip_address    := TRIM(p_ip_address);
    v_serial_number := TRIM(p_serial_number);

    INSERT INTO COMPUTER (
        COMPUTER_ID,
        COMPUTER_NAME,
        IP_ADDRESS,
        SERIAL_NUMBER,
        INSTALLATION_DATE,
        LOCATION_ID,
        STATUS_ID,
        STOCK_BATCH_ID
    ) VALUES (
        seq_computer_id.NEXTVAL,
        v_computer_name,
        v_ip_address,
        v_serial_number,
        p_installation_date,
        p_location_id,
        p_status_id,
        p_stock_batch_id
    )
    RETURNING COMPUTER_ID INTO p_computer_id;
END sp_add_computer;
/
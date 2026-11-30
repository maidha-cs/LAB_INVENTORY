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
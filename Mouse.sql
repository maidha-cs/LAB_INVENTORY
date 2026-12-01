CREATE TABLE mouse (
    mouse_id       NUMBER PRIMARY KEY,
    brand          VARCHAR2(100),
    connector_type VARCHAR2(30),
    status_id      NUMBER REFERENCES status (status_id),
    ALTER TABLE MOUSE ADD computer_id NUMBER REFERENCES computer(computer_id);
);

CREATE SEQUENCE seq_mouse_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
-- procedure create ho gyaa
CREATE OR REPLACE PROCEDURE sp_add_mouse (
    p_brand          IN  VARCHAR2 DEFAULT NULL,
    p_connector_type IN  VARCHAR2 DEFAULT NULL,
    p_status_id      IN  NUMBER   DEFAULT NULL,
    p_computer_id    IN  NUMBER   DEFAULT NULL,
    p_mouse_id       OUT NUMBER
) AS
    v_brand          VARCHAR2(100);
    v_connector_type VARCHAR2(30);
BEGIN
    v_brand          := TRIM(p_brand);
    v_connector_type := TRIM(p_connector_type);

    INSERT INTO MOUSE (
        MOUSE_ID,
        BRAND,
        CONNECTOR_TYPE,
        STATUS_ID,
        COMPUTER_ID
    ) VALUES (
        seq_mouse_id.NEXTVAL,
        v_brand,
        v_connector_type,
        p_status_id,
        p_computer_id
    )
    RETURNING MOUSE_ID INTO p_mouse_id;
END sp_add_mouse;
/

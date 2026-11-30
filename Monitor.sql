CREATE TABLE monitor (
    monitor_id     NUMBER PRIMARY KEY,
    model          VARCHAR2(100) NOT NULL,
    screen_size    VARCHAR2(50), 
    status_id      NUMBER REFERENCES status (status_id),
    computer_id    NUMBER REFERENCES computer (computer_id)
);

CREATE SEQUENCE seq_monitor_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

--procudure
CREATE OR REPLACE PROCEDURE sp_add_monitor (
    p_model       IN  VARCHAR2,
    p_screen_size IN  VARCHAR2 DEFAULT NULL,
    p_status_id   IN  NUMBER   DEFAULT NULL,
    p_computer_id IN  NUMBER   DEFAULT NULL,
    p_monitor_id  OUT NUMBER
) AS
    v_model       VARCHAR2(100);
    v_screen_size VARCHAR2(50);
BEGIN
    IF p_model IS NULL THEN
        RAISE_APPLICATION_ERROR(-20050, 'Monitor model cannot be empty.');
    END IF;

    v_model       := TRIM(p_model);
    v_screen_size := TRIM(p_screen_size);

    INSERT INTO MONITOR (
        MONITOR_ID,
        MODEL,
        SCREEN_SIZE,
        STATUS_ID,
        COMPUTER_ID
    ) VALUES (
        seq_monitor_id.NEXTVAL,
        v_model,
        v_screen_size,
        p_status_id,
        p_computer_id
    )
    RETURNING MONITOR_ID INTO p_monitor_id;
END sp_add_monitor;
/
CREATE TABLE status (
    status_id   NUMBER PRIMARY KEY,
    status_name VARCHAR2(30) NOT NULL UNIQUE,
    description VARCHAR2(100)
);
INSERT ALL 
    INTO status (status_id, status_name) VALUES (1, 'Working')
    INTO status (status_id, status_name) VALUES (2, 'Under Repair')


    CREATE SEQUENCE seq_status_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
--- pahlaa sa data insert thaa us liyaa drop kiya seq id 
    DROP SEQUENCE seq_status_id;
-- aab yanhaa seq 3 sa start huwaa haii 
CREATE SEQUENCE seq_status_id
    START WITH 3
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
    -- procedure 
    CREATE OR REPLACE PROCEDURE sp_add_status (
    p_status_name IN  VARCHAR2,
    p_description IN  VARCHAR2 DEFAULT NULL,
    p_status_id   OUT NUMBER
) AS
    v_status_name VARCHAR2(100);
    v_dup_count   NUMBER;
BEGIN
    -- 1. Status name trim fi validate gochuu
    v_status_name := TRIM(p_status_name);
    IF v_status_name IS NULL THEN
        RAISE_APPLICATION_ERROR(-20050, 'Status name cannot be empty.');
    END IF;

    -- 2. Duplicate status checking (case-insensitive)
    SELECT COUNT(*)
    INTO v_dup_count
    FROM STATUS
    WHERE UPPER(TRIM(STATUS_NAME)) = UPPER(v_status_name);

    IF v_dup_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20051, 'Status already exists.');
    END IF;

    -- 3. Row insert gochuu fi sequence irraa ID auto-generate gochuu
    INSERT INTO STATUS (
        STATUS_ID,
        STATUS_NAME,
        DESCRIPTION
    ) VALUES (
        seq_status_id.NEXTVAL,
        v_status_name,
        TRIM(p_description)
    )
    RETURNING STATUS_ID INTO p_status_id;
END sp_add_status;
/
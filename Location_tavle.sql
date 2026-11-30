CREATE TABLE LOCATION(
    LOCATION_ID   NUMBER PRIMARY KEY,
    LOCATION_NAME VARCHAR2 (100),
    LOCATION_TYPE VARCHAR2 (90),
    BUILDING VARCHAR2 (40),
    FLOOR VARCHAR2 (50)
    );
CREATE SEQUENCE seq_location_id START WITH 1 INCREMENT BY 1 ;
-- PROCEDURE
CREATE OR REPLACE PROCEDURE sp_insert_location (
    p_location_name IN  VARCHAR2,
    p_location_type IN  VARCHAR2 DEFAULT NULL,
    p_building      IN  VARCHAR2 DEFAULT NULL,
    p_floor         IN  VARCHAR2 DEFAULT NULL,
    p_location_id   OUT NUMBER
) AS
BEGIN
    SELECT LOCATION_ID
    INTO p_location_id
    FROM LOCATION
    WHERE UPPER(TRIM(LOCATION_NAME)) = UPPER(TRIM(p_location_name))
      AND ROWNUM = 1;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        INSERT INTO LOCATION (
            LOCATION_ID,
            LOCATION_NAME,
            LOCATION_TYPE,
            BUILDING,
            FLOOR
        ) VALUES (
            seq_location_id.NEXTVAL,
            TRIM(p_location_name),
            p_location_type,
            p_building,
            p_floor
        )
        RETURNING LOCATION_ID INTO p_location_id;
END sp_insert_location;
/
--- INSERT DATA
BEGIN
    INSERT INTO LOCATION (LOCATION_ID, LOCATION_NAME, LOCATION_TYPE, BUILDING, FLOOR)
    VALUES (seq_location_id.NEXTVAL, 'Lab A', 'Lab', 'Block A', '1st');

    INSERT INTO LOCATION (LOCATION_ID, LOCATION_NAME, LOCATION_TYPE, BUILDING, FLOOR)
    VALUES (seq_location_id.NEXTVAL, 'Lab B', 'Lab', 'Block A', '2nd');
END;
/ 

-- procedure 
CREATE OR REPLACE PROCEDURE sp_add_location (
    p_location_name IN  VARCHAR2,
    p_description   IN  VARCHAR2 DEFAULT NULL,
    p_location_id   OUT NUMBER
) AS
    v_location_name VARCHAR2(150);
    v_description   VARCHAR2(300);
    v_dup_count     NUMBER;
BEGIN
    -- 1. Location name ko trim aur validate karein
    v_location_name := TRIM(p_location_name);
    IF v_location_name IS NULL THEN
        RAISE_APPLICATION_ERROR(-20030, 'Location name cannot be empty.');
    END IF;

    -- 2. Duplicate location name check (case-insensitive)
    SELECT COUNT(*)
    INTO v_dup_count
    FROM LOCATION
    WHERE UPPER(TRIM(LOCATION_NAME)) = UPPER(v_location_name);

    IF v_dup_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20031, 'Location already exists.');
    END IF;

    -- 3. Optional description ko trim karein
    v_description := TRIM(p_description);

    -- 4. Row insert karein aur nayi LOCATION_ID wapas lein
    INSERT INTO LOCATION (
        LOCATION_ID,
        LOCATION_NAME,
        DESCRIPTION
    ) VALUES (
        seq_location_id.NEXTVAL,
        v_location_name,
        v_description
    )
    RETURNING LOCATION_ID INTO p_location_id;
END sp_add_location;
/
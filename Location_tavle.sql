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
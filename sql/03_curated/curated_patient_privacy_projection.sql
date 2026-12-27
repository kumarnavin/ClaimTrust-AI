-- Illustrative Silver projection. Explicitly select approved fields; avoid SELECT *.
-- Align the projection to the approved data contract and privacy classification.
CREATE OR REPLACE VIEW CURATED.V_PATIENTS_MINIMIZED AS
SELECT ID, BIRTHDATE, GENDER, RACE, ETHNICITY
FROM RAW.PATIENTS;
-- Direct identifiers such as SSN, passport, driver's license, and full address
-- are intentionally excluded from this example projection.

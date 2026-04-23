

-- Step 1 upload csv files

-- Step 2 VERIFY STRUCTURE

SELECT * FROM HouseMembersElected_clean hmec ;
SELECT * FROM HousePartyRepresentationLeading_clean hprlc;

SELECT * FROM HouseMembersElected_clean hmec LIMIT 5;
SELECT * FROM HousePartyRepresentationLeading_clean hprlc  LIMIT 5; 

-- Step 3 — Build CLEAN tables
-- Final election table


DROP TABLE IF EXISTS election_results;

CEATRE TABLE election_results AS
SELECT
    DivisionID AS division_id,
    DivisionNm AS division_name,
    StateAb AS state,
    CandidateID AS candidate_id,
    GivenNm || ' ' || Surname AS candidate_name,
    PartyNm AS party_name,
    PartyAb AS party_abbr
FROM HouseMembersElected_clean;


-- Now check the cols names and validate the results
 
PRAGMA table_info(HousePartyRepresentationLeading_clean);

SELECT * FROM election_results LIMIT 5;

-- Create clean version the above >> all in one 
--DROP TABLE IF EXISTS party_summary_clean;
--SELECT * FROM HousePartyRepresentationLeading_clean hprlc  LIMIT 5;


DROP TABLE IF EXISTS party_summary_clean;

-- create the cleaned party table


CREATE TABLE party_summary_clean AS
SELECT
    Party AS party_name,
    NSW,
    VIC,
    QLD,
    WA,
    SA,
    TAS,
    ACT,
    NT,
    National AS seats_won,
    LastElection AS last_election
FROM HousePartyRepresentationLeading_clean;

-- LETS CHECK AND TEST THE ABOVE 

SELECT * FROM party_summary_clean LIMIT 5;

SELECT * FROM election_results limit 5;


-- Final validation query


SELECT 
    e.party_name,
    COUNT(*) AS seats_from_results,
    p.seats_won
FROM election_results e
LEFT JOIN party_summary_clean p
ON e.party_name = p.party_name
GROUP BY e.party_name, p.seats_won
ORDER BY seats_from_results DESC;

-- Create Views

DROP VIEW IF EXISTS vw_election_results;

CREATE VIEW vw_election_results AS
SELECT
    DivisionID AS division_id,
    DivisionNm AS division_name,
    StateAb AS state,
    CandidateID AS candidate_id,
    GivenNm || ' ' || Surname AS candidate_name,
    PartyNm AS party_name,
    PartyAb AS party_abbr
FROM HouseMembersElected_clean;

SELECT * FROM vw_election_results limit 5;

-- now create the  party summary view 

DROP VIEW IF EXISTS vw_party_summary;

CREATE VIEW vw_party_summary AS
SELECT
    Party AS party_name,
    NSW,
    VIC,
    QLD,
    WA,
    SA,
    TAS,
    ACT,
    NT,
    National AS seats_won,
    LastElection AS last_election
FROM HousePartyRepresentationLeading_clean;

SELECT * FROM vw_party_summary limit 5;

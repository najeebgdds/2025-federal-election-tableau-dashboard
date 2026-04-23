
-- Push complex calculations like dominance logic into SQL 
-- to simplify the BI layer and improve performance.

DROP TABLE IF EXISTS dominant_party_state;

CREATE TABLE dominant_party_state AS
SELECT state, party_name, seats
FROM (
    SELECT 
        state,
        party_name,
        COUNT(*) AS seats,
        ROW_NUMBER() OVER (PARTITION BY state ORDER BY COUNT(*) DESC) AS rn
    FROM election_results
    GROUP BY state, party_name
)
WHERE rn = 1;

SELECT * FROM dominant_party_state limit 7;
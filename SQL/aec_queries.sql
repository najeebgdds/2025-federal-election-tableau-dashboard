

-- QUERIES

-- ***************    LEVEL 1 — EASY (foundation) ***********************
-- Goal: understand data

-- 1. Total seats

SELECT COUNT(*) AS total_seats FROM election_results;

-- 2. Distinct Parties

SELECT DISTINCT party_name FROM election_results;

-- 3. Seats per party (core query)

SELECT party_name,
	   COUNT(*) AS total_seats
	   FROM election_results
	   GROUP BY party_name
	   ORDER BY party_name; -- ORDER BY party_name DESC;

-- 4. Seats per state

SELECT state,
       COUNT(*) AS seats
       FROM election_results
GROUP BY state
ORDER BY seats DESC;

-- ********************** LEVEL 2  MODERATE ********************************
-- Goal: Combine Dimensions

-- 5. Seats by party & state

SELECT state,
       party_name,
	   COUNT(*) AS seats
	   FROM election_results
GROUP BY state, party_name 
ORDER BY state, seats DESC;

-- 6. Party presence  OR number of states

SELECT party_name,
	   COUNT(DISTINCT state) AS states_contested
	   FROM election_resultS
GROUP BY party_name
ORDER BY states_contested DESC;	   

-- 7. Top parties only by filtering

SELECT party_name,
       COUNT(*) AS seats
       FROM election_results
       GROUP BY party_name
       HAVING COUNT(*)> 5
       ORDER BY seats DESC;

-- ***********************  LEVEL 3  DIFFICULT   ***************************

-- Goal: Deeper insights

-- 8. Majority threshold check

SELECT 
       party_name,
       COUNT(*) AS seats,
       CASE
       	   WHEN COUNT(*) >= 76 THEN 'Majority' 
       	   ELSE 'No majority'
       END AS majority_status
FROM election_results
GROUP BY party_name
ORDER BY seats DESC;

-- 9. Seat share %
SELECT 
    party_name,
    COUNT(*) AS seats,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM election_results), 1) AS seat_percentage
FROM election_results
GROUP BY party_name
ORDER BY seat_percentage DESC;
       
-- 10. Compare with last election

SELECT 
    p.party_name,
    p.seats_won,
    p.last_election,
    (p.seats_won - p.last_election) AS change_in_seats
FROM party_summary_clean p
ORDER BY change_in_seats DESC;

-- ************************ LEVEL 4 HARD **************************
-- window functions 
-- Rank partie by seats

SELECT 
    party_name,
    COUNT(*) AS seats,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS rank
FROM election_results
GROUP BY party_name;

-- 12. Dominant party per state

SELECT *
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


-- 13. Running total

SELECT 
    party_name,
    COUNT(*) AS seats,
    SUM(COUNT(*)) OVER (ORDER BY COUNT(*) DESC) AS cumulative_seats
FROM election_results
GROUP BY party_name;



-- *************************** LEVEL 5 — COMPLEX ****************

-- 14. Validation + discrepancy

SELECT 
    e.party_name,
    COUNT(*) AS seats_from_results,
    MAX(p.seats_won) AS seats_from_summary,
    COUNT(*) - MAX(p.seats_won) AS difference
FROM election_results e
LEFT JOIN party_summary_clean p
ON e.party_name = p.party_name
GROUP BY e.party_name
ORDER BY seats_from_results DESC;

-- 15. State-level dominance strength
SELECT 
    state,
    party_name,
    COUNT(*) AS seats,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY state), 2) AS dominance_pct
FROM election_results
GROUP BY state, party_name
ORDER BY state, dominance_pct DESC;
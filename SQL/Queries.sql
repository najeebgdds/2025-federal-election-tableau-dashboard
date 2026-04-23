
-- Queries

-- (1) Labour winners

SELECT * FROM election_results
where party_name = 'Australian Labor Party';

-- Only VIC candidates

SELECT * FROM election_results
where party_name = 'Australian Labor Party' and state = 'VIC';

-- Step 2: Labor wins by state

SELECT state,
		count(*) AS labor_wins
FROM election_results
WHERE party_name = 'Australian Labor Party'
GROUP BY state 
ORDER BY labor_wins DESC;


-- Labour candidates list

SELECT
    division_id,
    division_name,
    state,
    candidate_name,
    party_abbr
FROM election_results
WHERE party_name = 'Australian Labor Party'
ORDER BY state, division_name;
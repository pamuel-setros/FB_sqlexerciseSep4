-- Saquon Barkley 2024 Rushing Stats
--Need to fix Carries and Runs over 20 yards
SELECT
	SUM(rushing_yards) AS YDS,
	SUM(fumble) AS FUM,
	SUM(fumble_lost) AS LST,
	MAX(rushing_yards) AS LNG,
	SUM(CASE WHEN rushing_yards > 20 THEN 1 ELSE 0 END) AS Runs_Over_20_Yards,
	SUM(first_down_rush) AS FD,
	SUM(rush_touchdown) AS TD,
	COUNT(rush_attempt) AS CAR
FROM eagles_plays
WHERE rusher_player_name LIKE '%Barkley%' and season_type = 'REG';
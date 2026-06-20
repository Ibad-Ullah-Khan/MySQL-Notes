/* REPLACE:
			Replace a specifc character with a new character
	TASK:
		Remove dashes(-)from phone number*/

SELECT
'123-456-789' AS phone,
REPLACE('123-456-789','-','') AS clean_phone

-- 2nd Use:
			--Replace file extense from txt to csv
SELECT
'report.txt' AS txt_file,
REPLACE('report.txt','.txt','.csv') AS csv_file
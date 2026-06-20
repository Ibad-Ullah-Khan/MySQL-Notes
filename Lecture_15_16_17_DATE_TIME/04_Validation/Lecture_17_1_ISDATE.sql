/* ISDATE:
		Check if a value is a date.
		Returns 1 if the string value is valid date
		Returns 0 if the string value is not a valid date*/

SELECT 
ISDATE('123') checkDate1,
ISDATE('2025-08-20') checkDate2,
ISDATE('20-08-2025') checkDate3,
ISDATE('2025') checkDate4,
ISDATE('08') checkDate5
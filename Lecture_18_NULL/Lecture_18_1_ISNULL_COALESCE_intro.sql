/* WHAT is NULL?
NULL means nothing, unknown!
NULL is not equal to anything!
NULL is not zero
NULL is not empty string
NULL is not blank space


ISNULL()
Replaces 'NULL' with a specified value
Syntax:
		ISNULL(Value, Repalcement_value)


COALESCE ( )
Returns the first non-null value from a list
Syntax:
		COALESCE(value1,value2,....)



ISNULL			vs.				COALESCE
ISNULL						COALESCE
Limited to two values		Unlimited
Fast						Slow
SQL Server → ISNULL			Available in All Databases
Oracle → NVL
MySQL -> IFNULL
*/
/* 
 In SQL you are allowed to include only one clustered index
 A table can have only ONE clustered index
 Because Clustered index decides the physical order of data
 Data can be sorted in only one way physically

Example:
Sorted by ID ❌
Sorted by Name ❌
It cannot be sorted by both at the same time
But
You can create as many non cluster index as you wants 


-> A primary key automatically creates a clustered index by defalut
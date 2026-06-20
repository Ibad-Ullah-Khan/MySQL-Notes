/* 
Cluster:
		data is physically stored in sorted order based on a key (clustered index)

B-TREE (BALANCE TREE):
		Hierarchical structure storing data at leaves, to help quickly locate data.

INDEX PAGE:
		It stores key values (Pointers) to another page.
		It doesn't store the actual rows.

-> In the screenshot, (1:100), 1 is file id and 100 is page id
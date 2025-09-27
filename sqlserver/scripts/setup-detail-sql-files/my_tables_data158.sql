INSERT INTO [pairnum] ([PAIRNUM], [PAIRNAM], [DESCR], [COMMENT], [CNT], [PCT]) VALUES (1, N'DEMARKER  ', N'pointer from de-marker to its head (article/derelativized pronoun/contrastant)  ', N'DE marker pointer.
This pointer is used by constructions 110,111,112,113,114 with cnsttyp=D. It was extracted from the former gnt.somegrp 6Jun12 by the following sql:
SELECT 001 as pairnum,gntnum as depwdnum,somegrp as hdwdnum FROM gnt WHERE somegrp>0 AND gntnum<>somegrp INTO dbf dephdpairs
It was the first pairnum loaded into the new dephdpair.dbf, on that date.
The markers are DE or MEN or the non-concordant genitive word immediately after the substantival article.
Note that the DE marker pointer identifies internal relations in the construction (from the marker to the marked head). It is not actually used by the program that generates the construction groups in cnstpart5.dbf.


', 344, 49);

INSERT INTO [pairnum] ([PAIRNUM], [PAIRNAM], [DESCR], [COMMENT], [CNT], [PCT]) VALUES (2, N'MENGRP    ', N'pointer from the members of the mengrp to the MEN marker                        ', N'I added depnam=MENGRP (pairnum=2) to dephdpairs 6Jun12
SELECT 002 as hdptrnum,gntnum as depwdnum,mengrp as hdwdnum FROM gnt WHERE mengrp>0 INTO dbf tempdbf1
SELECT dephdpairs
APPEND FROM tempdbf1
', 360, 51);

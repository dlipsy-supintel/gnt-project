INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'P', N'primary parent unconditional UK (prime key)                                     ', N'I', N'P', N'N', N'V', 1, 210, 7, N'Prime key (colnam.vvtype=P) means that the column is the first UK of its table (primary key in the master. fcolnam.filuk=P) and that it is ukcolnam.uknum=1 in that table with compord=0 and that the colnam is FK in one or more child files (where fcolnam.vvtype=p). It is unconditional (empty(uk.ukwhere). All unique keys and parent keys (vvtype=PSTQUO) contain all possible GC system values in the one valid value table.

About half of the tables have prime keys.
Normaly the prime key may not have emptyval, but on 8 tables, blank is a valid value.
The prime key is always a primary key (uknum=1) and less than 27 bytes and the basic key on the table.

A tricky aspect of the prime key is that it may be a prime key on its own master table
	but a secondary key on some other table.
In this sense a column may be a prime key and a secondary key and a non-key, all on different tables.

SELECT u.uknum,c.vvtype,COUNT(*),MIN(u.filnam+u.colnam),MAX(u.filnam+u.colnam) FROM colnam c,ukcolnam u,uk uu WHERE u.filnam=uu.filnam AND u.uknum=uu.uknum AND EMPTY(uu.ukwhere) AND compord=0 AND c.colnam=u.colnam GROUP BY u.uknum,c.vvtype
This misunderstanding is cleared up when vvtype is taken from fcolnam instead of colnam
SELECT u.uknum,c.vvtype,COUNT(*),MIN(u.filnam+u.colnam),MAX(u.filnam+u.colnam) FROM fcolnam c,ukcolnam u,uk uu WHERE u.filnam=uu.filnam AND u.uknum=uu.uknum AND EMPTY(uu.ukwhere) AND compord=0 AND c.colnam=u.colnam AND c.filnam=u.filnam GROUP BY u.uknum,c.vvtype




');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'S', N'secondary parent unconditional UK                                               ', N'I', N'P', N'N', N'V', 2, 43, 1, N'vvtype=S
A single key is defined as an unconditional 1-column UK of its table (fcolnam.filuk=U) that is secondary (uknum>1), not primary (ukcolnam.filuk=U), and has child rows of the same name in one or more child rows (fcolnam.vvtype=s).
It is exactly like a prime key (vvtype=P) except that the UK number is greater than one (uk.uk1uk>1.)


The single key is always a secondary UK (fcolnam.uktyp=U), but not all secondary UK are single keys;
	secondary UK''s can also be reusable, 1-table or even child prime or secondary.
	SELECT filuk,MIN(filnam+colnam),MAX(filnam+colnam),count(*) FROM fcolnam WHERE vvtype=''S'' GROUP BY filuk
	SELECT vvtype,count(*) FROM fcolnam WHERE filuk=''U'' GROUP BY vvtype

The single key contrasts with the prime key (vvtype=P) in that it is secondary.
The single key also contrasts with subset parent (vvtype=T) which is conditional (not empty(uk.ukwhere)).
The single key also contrasts with the multi-column UK of children.
The single key also contrasts with the unique key with no child key (vvtype=U) which lacks a same name child.
The single key also contrasts with the alias parent (acoltype=A/B), which has a different column name from the child, and is either prime or subset.
	(Prime keys can be alias parents, but single keys may not be alias parents.)
Although the single key is in fact the only parent (single parent) of the child FK of the same-name columns in other child tables,
	that is not why it is called a single key,
	(prime and subset and even unkeyed source are the also only parent keys of their same-named columns in their child tables
	and so the only-parent criterion is not unique to single keys.)
The reason the single key is called a single key is parallelism with prime key.
Just as the prime key is a parent PK (primary key), 
	so the single key is a parent UK (unique key).
So prime and single keys parellel as unconditional parent subsets of primary and unique keys (PK and UK).

Although the vvtype terminology is extensive and detailed and critical for system development, it is for system programmers, not particularly for GNTGC Greek students.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'secondary parent subset UK, conditional                                         ', N'I', N'P', N'N', N'V', 3, 3, 0, N'The subset/conditional alias parent key has filuk=S (UK of a conditional subset) and ukwhere>'' ''
	but unlike other filuk=S it has acoltype=A and so is the parent source of a conditional alias FK like subgntnum2

 is exactly like the single key except that it is conditional (not empty(ukwhere)), only being valid for a subset.
The only colnam that are classified with vvtype=T are gnt.gntnum2 and cfcc.
It is the most dubious ');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'Q', N'valid value nonunique parent key, self interpreting                             ', N'I', N'S', N'N', N' ', 4, 64, 2, N'colnam with vvtype=Q occur in more than one table and are not UK but do pick one of the tables as the valid value source (where all the rest of the values in the child files must occur) as a sort of valid value parent table.
Often the colnam must not be empty in the valid value source file. 
If it may be, generally either empty is a significant value
	or the value is nonempty for the relevant subset of the rows.
This valid value column is called implicit (rather than explicit) because the antual valid value parent with the column as a 1-column parent table is implicit.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'U', N'1-table unconditional UK with no same-name children                             ', N'I', N'N', N'N', N'V', 5, 203, 7, N'columns with vvtype=U only occur in one table and are have unique values per row.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'O', N'1-table (non-UK) self interpreting                                              ', N'I', N'N', N'N', N' ', 7, 336, 11, N'columns with vvtype=O only occur in one table and are do not have unique values per row.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'N', N'logical code whose true value=1st letter of column name                         ', N'I', N'N', N'N', N' ', 8, 61, 2, N'vvtype=N is historic and should be replaced y vvtype=L

columns with vvtype=N are 1-byte character codes (like vvtype=C) that have as valid values only the first letter of the colnam or blank.
The meaning of the code is interpreted by the colnam itself.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'L', N'logical T/F column type                                                         ', N'I', N'N', N'N', N' ', 9, 50, 2, N'vvtype is a separate type because it the colnam may occur on more than one file (like vvtype=N, which sould be replaced by vvtype=L.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'R', N'reusable character (values in different files not coordinated)                  ', N'I', N'N', N'N', N' ', 10, 746, 25, N'Reusable columns (colnam.vvtype=R) occure in more than one table but not as a foreign key and with no coordinated value and no valid value source/parent.
Columns in fcolnam (by vvtype) are either reusable (25%) or valid value (75% of fcolnam). 
All valid value columns have a single valid value source/parent per colnam.

A reusable column has no system wide meaning for any particular value, as all other columns do. The meaning of the particular value is particular to the file it is in, and the meaning may vary from file to file for the same value. The column DESCR (description) occurs in many files as a UK of each one, but there is no coordination between the files necessarily. There are no parent-child relations with reusable columns. Reusable colnam values should be self-explanatory or at lease decodable code lists, given the colnam.

');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'C', N'a code that is decoded in codes. a child FK of codes.dbf                        ', N'I', N'N', N'C', N' ', 11, 362, 12, N'vvtype=C means that the colnam is a one-byte character column codes.colnam with a list of valid values in codes.code.
');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'p', N'child FK of 1-col prime key                                                     ', N' ', N'N', N'1', N' ', 12, 641, 22, N'foreign key to a 1-col primary UK with the same column name in the master (parent or valid value source) table');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N's', N'child FK of secondary unconditional key                                         ', N' ', N'N', N'2', N' ', 13, 104, 3, N'foreign key to a 1-col secondary UK with the same column name in the master (parent or valid value source) table');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N't', N'child FK of subset parent                                                       ', N' ', N'N', N'3', N' ', 14, 5, 0, N'foreign key to a 1-col subset UK with the same column name in the subset master (parent or valid value source) table');

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'q', N'child FK of non UK parent, self interpreting                                    ', N' ', N'N', N'4', N' ', 15, 141, 5, NULL);

INSERT INTO [vvtype] ([VVTYPE], [DESCR], [INCOLNAM], [VVPARSOURC], [CHILDNUM], [VVUK], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'1', N'1-table-1-row "UK"                                                              ', N'I', N'N', N'N', N'V', 6, 4, 0, N'vvtype=1 must be a UK of it''s valid value source file with 1 row  (in ukcolnam with compord=0 and uknum>1) and not a parent but not the primary UK.
vvtype=1 is a vvtype=U  with filnam.cnt=1
There are lots of colnam in one-row filnam with vvtype=O that are not in ukcolnam.
SELECT f.filnam,u.colnam,u.uknum,u.basicuk,fc.filuk,c.* FROM colnam c INNER JOIN filnam f ON f.filnam=c.vvsourcfil AND f.cnt=1;
	INNER JOIN fcolnam fc ON fc.filnam=c.vvsourcfil AND fc.colnam=c.colnam;
	LEFT OUTER JOIN ukcolnam u ON u.filnam=fc.filnam AND u.colnam=fc.colnam AND u.compord=0 ORDER BY u.uknum INTO CURSOR onerow
');

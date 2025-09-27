INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'1k', N'primary key of a table with no children (only observed in vvfcoltype for parent)', 192, 8, N'see sqlnum=1264 (sufficient)
see sqlnum=1265 (necessary)
The three necessary and sufficient conditions for single-column prime key (coltype=1K) are:
1. only one column (ukcolnam.compord=0)
2. unique key for the entire table (empty(uk.ukwhere))
3. this is the first UK (ukcolnam.uknum=1)
4. colnam=filnam is a subset of coltype=1K, i.e., all colnam=filnam implies that fcolnam.coltype=1K (sufficient condition for coltype=1K) (see sqlnum=1354).
But colnam=filnam is a sufficient but not a necessary condition.

The unique values of columns with fcolnam.coltyp=1K are enforced by uk.prg and do not need to be validated in validval.prg.
It is possible for a column to be 1K in more than one table. There is one odd case: lemma in the obscure and largely unused verbtyp.dbf (pointer to the UTF8 text files)
But each 1K has only one valid value source (fcolnam.vvsource=V) (see sqlnum=1378,1379,1383)


Related coltypes:
Coltype=UK,ORD fills the first two conditions but not the third one.

prime key is the single most important unqualified unique key (UK) for a table. Every table has one. 
(a table may have more than one UK)
UK may be single-column or compound-column.
There are three levels of single-column prime keys.
	1. If the column is unique and primary for a table, it is a prime key for that table
		(ukcolnam.uknum=1 and ukcolnam.compord=0)
	2. If all the values of the prime key are in that table, the colum itself is a prime key (colnam.coltype=1K)
	3. If all the values of the prime key are in that table, but the column has a basic alias,
		then the colum itself is a subset prime key (colnam.coltype=1KS)
		All the values of the colnam occur in the colnam.vvmafilnam, but not all the values of the basic alias (see sqlnum=1449)
All level 2 and 3 (mutually exclusive) are inclusive level 1, but some level 1 are not level 2 or 3.

', 2);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'1K', N'prime key of a table with children  (only observed in vvfcoltype for parent)    ', 14, 0, N'The prime key of a file is the first (most important) key for the file with uknum=1, as chosen by the FGEGNT administratory. It may be single-column (compord=0) or multi-column (compord>0), but is always unconditional on the whole file (ukwhere='' '').
The source file of a colnum is the file in which all the occurrences exist (the column may exist in other files, but all their values exist in the source). Most columns have one source, although 

There are two main meanings of prime key: 1.)  the prime key of some particular source file (compord=0 and filnum=1), and 2.) a prime key (absolute but of one particular source file) 

A prime key (fcoltype=1K/1k) is a column with a source table (colnam.vvmfilnam) on which it a 1-col UK (compord=0) with uk.uknum=1.
sele a.vvfcoltype,b.* from colnam a inner join ukcolnam b on  a.colnam=b.colnam and a.vvmfilnam=b.filnam and b.uknum=1 and b.compord=0  into cursor temp1
All prime keys are unconditional on some whole file (ukwhere='' '')

(The prime key of a table is the one with uknum=1. It may be multi-column.  All prime keys of a table are unconditional on the whole table (ukwhere='' '')
(Even if the prime key af a table is 1-col, it may not be a prime key (fcoltype=1K/1K))
All prime keys are the prime key on their source tables.

prime key is the single most important unqualified unique key (UK) for a table. Every table has one. 
(a table may have more than one UK)
Necessary and sufficient conditions for b.fcoltype=1K/1K in colnam a,fcolnam b,ukcolnam f,uk u:
	1. a.vvmfilnam=b.filnam=f.filnam (where a.colnam=b.colnam=c.colnamm)
	2. f.compord=0
	3. f.uknum=1 (these two conditions also assure that u.ukwhere='' '')


UK may be single-column or compound-column, but if it has a multi-column UK it must also have a single-column UK as identified by (ukcolnam.shortuksw=S/s)
There are three levels of single-column prime keys.
	1. If the column is unique and primary for a table, it is a prime key for that table
		(ukcolnam.uknum=1 and ukcolnam.compord=0)
	2. If all the values of the prime key are in that table, the colum itself is a prime key (vvfcoltype.fcoltype=1K/1K, a.vvmfilnam=b.filnam)
	3. If all the values of the prime key are in that table, but the column has a basic alias,
		then the colum itself is a subset prime key (colnam.coltype=1KS)
		All the values of the colnam occur in the colnam.vvmafilnam, but not all the values of the basic alias (see sqlnum=1449)
All level 2 and 3 (mutually exclusive) are inclusive level 1, but some level 1 are not level 2 or 3.

Note that coltype=PNS has both nonempty colnam.vvmfilnam and colnam.vvmafilnam because it is validated twice, once for being the prime key of vvmfilnam and containing all its values, and a second time for all its values under the alias in the alias master vvmafilnam.

*SELECT * from colnam where coltype=''1KS'' AND (NOT colnam in (sele a.colnam FROM ukcolnam a,uk u WHERE a.filnam=u.filnam AND a.uknum=u.uknum AND a.compord=0 AND EMPTY(u.ukwhere)) OR NOT vvmalias in (sele colnam FROM ukcolnam WHERE compord=0))
', 1);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'sk', N'(secondary) single?? key of a table with no children (no ukwhere condition)     ', 129, 5, N'sqlnum=1358', 4);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'SK', N'(secondary) single key of a table with children (no ukwhere condition)          ', 3, 0, NULL, 3);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'OR', N'dense ordered UK number from 1 to file size (A UK)                              ', 6, 0, N'ORD is a numberic 1-column unique key of a single table starting at 1 and incrementing to file size (like recno())
ORD is not a unique key with a foreign key (its file is not a parent/master/lookup for a child file via that column name).
ORD does not need to have a decode column name.
If a column is a unique key on a parent table that has a child file with a foreign key, its coltype must be UK, even if it has the 1-filesize property of ORD.
If a colnam with the 1-filsize numeric property occurs in more than one table (like ROWORDx) but the values are generic and not coordinated in any parent-child relation,
	then the colnam should have coltyp=SEQ.
So ORD and SEQ always have the numeric 1-filesize dense property, and they are all unique keys for one or more tables,
	but a colnam with coltype=UK may also have these properties if it has a master file,
	(although if it does, it will it will also have the colnam in child files with fcolnam.coltype=FK,
	even though not all UK are parents with FK)


coltype=ORD is validated by the scanloop of part 7 of validval.prg.  Ord has emptyval=N.
*validate uniqval=U in validval.prg

At first coltype=SEQ and ORD appear the same. But they are quite different. All coltype=SEQ have colnam=ROWORD and may appear in multiple tables with no common master. But ORD must have a single table in which all values occur as UK, and that is the master, and IF it occurs in another table, it is FK, but it does not matter whether it appears as a FK in another table. Ord does not need a decode name column.


', 5);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'()', N'numeric UK on subset defined by ukwhere for a conceptual entity. dense, starts 1', 3, 0, NULL, 6);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'VL', N'Column valid values stored in combined column table CODES or NCODES             ', 316, 13, N'see sqlnum=1261,1262
validval.prg codes section
also in part 2 ncodes of validval.prg
', 7);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'FK', N'foreign key (paired with fcoltype=PK)                                           ', 644, 26, N'see sqlnum=1359
FK is validated against 1K/UK/ORS in part 3 of validval.prg where fcolnam.vvsource=V


all foreign key relations are one of the following five types
SELECT a.colnam,a.coltype,b.coltype,count(*) FROM fcolnam a,fcolnam b, coltype x,coltype y WHERE a.colnam=b.colnam AND a.coltype=x.coltype AND b.coltype=y.coltype AND x.roword<y.roword GROUP BY a.colnam,a.coltype,b.coltype INTO CURSOR temp1
SELECT coltype_a,coltype_b,count(*),sum(cnt) FROM temp1 GROUP BY coltype_a,coltype_b

1K-FK
UK-FK
1KA-FK
', 20);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'fk', N'alias foreign key to single-column prime key (paired with fcoltype=1k)          ', 208, 9, NULL, 19);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'RO', N'dense ordered number 1 to file size (A UK) without valid value source ROWORDxx  ', 73, 3, N'*validate uniqval=U in validval.prg

At first coltype=SEQ and ORD appear the same. But they are quite different. All coltype=SEQ have colnam=ROWORD and may appear in multiple tables with no common master. But ORD must have a single table in which all values occur as UK, and that is the master, and IF it occurs in another table, it is FK, but it does not matter whether it appears as a FK in another table.
', 8);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'+ ', N'positive number not UK not empty, self evident, not stat, rating, levels        ', 20, 1, NULL, 9);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'# ', N'number not UK, some empty, not stat, rating, level                              ', 77, 3, NULL, 10);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'N ', N'name/decode of PK code or PK itself. UK. non-empty, selfevident, multibyte, uniq', 141, 6, N'*validate uniqval=U in validval.prg
validval.prg part 2', 11);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'W ', N'a noncoded self-evident nonempty word (needs no valid values)(may be nonunique) ', 37, 2, NULL, 12);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'C ', N'one-value self-defining 1-byte code (1st letter of the colnam) needing no decode', 48, 2, N'coltype=C means that the only nonblank valid value of the column is the first letter of the column name (which is self-explanitory)
The letter means that the row is in the subset of the file identified by the colnam, and blank means that the row does not have that attribute.
coltype=C is validated by the scan loop in part6 of validval.prg
validated in validval.prg *part coltype=C', 13);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'UN', N'self-evident unvalidated colums, may be empty and/or duplicated                 ', 68, 3, NULL, 14);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'BN', N'binary data like UTF8 with no decode/name                                       ', 20, 1, N'needs no validation', 15);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'M ', N'memo columns (reusable names, no coordination)                                  ', 167, 7, N'see sqlnum=1263', 16);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'D ', N'date column                                                                     ', 9, 0, N'see sqlnum=1263', 17);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'% ', N'Statistical column. No validation needed                                        ', 249, 10, NULL, 18);

INSERT INTO [fcoltype] ([FCOLTYPE], [DESCR], [CNT], [PCT], [COMMENT], [ROWORD]) VALUES (N'FO', N'foreign key (paired with fcoltype=''ORS)                                         ', NULL, NULL, NULL, 21);

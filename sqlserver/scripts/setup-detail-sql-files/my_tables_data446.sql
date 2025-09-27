INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'pk', N'PK ', N'PK of a table with no children                                                  ', 192, 8, N'see sqlnum=1264 (sufficient)
see sqlnum=1265 (necessary)
The three necessary and sufficient conditions for single-column primary key (coltype=PK) are:
1. only one column (ukcolnam.compord=0)
2. unique key for the entire table (empty(uk.ukwhere))
3. this is the first UK (ukcolnam.uknum=1)
4. colnam=filnam is a subset of coltype=PK, i.e., all colnam=filnam implies that fcolnam.coltype=PK (sufficient condition for coltype=PK) (see sqlnum=1354).
But colnam=filnam is a sufficient but not a necessary condition.

The unique values of columns with fcolnam.coltyp=PK are enforced by uk.prg and do not need to be validated in validval.prg.
It is possible for a column to be PK in more than one table. There is one odd case: lemma in the obscure and largely unused verbtyp.dbf (pointer to the UTF8 text files)
But each PK has only one valid value source (fcolnam.vvsource=V) (see sqlnum=1378,1379,1383)


Related coltypes:
Coltype=UK,ORD fills the first two conditions but not the third one.

Primary key is the single most important unqualified unique key (UK) for a table. Every table has one. 
(a table may have more than one UK)
UK may be single-column or compound-column.
There are three levels of single-column primary keys.
	1. If the column is unique and primary for a table, it is a primary key for that table
		(ukcolnam.uknum=1 and ukcolnam.compord=0)
	2. If all the values of the primary key are in that table, the colum itself is a primary key (colnam.coltype=PK)
	3. If all the values of the primary key are in that table, but the column has a basic alias,
		then the colum itself is a subset primary key (colnam.coltype=PKS)
		All the values of the colnam occur in the colnam.vvmafilnam, but not all the values of the basic alias (see sqlnum=1449)
All level 2 and 3 (mutually exclusive) are inclusive level 1, but some level 1 are not level 2 or 3.

', N'E', N'V', N'U', N'V', N'I', 2);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'PK', N'PKP', N'primary key of a table with children                                            ', 14, 0, N'Primary key is the single most important unqualified unique key (UK) for a table. Every table has one. 
(a table may have more than one UK)
UK may be single-column or compound-column, but if it has a multi-column UK it must also have a single-column UK as identified by (ukcolnam.shortuksw=S/s)
There are three levels of single-column primary keys.
	1. If the column is unique and primary for a table, it is a primary key for that table
		(ukcolnam.uknum=1 and ukcolnam.compord=0)
	2. If all the values of the primary key are in that table, the colum itself is a primary key (colnam.coltype=PK)
	3. If all the values of the primary key are in that table, but the column has a basic alias,
		then the colum itself is a subset primary key (colnam.coltype=PKS)
		All the values of the colnam occur in the colnam.vvmafilnam, but not all the values of the basic alias (see sqlnum=1449)
All level 2 and 3 (mutually exclusive) are inclusive level 1, but some level 1 are not level 2 or 3.

Note that coltype=PNS has both nonempty colnam.vvmfilnam and colnam.vvmafilnam because it is validated twice, once for being the primary key of vvmfilnam and containing all its values, and a second time for all its values under the alias in the alias master vvmafilnam.

*SELECT * from colnam where coltype=''PKS'' AND (NOT colnam in (sele a.colnam FROM ukcolnam a,uk u WHERE a.filnam=u.filnam AND a.uknum=u.uknum AND a.compord=0 AND EMPTY(u.ukwhere)) OR NOT vvmalias in (sele colnam FROM ukcolnam WHERE compord=0))
', N'E', N'V', N'U', N'V', N'I', 1);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'uk', N'UK ', N'UK of a table with no children (no ukwhere condition)                           ', 129, 5, N'sqlnum=1358', N'E', N'V', N'U', N'V', N'I', 4);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'UK', N'UKP', N'unique key of a table with children (no ukwhere condition)                      ', 3, 0, NULL, N'E', N'V', N'U', N'V', N'I', 3);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'OR', N'ORD', N'dense ordered UK number from 1 to file size (A UK)                              ', 6, 0, N'ORD is a numberic 1-column unique key of a single table starting at 1 and incrementing to file size (like recno())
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


', N'N', N'V', N'U', N'V', N'I', 5);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'SB', N'ORS', N'numeric UK on subset defined by ukwhere for a conceptual entity. dense, starts 1', 3, 0, NULL, N'E', N'V', N' ', N'V', N'I', 6);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'D ', N'VL ', N'Column valid values stored in combined column table CODES or NCODES             ', 316, 13, N'see sqlnum=1261,1262
validval.prg codes section
also in part 2 ncodes of validval.prg
', N'E', N'V', N' ', N'V', N' ', 7);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'FK', N'FK1', N'foreign key (paired with fcoltype=UKP)                                          ', 644, 26, N'see sqlnum=1359
FK is validated against PK/UK/ORS in part 3 of validval.prg where fcolnam.vvsource=V


all foreign key relations are one of the following five types
SELECT a.colnam,a.coltype,b.coltype,count(*) FROM fcolnam a,fcolnam b, coltype x,coltype y WHERE a.colnam=b.colnam AND a.coltype=x.coltype AND b.coltype=y.coltype AND x.roword<y.roword GROUP BY a.colnam,a.coltype,b.coltype INTO CURSOR temp1
SELECT coltype_a,coltype_b,count(*),sum(cnt) FROM temp1 GROUP BY coltype_a,coltype_b

PK-FK
UK-FK
PKA-FK
', N'E', N'V', N' ', N'V', N'I', 21);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'fk', N'FK ', N'alias foreign key to single-column PK (paired with fcoltype=PKP                 ', 208, 9, NULL, N'E', N'V', N' ', N'V', N'I', 20);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'SQ', N'SEQ', N'dense ordered number 1 to file size (A UK) without valid value source ROWORDxx  ', 73, 3, N'*validate uniqval=U in validval.prg

At first coltype=SEQ and ORD appear the same. But they are quite different. All coltype=SEQ have colnam=ROWORD and may appear in multiple tables with no common master. But ORD must have a single table in which all values occur as UK, and that is the master, and IF it occurs in another table, it is FK, but it does not matter whether it appears as a FK in another table.
', N'N', N' ', N'U', N'N', N' ', 8);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'PS', N'POS', N'positive number not UK not empty, self evident, not stat, rating, levels        ', 20, 1, NULL, N'N', N' ', N' ', N'N', N' ', 9);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'# ', N'NUM', N'number not UK, some empty, not stat, rating, level                              ', 77, 3, NULL, N'E', N'V', N' ', N'N', N' ', 10);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'N ', N'N  ', N'name/decode of PK code or PK itself. UK. non-empty, selfevident, multibyte, uniq', 141, 6, N'*validate uniqval=U in validval.prg
validval.prg part 2', N'N', N' ', N'U', N'N', N' ', 11);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'W ', N'W  ', N'a noncoded self-evident nonempty word (needs no valid values)(may be nonunique) ', 37, 2, NULL, N'N', N' ', N' ', N'N', N' ', 12);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'C ', N'C  ', N'one-value self-defining 1-byte code (1st letter of the colnam) needing no decode', 48, 2, N'coltype=C means that the only nonblank valid value of the column is the first letter of the column name (which is self-explanitory)
The letter means that the row is in the subset of the file identified by the colnam, and blank means that the row does not have that attribute.
coltype=C is validated by the scan loop in part6 of validval.prg
validated in validval.prg *part coltype=C', N'E', N'V', N' ', N'N', N' ', 13);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'UN', N'UN ', N'self-evident unvalidated colums, may be empty and/or duplicated                 ', 68, 3, NULL, N'E', N'V', N' ', N'N', N' ', 14);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'BN', N'BIN', N'binary data like UTF8 with no decode/name                                       ', 20, 1, N'needs no validation', N'E', N' ', N' ', N'N', N' ', 15);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'M ', N'M  ', N'memo columns (reusable names, no coordination)                                  ', 167, 7, N'see sqlnum=1263', N'E', N' ', N' ', N'N', N' ', 16);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'D ', N'D  ', N'date column                                                                     ', 9, 0, N'see sqlnum=1263', N'E', N' ', N' ', N'N', N' ', 17);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'% ', N'ST ', N'Statistical column. No validation needed                                        ', 249, 10, NULL, N'E', N'V', N' ', N'N', N' ', 18);

INSERT INTO [fcoltypeobs] ([FCOLTYPE], [FCOLTYPEO], [DESCR], [CNT], [PCT], [COMMENT], [EMPTYVAL], [VVEMPTYSW], [UNIQVAL], [VVREQ], [INUK], [ROWORD]) VALUES (N'FO', N'FKS', N'foreign key (paired with fcoltype=''ORS)                                         ', NULL, NULL, NULL, N'E', N'V', N' ', N'V', N'I', 22);

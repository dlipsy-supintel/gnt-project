INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'GNT                 ', N'RANK      ', N'gnt.rank is a redundant column. it is identical to hierpair.relrank stored in a particular subset of hierpair (where g.gntnum=h.subgntnum and hdptr=0 for the structure head) that is a 1-1 extension of gnt where periodcmpl=1
The normal meaning of redundant is "equal to an attribute of a superior table, usually a parent table"
This meaning of redundant  in this case is a subtle equivalent because a subset of a child table, hierpair that is 1-1 is technically also a parent table.  
', N'SELECT a.* from gnt a,gnt b,hierpair h WHERE a.gntnum=h.gntnum AND b.gntnum=h.subgntnum AND a.hdptr=0 AND h.relrank<>b.rank
', 1113);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'HIERPAIR            ', N'RELRANK   ', N'


Hierpair.relrank itself is merely a statistically derived column.
hierpair.relrank is derived from the count of superiors of subgntnum.

(there are actually a number of ways to demonstrate that hierpair.relrank is statistically derived)

', N'SELECT subgntnum,count(*),MIN(relrank),MAX(relrank) FROM hierpair GROUP BY subgntnum HAVING count(*)<>MAX(relrank)+1
', 1275);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'GNT                 ', N'CLASS     ', N'GNT.CLASS is derived from GNT.MOOD and GNT.lxclass (which in turn comes from LEXEME via LEMPROFIL-LEXDIF)

From the parent-child table relation through CLASS.lxclass=lxclass.lxclass, it appears that lxclass is a property of CLASS. However where GNT.CLASS=GNT. lxclass for class<>V and GNT.CLASS=MOOD.CLASS for GNT.MOOD=MOOD.MOOD, the CLASS derives from lxclass by foreign key.  But there is a more direct derivation of CLASS from lxclass: the formula IIF(lxclass=''V'',LOWER(CHRTRAN(mood,''ISOM'',''f'')),lxclass)', N'SELECT IIF(fclass=''V'',LOWER(mood),fclass),class,* from gnt WHERE class>'' '' AND class<>IIF(fclass=''V'',LOWER(CHRTRAN(mood,''ISOM'',''f'')),fclass)
', 1017);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'STRUCSTATS          ', N'STRUCSIZ  ', N'Strucsiz is a derived count of the words in the structure:
	the head
	the immediate dependents of the head
	the remote dependents of the head
	', N'SELECT count(*),h.gntnum FROM hierpair h,strucstats s WHERE h.gntnum=s.gntnum GROUP BY h.gntnum HAVING count(*)<>MAX(s.strucsiz)
', 2591);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'STRUCSTATS          ', N'MNREC2    ', N'MNREC2 is derived from the the minimum (first) gntnum2 in the structure.
', N'SELECT MIN(a.gntnum2),MAX(s.mnrec2),s.gntnum FROM gnt a,strucstats s,hierpair h WHERE a.gntnum=h.subgntnum AND h.gntnum=s.gntnum GROUP BY s.gntnum HAVING MIN(a.gntnum2)<>MAX(s.mnrec2)
', 2587);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'STRUCSTATS          ', N'MXREC2    ', N'MNREC2 is derived from the the minimum (first) gntnum2 in the structure.', N'SELECT MIN(a.gntnum2),MAX(s.mxrec2),s.gntnum FROM gnt a,strucstats s,hierpair h WHERE a.gntnum=h.subgntnum AND h.gntnum=s.gntnum GROUP BY s.gntnum HAVING max(a.gntnum2)<>MAX(s.mxrec2)
', 2588);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'HIERPAIR            ', N'SUBGNTNUM ', N'Hierpair.subgntnum (the immediate or remote dependent of hierpair.gntnum) is derived from gnt.gntnum by chaining up through gnt.hdptr. Each link of the chain produces one new row of hierpair.  In each link, gntnum is the hdptr of the subgntnum. The chaining continues until sutpr=0 (independent, no more heads).
', NULL, 1277);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'STRUCSTATS          ', N'HIER      ', N'STRUCSTATS.HIER is a graphic column derived (autopopulated) from gnt by chaining (like heirpair.subgntnum) but keeping each link of the chain visible. The first number of hier is the isn.  The series of numbers represents the sequential number of the subordinate word under the head, iteratively.

Since strucstats has a 1-1 relation with the rows of gnt where periodcmpl=1 and class>'' '', this whole table is an extension of gnt that could be incorporated in it. But this large column is parked outside the gnt.dbf because it is peripheral and because it is a structural column anyway.

', NULL, 2586);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'GNT                 ', N'PERIODCMPL', N'periodcmpl is actually a property of period.dbf, parent of gnt.dbf
gnt.periodcmpl is put redundantly in GNT for programmatic efficiency in a nonnormalized way because it is referenced so frequently.', NULL, 1102);

INSERT INTO [nonnorm] ([FILNAM], [COLNAM], [COMMENT], [NNSQL], [FCOLNUM]) VALUES (N'PARSEDINFL          ', N'SUBDECL   ', N'subdecl is an attribute of the parent table subdecl3g_termin which is a parent table of parsedinfl via the foreign key mlxdecl-gend-numb-case. (see fkm.comment under fkm.cfilnam+pfilnam=PARSEDINFL+SUBDECL3G_TERMIN.
', NULL, 2046);

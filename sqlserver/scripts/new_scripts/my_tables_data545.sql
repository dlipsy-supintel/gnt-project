INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N' ', NULL, NULL, 1517, 1517, N'common lateral kaigrp members, NOT shared subordinates. Some have                                   ', N'common lateral kaigrp members with one head. 
are not themselves shared subordinates.

may or may not have shared subordinates.
But if they do have shared subordinates, the shared subordinates report to ALL kaigrp members.
');

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N' ', NULL, 2, 44, 44, N'common lateral                                                                                      ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N' ', 1, NULL, 242, 25, N'all 242 complete shared subordinates. 25 of them also complete kaigrp members 218 NOT kaigrp members', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N' ', 1, 2, 2, 2, N'                                                                                                    ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N' ', 2, NULL, 22, 0, N'22 partially shared subordinates NOT kaigrp members                                                 ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N'a', NULL, NULL, 27, 27, N'                                                                                                    ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N'a', NULL, 2, 7, 7, N'                                                                                                    ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N'k', NULL, NULL, 1081, 1081, N'                                                                                                    ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N'r', NULL, NULL, 9, 9, N'                                                                                                    ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N't', NULL, NULL, 9, 9, N'                                                                                                    ', NULL);

INSERT INTO [kaigrpnotes] ([KAITYP], [SHARDINF], [KAISUB], [CNT], [SUMKAIGRP], [DESCR], [COMMENT]) VALUES (N' ', NULL, NULL, NULL, NULL, N'the SQL that created this distribution from gcvers5.dbf                                             ', N'
*this is the sql that first made this file.
*SELECT kaityp,shardinf,kaisub,count(*),sum(IIF(kaigrp>0,1,0)) as sumkaigrp FROM gcvers5 WHERE kaigrp>0 OR shardinf>0 GROUP BY kaityp,shardinf,kaisub INTO dbf kaigrpnotes


SELECT recnum,suptr,shardinf,kaigrp,kaisub,kaityp FROM everse INTO CURSOR suptr WHERE .t.

SELECT a.* from suptr a WHERE suptr>0
37772 terms with superiors
SELECT b.* from suptr a, suptr b WHERE b.suptr>0 and a.recnum=b.suptr
37772 relations between subordinate and superior.


SELECT a.* from suptr a WHERE kaigrp>0 AND kaityp$''ar ''
1718 conjunction members

SELECT a.* from suptr a WHERE kaigrp>0 AND kaityp>'' '' AND NOT kaityp$''ar ''
1091 conjunctions

3837 of the 37772 relationships are between the 1718 kaigrp members and their subordinates

SELECT b.shardinf,count(*) from suptr a, suptr b WHERE b.suptr>0 and a.recnum=b.suptr AND a.kaigrp>0 GROUP BY b.shardinf
of the 3837 relations between kaigrp members and their immediate subordinates:
3566 are unshared
249 are completely shared (by all 
22 are partially shared



Number of relations
37772	
  3837		10% of the relationships have kaigrp					a.kaigrp>0		b.shardinf=0 [1312 sub have b.kaigrp>0]
    269		10% of the kaigrp relations are shared.				a.kaigrp>0		b.shardinf=1 [27 sub have b.kaigrp>0]
	22		10% of the shared relations are partially shared.	a.kaigrp>0		b.shardinf=2 [0 sub have b.kaigrp>0]


one out of ten relations is with compound members,
but less a tenth of that tenths is with shared inferiors.

SELECT b.shardinf,count(*) from suptr a, suptr b WHERE b.suptr>0 and a.recnum=b.suptr AND a.kaigrp>0 AND a.kaigrp>0 AND b.kaigrp>0 GROUP BY b.shardinf
SELECT b.shardinf,count(*) from suptr a, suptr b WHERE b.suptr>0 and a.recnum=b.suptr AND a.kaigrp>0 AND a.kaigrp>0 GROUP BY b.shardinf



SELECT * from suptr a, suptr b,suptr c WHERE a.recnum=b.suptr and b.recnum=c.suptr
SELECT DISTINCT b.recnum from suptr a, suptr b,suptr c WHERE a.recnum=b.suptr and b.recnum=c.suptr
14355 thru relations from 9993 thru terms (with superiors and inferiors)

SELECT DISTINCT b.recnum from suptr a, suptr b,suptr c WHERE a.recnum=b.suptr and b.recnum=c.suptr AND b.kaigrp>0
1081 of the 9993 are with kaigrp
SELECT DISTINCT b.recnum from suptr a, suptr b,suptr c WHERE a.recnum=b.suptr and b.recnum=c.suptr AND b.kaigrp>0 AND a.kaigrp>0
216 of these have kaigrp thru member report to kaigrp thru member
SELECT DISTINCT b.recnum from suptr a, suptr b,suptr c WHERE a.recnum=b.suptr and b.recnum=c.suptr AND b.kaigrp>0 AND a.kaigrp>0 AND b.shardinf>0
27 of these terms are shared
SELECT DISTINCT b.recnum,b.shardinf,c.shardinf from suptr a, suptr b,suptr c WHERE a.recnum=b.suptr and b.recnum=c.suptr AND b.kaigrp>0 AND a.kaigrp>0 AND b.shardinf>0 AND c.shardinf>0
4 of these have shared subordinates reporting to shared subordinates.

CONJUNCTION RULES
1 Rule: conjunction reports to one of a member of its group (rank of conjunction is one less than rank of its members)
	Normally it is the nearest following member, except for post positive conjunctions it is the nearest preceding.
2. Rule nothing reports to a conjunction.
3. if kaityp>0 then kaigrp>0


MEMBER RULES
1. They all report to the same unshared head term
	or at least they report to shared headwords, they are all members of the same kaigrp 
	(there are 10 such groups, but in each there is only one suptr)
2. They all have the same ');

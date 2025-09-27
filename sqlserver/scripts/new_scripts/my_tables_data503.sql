INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'IMCLA', N'independent clause                                                              ', N'ii   ', 1, NULL, NULL, NULL, NULL, NULL, N' ', 3318, 7, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'IFRAG', N'independent fragment                                                            ', N'ii   ', 2, NULL, NULL, NULL, NULL, NULL, N' ', 44, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'SUBJ ', N'subject                                                                         ', N'SUBJ ', 3, NULL, NULL, NULL, NULL, NULL, N' ', 3506, 8, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'VOC  ', N'vocative                                                                        ', N'VOC  ', 4, NULL, NULL, NULL, NULL, NULL, N' ', 176, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'DD   ', N'direct discourse                                                                ', N'DISC ', 5, N'SELECT distinct b.gntnum,b.report FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O''  INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'' LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) WHERE b.claustyp=''M'' OR NOT EMPTY(b.ipersalt) OR NOT ISNULL(s.ipersalt) OR b.fragment=''D'' into cursor temp1', N'grel=DD
SELECT distinct b.gntnum,b.report,b.fragment,b.claustyp,b.ipersalt>'' '' OR NOT ISNULL(s.ipersalt) AND b.claustyp=''S'' as ipersalt FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	WHERE b.claustyp=''M'' OR NOT EMPTY(b.ipersalt) OR NOT ISNULL(s.ipersalt) OR b.fragment=''D'' into cursor temp1
1. acdfunc=O
2. head verb licensed by hlemrepsem.report=DD
3. 	A. claustyp=M (562)
or	B. claustyp=S and ipersalt>'' '' (29)
or	C. claustyp='' '' and fragment=D (29) 

SELECT report,claustyp,ipersalt,fragment,COUNT(*),MAX(gntnum) FROM temp1 GROUP BY fragment,report,claustyp,ipersalt

There is no grel=DD report Decision Tree because grel=DD has only one report=DD.

Notice that there is a 9% non-standard determinant exception rate (58 out of 620), which is excessively above the average 0.6%
There is a way to reduce this rate down a little, given below, but it is excessively complex and probably adventitious and anti-insightful.
Since the main purpose of the of the derivation is a clear concept of the report/grel definition, the optimally minimized derivation below is backgrounded.

SELECT b.acfpair,b.grel,b.gntnum,b.report FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''DD '' where b.acfpair=''O''  AND b.claustyp=''M''  ;
UNION SELECT b.acfpair,b.grel,b.gntnum,b.report FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''DD ''  ;
	WHERE  b.acfpair=''O'' AND b.claustyp=''S'' AND (not EMPTY(b.ipersalt) OR b.gntnum in (SELECT mcptr FROM gnt WHERE NOT EMPTY(ipersalt))) ;
UNION SELECT ''OP'' as acfpair,''DD   '' as grel,gntnum,''DD   '' as report from justreas_xref where justreas=82 ;
UNION SELECT b.acfpair,b.grel,b.gntnum,b.report FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''DD '' ;
	LEFT OUTER JOIN gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	WHERE b.acfpair=''O'' AND b.class$''NOoJPIT'' and b.case$''N '' AND (ISNULL(r.case) OR r.case=''N'') INTO CURSOR temp1
	
SELECT b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.report=''DD '' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82
*620
SELECT b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O''  ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82

SELECT b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.report=''DD '' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82

SELECT b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.report=''DD '' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	WHERE b.claustyp=''M'' into cursor temp1
SELECT j.justreas,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.report=''DD '' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) into cursor temp2
*621 Mark 1:40 has 2 ipersalt which doubles gntnum=21593

SELECT j.justreas,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.report=''DD '' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	into cursor temp2
*621
SELECT j.justreas,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	into cursor temp2
1209
SELECT j.justreas,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	WHERE b.claustyp=''M'' into cursor temp2
*562
SELECT j.justreas,s.ipersalt as sipersalt,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O''  ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	WHERE b.claustyp=''M'' OR NOT ISNULL(s.ipersalt) OR NOT EMPTY(b.ipersalt) into cursor temp3
*592
SELECT j.justreas,s.ipersalt as sipersalt,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O''  ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=82;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	WHERE b.claustyp=''M'' OR NOT ISNULL(s.ipersalt) OR NOT EMPTY(b.ipersalt) OR NOT ISNULL(j.justreas) into cursor temp3
*597

************older below
SELECT b.casexcep,b.* FROM gnt a inner join gnt b ON a.gntnum=b.hdptr AND (b.case=''G'' OR b.claustyp=''R'';
	and a.lemma in (sele lemma from lexemev where verbtype$''Gg'')) AND b.acfpair=''O'' ;
	where  a.class$''fnp'' AND NOT b.casexcep+LEFT(b.lemma,3)$''GOS ,gOS '' ;
	AND NOT b.gntnum in (SELECT gntnum FROM justreas_xref WHERE justreas=82) INTO CURSOR temp1
SELECT l.verbtype,b.* from gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr and a.class$''fnp'';
	INNER JOIN lexemev l on a.lemma=l.lemma and a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum and j.justreas=82;
	WHERE b.acfpair=''O'' and  (b.case=''G'' AND NOT b.casexcep+LEFT(b.lemma,3)$''GOS ,gOS ''  AND ISNULL(j.justreas) OR b.claustyp=''R'' and l.verbtype$''Gg'') 
	
SELECT h.lemma,h.report,l.verbtype,b.* from gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr and a.class$''fnp'';
	INNER JOIN lexemev l on a.lemma=l.lemma and a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum and j.justreas=82;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report$''GO   ,PRTVG'';
	WHERE b.acfpair=''O'' and  (b.case=''G'' AND NOT b.casexcep+LEFT(b.lemma,3)$''GOS ,gOS ''  AND ISNULL(j.justreas) OR b.claustyp=''R'' and l.verbtype$''Gg'') AND NOT ISNULL(h.report) into cursor temp1

SELECT a.word,a.report,a.case,b.case,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	LEFT OUTER JOIN ON hlemrepsem h WHERE a.lemma=h.lemma AND h.report=''PRTVG'' ;
	WHERE b.case=''G'' AND b.class=''N'' AND b.acfpair=''O''  into cursor temp1
', NULL, NULL, NULL, N' ', 633, 1, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'ID   ', N'indirect discourse                                                              ', N'DISC ', 6, N'SELECT distinct b.gntnum,b.report,b.grel,b.claustyp,a.lemma as lemmaa,j.justreas, not EMPTY(b.ipersalt) as ipersalt ,not isnul(s.gntnum) as ipersalt2,b.class FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.claustyp<>''M'' AND b.class$''fn'' INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''ID'' LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=65 LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) WHERE a.class$''fnp''  AND EMPTY(b.ipersalt) and ISNULL(s.ipersalt) AND NOT (b.class=''n'' AND a.lemma=''DOKEW'' AND ISNULL(j.justreas) ) INTO CURSOR temp1', N'grel=ID
SELECT distinct b.gntnum,b.report,b.grel,b.claustyp,a.lemma as lemmaa,j.justreas,;
	not EMPTY(b.ipersalt) as ipersalt ,not isnul(s.gntnum) as ipersalt2,b.class FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.claustyp<>''M'' AND b.class$''fn'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''ID'' ;
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=65; 	
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	WHERE a.class$''fnp''  AND EMPTY(b.ipersalt) and ISNULL(s.ipersalt) AND NOT (b.class=''n'' AND a.lemma=''DOKEW'' AND ISNULL(j.justreas) )INTO CURSOR temp1
*453
1. class=fn
2. claustyp<>M (DD)
3. acdfunc=O
4. head verb licensed by hlemrepsem.report=ID
5. exclude ipersalt>'' '' or subordinate ipersalt>'' '' (DD)
6. exclude class=n and head lemma=DOKEW and justreas=65 (NOBJI)

SELECT distinct b.gntnum,b.report,b.grel,b.claustyp,a.lemma as lemmaa,j.justreas,not isnull(d.gntnum) as doidn,;
	not EMPTY(b.ipersalt) as ipersalt ,not isnul(s.gntnum) as ipersalt2,b.class,r.case,b.art FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.claustyp<>''M'' AND b.class$''fn'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''ID'' ;
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND j.justreas=65; 	
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' and r.dfunc=''J'';
	LEFT OUTER JOIN gnt d ON a.gntnum=d.hdptr AND d.class$''NJ'' AND d.case=''A'' AND d.dfunc$''SJ''  and a.lemma=''JGEOMAI '';
	WHERE a.class$''fnp''  AND EMPTY(b.ipersalt) and ISNULL(s.ipersalt) AND NOT (b.class=''n'' AND a.lemma=''DOKEW'' AND ISNULL(j.justreas) )INTO CURSOR temp1
SELECT COUNT(*),class,case,claustyp,doidn FROM temp1 WHERE grel=''ID'' GROUP BY class,claustyp,case,doidn HAVING COUNT(distinct report)>1
*0. Proof that the 4 determinants of report within grel=ID are class/claustyp, case, doidn(OC sib).

SELECT report,COUNT(*),class,case,claustyp,art,doidn FROM temp1 WHERE grel=''ID'' GROUP BY report,class,claustyp,art,case,doidn

grel=ID report Decision Tree 1Oct19
report		class		art case
DOIDN		n					3 OC sib	
IDN		n			no		112
IDNA		n			A		1
IDNG		n			G		3
ID			Q/SCLAU			302
IDNR		RCLALU			32
', NULL, NULL, NULL, N' ', 451, 1, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'DO   ', N'direct object                                                                   ', N'DO   ', 7, N'SElect a.lemma as lemmaa,l.verbtype,l.disclem,r.case as rcase,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.fragment='' '' AND b.acfpair=''O'' INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'' WHERE a.class$''fnp'' AND ((b.case=''A'' OR b.case+b.casexcep$''GG,DD'' OR b.class+b.case+b.art=''P  '' OR NOT ISNULL(r.gntnum) AND r.case=''A'') AND l.verbtype$''tG'' AND NOT b.class$''fn'') OR l.verbtype+b.class+b.caseder=''tfA'' AND NOT l.disclem into cursor temp1', N'SElect a.lemma as lemmaa,l.verbtype,l.disclem,b.*	FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr and b.grel=''DO'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart into cursor temp1
*3924
SElect a.lemma as lemmaa,l.verbtype,l.disclem,r.case as rcase,b.*	FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr and b.grel=''DO'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	into cursor temp3
*3924
SELECT b.claustyp,COUNT(*),l.verbtype,l.disclem,b.class,b.art,b.case,b.casexcep,r.case as rcase,MIN(b.report),MAX(b.report),MIN(b.lemma),MAX(b.lemma) ;
	FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr and b.grel=''DO'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart;
      	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	GROUP BY b.claustyp,b.art,l.verbtype,l.disclem,b.class,b.case,b.casexcep,r.case into cursor temp4
*62 9 determinants
1 All class=f have verbtype+disclem+case=t (no disclem or verbtype=G)
	(i.e. no clausal DO has head with disclem or verbtype=G sector 5)
2 All uninflected class=OMBI DO are articular with rcase=A (sector 2)
	(except only 11anarthrous PP DO that have verbtypy+disclem=t-.f. sector 4)
3. All anarthrous uninflected OV are the11 prepositional DO with disclem=.f. or the 3 prepositional DD with disclem=.t.  
4 All case<>A/blank has case+casexcep=GG/DD (sector 3)
							case rcase casexcep
1	class=f				blank A				2
							blank					44			sector 5 (verbtype+class=tf and not disclem and caseder=A, not IO)
2	uninflected			blank					11 all DO	sector 4 (uninflected and anarthrous and not disclem, not DD)
							blank A				81			sector 2 (uninflected and articular case=A)
3	declensional			A						3762		sector 1 (case=A and class<>fn, not fragment, not DD)
							G			G			17 attracted OS sectors 3 (lemma=OS, case+casexcep=GG,DD i,e, caseder=A)
							D			D			7 attracted OS

******************* the first grel=DO project is to derive grel=DO without grel=DO	or the other grel with acfpair=OV.
SElect a.lemma as lemmaa,l.verbtype,l.disclem,r.case as rcase,b.*	FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.fragment='' '' AND b.acfpair=''O'';
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	WHERE a.class$''fnp'' AND ((b.case=''A'' OR b.case+b.casexcep$''GG,DD'' OR b.class+b.case+b.art=''P  '';
	OR NOT ISNULL(r.gntnum) AND r.case=''A'') AND l.verbtype$''tG'' AND NOT b.class$''fn'') ;
	OR l.verbtype+b.class+b.caseder=''tfA'' AND NOT l.disclem into cursor temp3
*3924 all 5 sectors
SELECT class,verbtype,disclem,case,rcase,casexcep,COUNT(*) FROM temp3 GROUP BY class,verbtype,disclem,case,rcase,casexcep
45 combos of the 6 determinants

***************the second grel=DO project is to find the report determinants
SElect a.lemma as lemmaa,l.verbtype,l.disclem,r.case as rcase,l.lemvoic,a.truepass as truepass1,;
	l.bitranslem,not isnull(n.gntnum) as dosun, j.justreas,not isnull(h.report) as do1,not isnull(o.gntnum) as bitran,;
	not isnull(i.gntnum) as idsib, b.* ;
	FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.fragment='' '' AND b.acfpair=''O'';
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	LEFT OUTER JOIN gnt n ON a.gntnum=n.hdptr AND n.class=''n'' AND (n.osrcptr=b.osrcptr OR n.osrcptr=b.gntnum) and n.report<>''ID'' ;
	LEFT OUTER JOIN justreas_xref j on b.gntnum=j.gntnum and inlist (j.justreas,76,86);	
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''DO1'';
	LEFT OUTER JOIN gnt o ON a.gntnum=o.hdptr and o.case$''A '' and o.acfpair=''O'' AND (o.kaigrp=0 OR o.kaigrp<>b.kaigrp) AND o.gntnum<>b.gntnum and o.report<>''IO'';
	LEFT OUTER JOIN gnt i ON a.gntnum=i.hdptr and i.class$''nf'' and i.acfpair=''O'' AND b.class$''NOo'' AND (i.osrcptr=b.osrcptr OR i.osrcptr=b.gntnum);
	WHERE a.class$''fnp'' AND ((b.case=''A'' OR b.case+b.casexcep$''GG,DD'' OR b.class+b.case+b.art=''P  '';
	OR NOT ISNULL(r.gntnum) AND r.case=''A'') AND l.verbtype$''tG'' AND NOT b.class$''fn'') ;
	OR l.verbtype+b.class+b.caseder=''tfA'' AND NOT l.disclem into cursor temp7
*3958
SELECT truepass1,bitran,lemvoic,claustyp,dosun,justreas,do1,idsib,COUNT(*),MIN(gntnum),MAX(gntnum) FROM temp7 GROUP BY truepass1,bitran,lemvoic,claustyp,dosun,justreas,do1,idsib having COUNT(distinct report)>1 INTO CURSOR temp9
(0 proof that these 8 determinants determine the 9 reports of grel=DO)
SELECT truepass1,bitran,lemvoic,claustyp,dosun,justreas,do1,idsib,report,COUNT(*),MIN(gntnum),MAX(gntnum) FROM temp7 GROUP BY truepass1,bitran,lemvoic,claustyp,dosun,justreas,do1,idsib,report INTO CURSOR temp9

grel=DO report Decision Tree
1 	Truepass
	a	lemvoic=a						DOP (19)
	b	lemvoic=A						RETOB (18)
2 	Not truepass
	a	dosun	or 76					DOSUN (35)
	b	not dosun or 76
		1	do1
			a	justreas=86			DO2 (11)
			b	justreas<>86			DO1 (32)
		2	not do1
			a. idsib					DOSID(12)
			b. not idsib	
				1	bitran				DOAID(12)
				2	not bitran				
					a.	mclau			DOMC (2)
					b.	not mclau 		DO (3783) (6 not fallthrough)
The middle 5 reports of grel=DO (DOSUN,DO2,DO1,DOSID,DOAID) are all in consructions with more than 1 distinct DO report, either bitransitive or coordinated.

	truepass	dosun	do1	dosib	bitran
	Y												RETOB,DOP lemvoic
	N			Y									DOSUN
	N			N		Y				Y			DO1,DO2 justreas
	N			N		N		Y					DOSID
	N			N		N		N		Y			DOAID
	N			N		N		N		N			DO,DOM claustyp
	', NULL, NULL, N'All lexemev.lemma with verbtype=t/G have dependent with grel=DO, which is never infinitival (all infinitival objects have grel=ID/NC); 
verbtype=t/G may be discourse or nondiscours, but only nondiscourse take clausal DO.
Most t/G lexemes have some DO with case=A, but a few t/G nondiscourse lexemes take DO with class=f and do not have any accusative DO.
If gnt.grel=DO and it has case>'' '' or an article article >'' '', then the case=A (unless it is attracted OS, in which case caseder=A from report.rcase).
If DO is clausal, its head is nondiscourse. 
SELECT b.* FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart;
	AND b.report=''DO '' AND b.class=''f'' AND NOT l.disclem
All finite verbs with acfpair=OV with discourse heads (disclem) have grel=DD/ID.
SELECT b.acfpair,b.grel,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart;
	AND b.class=''f'' AND l.disclem GROUP BY b.acfpair,b.grelf
All  indirect discourse is finite or infinitive.
Case objects of discourse verbs are 
All accusative acfpair=OV is grel=DO (except for a couple discourse fragments (fragment=D) ) even if the verbs are discourse.
SELECT l.disclem,b.art,b.* FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart;
	AND b.acfpair=''OV'' AND b.grel<>''DO'' AND b.case=''A''

Distribution of the 7 verbal object grel by class/case/disclem and verbtype (the four determinants of grel: desclem,verbtype, case, 4-class) into 8 cells (vtsectr)
				finite class=f 								infinitive class=n				declensional or articular	class=pNOoJA				nondeclensional-anarthrous (class=PMBITC)
disclem		DD/ID										ID (except some DOKEW)	DD if fragment=D											DD if fragment=D
nondisclem	DO/GO/DATOB/IO if verbtype=t/G/d/e		NC								DO/GO/DATOB/IO if case=D/A/G/D (exc attracted OS)	DO/DATOB/IO if verbtype=t/d/i
(Note that disclem reverts to nondisclem if class<>n/f and fragment<>D.
Then grel is determined by case or article case or by verbtype if both are lacking.)

SELECT b.grel,l.disclem,l.disctyp1,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE b.class=''n'' AND b.acfpair=''OV'' AND a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY b.grel,l.disclem,l.disctyp1
SELECT b.grel,b.case,b.caseder,l.disclem,COUNT(*),b.fragment,MIN(b.lemma),MAX(b.lemma) FROM gnt a,gnt b,lexemev l WHERE b.case>'' '' AND b.acfpair=''OV'' AND a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY b.grel,b.case,b.caseder,l.disclem,b.fragment
SELECT b.grel,l.disclem,l.verbtype,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE b.class=''f'' AND b.acfpair=''OV'' AND a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY b.grel,l.disclem,l.verbtype
case objects are only DD if fragment=D and disclem=.T.
case objects are grel= DATOB, DO, GO, IO if case=D,A,G,D respectively, unless attracted OS, irrespective of discourse status.

There are 3 finite IO of transitive verbs (grel not determined by verbtype), but they are relative clauses whose RP is dative, strongly suggesting a dative function for the RC.
SELECT l.verbtype,b.art,b.* FROM gnt a,gnt b,lexemev l WHERE b.class=''f'' AND b.grel=''IO'' AND a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart

grel=DO never infinitive
				(rclass)
DO		  3790 (all but n, claustyp=Q/R/S if class=M)
DO1		31	(NOoJp, 1 p is articular) personal DO of bitransitive
DO2		11	(No) impersonal DO of bitransitive
DOAID		11  (NOA)	APEND of clausal ID (different subject)
DOEPX	1	(N)
DOMC		2	(f claustyp=M)
DOP		19  (PNOoJp, 2 p is articular)
DOSID		11 (NOo) same subject sibling of grel=ID (class=f/n)
DOSUN	26 (NOoJ)	same subject sibling of nondiscourse infin (grel=NB,NC,SUBJ)
RETOB	16 (NoJp, 1 p is articular)

SELECT a.report,b.acfpair,b.grel,b.report,b.class,COUNT(*) FROM gnt a,gnt b WHERE a.hdptr=b.hdptr AND a.hdptr>0 AND a.report$''DOSID,DOSUN'' AND (b.report=''ID'' OR b.class=''n'') GROUP BY a.report,b.acfpair,b.grel,b.report,b.class
', N' ', 2949, 7, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'GO   ', N'genitive object of a verb                                                       ', N'GDO  ', 8, N'SELECT l.disclem,h.report as hreport,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report$''GO   ,PRTVG'' INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart WHERE b.claustyp=''R'' AND NOT l.disclem AND h.report=''GO ''OR b.case=''G'' AND b.casexcep<>''G'' into cursor temp1', N'grel=GO genitive object
SELECT l.disclem,h.report as hreport,b.* FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report$''GO   ,PRTVG'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart ;
	WHERE b.claustyp=''R'' AND NOT l.disclem AND h.report=''GO ''OR b.case=''G'' AND b.casexcep<>''G'' into cursor temp1
*177
1. acdfunc=O
2. head verb licensed by hlemrepsem=GO/PRTVG
3.	A. case=G and casexcep<>G (175)
or	B. claustyp=R and not l.disclem and h.report=GO

*********
SELECT b.report,h.report as hreport,COUNT(*) FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report$''GO   ,PRTVG'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart ;
	WHERE b.claustyp=''R'' AND NOT l.disclem AND h.report=''GO ''OR b.case=''G'' AND b.casexcep<>''G'' group by b.report,h.report into cursor temp2
grel=GO report Decision Tree 30Sep19
report, 		h.report
GO			GO (175)
PRTVG	PRTVG (2)
Note that all 12 verbs with verbtype=Gg are in hlemrepsem with report=GO,
but the 2 lemmas in hlemrepsem with report=PRTVG have verbtype=t
which is the difference between report=GO/PRTVG.
That is why hlemrepsem must be used for licensing grel=GO instead of verbtype,
	although verbtype=Gg could be used to license report=GO, but not report=PRTVG.

********older below
SELECT b.casexcep,b.* FROM gnt a inner join gnt b ON a.gntnum=b.hdptr AND (b.case=''G'' OR b.claustyp=''R'';
	and a.lemma in (sele lemma from lexemev where verbtype$''Gg'')) AND b.acfpair=''O'' ;
	where  a.class$''fnp'' AND NOT b.casexcep+LEFT(b.lemma,3)$''GOS ,gOS '' ;
	AND NOT b.gntnum in (SELECT gntnum FROM justreas_xref WHERE justreas=82) INTO CURSOR temp1
SELECT l.verbtype,b.* from gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr and a.class$''fnp'';
	INNER JOIN lexemev l on a.lemma=l.lemma and a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum and j.justreas=82;
	WHERE b.acfpair=''O'' and  (b.case=''G'' AND NOT b.casexcep+LEFT(b.lemma,3)$''GOS ,gOS ''  AND ISNULL(j.justreas) OR b.claustyp=''R'' and l.verbtype$''Gg'') 
	
SELECT h.lemma,h.report,l.verbtype,b.* from gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr and a.class$''fnp'';
	INNER JOIN lexemev l on a.lemma=l.lemma and a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum and j.justreas=82;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report$''GO   ,PRTVG'';
	WHERE b.acfpair=''O'' and  (b.case=''G'' AND NOT b.casexcep+LEFT(b.lemma,3)$''GOS ,gOS ''  AND ISNULL(j.justreas) OR b.claustyp=''R'' and l.verbtype$''Gg'') AND NOT ISNULL(h.report) into cursor temp1

SELECT a.word,a.report,a.case,b.case,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	LEFT OUTER JOIN ON hlemrepsem h WHERE a.lemma=h.lemma AND h.report=''PRTVG'' ;
	WHERE b.case=''G'' AND b.class=''N'' AND b.acfpair=''O''  into cursor temp1
', NULL, NULL, NULL, N' ', 103, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'DATOB', N'dative object of a verb                                                         ', N'GDO  ', 9, N'SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''d'' LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'' WHERE b.acfpair=''O'' AND (b.case=''D'' OR NOT ISNULL(r.case) AND r.case=''D'' OR b.claustyp=''R'') AND b.class<>''n''  INTO CURSOR temp1', N'SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''d'';
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	WHERE b.acfpair=''O'' AND (b.case=''D'' OR NOT ISNULL(r.case) AND r.case=''D'' OR b.claustyp=''R'') AND b.class<>''n''  INTO CURSOR temp1
(1. class<>n)
2. case=D or article case=D or RCLAU
3. acdfunc=O
4. head verbtype=d

grel=DATOB has no report Decision Tree since it has only one report=DATOB 30Sep19

', NULL, NULL, NULL, N' ', 183, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'NC   ', N'infinitival object (nondiscourse)                                               ', N'NC   ', 10, N'SELECT j.justreas,a.lemma as lemmaa,l.disclem,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65 WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp1', N'grel=NC (non-discourse infinitival complement)
SELECT j.justreas,a.lemma as lemmaa,l.disclem,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65;
	WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp1
*242
1.	class=n
2.	acdfunc=O
3. 	head is not discourse or it is discourse and lemma=DOKEW and justreas<>65 (because only DOKEW takes both discourse and nondiscourse infinitives)

***insight and development interlude
All 6 reports in grel=NC are licensed in hlemrepsem. There are 47 lemmas that take grel=NC.
7 of the 47 verbs take NOBJI plus one other NCS/NCT/NOBJA. 40 head lemmas take only one report.
SELECT h.lemma FROM hlemrepsem h,report r WHERE r.report=h.report AND r.grel=''NC '' GROUP BY h.lemma HAVING COUNT(*)=1
*40
SELECT h.lemma,COUNT(*),MIN(h.report),MAX(h.report) FROM hlemrepsem h,report r WHERE r.report=h.report AND r.grel=''NC '' GROUP BY h.lemma HAVING COUNT(*)>1
*7
Merely using the 5 of the 6 reports in hlemrepsem (without NOBJI) is sufficient to differentiate those 5 reports by head lemma and nosubj.

SELECT j.justreas,a.lemma as lemmaa,l.disclem,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65;
	WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp1
*242
SELECT j.justreas,a.lemma as lemmaa,l.disclem,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN hlemrepsem h on a.lemma=h.lemma;
	LEFT OUTER JOIN report r on h.report=r.report and r.grel=''NC '';
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65;
	WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp2
SELECT a.osrcptr=b.osrcptr as samsubj,a.lemma as lemmaa,h.report as hreport,l.disclem,l.verbtype,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	INNER JOIN hlemrepsem h on a.lemma=h.lemma;
	INNER JOIN report r on h.report=r.report and r.grel=''NC '';
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65;
	WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp2
*304
SELECT report,samsubj,art,COUNT(*),hreport,verbtype,disclem FROM temp2 GROUP BY report,samsubj,art,hreport,verbtype,disclem

SELECT a.osrcptr=b.osrcptr as samsubj,a.lemma as lemmaa,h.report as hreport,l.disclem,l.verbtype,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	INNER JOIN hlemrepsem h on a.lemma=h.lemma;
	INNER JOIN report r on h.report=r.report and r.grel=''NC '';
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65;
	WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp2
*the trick was to remove NOBJI from the hlemrepsem list.
***end of interlude


SELECT a.osrcptr=b.osrcptr as samsubj,a.lemma as lemmaa,h.report as hreport,l.disclem,l.verbtype,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr AND b.class=''n'' AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart ;
	LEFT OUTER JOIN hlemrepsem h on a.lemma=h.lemma and h.report$''NCS  ,NCT  ,NGO  ,NOBJA,PERFN'';
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=65;
	WHERE NOT l.disclem OR a.lemma=''DOKEW '' AND ISNULL(j.justreas) INTO CURSOR temp3
*242

SELECT hreport,samsubj,art FROM temp3 GROUP BY hreport,samsubj,art HAVING COUNT(distinct report)>1
*0 proof that hreport, gnt.samsubj,art are the 3 determinants of the 6 reports of grel=NC

grel=NC report Decision Tree (30Sep19)
gnt.samesubj h.report	articular	report
1. NO			NCS					NCS
				NCT					NCT
2. YES			NGO					NGO
				NOBJA		A			NOBJA
				various				NOBJI
				PERFN				PERFN
Be careful with gnt.samsubj. Here gnt.samesubj means that a.osrcptr=b.osrcptr, 
	not that report.samesubj=.t., although that is also true but would be circular as a determinant.
Note that even though the 5 grel=NC reports (minus NOBJI) are generally sufficient to differentiate the 6 reports, fortunately, the actual underlying causes are basically subjao, unitaryv, nocmplsib. So a complete understanding of the report differentiation (decision tree) of the 6 reports in grel=NC requires this comment2 (with the decision tree sql) and comment (with the report.discriminator attributes) and the sytxsql.dbf constraints that enforce the rules.
', NULL, NULL, N'Grel=NC is for nondiscourse infinitival objects of verbs. There are 6 reports.
The head verbs are all licensed in hlemrepsem.dbf


SELECT a.lemma,b.report,c.report,COUNT(*),COUNT(distinct b.gntnum) FROM gnt a,gnt b,gnt x, gnt c WHERE a.lemma=x.lemma AND a.gntnum=b.hdptr AND b.grel=''NC '';
	AND x.gntnum=c.hdptr AND c.grel=''NC '' AND b.report<c.report GROUP BY a.lemma,b.report,c.report INTO CURSOR nc_lemma_overlap

See colnam.complement under colnam=NOCMPLSIB and UNITARYV

Possibly the main purpose of nocmplsib is to discriminate beween two types of non-discourse samesubj infinitive objects
1 PERFN nocmplsib
2 NOBJI/NOBJA may have object siblings

complete decision tree for infinitival objects of verbs (reports in grel=NC)
SELECT report,unitaryv,samesubj,nocmplsib,subjao,articp,rcase FROM report WHERE grel=''NC'' ORDER BY unitaryv,samesubj,nocmplsib,subjao,articp,rcase into cursor nc_decision_tree

Distribution of nondiscourse infinitival objects (grel=NC)
								unitaryv	samesubj	nocmplsib	subjao
PERFN		109	45%	t			t			t					unitary infinitives like modal objects	(7 head verbs)
NOBJI/NOBJA	106	44%				t								same-subject infinitives that may take object siblings (35 head verbs)
NCS			9		4%								t			t		infinitive objects with subjects (4 head verbs)
NCT			16		7%													generic infinitival objects (6 head verbs)
NGO			1		0%					t								genitive infinitival object
report.nocmplsib and report.samesubj are two of the conditions for report.unitaryv. (sqlnum=1921)
(most infinitives with subjects, subjao, are OP,adverbial,ID,subjects, not grel=NC)
Note that report.samesubj=t (a.osrcptr=b.osrcptr) is a discriminator/determinant in gnt.dbf itself between PERFN/NOBJI/NGO and NCS/NCT,
but subjao is a mere licensing attribute in report so that NCT may not have a subject, but NCS may or may not have a subject.
But see comment2 for a more syntactically (noncircular) enforcement of the differentiation of the 6 reports.
See that report attributes like the logical operators for licensing cannot be used as determinants from report unless they already occur in gnt.dbf itself.
A licensing attribute may be too weak to be a determinant.
', N' ', 230, 1, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'IO   ', N'indirect object                                                                 ', N'IO   ', 11, N'SELECT l.disclem,l.verbtype,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr  and b.acfpair=''O'' AND b.class$''fpPNOoJB'' INNER JOIN  lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart AND l.verbtype<>''d'' LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' WHERE a.class$''fnp'' and b.grel=''IO '' INTO CURSOR temp1', N'SELECT l.disclem,l.verbtype,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr  and b.acfpair=''O'' AND b.class$''fpPNOoJB'';
	INNER JOIN  lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart AND l.verbtype<>''d'';
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'';
	WHERE a.class$''fnp'' and b.grel=''IO '' INTO CURSOR temp1
*1220
grel=IO indirect object, one of the two main divisions (besides the 6 transitive object grel) of verbal objects  (acfpair=OV)
SELECT l.verbtype,l.disclem,a.art as arta,b.* from gnt a,gnt b,lexemev l ;
	WHERE a.gntnum=b.hdptr AND l.lemma=a.lemma AND l.lexart=a.lexart and l.verbtype<>''d'';
	and b.acfpair=''O'' AND b.class$''fpPNOoJB'' AND a.class$''fnp'' AND b.casexcep<>''D'' and (b.case=''D'' or b.casexcep=''g'' ;
	or b.gntnum in (sele c.gntnum from corresp c,gnt r where c.subgntnum=r.gntnum and r.class=''A'' and r.case=''D'') or b.caseder+b.claustyp=''DR'') ;
	AND NOT b.gntnum in (SELECT gntnum FROM justreas_xref WHERE justreas=82) INTO CURSOR temp1
*1220
Conditions															nonstandard determinants				
1. acdfunc=O
2. class=fpPNOoJB
3. head class=fnp
4. head verbtype<>d (exclude DATOB)
5. casexcep<>D (exclude 7 attracted DO RP)						7 casexcep=D (excluded)
6. justreas<>82 (exclude 2 DO RCLAU)								2 justreas=82 (excluded)
7. case=D 
	or	article.case=D (for class=BP)
	or casexcep=g (include 1 OI RP that was attracted to gen)		1 casexcept=g (included)
	or rclau=R and caseder=D (include 5 RCLAU)					5 caseder+claustyp=DR (included)
1% nonstandard deterninant rate.

SELECT verbtype,class,COUNT(*),MIN(report),MAX(report) FROM temp1 GROUP BY verbtype,class HAVING COUNT(distinct report)>1 
*0 this proves that verbtype,class are the determinants of grel for acfpair=IO

*Note that the A in report is a bit misleading in that it means class=BP and therefore requiring article with case=D, 
	but the report without A (class<>BP) may be articular or not.

SELECT report,verbtype,class,COUNT(*),MIN(report),MAX(report) FROM temp1 GROUP BY report,verbtype,class  INTO CURSOR temp2

grel=IO report Decision Tree 26Sep19
verbtype		class=BM	report
1.3Tfgit		fpNOJo	IO 1006, 82%
				BP			IOA 12, 1%
2. e			fpNOoJ	IOE 174, 14%
				BP			IOEA 6, 0%
3. m			pNOJ		MDEST 22, 2%
', NULL, NULL, NULL, N' ', 992, 2, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'OP   ', N'object of a preposition                                                         ', N'OP   ', 12, NULL, NULL, NULL, NULL, NULL, N' ', 3994, 9, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'GENOB', N'genitive object of an adjective/adverb                                          ', N'GENOB', 13, N'SELECT l.cmpr,j.justreas,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND a.class$''BJ'' AND (b.case=''G'' OR b.claustyp=''R'') INNER JOIN lexeme l ON a.lemma=l.lemma LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND justreas=75 WHERE ISNULL(j.justreas) AND l.cmpr<>''C'' INTO CURSOR temp1', N'grel=GENOB (in acfpair=OP with grel=OP,GCM,GENOB)
SELECT l.cmpr,j.justreas,b.* FROM gnt b ;
	INNER JOIN gnt a ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND a.class$''BJ'' AND (b.case=''G'' OR b.claustyp=''R'');
	INNER JOIN lexeme l ON a.lemma=l.lemma;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND justreas=75 ;
	WHERE ISNULL(j.justreas) AND l.cmpr<>''C'' INTO CURSOR temp1
*100
1. case=G or claustyp=R (once)
2. acdfunc=O
3. head class=B/J (note grel=OP may also have headclass=J but only if case=D)
4. genitive object is not the special exception TO PERISSON TOUTON with justreas=75 in MT 5:37 
	where the comparative object (report=GCMPR) has a positive head PERISSON and so would therefore ordinarily have grel=GENOB)
5. head class is not comparative (thus differentiating grel=GENOB from GCMP)

grel=GENOB Decision Tree for reports
SELECT b.hclass,b.report,COUNT(*),MIN(b.class),MAX(b.class) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''GENOB'' AND (b.case=''G'' OR b.claustyp=''R'') AND b.acfpair=''O'' AND a.class$''BJ'' GROUP BY b.hclass,b.report
1. head class=J
	A. class=p			GENJP 1
	B. class<>p		GENJ 59
2. head class=B		GENB 40

In MT 5:37 PERISSON TOUTWN clearly means "what is more than this", not "the majority of this" or "the advantage/benefit/outcome of this"
	or "the superfluity of these things" is from the evil one (report=GCMPR).
	
In RM 3: 1 PERISSON IOUDAIOU clearly means the "the advantage/benefit of the Jew"  or ''the outcome for the Jew" not "more than a Jew" (report=GENJ)

2C 9:1 to write to you concerning the service to the saints is unnecessary/superflous (PERISSON) for me
', NULL, NULL, N'Decision tree for acfpair=OP to differentiate among grel=OP/GENOB/GCM.
grel=OP/GENOB/GCM are the 3 grel with acfpair=OP. What is the difference? How do they divide the territory?
All dfunc=S (acfpair=OP) with hclass=PMC or case<>G have grel=OP.
All dfunc=S (acfpair=OP) with hclass=B and case=G have grel=GENOB 
dfunc=S (acfpair=OP) with hclass=J and case=G have GCM if the adjective is comparative and GENOB otherwise.

SELECT b.hclass,b.case,b.caseder,b.grel,COUNT(*),MIN(report),MAX(report),COUNT(distinct report) FROM gnt b WHERE acfpair=''OP'' GROUP BY b.hclass,b.case,caseder,b.grel
', N' ', 50, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'GCM  ', N'genitive object of comparison                                                   ', N'GCM  ', 14, N'SELECT justreas,cmpr,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class$''BJ'' LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.cmpr=''C''  LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND justreas=75 LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J''  WHERE b.acfpair=''O'' AND (b.case=''G'' OR b.claustyp=''R'' OR r.case=''G'') AND (l.cmpr=''C'' OR j.justreas=75) INTO CURSOR temp1', N'SELECT justreas,cmpr,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class$''BJ'' ;
	LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.cmpr=''C''  ;
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND justreas=75;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	WHERE b.acfpair=''O'' AND (b.case=''G'' OR b.claustyp=''R'' OR r.case=''G'') AND (l.cmpr=''C'' OR j.justreas=75) INTO CURSOR temp1
*35
1. case=G or article case=G or claustyp=R
2. acdfunc=O (the genitive object of the comparative is the comparand, the thing to be compared to)
3. head class=BJ
4. head is comparative or (justreas=75 once positive acting as comparative)

grel GCM Decision Tree
SELECT b.report,COUNT(*),a.class,b.case,r.case,b.claustyp,a.dfunc FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class$''BJ'' LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.cmpr=''C''  LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND justreas=75 LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J''  WHERE b.acfpair=''O'' AND (b.case=''G'' OR b.claustyp=''R'' OR r.case=''G'') AND (l.cmpr=''C'' OR j.justreas=75) GROUP BY b.report,b.case,r.case,b.claustyp,a.dfunc,a.class

SELECT b.report,COUNT(*),b.claustyp,a.dfunc FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class$''BJ'' LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.cmpr=''C''  LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND justreas=75 LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J''  WHERE b.acfpair=''O'' AND (b.case=''G'' OR b.claustyp=''R'' OR r.case=''G'') AND (l.cmpr=''C'' OR j.justreas=75) GROUP BY b.report,b.claustyp,a.dfunc

1. class=f
2. class<>f				GCMPF (1)
	A.	head dfunc=B		GCMPB (7)
	B.	head dfunc=JS	GCMPR (27)', NULL, NULL, NULL, N' ', 25, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'Os   ', N'discourse object of a noun speaker                                              ', N'Os   ', 15, N'SELECT a.lemma,b.hclass,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''f'' AND b.acfpair=''O'' AND a.lemma=''MARTUS '' into cursor temp1', N'SELECT a.lemma,b.hclass,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''f'' AND b.acfpair=''O'' AND a.lemma=''MARTUS ''
1. class=f
2. acfpair=O
3. head lemma=MARTUS
There is only one report in grel=''Os'' and no Decision Tree.
', NULL, NULL, NULL, N'D', 5, 0, NULL, True, NULL, NULL, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'PCS  ', N'substantival predicate complement                                               ', N'PV   ', 16, NULL, N'sele b.* from gnt a,gnt b where a.gntnum=b.hdptr and b.acfpair=''P'' and (a.truepass=''P'';
	or not a.lemma in (sele h.lemma from hlemrepsem h,report r where h.report=''OC'' and h.report=r.report and r.grel=''OCS'')) into cursor temp1
1. acdfunc=P and either
	A.	head verb truepass
	or B. head verb not licensed by hlemrepsem for some report in grel=OCS.

SELECT b.report,COUNT(*),l.verbtype,a.truepass,a.class,COUNT(*),MIN(b.art),MAX(b.art),MIN(b.class),MAX(b.class),MIN(b.case),MAX(b.case),MIN(b.kaigrp),MAX(b.kaigrp) FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND b.grel=''PCS'' AND l.lemma=a.lemma AND l.lexart=a.lexart GROUP BY l.verbtype,a.truepass,b.report,a.class INTO cursor temp6

Decision Tree for grel=PCS					
Conditions									report cnt class
I. Passive
	1.	CALL verb licensed by hlemrepsem
		hclass=p and case==					CALL 48	NJ
		hclass=f and case=N					CALLN 6	NJ
		hclass=n and case=A 				CALLO 1	o
	2.	not CALL verb
		hclass=p case==						PCSPV 4	J
		hclass=f case=N						PNSV 8	Nf
		hclass=n case=N						PNISV 1	N
II. Active
	1. trans/intrans, hclass=f,  case=N		PNSC 5	NJ
	2. verbtype=dative, hclass=p, casd=N	PCSPC 1 	N
	3. verbtype=link
		hclass=p, case==						PCSP 31 	NJ
		hclass=n, case=N					PNIS 5		NoB
					case=A					PAS 25	NJo
		hclass=f/n, case=G					PG	15		NJOo	
		hclass=f , case=G, articular			PGP 1		p
				case=N/blank, articular		PNSA  81	NJfo, not p
				case=N/blank, anarthrous	PNS 351	fnNoJAT, not p
				case=N, articular				PNSPA 30 p
				case=N, anarthrous			PNSM 1	p
						
SELECT b.report,b.class,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND b.grel=''PCS'' AND l.lemma=a.lemma AND l.lexart=a.lexart GROUP BY b.report,b.class INTO cursor temp7
', NULL, NULL, N'25Aug18
SELECT b.grel,b.report,l.linkv,r.rcase,r.slinkv,COUNT(*) FROM gnt a,gnt b,lexemev l,report r WHERE b.report=r.report AND a.gntnum=b.hdptr AND a.lemma=l.lemma AND b.grel=''PC'' GROUP BY r.roword3,b.grel,b.report,l.linkv,r.rcase,r.slinkv into cursor slinkv_per_PC_report
(notice complete correlation of linkv and slinkv)

Predicate complements (acfpair=SV, JV) are either substantival or adjectival, and either licensed by a link verb (lexemev.linkv=e/n) or non-link verb.
There are no mixed PC reports as shown by dfunc and slinkv.
Each of the 36 PC reports is head licensed by report.slinkv>'' ''. 
The adjectival predicate complements have two grel (PCJE/PCJN) depending on whether their head verb is link or non-link.
But even though the individual substantival predicate complement reports are segregated by link and nonlink head verb (see hlemprepsm for licensing)
	nevertheless, both kinds of report are grouped under one grel (PCS).
	
SELECT dfunc,grel,slinkv,COUNT(*),SUM(cnt),MIN(report),MAX(report) as linkverb FROM report GROUP BY dfunc,grel,slinkv into cursor distribution_of_slinkv_by_grel

This apparently inconsistent mixing of substantival predicate complement reports in one grel and segregation of adjectival predicate complenents into two grel is apparently arbitrary and could be fixed (made consistent) by creating two substantival PC grel (PCSE/PCSN).

SELECT grel,slinkv,rcase,* FROM report WHERE grel=''PC'' AND report in (SELECT report FROM hlemrepsem)
SELECT grel,slinkv,rcase,* FROM report WHERE grel=''PC'' AND NOT report in (SELECT report FROM hlemrepsem)

Of the 36 predicate complement reports 26 are head verb licensed by hlemrepsem, 
	including all slinkv=E and report=CAL.
PARTC and PNJVP are also head licensed even though they are non-link.
Most of the non-link, not-CALL predicate complemnt reports are not licensed by hlemrepsem because their potential verb population is too large.

', N' ', 565, 1, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'OCS  ', N'substantival object complement                                                  ', N'PV   ', 17, N'SELECT distinct b.gntnum,b.grel,b.report FROM gnt a,gnt b,hlemrepsem h,report r WHERE a.gntnum=b.hdptr AND a.lemma=h.lemma AND h.report=''OC'' AND h.report=r.report AND r.grel=''OCS'' AND b.acfpair=''P'' AND b.class$''fNoJ'' AND a.truepass='' '' INTO CURSOR temp1', N'SELECT distinct b.gntnum,b.grel,b.report FROM gnt a,gnt b,hlemrepsem h,report r WHERE a.gntnum=b.hdptr AND a.lemma=h.lemma AND h.report=''OC'' AND h.report=r.report AND r.grel=''OCS'' AND b.acfpair=''P'' AND b.class$''fNoJ'' AND a.truepass='' '' INTO CURSOR temp1
*88

1. acdfunc=P
2. class=fNoJ
3. head verb active transitive
4. licensed by hlemrepsem.report where report in grel=OCS
(5. case concordant DO)
(octhanptr>0)
*5Sep19

1. Key concepts of OCS: substantival predicate complement, paired case-concordant DO (active transitive OCS-licensed verb).
The object complement (grel=OCS) is a substantival predicate complement (acfpair=PV) of 29 hlemrepsem-licensed OCS-transitive-verbs. The OCS is paired with a case-concordant DO (pointed to by octhanptr). 

One notable exception occurs in JM 1: 2 with the conceptual OCS (report=CCMPL) to an elliptical (conceptual) DO "it", which stands for the subordinator "when" clause. The "it" is usually supplied in the translation. (The report=CCMPL could be omitted by supplying the elliptical "it".)

Essentially and conceptually the OCS is a substantival (accusative, case-concordant) predicate (remote) modifier (like an appositive or an oblique pendant) of the paired case-concordant DIRECT OBJECT (accusative) (pointed to by octhanptr) .

In a similar way, the PCS is actually and technically a predicate complement of a verb, but  conceptually the PCS is case-concordant substantival predicate modifier (like appositive or nominative pendent) of the SUBJECT (nominative).

2. Differentiation of OCS from PCS.
There are currently 88 grel=OCS with acfpair=PV and 167 similar grel=OCJ with acpair=RV.
The substantival predicate complements have 88 OCS and 628 PCS and conceptually the difference is the paired DO because almost always if DO and acfpair=PV are siblings, the PV must be OCS. Nevertheless, in practice only two of the 628 PCS have DO siblings because they are the only two active transitive PCS verbs (qualified to be OCS) in 1P 5: 1. And their verb PARAKALEW, is ironically not a OCS licensed verb or CALL verb, even though it is a compound of KALEW.

So while it is true that the two PCS with DO are nominative and not case-concordant, and this could possibly be the differentiator, this is also true of the quote OCALN in JN13:12, even though the OCALL is supposed to be case-concordant with the DO. The "concordant" concept is stretched by the direct quote status, just as in report=APPD. So this renders paired DO not quite the decisive discriminator between OCS and PCS.

3. The CALL and non-CALL subgroups of OCS
The substantival object complement (OCS) is divided noto two main report subgroups, mainly by head lemma.
	1. the CALL substantival object complements (OCALL 11, OCALA 4, OCALN 2,OCALV 2)
	2. the non-call substantival object complements (OC 67, OCG 1)
5 of the 29 OCS verbs are OCALL verbs.
24 of the 29 OCS verbs are OC only verbs.
However if EPIKALEW takes EPI, it is not a CALL verb and takes report=OC, but if it does not, then it is a CALL verb and takes report=OCALx
	

SELECT * FROM gnt WHERE grel=''OCS ''
SELECT l.verbtype,b.* FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND b.grel=''OCS '' AND a.lemma=l.lemma AND a.lexart=l.lexart
*88
SELECT a.lemma,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''OCS'' GROUP BY a.lemma INTO CURSOR temp1
SELECT * FROM temp1 ORDER BY cnt desc
*29
SELECT a.lemma,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''OCS'' AND b.report=''OCAL'' GROUP BY a.lemma INTO CURSOR temp2
*5
SELECT a.lemma,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''OCS'' AND b.report<>''OCAL'' GROUP BY a.lemma INTO CURSOR temp3
*25
SELECT l.verbtype,a.truepass,COUNT(*),MIN(b.report),MAX(b.report),COUNT(distinct b.report) FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND b.grel=''PCS'' AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY l.verbtype,a.truepass


*******************
SELECT a.lemma,b.report,COUNT(*),MIN(b.art),MAX(b.art) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''OCS '' GROUP BY a.lemma,b.report INTO CURSOR temp4
SELECT report,case,count(*) FROM gnt WHERE grel=''OCS '' GROUP BY report,case

Decision Tree for grel OC with acfpair=''P'' and active head verb
All have DO sib except report=CCMPL
I. OCALL head verb FWNEW, KALEW, LEGW, ONOMAZW, EPIKALEW without EPI dependent
	case=A
		art=A		OCALA		4
		art=blank	OCALL		11
	case=N		OCALN	2
	case=V		OCALV		2
II. not OCALL head verb but OCS head verb (24 OCS head verbs plus EPIKALEW with EPI dependent)
	case=A/blank	
		DO sib		OC			77
		no DO sib	CCMPL	1
	case=G		OCG		1
', N'SELECT case,* from gnt WHERE NOT (octhanptr>0 AND dfunc=''S'' AND hlxcat=''V'') AND grel=''OCS '' into cursor temp1', N'SELECT case,* from gnt WHERE octhanptr>0 AND dfunc=''S'' AND hlxcat=''V'' AND grel<>''OCS '' into cursor temp2', NULL, N' ', 86, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'OPN  ', N'transitive complement of a preposition (KAQ EIS) rare                           ', N'TP   ', 18, NULL, NULL, NULL, NULL, NULL, N' ', 3, 0, NULL, True, NULL, NULL, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'WC   ', N'WS complement                                                                   ', N'Tb   ', 19, NULL, NULL, NULL, NULL, N'What does transitive mean (I think transitive means that the WS complement  passes through WS as if it were transparent and acts as if it related to the WC head.
SELECT b.acfpair,b.grel,b.caseder,b.case,a.lemma,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''T'' GROUP BY b.acfpair,b.grel,b.caseder,b.case,a.lemma
', N' ', 113, 0, NULL, NULL, NULL, NULL, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'PCJE ', N'adjectival predicate complement of a link verb                                  ', N'PCJE ', 20, N'SELECT b.* FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJo'' AND a.class$''fnp'' AND l.verbtype=''e'' INTO CURSOR temp1', N'*grel=PCJE
SELECT b.* FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJ'' AND a.class$''fnp'' AND l.verbtype=''e'' INTO CURSOR temp1
1. class=pJ
2. acdfunc=R
3. head class=fnp
4. head verbtype=e


**********
grel Decision tree for acfpair=RV (the adjectival predicate complement family of 3 grel)
SELECT b.grel,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJ'' AND a.class$''fnp'' GROUP BY b.grel

grel	verbtype
PCJE	link			538
PCJN	not link		53
OCJ	not link		162 (octhanptr>0 to object)

*23 reports
SELECT b.grel,b.report,COUNT(*),b.class FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJ'' AND a.class$''fnp'' GROUP BY b.grel,b.report,b.class
*23
SELECT b.report,b.class,COUNT(*),a.class,MIN(b.caseder),MAX(b.caseder) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr ;
	AND b.acfpair=''R'' AND b.class$''pJ'' AND a.class$''fnp'' AND l.verbtype=''e'' GROUP BY b.class,a.class,b.report

*********
Decision Tree for grel=PCJE
SELECT b.report,b.class,COUNT(*),a.class,MIN(b.caseder),MAX(b.caseder) FROM gnt a,gnt b,lexemev l ;
	WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr ;
	AND b.acfpair=''R'' AND b.class$''pJ'' AND a.class$''fnp'' AND l.verbtype=''e'' ;
	GROUP BY b.class,a.class,b.report INTO CURSOR temp1

							class=J  	case	class=p		case
1. head class=f			PNJ (317)	N		PNJP (7)		N has nonparticipial coordinate sibling
												PERIF (116)	N lacks nonparticipial coordinate sibling
2. head class=n			PAJ (38)	A		PAJP (6)		A		
							PNIJ (10)	N
3. head class=p			PCJP (27)	=		PCJPP	 (2)		=case concordant (must be anarthrous)
', NULL, NULL, NULL, N' ', 504, 1, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'OCJ  ', N'adjectival object complement                                                    ', N'PCJN ', 21, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''Jp'' AND a.class$''fnp'' AND b.art='' '' AND a.lemma in (SELECT lemma FROM hlemrepsem WHERE report=''OCJ'') AND a.truepass='' '' INTO CURSOR temp1', N'grel=OCJ adjectival predicate complement
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''Jp'' AND a.class$''fnp'' AND b.art='' '' AND a.lemma in (SELECT lemma FROM hlemrepsem WHERE report=''OCJ'') AND a.truepass='' '' INTO CURSOR temp1
1. class=Jp
2. acdfunc=R
3. anarthrous
4. head class=fnp transitive
5. head active
(6. sibling DO/GO pointed to by octhanptr)
7. head verb is licensed by hlemrepsem.report=OCJ


see sqlnum=189,357
OCJ needs octhanptr pointing to DO/GO
SELECT b.periodcmpl,b.octhanptr,b.* FROM gnt b WHERE b.grel=''OCJ '' AND NOT exist (SELECT s.gntnum FROM gnt s WHERE b.octhanptr=s.gntnum AND b.senp=s.senp AND (s.grel$''DO   ,GO   '' OR s.report=''DOIDN''))

grel=OCJ Decision Tree
SELECT b.report,b.class,b.caseder,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''OCJ'' GROUP BY b.class,b.caseder,b.report,b.caseder

1. accusative adjective
2. participle			OCJ 50
	A.	accusative		OCJP 106
	B.	genitive		OCJPG 6', NULL, NULL, NULL, N' ', 154, 0, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'PCJN ', N'adjectival predicate complement of a nonlink verb                               ', N'PCJN ', 22, NULL, N'grel=PCJN necessary and sufficient conditions
SELECT b.* FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart;
	AND l.verbtype<>''e'' AND b.acfpair=''R'' AND b.art='' '' AND a.class$''fnp'' AND b.report<>''OCJ'' INTO CURSOR temp1
*53
1. class=Jn
2. anarthrous
3. acdfunc=R
4. report<>OCJ
5. head class=fnp
6. head verbtype<>e


grel=PCJN Decision Tree for the 12 reports
SELECT b.report,b.class,a.class,b.art,a.truepass,COUNT(*),MIN(b.case+a.case),MAX(b.case+a.case),COUNT(distinct b.case+a.case),MIN(a.lemma),MAX(a.lemma) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''PCJN'' GROUP BY b.class,a.class,b.art,a.truepass,b.report INTO CURSOR pcnj_rep_distrib
*12
		class hclass	truepass	case	hlemma		report
1. adjective
1A1.	J		f					N						PNJC (12)
1A2A.	J		f		P			N		KALEW		CALNJ* (2)
1A2B.	J		f		P			N		not KALEW	PNJV(11)
1B1.	J		n					A						PAJC (4)
1B2.	J		n					N						PNIJC (1)
1C1.	J		p					=		not KALEW	PCJPC (4)
1C2A.	J		p		P			=		KALEW		CALLJ* (4)
1C2B.	J		p		P			=		not KALEW	PCJPV (1)
2. preposition
2A1A.	p		f					N		h PNJCP		PNJCP (4)
2A1B.	p		f					N		h PNJTX		PNJTX* (7)
2A2A.	p		f		P			N		DIABALLW		CALLP* (1)
2A2B.	p		f		P			N		not DIABALLW	PNJVP (2)

PNJCP and PNJTX ("predicate gerund") are differentiated in a complex way by both their hlmrepsem head licensing and by their conjuncts (the company they keep)

SELECT b.grel,b.report,b.class,a.class,a.truepass,b.art,COUNT(*),MIN(b.case+a.case),MAX(b.case+a.case),COUNT(distinct b.case+a.case) FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND l.verbtype<>''e'' AND b.acfpair=''R'' AND b.report<>''OCJ'' AND b.report<>''CAL'' GROUP BY b.class,a.class,a.truepass,b.art,b.grel,b.report INTO CURSOR pcjn_rep_distrib3
', NULL, NULL, N'These two sql''s show how the 19 reports under grel=PCJ (with acfpair=RV) are organized by
1	head verb is link/not (slinkv)
2	head nonlink verb is passive/not (svoic)
3	call within passive nonlink head verb
4	head class (f/n/p) (hclass)
5	dependent class (J/N/p) where J may include o (class)
6	report case (rcase, N/A/=) (predicate nominative/accusative)

SELECT grel,c.report,c.hclass,count(*),r.rcase,Min(c.class),MAX(class),r.slinkv,svoic FROM reportcc c,report r WHERE c.report=r.report AND r.grel=''PCJ'' GROUP BY grel,hclass,r.roword3,c.report,r.rcase,r.slinkv,svoic INTO CURSOR temp1
SELECT * from temp1 ORDER BY slinkv,svoic,hclass,min_class,rcase,report INTO CURSOR temp2

This breakdown has guided tocoutlin under grel=PCJ (23Jan14)', N' ', 44, 0, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'GEN  ', N'genitive                                                                        ', N'Zs   ', 23, NULL, N'GEN is always genitive or articular genitive except 4 finite GEN,GEN2, and 1 preposition GENPR
SELECT * FROM gnt WHERE grel=''GEN '' AND case='' '' AND art$'' 3''
Either gen or head is always declensional.
A difficult area of grel-differentiatoin is GG between genitive of genitive and appositive of genitive,
	especially when fully concordant.
grel=GEN is primarily classified on the position of the GEN in relation to the article and the head or after the organizer.
There are 4 genitive positions in the articular phrase and two gen types (personal pronoun or other)

GEN Decision Tree	
SELECT 1 as pg,b.report,MIN(a.art),MAX(a.art),COUNT(*) FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr WHERE b.grel=''GEN '' AND b.class<>''O'' GROUP BY b.report;
	union SELECT 2 as pg,b.report,MIN(a.art),MAX(a.art),COUNT(*) FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr WHERE b.grel=''GEN '' AND b.class=''O'' GROUP BY b.report into cursor initialtree

1. class=O possessive
	A.	articular head						class		head class
		1. prearticular			POPRO0	O			NoJA 78
		2. leading				POPRO1	O			NJ 77
		3. trailing				POPRO2	O			NJpB 2614	[uninflected heads are articular]
	B.	3rd art head
		1. leading				POPRE	O			N 3
		2. trailing				POPRN	O			N 9
	C.	anarthrous head		POPRO	O			NoJA 224
	
2. class<>O
	A.	articular head
		1. prearticular			GEN0		NoJ		N 28
		2. leading				GEN1 		NoJp		Np 76 (not pp)
		3. leading				GEN1J 	N			J 2
		4. trailing				GEN2		NoJp f		NoJ 888	
		5. trailing				GEN2N 	NJ			NJ	20	(distal head article)
		6. trailing				GEN2P	p			p 5 both articular, not case concordant
		7. post-organizer		GEN3		N			N 3
		8. EX/APO=gen trail	GENPR	P			J 1	(anarthrous preposition with relative pron OP) 
	B.	anarthrous head		
		1. genitive				GEN		NoJp PBf	NoJAp 830 (not pp) (pJ never has dep with acdfunc=S) 
														(uninflected report=GEN P/B PLJSION/ESOQEN always articular gen)
		2. articular genitive	AGEN		A			N 1
		3. gerund	trailing		GERUN	p			J 1 (gerund has SUBJG with acdfunc=S to distinguish from GEN)
		
*study of the grelsql
SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr  where b.acfpair=''Zs'' AND b.grel=''GEN '' into cursor temp1
*4864 grel=GEN

SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class<>''f'' ;
	left outer join gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' where b.acfpair=''Z'' AND (a.case<>''G'' and (b.case=''G''  or r.case=''G'' and b.class<>''n'') or b.class+b.case=''OG'') into cursor temp2
*4553
*acfpair=Z and class<>n and (case or artcase=G)
*	1. head case<>G 
*	2. class=O
*	3. head class=N and lemma<>OS and leading (17)
SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class<>''f'' ;
	left outer join gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	where b.acfpair=''Z'' AND (a.case<>''G'' and (b.case=''G''  or r.case=''G'' and b.class<>''n'') ;
	or b.class+b.case=''OG'' or a.case+a.class+b.case=''GNG'' and b.lemma<>''OS ''  and b.senrn<a.senrn) into cursor temp2
*4570
SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class<>''f'' ;
	left outer join gnt r on b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'' ;
	where b.acfpair=''Z'' AND (b.case=''G''  or r.case=''G'' ) and b.class<>''n'' ;
	and (a.case<>''G'' or b.class=''O''   or a.case+a.class=''GN'' and b.lemma<>''OS ''  and b.senrn<a.senrn) into cursor temp2
*4570

*3835 over 3/4th of them are simple genitive acdfunc=Z  with nongenitive declensional head.
1. case=G or article case=G and class<>n

SELECT  * FROM temp1 WHERE NOT gntnum in (SELECT gntnum FROM temp2) INTO CURSOR temp3
*294


SELECT * FROM temp3 WHERE class=''O'' INTO CURSOR temp4
*718 are possessive pronoun genitives
SELECT * FROM temp3 WHERE NOT gntnum in (SELECT gntnum FROM temp4) INTO CURSOR temp5
*313 ambiguous
SELECT b.* FROM gnt a,temp5 b WHERE a.gntnum=b.hdptr AND b.gntnum2<a.gntnum2 into cursor temp6
*19 leading  genitives
SELECT * FROM temp5 WHERE NOT gntnum in (SELECT gntnum FROM temp6) INTO CURSOR temp7
*292 ambiguous


*1-2=3 distrib
SELECT a.case,a.caseder,b.case,b.caseder,COUNT(*),MIN(b.gntnum),MAX(b.gntnum),MIN(b.report),MIN(b.class+b.art),MAX(b.class+b.art) FROM temp7 b INNER JOIN gnt a ON a.gntnum=b.hdptr WHERE b.grel=''GEN '' AND NOT b.gntnum in (SELECT gntnum FROM temp2) GROUP BY a.case,a.caseder,b.case,b.caseder into cursor hardgen
GG =1021
other strays 5

*
SELECT a.art as arta,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.case=''G'' AND a.gntnum2<b.gntnum2 WHERE b.class<>''O'' AND b.case=''G'' AND b.acfpair=''Z'' into cursor temp11
*************************************
SELECT a.claustyp as aclaustyp,a.case as acase,r.case as rcase,a.fragment as afragment,a.art as arta,a.artp as artpa,b.* ;
	FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr  AND  a.art$'' 3'' AND a.class$''AJNop'' ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	WHERE  b.acfpair=''Z'' AND b.class$''fpNoJPB'' AND NOT b.report$''EPEXR,GERUN,TCLFT'';
	AND (b.case=''G'' OR b.claustyp=''R'' AND a.senrn<b.senrn OR NOT ISNULL(r.gntnum) AND r.case=''G'') ;
	AND (a.case=''G'' and b.gntnum in (sele gntnum from justreas_xref where justreas=79) or a.case<>''G'') INTO CURSOR temp1
1. acdfunc=Z
2. class=fpNoJPB
3. report<> EPEXR,GERUN,TCLFT
4. case=G or articular case=G or claustyp=R and trailing GEN
5. hclass=AJNop declensional but not personal
6. head anarthrous
7. head case<>G or head case=G (case concordant) and justreas=79
', NULL, NULL, N'
Which reports are articular or with articular heads and what kind of articular (strict, distal, third)? Jan18
SELECT a.art,a.artp,b.art,b.artp,b.report,COUNT(*),r.sartic,r.sarticp,r.artic,r.articp,r.descr,MIN(b.gntnum),MAX(b.gntnum),SPACE(20) as commnt FROM gnt a,gnt b,report r WHERE r.report=b.report AND a.gntnum=b.hdptr AND b.grel=''GEN '' AND a.report>'' '' GROUP BY b.report,a.art,a.artp,b.art,b.artp,r.sartic,r.sarticp,r.artic,r.articp,r.descr INTO dbf tempdbf1
*39
', N' ', 2700, 6, NULL, NULL, True, True, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'APP  ', N'appositive (generally case-concordant trailing substantival modifiers)          ', N'Zs   ', 24, N'
SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' ;
UNION SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2N,GEN3 '' AND a.case+b.case$''GG'' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' '' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N'' UNION SELECT b.gntnum,b.report  FROM gnt a,gnt b,gnt r WHERE a.gntnum=r.hdptr AND r.class=''A'' ;
AND r.dfunc=''J'' AND  b.class=''N'' AND a.gntnum=b.hdptr AND a.case='' '' AND b.acfpair=''Z'' AND r.case=b.case into cursor temp1


SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' ;
UNION SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2N,GEN3 '' AND a.case+b.case$''GG'' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' '' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N'' UNION SELECT b.gntnum,b.report  FROM gnt a,gnt b,gnt r WHERE a.gntnum=r.hdptr AND r.class=''A'' ;
AND r.dfunc=''J'' AND  b.class=''N'' AND a.gntnum=b.hdptr AND a.case='' '' AND b.acfpair=''Z'' AND r.case=b.case into cursor temp1

SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' ;
UNION SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2N,GEN3 '' AND a.case+b.case$''GG'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' '' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N'' UNION SELECT b.gntnum,b.report  FROM gnt a,gnt b,gnt r WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'' AND  b.class=''N'' AND a.gntnum=b.hdptr AND a.case='' '' AND b.acfpair=''Z'' AND r.case=b.case into cursor temp1

SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' ;
UNION SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2N,GEN3 '' AND a.case+b.case$''GG'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' '' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N'' UNION SELECT b.gntnum,b.report  FROM gnt a,gnt b,gnt r WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'' AND  b.class=''N'' AND a.gntnum=b.hdptr AND a.case='' '' AND b.acfpair=''Z'' AND r.case=b.case into cursor temp1

SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' UNION SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2N,GEN3 '' AND a.case+b.case$''GG'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' '' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N''', N'grel=APP (773) 19 reports
*Most grel=APP are declensional (case>'' '') with the small exception of report=APPR for 7 anarthrous EIS appositive to dative IO
*86% nouns and only 2 class=O
*Most grel=APP have declensional heads except for 7 RCLAU and 5 articular prepositions and 1 articular interjection.
*All appositives are trailing.
*All declensional-declensional pairs are case concordant with the head.
*APP with class=J/p/o is not fully concordant (a few regular itimized exceptions. see sqlnum=1990)
*The case of the APPF to the RC matches the rcase of the report of the RC.
SELECT r.rcase,a.caseder,a.report,b.case,b.* FROM gnt a,gnt b,report r WHERE a.gntnum=b.hdptr AND b.grel=''APP'' AND a.class=''f'' AND a.report=r.report

*Here as a distribution of all case-concordant trailing substantival modifiers:
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.case>'' '' AND b.case=a.case AND a.senrn<b.senrn AND b.acfpair=''Z'' INTO CURSOR temp1
*1742
SELECT grel,COUNT(*) FROM temp1 GROUP BY grel
APP	744	5 cases
GEN	980	gen
TCLF	18		nom

*distribution of modifier of a substantival (other than articular) 9959 acfpair=Js-Zs minus articular
SELECT acfpair,grel,COUNT(*),ROUND(COUNT(*)/99.59,0) as pct FROM gnt WHERE acfpair$''Js,Zs'' AND grel<>''A '' GROUP BY acfpair,grel
JANAR 	19%
JAPOS 	14%
JORG		3%
JPPOS 	4%
APP		8%
EPEX		2%
GEN		49%
NPEND	1%
TCLF		1%
JARTX,WSCJ,SSMOC=0

APP Decision Tree
Appositive Outline (decision tree)(acfpair=Z, class=declensional pNOoJA or APPR with EIS), trailing, concordant or conceptually so)

I. non-concordant
1. non-declensional class=P lemma=EIS to a dative IO		APPR		N-P
2. declensional class
	A. nondeclensional head fPI
		1. relative clause head 								APPF		f-NJ
		2. articular concordant
			A. articular prepositional head					APPPR	P-N
			B. articular interjection AMJN head				APPIR		I-N
	B. declensional head - declensional modifier	
		non-concordant (discourse with nominative noun)	APPD		N-N
II. concordant declensional-declensional
1. participles
	A. participial modifier
		1.	ARCWN (like noun APP)
			A. articular											APPM		N-p
			B. anarthrous										APPS		N-p
		1. other participial modifier (like APP)
			A. articular											APPM		N-p
		B. anarthrous											APPU		N-p
	B. participial head
		1. modifier=NJ
			A. anarthrous head								APPNN	p-N
			B.articular head									APPNP	p-NJ
		2. modifier=O											APPOP	p-O
2. pronouns-articles
	A. pronominal modifier									APPO		N-Oo
	B. pronominal head
		1.	relative pronoun head
			A.	noun modifier									APPIN		o-N
			B.	pronoun modifier								APPOR	o-o
		2.  non-relative pronoun	
			A.	modifier=NJ									APPNO 	Oo-NJ
			B.	modifier=o										APPOO 	O-o
	C. article modifier											ART2S		N-A
3. nouns and adjectives
	A. modifier word=head									APP2		NJ-NJ
	B. modifier word<>head									APP		NJ-NJ

grel=EPEX is the appositive APP with class=f/n. grel=TCLF is a speciaized subset of both APP and EPEX.
APP with adjectival/participial/generic pronominal modifier is not fully concordant otherwise it would be grel=JANAR,JAPOS,JPPOS,JORG.
See sqlnum=1990', N'SELECT b.* from gnt a,gnt b where a.gntnum=b.hdptr and b.grel=''APP''
*771
SELECT b.* from gnt a,gnt b where a.gntnum=b.hdptr and b.grel=''APP'' AND b.acfpair=''Z'' AND a.senrn<b.senrn

*5 of the 20 APP reports are not case-concondant, although 4 are conceptually case-concordant.
7 APPR with anarthrous EIS
SELECT a.case,a.lemma,a.class,b.art,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' ''

7 APPF with head RCLAU
SELECT a.* FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' 

6 APPD
SELECT a.case,b.case,a.lemma,b.caseder,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N'' into cursor temp1

6 APPPR uninflected articular head
SELECT a.art,b.* FROM gnt a,gnt b,gnt r WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'' AND  b.class=''N'' AND a.gntnum=b.hdptr AND a.case='' '' AND b.acfpair=''Z'' AND r.case=b.case into cursor temp1

1 APPIR uninflected articular head

SELECT a.case,b.case,b.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' INTO CURSOR temp1
*495 nonGG case-concordant

SELECT a.case,b.case,b.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2P,GEN3 '' AND a.case+b.case$''GG'' INTO CURSOR temp1
*253 GG

*This 6-union gets all 771 grel=APP and only grel=APP but requires GEN (for GG) and 18 TCLF to be excluded.
SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND NOT b.report$''APPD ,APPR,TCLFT,TCLFP '' AND a.case+b.case$''NN,DD,AA,VV,VN,NV'' ;
UNION SELECT b.gntnum,b.report from gnt a,gnt b where a.gntnum=b.hdptr AND b.acfpair=''Z'' AND a.senrn<b.senrn AND b.class<>''O'' AND NOT b.report$''GEN  ,GEN2 ,GEN2N,GEN3 '' AND a.case+b.case$''GG'' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND LEFT(b.lemma,5)$''EIS  ,PROS '' AND b.class=''P'' AND a.class=''N'' AND a.case=''D'' AND b.art='' '' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''Z'' AND b.case>'' '' AND a.claustyp=''R'' ;
UNION SELECT b.gntnum,b.report FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class=''N'' AND b.case=''N'' AND a.case>'' '' AND a.case<>b.case AND a.senrn<b.senrn AND b.caseder=''N'' ;
UNION SELECT b.gntnum,b.report  FROM gnt a,gnt b,gnt r WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'' AND  b.class=''N'' AND a.gntnum=b.hdptr AND a.case='' '' AND b.acfpair=''Z'' AND r.case=b.case into cursor temp1
', NULL, N'8Aug19
Appositives are trailing case-concordant substantival modifiers
1. All appositives are trailing substantival modifiers (acfpair=Z and a.senrn<b.senrn)
2. Appositives are case-concordant or conceptually so.
2a. All appositives (773) are declensional (class=pNOoJA)
	except 7 anarthrous EIS with report=APPR which modify indirect object dative nouns; EIS is conceptually dative.
	(Unparsed class=PMBITC must ordinarily be articular to be substantival modifiers; the only exceptions are report=APPR (7),GENPR (1).
	The many non-declensionals PMBITC that are substantivized by articles never serve as appositives.
2b. All appositive heads are declensional or made declensional by article or relative pronoun in RC.
	The only nondeclensional heads are
		a. 7 RCLAU with report=APPF
		b. 5 articular prepositions with report=APPPR
		c. 1 articular AMJN with report=APP
2c. All 19 appositive reports are case-concordant (a.case=b.case or r.case=b.case or OS case=b.case), 
	except APPR (EIS) and APPD (discourse appositive) which is absolute nominative,
	The definition of case-concordant is extended so that case=N and dfunc=V may is concordant with case=V (for APP and APPTA).
	The reports that are not actually case concordant are APPF, APPPR and APPD.
All trailing case-condordant substantival modifiers are appositives, genitive, this-cleft
SELECT b.acfpair,b.grel,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.dfunc=''S'' AND a.senrn<b.senrn AND a.case>'' '' AND a.case=b.case GROUP BY b.acfpair,b.grel
*APP 774, GEN 980, TCLF 18

Criteria for distinguishing epexetical from appositive: EPEX has class=f/n		APP has class=NJ and occasionally class=AOopP
Criteria for distinguishing trailing J from appositive:	   J full concordance		APP has case concordance (see sqlnum=1980 for full accordance exceptions)
Criteria for distinguishing trailing TCLF from appos:  TCLFT has PN			APP lacks the pred nom.
Criteria for distinguishing trailing GEN from  GG APP: see the 3 default assumptions below and the 157 exceptions in justreas=77,78,79.	


There are 537 non-personal trailing case-concordant GG (APP=252, GEN=285)
SELECT b.* FROM gnt b INNER JOIN gnt a ON  a.gntnum=b.hdptr AND a.senrn<b.senrn AND a.case=''G'' AND a.case=b.case ;
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum AND INLIST(j.justreas,77,78,79);
	WHERE b.acfpair=''Zs'' AND b.class<>''O''  INTO CURSOR gg.
*537 (157, i.e. 26% of them are an exception to the three defaults)
Non-personal trailing APP-GEN are APP 31% to GEN 69% (771-1688 out of 2459)
	
*The three default assumptions to distingush/differentiate between trailing GG concordant non-personal appositives and genitives settle 74% of the 537 reports.
The anarthrous genitive dependent of articular genitive head is assumed to be appositive because of the canon of Apolonius, but exceptionally genitive (justreas=77) (44 APP to 22 GEN).
The genitive case dependent of the anarthrous genitive head is assumed to be appositive, but exceptionally genitive (justreas=79) (201 APP to 124 GEN)
The articular genitive case modifier of the articular head is assumed to be genitive because of the cannon of Apolonius, but exceptionally appositive (jusreas=78) (139 GEN to 7 APP)

Trailing case-concordant with genitive case
SELECT b.grel,COUNT(*),COUNT(distinct b.report) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Zs'' AND a.senrn<b.senrn AND a.case=''G'' AND a.case=b.case GROUP BY b.grel
APP 252 (all POPRO), GEN 980 (695 POPRO, 285 non POPRO)

EPEX (all hclass=Oofn or class=fn)
f-JN*			NJopP-f*
O-No*			
o-NJofn*		oO-o
n-n				NJon-n*

APP (all hclass=NJpPT except those with class=fn) NJpPT-NOoAJp

J-NJ*			NJp-J
N-NOoJAp*	NJpPT-N
P-N*			N-P
T-N*		
p-NJOp*		Np-p
				N-A
				Np-O
				N-o

*how to differentiate the various report=APP from eachother
SELECT hclass,class,report,count(*) FROM reportcc WHERE report in (sele report FROM report WHERE grel=''APP'') GROUP BY hclass,class,report


prepositional dependent
	Np (all of these have a.gend<>b.gend or a.numb<>b.numb) and a.kaigrp=0
		articular b.art=A 
				APPPA (no GEN)
				APPNM has dependent GEN, i.e. ARCWN
		anarthrous b.art=blank
				APPNS has GEN, i.e. ARCWN
				APPNU has no dependent GEN
	pp	APPPP
prepositional head
	p-N/J/O APPNN,APPNP (head is articular/not)
other pronominal dependent
	NO	APPO
	No APPO
NP APPIO
NA ART2S
appositive is nomen class=NJ
	APP
	special condition
		APPD discourse (NN)
		APP2 XbyX (JJ,NN)

non-prepositioal
	
JN	APP
TN APP
NN	APP
PN	APPPR
pN	APPNN,APPNP (head is articular/not)

JJ	APP
pJ	APPNP

**********
JJ	APP
JN	APP
TN APP
NN	APP
NO	APPO
No APPO
NP APPIO
PN	APPPR
pJ	APPNP
pN	APPNN,APPNP (head is articular/not)
pO	APPNP
', N' ', 564, 1, NULL, NULL, NULL, NULL, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'EPEX ', N'epexegetical (finite or infinitive appositive)                                  ', N'Zs   ', 25, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' and b.class$''nf'' AND NOT b.grel$''GEN  ,TCLF '' and a.senrn<b.senrn INTO CURSOR temp1', N'Epexegiticals have class=fn and like appositives have acfpair=Zs and are trailing
They are sometimes superseded by grel=GEN or TCLF.
SELECT grel,COUNT(*) FROM temp1 GROUP BY grel
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' and b.class$''nf'' and a.senrn<b.senrn INTO CURSOR temp1
EPEX 198
GEN	4
TCLF	51

EPEX Decision Tree
1.	clausal epexegitical
	A.	main clause to articular participle
		1.	articular mclau					EPEXP		1	EPXPA
		2.	anarthrous mclau					EPEXQ	3	EPXP
	B.	non-relative clause  to NJP			EPEX		64
	C.	relative clause to NJ					EPEXR	2	(lacks gender agreement for report=JR)	
	D.	relative clause to clause				EPXRF		3
	E.	non-relative claue to pronoun			EPXO		81
2.	infinitival epexegetical
	A.	articular infin to pronoun				EPXON	6
	B.	infin to noun/adjective
		1.	anarthrous infin					EPEXS		30	EPXN
		2.	articular infin to art noun
			A. non-gen article					EPXIA		1	EPXAN
			B. gen article						GEN2I		3	EPXGN
		3.	gen articular infin to anarth noun	GENI		5	EPXHN

EPEXR is an exceptional RCLAU modifier.
Although a RLCAU modifier of a noun always defaults to attributive,
	in these two instances the RP subject is neuter but the RC antecedent/head is not neuter,
	so the gender accord fails for attributive exceptionally.
See sqlnum=1319 
', NULL, NULL, N'14Aug19
acfpair=Zs substantival modifier family
SELECT b.grel,COUNT(*),1 as ord FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Zs'' AND a.senrn<b.senrn GROUP BY b.grel;
	UNION SELECT b.grel,COUNT(*),2 as ord FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Zs'' AND a.senrn>b.senrn GROUP BY b.grel
APP		trailing		766 conceptually concordant
EPEX		trailing		189 f/n otherwise = appositive
TCLF		trailing		74	with pred nom (special subset of APP/EPEX
NPEND	leading	78
GEN		both 		339/4525 genitive
SSMOD	both		12/10 dative/accusative otherwise like GEN 

An epexegical modifier of a substnatival head (acfpair=Zs and grel=EPEX) is a special kind of appositive (following the head) where class=finite or infinitive.
No appositive has class$fn. Appositives are declensional and agree in case with the head.
All appositives and epexegeticals trail their head. If they lead, they are called pendant.
It is not the case that appositives may not have class=fn. They are just called a different name. (criterion for epex: class=f/n)
It is not the case that appositives and epexegeticals may not lead. They are just called a different name. (criterion for app/epex: trailing)
Appositives, epexegeticals and pendants are a matter of terminology and definition, not syntactical restriction.
All three should be understood together as substantival modifiers either of equality or subset.
In general, attributive modifiers are the default (particularly relative clauses and participles and adjectives).
Appositives, epexegetidcals and pendants only exist if they are nouns or otherwise do not qualify as attributives (e.g., SCLAU,MCLAU)


*older details below
Head classes of epexegeticals are declensional but not relative (hclass= NoJp, hclass<>O) and very rarely n or P
Most reports with grel=EPEX (EPEX1-N,EPEXB-J,EPEXN-n,EPEXR-N,EPXIA-N,EPXO-o,GEN2I-N,GENI-N,NAMLN-n) have only one class
but EPX-JNP,EPEXS-JN
Any trailing class-fn modifier of a relative pronoun is attributive and relative, not epexegetical.
No relative clause may be epexegetical if it can be attributive.

EPEX (all hclass=Oofn or class=fn)
f-JN*			NJopP-f*
O-No*			
o-NJofn*		oO-o
n-n				NJon-n*

APP (all hclass=NJpPT except those with class=fn)

J-NJ*			NJp-J
N-NOoJAp*	NJpPT-N
P-N*			N-P
T-N*		
p-NJOp*		Np-p
				N-A
				Np-O
				N-o
6 AUG 19 Decision tree

*Common features of grel=EPEX, all inclusive
All grel=EPEX have 1.) acfpair=Z and 2.) class=f/n and are 3.) trailing (as opposed to leading grel=NPEND).

Differentiation from other grel (TLF, NPEND, GEN, APP)
acfpair=Zs has trailing nonverbal APP, verbal EPEX, TCLF and leading NPEND, SSMOD, and GEN.
 
Although EPEX are trailing appositives like grel=APP, APP excludes class=fn.
The verbal grel=TCLF also have this (Zf), but have the predicate nominative head or head sibling.
Four grel=GEN also have this (Z/f) but they have genitive kaigrp siblings or non-noun heads to distinguish them.
So as it stands, no justreas discriminators or even other reports in rrepderx are needed to isolate grel=EPEX from other grel.
SELECT b.grel,COUNT(*),MIN(b.kaigrp),MIN(b.report),MAX(b.report) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Z'' AND b.class$''fn'' AND a.senrn<b.senrn GROUP BY b.grel

********
SELECT report,class,COUNT(distinct claustyp),COUNT(*),MIN(claustyp),MAX(claustyp) FROM gnt WHERE grel=''EPEX'' GROUP BY class,report
MCLAU		EPEXP
				EPEXQ
RCLAU		EPEXR
				EPEXB
				EPEXF
class=f<>R	EPEX
				EPXO
				', N' ', 216, 0, NULL, NULL, NULL, NULL, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'NPEND', N'nominative pendant                                                              ', N'Zs   ', 26, NULL, NULL, NULL, NULL, N'decision tree for grel=NPEND
class	hclass	report
f		Oo		RPEND (with claustyp=R)
f		N		RPNDN [discontinued 2Dec15]
NJOPp o		NPEND
NOp	O		NPNDO [merged into NPEND 2Oct16]
		Oo		OPEND (with oblique case)
		
SELECT b.report,l.prontyp,a.class,a.lemma,a.case,count(*),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b,lexeme l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr AND LEFT(b.report,2)$''NP,RP''group BY b.report,l.prontyp,a.class,a.lemma,a.case
SELECT b.report,l.prontyp,a.class,a.lemma,a.case,count(*),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b,lexeme l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.grel=''NPEND'' group BY b.report,l.prontyp,a.class,a.lemma,a.case
SELECT b.report,a.class,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''NPEND'' GROUP BY b.report,a.class
Also consider getting rid of phras2=RESUM for pronouns
SELECT hdptr,MAX(phras2),MAX(class) FROM gnt WHERE (report=''DO'' OR grel=''DO'') AND kaigrp=0 AND hdptr>0 AND report<>''DO2''  GROUP BY hdptr HAVING count(*)>1
SELECT class,lemma,count(*) FROM gnt WHERE phras2=''RESUM'' GROUP BY class,lemma
SELECT class,lemma,report,count(*),MIN(gntnum),MAX(gntnum) FROM gnt WHERE phras2=''RESUM'' GROUP BY class,lemma,report

', N' ', 86, 0, NULL, NULL, NULL, NULL, N'2');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'TCLF ', N'this cleft                                                                      ', N'Zs   ', 27, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND (LEFT(a.lemma,7)$''OUTOS  ,EKEINOS'' OR a.lemma=''TIS                 1B    '') AND a.report$''SUBJ ,PNS  '' AND a.senrn<b.senrn AND b.class$''fnpNJ'' AND b.acfpair=''Z'' AND b.case<>''G'' INTO CURSOR temp1', N'grel=TCLFT Decision Tree
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND (LEFT(a.lemma,7)$''OUTOS  ,EKEINOS'' OR a.lemma=''TIS                 1B    '') AND a.report$''SUBJ ,PNS  '' AND a.senrn<b.senrn AND b.class$''fnpNJ'' AND b.acfpair=''Z'' AND b.case<>''G'' INTO CURSOR temp1

1. class=fnpNJ
2. trailing
3. case<>G
4. acdfunc=Z
5. head class=o, lemma=OUTOS,EKEINOS,TIS 1B
6. head report=SUBJ/PNS (14/61)TCLF cuts into both APP and EPEX.

grel=TCLFT Decision Tree
	report		class		head lemma,report
1. TCLFT 70	f	38		PN or sibling PN	OUTOS (63), EKEINOS (3), TIS (8)
				n	10
				NJ	22
2. TCLFP	1	p	1		PN or sibling PN	OUTOS
3, TCLF2	3	f	3		lack sibling PN	OUTOS
				n	1
				
1. lack PN head sibling	TCLF2 (4)
2. has PN head sibling
	A.	class=p			TCLFP (1)
	B.	class=fnNJ		TCLFT (60)				
				
The SUBJ also have sibling PN unless report=TCLF2. The head verb is mostly link.

SELECT b.report,b.class,b.claustyp,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''TCLF '' ;
	 GROUP BY  b.report,b.class,b.claustyp

SELECT l.verbtype,a.truepass,COUNT(*),MIN(v.lemma),MAX(v.lemma),b.report FROM gnt a,gnt b,gnt v,lexemev l WHERE v.gntnum=a.hdptr AND a.gntnum=b.hdptr AND b.grel=''TCLF '' AND v.lemma=l.lemma GROUP BY l.verbtype,a.truepass,b.report
This SQL shows that all TCLFT/TCLFP have head-head verbtype=e
and only the four TCLF2 might have verbtype=t
Suggestion:
1. revert the TCLF2 to EPXO/EPXON
2. This would make the TCLFT constructions clear and not arbitrary.
3. Transfer them back into APP and EPEX and get rid of grel=TCLF.
', NULL, NULL, N'TCLF is basically a specialized EPEX (they both have pronominal heads and acfpair=Zs), only it  involves a link verb and PNS/PNJ.

There are 5 constructions:
SELECT b.report,a.lemma,a.pnsjust,a.report,count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''TCLF'' GROUP BY b.report,a.lemma,a.pnsjust,a.report
', N' ', 75, 0, NULL, NULL, True, True, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'SSMOD', N'substantival modifier of a substantival, other than gen/app                     ', N'Zs   ', 28, N'SELECT b.* FROM  gnt a,gnt b WHERE a.gntnum=b.hdptr AND (b.case=''D'' AND b.class$''NOJ'' OR b.class+b.case=''NA'') AND a.class=''N'' AND b.case<>a.case into cursor temp1', N'SELECT b.* FROM  gnt a,gnt b WHERE a.gntnum=b.hdptr AND (b.case=''D'' AND b.class$''NOJ'' OR b.class+b.case=''NA'') AND a.class=''N'' AND b.case<>a.case into cursor temp1
*22

1. class=NOJ and case=D or class N and case=A
2. not case concordant
3. head class=N
(4. acdfunc=Z)

grel=SSMOD is a fall-through grel for substantival modifiers acfpair=Zs,Js (cannot be XV,Xj,Xb,XP,Bs,CX,Os)
declensional dependents of nouns but not
	attributive (fully concordant)
	genitive (genitive case)
	appositive (case concordant)
	nominative pendent (head pronoun)
	epexegetical (verb head)
	
grel=SSMOD Decision Tree
1. Dative
	A. word=ONOMATI				ONOM
	B. indirect object of verbal noun	IOVN
	C. dative object 					DATN
2. Accusative							SBACC accusative of general reference modifier of a noun.
', N'SELECT b.* FROM  gnt a,gnt b WHERE a.gntnum=b.hdptr AND (b.case=''D'' AND b.class$''NOJ'' OR b.class+b.case=''NA'') AND a.class=''N'' AND b.case<>a.case into cursor temp1
1. case=D and class=N/O/J or case=A and class=N
2. not case concordant
3. head class=N
don''t need acfpair (Zs)
', NULL, N'
All nonconcordant dative/accusative substantival modifiers of nouns are grel=SSMOD (as opposed to genitive GEN and concordant APP)
(order and articular status, like GEN, not relevant)
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.hclass=''N'' AND b.case$''AD'' AND b.acfpair=''Z'' AND a.case<>b.case AND b.grel<>''SSMOD''
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND not(b.hclass=''N'' AND b.case$''AD'' AND b.acfpair=''Z'' AND a.case<>b.case) AND b.grel=''SSMOD''
SELECT b.report,COUNT(*) FROM gnt A,GNT B WHERE a.gntnum=b.hdptr AND b.grel=''SSMOD'' GROUP BY b.report
DATN		5
IOVN		10
ONOM		6
SBACC	1

grel=SSMOD dative/accusative substantival modifiers of nouns (other than the common GEN, APP, NPEND and non declensional EPEX)
	are virtually all dative nonagreeing modifiers of  nouns. They have dative report=IOVN, DATN or ONOM.
The only exception to dative is the accusative ODON with report=SBACC in the fragment in MT 4:15.
SELECT a.word,b.hclass,b.acfpair,b.case,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''SSMOD'' ORDER BY b.report,b.gntnum into cursor ssmod


No other acfpair=Zs are dative or accusative.except APP and NPEND by agreement not by function, (and one odd occurrence of accusative TCLF direct quote).
It is a cleanly defined division of acfpair=Zs.
Although these substantivals all function as PP, they completely lack the adverbial concept common to PP since they either act like complements (IOVN,DATN) or their heads are not verbal nouns (ONOM, BSACC)

Categorically there are no adverbial or adjectival substantive modifiers of heads with substantival head component functions,
	althought there are a few adverbial substantive modifiers of heads with substantival dependent function
	but their heads are verbs or adjectives and they modify their heads in the normal adverbial way as adverbial modifiers of verbs or adjectives. 
All adverbial or adjectival modifiers of heads with substantival head component functions are not substantives.
SELECT b.dfunc,b.acfpair,b.report,b.class,count(*),MIN(b.lemma),MAX(b.lemma) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.lxcat=''S'' AND b.dfunc$''BJ'' AND b.hfunc=''s'' GROUP BY b.dfunc,b.acfpair,b.report,b.class
SELECT b.dfunc,b.acfpair,b.report,b.class,count(*),MIN(b.lemma),MAX(b.lemma) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.lxcat=''S'' AND b.dfunc$''BJ'' AND a.dfunc=''S'' GROUP BY b.dfunc,b.acfpair,b.report,b.class
	
Virtually all substantive modifiers of substantivals are substantival or conjunctive.
The only exceptions are report=BJ (11) and transparent WS complements (report=WC and acfpair=Tb).
SELECT b.dfunc,b.acfpair,b.report,b.class,count(*),MIN(b.lemma),MAX(b.lemma) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.hfunc$''jb'' AND b.lxcat=''S'' GROUP BY b.dfunc,b.acfpair,b.report,b.class
However neither of these heads has a substantivally head component function.

Nouns may modify adjectives that are used substantivally (a.dfunc=S, but b.hfunc=j), and they may modify them with the adverbial concept. They have reprot=''BNJ''
SELECT b.class,b.acfpair,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''BNJ''
However they modify the adjectives adverbially in the normal way with head component function=adjectival (acfpair=Bj), not substantival (acfpair=Bs). 
The only adverbial modifiers of substantival head component functions (acfpair=Bs) have lxclass<>S
SELECT lxcat,class,count(*) FROM gnt WHERE acfpair=''Bs'' GROUP BY lxcat,class

Here is an exhaustive list of grel=SSMOD (very small).
SELECT art,case,* from gnt WHERE grel=''SSMOD''
ONOM is for dative ONOMATI. It falls under the rare grel=SSMOD that are non-genitive, non-agreeing substantival modifiers of substantivals.
Although ONOMATI would be an adverbial concept like BSUBS as a PP (by the name of) if modifying KEKALJMENOS, it is not here adverbial since it modifies a name, a non-verbal head.

The invariable GNTGC coding policy for PP modifying verbal substantival heads adverbially is to make them attributive (acfpair=Js). However this normal method is not available for dative nouns modifying substantivals since by definition nouns may never be adjectival. For this reason, the special, rare category of SSMOD is invented for non-genitive, non-agreeing substantival modifiers of substantivals. The category of SSMOD does not occur in English since SSMOD are all equivalent to PP in English.

report=ONOM is for dative ONOMATI that represents a noun equivalents of PP (by name) that would modify the noun attributively.

report=SBACC is accusative ODON that represents a noun equivalent of the PP (on the travel route) that would modify the noun GJ attributively.
Elliptically it functions as a locative adverbial of the type that would be BSUBS to a verb like KAQJMENOS situated.

report=IOVN,DATN are conceptually dative complements (not adverbial) of verbal nouns. However since genitive is the case for complements of nouns (objective or subjective), these complements fall into the special SSMOD category.
', N' ', 16, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'A    ', N'article                                                                         ', N'A    ', 29, NULL, NULL, N'SELECT * from gnt WHERE grel=''A '' AND NOT (class=''A'' AND acfpair=''Js'') into cursor temp1', N'SELECT * from gnt WHERE grel<>''A '' AND (class=''A'' AND acfpair=''Js'') into cursor temp2', NULL, N'T', 6554, 14, True, True, True, True, N'2');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'JAPOS', N'attributive position attributive                                                ', N'JART ', 30, N'SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.art$''A2'' LEFT OUTER JOIN gnt r ON a.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''J'' WHERE b.acfpair=''J'' AND (b.art=''a'' OR b.art='' '' AND b.senrn<a.senrn AND (ISNULL(r.senrn) OR r.senrn<b.senrn)) into cursor temp1', N'grel=JAPOS all attributives other than A/JORG/JPPOS
SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.art$''A2'' ;
	LEFT OUTER JOIN gnt r ON a.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''J'';
	WHERE b.acfpair=''J'' AND (b.art=''a'' OR b.art='' '' AND b.senrn<a.senrn AND (ISNULL(r.senrn) OR r.senrn<b.senrn))
1. acdfunc=J
2. head articular (but is delstal 4 times)
3. art=a (575)
	or art=blank and leading and
		between article and head	(369)
		or distal head article (4) (all leading grel=A/JPPOS, with articular head, have proximally articular heads.)
JAPOS (attributive with articular head) either has
	1. the second article
	2. or is between the article and the head
	3. or the article is distal (because grel=A/JPPOS lack distally articular heads and JANAR lacks articular heads and JORG and WSCJ are trailing)
SELECT b.grel,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.art$''A2'' AND b.acfpair=''Js'' AND a.senrn>b.senrn AND a.artp='' '' GROUP BY b.grel



SELECT b.report,b.art,b.artp,MIN(a.art),MAX(a.art),a.artp,COUNT(*),b.class,a.class FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''JAPOS'' AND b.acfpair=''J'' AND a.art$''A2'' GROUP BY b.art,b.artp,a.artp,b.report,b.class,a.class into cursor temp1

grel=JAPOS report Decision Tree
1 first position (leading) 										hclass class
	A. proximally articular head, between article and head. 	NJ	BJMPo		J1 (693)
																NJ	p			J1P (75)
																O	J			J1O (1)
	B. distally articular head	(a.artp=blank)					N	J			J1N (4)
2 second position (trailing) with second article
	A. proximally articular head
		1. proximal second article							NJ	oJPM		J2 (324)
																NJo p			J2P (221)
																p	Jp			J2PAR (4)
		2. distal second article (b.artp=blank)				J	P			J2E (1)
																NJ	p			J2PE (6)
	B. distally articular head	(a.artp=blank)					NJ	JP			J2N (8)
																NJ	p			J2PN (11)', NULL, NULL, NULL, N' ', 650, 1, True, True, True, True, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'JPPOS', N'predicate position attributive                                                  ', N'JART ', 31, N'SELECT b.* FROM gnt a,gnt b,gnt r,lexeme l WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''Js'' AND a.gntnum=b.hdptr AND b.acfpair=''J'' AND b.lemma=l.lemma AND (b.senrn<r.senrn OR a.senrn<b.senrn AND l.predpos=''P'') AND b.art='' '' INTO CURSOR temp1', N'grel=JPPOS
SELECT b.* FROM gnt a,gnt b,gnt r,lexeme l WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''Js'' AND a.gntnum=b.hdptr AND b.acfpair=''J'' AND b.lemma=l.lemma AND (b.senrn<r.senrn OR a.senrn<b.senrn AND l.predpos=''P'') AND b.art='' '' INTO CURSOR temp1
1. acdfunc=J
2. anarthrous
3. prearticular or post-head and lemma=predicate position (l.predpos=P)
4. proximally articular head

SELECT l.predpos,b.senrn<r.senrn as pp1,b.* FROM gnt a,gnt b,gnt r,lexeme l WHERE a.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''Js'' AND a.gntnum=b.hdptr AND b.acfpair=''J'' AND b.lemma=l.lemma AND (b.senrn<r.senrn OR a.senrn<b.senrn AND l.predpos=''P'') AND b.art='' '' INTO CURSOR temp1
*338
SELECT pp1,predpos,class,report,COUNT(*) FROM temp1 GROUP BY pp1,predpos,class,report INTO CURSOR temp2

grel=JPPOS report Decision Tree
						class
prearticular			
	predpos=P		oJ		JPPO1 (246)
	predpos=blank	p		JPPOP (1)
						J		JPPON (1)
posthead				oJ		JPPO2	(140)', NULL, NULL, NULL, N' ', 325, 1, True, True, True, True, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'JORG ', N'attributive organizer of an articular head                                      ', N'JART ', 32, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''J'' AND b.class$''fpMP'' AND b.art='' '' AND a.art$''A2'' into cursor temp1', N'grel=JORG 
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''J'' AND b.class$''fpMP'' AND b.art='' '' AND a.art$''A2'' into cursor temp1
1. class=fpMP
2. adcfunc=J
3. anarthrous
4. trailing
5. articular head

SELECT b.report,b.claustyp,b.class,a.artp,count(*),MIN(a.class),MAX(a.class) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.acfpair=''J'' AND b.class$''fpMP'' AND b.art='' '' AND a.art$''A2'' group by b.report,b.claustyp,b.class,a.artp

grel=JORG report Decision Tree
class			hclass head art	report
1. claustyp=R	Np		distal		JRAE (9)
				NJp	prox		JRA (192)
				P		prox		JRPRA (10)
2. claustyp=S	NJB				JOPOA (13)
3. class=p		N					JPA (5) exceptional
4. class=PM	N		distal		JPRPE (5)
				NJ		prox		JPRPA (59)
				p					JPRPY (2)
', NULL, NULL, NULL, N' ', 279, 1, NULL, True, True, True, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'JANAR', N'attributive of an anarthrous head                                               ', N'JANAR', 33, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''J'' AND a.art$'' 3'' AND b.class<>''A'' AND b.lemma<>''WS ''INTO CURSOR temp1', N'grel=JANAR attributive to anarthrous head (other than lemma=WS and the article itself)
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''J'' AND a.art$'' 3'' AND b.class<>''A'' AND b.lemma<>''WS ''INTO CURSOR temp1
1. acdfunc=J
2. class<>A (distinguish from grel=A)
3. lemma<>WS (distinguish from grel=WCSJ)
4. anarthrous head

SELECT b.report,b.art,b.artp,b.claustyp,b.class,COUNT(*),count(distinct b.lemma),min(b.lemma),max(b.lemma) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''J'' AND a.art$'' 3'' AND b.class<>''A'' AND b.lemma<>''WS '' GROUP BY b.report,b.art,b.artp,b.claustyp,b.class INTO CURSOR temp1
*32
SELECT b.report,b.art,b.artp,b.claustyp,b.class,COUNT(*),l.prontyp,l.pronadj,count(distinct b.lemma),min(b.lemma),max(b.lemma) FROM gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND a.gntnum=b.hdptr AND b.acfpair=''J'' AND a.art$'' 3'' AND b.class<>''A'' AND b.lemma<>''WS '' GROUP BY b.report,b.art,b.artp,b.claustyp,b.class,l.prontyp,l.pronadj INTO CURSOR temp1
*48
SELECT b.report,b.art,b.artp,b.claustyp,b.class,a.claustyp,a.class,COUNT(*),count(distinct b.lemma),min(b.lemma),max(b.lemma) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''J'' AND a.art$'' 3'' AND b.class<>''A'' AND b.lemma<>''WS '' GROUP BY b.report,b.art,b.artp,b.claustyp,b.class,a.claustyp,a.class INTO CURSOR temp1
*54
grel=JANAR report Decision Tree
					art-artA		hclass	(prontyp-pronadj)
1. claustyp=R					OoA				JRO (27, trailing RC not separated from head)
													JROD (11, trailing RC separated from head by punctuation)
								P					JRPRP (1)					
								NJp				JR (160, trailing RC)
													JRIN (7, proleptic RC)
2. claustyp=S										JOPOU (5)
3. class=p			blank		NJ					JP (140)
					a-blank	No					J3PN (13)
								O					J3OPN (2)
					a-A			NJo				J3P (69)
								O					J3OP (15)
4. class=PM	lemma=EK	NJo				JGEN	
					blank		NJo				JPREP (119)
					a-blank	NJ					J3N (6)
					a-A			NJ					J3 (43)
					a-A			O					J3O (7)
5. class=o						(R/C)				JORP (31)
6. class=oJ					O					JO (41)
								p					JANP (10)
								o,lemma=OS		JOREL (7)
7. class=J			a-A			O					J3O*
								JNo				J (1132)
8. class=T						N					J (1)
								(claustyp=R)		JNREL (1)
', NULL, NULL, NULL, N' ', 1508, 3, NULL, True, True, True, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'WSCJ ', N'attributive WS taking a complement, anarthrous head                             ', N'JANAR', 34, N'SELECT * FROM gnt WHERE lemma=''WS '' AND dfunc=''J'' into cursor temp1', N'SELECT * FROM gnt WHERE lemma=''WS '' AND dfunc=''J''
1. lemma=WS (could be expanded to other lexeme.wstyp=W)
2. dfunc=J (adjectival WS is always attributive. WS and that family are not used as predicate adjectives. instead predicate WS to finites are adverbial or conjunctive)
The only report in grel=WSCJ is report=WSJ, and so there is no grel Decision Tree for grel=WSCJ.
', NULL, NULL, NULL, N'D', 7, 0, True, True, True, True, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'B    ', N'unparsed adverbial of a verb                                                    ', N'B    ', 42, NULL, NULL, N'SELECT  dfunc,hlxcat,class,periodcmpl,fragment,* from gnt WHERE hlxcat>'' '' AND fragment<>''E'' AND NOT (dfunc=''B'' AND hlxcat=''V'' AND class$''fPMBITC'') AND grel=''B '' into cursor temp1', N'SELECT * from gnt WHERE dfunc=''B'' AND hlxcat=''V'' AND art='' '' AND class$''BMPf'' AND NOT grel$''B    ,NEG  ,OCB  ,PAREN,WSC  ,WST  '' into cursor temp2', N'General adverbials of a verbs (grel=B) are anarthrous and have class=fPMBITC with a verb head. Report 24Jul17 during the grel.grelexcl project.

The diversity of adverbials, and of grel=B within that, and of report=B within that, is staggering.
19% (8170) of NT words are adverbial (dfunc=B). About 98 or 99% of that is adverbial to a verb (acfpair=BV). It does not matter if the verb is finite or not. About 54% of that is grel=B, and about 74% of grel=B is report=B (3818). Report=B is the third largest report.

report	occurrence count
A		5728
OP		3597
B		3537
IMCLA	3211
SUBJ	3016
DO		2762


To say that grel=B and report=B are lopsided is an understatement since there are 20 adverbial grel and 165 adverbial reports (dfunc=B), and 98 of the 165 reports are in grel=B.

Adverbials (dfunc=B) use all 14 classes. The top four classes are prepositional 40%, particles 12%, clauses 11%, adverbs 11% and participles 10%.  However grel=B only uses 7 classes (fPMBITC), omitting declensionals, which go instead in BSUBS, and the infinitives, which go instead in NB and the participles, which go in CIR/GNABS. However report=B only uses class=fPMB. The other 19 reports in grel=B only use 1 class. It seems that possibly the large report=B could be split into three reports: adverb, preposition and clause, but preposition domonates (68%) and clauses and adverbas are 17% and 15% . Anyway, most of the semfunc for report=B cross lxcat. It does little good to multiply report counts merely to reflect dependent and head class. There is probably already too much of that.

In a way, reports are technical (the class plumbing). grel and semfunc are more humanly intuitive. 52 of the 165 adverbial reports have no semfunc, but two thirds of them do. Those 114 reports have 72 semfunc. 11 of the twenty grel require semfunc. Grel=B does not require semfunc, but report=B does. The top four reports requiring semfunc are B (43%), BPIO (9%), CIR (8%) and NEG (8%). So from the semantic perspective adverbs are broken into 72 semfunc and 52 individual reports, which is somewhat better than the 165 reports. The 72 adverbial semfunc are grouped into 23 advtype, which in turn are grouped into six advtype1.

All the adverbial report-semfunc combinations, including blank semfunc, are provided in repsemfunc.dbf with advtype. There are 94 such advtype-semfunc combinations (instead of 72) because some semfunc have more than one type and some semfunc are blank. So the 94 combinations are not especially meaningful.
(They would be meaningful of every adverbial report had a semfunc).

I should just provide a table of semfunc for the other 52 reports, all from the 72 semfunc. Then the number could be reduced from 94 to 72, and advtype could get free from repsemfunc and belong to semfunc? No, that is wrong, it would not work. at least all adverbials fall under one and only one of the 23 advtypes. The number of advtype-report-semfunc combinations are 415, a nearly indigestable number. The 190 number of advtype-grel-semfunc is probably more manegeable. The 99 advtyp,grel is probably even more manageable.  The good 99 number of advtype-grel looks like the bogus 94 number of advtyp+semfunc combinations.

Probably I should pay closer attention to the 23 advtype and possibly develope some more distinctions and use that adverbial classification system in place of the reports. I have worked too hard on multiplying details and not hard enough on supplying integration.




*backup SQL for stats
SELECT dfunc,count(*),ROUND(count(*)/437.47,0) as pct from gnt WHERE class>'' '' AND periodcmpl=''P'' GROUP BY dfunc
SELECT acfpair,count(*),ROUND(count(*)/437.47,0) as pct from gnt WHERE class>'' '' AND periodcmpl=''P'' GROUP BY acfpair
SELECT class,count(*),ROUND(count(*)/38.18,0) as pct FROM gnt WHERE report=''B '' GROUP BY class
SELECT advtype,report,semfunc,count(*),sum(cnt) FROM repsemfunc where report in (sele report FROM report WHERE dfunc=''B'') GROUP BY advtype,report,semfunc
SELECT r2.advtype,r1.grel,r2.semfunc,count(*),sum(r2.cnt) FROM report r1,repsemfunc r2 where r2.report=r1.report AND r1.dfunc=''B'' GROUP BY r2.advtype,r1.grel,r2.semfunc
SELECT r2.advtype,r1.grel,count(*),sum(r2.cnt) FROM report r1,repsemfunc r2 where r2.report=r1.report AND r1.dfunc=''B'' GROUP BY r2.advtype,r1.grel
', N' ', 4074, 11, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'CIR  ', N'circumstantial participle (or predicate adjective conjunct thereof)             ', N'BVV  ', 37, NULL, NULL, N'SELECT b.* from gnt b WHERE NOT (b.class=''p'' AND b.dfunc=''B'' AND b.art='' '' AND (b.case<>''G'' OR b.refadv>0)) AND b.grel=''CIR''  INTO CURSOR temp1', N'SELECT b.* from gnt b WHERE (b.class=''p'' AND b.dfunc=''B'' AND b.art='' '' AND (b.case<>''G'' OR b.refadv>0)) AND b.grel<>''CIR''  INTO CURSOR temp2', N'grel=CIR
Every adverbial participle is anarthrous.
Generally every genitive adverbial participle is genitive absolute (grel=GNABS),
	and every other case adverbial participle is circumstantial (grel=CIR).
There are two exceptions.
1	refadv>0 is for report=CIROG. (a cross between CIR and GNABS but decided in favor of CIR by definition of absolute).
	(This shifts the genitive participle from GNABS where it appears to belong to grel=CIR where it actually belongs)
2	report=FILLG if the head verb is licensed in hlemrepsem (the only adverbial participle not in grel=GNABS/CIR

CIR is essentially a lexical (morphological) grel, given dfunc=B, based on class=p and case<>G.

discriminators between GNABS/CIR and other grel: dfunc=B, class=p
	minor discriminator between GNABS and FILLP: hlemrepsem.report=''FILLP (separates the adverbial participle from its normal home in grel=GNABS)

discriminators between GNABS and CIR:
	case=G/not (the main discriminator between GNABS and CIR)
	refadv (the minor discriminator between GNABS and CIR)
	', N' ', 850, 2, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'GNABS', N'genitive absolute participle                                                    ', N'BVV  ', 38, NULL, NULL, N'SELECT b.* from gnt b WHERE NOT (b.class=''p'' AND b.dfunc=''B'' AND b.art='' '' AND b.case=''G'') AND b.grel=''GNABS''  INTO CURSOR temp1', N'SELECT b.* from gnt b WHERE b.class=''p'' AND b.dfunc=''B'' AND b.art='' '' AND b.case=''G'' AND b.grel<>''GNABS'' AND b.refadv=0 AND NOT exist (sele a.gntnum FROM gnt a,hlemrepsem h WHERE a.lemma=h.lemma AND a.gntnum=b.hdptr AND h.report=''FILLP'') INTO CURSOR temp2', N'grel=GNABS
Every adverbial participle is anarthrous.
Generally every genitive adverbial participle is genitive absolute (grel=GNABS),
	and every other case adverbial participle is circumstantial (grel=CIR).
There are two exceptions.
1	refadv>0 is for report=CIROG. (a cross between CIR and GNABS but decided in favor of CIR by definition of absolute).
	(This shifts the genitive participle from GNABS where it appears to belong to grel=CIR where it actually belongs)
2	report=FILLG if the head verb is licensed in hlemrepsem (the only adverbial participle not in grel=GNABS/CIR
	(This exempts the genitive participle from GNABS)

GNABS is essentially a lexical (morphological) grel, given dfunc=B, based on class=p and case=G.
', N' ', 90, 0, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'PAREN', N'parenthetic                                                                     ', N'BVV  ', 35, NULL, NULL, N'SELECT * from gnt WHERE grel=''PAREN'' and not gntnum in (sele gntnum from tempparen) into cursor temp1', N'sele * from tempparen where grel<>''PAREN'' into cursor temp1', N'grel=PAREN is all adverbial MCLAU to a finite verb (acfpair=BV and class=f)
	plus three specialized sets of adverbial SCLAU to a verb
		that are all collected into cursor tempparen at the beginning of grelval.prg.
All other acfpair=BV with class=f have claustyp=S/Q/R.

3Dec18
I have discovered that 
I have discovered that there is no decision tree or syntxsql.sqlnum for differentiating grel=PAREN from other acfpair=BV and class=f from others like it.
I have discovered that there is no decision tree or syntxsql.sqlnum for differentiating report within grel=PAREN.
Some are indicated as discourse (DPRN1/2) but they lack report.rdiscours and also lack entry in r2report to have a octhanptr point to the discourse.
DPPRN1 is in lemrepsem (with report.rl=R), but these are probably all discourse control verbs in hlemrepsem under report=DD/DI.


*SELECT grel,class,report,claustyp,COUNT(*)  FROM gnt WHERE acfpair=''Zs'' AND class$''fnp'' GROUP BY grel,class,report,claustyp
*I wish I had repderiv back to sort our reports. It is a huge loss in clarity and objectivity
', N' ', 129, 0, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'OCB  ', N'adverbial object complement                                                     ', N'B    ', 41, NULL, NULL, N'SELECT a.lemma,b.* from gnt a,gnt b where a.gntnum=b.hdptr and b.dfunc=''B'' AND (NOT exist (sele h.lemma FROM hlemrepsem h WHERE h.report=''OCB'' AND h.lemma=a.lemma) OR NOT b.octhanptr in (sele gntnum FROM gnt WHERE report=''DO'')) AND b.grel=''OCB '' into cursor temp1', N'SELECT a.lemma,b.* from gnt a,gnt b where a.gntnum=b.hdptr and b.dfunc=''B'' AND exist (sele h.lemma FROM hlemrepsem h WHERE h.report=''OCB'' AND h.lemma=a.lemma) AND b.octhanptr in (sele gntnum FROM gnt WHERE report=''DO'') AND b.grel<>''OCB '' into cursor temp2', N'The VP that takes an object complement (OC) is an elliptical equivalent of the same VP with the infinitive EIMI supplied.
	The DO in the OC construction becomes the infinitival subject in the EIMI-supplied VP.
	And the OC in the OC construction becomes the predicate complent of the link infinitive in the EIMI-supplied construction.
He considered him a threat=he considered him to be a threat.
All substantival and adjectival OC (currently 255 at 25% completed) could be eliminated and converted by supplying the infinitive EIMI.


There are 11 OC reports in 3 grel (3acfpair) with 6 partners forming 19 OC-partner relation pairs.
SELECT acfpair,grel,* from report WHERE grel=''OC'' ORDER BY roword3
SELECT b.grel as partn_grel,b.report as partn_report,a.acfpair,a.grel,a.report,count(*),round(count(*)/2.64,1) as pct,r.descr,s.descr as partn_descr FROM gnt a,gnt b,report r,report s WHERE a.report=r.report AND b.report=s.report AND a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY r.roword3,s.roword3,a.acfpair,a.grel,a.report,b.grel,b.report,r.descr,s.descr INTO CURSOR ocdistrib1

All OC reports have an OC partner (like a distal parent) pointed to by octhanptr. The parterns are B-B, DO-DO, DO-DOP,DO-DOSUN, GO, ID-DOIDN.
Surprisingly OCJP (adjectival participial) is the most frequent OC with 39%.
Two thirds are either OCJP or the plain vinilla substantival DO-OC.



Some oc-partner pairs look peculiar because of attraction in the partner but not in the OC. Here is a breakdown by case.
SELECT b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case,count(*),MIN(b.gntnum) FROM gnt a,gnt b WHERE a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case INTO CURSOR ocdistrib2_wcase

SELECT b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case,count(*),MIN(b.gntnum) FROM gnt a,gnt b WHERE a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY a.grel,a.report,a.caseder,b.grel,b.report,b.caseder,a.case INTO CURSOR ocdistrib1_wcase


', N'D', 21, 0, True, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'BART ', N'articular nondeclensional adverbial                                             ', N'B    ', 40, NULL, NULL, N'SELECT * from gnt WHERE grel=''BART'' AND NOT (art>'' '' AND class$''PMBIGC'' AND dfunc=''B'') into cursor temp1', N'SELECT * from gnt WHERE grel=''BART'' AND (art='' '' OR NOT class$''PMBIGC'' OR dfunc<>''B'') into cursor temp2', NULL, N'D', 7, 0, True, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'IB   ', N'inferential adverbial to infinitive or participle (like MCONJ)                  ', N'B    ', 43, NULL, NULL, N'SELECT * from gnt WHERE not (LEFT(lemma,7)$''KAIPER ,KAITOI ,PRIN   ,WSTE   ,OTI    '' AND dfunc=''B'') AND grel=''IB'' into cursor temp1', N'SELECT * from gnt WHERE LEFT(lemma,7)$''KAIPER ,KAITOI ,PRIN   ,WSTE   '' AND dfunc=''B'' AND grel<>''IB'' into cursor temp2', NULL, N'T', 29, NULL, NULL, True, NULL, NULL, N'2');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'BSUBS', N'declensional adverbial (with case) not participle                               ', N'BSUBS', 39, N'SELECT b.art,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''B'' LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''FILLP'' WHERE a.lxclass=''V'' AND (NOT ISNULL(h.report) AND b.class=''p'' AND b.case=''G''  or b.class$''NOoJA'') into cursor temp1', N'grel=BSUBS adverbial declensionals (mostly except participles)
SELECT b.art,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''B'' LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''FILLP'' WHERE a.lxclass=''V'' AND (NOT ISNULL(h.report) AND b.class=''p'' AND b.case=''G''  or b.class$''NOoJA'') into cursor temp1
1. dfunc=B
2. a.lxcat=V 
3. class=NOoJA
	or	class=p and head verb licenced by hlemrepsem where h.report=FILLP.

Decision Tree is too complex, generally unlicensed and syntactically undifferentiated to produce
SELECT cnt,* FROM report WHERE grel=''BSUBS''
There are 37 different reports
SELECT rcase,COUNT(*) FROM report WHERE grel=''BSUBS'' GROUP BY rcase
N	3
G	12
D	12
A	10

SELECT cnt,* FROM report WHERE grel=''BSUBS'' AND rcase=''D''
99 MEANS		lemrepsem,justreas
47	AGNTD	default,casexcep
43	MANNR	lemrepsem
26	TMPDA 	l.loctmp
11	LOCE		l.verbtype=e
9	GCDAT	parsedinfl.root	
6	FILLD		hlemrepsem
4	CAUSL	lemrepsem
4	TMPDO	l.loctmp, justsreas
3	EXTNT		lemrepsem
2	LOCO		justreas
2	TMPD		l.loctmp
An area of BSUBS with rcase=D that needs justreas help is lemma=OS which has four different reports TMPDO,LOCO,MEANS,AGNTD
SELECT osrcptr,* FROM gnt WHERE dfunc=''B'' AND case=''D'' AND lemma=''OS ''

', N'SELECT * from gnt WHERE NOT (dfunc=''B'' AND hlxcat=''V'' AND (class$''NOoAJ'' OR report=''FILLP'')) AND grel=''BSUBS'' into cursor temp1', N'SELECT * from gnt WHERE  (dfunc=''B'' AND hlxcat=''V'' AND (class$''NOoAJ'' OR report=''FILLP'')) AND grel<>''BSUBS'' into cursor temp2', N'BSUBS are adverbial declensionals of a verb (and the grel name should probably be changed to grel=BDECL
Generally they differentiate from CIR/GNABS by not being participial, but there is one obvious exception FILLG.

SELECT dfunc,acfpair,grel,report,class FROM gnt WHERE dfunc=''B'' AND lxcat=''S'' GROUP BY dfunc,acfpair,grel,report,class
SELECT grel,COUNT(*),class FROM gnt WHERE case>'' '' AND acfpair=''BV'' GROUP BY grel,class
', N' ', 557, 1, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'BP   ', N'adverbial to a preposition                                                      ', N'BP   ', 44, NULL, NULL, N'SELECT * from gnt WHERE NOT (class$''BCJPTf'' AND hlxcat=''P'' AND dfunc=''B'' ) and grel=''BP   '' INTO CURSOR temp2', N'SELECT * from gnt WHERE class$''BCJPTf'' AND hlxcat=''P'' AND dfunc=''B'' AND NOT grel$''BP   ,NEG  ,EVER ,WST  ,ALSEV,MEN  '' INTO CURSOR temp2', N'
distinguishing grel=BP from other grel with acfpair=BP
***********************************************
grel=BP is for adverbial modifiers of a preposition (acfpair=BP)
All grel=BP have acfpair=BP meaning an adverbial modifier of a preposition. There are only 22.
grel=BP is the default catch-all grel for acfpair=BP unless there is a priority grel that takes precedence.

SELECT grel,report,lxcat,acfpair,count(*) FROM gnt WHERE grel=''BP'' GROUP BY grel,report,lxcat,acfpair INTO CURSOR grel_bp

SELECT * from gnt WHERE grel=''BP '' AND hdptr in (sele gntnum FROM gnt WHERE kaigrp>0)

**********
The majority of acfpair=BP are in the special-adverbial-category priority exceptions with grel=:
1 ALSEV for lemma=KAI
2 BC/BCC for adverbials to a conjunct
3 NEG/NECB for negatives
4 WST for WS
5 EVER for AN/EAN
6 MEN for men groups

SELECT grel,report,count(*) FROM gnt WHERE acfpair=''BP'' GROUP BY grel,report INTO CURSOR acfpair_bp


*************** related and somewhat confusing name convention.
BP is also used in report names for adverbial preposition (different from adverbial to a preposition, although the two may overlap somewhat).
Most report=BPxxx are prepositions EIS/PROS substituting for IO, which are neither grel=BP nor acfpair=BP.
SELECT grel,report,lxcat,acfpair,count(*) FROM gnt WHERE report=''BP'' GROUP BY grel,report,lxcat,acfpair INTO CURSOR report_bp

*********************************************************************
The distinction between the 6 reports with grel=BP goes on class
SELECT report,class,hclass,art,count(*),lemma FROM gnt WHERE grel=''BP'' GROUP BY report,class,hclass,art,lemma
APPP		P	8
BBP		J	2
BP			B	7
CEBP		C	3
EMPHP	T	1
NAMLYP	f	1', N' ', 35, 0, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'Bs   ', N'generic adverbial of a substantival                                             ', N'Bs   ', 45, NULL, NULL, N'SELECT * from gnt WHERE not (class$''BCJf'' and hlxcat=''S'' and dfunc=''B'') and grel=''Bs'' into cursor temp2', N'SELECT * from gnt WHERE class$''BCJf'' and hlxcat=''S'' and dfunc=''B'' AND NOT grel$''ALSEV,WST  ,NEG  '' and grel<>''Bs'' into cursor temp2', NULL, N' ', 32, 0, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'Bj   ', N'genieric adverbial of an adjectival                                             ', N'Bj   ', 46, N'SELECT m.cmpr,a.word,a.class,l.wstyp,b.* FROM gnt b,lexeme l,gnt a,lexeme m WHERE a.gntnum=b.hdptr AND a.lemma=m.lemma AND l.lemma=b.lemma AND b.dfunc=''B'' AND a.lxcat$''J'' AND l.wstyp<>''W'' AND b.negmo='' '' AND NOT LEFT(b.lemma,4)$''EAN ,AN  ,KAI '' AND b.class<>''n'' AND b.lemma<>''PLJN'' AND m.cmpr+b.class<>''CP'' INTO  CURSOR temp1
', N'grel=Bj
SELECT m.cmpr,a.word,a.class,l.wstyp,b.* FROM gnt b,lexeme l,gnt a,lexeme m ;
	WHERE a.gntnum=b.hdptr AND a.lemma=m.lemma AND l.lemma=b.lemma AND b.dfunc=''B'' AND a.lxcat=''J'';
	AND l.wstyp<>''W'' AND b.negmo='' '' AND NOT LEFT(b.lemma,4)$''EAN ,AN  ,KAI '' AND b.class<>''n'' ;
	AND b.lemma<>''PLJN'' AND m.cmpr+b.class<>''CP'' INTO  CURSOR temp1
1. dfunc=B
2. head lxcat=J
3. Not negmo, WS, EAN, KAI, infinitive PLJN
4. not preposition of comparative (grel=THAN)

SELECT b.class,b.hclass,b.case,b.report,COUNT(*) FROM gnt b,lexeme l,gnt a,lexeme m ;
	WHERE a.gntnum=b.hdptr AND a.lemma=m.lemma AND l.lemma=b.lemma AND b.dfunc=''B'' AND a.lxcat=''J'';
	AND l.wstyp<>''W'' AND b.negmo='' '' AND NOT LEFT(b.lemma,4)$''EAN ,AN  ,KAI '' AND b.class<>''n'' ;
	AND b.lemma<>''PLJN'' AND m.cmpr+b.class<>''CP'' GROUP BY b.class,b.hclass,b.case,b.report INTO  CURSOR temp2
*13

SELECT b.class,b.hclass,b.case FROM gnt b,lexeme l,gnt a,lexeme m ;
	WHERE a.gntnum=b.hdptr AND a.lemma=m.lemma AND l.lemma=b.lemma AND b.dfunc=''B'' AND a.lxcat=''J'';
	AND l.wstyp<>''W'' AND b.negmo='' '' AND NOT LEFT(b.lemma,4)$''EAN ,AN  ,KAI '' AND b.class<>''n'' ;
	AND b.lemma<>''PLJN'' AND m.cmpr+b.class<>''CP'' GROUP BY b.class,b.hclass,b.case having count(distinct b.report)>1 INTO  CURSOR temp3
(0. proof that these 3 determinants derive the reports of grel=''Bj'')

grel=Bj report Decision Tree
class			case		report	hclass
declensional 
	N			A			BNJAC 1
	N			D			BNJ 12
	o			A			BJA 3
	o			D			BJD 3
	J			A			BJJAC 2
uninflected
	BMPT					BJ 29
	C						CEBJ 2
clausal					BFJ (hclass=J) 4
							BFO (hclass=o) 2', N'SELECT * from gnt WHERE NOT (dfunc=''B'' AND hclass$''Jo'' AND NOT class$''np'')  and grel=''Bj'' into cursor temp1', N'SELECT * from gnt WHERE dfunc=''B'' AND hclass$''Jo'' AND NOT class$''np'' AND NOT grel$''EVER ,WSC  ,MEN  ,ALSEV,WST  ,NEG  ,THAN '' AND grel<>''Bj'' into cursor temp2', NULL, N' ', 56, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'THAN ', N'than (comparative)                                                              ', N'THAN ', 47, N'SELECT * FROM gnt WHERE dfunc=''B'' AND (lemma=''PLJN'' AND hclass$''oJ'' OR class+hclass=''PJ'' AND hdptr in (SELECT a.gntnum FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.cmpr=''C'')) into cursor temp1', N'*grel=THAN
SELECT * FROM gnt WHERE dfunc=''B'' AND (lemma=''PLJN'' AND hclass$''oJ'' OR class+hclass=''PJ'' AND hdptr in ;
	(SELECT a.gntnum FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.cmpr=''C'')) into cursor temp1
1. dfunc=B
2. 	A lemma=PLJN 
	Band hclass=oJ
	or 
2.	A class=P
	B head class=J
	C head comparative l.cmpr=C
	
SELECT class,report,count(*) FROM gnt WHERE dfunc=''B'' AND (lemma=''PLJN'' AND hclass$''oJ'' OR class+hclass=''PJ'' AND hdptr in ;
	(SELECT a.gntnum FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.cmpr=''C'')) group by  class,report into cursor temp1
	
grel=THAN report Decision Tree
class	report
C		THANC
P		THANP', N'SELECT b.acfpair,l.cmpr,a.* from gnt a,gnt b,lexeme l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr AND NOT (b.dfunc=''B'' AND LEFT(b.lemma,5)$''PLJN ,PARA ,UPER '' AND (l.cmpr=''C'' OR l.lemma=''ALLOS '') AND b.acfpair=''Bj'') AND b.grel=''THAN'' into cursor temp1', N'SELECT b.acfpair,l.cmpr,a.* from gnt a,gnt b,lexeme l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.dfunc=''B'' AND LEFT(b.lemma,5)$''PLJN ,PARA ,UPER '' AND (l.cmpr=''C'' OR l.lemma=''ALLOS '') AND b.acfpair=''Bj'' AND b.grel<>''THAN'' into cursor temp2', NULL, N' ', 3, 0, NULL, True, True, True, N'1');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'Bb   ', N'generic adverbial of an adverbial                                               ', N'Bb   ', 48, N'SELECT * FROM gnt WHERE dfunc=''B'' AND (class$''BJPTo'' OR claustyp=''R'') AND hclass$''BC'' AND negmo='' ''  AND lemma<>''WS'' AND lemma<>''AN '' into cursor temp1', N'grel=Bb (and acfpair=Bb)
SELECT * FROM gnt WHERE dfunc=''B'' AND (class$''BJPTo'' OR claustyp=''R'') AND hclass$''BC'' AND negmo='' ''  AND lemma<>''WS'' AND lemma<>''AN ''
*22
1. class=BJPTo or claustype=R
2. dfunc=B
3. lemma<> WS, AN 
4. negmo='' ''
5. head class=BC

SELECT class,hclass,case,COUNT(*),claustyp,report FROM gnt WHERE dfunc=''B'' AND (class$''BJPTo'' OR claustyp=''R'') AND hclass$''BC'' AND negmo='' ''  AND lemma<>''WS'' AND lemma<>''AN '' GROUP BY class,hclass,claustyp,report,case into cursor temp1


SELECT class,hclass,case,COUNT(*),claustyp,report FROM gnt WHERE grel=''Bb'' GROUP BY class,hclass,claustyp,report,case

grel=Bb report Decision Tree 28Sep19. grel=Bb is a subset of acfpair=Bb
class	hclass case claustyp	report
B		B						BBB (3)
J		B		A				BBJA (1)
J		B		D				BBJD (4)
P		B						APPB (2)
T		C						TEBB (3)
f		B				R		RPNDB (2)
o		B		D				BBD (7)', N'SELECT * from gnt WHERE NOT(class$''BJPTfo'' AND hclass$''BC'' AND dfunc=''B'') AND grel=''Bb'' into cursor temp1', N'SELECT * from gnt WHERE class$''BJPTfo'' AND hclass$''BC'' AND dfunc=''B'' AND NOT grel$''EVER ,NEG  ,WST  ''AND grel<>''Bb'' into cursor temp2', NULL, N' ', 23, 0, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'ALSEV', N'KAI/DE/TE as coordinating adverbial                                             ', N'BC   ', 49, N'SELECT * FROM gnt WHERE LEFT(lemma,4)$''KAI ,TE   ,DE   ''and dfunc=''B'' into cursor temp1', N'
SELECT * FROM gnt WHERE LEFT(lemma,4)$''KAI ,TE   ,DE   ''and dfunc=''B'' into cursor temp1
1. lemma=KAI, TE,DE
2. dfunc=B

grel=ALSEV Decision Tree
SELECT lemma,report,hlxcat,COUNT(*) FROM gnt where LEFT(lemma,4)$''KAI ,TE   ,DE   '' AND hlxcat>'' '' and dfunc=''B'' GROUP BY report,hlxcat,lemma
SELECT lemma,report,hlxcat,COUNT(*),MIN(hclass),MAX(hclass),COUNT(distinct hclass),claustyp FROM gnt where LEFT(lemma,4)$''KAI ,TE   ,DE   '' AND hlxcat>'' '' and dfunc=''B'' GROUP BY report,hlxcat,lemma,claustyp
lemma		hlxcat	report
TE			f		ALSTE		2
KAI			f		ALSF		105
KAI			np		ALSV		32
KAI			P		ALSP		26
KAI			S		ALSS		126
KAI			J		ALSJ		30
KAI			B		ALSB		3
DE			B		ALSB		1
DE			S		BAPP		2', N'SELECT * from gnt WHERE grel=''ALSEF'' AND NOT (dfunc=''B'' AND LEFT(lemma,4)$''DE  KAI TE  '') INTO CURSOR temp1', N'SELECT * from gnt WHERE grel<>''ALSEV'' AND dfunc=''B'' AND LEFT(lemma,4)$''DE  KAI TE  '' INTO CURSOR temp2', N'grel=ALSEV
adverbial KAI/DE/TE needs refadv>0
ALSEV is for adverbial KAI,DE,TE 
ALSEV is a subset of coordinating adverbials (class=C and lexeme.conjtyp=Cc (conjtyp1=C) and dfunc=B)
coordinating adverbials are a subset of adverebial conjunctions (class=C and dfunc=B)
ALSEV are all coordinating adverbials, but not all coordinating adverbials are ALSEV
SELECT b.lemma,b.grel,l.conjtyp,COUNT(*) FROM gnt b,lexeme l WHERE b.lemma=l.lemma AND b.dfunc=''B''  AND b.class=''C'' AND l.conjtyp$''cC'' GROUP BY b.lemma,b.grel,l.conjtyp INTO CURSOR coordinating_adverbials
SELECT b.lemma,b.grel,l.conjtyp,COUNT(*) FROM gnt b,lexeme l WHERE b.lemma=l.lemma AND b.dfunc=''B''  AND b.class=''C'' GROUP BY b.lemma,b.grel,l.conjtyp INTO CURSOR adverbial_conjunctions


SELECT dfunc,lemma,count(*) FROM gnt WHERE grel=''ALSEV'' GROUP BY dfunc,lemma
SELECT dfunc,lemma,semfunc,count(*) FROM gnt WHERE grel=''ALSEV'' GROUP BY dfunc,lemma,semfunc into cursor temp1
SELECT grel,lemma,count(*) FROM gnt WHERE dfunc+lemma+semfunc in (sele dfunc+lemma+semfunc FROM temp1) GROUP BY lemma,grel
All adverbial cumulative occurrences are grel=ALSEV and lemma=KAI, DE, TE

SELECT grel,report,semfunc,count(*),MIN(lemma),MAX(lemma) FROM gnt WHERE refadv>0 GROUP BY grel,report,semfunc
SELECT lemma,count(*) FROM gnt WHERE grel=''ALSEV'' GROUP BY lemma

KAI, DE, TE are either
	cumulative coordining conjunctions (with kaigrp>0 and grel=K or BOTH)
	cumulative adverbial (with refadv>0 and grel=ALSEV)
	main conjunctions (with kaigrp=0 and refadv=0 and grel=''MCONJ)
	
SELECT * from gnt WHERE LEFT(lemma,4)$''KAI ,DE  ,TE  '' AND hdptr>0 AND kaigrp=0 AND refadv=0 AND report<>''MCONJ''
SELECT lemma,grel,count(*) from gnt WHERE LEFT(lemma,4)$''KAI ,DE  ,TE  '' AND hdptr>0 GROUP BY lemma,grel

SELECT  dfunc,semfunc,grel,count(*),MIN(lemma),MAX(lemma),count(distinct lemma) from gnt WHERE LEFT(lemma,4)$''KAI ,DE  ,TE  '' AND hdptr>0 GROUP BY dfunc,grel,semfunc
Main or coordinating conjunction has semfunc=ADVERS if DE but semfunc=CUMUL if KAI or TE.

main conjunctive ', N'E', 328, 1, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'WSC  ', N'adverbial WS taking a complement                                                ', N'WSC  ', 50, N'SELECT o.acfpair as acfpairo,o.report as reporto,a.class as classa,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' LEFT OUTER JOIN gnt o on b.gntnum=o.hdptr and o.acfpair=''T'' WHERE b.dfunc=''B''  and NOT isnul(o.gntnum) into cursor temp1
', N'grel=WSC WS (with WS complement) derived without its own acfpair/grel)
SELECT o.acfpair as acfpairo,o.report as reporto,a.class as classa,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' ;
	LEFT OUTER JOIN gnt o on b.gntnum=o.hdptr and o.acfpair=''T'';
	WHERE b.dfunc=''B''  and NOT isnul(o.gntnum) into cursor temp1
*154
1. wstyp=W
2. dependent with acdfunc=T (to eliminate grel=WSC)
3. dfunc=B

SELECT p.report as reportp,a.truepass as truepassa,a.voic as voica,v.verbtype,o.acfpair as acfpairo,o.report as reporto,o.class as classo,o.dfunc as dfunco,a.class as classa,a.dfunc as dfunca,o.case as caseo,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' LEFT OUTER JOIN lexemev v ON v.lemma=a.lemma AND v.lexart=a.lexart;
	LEFT OUTER JOIN gnt o on b.gntnum=o.hdptr and o.acfpair=''T'';
	LEFT OUTER JOIN gnt p ON a.gntnum=p.hdptr AND p.report=''PN'' AND p.case=''N'';
	WHERE b.dfunc=''B''  and NOT isnul(o.gntnum) into cursor temp1
*154
SELECT classa,verbtype,caseo,truepassa,classo,reportp,COUNT(*),MIN(report),MAX(report) FROM temp1 GROUP BY classa,verbtype,caseo,truepassa,classo,reportp HAVING COUNT(distinct report)>1
*0 proof that these 5 determinants (head class, head truepass, head verbtype, object case, sibling report=PN)
	determine report within grel=WSC
SELECT report,classa,verbtype,caseo,truepassa,classo,reportp,COUNT(*) FROM temp1 GROUP BY report,classa,verbtype,caseo,truepassa,classo,reportp
*42

grel=WSC acfpair and report Decision Tree (28Sep19)
head 							obj								acfpair
class truepass	verbtype	case	report			sib		
Jo								NA		WSBJ (14)				Bj
p					tm			NA		WSPTC (19)			BV
		P						NGP	WSPTP (7)
f					e			N		WSVE (47)
n								A		WSVEA (1)
								N		WSVEN (1)
f					gimt		N		WSVN (31)	
fn					tm			AD		WSVO	(16)
fn		P			Tt			N		WSVP (10)
f		P			t			N		WSVPN (2)	PNJV						', N'SELECT o.acfpair,o.report,a.class,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' ;
	LEFT OUTER JOIN gnt o on b.gntnum=o.hdptr and o.acfpair=''T'';
	WHERE b.dfunc=''B''  and NOT isnul(o.gntnum) into cursor temp1
SELECT a.* from gnt a LEFT OUTER JOIN lexeme l on a.lemma=l.lemma AND l.wstyp=''W'' LEFT OUTER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''WC'' WHERE  a.grel=''WSC  '' AND (a.dfunc<>''B'' or ISNULL(b.gntnum)) into cursor temp1', N'SELECT a.* from gnt a INNER JOIN lexeme l on a.lemma=l.lemma AND l.wstyp=''W'' LEFT OUTER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''WC'' WHERE a.dfunc=''B'' AND a.grel<>''WSC  '' AND NOT ISNULL(b.gntnum) into cursor temp2', NULL, N' ', 100, 0, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'WST  ', N'WS not taking a complement (adverbial)                                          ', N'WST  ', 51, N'SELECT o.acfpair,o.report,a.class,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' LEFT OUTER JOIN gnt o on b.gntnum=o.hdptr and o.acfpair=''T'' WHERE b.dfunc=''B''  and isnul(o.gntnum) into cursor temp1', N'SELECT o.acfpair,o.report,a.class,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' ;
	LEFT OUTER JOIN gnt o on b.gntnum=o.hdptr and o.acfpair=''T'';
	WHERE b.dfunc=''B''  and isnul(o.gntnum) into cursor temp1
1. wstyp=W
2. no dependent with acdfunc=T (to eliminate grel=WSC)
3. dfunc=B


SELECT a.class,b.acfpair,b.report,COUNT(*),v.verbtype FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' ;
	LEFT OUTER JOIN gnt o ON b.gntnum=o.hdptr and o.acfpair=''T'';
	LEFT OUTER JOIN lexemev v ON a.lemma=v.lemma and a.lexart=v.lexart ; 
	WHERE b.dfunc=''B''  and isnul(o.gntnum) GROUP BY a.class,b.acfpair,b.report,v.verbtype into cursor temp1
	
SELECT class,verbtype,COUNT(*) FROM temp1 GROUP BY class,verbtype HAVING COUNT(distinct report)>1
*0 proof that head class and verbtype are the determinants for acfpair and report within grel=WST

acfpair and report Decision Tree for grel=WST
class verbtype acfpair report
f				BV	WSTF (2)
np				BV	WSTV (26)
p		e		BV	WSTVE (1)
P				BP	WSTP (25)
N				Bs	WSTS (30)
J				Bj	WSTJ (26)
B				Bb	WSTB (1)', N'SELECT a.* from gnt a LEFT OUTER JOIN lexeme l on a.lemma=l.lemma AND l.wstyp=''W'' LEFT OUTER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''WC'' WHERE  a.grel=''WST  '' AND (a.dfunc<>''B'' or NOT ISNULL(b.gntnum)) into cursor temp1', N'SELECT a.* from gnt a INNER JOIN lexeme l on a.lemma=l.lemma AND l.wstyp=''W'' LEFT OUTER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''WC'' WHERE a.dfunc=''B'' AND ISNULL(b.gntnum) AND a.grel<>''WST'' into cursor temp2


SELECT a.class,b.acfpair,b.report,COUNT(*),v.verbtype FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr;
	INNER JOIN lexeme l ON  l.lemma=b.lemma AND l.wstyp=''W'' ;
	LEFT OUTER JOIN gnt o ON b.gntnum=o.hdptr and o.acfpair=''T'';
	LEFT OUTER JOIN lexemev v ON a.lemma=v.lemma and a.lexart=v.lexart ; 
	WHERE b.dfunc=''B''  and isnul(o.gntnum) GROUP BY a.class,b.acfpair,b.report,v.verbtype into cursor temp1
	
SELECT class,verbtype,COUNT(*) FROM temp1 GROUP BY class,verbtype HAVING COUNT(distinct report)>1
*0 proof that head class and verbtype are the determinants for acfpair and report within grel=WST

acfpair and report Decision Tree for grel=WST
class verbtype acfpair report
f				BV	WSTF (2)
np				BV	WSTV (26)
p		e		BV	WSTVE (1)
P				BP	WSTP (25)
N				Bs	WSTS (30)
J				Bj	WSTJ (26)
B				Bb	WSTB (1)', N'distribution of the kinds of heads grel=WST takes.
WSC takes an WC transitive complement, but WST does not but is dependent of its "complement" head.

SELECT a.acfpair,a.grel,a.report,a.semfunc,b.grel,count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr  AND b.report=''WST'' GROUP BY a.acfpair,a.grel,a.report,a.semfunc,b.grel

T stands for transparent. It is as if this WS were not there (so it is marked as a tependent of the following would=be complement.
In a way both transitive and transparent complement takers are both transparent and transient, but they are coded hierarchically opposite.
The WST is dependent of the "complement" while the WSC is head of the complement. Maybe these two constructions could be integrated instead of separated
(and both be made WST)', N'E', 90, 0, True, True, NULL, NULL, N'2');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'NB   ', N'adverbial infinitive                                                            ', N'NB   ', 52, N'SELECT * FROM gnt WHERE class=''n'' AND dfunc=''B'' into cursor temp1', N'grel=NB adverbial infinitive
SELECT * FROM gnt WHERE class=''n'' AND dfunc=''B'' into cursor temp1
1. class=n
2. dfunc=B

SELECT grel,acfpair,report,COUNT(*) FROM gnt WHERE grel=''NB '' GROUP BY grel,acfpair,report

grel=NB report Decision Tree 25Sep19
			hclass	r.case	verbtype	report
acfpair=BV	fnp		D					NBVD
										NBVF (WS dependent)
					G					NBVG			
							m			NBVM
										NBVP
										NBVW (WSTE/PRIN dependent)
Bb			B							NBB
Bj			J							NBJ
			J							NBJW (WSTE dependent)			
										
SELECT b.lemma,b.class,b.hclass,b.report,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''NB '' GROUP BY b.lemma,b.class,b.hclass,b.report

SELECT b.class,b.hclass,b.report,COUNT(*),d.lemma,r.case,l.verbtype FROM gnt a inner join gnt b ON a.gntnum=b.hdptr AND b.grel=''NB '' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart;
	LEFT OUTER JOIN gnt d ON b.gntnum=d.hdptr and (d.lemma=''WS'' or d.lemma=''PRIN'');
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr AND r.class=''A'' AND r.dfunc=''J'';
	GROUP BY b.class,b.report,b.hclass,d.lemma,r.case,l.verbtype into cursor temp1
	
	
', N'SELECT * from gnt WHERE NOT (class=''n'' AND dfunc=''B'') AND grel=''NB '' into cursor temp1', N'SELECT * from gnt WHERE NOT (class=''n'' AND dfunc=''B'') AND grel=''NB '' into cursor temp2', NULL, N' ', 141, 0, NULL, NULL, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'EVER ', N'ever                                                                            ', N'EVER ', 53, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr  AND LEFT(b.lemma,4)$''EAN ,AN  '' AND b.dfunc=''B'' AND a.class<>''f'' into cursor temp1', N'grel=EVER
SELECT a.class,b.acfpair,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr  AND LEFT(b.lemma,4)$''EAN ,AN  '' AND b.dfunc=''B'' AND a.class<>''f'' into cursor temp1
1. lemma=EAN/AN
2. dfunc=B
3. head class<>f

grel=EVER report Decision Tree
SELECT a.class,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr  AND LEFT(b.lemma,4)$''EAN ,AN  '' AND b.dfunc=''B'' AND a.class<>''f'' group by a.class,b.report into cursor temp1
lemma=EAN/AN, dfunc=B
hclass	report
B		EVERB (5)
C		EVERK (9)
M		EVERP (5)
o		EVERO (36)', N'SELECT dfunc,* from gnt WHERE NOT (dfunc=''B'' AND LEFT(lemma,4)$''AN  ,EAN '' AND hclass<>''f'') AND grel=''EVER'' into cursor temp1', N'SELECT dfunc,* from gnt WHERE dfunc=''B'' AND LEFT(lemma,4)$''AN  ,EAN '' AND hclass<>''f'' AND grel<>''EVER'' into cursor temp2', N'SELECT dfunc,acfpair,grel,report,count(*),MIN(lemma),MIN(gntnum),MAX(gntnum) FROM gnt WHERE LEFT(lemma,4)$''AN  ,EAN  '' GROUP BY dfunc,acfpair,grel,report

adverbial grel=EVER, a trailing dependent,  is only coded for lemma= AN/EAN.
Lexically they have lexical conjtyp=s (subordinator) but are not even counted as markers,
	even though EVER is effectively postpositive (always 2nd or 3rd in its matrix).
The forerunner heads are all conjunctive, adverbial or pronominal markers.
SELECT a.class,a.lemma,l.conjtyp,markertyp,l.interrogat,l.prontyp,MIN(a.dfunc+a.report),MAX(a.dfunc+a.report),MIN(b.lemma),MAX(b.lemma),COUNT(*),COUNT(distinct b.lemma) FROM gnt a,gnt b,lexeme l WHERE l.lemma=a.lemma AND a.gntnum=b.hdptr AND b.grel=''EVER '' GROUP BY a.class,a.lemma,l.conjtyp,l.markertyp,l.interrogat,l.prontyp INTO CURSOR ever_pairs


EVER almost always comes second in the matrix except when preceded by two markers; only markers precede EVER AN/EAN in its matrix.
Postpositives are lexical, not syntactical; there is no attribute for syntactical postpositive; 
there is a syntactical attribute report.ord for trailing modifiers; the two words are not lexically postpositive.
The reason that EVER is in effectively pospositive (marker) position, even though it does not need to be a marker itself,
	is because it is trailing in order but its head are of the type that seldom have dependents, so it is effectively second.
SELECT strucrn,COUNT(*),MIN(a.gntnum) as gntnum  FROM gnt a,hierpair h WHERE a.gntnum=h.subgntnum AND hdptr=h.gntnum AND a.grel=''EVER '' GROUP BY strucrn

Possibly a syntactical/functional postpositive should be developed.

Here is an exploratory distribution of matrix strucrn per report:
SELECT dfunc,grel,report,strucrn,COUNT(*),MIN(a.gntnum) as gntnum  FROM gnt a,hierpair h WHERE a.gntnum=h.subgntnum AND hdptr=h.gntnum GROUP BY dfunc,grel,report,strucrn into cursor temp1
SELECT dfunc,grel,report,MIN(strucrn),MAX(strucrn),SUM(cnt) FROM temp1 GROUP BY dfunc,grel,report INTO CURSOR temp2
BROWSE LAST FOR min_strucrn=2 AND max_strucrn<6
The only other strong candidate for functional postpositive is grel=MEN, but that is always filled by lemma=MEN which is already lexically postpositive.
So there is no strong call to develop a functional postpositive licensing attribute on report.dbf

****** Here is a distribution of the uses of AN/EAN and their positions in the unit.
SELECT dfunc,grel,acfpair,report,lemma,class,unitrn,COUNT(*) FROM gnt WHERE (lemma=''AN '' OR lemma=''EAN '') AND report>'' '' GROUP by dfunc,grel,acfpair,report,lemma,class,unitrn





', N'T', 54, 0, True, True, True, True, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'NEG  ', N'negative                                                                        ', N'NEG  ', 54, NULL, NULL, N'SELECT * from gnt WHERE NOT (negmo>'' '' AND dfunc=''B'' AND case='' '') AND grel=''NEG '' into cursor temp1', N'SELECT * from gnt WHERE negmo>'' '' AND dfunc=''B'' AND case='' '' AND grel<>''NEG '' into cursor temp2', N'grel=NEG is for all class=TCB and negmo>'' ''  and dfunc=B and only for them. It is very well defined.


class	NT occurrences	lexemes
J		325				4			1% adverbial
B		122				10			3% adverbail
T		2742				5			75% adverbial
C		346				6			2% adverbial

So 80%+ of negatives are adverbial and 80% of negatives are adverbial (class=BTC) with grel=NEG, 
	but 1% of the negatives are adverbial adjectives with grel=BSUBS.
10% of negative occurrences are conjunctive. Substantival and adjectival negatives (9%), including all other negative adjectives, have normal grel, not NEG.


SELECT lxclass,count(*) from gnt where negmo>'' '' group by lxclass
SELECT lxclass,count(*) from lexeme where negmo>'' '' group by lxclass
SELECT lxclass,dfunc,count(*),ROUND(count(*)/11.79,0) as pct from gnt where negmo>'' '' AND dfunc>'' '' group by dfunc,lxclass,dfunc

Report Decision Tree for adverbial negatives (negmo>'' '' and dfunc=B).
A	class = J
	report=BACCJ, grel=BSUBS
B	class=BTC
	grel=NEG
	A	hlxcat=P	report=NEGP
	B	hlxcat=S	report=NEGS
	C	hlxcat=P	report=NEGJ
	D	hlxcat=B	report=NEGB
	E	hlxcat=V	report=NEG
		special subsets of acfpair=BV
		A	gnt.interrog=I	QNEG
		B	The negative negates the subordinate clause or circumstantial participle as a whole NEGF

In the negation of the whle VP the negative stands at the beginning of the phrase as a marker rather than in the normal position immediately preceding the verb.

***********************25Mar19 see syntxsql.sqlnum=1924 (OU_to_verb_before_WS_needs_wholestruc_report_NEGF)
Negative coding policy (codpol is integrated with rrepder)
	1 negmo>'' '' (lexical negative) has grel=NEG if and only if lxcat=B/C and dfunc=B (see  negative_grel_by_dfunc_lxcat below)
	2 grel=NEG has report=NEGP, NEGJ, NEGB for head lxcat=P, J, BC respectively, but head lxcat=V has 3 reports: NEG, QNEG, NEGF 
		(grel=NEG itself is not head specified but its report must be specific) (see report_distrib_of_grel_neg below)
		3 NEG is the default for lxcat=B/C and dfunc=B and head lxcat=V
		4 QNEG is for interrog=Ii
		5 NEGF is for whole-structure (gnt.intimlev=W) negative OU preceding WS/KAQWS/KAQO (approximately lexeme.wstyp=W)

This error indicates that the negative with grel=NEG to a verb
	1 has negmo=O
	2 stands immediately before WS/KAQWS/KAQO
	but is not coded as NEGF (with intimlev=W) as per negative coding policy 5 above.


SELECT dfunc,grel,COUNT(*),lxcat FROM gnt WHERE negmo>'' '' AND hdptr>0 GROUP BY dfunc,grel,lxcat INTO CURSOR negative_grel_by_dfunc_lxcat

SELECT b.report,a.lxcat,b.interrog,COUNT(*),MIN(a.class),MAX(a.class),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b ;
	WHERE a.gntnum=b.hdptr AND b.grel=''NEG '' GROUP BY b.interrog,a.lxcat,b.report into cursor report_distrib_of_grel_neg
', N' ', 958, 1, NULL, True, NULL, NULL, N' ');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'MCONJ', N'main conjunction                                                                ', N'MCONJ', 55, NULL, NULL, NULL, NULL, N'GREL=MCONJ  (main conjunction) is classified as conjunctive (dfunc=C).
It is one of the three kinds of conjunctive relations (grel1=MCONJ,SCONJ,CCONJ) main, subordinating, coordinating.
However, no syntax hierarchy/diagramming would be altered if MCONJ were considered adverbial. It is semi-adverbial.
Technically MCONJ still performs a coordinating or subordinating function, e.g. KAI or GAR for KAI and OTI. But the previous conjunct or main clause is in a prior sentence. Therefore, since syntax belings primarily to the sentence, these connections are in the area of referencing rather than in the hierarchy of the sentence diagram. It is possible that refadv could be required coding as adverbial referencing for grel=MCONJ.

', N'T', 1477, 3, NULL, True, NULL, NULL, N'p');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'SCONJ', N'subordinator or interrogative subordinator                                      ', N'SCONJ', 56, NULL, NULL, NULL, NULL, NULL, N'E', 1193, 3, NULL, True, NULL, NULL, N'2');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'K    ', N'coordinating conjunction                                                        ', N'CCONJ', 57, NULL, NULL, NULL, NULL, NULL, N'T', 2868, 6, NULL, True, NULL, NULL, N'p');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'BOTH ', N'both                                                                            ', N'CCONJ', 58, NULL, NULL, NULL, NULL, N'General adverbials of a verb have class=fPMBITC with a verb head.', N'T', 68, 0, NULL, True, NULL, NULL, N'p');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'MEN  ', N'MEN initiating a contrastant list                                               ', N'MEN  ', 59, N'sele * from gnt where lemma=''MEN '' AND hdptr>0 into cursor temp1', N'sele * from gnt where lemma=''MEN '' AND hdptr>0 into cursor temp1
1. lemma=MEN

grel=MEN Decision Tree
sele report,hlxcat,COUNT(*) from gnt where lemma=''MEN '' AND hdptr>0 group by  report,hlxcat into cursor temp1
	hlxcat	report
1.	B	MENB
2.	J	MENJ
3.	P	MENP
4.	S	MENS
5.	V	MENV
', N'SELECT * from gnt WHERE NOT(dfunc=''B'' AND LEFT(lemma,7)$''MENTOI ,MEN    '' AND somegrp>0) AND grel=''MEN '' into cursor temp1', N'SELECT * from gnt WHERE dfunc=''B'' AND LEFT(lemma,7)$''MENTOI ,MEN    '' AND somegrp>0 AND grel<>''MEN '' into cursor temp2', N'Men is unique in being a cross-sentence conjunctive', N'T', 63, 0, NULL, True, NULL, NULL, N'p');

INSERT INTO [grel] ([GREL], [DESCR], [GREL1], [ROWORD], [GRELSQL], [COMMENT2], [GRELINCL], [GRELEXCL], [COMMENT], [INF], [CNT], [PCT], [REQARTIC], [REQARTICP], [REQSARTIC], [REQSARTICP], [ORD]) VALUES (N'BSBRD', N'adverbial subordinate clause of a verb                                          ', N'BVV  ', 36, NULL, NULL, NULL, NULL, NULL, N' ', 893, NULL, NULL, NULL, NULL, NULL, N' ');

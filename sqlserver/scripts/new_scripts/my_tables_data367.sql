INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 12, N'SELECT 000 as cnstnumm,a.gntnum as neghd,a.* FROM gnt a WHERE a.report $''DD   ,PNS  ,SUBJD'' AND a.negmo>'' '' and a.periodcmpl=''P'' into dbf tempdbf1a', N'SELECT 000 as cnstnumm,a.* FROM gnt a WHERE a.report $''DD   ,PNS  ,SUBJD'' AND a.negmo>'' '' and a.periodcmpl=''P'' into dbf tempdbf1a', N'O', N'NO 5 self negating negative with report=DD,PNS,SUBJD is "no" with negmo=O       ', N'SELECT 001 as cnstnumm,a.* FROM gnt a WHERE a.report $''DD   ,PNS  ,SUBJD'' AND a.negmo>'' '' and periodcmpl=''P'' into cursor temp1
All these report=DD,PNS,SUBJD negatives are self negating and do not negate their finite verb heads.
', 10, NULL, 1);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 4, N'SELECT  000 as cnstnumm,a.gntnum as neghd,b.* FROM gnt b INNER JOIN gnt a ON a.isrn+2=b.isrn AND a.is=b.is AND  b.negmo=''M'' AND NOT b.report$''QNEG ,SCONJ,SUBJD'' AND a.lemma=''EI '' AND b.hdptr=a.gntnum into dbf tempdbf1a', N'SELECT  000 as cnstnumm,b.* FROM gnt b INNER JOIN gnt a ON a.isrn+2=b.isrn AND a.is=b.is AND  b.negmo=''M'' AND NOT b.report$''QNEG ,SCONJ,SUBJD'' AND a.lemma=''EI '' AND b.hdptr=a.gntnum into dbf tempdbf1a', N'M', N'NM.4 EI DE MJ elliptical otherwise                                              ', N'SELECT  002 as cnstnumm,a.class,a.word,b.* FROM negrelm b ;
	INNER JOIN gnt a ON a.isrn+2=b.isrn AND a.is=b.is AND  b.negmo=''M'' AND NOT b.report$''QNEG ,SCONJ,SUBJD'' AND a.lemma=''EI '' ;
	into cursor temp1
All 6 of these EI DE MJ otherwise elliptical constructions have DE in the middle (not tested) and m.hdptr=e.gntnum with e.report=OTHRW
The EI MJ is a alternating negative adverbial construction cnstnumm=15 and never permits DE to intervene (It would be confusing)
	becaus the head of EI is a nonverbal trailing conjunct;
	so there is absolutely no confusion between the similar looking constructions.
	

', 7, NULL, 2);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 11, N'SELECT 000 as cnstnumm,a.gntnum as neghd,c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.mvptr AND c.negmo>'' '' AND a.report$''PERIF,PERFN'' INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.mood=''I'' LEFT OUTER JOIN gnt p ON p.is=c.is AND p.isrn+1=c.isrn AND p.lemma=''EI '' LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum AND j.justreas=104 WHERE ISNULL(p.gntnum) AND ISNULL(j.gntnum) into dbf tempdbf1a', N'SELECT 000 as cnstnumm,c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.mvptr AND c.negmo>'' '' AND a.report$''PERIF,PERFN'' INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.mood=''I'' LEFT OUTER JOIN gnt p ON p.is=c.is AND p.isrn+1=c.isrn AND p.lemma=''EI '' LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum AND j.justreas=104 WHERE ISNULL(p.gntnum) AND ISNULL(j.gntnum) into dbf tempdbf1a', N'O', N'NO 4 negative has periphrastic matrix verbid which has indicative head          ', N'negative with a periphrastic mastrix verbid is O negative if the helping verb is indicative.

c=ngative with matrix verb a which is prifrastic 
h=indicative head verb of periphrastic
p=EI right before negative
j=justification reason 104 excluding the editorial period cut-off

SELECT c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.mvptr AND c.negmo>'' '' AND a.report$''PERIF,PERFN'';
	INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.mood=''I'';
	LEFT OUTER JOIN gnt p ON p.is=c.is AND p.isrn+1=c.isrn AND p.lemma=''EI '';
	LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum AND j.justreas=104;
	WHERE ISNULL(p.gntnum) AND ISNULL(j.gntnum)
*13
', 9, NULL, 3);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 8, NULL, N'SELECT 000 as cnstnumm,c.mood,b.gntnum as gntnumb,a.* FROM gnt a,gnt b,gnt c WHERE a.negmo=''O'' AND b.negmo=''M'' AND a.periodcmpl=''P'' and a.hdptr=b.hdptr AND a.hdptr=c.gntnum AND a.isrn+1=b.isrn AND c.mood<>''I'' into dbf tempdbf1a', N'O', N'NO 1 OU MJ subjunctive discordant confirming double negative                    ', N'SELECT 000 as cnstnumm,a.lemma,c.mood,b.* FROM gnt a,gnt b,gnt c ;
	WHERE LEFT(a.lemma,3)$''OU '' AND b.lemma=''MJ '' AND a.periodcmpl=''P'' and a.hdptr=b.hdptr ;
	AND a.mvptr=c.gntnum AND a.isrn<b.isrn AND c.mood<>''I'' into dbf tempdbf1a
*15
SELECT n.*,m.*,000 as cnstnumm,a.lemma,c.mood,b.* FROM gnt a,gnt b,gnt c,negreln n,negreln m;
	WHERE LEFT(a.lemma,3)$''OU '' AND b.lemma=''MJ '' AND a.periodcmpl=''P'' and a.hdptr=b.hdptr ;
	AND a.mvptr=c.gntnum AND a.isrn<b.isrn AND c.mood<>''I'' and a.gntnum=n.gntnum and b.gntnum=m.gntnum ;
	AND n.neghd=m.neghd and n.negreltyp<>''D'' INTO dbf tempdbf1a
*15 This shows that the two negatives have the same head and negate the same head
*	even though those are not explicit conditions of the determinant sql', 17, NULL, 4);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 7, NULL, N'SELECT 000 as cnstnumm,a.lemma,c.mood,b.* FROM gnt a,gnt b,gnt c WHERE LEFT(a.lemma,3)$''OU '' AND b.lemma=''MJ '' AND a.periodcmpl=''P'' and a.hdptr=b.hdptr AND a.mvptr=c.gntnum AND a.isrn<b.isrn AND c.mood=''I'' into dbf tempdbf1a', N'M', N'NM 6 OU MJ indicative discordant confirming double negative                     ', N'SELECT 000 as cnstnumm,a.lemma,c.mood,b.* FROM gnt a,gnt b,gnt c ;
	WHERE LEFT(a.lemma,3)$''OU '' AND b.lemma=''MJ '' AND a.periodcmpl=''P'' and a.hdptr=b.hdptr ;
	AND a.mvptr=c.gntnum AND a.isrn<b.isrn AND c.mood=''I'' into dbf tempdbf1a
*1	
SELECT n.*,m.*,000 as cnstnumm,a.lemma,c.mood,b.* FROM gnt a,gnt b,gnt c,negreln n,negreln m;
	WHERE LEFT(a.lemma,3)$''OU '' AND b.lemma=''MJ '' AND a.periodcmpl=''P'' and a.hdptr=b.hdptr ;
	AND a.mvptr=c.gntnum AND a.isrn<b.isrn AND c.mood=''I'' and a.gntnum=n.gntnum and b.gntnum=m.gntnum AND n.neghd=m.neghd INTO dbf tempdbf1a
*1 This shows that the two negatives have the same head and negate the same head
*	even though those are not explicit conditions of the determinant sql', 1, NULL, 5);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 2, 17, NULL, N'sele 000 as cnstnumm,* from gnt where report=''QNEG'' and periodcmpl=''P'' into dbf tempdbf1a', N'X', N'NX 2 negative with report=QNEG has mood determined by auther, not by matrix verb', NULL, 71, NULL, 6);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 5, NULL, N'sele aa.lemma,a.mvptr,a.hdptr,a.hclass,000 as cnstnumm, b.* from gnt a inner join gnt b ON a.gntnum=b.mvptr and b.report=''SCONJ'' AND b.negmo>'' '' and b.periodcmpl=''P'' inner join gnt aa on aa.gntnum=a.mvptr and aa.lemma<>''FOBEW '' into dbf tempdbf1a', N'M', N'NM 5 negative with report=SCONJ is MJ negative                                  ', N'sele aa.lemma,a.mvptr,a.hdptr,a.hclass,000 as cnstnumm, b.* from gnt a inner join gnt b ;
	ON a.gntnum=b.mvptr and b.report=''SCONJ'' AND b.negmo>'' '' and b.periodcmpl=''P'' ;
	inner join gnt aa on aa.gntnum=a.mvptr and aa.lemma<>''FOBEW '' into dbf tempdbf1a
', 13, NULL, 7);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 9, NULL, N'SELECT distinct 000 as cnstnumm,b.gntnum,b.negmo FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo=''O'' AND b.negmo>'' '' AND b.class=''C'' AND b.lemma<>''MJPOTE'' INTO dbf tempdbf1a', N'O', N'NO 2 negative conjunction follower of O-negative in independent clause is O-nega', N'This construction is not always true for  coordinate conjunctive followers of MJ negatives, e.g. RV 7:16.
SELECT b.* FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo=''O'' AND b.negmo>'' '' AND b.class=''C'' AND b.lemma<>''MJPOTE''
SELECT distinct 000 as cnstnumm,b.gntnum,b.negmo FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo=''O'' AND b.negmo>'' '' AND b.class=''C'' AND b.lemma<>''MJPOTE''
*49


SELECT distinct 000 as cnstnumm,b.gntnum,b.negmo FROM gnt a ;
	INNER JOIN gnt b ON b.negmo>'' '' AND b.dfunc=''C'' AND b.is=a.is AND a.isrn<b.isrn ;
	WHERE a.negmo=''O'' AND a.periodcmpl=''P'' AND b.report<>''SCONJ'' INTO dbf tempdbf1a
*41

SELECT c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.mvptr ;
	WHERE c.dfunc=''C'' AND c.report<>''SCONJ'' AND c.negmo>'' '' AND NOT c.negmo+a.mood$''OI,MN,MP,MS,MM,MO'' into cursor temp1
*10', 49, NULL, 8);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 2, 18, NULL, N'SELECT 000 as cnstnumm, n.* FROM gnt n INNER JOIN gnt m ON n.mvptr=m.gntnum AND NOT n.negmo+m.mood$''OI,MN,MP,MS,MM,MO'' LEFT OUTER  JOIN tempdbf1 t ON n.gntnum=t.gntnum AND t.cnstnumm>0 AND t.cnstnumm<17 WHERE n.negmo>'' '' AND n.periodcmpl=''P'' AND ISNULL(t.gntnum) into dbf tempdbf1a', N'X', N'NX 3 classical negative construction (factual=O, hypothetical=MJ)               ', N'SELECT 000 as cnstnumm,n.* FROM gnt n INNER JOIN gnt m ON n.mvptr=m.gntnum AND NOT n.negmo+m.mood$''OI,MN,MP,MS,MM,MO'';
	LEFT OUTER  JOIN tempdbf1 t ON n.gntnum=t.gntnum AND t.cnstnumm>0 AND t.cnstnumm<17;
	WHERE n.negmo>'' '' AND n.periodcmpl=''P'' AND ISNULL(t.gntnum)
SELECT * FROM cnstpart5 where cnstnum=230

SELECT b.mvptr=p.gntnum,p.senrn-a.senrn,p.word,a.lemma, b.cnstnumm,b.violatnmr1,p.word,p.report,p.class,b.* FROM gnt a INNER JOIN gntneg b ON b.negmo>'' '' AND a.senp=b.senp AND a.senrn+1=b.senrn;
	INNER JOIN gnt c ON b.senp=c.senp AND b.senrn+1=c.senrn AND c.lemma=''WS'' AND a.lemma<>''INA'';
	INNER JOIN gnt p ON p.senp=c.senp AND p.class=''p''  AND p.art='' '' AND b.class=''T''

3 of the classical negativs are OUC WS participle but some uncompleted are MJ WS participle
see unfinished  1P 2:16 MJ WS EPIKALUMMA ECONTES
	which proves that this proposed construction is NOT fixed O mood negative in GNT.', 22, NULL, 9);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 10, NULL, N'SELECT 000 as cnstnumm,o.* FROM gnt o INNER JOIN gnt m ON m.is=o.is AND m.lemma=''MONOS'' AND o.negmo>'' '' AND o.isrn<m.isrn AND m.periodcmpl=''P'' INNER JOIN gnt a ON a.lemma=''ALLA '' AND a.kaigrp>0 AND a.is=o.is AND m.isrn<a.isrn LEFT OUTER JOIN gnt n ON o.is=n.is AND n.negmo>'' '' AND o.isrn<n.isrn AND n.isrn<m.isrn WHERE ISNULL(n.gntnum) AND o.hclass<>''f'' INTO dbf tempdbf1a', N'O', N'NO 3 OU MONON ALLA negating non-finite initial conjunct                         ', N'NEG- MONON- ALLA negating non-finite conjunct.
It turns out that OU/MJ MONON ALLA constructions negating finite conjuncts follow negrul1 and may be either MJ or OU.
But OU MONON ALLA constructions constructions negating nonfinite conjuncts are fixed O negative and usually violate the negative mood rule 1.


n is to eliminate any negative o that is interrupted by another negative n before MONOS
SELECT o.hdptr=o.mvptr,012 as cnstnum,o.* FROM gnt o INNER JOIN gnt m ON m.is=o.is AND m.lemma=''MONOS'' AND o.negmo>'' '' ;
	AND o.isrn<m.isrn AND m.periodcmpl=''P'';
	INNER JOIN gnt a ON a.lemma=''ALLA '' AND a.kaigrp>0 AND a.is=o.is AND m.isrn<a.isrn;
	LEFT OUTER JOIN gnt n ON o.is=n.is AND n.negmo>'' '' AND o.isrn<n.isrn AND n.isrn<m.isrn;
	WHERE ISNULL(n.gntnum) INTO dbf tempdbf1a
*23

SELECT o.hdptr=o.mvptr,012 as cnstnum,o.* FROM gnt o INNER JOIN gnt m ON m.is=o.is AND m.lemma=''MONOS'' AND o.negmo>'' '' ;
	AND o.isrn<m.isrn AND m.periodcmpl=''P'';
	INNER JOIN gnt a ON a.lemma=''ALLA '' AND a.kaigrp>0 AND a.is=o.is AND m.isrn<a.isrn;
	LEFT OUTER JOIN gnt n ON o.is=n.is AND n.negmo>'' '' AND o.isrn<n.isrn AND n.isrn<m.isrn;
	WHERE ISNULL(n.gntnum) AND o.hclass<>''f'' INTO dbf tempdbf1a
*21

MJ MONON also occurs 3 times
	twice in the EI MJ MONON construction 
	and onc in the MJ MONON construction without the alla
But these are definitely distinguished from the OU MONON DE construction

*this expands the negative construction from the independent clause to the sentence, picking up 5 new structures
SELECT o.hdptr=o.mvptr,012 as cnstnum,o.* FROM gnt o INNER JOIN gnt m ON m.senp=o.senp AND m.lemma=''MONOS'' AND o.negmo>'' '' ;
	AND o.senrn<m.senrn AND m.periodcmpl=''P'';
	INNER JOIN gnt a ON a.lemma=''ALLA '' AND a.kaigrp>0 AND a.senp=o.senp AND m.senrn<a.senrn;
	LEFT OUTER JOIN gnt n ON o.senp=n.senp AND n.negmo>'' '' AND o.senrn<n.senrn AND n.senrn<m.senrn;
	WHERE ISNULL(n.gntnum) INTO dbf tempdbf1a
*28', 21, True, 10);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 14, NULL, N'SELECT 000 as cnstnumm, a.word,a.report,c.* FROM gnt a,gnt c WHERE a.gntnum=c.mvptr and c.periodcmpl=''P'' AND NOT a.class$''fnp'' AND c.negmo>'' '' AND c.hdptr>0 into dbf tempdbf1a', N'O', N'NO 9 negative in independent nonverbal fragment (no matrix verb)                ', N'SELECT a.word,a.report,c.* FROM gnt a,gnt c WHERE a.gntnum=c.mvptr AND NOT a.class$''fnp'' AND c.negmo>'' ''
', 2, NULL, 11);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 13, NULL, N'SELECT  000 as cnstnumm,a.* FROM gnt a INNER JOIN gnt c ON a.negmo>'' '' AND a.is=c.is AND a.isrn+1=c.isrn AND c.lemma=''INA ''INNER JOIN gnt e ON e.is=a.is AND e.isrn+1=a.isrn AND NOT LEFT(e.lemma,3)$''EI ,EAN'' where a.report<>''QNEG'' into dbf tempdbf1a', N'O', N'NO 6 ngative before INA is OUC except EI MJ                                     ', N'OUC INA
SELECT e.word,a.* FROM gnt a INNER JOIN gnt c ON a.negmo>'' '' AND a.is=c.is AND a.isrn+1=c.isrn AND c.lemma=''INA '';
	INNER JOIN gnt e ON e.is=a.is AND e.isrn+1=a.isrn AND NOT LEFT(e.lemma,3)$''EI ,EAN'' where a.report<>''QNEG''

Old NEGF

SELECT  * FROM gnt WHERE report=''NEGF''

SELECT  000 as cnstnumm,* FROM gnt WHERE report=''NEGF'' into dbf tempdbf1a

SELECT e.word,g.cnstnumm,m.mood+a.negmo$''IO,NM,PM,SM,MM,OM'' as nmr1,m.mood,b.word,b.art,b.report,b.hclass,a.dfunc,a.* ;
	FROM gnt a INNER JOIN gnt b ON a.is=b.is AND a.isrn+1=b.isrn ;
	AND a.negmo>'' '' AND (b.report=''SCONJ'' Or b.report=''WS'' OR b.rptr>0 AND b.class=''o'') INNER JOIN gnt m ON m.gntnum=b.mvptr;
	INNER JOIN gntneg g ON a.gntnum=g.gntnum ;
	INNER JOIN gnt e ON e.is=a.is AND e.isrn+1=a.isrn AND NOT LEFT(e.lemma,4)$''EI  ,EAN ,INA '' ;
	WHERE a.dfunc=''B'' AND a.report<>''QNEG'' ORDER BY b.report
*17
OUC INA 2
OUC WS subj/participle 3', 2, NULL, 12);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 3, NULL, N'SELECT 000 as cnstnumm,b.* FROM gnt b INNER JOIN gnt a ON a.is=b.is AND a.isrn+1=b.isrn AND LEFT(a.lemma,3)$''EI '' AND  a.hdptr=b.hdptr AND a.hclass=''f'' WHERE b.lemma=''MJ'' into dbf tempdbf1a', N'M', N'NM.3 EI MJ negates finite verb                                                  ', N'At one time I had a good reason for breaing EI MJ into 2 constructions, but now no longer remember why

SELECT  015 as cnstnum,a.class,a.word,b.* ;
	FROM negrelm b INNER JOIN gnt a ON a.isrn+1=b.isrn AND a.is=b.is AND  b.negmo=''M'' ;
	AND NOT b.report$''QNEG ,SCONJ,SUBJD'' AND LEFT(a.lemma,3)$''EI ,EAN,INA'' into cursor temp1
', 7, NULL, 13);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 16, NULL, N'SELECT 000 as cnstnumm,y.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.class$''pn'' INNER JOIN gnt x ON x.mvptr=a.gntnum AND x.negmo>'' '' INNER JOIN gnt y ON y.mvptr=b.gntnum AND y.negmo>'' '' AND y.class=''J'' into dbf tempdbf1a', N'O', N'NO 11 concordant confirming double neg adjective follower fixed OU on head-dep  ', N'*concordant double negative adjective fixed OU on head-dep

SELECT 000 as cnstnumm,y.* FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.class$''pn'';
	INNER JOIN gnt x ON x.mvptr=a.gntnum AND x.negmo>'' '';
	INNER JOIN gnt y ON y.mvptr=b.gntnum AND y.negmo>'' '' AND y.class=''J'' into dbf tempdbf1
	




SELECT distinct 000 as cnstnumm,b.* FROM negreln n INNER JOIN gnt a ON a.gntnum=n.gntnum INNER JOIN gnt b ON b.is>0 AND b.negmo>'' '' AND b.is=a.is AND a.isrn<b.isrn INNER JOIN negreln m ON b.gntnum=m.gntnum INNER JOIN gnt x ON x.gntnum=a.mvptr INNER JOIN gnt y ON y.gntnum=b.mvptr AND x.gntnum=y.hdptr AND y.class$''np''LEFT OUTER JOIN gnt i ON i.negmo>'' '' AND i.is=b.is AND a.isrn<i.isrn AND i.isrn<b.isrn WHERE ISNULL(i.gntnum) AND NOT (n.neghd=m.neghd OR a.hdptr=b.hdptr) AND b.class=''J'' INTO dbf tempdbf1a
*3


SELECT distinct a.gntnum,m.*,b.negmo,a.word,b.word,a.bkchapvers,y.class,y.dfunc,y.gunitaryv FROM negreln n ;
	INNER JOIN gnt a ON a.gntnum=n.gntnum INNER JOIN gnt b ON b.is>0 AND b.negmo>'' '' AND b.is=a.is;
	AND a.isrn<b.isrn INNER JOIN negreln m ON b.gntnum=m.gntnum ;
	INNER JOIN gnt x ON x.gntnum=a.mvptr INNER JOIN gnt y ON y.gntnum=b.mvptr AND x.gntnum=y.hdptr AND y.class$''np'';
	LEFT OUTER JOIN gnt i ON i.negmo>'' '' AND i.is=b.is AND a.isrn<i.isrn AND i.isrn<b.isrn;
	WHERE ISNULL(i.gntnum) AND NOT (n.neghd=m.neghd OR a.hdptr=b.hdptr) AND b.class=''J'' INTO CURSOR temp3
3
*change this from follower to fixed O
SELECT distinct 000 as cnstnumm,b.gntnum,b.negmo FROM gnt b INNER JOIN gnt a ON a.negmo>'' '' AND a.is=b.is AND a.isrn<b.isrn AND b.negmo>'' '' AND a.negmo=''O'' AND b.class=''J'' INNER JOIN negreln n ON a.gntnum=n.gntnum INNER JOIN negreln m ON b.gntnum=m.gntnum AND n.neghd<>m.neghd INTO dbf tempdbf1a
*7

SELECT distinct 000 as cnstnumm,b.gntnum,b.negmo FROM gnt b INNER JOIN gnt a ON a.negmo>'' '' AND a.is=b.is AND a.isrn<b.isrn AND b.negmo>'' '' AND a.negmo=''O'' AND b.class=''J'' INNER JOIN negreln n ON a.gntnum=n.gntnum INNER JOIN negreln m ON b.gntnum=m.gntnum AND n.neghd<>m.neghd INTO dbf tempdbf1a

SELECT c.artp,c.* FROM gnt c INNER JOIN gnt a ON c.senp=a.senp AND c.senrn+1=a.senrn AND a.class=''f'' ;
	INNER JOIN gnt b ON c.senp=b.senp AND a.senrn+1=b.senrn AND b.class$''pn'' AND c.class=''J'' AND c.case$''GDA'' AND b.gntnum=c.mvptr AND c.negmo>'' ''
*1 old ', 2, NULL, 14);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 27, NULL, N'SELECT 000 as cnstnumm,* FROM gnt WHERE negmo>'' '' AND kaigrp=gntnum AND periodcmpl=''P'' and hdptr>0 and class=''J'' into dbf tempdbf1a', N'1', N'NC 2 lead negative adjective conjunct in EI MJ constr is self negating          ', NULL, 4, NULL, 15);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 29, NULL, N'SELECT distinct 000 as cnstnumm,b.gntnum,b.negmo FROM gnt b INNER JOIN corresp c ON c.subgntnum=b.gntnum AND c.prox>''1'' AND b.negmo>'' '' AND b.periodcmpl=''P'' AND b.dfunc$''CB'' into dbf tempdbf1a', N'1', N'NS 1 negatives negate their distal non superior conjunct (negreltyp=D)          ', N'SELECT b.dfunc,b.* FROM gnt b INNER JOIN corresp c ON c.subgntnum=b.gntnum AND c.prox>''1'' AND b.negmo>'' '' AND b.periodcmpl=''P'' AND b.dfunc$''CB'';
	LEFT OUTER JOIN negreln n ON n.gntnum=b.gntnum AND n.neghd=c.gntnum WHERE ISNULL(n.gntnum)
*0
distlhd are properly coded on the negatives so that they put prox=2/3 on corresp and identify the negated distal superiors,
	as opposed to the other cojunct sibligns that are not negated by the negative.
We prove  that these coordinate constructions are alternating positive negative.

SELECT a.kaigrp,COUNT(*)as cnt1 FROM gnt b ;
	INNER JOIN corresp c ON c.subgntnum=b.gntnum AND c.prox>''1'' AND b.negmo>'' '' AND b.periodcmpl=''P'' AND b.dfunc$''CB'';
	INNER JOIN gnt a ON a.gntnum=c.gntnum GROUP BY a.kaigrp INTO CURSOR temp1
SELECT a.kaigrp,a.cnt1,COUNT(*) FROM temp1 a,gnt b;
	WHERE a.kaigrp=b.kaigrp AND b.dfunc<>''C'' GROUP BY a.kaigrp,a.cnt1


', 10, NULL, 16);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 30, NULL, N'SELECT distinct 000 as cnstnumm,c.gntnum,c.negmo,a.mood FROM gnt c INNER JOIN gnt a ON a.gntnum=c.mvptr AND c.negmo>'' '' AND c.dfunc$''BC'' INNER JOIN gnt b ON c.is=b.is AND b.kaigrp=b.gntnum INNER JOIN hierpair i ON i.gntnum=a.gntnum AND i.subgntnum=b.gntnum INNER JOIN negreln m ON m.gntnum=c.gntnum LEFT outer JOIN hierpair h ON h.gntnum=b.gntnum AND h.subgntnum=c.gntnum LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum AND n.neghd=c.hdptr WHERE ISNULL(h.gntnum) AND ISNULL(n.gntnum) INTO dbf tempdbf1a', N'1', N'NS 2 negatives negate their non distal  non superior conjunct (negreltyp=E)     ', N'SELECT t.cnstnumm,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.neghd=a.hdptr;
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=a.gntnum;
	WHERE a.negmo>'' '' AND a.hdptr>0 AND a.periodcmpl=''P'' AND ISNULL(n.gntnum) into cursor notneghead
*58 negatives do not negate to their head

SELECT t.cnstnumm,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.neghd=a.hdptr;
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=a.gntnum;
	WHERE a.negmo>'' '' AND a.hdptr>0 AND a.periodcmpl=''P'' AND ISNULL(n.gntnum) AND ISNULL(t.gntnum) into cursor notneghead
*26 of them are in special constructions
SELECT t.cnstnumm,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.neghd=a.hdptr;
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=a.gntnum;
	WHERE a.negmo>'' '' AND a.hdptr>0 AND a.periodcmpl=''P'' AND ISNULL(n.gntnum) AND ISNULL(t.gntnum) into cursor notneghead
*32 of them are not in special constructions

*the nonspecial violations all negreltyp=E nonsuperior nondistal negated (need to be added to the special constructions 1-30)

SELECT * FROM negreln WHERE gntnum in (SELECT gntnum FROM notneghead)

n the negator row of negrel c 
	that negates b the nonsuperior conunct
	which is a subordinate of the matrix verb a of c.
c the GNT negative
h the test to see that negated b is a subordinate of matrix verb a
i the test to make sure that c is not a subordinate of b.

SELECT a.report as reporta,b.isrn-c.isrn,c.negmo,c.report,c.word,b.word,b.kaigrp,n.* FROM negreln n ;
	INNER JOIN gnt b ON b.gntnum=n.neghd AND b.kairn<3 AND b.kairn>0 ;
	INNER JOIN gnt c ON c.gntnum=n.gntnum AND EMPTY(c.distldep);
	INNER JOIN gnt a ON a.gntnum=c.mvptr;
	INNER JOIN hierpair h ON h.gntnum=a.gntnum AND h.subgntnum=b.gntnum;
	left outer join hierpair i on c.gntnum=i.subgntnum and b.gntnum=i.gntnum where ISNULL(i.gntnum) into cursor temp1
*The 36  nonsuperior nondistal conjunct negators (negreltyp=E, but without using that fact, but assuming negrel)
*the basic idea of this rule is that negreltyp=DE are the only nonsuperior negated (all conjuncts) and E is nondistal.
*the defect with this strategy is that we want to find the 36 hits from determinants without using the choices made in negreln.
 SELECT n.* FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum AND c.distldep='' '';
		left outer join hierpair i on n.gntnum=i.subgntnum and n.neghd=i.gntnum where ISNULL(i.gntnum)
*36



*This SQL only uses negreln n as a weed-out for removing negatives that negate their head
	because the feature of 
*negren m is a display table, not a condition.
c the negative
a the matrix verb of the negative
b the negated nonsuprior conjunct
n the weed-out negreln to remove all negators that negate their head
m a display negreln for c
h the proof that b is subordinate to a
i the proof that c is not subordinate to b
SELECT distinct m.*,c.negmo FROM gnt c ;
	INNER JOIN gnt a ON a.gntnum=c.mvptr AND c.negmo>'' '' AND c.dfunc$''BC'';
	INNER JOIN gnt b ON c.is=b.is AND b.kaigrp=b.gntnum;
	INNER JOIN hierpair i ON i.gntnum=a.gntnum AND i.subgntnum=b.gntnum;
	INNER JOIN negreln m ON m.gntnum=c.gntnum;
	LEFT outer JOIN hierpair h ON h.gntnum=b.gntnum AND h.subgntnum=c.gntnum ;
	LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum AND n.neghd=c.hdptr;
	WHERE ISNULL(h.gntnum) AND ISNULL(n.gntnum) INTO CURSOR temp36
*36
SELECT distinct c.gntnum,c.negmo,a.mood,b.gntnum FROM gnt c ;
	INNER JOIN gnt a ON a.gntnum=c.mvptr AND c.negmo>'' '' AND c.dfunc$''BC'';
	INNER JOIN gnt b ON c.is=b.is AND b.kaigrp=b.gntnum;
	INNER JOIN hierpair i ON i.gntnum=a.gntnum AND i.subgntnum=b.gntnum;
	INNER JOIN negreln m ON m.gntnum=c.gntnum;
	LEFT outer JOIN hierpair h ON h.gntnum=b.gntnum AND h.subgntnum=c.gntnum ;
	LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum AND n.neghd=c.hdptr;
	WHERE ISNULL(h.gntnum) AND ISNULL(n.gntnum) INTO CURSOR temp36
*36
', 31, NULL, 17);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 26, NULL, N'SELECT 000 as cnstnumm,n.*,a.negmo FROM negreln n,gnt a WHERE a.gntnum=n.gntnum AND n.negreltyp$''MG'' INTO dbf tempdbf1a', N'1', N'NC 1 negtives that negate conjunct matrix verb or grandfather instead of head   ', NULL, 7, NULL, 18);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 4, 31, NULL, N'SELECT distinct 000 as cnstnumm,c.gntnum,c.negmo,v.class FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum LEFT OUTER JOIN gnt v ON v.gntnum=n.neghd AND v.class$''fnp'' AND c.isrn+1=v.isrn AND c.negmo+v.mood$''OI,MN,MP,MS,MM,MO'' WHERE NOT ISNULL(v.gntnum) INTO dbf tempdbf1a', N'1', N'NV 1 negative immediately before negated verb following negmorul=1              ', N'SELECT 032 as cnstnumm,a.* FROM gnt a ;
	INNER JOIN gnt b ON a.periodcmpl=''P'' AND a.negmo>'' '' AND b.class$''fnp'' AND a.is=b.is ;
	AND a.isrn+1=b.isrn AND a.hdptr=b.gntnum AND a.negmo+b.mood$''OI,MN,MP,MS,MM,MO'' ;
	LEFT OUTER  JOIN negreln n ON a.gntnum=n.gntnum AND n.neghd=b.gntnum
This is confirmation that the neg-verb always negates the immediatly following verb if it is concordant.
', 537, NULL, 19);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 4, 32, NULL, N'SELECT distinct 000 as cnstnumm,c.gntnum,c.negmo,v.class FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum LEFT OUTER JOIN gnt v ON v.gntnum=n.neghd AND v.class$''fnp'' AND c.isrn+1<v.isrn AND c.negmo+v.mood$''OI,MN,MP,MS,MM,MO'' WHERE NOT ISNULL(v.gntnum) INTO dbf tempdbf1a', N'1', N'NV 2 negative before negated verb but not immediately, following negmorul=1     ', N'SELECT 033 as cnstnumm,c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.hdptr AND a.kaigrp>0 AND c.negmo>'' '' AND c.periodcmpl=''P'' AND c.isrn<a.isrn;
	INNER JOIN gnt m ON m.gntnum=c.mvptr AND m.mood+c.negmo$''IO,NM,PM,SM,MM,OM'' INTO CURSOR temp1
', 127, NULL, 20);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 4, 33, NULL, N'SELECT distinct 000 as cnstnumm,c.gntnum,c.negmo,v.class FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum INNER JOIN gnt m ON m.gntnum=c.mvptr AND m.class$''fnp'' LEFT OUTER JOIN gnt v ON v.gntnum=n.neghd AND NOT v.class$''fnp'' AND c.isrn<v.isrn AND v.kaigrp>0 AND c.negmo+m.mood$''OI,MN,MP,MS,MM,MO'' WHERE NOT ISNULL(v.gntnum) INTO dbf tempdbf1a', N'1', N'Nc 1 negative before nonverb negated conjunct, following negrmoul=1             ', NULL, 73, NULL, 21);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 1, NULL, N'SELECT 000 as cnstnumm,b.* FROM gnt b INNER JOIN gnt a ON a.is=b.is AND a.isrn+1=b.isrn AND a.lemma=''INA '' WHERE b.lemma=''MJ'' AND b.class<>''J'' into dbf tempdbf1a', N'M', N'NM 1 INA MJ                                                                     ', NULL, 36, NULL, 22);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 2, NULL, N'SELECT 000 as cnstnumm,b.* FROM gnt b INNER JOIN gnt a ON a.is=b.is AND a.isrn+1=b.isrn AND LEFT(a.lemma,3)$''EI '' AND  a.hdptr=b.hdptr AND a.hclass<>''f'' WHERE b.lemma=''MJ'' into dbf tempdbf1a', N'M', N'NM.2 EI MJ negates conjunct other than finite verb                              ', NULL, 25, True, 23);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 15, NULL, N'SELECT 000 as cnstnumm,o.* FROM gnt o INNER JOIN gnt h ON h.gntnum=o.mvptr INNER JOIN gnt hh ON hh.gntnum=h.mvptr AND hh.mood=''I'' AND o.negmo>'' '' LEFT OUter JOIN gnt e ON e.is=o.is AND e.isrn+1=o.isrn AND LEFT(e.lemma,3)$''EI ,EAN,INA'' WHERE ISNULL(e.gntnum) AND (h.isrn<hh.isrn AND hh.isrn<o.isrn) OR (h.isrn>hh.isrn AND hh.isrn>o.isrn) into dbf tempdbf1a', N'O', N'NO 10 indicative 2nd matrix verb between neg and matrix verb makes neg mood OU  ', N'SELECT hh.mood,h.report,o.negmo+hh.mood$''OI,MN,MP,MS,MM,MO'' as nmr1,o.* FROM gnt o ;
	INNER JOIN gnt h ON h.gntnum=o.mvptr INNER JOIN gnt hh ON hh.gntnum=h.mvptr and hh.mood=''I'' AND o.negmo>'' '';
	LEFT OUter JOIN gnt e ON e.is=o.is AND e.isrn+1=o.isrn AND LEFT(e.lemma,3)$''EI ,EAN,INA'';
	WHERE ISNULL(e.gntnum) AND (h.isrn<hh.isrn AND hh.isrn<o.isrn) OR (h.isrn>hh.isrn AND hh.isrn>o.isrn)


Normally a negative right before a finite verb takes the finite verb as its head (and is concordant)
	but it is GC syntax policy to make the DO take the verbid as head rather than the finite verb,
	so in the construciton neg-DO, finite, verbid
	the neg-DO reports to the verbid but the negative mood=O due to the adjacency
	which is a violation of negative mood rule 1.
The thouht that enables this override is that the two verbs conceptually constitute one verb
	even though they are not technically periphrastic,
	although they still have the same subject.
	', 2, False, 24);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 21, NULL, N'SELECT 000 as cnstnumm,a.word,a.hdptr,a.report,b.* FROM gnt a,gnt b WHERE a.negmo=''M'' AND b.negmo=''O'' AND a.is=b.is AND a.isrn<b.isrn AND a.hdptr=b.hdptr AND a.hdptr>0 AND a.lemma<>''MJPOTE'' INTO dbf tempdbf1a', N'1', N'ND 3 MJ OU discordant canceling double negative in an independent clause        ', NULL, 3, NULL, 25);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 22, NULL, N'SELECT 000 as cnstnumm, b.* FROM gnt a,gnt b WHERE a.report=''NEGF '' AND b.negmo=a.negmo AND a.hdptr>0 AND a.hdptr=b.hdptr AND a.isrn<b.isrn into dbf tempdbf1a', N'1', N'ND 4 elliptical concordant canceling double negative after whole clause negative', NULL, 1, NULL, 26);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 4, 34, NULL, N'SELECT distinct 000 as cnstnumm,c.gntnum,c.negmo,v.class FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum INNER JOIN gnt m ON m.gntnum=c.mvptr AND m.class$''fnp'' LEFT OUTER JOIN gnt v ON v.gntnum=n.neghd AND NOT v.class$''fnp'' AND c.isrn<v.isrn AND v.kaigrp=0 AND c.negmo+m.mood$''OI,MN,MP,MS,MM,MO'' WHERE NOT ISNULL(v.gntnum) INTO dbf tempdbf1a', N'1', N'NN 1 negative before nonverb negated nonconjunct, following negmorul=1          ', NULL, 24, False, 27);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 28, NULL, N'SELECT 000 as cnstnumm,n.* FROM gnt h INNER JOIN gnt n ON n.negmo>'' '' AND n.periodcmpl=''P'' AND n.hdptr=h.gntnum AND n.class=''J'' INNER JOIN negreln nn ON nn.gntnum=n.gntnum INNER JOIN gnt d ON d.gntnum=nn.neghd WHERE  n.isrn>h.isrn OR n.isrn>d.isrn INTO dbf tempdbf1a', N'1', N'NJ 1 negative adjective follows head or negated word                            ', N'n is the follower negative adjective
h is its head
nn is another word that negates the same word that the follower negative negates
d is the other negative and it precedes the follower negative

SELECT nn.* FROM gnt h ;
	INNER JOIN gnt n ON n.negmo>'' '' AND n.periodcmpl=''P'' AND n.hdptr=h.gntnum AND n.class=''J'';
	INNER JOIN negreln nn ON nn.gntnum=n.gntnum ;
	INNER JOIN gnt d ON d.gntnum=nn.neghd WHERE  n.isrn>h.isrn OR n.isrn>d.isrn INTO CURSOR jnb4hnd
', 8, NULL, 28);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 23, NULL, N'SELECT distinct 000 as cnstnumm, n.gntnum,c.negmo FROM negreln n INNER JOIN gnt c ON n.gntnum=c.gntnum INNER JOIN negreln m ON n.neghd=m.neghd AND n.gntnum<>m.gntnum WHERE NOT c.gntnum in (SELECT gntnum FROM tempdbf1 WHERE INLIST(cnstnumm,7,8,16,19,20,21,22,23)) INTO dbf tempdbf1a', N'1', N'ND 5 one of 2 negatives negating the same word in a double negative construction', N'SELECT distinct 000 as cnstnumm, n.gntnum,c.negmo FROM negreln n INNER JOIN gnt c ON n.gntnum=c.gntnum INNER JOIN negreln m ON n.neghd=m.neghd AND n.gntnum<>m.gntnum i
These negatives are discordant or concordant, confirming or canceling depending on which construction they are the other (usually 1st) partner of.
In practice, these negatives in this construction that are not in one of the other 6 double negative constructions
	are either the other negative in an OU MJ discordant confirming pair
	or the initial OU negative in the adjectival concordant confirming pair.
This confirms the definition of double negative as 2 negatives negating the same negated word.
SELECT distinct gntnum FROM tempdbf1 WHERE INLIST(cnstnumm,6,7,20,21,22,23) INTO CURSOR temp1a
*71
SELECT distinct 000 as cnstnumm, n.gntnum,c.negmo FROM negreln n ;
	INNER JOIN gnt c ON n.gntnum=c.gntnum INNER JOIN negreln m ON n.neghd=m.neghd AND n.gntnum<>m.gntnum ;
	into dbf tempdbf1a
*71 This shows that every one of the 71 negativs that negate the 37 double/tripple negated words
*	is in one of these 6 double negative constructions
*	and that the 6 double negativ constructions contain only double negative constructions
SELECT gntnum FROM temp1a UNION sele gntnum FROM tempdbf1a

former sql
ND 4 2nd negative follower on the same negated word in a double negative constr 
SELECT distinct 000 as cnstnumm,m.*,b.negmo FROM negrel n INNER JOIN gnt a ON n.gntnum=a.gntnum INNER JOIN negreln m ON m.neghd=n.neghd AND n.gntnum<>m.gntnum INNER JOIN gnt b ON b.gntnum=m.gntnum AND a.isrn<b.isrn into dbf tempdbf1a
*38 old
', 35, NULL, 29);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 24, NULL, N'SELECT 000 as cnstnumm,y.* from gnt a inner join gnt b on a.gntnum=b.hdptr  AND b.gunitaryv inner join gnt x on x.hdptr=a.gntnum and x.negmo>''  '' INNER JOIN gnt y ON b.gntnum=y.hdptr AND y.negmo>'' '' WHERE a.lemma=''FOBEW'' OR a.lemma=''UPOSTELLW '' into dbf tempdbf1a', N'1', N'ND 6 discordant unitary double negative of fear on 2 heads (English ignors 1st) ', N'This double discordant negative on the unitary verb of fear is arbitrarily called confirming instead of cancelling
	mainly because the second negative of fear is left untranslated in English as if there were only one negative.
Similarly the negatives of fear where MJ=lest (subordinators) are not translated as negatives.

SELECT y.* from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr  AND b.gunitaryv;
	inner join gnt x on x.hdptr=a.gntnum and x.negmo>'' '';
	INNER JOIN gnt y ON b.gntnum=y.hdptr AND y.negmo>'' '';
	WHERE a.lemma=''FOBEW'' OR a.lemma=''UPOSTELLW ''
', 1, NULL, 30);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 25, NULL, N'SELECT 000 as cnstnumm,y.* from gnt a inner join gnt b on a.gntnum=b.hdptr  AND b.gunitaryv inner join gnt x on x.hdptr=a.gntnum and x.negmo>''  '' INNER JOIN gnt y ON b.gntnum=y.hdptr AND y.negmo>'' '' WHERE not(a.lemma=''FOBEW'' OR a.lemma=''UPOSTELLW '') AND x.negmo<>y.negmo into dbf tempdbf1a', N'1', N'ND 7 discordant canclling unitary true double negative on 2 heads               ', NULL, 1, False, 31);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 19, NULL, N'SELECT 000 as cnstnumm,b.* FROM negreln n INNER JOIN gnt a ON a.gntnum=n.gntnum INNER JOIN gnt b ON b.is>0 AND b.negmo>'' '' AND b.is=a.is AND a.isrn<b.isrn INNER JOIN negreln m ON b.gntnum=m.gntnum LEFT OUTER JOIN gnt i ON i.negmo>'' '' AND i.is=b.is AND a.isrn<i.isrn AND i.isrn<b.isrn WHERE ISNULL(i.gntnum) AND (n.neghd=m.neghd OR a.hdptr=b.hdptr) AND b.class=''J'' INTO dbf tempdbf1a', N'F', N'ND 1 concordant confirming double neg adj follower negating same word or head   ', N'This SQL (NF 2 concordant confirming double neg adj follower negating same word or head  )
SELECT 000 as cnstnumm,b.* FROM negreln n INNER JOIN gnt a ON a.gntnum=n.gntnum ;
	INNER JOIN gnt b ON b.is>0 AND b.negmo>'' '' AND b.is=a.is AND a.isrn<b.isrn ;
	INNER JOIN negreln m ON b.gntnum=m.gntnum ;
	LEFT OUTER JOIN gnt i ON i.negmo>'' '' AND i.is=b.is AND a.isrn<i.isrn AND i.isrn<b.isrn ;
	WHERE ISNULL(i.gntnum) AND (n.neghd=m.neghd OR a.hdptr=b.hdptr) AND b.class=''J'' INTO dbf tempdbf1a
is a superset that replaces former SQL
ND 1 neg adjective concordant confirming double negative in an independent claus
SELECT 000 as cnstnumm,b.* FROM gnt b INNER JOIN gnt a ON a.negmo>'' '' AND a.is=b.is AND a.isrn<b.isrn AND b.negmo=a.negmo AND b.class=''J'' INNER JOIN negreln n ON a.gntnum=n.gntnum INNER JOIN negreln m ON b.gntnum=m.gntnum AND n.neghd=m.neghd INTO dbf tempdbf1a


SELECT distinct a.gntnum,m.*,b.negmo,a.word,b.word FROM negreln n INNER JOIN gnt a ON a.gntnum=n.gntnum INNER JOIN gnt b ON b.is>0 AND b.negmo>'' '' AND b.is=a.is;
	AND a.isrn<b.isrn INNER JOIN negreln m ON b.gntnum=m.gntnum ;
	LEFT OUTER JOIN gnt i ON i.negmo>'' '' AND i.is=b.is AND a.isrn<i.isrn AND i.isrn<b.isrn;
	WHERE ISNULL(i.gntnum) AND (n.neghd=m.neghd OR a.hdptr=b.hdptr) AND b.class=''J'' INTO CURSOR temp14

*below is the comment section of the former cnstnumm=19 that was superseded by this new sql=18
There is a close connection/ovrlap between the override adjective follower negative, 
	which determines the follower mood, and which may not have the same head
and the confirming adjective negative on the same head,
	which is an important type of negative but not an override construction.
	
SELECT a.negmo=b.negmo,b.word,a.* FROM gnt a INNER JOIN gnt b ON a.is=b.is AND a.isrn<b.isrn AND b.negmo>'' '' AND b.class=''J'' ;
	WHERE a.negmo>'' '' AND a.dfunc=''B''
*20 rejected
SELECT distinct 019 as cnstnumm,b.gntnum,b.negmo FROM gnt a INNER JOIN gnt b ON a.is=b.is AND a.isrn<b.isrn AND b.negmo>'' '' AND b.class=''J''  WHERE a.negmo>'' '' AND a.dfunc=''B'' into dbf tempdbf1a
*17 rejected


SELECT MIN(n.gntnum) as gntnum,MAX(n.gntnum) as gntnumb,n.neghd,MIN(c.dfunc+c.report+c.word),MAX(c.dfunc+c.report+c.word),COUNT(*) FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum AND NOT c.report$''QNEG ''  GROUP BY n.neghd HAVING COUNT(*)>1 AND COUNT(distinct c.negmo)=1 INTO CURSOR confirm3
*14 rejected
SELECT MIN(c.dfunc),MAX(c.dfunc),MIN(c.class), MAX(c.class),MIN(n.gntnum) as gntnum,MAX(n.gntnum) as gntnumb,n.neghd,MIN(c.dfunc+c.report+c.word),MAX(c.dfunc+c.report+c.word),COUNT(*) ;
	FROM negreln n INNER JOIN gnt c ON c.gntnum=n.gntnum  ;
	GROUP BY n.neghd HAVING COUNT(*)>1 AND COUNT(distinct c.negmo)=1 AND MAX(dfunc)>''C'' INTO CURSOR confirm3
*13 confined to trailing negative adjective

SELECT a.cnstnumm,b.cnstnumm,b.violatnmr1,c.* FROM confirm3 c INNER JOIN gntneg a ON a.gntnum=c.gntnum INNER JOIN gntneg b ON b.gntnum=c.gntnumb into cursor temp1
*14

SELECT * FROM confirm3 WHERE gntnumb in (SELECT gntnum FROM tempdbf1a)
*10 there is an ovrlap of 10 between the 2 overlapping negative adjective constructions.

Every negative adjective is a confirming negative to the previous negative in the independent clause
There is no such thing as a non confirming adjective negative, for example a true double negative
SELECT b.word,a.* FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo>'' '' AND b.negmo>'' '' AND b.class=''J'' AND a.negmo<>b.negmo
*0

SELECT b.word,a.* FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo>'' '' AND b.negmo>'' '' AND b.class=''J'' AND a.negmo=b.negmo
*29

So instead of saying there are confirming adjective negatives and override fillower negatives
	could we say that there are 2 kinds of confirming ajective negatives:
	1.) override follower (17) and 2.) same-head follower (13)
No if it is a same head follower, it is a follower.
Here''s the deal.
There are 10 same-negated confirming negative adjectives and 9 different negated, same negmo same-independent clause negative adjectives
	and both of them are follower override constructions.
So here''s 	the clarification. There are only 5 same-head confirming negative adjectives (suset of both of the above)
The confirming negatives are double negatives but the non confirming negatives are not double negatives.

SELECT distinct b.gntnum,b.negmo FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo>'' '' ;
	AND b.negmo>'' '' AND b.class=''J'' INTO CURSOR temp23
SELECT distinct b.gntnum,b.negmo FROM gnt a,gnt b WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo>'' '' ;
	AND b.negmo=a.negmo AND b.class=''J'' INTO CURSOR temp23

SELECT distinct b.gntnum,b.negmo FROM gnt a,gnt b,negreln n,negreln m WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo>'' '' ;
	AND b.negmo>'' '' AND b.class=''J'' AND a.gntnum=n.gntnum AND b.gntnum=m.gntnum AND m.neghd=n.neghd INTO CURSOR temp13

This shows that there are only 14 double negatives with the same negmo in the same independent clause
	and all the followers are adjectives  for the NEGF.
All 13 confirming negatives are adjectives.
The other 10 follower negative adjectives are not confirming because they negate different heads.

	 
SELECT distinct b.gntnum,b.report,b.negmo,b.class,b.is,b.bkchapvers FROM gnt a,gnt b,negreln n,negreln m WHERE a.is=b.is AND a.isrn<b.isrn AND a.negmo>'' '' ;
	AND b.negmo=a.negmo AND a.gntnum=n.gntnum AND b.gntnum=m.gntnum AND m.neghd=n.neghd INTO CURSOR temp14

*14
*****************************
SELECT 000 as cnstnumm,b.* FROM gnt b;
	INNER JOIN gnt a ON a.negmo>'' '' AND a.is=b.is AND a.isrn<b.isrn AND b.negmo=a.negmo AND b.class=''J'' ;
	INNER JOIN negreln n ON a.gntnum=n.gntnum ;
	INNER JOIN negreln m ON b.gntnum=m.gntnum AND n.neghd=m.neghd INTO dbf tempdbf1a
*13 the fact that the 2 concordant negatives explicitly negate the same negated word and the second is an adjective
*	is an explicit condition of this derivation SQL
*The fact that both negatives follow negative mood rule 1 is also true although not made an explicit condition.
', 12, NULL, 32);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 3, 20, NULL, N'SELECT 000 as cnstnumm,b.* FROM gnt a INNER JOIN gnt b ON a.negmo=''M'' AND b.negmo=''O'' AND a.is=b.is AND a.isrn<b.isrn AND a.hdptr=b.hdptr AND a.hdptr>0 inner JOIN gnt m ON m.gntnum=a.mvptr LEFT outer JOIN gnt mm ON mm.gntnum=m.mvptr AND mm.lemma=''FOBE'' WHERE NOT ISNULL(mm.gntnum) INTO dbf tempdbf1a', N'1', N'ND 2 MJ OU discordant double negative of fear on same head (English ignors 1st) ', N'SELECT 000 as cnstnumm,b.* FROM gnt a ;
	INNER JOIN gnt b ON a.negmo=''M'' AND b.negmo=''O'' AND a.is=b.is AND a.isrn<b.isrn ;
	AND a.hdptr=b.hdptr AND a.hdptr>0  ;
	inner JOIN gnt m ON m.gntnum=a.mvptr LEFT outer JOIN gnt mm ON mm.gntnum=m.mvptr AND mm.lemma=''FOBE'' WHERE NOT ISNULL(mm.gntnum) INTO dbf tempdbf1a
', 0, False, 33);

INSERT INTO [cnstnumm] ([CNSTTYP], [CNSTSECT], [CNSTNUMM], [CNSTMSQL], [CNSTMSQLO], [CNSTMTYP], [DESCR], [COMMENT], [CNT], [REVNEG], [ROWORD]) VALUES (N'N', 1, 6, NULL, N'sele aa.lemma,a.mvptr,a.hdptr,a.hclass,000 as cnstnumm, b.* from gnt a inner join gnt b ON a.gntnum=b.mvptr and b.report=''SCONJ'' AND b.negmo>'' '' and b.periodcmpl=''P'' inner join gnt aa on aa.gntnum=a.mvptr and aa.lemma=''FOBEW '' into dbf tempdbf1a', N'M', N'NM 5 negative with report=SCONJ is MJ negative of fear (English ignores)        ', N'sele aa.lemma,a.mvptr,a.hdptr,a.hclass,000 as cnstnumm, b.* from gnt a inner join gnt b ;
	ON a.gntnum=b.mvptr and b.report=''SCONJ'' AND b.negmo>'' '' and b.periodcmpl=''P'' ;
	inner join gnt aa on aa.gntnum=a.mvptr and aa.lemma=''FOBEW '' into dbf tempdbf1a
', 5, False, 34);

INSERT INTO [projprgs] ([PROJNUM], [PRGNUM], [PROGNAME], [PRGDATE], [COMMENT], [PROJPRG], [PRK1PROJ]) VALUES (1, 1, N'compare report.required sconjunct (hdwd=conjunct) to actual hdwd conjunct       ', N'2010-02-26', N'report.sconjunct (not to be confused with report.sconjunctv)=Y: headword of this report must be conjunct (a.kaigrp>0)
compare this with actual hdwd.kaigrp ESPECIALLY FOR sconjunct=BLANK.
', N'
*sconjunct=Y/N means that the headword must/mustnot be a conjunct
*skaigrp=1/0 means that the headword is/isnot a conjunct

SELECT dfunc,rchan,hfunc,report,dncat,count(*),MIN(lemma),MAX(lemma),count(distinct lemma),1 as skaigrp ;
	FROM gnt WHERE iword2=''KAI '' AND dfunc>'' '' AND periodcmpl=1  ;
	AND hdptr in (sele gntnum FROM gnt WHERE kaigrp>0);
	GROUP BY dfunc,rchan,hfunc,report,dncat;
	union SELECT dfunc,rchan,hfunc,report,dncat,count(*),MIN(lemma),MAX(lemma),count(distinct lemma),0 as skaigrp ;
	FROM gnt WHERE iword2=''KAI '' AND dfunc>'' '' AND periodcmpl=1  ;
	AND NOT hdptr in (sele gntnum FROM gnt WHERE kaigrp>0);
	GROUP BY dfunc,rchan,hfunc,report,dncat INTO CURSOR temp2

SELECT dfunc,rchan,hfunc,report,dncat,count(*),MIN(lemma),MAX(lemma),count(distinct lemma),1 as skaigrp ;
	FROM gnt WHERE iword2<>''KAI '' AND dfunc>'' '' AND periodcmpl=1  ;
	AND hdptr in (sele gntnum FROM gnt WHERE kaigrp>0) AND report in ;
	(sele report FROM temp2);
	GROUP BY dfunc,rchan,hfunc,report,dncat;
	union SELECT dfunc,rchan,hfunc,report,dncat,count(*),MIN(lemma),MAX(lemma),count(distinct lemma),0 as skaigrp ;
	FROM gnt WHERE iword2<>''KAI '' AND dfunc>'' '' AND periodcmpl=1  ;
	AND NOT hdptr in (sele gntnum FROM gnt WHERE kaigrp>0) AND report in ;
	(sele report FROM temp2);
	GROUP BY dfunc,rchan,hfunc,report,dncat;
	UNION sele * from temp2 INTO CURSOR temp3

SELECT a.sconjunct,b.* from temp3 b,report a ;
	WHERE a.report=b.report INTO cursor temp4 ;
	ORDER BY b.dfunc,b.rchan,b.hfunc,b.report,b.dncat,b.skaigrp
', 1);

INSERT INTO [projprgs] ([PROJNUM], [PRGNUM], [PROGNAME], [PRGDATE], [COMMENT], [PROJPRG], [PRK1PROJ]) VALUES (1, 2, N'compare required second relation with actual second relation                    ', N'2010-02-26', N'
There are 4496 word-occurrences requiring secondary relations, all having them.
SELECT a.* from r2report a,gnt b WHERE a.r22req=1 AND a.report=b.report AND b.secrtyp=b.secrtyp
4496
SELECT a.secrtyp,count(*) from r2report a,gnt b WHERE a.r22req=1 AND a.report=b.report AND b.secrtyp=b.secrtyp GROUP BY a.secrtyp
1-4134 (3890 of these are for simple report=B)
2-44
3-291
SELECT a.secrtyp,a.report,r22req,count(*) from r2report a,gnt b WHERE a.r22req=1 AND a.report=b.report AND b.secrtyp=b.secrtyp GROUP BY a.secrtyp,a.report,r22req INTO CURSOR temp1
35
SELECT a.secrtyp,a.report,r22req,count(*) from r2report a,gnt b WHERE b.restrptr>0 AND a.report=b.report AND b.secrtyp=b.secrtyp GROUP BY a.secrtyp,a.report,r22req INTO CURSOR temp1

SELECT a.secrtyp,a.report,r22req,count(*) from r2report a,gnt b WHERE b.restrptr>0 AND a.report=b.report AND b.secrtyp=b.secrtyp GROUP BY a.secrtyp,a.report,r22req INTO CURSOR temp1
38
SELECT a.secrtyp,count(*) from r2report a,gnt b WHERE b.restrptr>0 AND a.report=b.report AND b.secrtyp=b.secrtyp GROUP BY a.secrtyp INTO CURSOR temp1
1 325
2 127
3 279
', NULL, 2);

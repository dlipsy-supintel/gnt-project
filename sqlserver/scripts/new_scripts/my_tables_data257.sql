INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'ii', N'i', N'i', N'ii', N'independent (mostly finite verb)                                                ', 1, 3358, 7, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'SV', N'S', N'V', N'SV', N'subject of a verb                                                               ', 2, 3503, 8, N'SELECT grel,COUNT(*) FROM gnt WHERE acfpair=''S'' GROUP BY grel INTO CURSOR temp1', N'SELECT * FROM gnt WHERE acfpair=''S'' INTO CURSOR temp1', N'SELECT * FROM gnt WHERE acfpair=''S'' INTO CURSOR temp1
1. acfpair=S
acfpair=SV Decision Tree of grel
This acfpair only has one grel=SUBJ.
');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'VV', N'V', N'V', N'SV', N'vocative of a verb                                                              ', 3, 176, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'OV', N'O', N'V', N'SV', N'object of a verb                                                                ', 4, 5536, 12, N'SELECT grel,COUNT(*),ROUND(COUNT(*)/52.87,0) as pct FROM gnt WHERE periodcmpl=''P'' AND acfpair=''OV'' and gntnum<200000 group by grel

complements of verbs
	(substantival) Objects of verbs (acfpair=OV) 
		Transitive objects of transitive verbs (sqlnum=1877)
			Discours objects		
				Direct discourse	6			10%	DD
				Indirect discourse	 7			8%		ID (including  genitive infinitival IDNG)
			Nondiscourse objects 532
		`		Accusative direct objects	5	54%	DO
				Genitive objects	12			2%		GO (including PRTVG)
				Dative objects		11			3%		DATOB
				Infinitival objects 	8			4%		NOBJ (NC) (including genitive infinitival NGO)
		Indirect objects (also dative)	10		18%	IO (including semfunc=DATOB for mixed dative/accusative transitive verbs)
	adjectival predicate complement 129 (acfpair=RV, grel=PCJE,PCJN,OCJ)
	substantival predicate complement (acfpair=PV, grel=PCS,OCS)
	
See grel.comment under grel=DO for the four determinants (case, article case, disctyp, verbtype) of the 7 verb object grel (acfpair=OV)
', N'SELECT * FROM gnt WHERE acfpair=''O'' AND hclass$''fnp'' INTO CURSOR temp1', N'SELECT * FROM gnt WHERE acfpair=''O'' AND hclass$''fnp'' INTO CURSOR temp1
1. acfpair=O
2. hclass=fnp

SELECT distinct b.ipersalt>'' '' OR NOT ISNULL(s.ipersalt) AND b.claustyp=''S'' as ipersalt2,b.claustyp,a.lemma=''DOKEW'' and isnul(j.justreas) as nc,b.caseder,;
	b.gntnum,b.report,b.grel,b.class,b.hclass,b.fragment,b.case,r.case as rcase,l.verbtype,l.disclem,b.casexcep,a.lemma as lemmaa,j.justreas FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma and l.lexart=a.lexart;
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'';
	LEFT OUTER JOIN justreas_xref j ON b.gntnum=j.gntnum and j.justreas=65;
	WHERE  a.class$''fnp'' into cursor temp1
*6940
*justreas=65 is DOKEW with IDN. nc=.t. is for grel=NC and disclem=.t. for DOKEW using justreas=65
*caseder, not merely case is necessary, the only way to distinguish RCLAU DO from IO.

SELECT disclem,class,claustyp,fragment,ipersalt2,verbtype,case,casexcep,rcase,nc,caseder,COUNT(*),MIN(grel),MAX(grel),MIN(lemmaa),MAX(lemmaa) FROM temp1 GROUP BY disclem,class,claustyp,fragment,ipersalt2,case,verbtype,casexcep,rcase,nc,caseder HAVING COUNT(distinct grel)>1
(0. proof that these 11 determinants differentiate the 7 grel within acfpair=OV)

SELECT disclem,class,claustyp,fragment,ipersalt2,verbtype,nc,caseder,COUNT(*),MIN(grel),MAX(grel),MIN(lemmaa),MAX(lemmaa) FROM temp1 GROUP BY disclem,class,claustyp,fragment,ipersalt2,verbtype,nc,caseder HAVING COUNT(distinct grel)>1
(0. proof that these 8 determinants differentiate the 7 grel within acfpair=OV)
SELECT disclem,class,claustyp,fragment,ipersalt2,verbtype,nc,caseder,grel,COUNT(*),MIN(lemmaa),MAX(lemmaa) FROM temp1 GROUP BY disclem,class,claustyp,fragment,ipersalt2,verbtype,nc,caseder,grel INTO CURSOR temp2
*146

SELECT verbtype,grel,class FROM temp1 WHERE (caseder=''D'' OR NOT ISNULL(rcase) AND rcase=''D'' AND fragment='' '')
SELECT grel,COUNT(*) FROM temp1 GROUP BY grel
DD 		620	4
ID			453	5
DO			3924
GO			177	3
DATOB	303	2
NC			243 	1
IO			1220	2


SELECT disclem,class,claustyp,fragment,ipersalt2,verbtype,case,casexcep,rcase,nc,caseder,grel,COUNT(*),MIN(lemmaa),MAX(lemmaa) ;
	FROM temp1 GROUP BY disclem,class,claustyp,fragment,ipersalt2,case,verbtype,casexcep,rcase,nc,caseder,grel INTO CURSOR temp2

acfpair=OV grel Decision Tree
caseder	class	nc  disclem claustyp	fragment	ipersalt2	verbtype
A
		1.	n		.t.	.t.												NC (8)
			n		.f.	.f.												NC (235)
		2.	n		.f.	.t.												ID (119)
			f			.t.		~M			~D			.f.				ID (334)
		3.	f			.t.		M										DD (562)
			~n~f		.t.					D							DD (30)
			~n~f		.t.								.t.				DD (29)
		4.	~n~f							~D							DO (3880)
			f			.f.												DO (44)
G			~n															GO (177)
D		1.	~n														d	DATOB (303)
		2.	~n														~d	IO (1220)


********below are the 6 views of temp1 that help form the partition
1. All NC
class	disclem	nc
n						NC (235) all
		.t.			.t.	NC (8) all
		.t.				ID (119) part
class=n, grel=NC/ID
SELECT disclem,class,COUNT(*) FROM temp1 GROUP BY disclem,class HAVING COUNT(distinct grel)=1
SELECT grel,nc,disclem,COUNT(*) FROM temp1 WHERE class=''n'' GROUP BY grel,nc,disclem

2. All DATOB or IO					
case or rcase=D and fragment<>D	
caseder	verbtype 
D			d					DATOB (303) all
			<>d				IO (1220) all
			
SELECT verbtype,grel,COUNT(*) FROM temp1 WHERE caseder=''D''  GROUP BY verbtype,grel
SELECT grel,COUNT(*) FROM temp1 WHERE caseder=''D'' GROUP BY grel
SELECT * FROM temp1 WHERE caseder=''D''  AND verbtype<>''d''

3. All GO (caseder=G and class<>n) (177)
SELECT verbtype,grel,COUNT(*),class FROM temp1 WHERE caseder=''G'' AND class<>''n'' GROUP BY verbtype,grel,class
SELECT grel,COUNT(*) FROM temp1 WHERE caseder=''G'' AND class<>''n'' GROUP BY grel

4. All DD disclem and (claustyp=M or fragment=D or claustyp=S and ipersalt2) 562, 29, 29
SELECT * FROM temp1 WHERE disclem AND (claustyp=''M'' OR fragment=''D'' OR ipersalt2 )
*620
SELECT * FROM temp1 WHERE disclem AND (claustyp=''M'' OR fragment=''D'' OR ipersalt2 ) AND grel<>''DD''

5. All ID (all ID has class=f/n. For n, see above. All class=f and disclem is grel=ID) class=f (334)
SELECT * from temp1 WHERE disclem AND (class$''f'' AND claustyp<>''M'' AND fragment<>''D'' and not ipersalt2 OR class=''n'' AND NOT nc) INTO CURSOR temp1

SELECT grel,COUNT(*) FROM temp1 WHERE disclem AND class=''f'' AND disclem GROUP BY grel
*453
SELECT * FROM temp1 WHERE disclem AND NOT (claustyp=''M'' OR fragment=''D'' OR ipersalt2 ) AND grel=''DD''
SELECT * from temp1 WHERE disclem AND class=''f'' AND claustyp<>''M'' AND fragment<>''D'' and not ipersalt2
*334
class=n, grel=NC/ID
SELECT disclem,class,COUNT(*) FROM temp1 GROUP BY disclem,class HAVING COUNT(distinct grel)=1

6. All DO  (class<>n, not class=f and disclem, fragment<>D, caseder=A) (3922)
SELECT grel FROM temp1 WHERE caseder=''A'' and class<>''n'' and fragment<>''D'' and not (class=''f'' and disclem)
*3924

SELECT grel,COUNT(*) FROM temp1 WHERE caseder=''A'' and class<>''n'' and fragment<>''D'' and not (class=''f'' and disclem) group by grel
All DO have head verbtype=t/G (not merely verbtype1=t)
SELECT grel,COUNT(*) FROM temp1 WHERE caseder=''A'' and class<>''n'' and fragment<>''D'' and not (class=''f'' and disclem) group by grel

SELECT b.grel,COUNT(*),MIN(b.claustyp),MAX(b.claustyp),MIN(b.report),MAX(b.report) FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.class<>''n'' AND b.fragment<>''D'';
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart;
	WHERE l.verbtype$''tG'' AND NOT (b.class=''f'' AND l.disclem) AND b.case+b.casexcep<>''G '' GROUP BY b.grel
3922,3,894
SELECT b.grel,COUNT(*),MIN(b.claustyp),MAX(b.claustyp),MIN(b.report),MAX(b.report) FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.class<>''n'' AND b.fragment<>''D'';
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart;
	WHERE (l.verbtype=''t'' or l.verbtype=''G'' and NOT EMPTY(b.case+b.rcase)) AND NOT (b.class=''f'' AND l.disclem) AND b.case+b.casexcep<>''G '' GROUP BY b.grel
3917,894
Getting closer to the grel=DO
SELECT b.grel,COUNT(*),MIN(b.claustyp),MAX(b.claustyp),MIN(b.report),MAX(b.report) FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.class<>''n'' AND b.fragment<>''D'';
	INNER JOIN lexemev l ON l.lemma=a.lemma AND l.lexart=a.lexart;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'';
	WHERE (l.verbtype=''t'' or l.verbtype=''G'' and not (b.case>'' '') AND NOT (b.class=''f'' AND l.disclem) AND NOT b.case+b.casexcep$''G ,D ''  GROUP BY b.grel








***********unsuccessful (search for the determinants) junk below?
SELECT distinct not isnul(h.report) as hreport,b.ipersalt>'' '' OR NOT ISNULL(s.ipersalt) AND b.claustyp=''S'' as ipersalt2,b.claustyp,;
	b.gntnum,b.report,b.grel,b.class,b.hclass,b.fragment,b.case,r.case as rcase,l.verbtype FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON l.lemma=a.lemma and l.lexart=a.lexart;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma and (h.report=''DD'' or h.report=ID '');
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	LEFT OUTER JOIN gnt r ON b.gntnum=r.hdptr and r.class=''A'' and r.dfunc=''J'';
	WHERE  a.class$''fnp'' into cursor temp1
SELECTdistinct not isnul(h.report) as hreport,b.ipersalt>'' '' OR NOT ISNULL(s.ipersalt) AND b.claustyp=''S'' as ipersalt2,;
	b.gntnum,b.report,b.grel,b.class,b.hclass,b.claustyp FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	WHERE  a.class$''fnp'' into cursor temp1
SELECT h.report as hreport,b.ipersalt>'' '' OR NOT ISNULL(s.ipersalt) AND b.claustyp=''S'' as ipersalt2,b.gntnum,b.report,b.grel,b.b.hclass FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	WHERE  a.class$''fnp'' into cursor temp1
*6938

SELECT h.report as hreport,b.ipersalt>'' '' OR NOT ISNULL(s.ipersalt) AND b.claustyp=''S'' as ipersalt2,not isnul(h.report),b.* FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''O'' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma and h.report=''DD'';
	LEFT OUTER JOIN gnt s ON b.gntnum=s.mcptr AND NOT EMPTY(s.ipersalt) ;
	WHERE  a.class$''fnp'' into cursor temp1
*6939


SELECT b.caseder,b.case,b.casexcep,b.grel,COUNT(*),MIN(b.class),MAX(b.class) FROM gnt b WHERE b.acfpair=''O'' AND b.hclass$''fnp'' GROUP BY b.caseder,b.case,b.casexcep,b.grel

SELECT b.caseder,b.case,b.casexcep,l.verbtype,l.disclem,b.class,COUNT(*),MIN(b.class),MAX(b.class) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''O'' AND b.hclass$''fnp'' GROUP BY l.verbtype,l.disclem,b.caseder,b.case,b.casexcep,b.class HAVING COUNT(distinct b.grel)>1
*8
SELECT b.caseder,b.case,b.casexcep,l.verbtype,l.disclem,b.class,j.justreas,COUNT(*),MIN(b.grel),MAX(b.grel) ;
	FROM gnt a inner join gnt b ON a.gntnum=b.hdptr  AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON a.gntnum=j.gntnum;
	WHERE b.hclass$''fnp'' GROUP BY l.verbtype,l.disclem,b.caseder,b.case,b.casexcep,b.class,j.justreas ;
	HAVING COUNT(distinct b.grel)>1 INTO CURSOR temp3
*8

SELECT lemma,MIN(report) as report,MAX(report) as report2,SUM(cnt),SUM(IIF(report=''DD'',cnt,0)) as ddcnt FROM hlemrepsem WHERE report$''ID   DD   '' GROUP BY lemma HAVING COUNT(*)>1 INTO CURSOR temp1a
SELECT lemma,report FROM temp1a WHERE ddcnt/sum_cnt>.5;
	UNION SELECT lemma,report2 as report FROM temp1a WHERE ddcnt/sum_cnt<.5;
	UNION SELECT lemma,MIN(report) as report FROM hlemrepsem WHERE report$''ID   DD   '' GROUP BY lemma HAVING COUNT(*)=1 INTO CURSOR iddd
SELECT lemma,MIN(report) as report FROM hlemrepsem WHERE report$''ID   DD   '' GROUP BY lemma HAVING COUNT(*)=1 INTO CURSOR iddd

SELECT b.caseder,b.case,b.casexcep,l.verbtype,l.disclem,b.class,j.justreas,d.report,b.claustyp,COUNT(*),MIN(b.grel),MAX(b.grel) ;
	FROM gnt a inner join gnt b ON a.gntnum=b.hdptr  AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON a.gntnum=j.gntnum and j.justreas=82;
	left outer join iddd d on a.lemma=d.lemma;
	WHERE b.hclass$''fnp'' GROUP BY l.verbtype,l.disclem,b.caseder,b.case,b.casexcep,b.class,j.justreas,d.report,b.claustyp ;
	HAVING COUNT(distinct b.grel)>1 into cursor temp4
*7	
SELECT b.caseder,b.case,b.casexcep,l.verbtype,l.disclem,b.class,j.justreas,d.report,COUNT(*),MIN(b.grel),MAX(b.grel) ;
	FROM gnt a inner join gnt b ON a.gntnum=b.hdptr  AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON a.gntnum=j.gntnum;
	left outer join iddd d on a.lemma=d.lemma;
	WHERE b.hclass$''fnp'' GROUP BY l.verbtype,l.disclem,b.caseder,b.case,b.casexcep,b.class,j.justreas,d.report ;
	HAVING COUNT(distinct b.grel)>1 into cursor temp5
SELECT b.caseder,b.case,b.casexcep,l.verbtype,l.disclem,b.class,j.justreas,d.report,b.ipersalt,COUNT(*),MIN(b.grel),MAX(b.grel) ,SUM(IIF(b.report=''DD'',1,0));
	FROM gnt a inner join gnt b ON a.gntnum=b.hdptr  AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON a.gntnum=j.gntnum;
	left outer join iddd d on a.lemma=d.lemma;
	WHERE b.hclass$''fnp'' GROUP BY l.verbtype,l.disclem,b.caseder,b.case,b.casexcep,b.class,j.justreas,d.report,b.ipersalt ;
	HAVING COUNT(distinct b.grel)>1 into cursor temp6
SELECT a.class,b.caseder,b.case,b.casexcep,l.verbtype,l.disclem,b.class,j.justreas,d.report,b.ipersalt,COUNT(*),MIN(b.grel),MAX(b.grel) ,SUM(IIF(b.report=''DD'',1,0));
	FROM gnt a inner join gnt b ON a.gntnum=b.hdptr  AND b.acfpair=''O'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart;
	LEFT OUTER JOIN justreas_xref j ON a.gntnum=j.gntnum;
	left outer join iddd d on a.lemma=d.lemma;
	WHERE b.hclass$''fnp'' GROUP BY a.class,l.verbtype,l.disclem,b.caseder,b.case,b.casexcep,b.class,j.justreas,d.report,b.ipersalt ;
	HAVING COUNT(distinct b.grel)>1 into cursor tem7
');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'OP', N'O', N'P', N'SP', N'object of preposition or of adjectival or unparsed word used as preposition     ', 5, 4064, 9, N'
hlemrep for all acfpair=OP
SELECT b.acfpair,b.grel,b.report,a.lemma,a.class,count(*) from gnt a,gnt b,lemgov_opcase l WHERE b.acfpair=''OP'' AND a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.rephfunc=''P'' GROUP BY b.acfpair,b.grel,b.report,a.lemma,a.class into cursor opdistrib

Decision tree for acfpair=OP to differentiate among grel=OP/GENOB/GCM.
grel=OP/GENOB/GCM are the 3 grel with acfpair=OP. What is the difference? How do they divide the territory?
All dfunc=S (acfpair=OP) with hclass=PMC or case<>G have grel=OP.
All dfunc=S (acfpair=OP) with hclass=B and case=G have grel=GENOB 
dfunc=S (acfpair=OP) with hclass=J and case=G have GCM if the adjective is comparative and GENOB otherwise.

SELECT b.hclass,b.case,b.caseder,b.grel,COUNT(*),MIN(report),MAX(report),COUNT(distinct report) FROM gnt b WHERE acfpair=''OP'' GROUP BY b.hclass,b.case,caseder,b.grel


', N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''O'' AND a.class$''PMoJBTC''  INTO CURSOR temp1', N'SQL to derive all and only acfpair=OP
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''O'' AND a.class$''PMoJBTC'' INTO CURSOR temp1

1. acfpair=O
2. hclass=PMoJBTC
Oblique case is a salient feature of acfpair=OP. All acfpair=OP have oblique case conceptually and in rcase,
but there are some clauses and two nominative solicisms (caseder<>case).
Uninflected nonverbal OP are mostly articular.
class=CT are not OP.

acfpaor=OP Decision Tree for deriving grel
SELECT b.grel,b.hclass,COUNT(*),MIN(a.lemma),MAX(a.lemma),MIN(b.caseder),MIN(b.case),MAX(b.case),COUNT(distinct b.case),j.justreas,l.cmpr FROM gnt  b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.class$''PMoJBTC''  INNER JOIN lexeme l ON l.lemma=a.lemma LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=75 WHERE b.acfpair=''O''  GROUP BY b.grel,b.hclass,j.justreas,l.cmpr
*10
1. hclass=B														GENOB (40)
2. hclass=J
	A. case=G/blank
		1. 	gcmp<>C and not exception justreas=75			GENOB (60)
		2.	cmpr=C or exception justreas=75 with PERISSON	GCM (35)
	B. case=D														OP (49) (report=DATJJ)
3. hclass=P or class=MC and case=G
	or class=o and case=D or class=T and case=A				OP (10196)

**********the grel in acfpair=OP
SELECT grel,COUNT(*) FROM gnt WHERE acfpair=''OP'' AND hdptr>0 GROUP BY grel

SELECT case,COUNT(*) FROM gnt WHERE acfpair=''OP'' AND hdptr>0 GROUP BY case

GMC
GENOB
OP

********************* inadequate decision tree for acfpair=OP:
SELECT b.grel,b.hclass,COUNT(*),MIN(a.lemma),MAX(a.lemma),MIN(b.caseder),MIN(b.case),MAX(b.case),COUNT(distinct b.case),j.justreas FROM gnt  b INNER JOIN gnt a ON a.gntnum=b.hdptr AND NOT a.class$''fnp''  LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND j.justreas=75 WHERE b.acfpair=''O'' GROUP BY b.grel,b.hclass,j.justreas

SELECT b.grel,b.hclass,COUNT(*),MIN(a.lemma),MAX(a.lemma),MIN(b.caseder),MIN(b.case),MAX(b.case),COUNT(distinct b.case) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''O'' AND NOT a.class$''fnp'' GROUP BY b.grel,b.hclass
*10
		grel		hclass lemma case
1. GCM (35)		J comparative case=G
2. GENOB	(100)	BJ (head lemma licenced by hlemrepsem) case=G
3. OP (10245)		PM with case G,T=NJ with case A, J with case=D,o=AUTOS,C=PLJN with case=G
4. Os (5)			N=MARTUS, SCLAU

Making the difference between GCM and GENOB with hclass=J depend on hlemrepsem licensing is technically correct but kind of cheating
	since both grel are genitive objects of PERISSON,
	only GCM happens to be included in the hlemrepsem while GENOB does not.

');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Os', N'O', N's', N'Ss', N'discourse object of a verbal agent MARTUS                                       ', 6, 5, 0, N'Consider whether this should not be folded into grel=SSMOD with the likes of IOVN and marked with report.rdiscours
', N'SELECT * FROM gnt WHERE acfpair=''O'' AND hclass=''N'' into cursor temp1', N'SELECT * FROM gnt WHERE acfpair=''O'' AND hclass=''N'' into cursor temp1
1. acdfunc=O
2. hclass=N

Decision Tree
There is no acfpair=Os decision tree since there is only one grel=Os and only one report=IDAG');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'PV', N'P', N'V', N'SV', N'substantival predicate complement of a verb, substantival object complement     ', 7, 651, 1, N'SELECT b.case,r.rcase,b.class,b.hclass,r.grel,r.report,r.descr,l.verbtype,a.truepass,b.casexcep,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum),MIN(b.art),MAX(b.art),COUNT(distinct b.art) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''PV'' GROUP BY b.case,r.rcase,b.hclass,b.class,r.grel,r.report,r.descr,l.verbtype,a.truepass,b.casexcep INTO CURSOR acfpair_PV
*69 determinant-report rows for 24 reports
SELECT case,rcase,class,hclass,verbtype,truepass,min_art,COUNT(*),MIN(report) as report,MAX(report) as report2,COUNT(distinct report) as repcnt,MIN(grel),MAX(grel) FROM acfpair_pv GROUP BY case,rcase,class,hclass,verbtype,truepass,min_art INTO CURSOR temp1
59 determinant rows 
******
Decision tree for acfpair=RV
SELECT b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' GROUP BY b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep INTO CURSOR acfpair_RV

SELECT b.grel,b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,h.report as hreport,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) ;
	from gnt a inner join gnt b on a.gntnum=b.hdptr and b.acfpair=''RV'' AND a.report>'' '';
	inner join lexemev l on a.lemma=l.lemma ;
	inner join report r on b.report=r.report;
	left outer join hlemrepsem h on a.lemma=h.lemma and b.report=h.report and b.semfunc=h.semfunc and h.report=''CAL'';
	GROUP BY b.grel,r.roword3,b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep,h.report INTO CURSOR acfpair_RV

Decision tree 4Jun16
octhanptr>0 grel=OCJ (hlemrepsem.report)			class=J	class=P
1				hclass=fnp	case=A(N)				OCJ		OCJP
				hclass=f		case=G							OCJPG
octhanptr=0 
	verbtype=e grel=PCJE
2				hclass=f 		case=N (class=o)		PNJ		PNJP (PERIF, hlemrepsem.report)
				hclass=n		case=A				PAJ		PAJP  (pnjp and pajp are siblings of class=J)
								case=N				PNIJ		
				hclass=p		case== (class=o)		PCJP
	verbtype<>e grel=PCJN
3		voic=P hclass=f		case=N				CALNJ		CALLP	(hlemrepsem.report)	
				hclass=p		case==				CALLJ		
	
4				hclass=f		case=N				PNJV		PNJVP 
				hclass=p		case==				PCJPV
		voic=A/M
5				hclass=f		case=N				PNJC		PNJCP (PARTC, hlemrepsem.report)
				hclass=n		case=N				PNIJC		(pnjcp are siblings of class=J)
				hclass=n		case=A				PACJ
				hclass=p		case==				PCJPC
There are five main sets (OCJ, CALLJ, PNJ, PNJV,PNJC)
	and two special constructions PERIF and PARTC.				
	

SELECT b.report,count(*) FROM gnt a,gnt b WHERE b.acfpair=''RV'' AND a.gntnum=b.hdptr AND (a.voic$''AM'' or NOT a.lemma in (sele lemma FROM hlemrepsem WHERE report=''CALL'')) GROUP BY b.report
SELECT b.report,count(*) FROM gnt a,gnt b WHERE a.voic=''P'' AND b.acfpair=''RV'' AND a.gntnum=b.hdptr AND a.lemma in (sele lemma FROM hlemrepsem WHERE report=''CALL'') GROUP BY b.report
SELECT b.report,count(*) FROM gnt a,gnt b WHERE b.octhanptr=0 AND b.acfpair=''RV'' AND a.gntnum=b.hdptr AND (a.voic$''AM'' or NOT a.lemma in (sele lemma FROM hlemrepsem WHERE report=''CALL'')) GROUP BY b.report


SELECT b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' GROUP BY b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep


SELECT b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.case,count(*),MAX(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' AND NOT ''CAL''$r.report GROUP BY b.hclass,b.class,b.case,r.report,r.descr,l.verbtype,a.voic,b.case

', NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'TP', N'T', N'P', N'SP', N'transitive (nominative) complement of a preposition                             ', 8, 3, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Tb', N'T', N'b', N'Sb', N'transitive complement of an adverbial like WS or J                              ', 9, 113, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'RV', N'R', N'V', N'JV', N'adjectival predicate complement of a verb, adjectival object complement (decl)  ', 10, 702, 2, N'Decision tree for the 3 grel for acfpair=RV (for the acfpair decision tree for dfunc=J, see dfunc)
SELECT b.grel,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJo'' AND a.class$''fnp'' GROUP BY b.grel

grel	verbtype
PCJE	link			538
PCJN	not link		53
OCJ	not link		162

*23 reports
SELECT b.grel,b.report,COUNT(*),b.class FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJ'' AND a.class$''fnp'' GROUP BY b.grel,b.report,b.class
*23

*abandoned
SELECT b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' GROUP BY b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep INTO CURSOR acfpair_RV2
*61

*abandoned
SELECT b.case,r.rcase,b.class,b.hclass,r.report,r.descr,MIN(l.verbtype),MAX(l.verbtype),a.truepass,b.casexcep,count(*),min(b.octhanptr),;
	MIN(b.gntnum),MAX(b.gntnum);
	from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' ;
	GROUP BY b.case,r.rcase,b.hclass,b.class,r.report,r.descr,a.truepass,b.casexcep INTO CURSOR acfpair_RV
*36

*abandoned
SELECT b.grel,b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,h.report as hreport,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) ;
	from gnt a inner join gnt b on a.gntnum=b.hdptr and b.acfpair=''RV'' AND a.report>'' '';
	inner join lexemev l on a.lemma=l.lemma ;
	inner join report r on b.report=r.report;
	left outer join hlemrepsem h on a.lemma=h.lemma and b.report=h.report and b.semfunc=h.semfunc and h.report=''CAL'';
	GROUP BY b.grel,r.roword3,b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep,h.report INTO CURSOR acfpair_RV
*63
*note that although octhanptr is used as a visual differentiator, the 6 sufficient determinants of both report and othanptr are
 	case-class-hclass-verbtype-voic-hreport, which are all standard determinants
SELECT b.grel,b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,h.report as hreport,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) ;
	from gnt a inner join gnt b on a.gntnum=b.hdptr and b.acfpair=''RV'' AND a.report>'' '';
	inner join lexemev l on a.lemma=l.lemma ;
	inner join report r on b.report=r.report;
	left outer join hlemrepsem h on a.lemma=h.lemma and b.report=h.report and b.semfunc=h.semfunc ;
	GROUP BY b.grel,r.roword3,b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep,h.report INTO CURSOR acfpair_RV3
*63
SELECT case,class,hclass,verbtype,voic,hreport,cOUNT(*) FROM acfpair_rv3 GROUP BY case,class,hclass,verbtype,voic,hreport HAVING COUNT(*)>1
*proof that the 6 determinants determine both report and octhanptr>0 for acfpair=Rv

grel and report Decision Tree for acfpair=RV 4Jun16
octhanptr>0 grel=OCJ (hlemrepsem.report)			class=J/o	class=p	hreport
1				hclass=fnp	case=A(N)				OCJ		OCJP
				hclass=f		case=G							OCJPG
octhanptr=0 
	verbtype=e grel=PCJE
2				hclass=f 		case=N (class=o)		PNJ		PNJP (PERIF, hlemrepsem.report)
				hclass=n		case=A				PAJ		PAJP  (pnjp and pajp are siblings of class=J)
								case=N				PNIJ		
				hclass=p		case== (class=o)		PCJP
	verbtype<>e grel=PCJN
3		voic=P hclass=f		case=N				CALNJ		CALLP	(hlemrepsem.report)	
				hclass=p		case==				CALLJ		
	
4				hclass=f		case=N				PNJV		PNJVP 
				hclass=p		case==				PCJPV
		voic=A/M
5				hclass=f		case=N				PNJC		PNJCP (PARTC=PNJTX, hlemrepsem.report)
				hclass=n		case=N				PNIJC		(pnjcp are siblings of class=J)
				hclass=n		case=A				PACJ
				hclass=p		case==				PCJPC
There are five main sets (OCJ, CALLJ, PNJ, PNJV,PNJC)
	and two special constructions PERIF and PARTC.				
	

SELECT b.report,count(*) FROM gnt a,gnt b WHERE b.acfpair=''RV'' AND a.gntnum=b.hdptr AND (a.voic$''AM'' or NOT a.lemma in (sele lemma FROM hlemrepsem WHERE report=''CALL'')) GROUP BY b.report
SELECT b.report,count(*) FROM gnt a,gnt b WHERE a.voic=''P'' AND b.acfpair=''RV'' AND a.gntnum=b.hdptr AND a.lemma in (sele lemma FROM hlemrepsem WHERE report=''CALL'') GROUP BY b.report
SELECT b.report,count(*) FROM gnt a,gnt b WHERE b.octhanptr=0 AND b.acfpair=''RV'' AND a.gntnum=b.hdptr AND (a.voic$''AM'' or NOT a.lemma in (sele lemma FROM hlemrepsem WHERE report=''CALL'')) GROUP BY b.report


SELECT b.case,r.rcase,b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.casexcep,count(*),min(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' GROUP BY b.case,r.rcase,b.hclass,b.class,r.report,r.descr,l.verbtype,a.voic,b.casexcep


SELECT b.class,b.hclass,r.report,r.descr,l.verbtype,a.voic,b.case,count(*),MAX(b.octhanptr),MIN(b.gntnum),MAX(b.gntnum) from report r,gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.report>'' '' AND a.gntnum=b.hdptr AND b.report=r.report AND r.acfpair=''RV'' AND NOT ''CAL''$r.report GROUP BY b.hclass,b.class,b.case,r.report,r.descr,l.verbtype,a.voic,b.case
', N'SELECT b.* FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJo'' AND a.class$''fnp'' INTO CURSOR temp1', N'acfpair=RV 23Sep19
SELECT b.* FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.acfpair=''R'' AND b.class$''pJo'' AND a.class$''fnp'' INTO CURSOR temp1
*758 using acfpair=R

First set of conditions for deriving acfpair=RV
1. acdfunc=R
(2. class=pJo)
(3. hclass=fnp)
The reason that deriving acfpair=RV from acfpair=R is a tautology is because RV is the only acfpair that starts with R.

However if it is desired to derive acfpair=RV directly from dfunc=J, bypassing acfpair, 
	then the complex formula is also available from dfunc.comment where dfunc=J.

Second set of condition  for deriving acfpair=RV from dfunc=J without acfpair=R.	
*One set of 5 determinants for deriving acfpair=RV is (class,hclass,a.dfunc,artp,pronadj)
sele a.dfunc as dfunca,l.pronadj,b.* from gnt a,gnt b,lexeme l where a.gntnum=b.hdptr and b.dfunc=''J'' and b.lemma=l.lemma and (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') into cursor temp1
*758 not using acfpair=R. However this is not a determinant set to differentiate the grel or report within acfpair.

Set of differentiators derived by derivation from the second set
*Howeverer, using the derivation 5-determinants, other determinants can be added
	to make a new set of 6 determinants for differentiation (verbtype,hclass,class,hreport,case,truepass)
sele h.report as hreport,a.dfunc as dfunca,v.verbtype,a.truepass as truepassa,b.octhanptr>0 as oc,b.* ;
	from gnt  a inner join gnt b on a.gntnum=b.hdptr;
	inner join lexeme l on b.lemma=l.lemma;
	inner join lexemev v ON a.lemma=v.lemma and a.lexart=v.lexart ;  
	left outer join hlemrepsem h on a.lemma=h.lemma and b.report=h.report;
	where b.dfunc=''J'' and (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') into cursor temp1
*758

SELECT verbtype,hreport,COUNT(*) FROM temp1 GROUP BY verbtype,hreport HAVING COUNT(distinct grel)>1
*0 proof that the 2 determinants of the 3 grel within acfpair=RV are verbtype,hreport

SELECT verbtype,hreport,COUNT(*) FROM temp1 GROUP BY verbtype,hreport
*29
SELECT oc,grel,verbtype,hreport,COUNT(*) FROM temp1 GROUP BY oc,grel,verbtype,hreport INTO CURSOR temp2
*29
acfpair=RV grelDecision Tree 23Sep19
verbtype	hreport		grel
1 e						PCJE
2 not e		OCxx		OCJ
3			not OC		PCJN

*****interlude:
*combining sql for temp1 with the grouping in one step. so what. 
sele v.verbtype,h.report,b.grel,count(*) ;
	from gnt  a inner join gnt b on a.gntnum=b.hdptr;
	inner join lexeme l on b.lemma=l.lemma;
	inner join lexemev v ON a.lemma=v.lemma and a.lexart=v.lexart ;  
	left outer join hlemrepsem h on a.lemma=h.lemma and b.report=h.report;
	where b.dfunc=''J'' and (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') ;
	group by b.grel,v.verbtype,h.report into cursor temp3
29
SELECT report,verbtype,COUNT(*) FROM temp3 GROUP BY report,verbtype HAVING COUNT(distinct grel)>1
*0 proof that the 2 determinants of grel within acfpair=RV are berbtype, hreport in one step.
*The reasone that hlemrepsem.report can act as a determinant, without octhantpr,
	and reduce the number of determinants of grel to a mere 2,
	is because all head lemma occurrences of reports in grel=OCJ are in hlemrepsem.dbf and thus license them.
	
******** Below we derive all 3 grel and 23 report within acfpair=RV (without even using RV)
by 6 determinants (hreport, verbtype, class, case, hclass, truepass)
This report Decision Tree for acfpair=RV goes above and beyond the the normal acfpair requirements
	by giving the determents for all the grel AND reports for acfpair=RV.

sele v.verbtype,h.report as hreport,b.class,b.hclass,b.grel,b.report,b.case,a.truepass,count(*) ;
	from gnt  a inner join gnt b on a.gntnum=b.hdptr;
	inner join lexeme l on b.lemma=l.lemma;
	inner join lexemev v ON a.lemma=v.lemma and a.lexart=v.lexart ;  
	left outer join hlemrepsem h on a.lemma=h.lemma and b.report=h.report;
	where b.dfunc=''J'' and (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') ;
	group by b.grel,v.verbtype,h.report,b.class,b.hclass,b.report,b.case,a.truepass into cursor temp3
*51 (this is the same SQL as the 29 above, but the grouping uses 6 determinants, instead of 2
	(because report needs a finer breakdown, 6,  than grel, 2)

SELECT verbtype,hreport,class,hclass,truepass,case,COUNT(*),MIN(report),MAX(report) FROM temp3 GROUP BY verbtype,hreport,class,hclass,truepass,case HAVING COUNT(distinct report)>1
*0 proof that the 6 determinants within acfpair=RV determine all 23 reports along with the grel

grel and report for acfpair=RV Decision Tree 23Sep19. This decision tree goes above and beyond the call of duty.	
hreport=OC/verbtype=e	class	case	hclass truepass
OC	 (OCJ)					p		A						OCJP (108)
									G						OCJPG (6)
							J		A						OCJ (52)
e (PCJE)					p		=		p				PCJPP (2)
									A		n				PAJP (6)
									N		f				PERIF (116)=hlemrepsem.report
															PNJP (7) =hlemrepsem.report
							Jo		=		p				PCJE (29)
									A		n				PAJ (38)
									N		n				PNIJ (10)
									N		f				PNJ (331)
not OC, not link (PCJN)			
							p		N		f		act		PNJCP (4)=hlemrepsem.report											
															PNJTX	(7)=hlemrepsem.report
													pass	CALLP (1)=hlemrepsem.report
															PNJVP (2)=hlemrepsem.report
							J		=		p		act		PCJPC (4)
													pass	PCJPV (1)
															CALLJ (6)=hlemrepsem.report
									A		n				PAJC (4)
									N		n				PNICJ (1)
									N		f		act		PNCJ (12)
													pass	CALNJ (2)=hlemrepsem.report
													pass	PNJV (11)
');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Zs', N'Z', N's', N'Ss', N'substantival modifier (substantivizer), (genitive, appositive)                  ', 11, 3651, 8, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Js', N'J', N's', N'Js', N'attributive modifier (adjectival substantivizer)                                ', 12, 9310, 21, NULL, N'SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''J'' AND NOT b.class$''nNO'' AND a.report>'' '' INTO CURSOR temp1', N'acfpair=Js 23Sep19
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''J'' AND NOT b.class$''nNO'' AND a.report>'' '' INTO CURSOR temp1
*14287
1. acdfunc=J
(2. class<>nNO)
The reason that deriving acfpair=Js from acfpair=J is a tautology is because Js is the only acfpair that starts with J.

However if it is desired to derive acfpair=Js directly from dfunc=J, bypassing acfpair, 
	then the complex formula is also available from dfunc.comment where dfunc=J.
SELECT b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.lemma=l.lemma AND a.report>'' '';
	AND NOT (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') into cursor temp1
*14287
SELECT b.senrn<a.senrn as ord,l.predpos,a.art as arta,a.artp as artpa,b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.lemma=l.lemma AND a.report>'' '';
	AND NOT (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') into cursor temp1

SELECT b.senrn<a.senrn as ord,l.predpos,l.prontyp,a.art as arta,a.artp as artpa,a.dfunc as dfunca, not  isnul(r.gntnum) as hart,b.senrn<r.senrn as prolep,a.claustyp as claustypa,a.lemma=''OS'' as jorel, a.report$''SUBJD,TCLFT''  and a.class<>''f'' as aq,b.* FROM gnt b;
	inner join gnt a on a.gntnum=b.hdptr AND a.report>'' '' ;
	inner join lexeme l on b.lemma=l.lemma;
	left outer join gnt r on a.gntnum=r.hdptr and r.class=''A'' and r.acfpair=''J'';
	WHERE  b.dfunc=''J'';
	AND NOT (b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'') into cursor temp1
SELECT grel,class,arta,predpos,ord,prolep,art,count(*),MIN(grel),MAX(grel) FROM temp1 GROUP BY grel,class,arta,predpos,ord,prolep,art  INTO CURSOR temp2

SELECT class,arta,predpos,ord,prolep,art,count(*),MIN(grel),MAX(grel) FROM temp1 GROUP BY class,arta,predpos,ord,prolep,art  having count(distinct grel)>1
*0. proof that the 6 determinants (class, a.art,predpos, leading/trailing, prearticular, b.art )uniquely determine the 6 grel for acfpair=Js.

acfpair=Js grel Decision Tree 23Sep19
	head artic?	class	art	ord  prolep=prearticular predpos						report
1. 	anarthrous	BJMPTfop															JANAR (1494)
2.					B (lemma=WS)  (anarthrous trailing)								WSJ (7)
2.	articular		A																	A (6479)
3.   					Jop prolep	 or  predpos and ord=.f. and prolep=.f. and art='' '' 	JPPOS (320)
4.					BJMPop	art=blank and ord=.t. and prolep=.f. (leading)		JAPOS (640)
					BJPMop	art=a (trailing artic)	 								JAPOS
5.					PMfp		art=blank and ord=.f. (trailing anarth)					JORG (286)

SELECT ord,class,hclass,art,artp,arta,artpa,dfunca,prolep,claustyp,claustypa,jorel,aq,predpos,prontyp,COUNT(*),COUNT(distinct report) as cnt2,MIN(report),MAX(report),MIN(gntnum),MAX(gntnum) FROM temp1 GROUP BY ord,class,hclass,art,artp,arta,artpa,dfunca,prolep,claustyp,claustypa,jorel,aq,predpos,prontyp INTO CURSOR temp2
*263
SELECT ord,class,hclass,art,artp,arta,artpa,dfunca,prolep,claustyp,claustypa,jorel,aq,predpos,prontyp,COUNT(*),MIN(report),MAX(report),MIN(gntnum),MAX(gntnum) FROM temp1 GROUP BY ord,class,hclass,art,artp,arta,artpa,dfunca,prolep,claustyp,claustypa,jorel,aq,predpos,prontyp having count(distinct report)>1 
*this proves that these 15 determinants of report within acfpair=Js virtually determine the report.
The only 2 that are left are JRO-JROD (which is dependent on intervening punctuation) and report=AQ/A, which is semantic.
Yes this is a big list of determinants, but it is a big list of 52 reports with lots of differentiation.
With the articulars, it is the biggest acfpair at 21%.
I have not taken the trouble to spell out all the 52 reports with the 15 determinants in one overview here.
The reader can view the report breakouts in the 6 grel.comment2.');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'BV', N'B', N'V', N'BV', N'adverbial modifier of a verb                                                    ', 13, 7835, 17, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'BP', N'B', N'P', N'BP', N'adverbial modifier of a preposition                                             ', 14, 138, 0, NULL, N'SELECT * FROM gnt WHERE dfunc=''B'' AND hclass$''PM'' INTO CURSOR temp1', N'acfpair=BP (adverbial to a preposition)
SELECT * FROM gnt WHERE dfunc=''B'' AND hclass$''PM'' INTO CURSOR temp1
1. dfunc=B
2. head class=P/M

SELECT b.acfpair,b.grel,b.class,b.report,l.wstyp,l.negmo,l.conjtyp,COUNT(*),MIN(b.lemma),MAX(b.lemma) ;
	FROM gnt a,gnt b,lexeme l;
	WHERE a.gntnum=b.hdptr AND a.class$''PM'' AND b.dfunc=''B'' AND b.lemma=l.lemma;
	 GROUP BY b.acfpair,b.grel,b.report,b.class,l.wstyp,l.negmo,conjtyp  into cursor temp1

SELECT class,wstyp,negmo,conjtyp FROM temp1 GROUP BY class,wstyp,negmo,conjtyp HAVING COUNT(distinct report)>1
*proof that the 5 grel and 10 reports of  acfpair=BP are determined by the 5 determinants: class,wstyp,negmo,conjtyp

grel and report Decision Tree for acfpair=BP
wstyp/negmo	class	lemma		report				grel
				f					NAMLYP (1)		BP
				P					APPP (8)			BP
				J					BBP (13)			BP
				B					BP (13)			BP
				T (GE)				EMPHP (1)		BP
conjtyp=x		C					EXCEP (3)			BP
conjtyp=S		T (AN)				EVERP (1)			EVER
conjtyp=C		C					ALSP (27)			ALSEV
negmo=M/O	C/T					NEGP (56)			NEG
wstyp=W		BCT				WSTP (25)			WST	');

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Bs', N'B', N's', N'Bs', N'adverbial modifier of a substantive                                             ', 15, 231, 1, N'acfpair=Bs needs head class=noun or personal pronoun, as a policy. 
class must not be substantival or prepositional (class=accusative J,B,T,C,f)
If, instead, the head is a verb or preposition, with a substantival dependent function (especially articular), then acfpair = BV or BP, not Bs.

SELECT b.class,b.hclass,b.art,b.case,count(*),MIN(b.lemma),MAX(b.lemma),MIN(b.grel),MAX(b.grel) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Bs'' GROUP BY b.class,b.hclass,b.art,b.case
SELECT b.class,b.hclass,b.art,b.case,count(*),b.lemma,MIN(b.grel+b.report),MAX(b.grel+b.report) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Bs'' GROUP BY b.class,b.hclass,b.art,b.case,b.lemma into cursor distrib_bs_lemma
BROWSE LAST FOR cnt>9
Most of these are KAI, MJ, OU WS 

Adverbs like hopefully, supprisingly, significantly etc sometimes specifically modify nouns.

Consider the statement "He read the newspaper, specifically the article about the accident.
Clearly "specifically" is an adverb that refers to (modifies) "article".
So clearly an adverb can modify a noun, not only a verb, adverb or adjective, when needed, exceptionally,
	and every one knows exactly what it means,
	and it is not ungrammatical.
Everyone is welcome, especially the children. Especially is adverbial to children.
We brought the whole family, and also the dog. Also is adverbial to dog.
She likes flowers, namely roses. Namely is clearly an adveb that modifies roses.
They borded the animals, i.e. their dogs. I.e. is an advebial clause modifying dogs.
She met many people but significantly her future husband.
John ate the potatoes and surprisingly the Brussels sprouts. Surprisingly modifies the verb ate elliptically, but not that he ate potatoes. It only specifically modifies Brussels sprouts.



So don''t sqwawk that adverbs may not modify nouns.
It is true that the sentence is elliptical with an understood second "read", which is the "real" head of "specifically".
But consider the statement "He read the newspaper--the article about the accident."
Obviously it is equally elliptical, with an equally understood second read.
But grammarians do not supply the ellips in order to label the word functions just because it contains the long dash.
The "article" is an appositive, specifying exactly the part of the newspaper he read.
The words "especially", "namely", "pincipally" and many other adverbs are often used in this way  in English to modify nouns.
The Greeks did the same.
It is neither rare nor ungrammatical.
The same elliptical consideration extends to adverbial clauses as modifiers of nouns.
He often read a book a week, or two if he could find time.
The conditional (adverbial) modifier "if he could find time) refers only to "two", not to "a book".
The verb "read" has two objects, and the conditional clause only refers to one of them.
So the adverbial clause does not refer to the verb itself, but only to one of the objects.
Normally a modifier of a noun is attributive or genitive, but attributive clauses are relative (or interrogative relative), not main or subordinator clauses.
Main or subordinator clauses that modify nouns are epexegetical and substantival, on the analogy of an appositive.
It is an appositive description, like a quote, which is also substantival.
The ambiguity/inconsistency enters where the epexegetical clause is adverbial (e.g. temporal or causal, for example introduced by INA).
Logically, the consistent thing to do would be to make all the adverbial (SCONJ) EPEX have acfpair=''Bs'' and report=''BNV'' and SCONJ=CMPLZ stay epexegetical.







See sqlnum=1234

This follows the order of default function policy that the hfunc should match the lexical category of the head rather than the function.
In hfuncderiv.dbf, if a.lxcat=V and b.dfunc=B, then b.hfunc<>s.
Therefore sqlnum=1234 is redundant with hfuncderiv (sqlnum=1079,1080,1081):
	select hfuncderiv.dbf
	BROWSE LAST FOR lxcat$''VB'' AND bdfunc=''B'' AND hfunc=''s''
This option is prohibited to the coder.

******20Jan15 Consider the broad concept of adverbial modifiers of substantivals. Some of them are adverbial modifiers of verbal substantivals.
They are both largely hidden, tucked away in three places.
1. acfpair=Bs
2. acfpair=Js
3. acfpair=Zs grel=SSMOD 
	report=ONOM for dative ONOMATI represent noun equivalents of PP that would modify the noun attributively
		Elliptically they functions as adverbial to the participle KEKLJMENOS called by the name 

SELECT acfpair,grel,lxcat,class,count(*) FROM GNT WHERE hfunc=''s'' GROUP BY acfpair,grel,lxcat,class


report=ONOM is for dative ONOMATI that represents a noun equivalents of PP (by name) that would modify the noun attributively.
Elliptically it functions as adverbial of means to the participle KEKLJMENOS called by the name.

report=IOVN,DATN are conceptually dative complements (not adverbial) of verbal nouns. However since genitive is the case for complements of nouns (objective or subjective), these complements fall into the special SSMOD category.
', NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Bj', N'B', N'j', N'Bj', N'adverbial modifier of an adjective                                              ', 16, 196, 1, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Bb', N'B', N'b', N'Bb', N'adverbial modifier of an adverb                                                 ', 17, 48, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Bc', N'B', N'c', N'Bc', N'adverbial AN/EAN (EVER) modifier of a conjunction                               ', 18, 9, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'CV', N'C', N'V', N'CV', N'conjunction of a verb                                                           ', 19, 4487, 10, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'CP', N'C', N'P', N'CP', N'conjunction of a preposition                                                    ', 20, 206, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Cs', N'C', N's', N'Cs', N'conjunction of an substantival head                                             ', 21, 762, 2, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Cj', N'C', N'j', N'Cj', N'conjunction of an adjectival head                                               ', 22, 180, 0, NULL, NULL, NULL);

INSERT INTO [acfpair] ([ACFPAIR], [ACDFUNC], [REPHFUNC], [FPAIR], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT], [ACFPAIRDER], [COMMENT2]) VALUES (N'Cb', N'C', N'b', N'Cb', N'conjunction of an adverbial head                                                ', 23, 30, 0, NULL, NULL, NULL);

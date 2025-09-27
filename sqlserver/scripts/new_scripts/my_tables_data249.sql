INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (1, N'finite verb, not enclitic                                                       ', N'*scope of accented nonclitic finite verb (accrul0=1)
*the finite exceptions are some enclitics in accrul0=10 and some unaccented Hebrew verbs in accrul0=9
SELECT * FROM tempdbf1 WHERE class=''f'' AND NOT iacctyp$''IEPep'' AND cacctyp>'' '' AND accrul00<>1;
	OR accrul00=1 AND (class<>''f'' OR cacctyp='' '' OR iacctyp$''IEPep'')
*0
SELECT * FROM parsedinfl p,accrul a,infl i WHERE p.mword=i.mword and p.accrul=a.accrul  AND (class=''f'' AND NOT iacctyp$''IEPep'' AND cacctyp>'' '' AND accrul0<>1)
*0
SELECT * FROM parsedinfl p,accrul a,infl i WHERE p.mword=i.mword and p.accrul=a.accrul  AND ((class<>''f'' OR iacctyp$''IEPep'' OR cacctyp='' '') AND accrul0=1)
*0', N'X', 10905, 37, 18154, 13);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (2, N'infinitive                                                                      ', N'SELECT t.ppart,t.ptcdomain,t.miw,t.CACCTYP,COUNT(*),t.cjug,t.reces,a.accrul,MIN(t.sylcnt),MAX(t.sylcnt),MIN(t.mword+t.MLEMMA),MAX(t.mword+t.MLEMMA);
	 FROM tempdbf1 t,accrul a WHERE a.accrulor=t.accrulor AND t.class=''n'' GROUP BY t.ppart,t.ptcdomain,t.miw,t.reces,t.CACCTYP,t.cjug,a.accrul
1. 	1PA M AC	sylcnt>2				14 EISIENAI* (14) 3
1b	1PA M C	sylcnt=2				12 EINAI (2) 3
2	1PA W	A	noncontract			12 AGEIN* (155) 2
3	1PA W P	contract  	sylcnt>1	13 APOLEIN* (91) 1
3b	1PA W	P	contract	sylcnt=1	12 DEIN (3) 1
4	1PM WM 3	noncontract			12 AGESQAI, PARADIDOSQAI* (93) 4
4b	1PM M C	cjug=Kk trunk sylcnt=214 EPIKEISQAI, KAQJSQAI (3) prefixed (rule that accent may not fall on prefix) 3
5	1PM W C	contract sylcnt>2		14 AITEISQAI* (46) 3
5v	1PM W C	contract  sylcnt=2		12 KTASQAI (1) 3
6	2FM MW 3							12 ESESQAI, EISELEUSESQAI * (2) 4
7	3AA MW CA	cjug<>2 sylcnt>2	14 AFEINAI, AGORASAI* (239) 3
7b	3AA MW CA	cug<>2 sylcnt=2	12 DOUNAI, SBESAI, BREXAI (24) 3
8	3AA W	P		cjug=2	sylcnt>1	13	AFELEIN* (63) 2
8b	3AA W	P		cjug=2 sylcnt=1	12 PEIN (1) 2
9	3AM MW A		not 1st aorist		14 APOLESQAI* (11) 3
10	3AM MW 3		1st aorist			12 ENDEIXASQAI* (45) 4
11a 4RA MW A						14 DIATETACENAI* (22) 3
11b 5RM W	 AC						14 GEGENJSQAI* (10) 3
11c 6AP MW C						14 ACQJNAI*  (89)  3

1. paroxytone EIN (1 morphology)
SELECT * FROM tempdbf1 WHERE class=''n'' AND voic=''A'' AND cjug$''1''
*155

2.  properispomenon EIN (2 morphologies)
SELECT * FROM tempdbf1 WHERE class=''n'' AND voic=''A'' AND cjug$''aeozE2''
*158

3. penult AI (6 morphologies) 
SELECT ppart,voic,tens,miw,cacctyp,cjug,* FROM tempdbf1 WHERE class=''n'' AND (tens=''P'' AND voic=''A'' AND miw=''M'' ;
	OR tens=''P'' AND voic$''M'' AND cjug$''Kk'' 	OR tens+miw=''PW'' AND  voic$''PM'' AND cjug$''aeo'' OR tens+voic=''AA'' AND cjug<>''2'' ;
	OR tens+voic=''AM'' AND cjug<>''3'' OR ppart$''456'') INTO CURSOR temp16
*461

SELECT ppart,voic,tens,miw,cacctyp,cjug,* FROM tempdbf1 WHERE class=''n'' AND (tens=''P'' AND voic=''A'' AND miw=''M'' OR tens=''P'' AND voic$''M'' AND cjug$''Kk'' ;
	OR tens+voic+miw=''PMW'' AND cjug<>''1'' OR tens+voic=''AA'' AND cjug<>''2'' OR tens+voic=''AM'' AND cjug<>''3'' OR ppart$''456'')
*432

SELECT * FROM tempdbf1 WHERE class=''n'' AND (tens=''P'' AND voic=''A'' AND miw=''M'' OR tens=''P'' AND voic$''M'' AND cjug$''Kk'' ;
	OR tens+voic+miw=''PMW'' OR tens+voic=''AA'' AND cjug<>''2'' OR tens+voic=''AM'' AND cjug<>''3'' OR ppart$''456'')
*468

SELECT * FROM tempdbf1 WHERE class=''n'' AND cacctyp$''AC'' AND ''AI ''$mword
616

4. proparoxytone QAI (3 morphologies
SELECT cjug,* FROM tempdbf1 WHERE class=''n'' AND (voic$''PM'' and tens$''PF'' AND NOT cjug$''aoeKk'' OR voic+tens+cjug=''MA3'')
*140


SELECT * FROM tempdbf1 WHERE class=''n'' AND cjug$''3'' AND voic$''PM'' and tens$''PFA'' 

*SELECT cjug,* FROM tempdbf1 WHERE class=''n'' AND voic$''PM'' and tens$''P'' AND NOT cjug$''aoeKk'' AND cacctyp<>''3''
*SELECT cjug,* FROM tempdbf1 WHERE class=''n'' AND voic$''PM'' and tens$''F''  AND cacctyp<>''3''
*SELECT cjug,* FROM tempdbf1 WHERE class=''n'' AND voic$''M'' and tens$''A'' AND cjug=''3'' AND cacctyp<>''3''
*93, 2, 45
SELECT cjug,* FROM tempdbf1 WHERE class=''n'' AND voic$''PM'' and tens$''PF'' AND NOT cjug$''aoeKk''  AND cacctyp<>''3''

****************
Group the 11 basic categories into 4 accent types A n, P n, AC ai, 3 ai

2	1PA W	A	noncontract			12 AGEIN* (155)

3	1PA W P	contract  	sylcnt>1	13 APOLEIN* (91)
3b	1PA W	P	contract	sylcnt=1	12 DEIN (3)
8	3AA W	P		cjug=2	sylcnt>1	13	AFELEIN* (63)
8b	3AA W	P		cjug=2 sylcnt=1	12 PEIN (1)

1. 	1PA M AC	sylcnt>2				14 EISIENAI* (14)
1b	1PA M C	sylcnt=2				12 EINAI (2)
4b	1PM M C	cjug=Kk trunk sylcnt=214 EPIKEISQAI, KAQJSQAI (3) prefixed (rule that accent may not fall on prefix)
5	1PM W C	contract sylcnt>2		14 AITEISQAI* (46)
5v	1PM W C	contract  sylcnt=2		12 KTASQAI (1)
7	3AA MW CA	cjug<>2 sylcnt>2	14 AFEINAI, AGORASAI* (239)
7b	3AA MW CA	cug<>2 sylcnt=2	12 DOUNAI, SBESAI, BREXAI (24)
9	3AM MW A		not 1st aorist		14 APOLESQAI* (11)
11a 4RA MW A						14 DIATETACENAI* (22)
11b 5RM W	 AC						14 GEGENJSQAI* (10)
11c 6AP MW C						14 ACQJNAI*  (89) 

4	1PM WM 3	noncontract			12 AGESQAI, PARADIDOSQAI* (93)
6	2FM MW 3							12 ESESQAI, EISELEUSESQAI * (2)
10	3AM MW 3		1st aorist			12 ENDEIXASQAI* (45)

The main idea here is to organze accrul by cacctyp by morpholoical categories.

***********************
This is a breaking point. The whole default recessive idea that formerly pervaded the absolute accent project is now mostly eliminated (as introducing unnecessary complexity) except for the two specific categories: finite verbs and general NOoAJ lemmas.

Since the goal is to predict the cacctyp from the morphology,
	accrul should give the morphological determinants (and the cacctyp)
	and the accrul should be grouped under accrul1 by class and by cacctyp
The idea of grouping all of the morphological determinants with the same cacctyp is wrong and confused.

A. paroxytone EIN
SELECT * FROM tempdbf1 WHERE class=''n'' AND voic=''A'' AND cjug$''1''
*155

12
2	1PA W	A	noncontract			12 AGEIN* (155)

B.  properispomenon EIN (2 morphologies)
SELECT * FROM tempdbf1 WHERE class=''n'' AND voic=''A'' AND cjug$''aeozE2''
*158

13
3	1PA W P	contract  	sylcnt>1	13 APOLEIN* (91)
3b	1PA W	P	contract	sylcnt=1	12 DEIN (3)
8	3AA W	P		cjug=2	sylcnt>1	13	AFELEIN* (63)
8b	3AA W	P		cjug=2 sylcnt=1	12 PEIN (1)

C. penult AI (5 morphologies)
14
1. 	1PA M AC	sylcnt>2				14 EISIENAI* (14)
1b	1PA M C	sylcnt=2				12 EINAI (2)
15
4b	1PM M C	cjug=Kk trunk sylcnt=214 EPIKEISQAI, KAQJSQAI (3) prefixed (rule that accent may not fall on prefix)
5	1PM W C	contract sylcnt>2		14 AITEISQAI* (46)
5v	1PM W C	contract  sylcnt=2		12 KTASQAI (1)
16
7	3AA MW CA	cjug<>2 sylcnt>2	14 AFEINAI, AGORASAI* (239)
7b	3AA MW CA	cug<>2 sylcnt=2	12 DOUNAI, SBESAI, BREXAI (24)
17
9	3AM MW A		not 1st aorist		14 APOLESQAI* (11)
18
11a 4RA MW A						14 DIATETACENAI* (22)
11b 5RM W	 AC						14 GEGENJSQAI* (10)
11c 6AP MW C						14 ACQJNAI*  (89) 

D. proparoxytone AI (3 morpholoies)
19
4	1PM WM 3	noncontract			12 AGESQAI, PARADIDOSQAI* (93)
6	2FM MW 3							12 ESESQAI, EISELEUSESQAI * (2)
10	3AM MW 3		1st aorist			12 ENDEIXASQAI* (45)

There are a lot of morphologies, but only 4 ending-accent type that can be squeezed into only 4 rules.
', N'X', 914, 3, 2305, 2);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (3, N'participial ptclemma (1 per mlexeme and ptcdomain)                              ', N'Comprehensive breakdown of participial lemmas into 13 groups which is grouped by 4 accrules 15,16,17,18.
SELECT b.ptcdomain,b.miw,b.ppart,MIN(b.cjug),MAX(b.cjug),COUNT(*),b.reces,a.accrul,b.cacctyp,MIN(mword),MAX(mword),MAX(sylcnt) FROM tempdbf1 b, accrul a ;
	WHERE b.class=''p'' AND b.ptclemml=''L'' AND NOT b.iacctyp$''IEe'' AND cacctyp>'' '' AND a.accrulor=b.accrulor ;
	GROUP BY b.ptcdomain,b.miw,b.ppart,b.reces,a.accrul,b.cacctyp into cursor particip_distrib
*27 This SQL groups ptcdomain,miw,reces,cacctyp into 27 groups,
	which is combined into the following 13 groups,
	which is grouped by the 4 reces-cacctyp into the 4 accrul
0	sylcnt=0				10		ROP	15	4 rows combined S/WN
1 	1PA	MI				27 		- O		16	1 S
2	1PA	contract		219	-P		18	1 WN
3	1PA	non contract	341	R A		15	1 WN
4	1PM					370	R 3		15	2 MENOS
5	F 		cjug=L			2		- P		18	1 WN
6	F		cjug<>L		13		R 3		15	5 WN MENOS	
7	3AA	cjug=MI,2WS	100	- O		16	2	not 1st aorist WN/S
8	3AA	cjug=3			342	R A		15	2	1st aor AS
9	3AM					107	R 3A	15	2 MENOS
10	ppart=4				71		-O		16	2 WS
11	ppart=5				248	-A		17	2 MENOS middle
12	6AP					148	-O		16	2 QEIS
*Completely new direction for accrul 9May21 (see the same development in infinitives, same date)
No. See GC MVP Accent Rules draft 2 for the new division into 9 accrul
	each with 1 ending-cacctyp and 1-4 morphologies (which are a partition of all morphologies
	so that the 16 morphologies are determinants of the other 3 variables.
actually 16 morphologies regrouped into 9 rules.
This organization sets the accent rules completely free from the recessive idea except for
	finite verbs and the general NOoAJ lemmas, finally shrinking the useful but limited concept, recessive
	back down to the proper scope of its utility.
This also simplifies (very important) the relation between accrul and cacctyp
	and virtually eliminates the sticky problem of which long monosyllabics are oxytone/perispomenon.
I had found a useful concept, recessive (default recessive) which was not only usefil in finite verbs,
	but even moreso in retentive derivitives of non participial lemmas,
	and then rammed it artificially onto all the accent rules (except maybe clitics and unparsed).
But the program passed the point of deminishing returns and increased the complexity and shed 
	more burdonsome pedantry than insight.
	', N'X', 2017, 7, 1722, 1);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (4, N'accented declensional mlemma (noun, pronoun, adject, article, not participles)  ', NULL, N'X', 3860, 13, 9830, 7);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (5, N'gen-dat derived rules                                                           ', N'accrul0=5 is the gen-dat non quantitative derived declentional section with 5 accrule accent type rules.
SELECT cacctyp,ult,COUNT(*) FROM tempdbf1 WHERE quantderiv<>''Q'' AND case2=''G'' AND accrul00=5 GROUP BY cacctyp,ult
all non quantitative gen-dat have short ultima and are oxytone, or have long ultima and are perispomenon
all oxytone in nom-acc with long ultimas are perispomenon, but the shorts are all cacctyp=3AO.
All long oxytone or paroxytone are quantitative in section accrul0=7
oxytone short ultima 110
perispomenon long ultima 776
SELECT accrul0,cacctyp,ult,COUNT(*),COUNT(distinct a.accrule),MIN(accruld),MAX(accruld) FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND accrul00=5 GROUP BY accrul0,cacctyp,ult
', N'G', 886, 3, 13643, 10);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (7, N'quantity derived rules                                                          ', N'The accrul.accsql used by accrul.prg to populate parsedinfl.accrul in the quantitatively derived section (accrul0=7) all fail to use the process described in the label (accrul.descr) and instead use tempdbf1.qdaccrul (which are already populated in an earier section of accrul.prg before the accrul scanloop. In parallel, the actual method SQL described is stored in the label accrul.labelar7 
', N'Q', 10194, 35, 46936, 34);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (8, N'accented nonclitic unparsed classes                                             ', N'Scope of accented nonclitic unparsed classes (class$''PMBITC'' and cacctyp>'' '' and not iacctyp$''IEPep'')
This includes most unparsed (empty(pars7) but excludes unaccented (in accrul0=9) and clitics (in accrul0=10)


SELECT * FROM tempdbf1 WHERE class$''PMBITC'' AND cacctyp>'' '' AND NOT iacctyp$''IEPep'' AND NOT accrul in;
	(SELECT accrul FROM accrul WHERE accrul0=8)
*0
SELECT * FROM tempdbf1 WHERE (NOT class$''PMBITC'' OR cacctyp='' '' OR iacctyp$''IEPep'' )AND  accrul in;
	(SELECT accrul FROM accrul WHERE accrul0=8)
*0

SELECT * FROM parsedinfl p,infl i WHERE p.mword=i.mword AND class$''PMBITC'' AND cacctyp>'' '' AND NOT iacctyp$''IEPep'' AND NOT accrul in;
	(SELECT accrul FROM accrul WHERE accrul0=8)
*0
SELECT * FROM parsedinfl p,infl i WHERE p.mword=i.mword AND (NOT class$''PMBITC'' OR cacctyp='' '' OR iacctyp$''IEPep'' )AND  accrul in;
	(SELECT accrul FROM accrul WHERE accrul0=8)
*0', N'X', 495, 2, 26749, 19);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (9, N'unaccented inflection                                                           ', N'*scope of unaccented non-clitics (accrul0=9)
SELECT * FROM tempdbf1 WHERE cacctyp='' '' AND NOT iacctyp$''IEPep'' AND NOT accrul in (SELECT accrul FROM accrul WHERE accrul0=9)
SELECT p.* FROM parsedinfl p,infl i,accrul a WHERE p.mword=i.mword AND p.accrul=a.accrul;
	AND i.cacctyp='' '' AND NOT p.iacctyp$''IEPep'' AND a.accrul0<>9
SELECT p.* FROM parsedinfl p,infl i,accrul a WHERE p.mword=i.mword AND p.accrul=a.accrul;
	AND i.cacctyp>'' '' AND NOT p.iacctyp$''IEPep'' AND a.accrul0=9
', N'X', 37, 0, 1380, 1);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (6, N'nom-acc-voc derived rules                                                       ', N'Each of the accrul in accrul0=6 has one accrul1 in descending inflcnt order except the 5 gen-dat primatives,  which come last.
', N'A', 98, 0, 466, 0);

INSERT INTO [accrul0] ([ACCRUL0], [DESCR], [COMMENT], [QUANTDERIV], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT]) VALUES (10, N'clitics                                                                         ', N'Scope of clitics (accrul0=10) whether accented or not. parsedinfl$''IEPep''
unenclitic (perispomenon SOU or paroxytone ESTIN) , unaccented or accented enclitic or proclitic (inherent property of each of the 137 clitic inflections)

SELECT * FROM tempdbf1 WHERE iacctyp$''IEPep'' AND accrul<>100 OR NOT  iacctyp$''IEPep'' AND accrul=100
SELECT * FROM parsedinfl WHERE iacctyp$''IEPep'' AND NOT accrul in (SELECT accrul FROM accrul WHERE accrul0=10)
SELECT * FROM parsedinfl WHERE NOT iacctyp$''IEPep'' AND accrul in (SELECT accrul FROM accrul WHERE accrul0=10)
', N'X', 137, 0, 17806, 13);

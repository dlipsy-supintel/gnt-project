INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (1, N'nearest verb: adverbial of a verb separated from head by intervening verb       ', N'see codpolnum=29.
23Jan19 this justification coding project is less than half done  with 216 remaining occurrences (see sqlnum=1522)
SELECT DISTINCT C.GNTNUM FROM gnt a ;
	INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' ;
	LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum ;
	LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 ;
	WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) ;
	AND ISNULL(jj.justtyp) INTO CURSOR (into1)
*216 interventions not completed
SELECT DISTINCT C.GNTNUM FROM gnt a ;
	INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' ;
	LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum ;
	LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 ;
	WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) ;
	AND ISNULL(jj.justtyp) AND a.periodcmpl=''P'' INTO CURSOR (into1)
*194 completed sentences with justreas not completed
	
SELECT DISTINCT C.GNTNUM FROM gnt a ;
	INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' ;
	LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum ;
	LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 ;
	WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) ;
	AND NOT ISNULL(jj.justtyp) AND a.periodcmpl=''P'' INTO CURSOR (into1)
*156
	
*172 interventions justreas completed

SELECT * FROM gnt WHERE acfpair=''BV'' AND periodcmpl=''P'' AND lxclass<>''V''
5623
SELECT * FROM gnt WHERE acfpair=''BV''  AND lxclass<>''V''
6300

wait window (216+156)/56.23
*6.62%
SELECT * FROM justreas WHERE justtyp=1
*28 reasons for the intervention (in the 172 interventions.', 21);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (2, N'nearest v:substantival complement of verb separated from head by intervening vrb', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (3, N'nearest verb: exemption to interrupt                                            ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (6, N'PP is attributive to anarthrous head (exceptions to adverbial PP policy 1689)   ', N'SELECT j.justreas,a.mvptr,a.class,a.lemma,a.report,b.* FROM gnt a INNER JOIN gnt b ;
	ON a.gntnum=b.hdptr AND (b.report=''JPRP'' OR b.report=''JPREP'') AND a.report>'' '';
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=b.gntnum AND inlist(j.justreas,36,37,40,41,42,43,44)
*182
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.report>'' '' AND b.class$''PM'' AND b.dfunc=''B''
*there are 3324  adverbial prepositions, mostly to verbs, virtually all anarthrous

******not important
SELECT b.dfunc,COUNT(*),ROUND(COUNT(*)/39.02,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''PM'' AND a.report>'' '' GROUP BY b.dfunc
dfunc
S		4%
J		11%
B		85%

SELECT b.art,b.grel,b.report,COUNT(*),ROUND(COUNT(*)/4.3,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''PM'' AND a.report>'' '' AND b.dfunc=''J'' GROUP BY b.grel,b.art,b.report
193 (44%) 122 (28%) JPREP (with anarthrous head) and 71 ( 16%) JPRP (with articular head) of the 430 attributive PP need justification
47% are J1/J2/J3
8% are JGEN needing no explanation.
**********

193 (5.2%) of the elegible anarthrous PP are attributive (report=JPREP/JPRPx), and the rest are adverbial.
WAIT WINDOW 18200/(3324+182)

SELECT distinct b.gntnum,b.report,c.report,c.class FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND (b.report=''JPRP'' OR b.report=''JPREP'');
	LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair$''Js,Zs'' AND NOT c.class$''PM'' AND a.gntnum2<b.gntnum2 AND b.gntnum2<c.gntnum2 WHERE NOT ISNULL(c.gntnum)
However, about 15 of these 193 are included as attributive due to later trailing modifiers of the head.

Junk below?
This is an irrelevant number.
SELECT a.art,COUNT(*),ROUND(COUNT(*)/4.3,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''PM'' AND a.report>'' '' AND b.dfunc=''J'' GROUP BY a.art
64% of attributive PP have articular heads and only 154 (36%) have anarthrous heads

SELECT b.grel,COUNT(*),ROUND(COUNT(*)/4.3,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''PM'' AND a.report>'' '' AND b.dfunc=''J'' GROUP BY b.grel
*For some reason this sql gets 200 anarthrous attributive PP with grel=JANAR (plus another 63 with JORG)
which appears to contradict the 154 below. Find out why.

SELECT b.dfunc,COUNT(*),ROUND(COUNT(*)/32.72,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''PM'' AND a.report>'' '' AND a.art='' '' GROUP BY b.dfunc
91% of PP with anarthrous head are adverbial, mostly to verbs.
Only 154 (5%) of these PP are attributive, exceptions to policy 

SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''PM'' AND b.dfunc=''J'' AND a.art='' '' AND a.report>'' ''
', 60);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (7, N'trailing uncoordinated genitive skips closest noun head candidate (exception)   ', N'Justification type 7 lists reasons for exceptions to coding policy 168
Justreas_xref indicates the genitive which has skipped over the preceding head.
This justification should also be extended to leading genitives.
', 136);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (8, N'person agreement exception (solecism)                                           ', N'This rare person agreement exception is put in justreason instead of inventing a colnam attribute gnt.persexcep like numbexcep.
1May19 justtyp=8 (justreas=66) is used in sqlnum=167,168.
justreas=45 sqlnum=1908,1909
all under codpolnum=191 person agreement (see other person agreement rules that are absolute, lacking exceptions)', 83);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (9, N'reason for subordinator clause independent fragment                             ', N'SELECT b.justreas,a.* FROM gnt a,justreas_xref b,gnt d,corresp c WHERE a.gntnum=c.gntnum AND c.subgntnum=d.gntnum AND d.report=''SCONJ'' AND a.report=''ISCLA'' AND a.gntnum=b.gntnum
', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (10, N'why negative with coordinate matrix verb has negcptr=0                          ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (11, N'samesubj infinitival object of DOKEW is report=IDN exceptionally instead of NOBJ', N'1May19  
Discourse is a major discriminator of control verb types (lexemev.verbtype) based on lexemev.disctyp1.
DOKEW is the only discourse control verb that may take a non-discourse infinitive (report=NOBJI) meaning SEEM
	which it usually does if samesubj, with one IDN exception (justtyp=11).', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (12, N'tack-on RC with indefinite pronoun instead of RP but with conjunct RC           ', N'This is a one-of-a kind RC construction.', 39);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (13, N'interrogative word without explicit interrogative clause                        ', NULL, 36);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (14, N'circumstantial participlesubject other than pronoun or number                   ', NULL, 53);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (15, N'resumption word                                                                 ', NULL, 115);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (16, N'marker preceded by npend which puts its position number high                    ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (17, N'single subject has naturally plural verb                                        ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (18, N'discourse subject not clausal or not subject of passive discourse verb          ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (19, N'genitive dependent of comparative is merely genitive, not comparative           ', N'exceptional discriminator for report GCMPR', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (20, N'genitive than comparative has positive head acting as a comparative             ', N'exception to derivation of report GCMPR', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (21, N'report=DOSUN is a coordinate sibling of a  DOSUN whose osrcptr matches          ', N'This justtyp=21 is for rrepder for report=DOSUM and it compensates for the limits of the referencing system where one source substitutes for a whole coordinate set.', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (22, N'anarthrous genitive of articular genitive is genitive, not app                  ', N'rrepder GEN2/APP', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (23, N'articular genitive of articular genitive is app, not genitive                   ', N'rrepder GEN2/APP', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (24, N'genitive of anarthrous genitive is genitive, not appositive                     ', N'rrepder: GEN, APP', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (25, N'negative in interrogative sentence is not QNEG                                  ', N'rrepder for QNEG', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (26, N'negative in non-interrogative sentence is QNEG                                  ', N'rrepder for QNEG', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (27, N'oblique DD fragments                                                            ', N'rrepder for report=DD', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (28, N'fully concordant adjective to articular head is appositive, not attributive     ', N'created 20Sep19 for RM12: 2 for sqlnum=339', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (29, N'articular phrase gap other than finite verb                                     ', N'This is an exception to sqlnum=1049, a general rule to gaps in articular phrases by interruptions other than finite verbs,
for bkchapvers=2P 1: 4, see notes.
', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (30, N'anarthrous participle other than ARCWN with substantival modifier (app/gen)     ', NULL, 54);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (31, N'bitransitive report=DO2                                                         ', N'9Oct19
rrepder comment2 for grel=DO
see rrepder for report=DO2', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (32, N'temporal dative relative pronoun                                                ', N'rrepder for report=TMPDO', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (34, N'relative pronoun of means                                                       ', N'rrepder for report=MEANS', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (36, N'local dative relative pronoun                                                   ', N'rrepder for report=LOCE', 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (37, N'second genitive on the same head (one not coordinated)                          ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (39, N'asyndeton conjunct is an explicit conjunct with kaigrp>0 for semantic reasons   ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (40, N'tack-on subject of singular finite verb fails to agree in number                ', NULL, 0);

INSERT INTO [justtyp] ([JUSTTYP], [DESCR], [COMMENT], [CODPOLNUM]) VALUES (41, N'exceptional neg mood cue verb PERIF/PERFN                                       ', NULL, 0);

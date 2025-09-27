INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (1, N'verbs that take adverbial genitives                                             ', N'h', N'although these lxrepdtrm.repset all are actually reports, nevertheless repsettyp=s (set), not r (report) because PIPLAW takes genitive that is participial or non-participial and both are adverbial, not substantival, and adverbial reports do not allow participles to be mixed with non-participles, so two genitive reports FILLG/FILLP need to be established to meet that separating rule. Therefore PIPLAW-FILLG-1 and PIPLAW-FILLP-1 could not both be rows since that would violate the UK. The alternative method of preserving the UK of lxrepdtrm would be to add the lxrepdtrm row PIPLAW-FILLP-25 (with a new lxdtrmtyp). However, this option would violate the spirit of keeping the reports of the same kind (genitive fill) under a unified umbrella when possible.');

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (2, N'substantives that serve as adverbial genitives                                  ', N'd', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (3, N'verbs that take genitive objects                                                ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (4, N'verb that takes adverbial dative                                                ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (6, N'sconj                                                                           ', N'd', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (7, N'accusative adverbials filla                                                     ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (9, N'passive verbs that take accusative substantival dop,retob                       ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (12, N'verbs that take subordinate complement cluase fcn                               ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (13, N'verbs that take main complement clause fcq                                      ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (14, N'verbs that take complementary participles partc                                 ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (15, N'mconj/qconj                                                                     ', N'd', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (16, N'verbs that take call                                                            ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (17, N'verbs that take oc                                                              ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (19, N'discourse head verbs that take IDN infinitives                                  ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (20, N'verbs that take perfn/infinitival object                                        ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (21, N'discourse ctrl verbs that take ID/DD discourse clause (lxrepdtrm.report=ID: pass', N'h', N'DISCOURSE HEAD VERBS
lxrepdtrm.lxdtrmtyp=21 licenses grel=ID/DD (grel1=DISC) and report=SUBJD, whether lxrepdtrm.repset=DISC or DISCS. (kind of tricky) (report=DD,DOIDN,ID,IDN,IDNA,IDNG)
Each discourse head verb (21) has either lxrepdtrm.report=ID or DD, but that does not determine whether the report is ID or DD.

lxdtrmtyp=21 has three kinds of discourse verbs
DO1 	bitransitive
DISC	deponent-like (partially overlapping with lxrepdtrm.report=DOP)
DISCS	general discourse

What determines direct/indirect report=ID/DD, if not lxrepdtrm?
Report=ID or DD is determined by
	if MCLAU then DD
	if SCLAU then ID usually, if empty(ipers)
	but if SCLAU then DD if the person is direct (represol2=61) ipers<>pers,ipersalt
	(note especially that complementizer OTI-clause may be DD or ID, quite unlike English.
	
What is repset=DISC/DISCS if not for determining lxrepdtrm.report=ID/DD?
lxrepdtrm.repset=DISC are passive deponents (never occur as voic=A/M) and never take SUBJD.
lxrepdtrm.repset=DISCS take DD if voic=A/M but SUBJD if voic=P.


Are the repset=DISC discourse control verbs transitive?
Often they are but not necessarily
SELECT b.* from lxrepdtrm a,lexemev b WHERE a.lemma=b.lemma AND a.repset=''DISC'' AND NOT verbtype$''TtG''


All discourse with grel1=DISC must be licensed by lxdtrmtyp=21.
sqlnum=728
SELECT a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr and (b.grel$''DD   ,DI   '' or b.report=''SUBJD'') AND not;
 a.lemma in (sele lemma FROM lxrepdtrm WHERE lxdtrmtyp=21)
 
 repset=DISC is the part of discourse (lxdtrmtyp=21) that can never take SUBJD (not fully correlated with lemvoic)
repset=DISCS+DO1 is the part of discourse (lxdtrmtyp=21) that takes SUBJD if passive and DD/DI if active/middle.

SELECT l.repset,b.grel,b.report,count(*) FROM gnt a,gnt b,lxrepdtrm l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND l.lxdtrmtyp=21 AND b.grel$''DD   ,ID   '' AND b.class<>''n'' GROUP BY l.repset,b.grel,b.report;
	UNION SELECT l.repset,b.grel,b.report,count(*) FROM gnt a,gnt b,lxrepdtrm l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND l.lxdtrmtyp=19 AND b.grel$''DD   ,ID   '' AND b.class=''n'' GROUP BY l.repset,b.grel,b.report

DISC-DD 14,ID 27
DISCS-DD 568,ID 248
DO1-DD 1,ID 7
IDN-DOIDN 3,IDN 102,IDNA 1 [lxdtrmtyp=19]
');

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (22, N'verbs that take adverbial purpose infinitive                                    ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (23, N'conditional conjunctions                                                        ', N'd', N'AN,EAN,EI,EIPER,EITE

SELECT b.report,a.acfpair,a.grel,a.report,a.claustyp,b.lemma,count(*),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b,lxrepdtrm l WHERE a.gntnum=b.hdptr AND b.lemma=l.lemma AND l.repset=''EI '' AND a.class=''f'' AND a.report>'' '' GROUP BY b.report,a.acfpair,a.grel,a.report,a.claustyp,b.lemma
');

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (24, N'means/manner                                                                    ', N'd', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (25, N'predicate nominative adjectival participle of a passive non-link verb           ', N'h', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (26, N'relative adverb                                                                 ', N'd', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (27, N'coordinating adverbial                                                          ', N'd', NULL);

INSERT INTO [lxdtrmtyp] ([LXDTRMTYP], [DESCR], [HDDEP], [COMMENT]) VALUES (28, N'verbal noun (or even adjective or article used as substantival)                 ', N'h', N'28Mar17 this lxdtrmtyp was started but not developed because there is no child repset for it.
');

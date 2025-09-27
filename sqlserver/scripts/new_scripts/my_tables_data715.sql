INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'ABLAT', N'r', NULL, N'ablative                                                                        ', 1, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'AGNTC', N'r', NULL, N'agent                                                                           ', 1, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'BCOOR', N's', N'(see sqlnum=1412,1413,1414).
report.coordadv and report.sconjnct are determined by report (groups of reports) and mutually exclusive
SELECT acfpair,coordadv,sconjunct,count(*),MIN(report),MAX(report) FROM report WHERE ''Y''$coordadv+scoordinate construction BY acfpair,coordadv,sconjunct INTO CURSOR coordadv_sconjunct_alternate

SELECT acfpair,grel,report,count(*) FROM gnt WHERE dfunc=''B'' AND lemma in (sele lemma FROM lxrepdtrm WHERE repset=''BCOOR'') GROUP BY acfpair,grel,report INTO CURSOR bcoor
*32 reports
SELECT acfpair,grel,report,count(*) FROM report WHERE coordadv>'' '' GROUP BY acfpair,grel,report INTO CURSOR bcoor2
', N'coordinating adverbial                                                          ', 27, N'repset=BCOOR identifies coordinating adverbial conjunctions (ALLA, DE, KAI, MJDE, OUDE, TE) and two adverbial particles WS and WSEI.

sele repset
brow last for repset=''BCOOR''
SELECT DISTINCT a.lemma FROM gnt a,report r WHERE a.report=r.report AND r.coordadv=''Y''
This shows that repset=BCOOR identifies the same 7 lemmas report.coordadv=Y (both collumns identified as coordinating adverbials)



SELECT acfpair,grel,report,count(*) FROM gnt WHERE dfunc=''B'' AND lemma in (sele lemma FROM lxrepdtrm WHERE repset=''BCOOR'') GROUP BY acfpair,grel,report INTO CURSOR bcoor
*the 7 adverbials of repset=BCOOR take 32 dependent adverbial reports.


SELECT acfpair,grel,report,count(*) FROM report WHERE coordadv>'' '' GROUP BY acfpair,grel,report INTO CURSOR bcoor2
SELECT acfpair,grel,report,count(*) FROM gnt WHERE dfunc=''B'' AND lemma in (sele lemma FROM lxrepdtrm WHERE repset=''BCOOR'') GROUP BY acfpair,grel,report INTO CURSOR bcoor


SELECT * from gnt WHERE report in (sele report FROM bcoor)
SELECT * from gnt WHERE report in (sele report FROM bcoor) AND NOT lemma+lexart in (sele lemma+lexart FROM lxrepdtrm WHERE repset=''BCOOR'')
SELECT * from gnt WHERE report in (sele report FROM bcoor) AND lemma+lexart in (sele lemma+lexart FROM lxrepdtrm WHERE repset=''BCOOR'')
SELECT * from gnt WHERE report in (sele report FROM bcoor) AND NOT lemma+lexart in (sele lemma+lexart FROM lxrepdtrm WHERE repset=''BCOOR'')
SELECT negmo,* from gnt WHERE report in (sele report FROM bcoor) AND NOT lemma+lexart in (sele lemma+lexart FROM lxrepdtrm WHERE repset=''BCOOR'')
');

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'CALL ', N's', N'This repset includes every report containing CAL in the name and only those reports:
sele * from report where ''CAL''$report
CALLJ,CALLP,CALL,OCALN,OCALV,OCALA,OCALL,CALNJ,CALLN (CALLO)
But these 9 reports are not organized together by any attribute otherwise because they are spread over three grel and each of the three contains other reports that do not belong to repset=CALL.

In addition, repset=CALL is frequently used in repderiv/repderiv2 to determine other reports by exclusion, as opposed to the inclusion above.

*proof that all 9 reports of ''CAL''$report are synonymous with (licensed by) repset=''CALL''
SELECT * from gnt WHERE report=''CAL'' AND NOT hdptr in (sele a.gntnum FROM gnt a,lxrepdtrm l WHERE a.lemma=l.lemma AND l.repset=''CALL'')
SELECT * from gnt WHERE (report=''CAL'' OR report=''OCAL'') AND NOT hdptr in (sele a.gntnum FROM gnt a,lxrepdtrm l WHERE a.lemma=l.lemma AND l.repset=''CALL'')

', N'call                                                                            ', 16, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'DISC ', N's', N'See lxdtrmtyp.comment under lxdtrmtyp=21
Are the repset=DISC discourse control verbs transitive?
Often they are but not necessarily
SELECT b.* from lxrepdtrm a,lexemev b WHERE a.lemma=b.lemma AND a.repset=''DISC'' AND NOT verbtype$''TtG''

repset=DISC is the part of discourse (lxdtrmtyp=21) that can never take SUBJD
repset=DISCS+DO1 is the part of discourse (lxdtrmtyp=21) that takes SUBJD if passive and DD/DI if active/middle.
', N'discourse                                                                       ', 21, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'DISCS', N's', N'See lxdtrmtyp.comment under lxdtrmtyp=21', N'discourse head verbs that take ID/DD discourse clause (lxrepdtrm.report=ID: pass', 21, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'DO1  ', N's', N'This repset=DO1 licenses bitransitive verbs.', N'bitransitive verbs                                                              ', 21, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'DOP  ', N'r', NULL, N'direct object of a passive                                                      ', 9, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'EI   ', N's', NULL, N'wheather                                                                        ', 23, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'FCN  ', N'r', NULL, N'subordinate complement clause of hope/want,equiv to infin compl, nonaligned subj', 12, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'FCQ  ', N'r', NULL, N'main clause object of let/want, equiv to infin object, nonaligned subjects      ', 13, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'FILLA', N'r', NULL, N'accusative fill                                                                 ', 7, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'FILLD', N'r', NULL, N'dative fill                                                                     ', 4, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'FILLG', N'r', NULL, N'genitive fill                                                                   ', 1, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'GCMPV', N'r', NULL, N'adverbial genitive "compl" of comparison (=THAN) against a finite verb          ', 1, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'HPRIC', N's', N'repset=PRICE licenses the lexemes that may be used for price, and repset=HPRIC licenses the verb lexemes that may head the price words.
', N'head price                                                                      ', 1, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'IDN  ', N'r', NULL, N'indirect infinitival discourse                                                  ', 19, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'MANNR', N'r', NULL, N'manner                                                                          ', 24, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'MCONJ', N'r', NULL, N'main conjunctions                                                               ', 15, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'MEANS', N'r', NULL, N'dative substantive used as adverbial of means (or instrument)                   ', 24, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'NBVP ', N'r', NULL, N'adverbial infinitive of purpose/result.                                         ', 22, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'NCI  ', N's', NULL, N'infinitival object, aligned                                                     ', 20, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'NCS  ', N'r', NULL, N'infinitival object. aligned                                                     ', 20, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'NCT  ', N'r', NULL, N'infinitival object, not purpose, may share DO                                   ', 20, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'OC   ', N's', N'*OC,OCALA,OCALLN,OCALN,OCALV,OCB,OCJ,OCJB,OCJP,OCJPG
*proof that all 10 reports of report=OC (grel=OC) are synonymous with (licensed by) repset=''CALL''
SELECT * from gnt WHERE report=''OC'' AND NOT hdptr in (sele a.gntnum FROM gnt a,lxrepdtrm l WHERE a.lemma=l.lemma AND l.repset=''OC'')
There is overlap between repset=OC and repset=CALL', N'object complement                                                               ', 17, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'PARTC', N'r', NULL, N'adjectival participial complement of stop/finish doing                          ', 14, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'PERFN', N'r', NULL, N'"periphrastic" infinitive with aligned subjective                               ', 20, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'PNJVP', N'r', NULL, N'pred nom adj participle of a pass non-link verb(pass transformat of OCJ         ', 25, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'PRICE', N'r', N'repset=PRICE licenses the lexemes that may be used for price, and repset=HPRIC licenses the verb lexemes that may head the price words.
', N'price                                                                           ', 2, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'PRTVG', N'r', NULL, N'partitive genitive                                                              ', 3, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'QCONJ', N'r', NULL, N'interrogative subordinator for an interrogative relative clause                 ', 15, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'RCONJ', N's', N'lxrepdtrm.repset=RCONJ determines the relative subordinator (conjunction), a subset of subordinators (report/repset=SCONJ)
	just as lxrepdtrm.repset=QCONJ determines the interrogative relative subordinator (conjunction or adverb)
SELECT a.repset,b.* from lexeme b,lxrepdtrm a where a.lemma=b.lemma AND a.repset$''RCONJ,QCONJ''
SELECT * from lxrepdtrm WHERE lemma in (SELECT a.lemma from lexeme b,lxrepdtrm a where a.lemma=b.lemma AND a.repset$''RCONJ,QCONJ'') ORDER BY lemma,repset
The two kinds of relative subordinator markers are parallel to the two kinds of relative pronoun markers for relative or interrogative relative clauses: lexeme.lextyp=R/Q.


The relative conjunctions OPOU, OU, OTAN, OQEN (with adverbial semfunc) are subordinators in GNTGC, marking subordinator clauses (claustyp=SCLAU), but in grammars these clauses are often called relative clauses if they are attributive, but often not if they are adverbial, inconsistently. These "relative clauses" lack a relative pronoun but have a relative conjunction. These "relative clauses" are more often adverbial than attributive, unlike the relative clauses with relative pronouns, which are seldom adverbial. But then they are often called temporal or local clauses rather than "relative clauses", inconsistently. In GNTGC, if relative conjunctions mark attributive subordinator clauses, they have report=JOPOU/JOPOA. But if they mark adverbial clauses then the clause has report=B. The division of relative clauses into ones with subordinators and relative pronouns is analogous to the division of interrogative relative clauses (claustyp=QCLAU) into ones with subordinators (report=QCONJ) and relative pronouns (e.g. TIS) with rptr>0.


relative clauses
													clausgyp	marker				marker.repset					dfunc
1. relative (pronoun) clause						RCLAU	rptr>0				lexeme.lextyp=R				BJS mostly JS
2. relative subordinator clause					SCLAU	report=SCONJ	lxrepdtrm.repset=RCONJ		BJS mostly B
3. relative interrogative (pronoun) clause			QCLAU	rptr>0				lexeme.lextyp=Q				BS mostly S
4. relative interrogative subordinator clause		QCLAU	report=QCONJ	lxrepdtrm.repset=QCONJ		BS	mostly S

SELECT a.claustyp,a.acfpair,a.grel,a.report,MIN(semfunc),MAX(semfunc),count(*),sum(IIF(rptr>0,1,0)) as rptr FROM gnt a WHERE a.claustyp$''RCLAU,QCLAU'' GROUP BY a.claustyp,a.acfpair,a.grel,a.report

1.3.
SELECT a.claustyp,a.acfpair,a.grel,a.report,MIN(a.semfunc),MAX(a.semfunc),count(*) FROM gnt a,gnt b WHERE a.claustyp$''RCLAU,QCLAU'' and a.rptr=b.gntnum GROUP BY a.claustyp,a.acfpair,a.grel,a.report
SELECT a.claustyp,a.acfpair,a.grel,b.acfpair,b.grel,MIN(a.report+a.semfunc),MAX(a.report+a.semfunc),count(*) FROM gnt a,gnt b WHERE a.claustyp$''RCLAU,QCLAU'' and a.rptr=b.gntnum GROUP BY a.claustyp,a.acfpair,a.grel,b.acfpair,b.grel
SELECT a.claustyp,a.acfpair,b.acfpair,MIN(a.grel+a.report+a.semfunc),MAX(a.grel+a.report+a.semfunc),count(*) FROM gnt a,gnt b WHERE a.claustyp$''RCLAU,QCLAU'' and a.rptr=b.gntnum GROUP BY a.claustyp,a.acfpair,b.acfpair

2.4.
SELECT a.claustyp,a.acfpair,a.grel,b.acfpair,b.grel,l.repset,MIN(a.report+a.semfunc),MAX(a.report+a.semfunc),MIN(b.lemma),MAX(b.lemma),count(*),MIN(b.gntnum) FROM gnt a,gnt b,lxrepdtrm l WHERE a.claustyp$''SCLAU,QCLAU'' and a.gntnum=b.hdptr and b.lemma=l.lemma and l.repset$''RCONJ,QCONJ'' GROUP BY a.claustyp,a.acfpair,a.grel,b.acfpair,b.grel,l.repset

Note that the attributive RC with pronoun (1) has report=JRx and the attributive relative clause (clausetyp=SCLAU) with marker.repset=RCONJ (2) has report=JOPOx.
', N'relative conjunction                                                            ', 26, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'RETOB', N'r', NULL, N'retained object                                                                 ', 9, NULL);

INSERT INTO [repset] ([REPSET], [REPSETTYP], [COMMENT], [DESCR], [LXDTRMTYP], [REPSETSQL]) VALUES (N'SCONJ', N'r', NULL, N'subordinator                                                                    ', 6, NULL);

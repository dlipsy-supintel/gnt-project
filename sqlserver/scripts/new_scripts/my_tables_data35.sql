INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (1, N'FRAGMENT: caseder=report.rcase for rcase=NGDAV and gnt.fragrel=report.report(not used)              ', 64, N'fragments (gnt.fragment>'' '') get gntnum=1
syntxsql1 autopopulation routine
replace caseder WITH ''N'',casedernum WITH 1 FOR fragment$''DI'' AND report=''SUBJD''
replace caseder WITH ''A'',casedernum WITH 1 FOR fragment$''DI'' AND report=''DD ''
replace caseder WITH case,casedernum WITH 1 FOR EMPTY(caseder) AND fragment$''DIE'' AND case>'' ''


*************out of date below
Fragments (phras2=FRAG/IFRAG/SFRAG) have two reports, gnt.report to the actual head if there is one, and gnt.fragrel to the elliptically intended head.
The report.rcase that goes with gnt.fragrel=report.report is transferred to gnt.caseder.

What does this mean?
If normal, not a fragment, the caseder comes from report.rcase of the report for the word.
If fragmet. the caseder comes from the report.rcase of the fragrep of the word.

All elliptically substantival/adjectival fragments receive the expected case from report.rcase based on the grammatical relation in fragrel (gnt.fragrel=report.report). The caseder (derived case) of any word with a substantival or adjectival function must be determined by the gnt caseder autopopulate routine because all such grammatical relations either have an expected case or at least a method for determining the case.
Independent fragments do not have dependent functions per se. However they all have elliptical dependent functions based on the grammatical relation that they would have in their own matrix if the matrix were explicit or supplied, i.e. fragrel.

SELECT a.phras2,a.fragrel,a.report,a.caseder,a.casedernum,a.case,a.casexcep,r.rcase,s.rcase,count(*) FROM gnt a,report r,report s WHERE a.report=r.report AND a.fragrel=s.report AND NOT EMPTY(a.fragrel) GROUP BY a.phras2,a.fragrel,a.report,a.caseder,a.casedernum,a.case,a.casexcep,r.rcase,s.rcase INTO CURSOR caseder_frag

Either one or the other rcase=NGDAV and dircase equals one of them (and casedernum=1/2), or both are empty and so is caseder and casedernum.
Caseder=case whenever case>'' ''
', 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (2, N'fixed RCASE: caseder=report.rcase for rcase=NGDAV and gnt.report=report.report                      ', 15821, N'The caseder (derived case) of most word with a substantival function must be determined by the gnt caseder autopopulate routine based on the expected case of the grammatical relation.  Subjects are nominative and objects of verbs/adjectives/adverbs/improper/pronouns/verbal nouns are oblique, as specified in report.rcase. Genitives are also case-determened. Caseder method 2 determenes these. However, appositives, epexegetical, nominative pendants are determined by agreement of head, not grammatical relation.
', 52);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (3, N'GOVECASE for OP: caseder=p.casegov for report=OP and hdptr=p.gntnum                                 ', 3944, N'Caseder method=3 for OP of proper prepositions.
There are two kinds of prepositions, 1-case (like EN,EIS,EX) or 2/3-case (like EPI). The case of the one-case prepositions are determined by the prepositions. The case of the OP of the 2/3-case prepositions are partially determined by the intent of the writer and not fully determined syntactically by the context. However, Gramcord stored the expected case of each preposition in the casegov of the preposition. This is not a syntactical predetermination of the expected case. It is merely a circular posting of the actual case that the particular preposition actually takes.  So caseder method 3 is different from all the rest. Ultimately it is just reposting the case of the word. However, in caseder, sometimes a case is stored that the actual nondeclensional OP does not actually have (case='' ''). Here are 93 such instances: SELECT count(*) from gnt WHERE hclass=''P'' AND report=''OP '' AND case='' ''
', 13);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (4, N'AGREEMENT with secondary head (advptr) for rcase=C                                                  ', 20, N'see autopopulation of caseder/num in syntxsql for casedernum=4 for CIROB
Method 8 for determining case for than-objects and for oblique adverbials is to ', 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (5, N'WS complement (WC) with rcase=W of WS head with refadv>0 pointing to ultimate head                  ', 57, N'SELECT c.gntnum,a.case,a.caseder,c.dfunc,c.case,c.report,b.caseder,b.casedernum,b.lemma,b.report,s.refadvsw s,a.report,a.acfpair,a.fpair FROM gnt a,gnt b,gnt c,report r,report s ;
	WHERE a.gntnum=b.refadv AND b.gntnum=c.hdptr AND r.report=c.report AND r.rcase=''W'' AND s.report=b.report INTO CURSOR temp1
*12

SELECT b.lemma,l.wstyp,r.report,r.rcase,r.acfpair,r.grel,b.grel,b.report,s.refadvsw,c.casedernum,COUNT(*) FROM gnt b,gnt c,lexeme l,report r,report s WHERE s.report=b.report AND r.report=c.report AND l.lemma=b.lemma AND b.gntnum=c.hdptr AND c.grel=''WC '' GROUP BY r.roword3,r.acfpair,r.grel,r.report,r.rcase,s.refadvsw,b.grel,b.report,b.lemma,l.wstyp,c.casedernum into cursor temp2
*23
*total 165 occurrences
WS complements (report=WC/WCP, grel=WC)  of  WS or any lexeme with lexeme.wstyp=''1'' 
	are elliptical constructions with 3 members, 
		1. the complement (acfpair=Tb grel=WC rcase=W), 
		2. the adverbial WS mediator head that takes the transitive complement (wstype=W and grel=WSC/J)
		3. the ultimate head, usually head of WS.
There are 2 kinds of WS complemnts
	1. those with WS head with report WSVO,WSVPT with report.refadvsw=1 using casedernum=5 (12)
		The ultimate head c to take caseder from is is the reference source of WS c.gntnum=b.refadv	
	2. one of the many other WS reports with refadvsw=blank using casedernum=6
		The ultimate head to take caseder from is the grandfather a.gntnum=b.hdptr
An interesting feature of WS complements (rcase=W) is that there are no exceptional ones or nondeclensionals.
Why is that? Becase the actual case of the WC is critical to identify the ultimate head in the transitive construction
	because there are NO other clues to the transitive construction
	in the large set of WS constructions', 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (6, N'WS complement (WC) with rcase=W of WS hea with refadv=0 with grandfather ultimate head              ', 50, N'see casedernum=5 comment', 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (7, N'AGREEMENT of WS complement with octhan case for WSVO,WSVPN                                          ', 13, NULL, 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (8, N'FIXED ACCUSATIVE report=EPXRF, adjectival relative clause of the whole clause                       ', 3, NULL, 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (9, N'AGREEMENT: nondeclensional attrib/appos with head case for rcase=*/=: b.caseder=a.case              ', 996, N'caseder method 4 (caseder method 4,5,6 are essentially the same idea)
For agreement modifiers (like attributive and appositives) have rcase */= (fully concordant or case-concordant) and take their case from their head if the head has a case. Caseder method 4 is for such nondeclensional modifiers.
(It is possible that 4 would not need to be separated from method 6)', 3);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (10, N'AGREEMENT: nondeclensional attrib/appos with head case for rcase=*/=: b.caseder=a.caseder           ', 7, N'caseder method 5 (caseder method 4,5,6 are essentially the same idea)
For agreement modifiers (like attributive and appositives) have rcase */= (fully concordant or case-concordant) and take their caseder  from their head, even if the head does not have its own case. Caseder method 5 is for such nondeclensional modifiers.
(It is possible that 5 would not need to be separated from method 6)', 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (11, N'AGREEMENT: declensl attrib/appos with head case for rcase=*/=: b.caseder=a.case                     ', 9150, N'caseder method 6 (caseder method 4,5,6 are essentially the same idea)
For agreement modifiers (like attributive and appositives) have rcase */= (fully concordant or case-concordant) and take their case from their head if the head has a case. Caseder method 6 is for such declensional modifiers. It is normally assumed that this caseder autoposting is a mere formallity and that case=caseder. However occasionally there are surprised that need to be documented with caseexcep.
(It is possible that 4/5 would not need to be separated from method 6)', 30);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (12, N'head lacks report in uncompleted sentence so caseder=case as a default                              ', 35, N'This casedernum=12 sometimes has casedernum.cnt>0 and sometimes not, depending on the state of current completeness. This row should not be weeded just because the master is currently empty.
', NULL);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (13, N'AGREEMENT between nominative modifier of head with nominative case but vocative function            ', 36, NULL, 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (14, N'AGREEMENT between nominative modifier of a vocative head                                            ', 5, NULL, 0);

INSERT INTO [casedernum] ([CASEDERNUM], [CASEDESCR], [CNT], [COMMENT], [PCT]) VALUES (15, N'AGREEMENT between nominative head of a vocative modifier                                            ', 3, NULL, 0);

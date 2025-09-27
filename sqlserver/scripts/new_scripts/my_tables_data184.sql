INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (1, 10, N'nominative call or predicate nominative, not subject                            ', N'  ', NULL, 517, 36, 1);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (1, 11, N'nominative vocative                                                             ', N'VV', NULL, 39, 3, 2);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 5, N'trailing genitive substantival is genitive object of a participle, not gen repor', N'OV', NULL, 5, 0, 3);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 2, N'trailing genitive substantival modifier is actually a comparative, not gen      ', N'OP', NULL, 1, 0, 4);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 6, N'genitive substantival of participle is PCSP or CALL, not SUBJG or gen           ', N'PV', NULL, 7, 0, 5);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 1, N'trailing genitive substantival modifier of genitive head is genitive            ', N'Zs', NULL, 266, 18, 6);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 4, N'ablative genitive of a link verb (not licensed by repset=ABLAT)                 ', N'BV', NULL, 1, 0, 7);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 7, N'genitive absolute without explicit subject                                      ', N'BV', NULL, 4, 0, 8);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (2, 9, N'genitive relative pronoun, temporal TMPGO                                       ', N'BV', NULL, 13, 1, 9);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (3, 30, N'temporal dative                                                                 ', N'BV', NULL, 5, 0, 10);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (3, 33, N'dative of verb of motion but not MDEST exceptionally                            ', N'BV', NULL, 13, 1, 11);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (3, 34, N'dative of means/manner of passive transitive verb                               ', N'BV', N'CARA cannot be AGNTP because head verb is not transitive (sqlnum=701)
CARA cannot be FILLD  because head verb is not transitive (report.sverbtyp=t for report=''FILLD) ''TtgoG
As a general rule, MEANS/MANNER have active verbs.
There is no other dative adverbial noun with passive head verb.
SELECT b.* from gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND b.case=''D'' AND b.dfunc=''B'' AND b.artp=''A'' AND a.voic=''P'' AND NOT l.verbtype$''TtogG''

So this one is exceptionally stuck in MEANS (because we don''t want to invent yet another adverbial dative).
', 2, 0, 12);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (3, 35, N'dative of causation                                                             ', N'BV', NULL, 4, 0, 13);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (3, 36, N'dative of extent                                                                ', N'BV', NULL, 3, 0, 14);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (4, 50, N'accusative subject of the infinitive                                            ', N'SV', N'SELECT acfpair,grel,report,count(*) FROM gnt WHERE hclass=''n'' AND case=''A'' GROUP BY acfpair,grel,report
see that the accusative DO is far more common than accusative subject of the infinitive.
', 189, 13, 15);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (4, 51, N'accusative subject of infinitive (could also serve as DO of head verb)          ', N'SV', NULL, 14, 1, 16);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (4, 55, N'anarthrous prepositional DO                                                     ', N'OV', NULL, 7, 0, 17);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (4, 52, N'accusative OC that could be OCALL syntactically but are not semantically        ', N'PV', NULL, 1, 0, 18);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (5, 40, N'appositive to articular participle, not objects                                 ', N'Zs', N'Articular appositives to participles have acfpair=Zs.
They have b.dfunc=S, a.dfunc=S, a.class=p, b.class=NOJ, case-concordant, trailing.
However, participles often take trailing case-concordant objects or predicate complements (acfpair=OV/LV) that are not appositives.
So these would be distinguished from appositives (acfpair=Zs) by hfunc=s rather than hfunc=V.
Theoretically the hfunc is also derived (see hfuncderiv.prg/dbf).
However, that derivation depends on report.hfuncset=1, which would be circular since report must be known for that.

In a few instances, nominative dependents of participles with vt<>e could be identified as appositives, but the majority of them are not that way.

', 9, 1, 19);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (5, 41, N'epexegetical declensional to whole RC (report=FEPXN)                            ', N'Zs', NULL, 10, 1, 20);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (6, 90, N'locative                                                                        ', N'BV', NULL, 18, 1, 21);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (7, 60, N'caseless subject of finite verb                                                 ', N'SV', NULL, 217, 15, 22);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (7, 61, N'this infin is IDN, with DOKEW, not NOI                                          ', N'OV', NULL, 5, 0, 23);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (7, 62, N'clausal IO                                                                      ', N'OV', NULL, 6, 0, 24);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (7, 63, N'clausal DO                                                                      ', N'OV', NULL, 67, 5, 25);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (8, 80, N'parenthetic first person PDRN1 subordinate clause that would normally be adverbi', N'BV', NULL, 2, 0, 26);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (9, 70, N'adverbials to nonverbal conjuncts but not NECB B/J/P/S                          ', N'  ', NULL, 7, 0, 27);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (10, 20, N'OTI in independent subordinate clause                                           ', N'CV', NULL, 2, 0, 28);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (10, 21, N'usual SCONJ that is MCONJ here                                                  ', N'CV', NULL, 3, 0, 29);

INSERT INTO [represol2] ([REPRESOL], [REPRESOL2], [DESCR], [ACFPAIR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (10, 22, N'conditional subordinators not functioning as conditional exceptionally          ', N'CV', NULL, 1, 0, 30);

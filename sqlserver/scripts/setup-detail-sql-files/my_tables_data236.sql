INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'1Q 1: 8', 1, N'SELECT * from gnt WHERE kaigrp>0  AND NOT grel$''BOTH ,K    '' AND kaigrp<>gntnum AND NOT gntnum in (sele hdptr FROM gnt WHERE kaigrp>0 AND grel=''K'') AND claustyp=''M'' into cursor asyndeton_main_verbs_as_noninitial_conjunct
', N'asyndeton main clause verbs as non-initial conjuncts                            ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'1Q 1: 8', 2, N'SELECT * from gnt WHERE kaigrp>0  AND NOT grel$''BOTH ,K    '' AND kaigrp<>gntnum AND gntnum in (sele hdptr FROM gnt WHERE kaigrp>0 AND grel=''K'') AND claustyp=''M'' into cursor syndeton_main_verbs_as_noninitial_conjunct', N'syndeton main clause verbs as non-initial conjuncts                             ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'1Q 1: 8', 3, N'SELECT a.class,b.dfunc,b.fragment,a.word,a.report,b.* from gnt b,gnt a WHERE a.lxclass=''V''  AND b.class=''T'' AND b.dfunc<>''S'' AND b.negptr>0 AND b.hdptr=a.gntnum AND a.gntnum2>b.gntnum2 INTO CURSOR preceding_nonsubstantival_negative_particle_dep_of_verb', N'preceding_nonsubstantival_negative_particle_dep_of_verb                         ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'1Q 1: 8', 4, N'SELECT a.senp,count(*),sum(IIF(a.kaigrp>0 OR not ISNULL(m.gntnum),1,0)) as asynd,MAX(a.sibrn) from gnt a LEFT OUTER JOIN gnt m ON a.gntnum=m.hdptr AND m.report=''MCONJ'' WHERE a.report=''IMCLA'' AND a.periodcmpl=''P'' AND a.class=''f'' AND a.sibrn>1 GROUP BY a.senp  INTO CURSOR temp1', N'compound_sentences                                                              ', N'*compound sentences with an asyndeton verb
SELECT * from temp1 where cnt>asynd
');

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'1Q 1: 8', 5, N'SELECT b.word,c.gntnum,p.* from gnt a INNER JOIN gnt b ON a.senp=b.senp AND b. periodcmpl=''P'' AND b.hdptr=0 AND b.class=''f'' AND a.is+1=b.is AND b.ellips='' '' INNER JOIN gnt p ON p.class$''PM'' AND p.hdptr=b.gntnum AND p.kaigrp>0 AND p.isrn<b.isrn LEFT OUTER JOIN gnt c ON c.hdptr=b.gntnum AND c.grel$''K    ,MCONJ'' WHERE a.class=''f'' AND a.hdptr=0 AND ISNULL(c.gntnum) INTO CURSOR compound_sentence_with_swing_participial_coordinate_module
', N'compound_sentence_with_swing_participial_coordinate_module                      ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'RM 2:21', 6, N'SELECT a.sibrn,b.* from gnt a,gnt b WHERE a.is=b.is AND a.class>'' '' AND a.periodcmpl=''P'' AND a.hdptr=0 AND b.isrn=2 AND b.lemma=''DE '' AND a.sibrn=1 INTO CURSOR report_of_de_in_position_2_of_sentence
', N'report_of_de_in_position_2_of_sentence                                          ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'RM 2:21', 7, N'SELECT report,count(*) FROM gnt WHERE periodcmpl=''P'' AND lemma=''OUN '' GROUP BY report into cursor oun_report
', N'oun_report                                                                      ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'RM 2:21', 8, N'SELECT is FROM gnt WHERE report=''MCONJ''  AND periodcmpl=''P'' AND hdptr in (sele gntnum FROM gnt WHERE hdptr=0) GROUP BY is HAVING count(*)>1 INTO CURSOR independent_structures_with_two_independent_conjunctions', N'independent_structures_with_two_independent_conjunctions                        ', NULL);

INSERT INTO [versesql] ([BKCHAPVERS], [VS], [COMMENT], [DESCR], [COMMENT2]) VALUES (N'MK 1: 4', 9, NULL, N'                                                                                ', NULL);

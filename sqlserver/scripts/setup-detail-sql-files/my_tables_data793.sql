INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'K', N'first crasis word TO/TOUTO inflected                                            ', 3, 0, N'C', NULL, 4);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'N', N'missing the movable NU before a vowel                                           ', 38, 0, N'I', N'SELECT * from nstword WHERE ''N''$nstreas+nstreas2 AND stword<>ALLTRIM(LEFT(nstword,20))+''N'' AND NOT nstword=''ISASI''', 5);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'O', N'termin belongs to different conjugation/declension                              ', 24, 0, N'I', NULL, 6);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'e', N'conventional termination exception                                              ', 16, 0, N'I', NULL, 7);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'P', N'irregular adjective termination (and back) syncopation                          ', 7, 0, N'I', NULL, 8);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'f', N'a femine form of a 222 adjective                                                ', 1, 0, N'I', NULL, 13);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N't', N'feminine termination on unparsed Hebrew place lemma (GOLGOQA/LUDDA/BJQSAiDA)    ', 3, 0, N'I', N'SELECT * from nstword WHERE nstreas=''T'' AND NOT (LEFT(nstword,20)<>LEFT(stword,20) AND nstword in (sele mword FROM parsedinfl WHERE decl=''IA''))', 10);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'W', N'uninlected variant of inflected noun                                            ', 1, 0, N'I', NULL, 11);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'F', N'J femine form of a 222 adjective                                                ', 1, 0, N'I', NULL, 12);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'p', N'irregular noun-verb termination (and back) contraction                          ', 2, 0, N'I', NULL, 9);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'A', N'technically non-unique termin per cjug-pars7, but considered standard anyway    ', 4, NULL, N'S', NULL, 1);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'R', N'regular (contracted) form of the contract lemma inflection                      ', 59, NULL, N'R', NULL, 2);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'J', N'contextual variant of a regular form of a contract lemma                        ', 5, NULL, N'C', NULL, 3);

INSERT INTO [termexcep] ([TERMEXCEP], [DESCR], [CNT], [PCT], [STDM], [COMMENT], [ROWORD]) VALUES (N'j', N'termin on DWj on subjunctive conventional termination exception                 ', 1, NULL, N'I', NULL, 14);

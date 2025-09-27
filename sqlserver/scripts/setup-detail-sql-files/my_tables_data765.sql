INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1O', N'212 pronoun/article (fem=eta) (neuter in O), (fem=eta) (OS, OU; J, JS, O, OU)   ', N'clas=OoA(M-2M,F-1J,N-2O)                ', NULL, 24142, 30, 1);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1J', N'212 adj-pron-prart , 1st decl noun (all 4 classes with fem=eta) (OS, OU; J, JS) ', N'clas=Jo(M-2M,F-1J,N-2N). clas=N(F-1J)   ', NULL, 5468, 7, 2);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1A', N'212 adj-pron , 1st decl noun (all 4 classes with fem=alpha) (OS, OU; A, AS)     ', N'clas=Jo(M-2M,F-1J,N-2N). clas=N(F-1J)   ', NULL, 5261, 7, 3);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1H', N'21 article (rough breather) (HO, HJ)                                            ', N'clas=A(M-2M,F-1J)                       ', NULL, 5182, 6, 4);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1T', N'1st masculine nouns (JS, OU) (often proper names)                               ', N'clas=N (M-1T)                           ', N'SELECT pars7,MAX(p.mword+mlemma),class,cacctyp,termin,SUM(cnto),MIN(accrul),MAX(accrul) FROM parsedinfl p,infl i WHERE i.mword=p.mword AND mlxdecl=''1T'' GROUP BY parsord,pars7,class,termin,cacctyp INTO CURSOR mlxdecl1T_paradigm
', 1075, 1, 5);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1X', N'1st fem noun (short alpha, A,JS), mixed                                         ', N'clas=N(F-1X)                            ', NULL, 449, 1, 6);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1S', N'1st fem noun (short alpha, A,AS)                                                ', N'clas=N(F-1S)                            ', NULL, 364, 0, 7);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1N', N'1st mascline nouns (ending in AS, OU) (mostly proper names)                     ', N'clas=N (M-1N)                           ', NULL, 116, 0, 8);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1D', N'212 adj contract (fem in eta) (OUS,OUS; J, JS)                                  ', N'clas=J(M-2U,F-1D,N-2V)                  ', NULL, 19, 0, 9);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'1C', N'212 adj contract (fem in alpha) (OUS, OUS; A, AS)                               ', N'clas=J(M-2U,F-1C,N-2V)                  ', NULL, 18, 0, 10);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'2M', N'2nd masc/fem noun in OS OU                                                      ', N'clas=N(M-2M,F-2M)                       ', NULL, 9313, 12, 11);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'2N', N'2nd neuter noun in ON OU                                                        ', N'clas=N(N-2N)                            ', NULL, 1890, 2, 12);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'2J', N'222 adj (2-terminal)  (OS, OU; OS, OU)                                          ', N'clas=J(M-2M,F-2M,N-2N)                  ', N'why wouldn''t this 222 go under mlxdecl=2F or something like that? instead of 1M, which could be used for 1N or 1T', 1019, 1, 13);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'2V', N'2nd neuter noun contract                                                        ', N'clas=N(N-2V)                            ', NULL, 1, 0, 14);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'OM', N'3rd decl gen OS MF-nouns                                                        ', N'clas=N(M/F-OM)                          ', NULL, 2693, 3, 15);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'ON', N'3rd decl gen OS neuter nouns in MA                                              ', N'clas=N(N-ON)                            ', NULL, 2011, 3, 16);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'O ', N'regular 3-gend 3rd decl gen OS                                                  ', N'clas=Jo(M-OM,F-OM,N-ON)                 ', NULL, 1380, 2, 17);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'O3', N'3rd decl gen OS 313 (mixed eta-short alpha)                                     ', N'clas=J(M-OM,F-1x,N-ON)                  ', N'mixed mlxdecl=O3 is the same as eta mlxdecl=O1 except for dative/genitive singular feminine
SELECT gend,numb,case from subdecl3g_termin WHERE mlxdecl$''O1,O3'' GROUP BY gend,numb,case HAVING count(distinct termin)>1
', 1283, 2, 18);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'O1', N'3rd decl gen OS 313 (short alpha adjective)                                     ', N'clas=J(M-OM,F-1s,N-ON)                  ', NULL, 670, 1, 19);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'OU', N'3rd decl gen OS MF nouns ending in US                                           ', N'clas=N(M/F-OU)                          ', NULL, 86, 0, 20);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'OB', N'3rd decl gen OS (MEGAS part)                                                    ', N'clas=J(M-OM,N-OU)                       ', NULL, 56, 0, 21);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'O4', N'3rd decl gen OS 313 (mixed eta-short alpha EKWN/AKWN)                           ', N'clas=J(M-OM,F-1x)                       ', NULL, 3, 0, 22);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WI', N'3rd decl gen EWS (SIS)                                                          ', N'clas=N (MF-WI)                          ', NULL, 1297, 2, 23);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WK', N'3rd decl gen EWS (EUS)                                                          ', N'clas=N (M-WK)                           ', NULL, 420, 1, 24);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WU', N'3rd decl gen EWS (US) 313                                                       ', N'clas=J (M-WM,F-1s,N-WN)                 ', NULL, 217, 0, 25);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WR', N'3rd decl gen EWS (CARIN,ERIN)                                                   ', N'clas=N (F-WR)                           ', NULL, 53, 0, 26);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WJ', N'3rd decl gen EWS (SI) neuter                                                    ', N'clas=N (N-WJ)                           ', NULL, 5, 0, 27);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WP', N'3rd decl gen EWS (PJCUS)                                                        ', N'clas=N (M-WP)                           ', NULL, 4, 0, 28);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'WF', N'3rd decl gen EWS (KLEUS)                                                        ', N'clas=N (F-WF)                           ', NULL, 3, NULL, 29);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'UO', N'3rd decl gen OUS neuter noun lemma in OS (regular)                              ', N'clas=N(N-UO)                            ', NULL, 647, 1, 30);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'UM', N'3rd decl gen OUS adj in JS                                                      ', N'clas=J(M/F-UM,N-UN) N(name=J)           ', N'Although this declension is an adjectival declension,  the name ERMOGENJS is a noun, even though its genitive is OUS, unlike the rest of the names in JS, which is OU.
Normally adjectives that are substantivized still remain adjectives by class. However, the DR policy is to classify all persons (upper case) as nouns. Hence we have the exceptional condition of a adjective by form class being classified as a noun. 
', 245, 0, 31);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'UE', N'3rd decl gen OUS neuter noun lemma in OS (exceptional)                          ', N'clas=N(N-UE)                            ', NULL, 72, 0, 32);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'UA', N'3rd decl gen OUS neuter noun lemma in AS                                        ', N'clas=N(N-UA)                            ', NULL, 3, 0, 33);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'UW', N'3rd decl gen OUS fem noun lemma in WS                                           ', N'clas=N(N-UW)                            ', NULL, 1, 0, 34);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NU', N'proper name decl sgl male names, (OUS, OU)                                      ', N'clas=N(M-NU)                            ', NULL, 918, 1, 35);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NA', N'proper name decl sgl male names, (AS, A)                                        ', N'clas=N(M-NA)                            ', NULL, 226, 0, 36);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NJ', N'proper name decl sgl male names, (JS, J)                                        ', N'clas=N(M-NJ)                            ', NULL, 54, 0, 37);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NW', N'proper name decl sgl male names, (WS, W)                                        ', N'clas=N(M-NW)                            ', NULL, 10, 0, 38);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NI', N'proper name decl sgl male names, (IS, I)                                        ', N'clas=N(M-NI)                            ', NULL, 3, 0, 39);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'P ', N'personal pronoun                                                                ', N'clas=O,no gend                          ', NULL, 4981, 6, 40);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'P1', N'personal pronoun EGW                                                            ', N'word EGW                                ', NULL, 424, 1, 41);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'P2', N'personal pronoun SU                                                             ', N'word SU                                 ', NULL, 174, 0, 42);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'p1', N'regular participial declension 212, 313 depending on ptcdomain                  ', N'p (M-2M,F-1J,N-ON)(M-OM,F-1s/1x,N-ON)   ', NULL, 6596, 8, 43);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'p2', N'participail declension for ESTWS 313, 212                                       ', N'p (M-OM,F-1x,N-ON) (M-2M)               ', N'subdecl3gp=p2 is actually just O1 because ESTWS is always only perfect active (fourth principal part) 3-1-3 declension.
', 124, 0, 44);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'II', N'other uninflected nouns (not ending in alpha)                                   ', N'clas=N (N-II, F-II, N-II)               ', NULL, 760, 1, 45);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'IN', N'uninflected numbers (adj ending in alpha)                                       ', N'clas=J(N-IN, F-IN, N-IN)                ', NULL, 479, 1, 46);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'IA', N'uninflected (foreign) nouns (ending in alpha)                                   ', N'clas=N (N-IA, F-IA, N-IA)               ', NULL, 89, 0, 47);

INSERT INTO [subdecl3gp] ([SUBDECL3GP], [DESCR], [DECLLISTP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'H ', N'inflected Hebrew declension with plural termin IN in Greek                      ', N'clas=N (H)                              ', NULL, 1, 0, 48);

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'case ', N'case                                                                            ', NULL);

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'class', N'lexical category, lexical class, class (not including lexeme)                   ', N'LEXICAL CLASS HIERARCHY
lexical category type (standard standard, organizer, conjunctive)
	lexical category (cat.dbf: SJVPBC)
		lexical class (lxclass.dbf, lxclass is further broken down to morphological class within lexeme)
');

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'cnst ', N'construction                                                                    ', N'construction type
	construction outline [only completed for negatives]
		construction (cnstmast)
			construction part (cnstpmast)
			
			
cnstpart5.dbf (the xref between construction part and the NT)
');

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'decl ', N'declension                                                                      ', NULL);

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'gr   ', N'grammatical relation (functional category)                                      ', N'GRAMMATICAL REPORT IN THE PROXIMAL HIERARCHY
acfpair	(in acfpair.dbf, composed of its three parents dfunc.dbf, hfunc.dbf, spart.dbf, all 3 specified in report.dbf)
			(dfunc+hfunc=fpair. greport=fpair except for fpair=SV breaks down into 4 spart)
			(parent of spart=spart1 in codes.dbf.  parent of dfunc/hfunc=function type in functyp.dbf)
	hgrel (hgrel.dbf)
		report (report.dbf)
			semfunc (semfunc.dbf)

Note that other grammatical-like relations also exist in constructions, distal hierarchy, transverse hierarchy.			
						
');

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'lex  ', N'lexeme (organized by lexical category/class)                                    ', N'LEXICAL HIERARCHY (in lexical category order)
lexical category type (standard standard, organizer, conjunctive)
	lexical category (cat.dbf: SJVPBC)
		lexical class (lxclass.dbf, lxclass is further broken down to morphological class within lexeme)
			lexeme (lexeme.dbf) (its morphological parent is smpl.dbf)
				mlexeme (its morphological parent is msmpl)
					parsedinfl (its parents are infl and pars7) (it has morphological parents ptcsmpl and ppsmpl)
					
cat.dbf		lexical category
lxclass		lexical class
lexeme	lexeme
mlexeme	morphological lexeme
parsedinfl	parsed inflection
');

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'pt   ', N'predicate type                                                                  ', NULL);

INSERT INTO [tocdim1] ([TOCDIM1], [DESCR], [COMMENT]) VALUES (N'st1  ', N'structure type                                                                  ', N'This attribute of each word is a commposit of five attributes
1. the lexical category
2. the adjunct complement dependent function
3. the head component function
4. the default head component function
5. the nondefault head component function
');

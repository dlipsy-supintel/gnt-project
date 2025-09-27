INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'CUNNW               1B    ', N'1', N'2', N'Although ppart=1 is not second aorist, the ppart1 that matches the second aorist by ppvstem was chosen as the primary. It is also the more numerous ppvstem in the whole ssmpl, even if not specifically in ppart=1.

SELECT sslemma,mslemma,msvstemiw,ppart,ppmslemma,sum(cnt),MAX(ppvstem) FROM parsedinfl WHERE sslemma=''CEW '' GROUP BY sslemma,mslemma,msvstemiw,ppart,ppmslemma
', 1);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'EKAJN               1C    ', N'6', N'J', N'ppart=6 EKAUSQJN was chosen over second aorist EKAJN, even though it had two less occurrence, because it belonged to the same set of ppvstems as the majority. It is not true that all ppart=6 second aorists are primary.

SELECT sslemma,mslemma,msvstemiw,ppart,ppmslemma,sum(cnt),MAX(ppvstem) FROM parsedinfl WHERE sslemma=''KAIW '' GROUP BY sslemma,mslemma,msvstemiw,ppart,ppmslemma
', 2);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'EKRAXA              1A    ', N'3', N'2', NULL, 3);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'ERRJQJN             1D    ', N'6', N'J', N'ppart=6 ERREQJN was chosen over second aorist ERRJQJN, even though it had two less occurrence, because it represents the same regular reduplication perfect system, whereas ERRJQJN represents an unaugmented form that is only used for participles. 

SELECT sslemma,mslemma,msvstemiw,ppart,ppmslemma,sum(cnt),MAX(ppvstem) FROM parsedinfl WHERE sslemma=''LEGW '' GROUP BY sslemma,mslemma,msvstemiw,ppart,ppmslemma
', 4);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'ESTJKA              6A    ', N'4', N'M', N'MI verbs always take precedence over their W imitators.', 5);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'IW                  6A    ', N'5', N'M', NULL, 6);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'JNEGKA              1A    ', N'3', N'2', N'Second aorist are always in the primary msmpl except for EPESON, which is derived from the first aorist sigmatic stem of the verb stem PET.

SELECT * from parsedinfl WHERE cjug=''2'' AND sslemma<>mslemma AND sslemma<>''PIPTW ''
', 7);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'JRPAGJN             6D    ', N'6', N'J', N'ppart=6 JRPASQJN was chosen over second aorist JRPAGJN, even though it had one less occurrence, because it belonged to the same ppvstem in msvstemtyp=z, which had most of the ppart=1/3 occurrences. It is not true that all ppart=6 second aorists are primary.

SELECT sslemma,mslemma,msvstemiw,ppart,ppmslemma,sum(cnt),MAX(ppvstem) FROM parsedinfl WHERE sslemma=''ARPAZW              6D    '' GROUP BY sslemma,mslemma,msvstemiw,ppart,ppmslemma
', 8);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'OLLUW               1D    ', N'2', N'2', NULL, 9);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'OLLUW               1D    ', N'3', N'M', NULL, 10);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'OMNUW               1D    ', N'1', N'M', NULL, 11);

INSERT INTO [larg_altjust] ([MSLEMMA], [PPART], [ALTJUST], [COMMENT], [PRK1LALTJ]) VALUES (N'ZWOPOIEW            1G    ', N'3', N'J', N'The ppart=3 form EZwOPOIJSA was chosen as primary over the alternate EZWOPOIJSA, even though the latter had two more, because most of the simplex uses the iota subscript w form rather than the W form.', 12);

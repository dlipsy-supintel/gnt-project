INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W0 ', 1, N'W, no aorist act/mid (i.e. lacks any ppart=3)                                   ', N'0W ', N'1         ', N'   ', N'mixzl', 565, 1, N'Here are the 18 W0 verbs
SELECT a.msvstemiw,b.msvstemiw,b.sslemma,b.mslemma,b.* from parsedinfl a,parsedinfl b WHERE a.sslemma=b.sslemma AND b.msvstemiw=''W0'' AND b.mslemml=''L'' AND a.sslemml=''L'' INTO CURSOR w0

SELECT a.msvstemiw,b.msvstemiw,b.sslemma,b.mslemma,b.trunk,b.ppart,l.ssupplet,m.msupplet,b.* from parsedinfl a INNER JOIN parsedinfl b;
	ON a.sslemma=b.sslemma AND b.msvstemiw=''W0'' AND b.mslemml=''L'' AND a.sslemml=''L'';
	LEFT OUTER JOIN mlexeme m ON m.mlemma=b.lemma AND m.mart=a.mart LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma  AND a.lexart=l.lexart;
	INTO CURSOR w0
It can be seen that
6 of them are perfect lemmas of course lacking ppart=3
11 of them are sigmatic or liquid stems
STJKW only supplements ISTJMI in ppart=1

SELECT a.mslemma,a.mart,a.sslemma,a.msvstemiw,a.ppart FROM parsedinfl a,msvstemiw l WHERE a.mslemml=''L'' AND a.lxclass=''V'' AND a.msvstemiw=l.msvstemiw ORDER BY l.roword,a.sslemma,a.mslemma INTO CURSOR temp1
BROWSE LAST FOR ppart>''1''


Here are  40 passive deponent verbs (which must lack ppart=3) that could all could go in msvstemiw=W0 or M0, but most do not.
The inclusion of the 4 in M0,W0 is therefore arbitrary.
SELECT p.msvstemiw,p.ppart,l.* from lexemev l,parsedinfl p WHERE p.lemma=l.lemma AND l.lemvoic$''P'' AND p.lemml=''L''

SELECT p.ppart,l.* from lexemev l,parsedinfl p WHERE p.lemma=l.lemma AND l.lemvoic$''P'' AND p.ppart=''3''

Here are 6 W variants of MI verbs. 3 have no aorist. Two of those are included in W0 but one is not. Arbitrary
');

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1u', 2, N'W, noncontract vowel stem, 1st aorist                                           ', N'1SW', N'1         ', N'3  ', N'mi   ', 1860, 7, N'SELECT a.mslemma,a.mart,a.ptrunk,right(ALLTRIM(CHRTRAN(STRTRAN(ptrunk,''SK'',''''),''-'','''')),1) as stemvowl,a.msvstemiw FROM parsedinfl a,msvstemiw l WHERE a.mslemml=''L'' AND a.lxclass=''V'' AND a.msvstemiw=l.msvstemiw and l.msvstemiw=''W1u'' ORDER BY l.roword,a.mslemma INTO CURSOR temp1
');

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1c', 3, N'W, contract, 1st aorist                                                         ', N'1SW', N'Eaeoz     ', N'3  ', N'Eeao ', 5877, 22, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1f', 4, N'W, stem aeo not contracrt due to present stem suffix (SK/AN), 1st aorist        ', N'1SW', N'1         ', N'3  ', N'Eae  ', 181, 0, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1z', 5, N'W, dental, 1st aorist                                                           ', N'1SW', N'1         ', N'3  ', N'mzZ  ', 1921, 7, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1x', 6, N'W, gutteral, 1st aorist                                                         ', N'1SW', N'1         ', N'3  ', N'mx   ', 1196, 5, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1y', 7, N'W, labial, 1st aorist                                                           ', N'1SW', N'1         ', N'3  ', N'y    ', 1042, 4, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1s', 8, N'W, 1st aorist, aor-vstem<>pres-vstem (a kind of morpholegical stem suppletive)  ', N'1SW', N'1Ee       ', N'3  ', N'm    ', 578, 2, N'SELECT a.mslemma,a.sslemma,a.ptrunk,b.ptrunk as ptrunk3 ;
	FROM parsedinfl a,parsedinfl b WHERE a.msvstemiw=''W1s'' AND a.mslemml=''L'' AND a.ppart=''1'';
	AND a.mslemma=b.mslemma AND a.mart=b.mart and b.ppart=''3'' AND a.ptrunk<>b.ptrunk;
	union SELECT a.mslemma,a.sslemma,b.ptrunk,a.ptrunk as ptrunk3 ;
	FROM parsedinfl a, parsedinfl b WHERE a.msvstemiw=''W1s'' AND a.mslemml=''L'' AND a.ppart>''1'';
	AND a.sslemma=b.sslemma AND b.sslemml=''L'';
	INTO CURSOR w1s');

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1l', 9, N'W, liquid-aorist, 1st aorist                                                    ', N'1LW', N'1         ', N'3  ', N'ml   ', 1754, 6, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W1D', 10, N'W, 1th aorist, nonsigmatic, direct                                              ', N'1AW', N'1         ', N'3  ', N'mxz  ', 217, 2, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W2S', 11, N'W, 2nd aorist. aor-root<>pres-root (root suppletive)                            ', N'2AW', N'1ae       ', N'2  ', N'S    ', 4530, 16, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W2 ', 12, N'W, 2nd aorist. regular, aor-vstem<>pres-vstem                                   ', N'2AW', N'1Ee       ', N'2  ', N'mExzl', 3328, 7, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W2s', 13, N'W, 2nd aorist. thematic, sigmatic EPESON                                        ', N'2SW', N'          ', N'2  ', N'z    ', 49, 7, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'W3 ', 14, N'W, 3rd aorist (EGNW,EBJ,EDU)                                                    ', N'3AW', N'1         ', N'SWx', N'Ei   ', 537, 2, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'M0 ', 15, N'MI direct no-i-redup, no 3rd ppart                                              ', N'0M ', N'Kbiks     ', N'   ', N'Eai  ', 3021, 7, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'M1s', 16, N'MI direct i-redup, sigmatic aorist first aorist                                 ', N'1SM', N's         ', N'3  ', N'al   ', 31, 0, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'M1l', 17, N'MI direct i-redup, liquid aorist first aorist (ONINJMI)                         ', N'1LM', N's         ', N'3  ', N'al   ', 1, 0, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'M3 ', 18, N'MI direct i-redup, direct aorist+KA or J                                        ', N'3AM', N'djsy      ', N'DJS', N'aeoi ', 1305, 4, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'N1 ', 19, N'NUMI pres suffix, 1st aorist                                                    ', N'1SM', N'u         ', N'3  ', N'aeixl', 131, 0, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'N2 ', 20, N'LUMI pres siffix, liquid future and 2nd aorist                                  ', N'2AM', N'u         ', N'2  ', N'l    ', 50, 0, NULL);

INSERT INTO [msvstemiw] ([MSVSTEMIW], [ROWORD], [DESCR], [MSVTYP], [CJUG1], [CJUG3], [MSVSTEMTPS], [CNT], [PCT], [COMMENT]) VALUES (N'H  ', 21, N'Hebrew transliteration                                                          ', N'0H ', N'          ', N'H  ', N'azl  ', 5, 0, N'SELECT msvstemiw,* from parsedinfl WHERE sslemml=''L'' AND foreign=''F'' AND lxclass=''V''
');

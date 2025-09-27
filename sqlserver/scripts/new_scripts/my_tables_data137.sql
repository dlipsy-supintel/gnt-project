INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'O   ', N'masculine article(for noun/generic autos                                        ', N'M', NULL, 1015, 36, 1);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J   ', N'feminine article (for noun)                                                     ', N'F', NULL, 1204, 43, 2);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'TO  ', N'neuter article (for noun)                                                       ', N'N', NULL, 513, 18, 3);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'TOU ', N'masculine singular genitive article                                             ', N'M', NULL, 6, 0, 4);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'TJS ', N'feminine singular genitive article                                              ', N'F', NULL, 1, 0, 5);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'TJN ', N'feminine singular accusative article                                            ', N'F', NULL, 4, 0, 6);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'OI  ', N'masculine plural article (for noun)                                             ', N'M', NULL, 6, 0, 7);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'AI  ', N'feminine plural article (for noun)                                              ', N'F', NULL, 6, 0, 8);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'TA  ', N'neuter plural article (for noun)                                                ', N'N', NULL, 13, 0, 9);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'TOIS', N'masculine plural dative                                                         ', N'M', NULL, 2, 0, 10);

INSERT INTO [mart] ([MART], [DESCR], [GEND], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'2   ', N'second verb lexeme with same lemma                                              ', N' ', N'ssart=2 is artificially used to differentiate the two verb identical sslemm


lemmas for APEIMI and SUNEIMI from eachother in lexeme.dbf (but not in lexemev.dbf)
They differ in their sslemma (which means either to go or to be).
The simplexes are differentiated by accent, but the compounds have lost their differential accents.
So, since each lexeme can have only one sslemma-ssart, and sslemma is not part of the UK for lexeme.dbf,
	the sslemma difference is transmitted artificially from sslemma=EIMI to lexart=2,
	so that each lexeme 

Seven lemmas have two lexemes (lemma-lexart)
SELECT lemma,MIN(lexart+lxclass),MAX(lexart+lxclass) FROM lexeme GROUP BY lemma HAVING count(*)>1
Each of the 7 lemmas (lexeme pairs) is differentiated by article (lexart), and 3 of them are differentiated by lxclass also.
APEIMI 	2/blank
AUTOS	O/blank
BATOS		O/J
LEGIWN	O/J
MJN		O/blank
SUNEIMI	2/blank
W			OT/blank


SELECT DISTINCT lemma FROM gnt WHERE lexart=''2''
SELECT DISTINCT lemma FROM lexeme WHERE lexart=''2''
APEIMI
EISEIMI
ENERGEW
EXEIMI
PROSJLOW
SUNEIMI
SUNERGEW

SELECT DISTINCT sslemma FROM ssmpl WHERE ssart=''2''
EIMI		3B
ERGEW	1D
JLOW		6C


Why are mart=lexart=ssart=2 used with three verbal ssmpl.sslemma and their mslexeme.mslemma,lexeme.lemma,mlexeme.mlemma when verbs do not have articles?
See lexart.comment under lexart=2.
SELECT ppmlemma,MIN(sslemma+mart),MAX(sslemma+mart),MIN(ppart),MAX(ppart) FROM parsedinfl WHERE lxclass=''V'' GROUP BY ppmlemma HAVING count(distinct sslemma)>1
The principal parts APEIMI, JLWSA, JRGJSA, SUNEIMI have two different mlemma/mslemma EIMI 1D, EIMI 3B, ALISKW, JLOW,  ARGEW, ERGEW .
mart=lexart=ssart=2 permits ppsmpl to have uk ppmlemma+mart and it allows lexemev to have uk lemma+lexart
ssmpl,msmpl,lexeme,mlexeme to have UK sslemma-ssart, mslemma-mart, lemma-lexart, mlemma-mart
', 10, 0, 11);

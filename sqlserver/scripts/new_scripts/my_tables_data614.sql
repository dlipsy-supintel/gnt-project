INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'C', N'general coordinating negative (nonverbal headword)                              ', NULL, 12);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'E', N'EI DE MJ  an elliptical EI clause equivalent to the adverb "otherwise"          ', N'negtyp is for the EIMJ NEBB adverbial constructions 13,14 on the word MJ
It is always MJ.

SELECT * from gcvers5 WHERE lemprofil=''MJ '' AND report=''NEB'' AND INLIST(cnstnum,13,14) AND cnstpart=''M'' AND negtyp<>''E''
SELECT * from gcvers5 WHERE NOT (lemprofil=''MJ '' AND report=''NEB'' AND INLIST(cnstnum,13,14) AND cnstpart=''M'') AND negtyp=''E''
', 3);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'F', N'OU+MJ pair but with Future verb                                                 ', N'negtyp=F is for both partners of OU MJ pairs with future control verb
(the subjunctive OU MJ negtyp=O)


SELECT c.* from gcvers5 a,gcvers5 b,gcvers5 c where a.tens=''F'' AND a.recnum=b.suptr AND a.recnum=c.suptr AND b.lemprofil=''MJ '' AND LEFT(c.lemprofil,4)$''OU  ,OUDE,'' AND c.recnum2+1=b.recnum2 AND NOT (b.negtyp=''F'' AND c.negtyp=''F'')
', 5);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'J', N'adjectival function                                                             ', N'negtyp=J iif report=J and negmo>'' ''
It occurs as MJDEIS/OUDEIS or even OU.
SELECT * from gcvers5 WHERE negtyp<>''J'' AND negmo>'' '' AND report=''J''
SELECT * from gcvers5 WHERE negtyp=''J'' AND report<>''J''
', 2);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'L', N'subordinator (lest) (word=MJ)                                                   ', N'negtyp=L (lest) is for all MJ with report=SCONJ

sele * from gcvers5 where negtyp=''L'' and report>'' '' AND not (LEFT(lemprofil,6)$''MJ    ,MJPOTE'' and report=''SCONJ'')
sele * from gcvers5 where negtyp<>''L'' and report>'' '' AND (LEFT(lemprofil,6)$''MJ    ,MJPOTE'' and report=''SCONJ'')
', 10);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'M', N'NEC: OU MONON                                                                   ', N'negtyp=M (OU MONON) is always OU with (cnstnum=6/part=O and report=NECB or cnstnum=17/part=N with report=NEG)

SELECT * from gcvers5 WHERE negtyp=''M'' AND NOT ((cnstnum=6 AND report=''NECB'' OR cnstnum=17 AND report=''NEG'')  AND lemprofil=''OU '')
SELECT * from gcvers5 WHERE negtyp=''<>'' AND ((cnstnum=6 AND report=''NECB'' OR cnstnum=17 AND report=''NEG'')  AND lemprofil=''OU '')
', 7);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'N', N'general negative with nonverbal headword                                        ', NULL, 14);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'O', N'OU+MJ pair with subjunctive                                                     ', N'negtyp=O is for both partners of OU MJ pairs with subjunctive control verb
(the first partner may also be OUDE)
(the indicative OU MJ negtyp=F)

SELECT c.* from gcvers5 a,gcvers5 b,gcvers5 c where a.mood=''S'' AND a.recnum=b.suptr AND a.recnum=c.suptr AND b.lemprofil=''MJ '' AND LEFT(c.lemprofil,4)$''OU  ,OUDE,'' AND c.recnum2+1=b.recnum2 AND NOT (b.negtyp=''O'' AND c.negtyp=''O'')
', 4);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'Q', N'interrogative negative expecting a positive/negative answer                     ', N'

first interrog=I and negtyp=Q were indentified by Gramcord.
SELECT * from gcvers5 WHERE (gramclas1=''T'' AND gramtag=''G'' AND negmo>'' '') AND negtyp<>''Q''
SELECT * from gcvers5 WHERE class=''T'' AND gramtag=''G'' AND negmo>'' '' AND NOT (negtyp=''Q'' AND interrog=''I'')
(however apparently 4 negtyp=Q have altered class/gramtag.

SELECT * from gcvers5 WHERE NOT (class=''T'' AND gramtag=''G'' AND negmo>'' '') AND negtyp=''Q''
SELECT * from gcvers5 WHERE class=''T'' AND gramtag=''G'' AND negmo>'' '' AND NOT (negtyp=''Q'' AND interrog=''I'')
', 6);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'V', N'general negative with verbal headword                                           ', NULL, 13);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'W', N'OU meaning "no" may be articular or simply the answer.                          ', N'The word "no" (OU) occurs as a substantive (SUBJ/PNS/DD)
	(all substantival occurrances of OU have negtyp=W)
or as an independent (OU/OUCI) with report=NO.
	(all adverbial occurrances of OU with FRAG in phras2 have negtyp=W)

SELECT a.negtyp,a.frel,a.report,count(*),MIN(lemprofil),MAX(lemprofil) FROM gcvers5 a,negmast b WHERE a.frel>'' '' AND a.negtyp=b.negtyp GROUP BY b.roword,a.negtyp,a.frel,a.report

BROWSE LAST FOR negtyp=''W'' AND cmplsen=1 AND NOT (upfunc=''S'' AND lemprofil=''OU '') AND NOT (report=''NO'' AND ''FRAG''$phras2 AND LEFT(lemprofil,5)$''OU   ,OUCI '')

BROWSE LAST FOR negtyp>'' '' AND negtyp<>''W'' AND cmplsen=1 AND (upfunc=''S'' AND lemprofil=''OU '' or report=''NO'' AND ''FRAG''$phras2 AND LEFT(lemprofil,5)$''OU   ,OUCI '')
', 1);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'X', N'NEC: EI MJ with conjunctive MJ                                                  ', N'negtyp=X (EI MJ) is for MJ in cnstnum=8,9 with cnstpart=M. It always has report=NECB.

SELECT * from gcvers5 WHERE negtyp<>''X'' AND (report=''NECB'' AND lemprofil=''MJ '' AND INLIST(cnstnum,8,9) AND cnstpart=''M'')
SELECT * from gcvers5 WHERE negtyp=''X'' AND NOT (report=''NECB'' AND lemprofil=''MJ '' AND INLIST(cnstnum,8,9) AND cnstpart=''M'')
', 8);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'v', N'general coordinating negative (verbal headword)                                 ', NULL, 11);

INSERT INTO [negmast] ([NEGTYP], [DESCR], [COMMENT], [ROWORD]) VALUES (N'x', N'NEC: EI MJ with an adverbial MJ and an indicative ctrl verb                     ', NULL, 9);

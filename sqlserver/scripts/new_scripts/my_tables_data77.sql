INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'B', N'this preposition is used as an adverb without explicit OP exceptionally         ', NULL, 63, 1);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'D', N'distributive preposition ANA without OP because pseudo-OP has other function    ', NULL, 63, 2);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'T', N'the error results from a system technicality & does not reflect a real exception', NULL, 93, 3);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'G', N'this is just a general rule but it is not a requirement                         ', NULL, 134, 4);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'N', N'see notes on this verse with gntnum1 equal to this word (explanation, not a rule', N'This pointer is a note that the approved explanation is discussed in the notes.dbf and the word that is the exception (exapproved.gntnum) is also notes.gntnum1.
', 502, 5);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'(', N'supplemental-detached-parenthit (like H, but as if independent of necptr)       ', N'These supplemental are of the OU type and preceded by a comma.
Even if there is no comma, indicating supplementation, the word might apply to the clause as a whole as in AC28:19 OUC WS.


SELECT b.* from gnt a,gnt b,exapproved c WHERE a.gntnum=c.gntnum AND a.gntnum3=b.gntnum3+1 AND c.exrul=''('' AND not (b.word='','' AND a.negmo=''O'')




SELECT d.mood,c.report as cnjct_report,IIF(a.mvptr=a.negptr,1,2) as mvptrx,c.unit,b.unit,b.gntnum,b.hdptr,b.mvptr,b.kaigrp,c.mood as mvmood,a.* ;
	from gnt a,gnt b,gnt c,gnt d WHERE b.gntnum=a.hdptr;
	AND a.negmo>'' '' AND a.gntnum in (sele gntnum FROM cnstpart5 ;
	WHERE INLIST(cnstnum,7,11,19) AND cnstpart=''N'') AND d.gntnum=a.negptr;
	AND a.periodcmpl=1 AND a.mvptr=c.gntnum AND c.unit=''SCLAU'' AND NOT d.mood+a.negmo$''SM,IO'';
	INTO CURSOR tempy3
', 783, 6);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'H', N'OU used for factual with non-indicative or MJ used for hypothetical with indicat', N'It should be noted that NEGMORUL=1 was not a rule in classical Greek (OU for indicative and MJ for others), but became increasingly a general rule in simplified KOINE, which is all that sqlnum=783 reflects.

People often think of OU as indicative and MJ as other moods. But classically, OU emphasizes the factual and MJ emphasizes the hypothetical independently of the mood cue verb. 
OU may emphasize the factual of a non-indicative, as in AC 7:5, and MJ may emphasize the hypothetical of the indicative, as in JN 3:18.
', 783, 7);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'C', N'DE has a stark contrast even though its head is not a verb (see sqlnum=784)     ', NULL, 784, 8);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'P', N'proximity                                                                       ', NULL, 1671, 13);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'S', N'semantics 1671                                                                  ', NULL, 1671, 14);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'P', N'parallelism                                                                     ', NULL, 1323, 10);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'S', N'semantics 1323                                                                  ', NULL, 1323, 11);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'p', N'verb governs a personal subject                                                 ', NULL, 1323, 12);

INSERT INTO [exruls] ([EXRUL], [EXRULNAM], [COMMENT], [SQLNUM], [UK1EXRUL]) VALUES (N'O', N'the intermediate candidate is OC of the antecedent                              ', NULL, 1323, 9);

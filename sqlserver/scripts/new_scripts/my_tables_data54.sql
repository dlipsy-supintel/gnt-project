INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'C', N'coordinating conjunction (KAI, DE, ALLA, J, TE, PLJN) also MAIN                 ', N'A coordinating conjunction may be either adverbial, a main conjunctive, or used as a coordinator. If it is a coordinator it may be introductory or it may link two coordinates.
Coordinating conjunctive lemmas may not have any other conjunctive function such as a subordinator.
SELECT a.grel,l.conjtyp FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND l.conjtyp=''C'' AND a.dfunc=''C'' GROUP BY a.grel,l.conjtyp
SELECT a.dfunc,a.grel,l.conjtyp,count(*),count(distinct l.lemma),MIN(l.lemma),MAX(l.lemma) FROM gnt a,lexeme l WHERE a.hdptr>0 AND a.lemma=l.lemma AND l.conjtyp=''C'' GROUP BY a.dfunc,a.grel,l.conjtyp INTO CURSOR temp12

There are 14 coordinating lexemes. One of them EITE is also a subordinator (conjtyp=X),
	but the other 13 (conjtyp=C) are never subordinators or any function other than adverbial, main conjunctive or coordinator. 
All 14 are used as coordinators. 
Seven of them, KAI,TE,   ALLA,DE,MENTOI,PLJN,   J,  serve as main conjuctions (divided into cumulative, adverse or disjunctive). These all serve as coordinators and adverbail also.
Two, MJDE,OUDE, serve as coordinator or adverbail but not as main.
The other four, JPER,JTOI,MJTE,OUTE, serve as coordinators only and have no main conjunctive or adverbial function.
SELECT lemma,count(*),sum(IIF(dfunc=''B'',1,0)) as b,sum(IIF(report=''MCONJ'',1,0)) as mconj,sum(IIF(grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not grel$''K    ,BOTH ,MCONJ'' AND dfunc=''C'',1,0)) as sconj FROM gnt WHERE lemma in (sele lemma FROM lexeme WHERE conjtyp$''CX'' ) GROUP BY lemma INTO CURSOR lemma14conjtypCX
lemma14conjtypCX
SELECT count(*),sum(IIF(dfunc=''B'',1,0)) as b,sum(IIF(report=''MCONJ'',1,0)) as mconj,lemma FROM gnt WHERE lemma in (sele lemma FROM lexeme WHERE conjtyp=''C'' ) GROUP BY lemma
SELECT a.lemma,a.dfunc,count(*) FROM gnt a,lexeme l WHERE a.dfunc>'' '' AND l.lemma=a.lemma AND l.conjtyp=''C'' GROUP BY a.lemma,a.dfunc INTO CURSOR temp13
SELECT lemma,MIN(dfunc),count(distinct dfunc) FROM temp13 GROUP BY lemma
SELECT * from lexeme WHERE conjtyp=''C'' AND NOT lemma in (sele lemma FROM gnt WHERE grel$''K    BOTH '')
SELECT * from lexeme WHERE conjtyp=''C'' AND lemma in (sele lemma FROM gnt WHERE grel$''MCONJ'')

All coordinators and introductory coordinators are in coordinate mudules (kaigrp>0 and no other lemmas serve as coordinators)

coordinating conjunctions that are used conjunctively (conjtyp=C and dfunc=C) may only be used as MCONJ or as coordinators of a coordinate construction.
The may never be used in any other coordinating function such as subordinator.
All conjtyp=C are conjunctions as a class.

There are 7 coordinating lemmas that are used as main conjunctions; they are either cumulative, adverse or disjunctive. 
SELECT l.conjtyp,c.descr,b.report,b.semfunc,b.lemma,count(*) FROM gnt a,gnt b,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND l.lemma=b.lemma AND b.dfunc=''C'' and NOT b.grel$''K    ,BOTH '' AND a.gntnum=b.hdptr and a.claustyp=''M'' GROUP BY l.conjtyp,c.descr,b.report,b.semfunc,b.lemma INTO CURSOR main_conjunctive_semfunc_lemma_distrib
', 13183, 1, N'C', N'CK  ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'c', N'coordinating MAIN connjunction KAITOI, KAITOIGE,MENOUN,MENTOI                   ', N'SELECT a.grel,l.conjtyp,count(distinct l.lemma),MIN(conjtyp+l.lemma),MAX(l.conjtyp+l.lemma) FROM gnt a,lexeme l WHERE a.hdptr>0 AND a.lemma=l.lemma AND l.conjtyp$''Ii''  GROUP BY a.grel,l.conjtyp
Illative lemmas may never be use for any other conjunctive function other than MCONJ.
However, most of them may never serve in any nonconjunctive function.
Only ARA may serve as both MCONJ and adverbial.
All conjtyp>'' ''  are conjunctions except conjtyp=S/Q
', 12, 2, N'C', N'C   ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'K', N'coordinating conjunction (OUTE, MJTE, JPER, JTOI,OUDE, MJDE) non MAIN           ', NULL, 322, 3, N'K', N'K   ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'I', N'inferential MAIN conjunction ARA, GAR, INA, OUN, DIO, DIOPER,TOIGAROUN, TOINUN  ', N'SELECT a.grel,l.conjtyp,count(distinct l.lemma),MIN(conjtyp+l.lemma),MAX(l.conjtyp+l.lemma) FROM gnt a,lexeme l WHERE a.hdptr>0 AND a.lemma=l.lemma AND l.conjtyp$''Ii''  GROUP BY a.grel,l.conjtyp
Illative lemmas may never be use for any other conjunctive function other than MCONJ.
However, most of them may never serve in any nonconjunctive function.
Only ARA may serve as both MCONJ and adverbial.
All conjtyp>'' ''  are conjunctions except conjtyp=S/Q

', 1650, 4, N'I', N'I   ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'S', N'subordinator only like EAN, OTAN, OTE, OU, OPWS, OPOU, KAQA, EPAN, EIPER        ', NULL, 3632, 5, N'S', N'S   ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N's', N'subordinator (DIOTI, EPEI, OQEN, OTI,  WS) also inferential MAIN                ', NULL, 1443, 6, N'S', N'SI  ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'X', N'mixed coordinating conjunction EITE, also subordinator but not MCONJ            ', N'SELECT lemma,count(*),sum(IIF(dfunc=''B'',1,0)) as b,sum(IIF(report=''MCONJ'',1,0)) as mconj,sum(IIF(grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not grel$''K    ,BOTH ,MCONJ'' AND report=''SCONJ'',1,0)) as sconj FROM gnt WHERE lemma in (sele lemma FROM lexeme WHERE conjtyp$''CX'' ) GROUP BY lemma INTO CURSOR lemma14conjtypCX
', 65, 7, N'S', N'SK  ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'x', N'mixed subordinator/relative interrogative EI                                    ', NULL, 502, 8, N'S', N'SQ  ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'Q', N'relative interrogative conjunctives POTERON, POQEN, POTE, POU, PWS, LAMA        ', NULL, 202, 9, N'Q', N'Q   ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'M', N'MEN conjunction for contrastant list                                            ', NULL, 179, 10, N'M', N'M   ');

INSERT INTO [conjtyp] ([CONJTYP], [DESCR], [COMMENT], [CNT], [ROWORD], [CONJTYP1], [CONJFUNCS]) VALUES (N'B', N'adverbial only  conjunctions OUKOUN, KAIPER, KAQWSPER, never conjunctiv         ', N'The reason that conjfuncs is empty for these 3 exceptional conjunctions is because the never have dfunc=C and so never have any conjfunc.
This forces dcolnam.emptyval=E for licensing colnam=CONJFUNCS.', 7, 11, N'B', N'    ');

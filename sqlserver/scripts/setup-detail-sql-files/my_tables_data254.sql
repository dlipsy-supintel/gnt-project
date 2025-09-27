INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 22, 43, N'oxyton lemma w short ult becomes perispomenon for isosyllabic gen/dat w long ult', N'A', N'SELECT * FROM tempdbf1 WHERE iacctyp$''NU2HT'' AND mlemml='' '' AND lcacctyp=''O'' AND case$''GD'' AND isosyl=''I'' AND lult=''S'' AND ult=''L'' INTO CURSOR temp1', NULL, 0, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 22, 44, N'oxytone lemma with long ult becomes isomorphic perispomen for case=gen/dat      ', N'A', N'sele * from tempdbf1 where mlemml='' '' AND isomorphic AND case$''GD'' AND ult=''L'' AND lcacctyp=''O'' AND subdecl<>''I'' and not syncopat into cursor temp1', NULL, 0, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 28, 60, N'*compound pronoun paroxytone nom-acc (invalid accent)                           ', N'X', N'SELECT * FROM tempdbf1 WHERE penult+ult=''LS'' AND cacctyp=''A'' AND case>'' '' INTO CURSOR temp1', N'This accrul=60 is an exception to the accent rules because they are compound with paroxytone long short ending which must be perispomenon by the accent rules.', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 25, 52, N'oxytone lemma becomes isotonic prmitv oxytone jump inflection GUNAIKOS          ', N'A', N'sele * from tempdbf1 where prmitv=''G'' and isosyl=''X'' AND mlemml='' '' AND case$''GD'' AND ult=''S'' and lcacctyp=''O'' and not ''RASIN ''$ mword into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 25, 53, N'prmitv perispomenon lemma adds short syl, becomes gen-dat oxytone jump inflect  ', N'G', N'sele class,ult,accrul,* from tempdbf1 where prmitv=''G'' and isosyl=''X'' AND mlemml='' '' and lcacctyp=''P'' and ult=''S'' and mword<>''PASI'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 24, 48, N'paroxytone lemma in JR/UWN keeps sylcnt syncopates becomes oxytone in gen/dat   ', N'A', N'sele * from tempdbf1 where mlemml='' '' AND lcacctyp=''A'' AND case$''GD'' AND isosyl=''I'' AND mlxdecl$''OM''  into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 24, 50, N'*paroxytone lemma MIA shifts to perispomenon for gen/dat MIAS                   ', N'X', N'SELECT * FROM tempdbf1 WHERE lcacctyp=''A'' AND case$''GD'' AND mlxdecl=''O1'' into cursor temp1', N'Although accrul=50 has only 2 members MIa, MIaS, it can be stated sucsinctly absolutely.
So why is it called dfltreces=X exceptional?
The answer is that it is exceptional for isosyllabic primitive gen_dat inflections, which are otherwise all syncopated.
You see primitive is regular 3rd declension, which generally adds a syllable, but these 2 do not add a syllable. They are the primitive gen-dat exceptions. Even the other syncopated inflections still add a syllable but the syncopation cancels the count. MIA is the only primitive supplement.
PASJS is feminine singular primative with long ultima, the only other one besides MIa,MIaS,
	but it is exceptionally quantitative and recessive, so  MIA is in a category by itself and its accent must be learned individually with the paradigm,
	although it is sort of intuitive since it fillows the ordinary first declension and its accent shifts to the ultima as gen-dat primitives do.
You can see that exceptional has a lot of different meanings,
	and the exceptionality of MIa,MIaS could be argued either way (dfltreces=A/X)
	and it could possibly even better be called a general rule because paroxytone PASJS is the exception.

There are 28 isosyllabic primitive gen-dat inflections in accrul=48,49,50,51,74 (accrul=48-51 constitute accrule=24)

Since normally these gen-dat primitives are not isosyllabic, all of them got isosyllabic by being syncopated
	except MIA->MIaS,MIa (accrul=50), which got the ultima shifted accent by being exceptionally isosyllabic but NOT syncopated
	
SELECT accsylshft,accrul0,t.accrul,a.dfltreces,quantderiv,accsylshft,syncopat,* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND prmitv=''G'' AND isosyl=''I'' ORDER BY t.accrul
*28

Stepping back for a biger picture
primitive gen-dat have the ultima accent depending on its length
The general rule is kept for accrul=48-55 and quantitative 74and broken exceptionally by quantitative accrul=82,83,85

SELECT a.dfltreces,cacctyps,accrul0,a.accrule,t.accrul,descr,quantderiv,prmitv,t.* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND prmitv=''G'' ORDER BY t.accrul
aside from the 2 unsyncopated accrul=50 MIa,MIaS, all prmitv=G are either isosyl=I an syncopat or isosyl=X and not syncopat
*SELECT a.dfltreces,a.accrul0,accrule,t.accrul,isosyl,syncopat,* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND prmitv=''G'' ORDER BY isosyl,syncopat,t.accrul
*149

Finally this SQL gives a simple statement of absolute/exceptional for all 11 accrul that have gen-dat primitive
SELECT lcacctyp,cacctyps,ult,isosyl,syncopat,accrul0,accrule,t.accrul,accsylshft,reces,COUNT(*),MIN(mword+mlemma),MAX(mword+mlemma),a.dfltreces FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND prmitv=''G'' GROUP BY lcacctyp,ult,isosyl,syncopat,accrul0,accrule,cacctyps,a.dfltreces,accsylshft,reces,t.accrul
*14
They are exceptinal to the general rule that primitive gen-dat have ultima accnts if recessive (penut) but absolute if ultima.
 Nevertheless the exceptions are NOT exceptions to the absolute rules??
 I would say 82 PATERWN-FWTWN, 83 QUGATERWN are exceptions to 55 CEIRWN all long and extended although 3 different lcacctyp so not
 and 82 ANDRASIN 85 PASI are exceptions to 52 CERSIN 53 WSIN all short and extended although ANJR and CEIR are oxy but PAS and OUS are peri
 I think 85 PASI is a real exception to 53 WSIN and ANDRASIN 85 is a real exception to CERSIN 52
 because they have the same inputs but different outputs', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 31, 64, N'*paroxytone MJTER, QUGATJR lemmas are progressive on plur nom or accus          ', N'X', N'sele * from tempdbf1 where isosyl=''X'' AND (mlemma=''MJTJR '' OR mlemma=''QUGATJR'') AND case$''NA'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 30, 63, N'prmitv noun or DESPOTJS vocative is regressive                                  ', N'A', N'SELECT * FROM tempdbf1 WHERE class=''N'' AND case=''V'' AND subdecl$''OM'' OR mword=''DESPOTA '' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 30, 62, N'*oxytone ANJR/ARJN keeps sylcnt, syncopates, becomes regresiv paroxytone acc/nom', N'X', N'SELECT * FROM tempdbf1 WHERE syncopat AND case$''NA'' AND lcacctyp=''O'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 24, 51, N'*oxytone lemma with long ult becomes syncopated isomorphic prmitv perispomenon  ', N'X', N'sele * from tempdbf1 where mlemml='' '' AND isomorphic AND case$''GD'' AND ult=''L'' AND lcacctyp=''O'' AND subdecl<>''I'' and prmitv=''G'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 23, 45, N'paroxytone noun with long ult, gen plur becomes perispomenon progressive        ', N'A', N'SELECT * FROM tempdbf1 WHERE class=''N'' AND isomorphic AND mlemml='' '' AND case+numb=''GP'' AND (gend=''F'' OR mlxdecl=''1T'') AND lcacctyp=''A'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 23, 46, N'penult noun with short ult, gen plur becomes perispomenon progressive           ', N'A', N'SELECT * FROM tempdbf1 WHERE isosyl=''I'' AND case+numb=''GP'' AND class=''N'' AND lult=''S'' AND decl<>''2'' AND lcacctyp$''CA'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 23, 47, N'proparoxytone noun lemma shifts 2 to isosyllabic perispomenon for fem gen plur  ', N'A', N'sele * from tempdbf1 where isosyl=''I'' AND case+numb+gend=''GPF'' AND class=''N'' AND NOT isomorphic AND mlxdecl<>''2'' AND lcacctyp=''3'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 26, 56, N'plural genitive participle/adj lemma jumps to perispomenon (3-1-3 decl)         ', N'A', N'SELECT * FROM  tempdbf1 WHERE isosyl=''X'' AND numb+case+gend=''PGF'' AND class$''pJ'' AND lcacctyp$''OP'' AND prmitv='' '' AND decl=''1'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 26, 57, N'feminine plural genitive participle/adj lemma jumps 2 to perispomenon (3-1-3decl', N'A', N'sele * from tempdbf1 where isosyl=''X'' AND numb+case+gend=''PGF'' AND subdecl$''1x'' and lcacctyp=''A'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 27, 58, N'oxytone lemma EUS/JS become isomorphic perispomenon for EIS/J/EU nom/acc/voc    ', N'A', N'SELECT * FROM tempdbf1 where mlxdecl$''UM,WK,WF'' AND mlemml='' '' AND lcacctyp=''O'' AND case$''NAV'' AND ULT=''L'' AND NOT CASE+NUMB$''NS'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 27, 59, N'oxytone lemma in US becomes contract isosyl perisomenon plural EIS in non-acc   ', N'A', N'sele * from tempdbf1 where mlxdecl=''WU'' and ''EIS ''$mword AND case$''NA'' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 40, 86, N'elided perispomenon TOUT derived from unelided infl TOUTO,not from mlemma TOUTOU', N'A', N'sele * from tempdbf1 where  mword=''TOUT '' into cursor temp1', N'SELECT * FROM tempdbf1 WHERE elision>0 AND cacctyp>'' ''
TOUT is the only accented elided inflection, losing the ultima (from TOUTO), going from perispomenon (also the cacctyp of lemma OUTOS)
	to perispomenon
Most elided are oxytone dissyllabic prepositions that go in the unaccented section accrul0=9
SELECT * FROM tempdbf1 WHERE elision>0
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 32, 65, N'oxytone Hebrew lemma CEROUB extended, jumps, stays oxytone CEROUBIN             ', N'X', N'sele * from tempdbf1 where mword=''CEROUBIN '' into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (6, 29, 61, N'regular 3rd declension adjective in WN neuter singular shifts accent regressive ', N'A', N'sele * from tempdbf1 where case$''AN'' AND numb+gend+mlxdecl=''SNO '' AND class=''J'' AND lsylcnt=3 into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 33, 66, N'declensional nonclitic infl is isomorphic and isotonic (oxytone)                ', N'G', N'SELECT * FROM tempdbf1 WHERE qdaccrul=4  AND prmitv<>''G'' AND accrul<>44 AND accrul<>58 INTO CURSOR temp1', N'SELECT accrul,prmitv,crasis,* FROM tempdbf1 WHERE isomorphic AND lcacctyp=''O'' AND NOT syncopat AND accrul<>44 AND accrul<>58 AND EMPTY(mlemml+ptclemml) AND class$''NpJOoA'' AND cacctyp>'' '' INTO CURSOR temp1
conditions
1 isomorphic
2 lcacctyp
derived declensional requirements (accrul0=5,6,7)
1 EMPTY(mlemml+ptclemml) 
2 AND class$''NpJOoA'' 
3 cacctyp>'' ''
prior exceptions
1 not syncopat
SELECT accrul,prmitv,crasis,* FROM tempdbf1 WHERE isomorphic AND lcacctyp=''O'' AND syncopat AND accrul<>44 AND accrul<>58 AND EMPTY(mlemml+ptclemml) AND class$''NpJOoA'' AND cacctyp>'' '' INTO CURSOR temp1
*1 ANJR->ANDRWN accrul=51
alternate form of accsql:
SELECT * FROM tempdbf1 WHERE qdaccrul=4  AND NOT syncopat AND accrul<>44 AND accrul<>58 INTO CURSOR temp1
2. accrul<>44 gen-dat (232 ADELFJ->ADELFJS),58 nom-acc-voc (68, AGENJS->AGENJ)


***********garbage below
SELECT iacctyp,mlxdecl,subdecl,cacctyp,accrul,* FROM tempdbf1 WHERE lcacctyp=''P'' AND isomorphic AND case>'' '' AND mlemml='' '' AND ptclemml='' '' AND NOT (accrul=67 AND cacctyp=''P'')
*1 excption
* this SQL shows that GOLGOQA (accrul=99) is an exception to the stated accrul.descr,
	the exception being that cacctyp='' '' even thouh lcacctyp>'' '' and the inflection is derived
	so hat the actual (non qdaccrul based rule is:
SELECT iacctyp,mlxdecl,subdecl,cacctyp,accrul,* FROM tempdbf1 WHERE lcacctyp=''P'' AND isomorphic AND case>'' '' AND mlemml='' '' AND cacctyp>'' ''
*344', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 34, 69, N'proparoxytone lemma lengthens ult, becomes isosyllabic paroxytone               ', N'G', N'SELECT * FROM tempdbf1 WHERE qdaccrul=6 AND lcacctyp=''3'' AND accrul<>47 INTO CURSOR temp1', N'SELECT * FROM tempdbf1 WHERE isosyl=''I'' AND lult+ult=''SL'' AND lcacctyp$''3'' AND EMPTY(mlemml+ptclemml) AND class$''NpJOoA'' AND accrul<>47 INTO CURSOR temp1', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 38, 78, N'declensionl lemma with ult accent extended, becomes paroxytone TIQEIS->TIQENTES ', N'G', N'SELECT * FROM tempdbf1 WHERE accrul<>78 AND lcacctyp$''OP'' AND qdaccrul=10 AND prmitv<>''G'' AND accrul<>56 into cursor temp1', N'SELECT accrul,* FROM tempdbf1 WHERE lcacctyp$''OP'' AND isosyl=''X'' AND prmitv<>''G'' AND penult+ult<>''LS'' AND accrul<>56
conditions
1 ultima accent mlemma
2 add syllable (derived declensional)
exceptions
1 inflection does not end in Long-Short
2 inflection not gen-dat primitive
3 accrul<>56 fem gen plural add syl jump
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 37, 76, N'mlemma with penult accent becomes proparoxytone if short ultima added           ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=9 AND lcacctyp$''AC'' AND prmitv='' '' into cursor temp1', N'SELECT accrul,* FROM tempdbf1 WHERE lcacctyp$''AC'' AND prmitv='' '' AND isosyl=''X'' AND ult=''S''
conitions
1 mlemma with penult accent
2 add short syllable
exceptions
not primitive
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 34, 70, N'paroxytone lemma with short penult changes ult, isosyllabic paroxytone          ', N'G', N'SELECT * FROM tempdbf1 WHERE qdaccrul=6 AND lcacctyp=''A'' AND prmitv<>''G'' AND NOT syncopat AND NOT INLIST(accrul,46,61,63) into cursor temp1', N'SELECT accsylshft,accrul,* FROM tempdbf1 WHERE isosyl=''I'' AND lcacctyp=''A'' AND (penult=''S'' ) ;
	AND class$''NpJOoA'' AND EMPTY(mlemml+ptclemml) AND ult<>lult AND prmitv='' '' AND NOT INLIST(accrul,46,61,63)
SELECT accsylshft,accrul,* FROM tempdbf1 WHERE isosyl=''I'' AND lcacctyp=''A'' AND (lpenult=''S'' OR lpenult+penult=''LS'') ;
	AND class$''NpJOoA'' AND EMPTY(mlemml+ptclemml) AND ult<>lult AND prmitv='' '' AND NOT INLIST(accrul,46,61,63)
conditions
1 mlemma is paroxytone
2 inflection penult is short (which almost always means lpenult=S but includes PLEON from with lemm PLEIWN)
3 isosyllabic
4 changed ultima length
requirement: derived declensional
1 case>'' '' (declensional)
2 not a mlemma or ptclemma
prior non-quantitative exceptions
accrul<>46 progressive 
(i.e. quantitive accsylshft<>P because accsylshft=Q for all accrul0=7 
but this cannot be a stated condition in the derivation SQL
because it is circular logic to assume the accent status that is to be determined.', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 35, 73, N'oxytone lemma changes ult length, isomosyllabic and isotonic for nom/acc/voc    ', N'G', N'SELECT * FROM tempdbf1 WHERE qdaccrul=7 AND lcacctyp=''O'' AND EMPTY(prmitv) AND NOT INLIST(accrul,43,59) into cursor temp1', N'SELECT * FROM tempdbf1 WHERE case>'' '' AND EMPTY(mlemml+ptclemml) AND lcacctyp=''O'' AND isosyl=''I'' AND case$''NAV'' AND lult<>ult AND prmitv='' '' AND accrul<>59
1. isosyllabic
2. oxytone mlemma
3. inflection ultima length chaned
4. case=NAV
requirement: derived declensional
1 case>'' '' (declensional)
2 not a mlemma or ptclemma
prior non-quantitative exceptions
1 not primitive
2 accrul<>59 (oxytone BRADUS->perisomenon PRADEIS
accrul<>46,61,63 progressive or regressive
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 34, 71, N'properispomenon lemma lengthens ult, becomes isosyllabic paroxytone             ', N'G', N'SELECT * FROM tempdbf1 WHERE qdaccrul=6 AND lcacctyp=''C'' AND accrul<>46 INTO CURSOR temp1', N'SELECT accsylshft,accrul,* FROM tempdbf1 WHERE isosyl=''I'' AND lcacctyp=''C''  ;
	AND case>'' '' AND EMPTY(mlemml+ptclemml) AND ult=''L'' AND accrul<>46
SELECT accsylshft,accrul,* FROM tempdbf1 WHERE isosyl=''I'' AND lcacctyp=''C''  ;
	AND case>'' '' AND EMPTY(mlemml+ptclemml) AND lult+ult=''SL'' AND accrul<>46
conditions
1. isosyllabic
2. properispomenon mlemma
3. inflection ultima is long (lengthened)
requirement: derived declensional
1 case>'' '' (declensional)
2 not a mlemma or ptclemma
prior non-quantitative exceptions
accrul<>46,61,63 progressive or regressive
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 37, 77, N'proparoxytone lemma adds short syllable, shifts, stays proparoxytone            ', N'A', N'SELECT * FROM tempdbf1 WHERE lcacctyp=''3'' AND qdaccrul=9 into cursor temp1', N'SELECT accrul,* FROM tempdbf1 WHERE lcacctyp$''3'' AND isosyl=''X'' AND ult=''S''
conditions
1 proparoxytone lemma
2 add short syllable', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 38, 79, N'declensional lemma adds long syllable, stays paroxytone, shifts                 ', N'G', N'SELECT * FROM tempdbf1 WHERE  lcacctyp=''A'' AND qdaccrul=10 AND ult=''L'' AND prmitv<>''G'' AND accrul<>57 into cursor temp1', N'SELECT accrul,lcacctyp,* FROM tempdbf1 WHERE lcacctyp=''A'' AND isosyl=''X'' AND ult=''L'' AND prmitv='' '' AND accrul<>57
conditions
1 lemma is paroxytone
2 inflection adds 1 long syllable (implies derived declensional inflection)
exemptions
1 not primative
2 accrul<>57 jump fem gen KLINWN->KLINOUSON', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 36, 75, N'paroxytone lemma becomes isosyllabic properispomenon if inflection ends with LS ', N'G', N'SELECT * FROM tempdbf1 WHERE qdaccrul=8 AND prmitv<>''G'' AND NOT INLIST(accrul,60,61) into cursor temp1', N'SELECT * FROM tempdbf1 WHERE accrul=75 AND lcacctyp=''A'' AND isosyl=''I'' AND penult+ult=''LS'' AND prmitv='' '' AND NOT INLIST(accrul,60,61)
*86
SELECT * FROM tempdbf1 WHERE accrul<>75 AND lcacctyp=''A'' AND isosyl=''I'' AND penult+ult=''LS'' AND prmitv='' '' AND NOT INLIST(accrul,60,61)
*0
conitions
1 mlemma is paroxytone
2 isosyllabic
3 inflection ends with long-short
exceptions
1 accrul<>60,61
2 not primitive or accrul<>48', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 38, 80, N'proparoxytone lemma adds long syllable, gen plur shifts 2, becomes paroxytone   ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=10 AND lcacctyp=''3'' into cursor temp1', N'SELECT accrul,* FROM tempdbf1 WHERE lcacctyp=''3'' AND isosyl=''X'' AND ult=''L''
All the inflections that perform this are regular 3rd declension numb+gend+case=PN/MG and have the double jump accsylshft=s
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 38, 81, N'properispomenon lemma gen adds long syllable, shifts, becomes paroxytone        ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=10 AND lcacctyp=''C'' into cursor temp1', N'SELECT * FROM tempdbf1 WHERE lcacctyp=''C'' AND isosyl=''X'' AND ult=''L''', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 39, 84, N'lemma with accented ultima adds short syl, becomes properispomenon              ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=11 AND lcacctyp$''OP'' AND prmitv$'' N'' AND decl<>''H'' into cursor temp1', N'SELECT accrul,prmitv,* FROM tempdbf1 WHERE accrul<>84 AND isosyl=''X'' AND lcacctyp$''OP'' AND ult=''S'' AND NOT INLIST(accrul, 65,78) AND prmitv<>''G''
*0
SELECT accrul,prmitv,* FROM tempdbf1 WHERE isosyl=''X'' AND lcacctyp$''OP'' AND ult=''S'' AND NOT INLIST(accrul, 65,78) AND prmitv<>''G''
*437
conditions
1 lemma has ultima accent
2 add syllable
exceptions
1 not primitive gen-dat
2 not accrul=65,78', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 38, 82, N'*recessive exceptions to the gen-dat prmitv rule of jump lemmas, like PANTWN    ', N'X', N'SELECT * FROM tempdbf1 WHERE lcacctyp$''OP'' AND prmitv=''G'' AND qdaccrul=10 AND cacctyp=''A'' into cursor temp1', N'SELECT lcacctyp,cacctyp,prmitv,penult,ult,syncopat,* FROM tempdbf1 WHERE  prmitv=''G'' AND isosyl=''X'' AND lcacctyp$''OP'' AND (ult=''L'' OR ''ASIN ''$mword) AND cacctyp=''A''
*12
cacctyp=A distinuises this exceptional set from the normal accrul=54 and is used in the derivation because dfltreces=X (exceptional, learn accent by rote)
The irony the primitive plural genitive jump accrul=54 is that it has more exceptions 9 than followers 4.
The second (unacceptable) anomaly of accrul=54 is that its quantitative exceptions in accrul=82 FOLLOW accrul=54
The third anomaly', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 35, 74, N'oxytone prmitv lemma in JR keeps sylcnt syncopates stays oxytone in gen/dat sgl ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=7 AND prmitv=''G'' into cursor temp1', N'SELECT lcacctyp,accrul,prmitv,isomorphic,isosyl,* FROM tempdbf1 WHERE syncopat AND case$''GD'' AND lcacctyp=''O'' AND ult=''S''
Absolute rule
conditions
1 syncopated (ergo primitive)
2 gen-dat inflectoin (ergo derived)
3 inflection has short ultima
Therefore this inflection is derived since no primitive lemma is syncopated
SELECT * FROM tempdbf1 WHERE syncopat AND case>'' '' AND NOT EMPTY(mlemml+ptclemml)
SELECT prmitv,* FROM tempdbf1 WHERE syncopat AND case>'' '' AND NOT EMPTY(mlemml+ptclemml)
*0
ANDRA,ANDRAS also meet these conditions except for the case', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 39, 85, N'*oxytone lemma adds syl, becomes penult dat-gen prmitv inflection PASI          ', N'X', N'SELECT * FROM tempdbf1 WHERE qdaccrul=11 AND lcacctyp=''P'' and prmitv=''G'' AND cacctyp=''C'' into cursor temp1', N'SELECT lcacctyp,cacctyp, * FROM tempdbf1 WHERE accrul<>85 AND isosyl=''X'' AND prmitv=''G'' AND lcacctyp=''P'' AND cacctyp=''C''
*0
SELECT lcacctyp,cacctyp, * FROM tempdbf1 WHERE isosyl=''X'' AND prmitv=''G'' AND lcacctyp=''P'' AND cacctyp=''C''
*4 PASI
This is an exception since the rule for primitive datives is a jump of the accent to the ultima
conditions
1. perispomenon primitive mlemma
2. add syllable
3. gen-dat
exceptions
1 the derived disyllablc inflection is recessive (lacks the jump to the ultima)', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 38, 83, N'*paroxytone QUGATJR adds long gen plural syl  stays paroxytone QUGATERWN        ', N'X', N'SELECT * FROM tempdbf1 WHERE qdaccrul=10 AND lcacctyp=''A'' AND prmitv=''G'' into cursor temp1', N'SELECT * FROM tempdbf1 WHERE prmitv=''G'' AND isosyl=''X''  AND lcacctyp=''A''
*1
This rule accrul=83 is the same as 79 except that it is primitive gen-dat
accrul=83 seems exceptional at first glance because there is only one of them,
but the rule is framed as absolute for the 1 case that fits, but MJTERWN would also follow it if it occurred in GNT.
However, reversing the thought once again,
	all prmitv=''G'' with added syllable that are quantitative are exceptional (dfltreces=X) because the default for prmitv=G is accrul0=5, not accrul0=7
	any prmitv=G in accrul0=7 is exceptional. Note that this rule does not hold for nom-acc-voc which are usually quantitative.
SELECT a.accrul0,t.accrul,a.dfltreces,syncopat,* FROM tempdbf1 t,accrul a WHERE t.prmitv=''G'' AND a.accrul=t.accrul AND t.quantderiv=''Q'' AND isosyl=''X'' ORDER BY a.accrul
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 34, 72, N'paroxytone prmitv lemma KUWN syncopates, stays paroxytone                       ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=6 AND prmitv=''N'' AND syncopat into cursor temp1', N'SELECT syncopat,* FROM tempdbf1 WHERE isotonic AND prmitv=''N'' AND syncopat
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 24, 49, N'paroxytone lemma DUO keeps sylcnt syncopates becomes oxytone in gen/dat         ', N'A', N'sele * from tempdbf1 where mlemml='' '' AND lcacctyp=''A'' AND case$''GD'' AND isosyl=''I'' AND mlxdecl=''O ''  into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 33, 67, N'declensional nonclitic infl is isomorphic and isotonic perispomenon             ', N'A', N'SELECT * FROM tempdbf1 WHERE qdaccrul=5 into cursor temp1', N'SELECT accrul,prmitv,crasis,* FROM tempdbf1 WHERE isomorphic AND lcacctyp=''P'' AND EMPTY(mlemml+ptclemml) AND class$''NpJOoA'' AND cacctyp>'' '' INTO CURSOR temp1
', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (7, 33, 68, N'declensional nonclitic infl isomorphic isotonic (non-ultima)                    ', N'G', N'SELECT * FROM tempdbf1 WHERE INLIST(qdaccrul,1,2,3) AND accrul<>45 AND accrul<>49 into cursor temp1', N'SELECT accrul,prmitv,crasis,* FROM tempdbf1 WHERE isomorphic AND lcacctyp$''3AC'' AND accrul<>45 AND accrul<>49 AND EMPTY(mlemml+ptclemml) AND class$''NpJOoA'' INTO CURSOR temp1', NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 25, 55, N'oxytone lemma becomes prmitv perispomenon jump inflection GUNAIKWN              ', N'A', N'sele * from tempdbf1 where prmitv=''G'' and isosyl=''X'' AND mlemml='' '' AND sylcnt>1 AND case$''GD'' AND cacctyp$''P'' and not isotonic into cursor temp1', NULL, NULL, NULL);

INSERT INTO [accrulexcep] ([ACCRUL0], [ACCRULE], [ACCRUL], [DESCR], [DFLTRECES], [ACCSQL], [LABELAR07], [EXACCRUL], [COMMENT]) VALUES (5, 25, 54, N'perispomenon lemma becomes isotonic prmitv perispomenon jump inflection PASWN   ', N'A', N'sele * from tempdbf1 where prmitv=''G'' and isosyl=''X'' AND mlemml='' '' AND cacctyp$''P'' and isotonic into cursor temp1', NULL, NULL, NULL);

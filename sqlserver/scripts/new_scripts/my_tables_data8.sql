INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (1, 1, N'finite acctyp cat 1: present inperfect contract verbs and liquid future         ', N'N', N'CP   ', N'U', 1429, 738, 1, 2, NULL, N'SELECT 1 as accrule,mword,pars7,mlemma,mart from tempdbf1 where class=''f'' AND (penult+ult=''LS'' AND cjug$''aeozEL'' AND pers+numb+mood<>''3PM'' OR ult=''L'' AND (cjug$''aeozL'' AND mood+voic<>''MA'' AND NOT ''SQW ''$word AND tens<>''I'' AND mlemml+tens<>''LP'' AND word<>''APOKUEI '' OR word=''AFEIS '')) into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (1, 2, N'finite acctyp cat 2: prepositional prefix acctyp cats                           ', N'N', N'AC   ', N' ', 372, 151, 0, 1, NULL, N'SELECT 2 as accrule,mword,pars7,mlemma,mart FROM tempdbf1  WHERE tens$''AI'' AND (smplsylcnt=2 AND  mood=''I'' OR mood=''M'' AND smplsylcnt=1) AND word<>''JFIEN '' AND ult=''S'' AND sylcnt>2 AND NOT EMPTY(prefix) into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (1, 3, N'finite acctyp cat 3: nonrecessive noncontract subjunctive                       ', N'N', N'CP   ', N'U', 445, 226, 0, 1, NULL, N'SELECT 3 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 where mood=''S'' AND (voic=''A'' AND cjug<>''3'' AND (miw=''M'' OR cjug$''SW4'') AND NOT termexcep=''j'' OR voic=''P'' AND tens=''A'') into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (1, 4, N'finite acctyp cat 4: exceptional finite verb acctyp cat, must be  learned       ', N'N', N'COP  ', N' ', 25, 10, 0, 0, NULL, N'sele 4 as accrule,mword,pars7,mlemma,mart from tempdbf1 where pars7=''AMM2S'' AND cjug=''2'' or pars7=''AAM2S  '' AND LEFT(word,6)$''EIPON ,EIPE  ,ELQE  '' or word=''SUNIASIN'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (1, 5, N'finite acctyp cat 5: syncopation                                                ', N'N', N'A    ', N'N', 1, 1, 0, 0, NULL, N'SELECT 5 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE word=''PARESTAI   '' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (1, 6, N'finite acctyp cat 6: verb defaults to recessive                                 ', N'N', N'3ACOP', N'R', 15882, 9779, 11, 33, NULL, N'SELECT 6 as accrule,mword,pars7,mlemma,mart from tempdbf1 where class=''f'' and accrul=0 and not iacctyp$''HIEPep''  into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (2, 7, N'infinitive acctyp cat 1: ending in N                                            ', N'N', N'AP   ', N' ', 964, 313, 1, 1, NULL, N'sele 7 as accrule,mword,pars7,mlemma,mart from tempdbf1 where class=''n'' AND cjug$''12aeEoz''  AND voic=''A'' into cursor temp2');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (2, 8, N'infinitive acctyp cat 2: ending in AI                                           ', N'N', N'3AC  ', N' ', 1341, 601, 1, 2, NULL, N'SELECT 8 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE ''AI ''$word AND class=''n'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (3, 9, N'participial lemma acctyp cat 1: active ending WN                                ', N'N', N'AOP  ', N' ', 906, 661, 1, 2, NULL, N'SELECT 9 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class=''p'' AND ptclemml=''L'' AND ''WN ''$mword into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (3, 10, N'participial lemma acctyp cat 2: active endin in sigma                           ', N'N', N'AO   ', N' ', 366, 462, 0, 2, NULL, N'SELECT 10 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class=''p'' AND ptclemml=''L'' AND voic=''A'' AND ''S ''$word into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (3, 11, N'participial lemma acctyp cat 3: aorist passive endin in EIS                     ', N'N', N'O    ', N'N', 13, 166, 0, 1, NULL, N'sele 11 as accrule,mword,pars7,mlemma,mart from tempdbf1 where class=''p'' AND ptclemml=''L'' AND voic=''P'' AND tens$''A'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (3, 12, N'participial lemma acctyp cat 4: middle passive ending in MENOS                  ', N'N', N'3A   ', N' ', 437, 728, 0, 2, NULL, N'sele 12 as accrule,mword,pars7,mlemma,mart from tempdbf1 where class=''p'' AND ptclemml=''L'' and ''MENOS ''$word into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 13, N'noun lemma acctyp cat 1: uninfected                                             ', N'N', N'3ACOP', N' ', 96, 196, 0, 1, NULL, N'sele 13 as accrule,mword,pars7,mlemma,mart from tempdbf1 where accrul00=4 and class=''N'' AND mlemml=''L'' and mlxdecl=''I'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 14, N'adjective lemma acctyp cat 2: adjectives ending in TOS                          ', N'N', N'3ACO ', N' ', 25, 94, 0, 0, NULL, N'SELECT 14 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 t,lexeme l WHERE l.lemma=t.lemma AND l.lexart='' '' AND t.class=''J'' AND t.mlemml=''L'' AND EMPTY(t.prefix) AND l.cmpr<>''S'' AND l.pronadj<>''o'' AND ''TOS ''$t.word INTO CURSOR temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 15, N'adjective lemma acctyp cat 3: adjectives ending in JS                           ', N'N', N'AO   ', N' ', 20, 92, 0, 0, NULL, N'sele 15 as accrule,mword,pars7,mlemma,mart from tempdbf1 where  mlemml=''L'' AND mlxdecl=''UM'' AND class=''J'' and prmitv='' '' and mlemma<>''TREIS'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 16, N'adjective lemma acctyp cat 4: ending in IKOS                                    ', N'N', N'3AO  ', N' ', 13, 52, 0, 0, NULL, N'sele 16 as accrule,mword,pars7,mlemma,mart from tempdbf1 where class=''J'' and ''IKOS ''$word AND mlemml=''L'' AND NOT ''OIKOS ''$word AND NOT ''EIKOS ''$ word AND sylcnt>2 AND mlemml=''L'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 17, N'adjective or noun lemma acctyp cat 5: ending in AIOS                            ', N'N', N'3CO  ', N' ', 63, 48, 0, 0, NULL, N'sele 17 as accrule,mword,pars7,mlemma,mart from tempdbf1 where mlemml=''L'' AND class$''NJ'' AND ''AIOS ''$word into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 18, N'adjective or noun lemma acctyp cat 6: noun in EUS or adjective in US            ', N'N', N'3CO  ', N' ', 37, 42, 0, 0, NULL, N'SELECT 18 as accrule,mword,pars7,mlemma,mart  FROM tempdbf1 WHERE mlemml=''L'' AND mlxdecl$''WK,WU'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 19, N'noun lemma acctyp cat 7: noun names in AS, OUS, JS, WS                          ', N'N', N'AOP  ', N' ', 606, 47, 0, 0, NULL, N'SELECT 19 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE mlemml=''L'' AND mlxdecl=''N'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 20, N'noun or adjective lemma acctyp cat 8: adjective or open monosyllabic noun in OUS', N'N', N'P    ', N'N', 6, 13, 0, 0, NULL, N'sele 20 as accrule,mword,pars7,mlemma,mart from tempdbf1 where mlemml=''L'' AND ''OUS ''$word AND (subdecl=''OU'' AND class=''N'' AND sylcnt=1 AND prmitv=''N'' OR class=''J'' AND subdecl=''2U'')  into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (4, 21, N'noun, pronoun, article, adjective mlemma acctyp cat 9: non-specific mlemma      ', N'N', N'3ACOP', N' ', 8964, 3276, 6, 11, NULL, N'sele 21 as accrule,mword,pars7,mlemma,mart from tempdbf1 where accrul00=4 and accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (5, 22, N'gen-dat acctyp cat 1: isotonic perispomenon substitution for oxytone mlemma     ', N'I', N'P    ', N'N', 12705, 695, 9, 2, N'*gen-dat rule 1, perispomenon substitution for oxytone
*accrule=22: absolute rule as are accrul=43,44 the only subrules under it
SELECT t.* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND a.accrule<>22 AND isosyl=''I'' AND lcacctyp=''O'' AND case$''DG'' AND ult=''L'' AND prmitv='' '' AND mlxdecl<>''I''
*0
SELECT t.* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND isosyl=''I'' AND lcacctyp=''O'' AND case$''DG'' AND ult=''L'' AND prmitv='' '' AND mlxdecl<>''I''
*695
conditions
1 oxytone mlemma
2 isosyllabic (declensional derived)
3 gen-dat
4 ultima=long
5 not primitive
6 not undeclined

results
perispomenon
accrul0=5 not quantitative
accrule=22 perispomenon substitution for oxytone
SELECT quantderiv,cacctyp,t.isosyl,e.descr,a.accrul0,a.accrule,lcacctyp,ult;
	FROM accrul a,tempdbf1 t,accrule e WHERE a.accrul=t.accrul AND e.accrule=a.accrule;
	AND t.isosyl=''I'' AND lcacctyp=''O'' AND case$''DG'' AND ult=''L'' AND prmitv='' '' AND mlxdecl<>''I''
*695
SELECT quantderiv,cacctyp,t.isosyl,e.descr,a.accrul0,a.accrule,lcacctyp,ult,COUNT(*);
	FROM accrul a,tempdbf1 t,accrule e WHERE a.accrul=t.accrul AND e.accrule=a.accrule;
	AND t.isosyl=''I'' AND lcacctyp=''O'' AND case$''DG'' AND ult=''L'' AND prmitv='' '' AND mlxdecl<>''I'';
	GROUP BY quantderiv,cacctyp,t.isosyl,e.descr,a.accrul0,a.accrule,lcacctyp,ult
*1', N'SELECT 22 as accrule,mword,pars7,mlemma,mart FROM tempdbf1  WHERE accrul00=5 and isosyl=''I'' AND lcacctyp=''O'' AND case$''DG'' AND ult=''L'' AND prmitv='' '' AND mlxdecl<>''I'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (5, 23, N'gen-dat acctyp cat 2: noun gen-plur becomes progressive isosyllabic perispomenon', N'I', N'P    ', N'N', 271, 64, 0, 0, N'accrule=23 gen-dat rule 2: noun gen-plur with nonultima lemma becomes progressive isosyllabic perispomenon (except second declension)
SELECT cacctyp,accsylshft,* FROM tempdbf1 WHERE class=''N'' AND case+numb=''GP'' AND isosyl=''I'' AND decl<>''2'' AND lcacctyp$''3AC'' into cursor temp1
*64 all cacctyp=P, accsylshft=Pp 
All isosyllabic gen-plural nouns with non ultima lemmas have progressive perispomenon inflections
but second declension nouns are exclued because their gen-plur are neither progressive nor 

conditions
1. non ultima mlemma
2. noun
3. genitive plural
4. isosyllabic
5. not second declension
6. not primative

SELECT a.accrul0,a.accrule,e.descr,t.isosyl,prmitv,MIN(case),max(case),COUNT(distinct case),COUNT(*),MIN(accsylshft),MAX(accsylshft) FROM tempdbf1 t,accrul a,accrule e WHERE a.accrule=e.accrule AND a.accrul=t.accrul AND accsylshft$''Pp'' GROUP BY a.accrul0,a.accrule,e.descr,t.isosyl,prmitv
', N'SELECT  23 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class=''N'' AND case+numb=''GP'' AND isosyl=''I'' AND decl<>''2'' AND lcacctyp$''3AC'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (5, 24, N'gen-dat acctyp cat 3: primitive isosyllabic with paroxytone mlemma or ANDRWN    ', N'I', N'OP   ', N' ', 71, 18, 0, 0, N'accrule=24: gen-dat rule 3: primitive gen-dat isosyllabic non quantitative inflections (all non isotonic)

SELECT lult+ult as x,qdaccrul,lcacctyp,cacctyp,accrul0,a.accrule,a.accrul,t.quantderiv,t.isotonic,t.isomorphic,t.isosyl,syncopat,prmitv,* FROM tempdbf1 t,accrul a WHERE t.accrul=a.accrul AND prmitv=''G'' AND isosyl=''I'' and (lcacctyp=''A'' OR lcacctyp=''O'' AND lult+ult=''LL'')
*18
This is all primitive isosyllabic inflection in non quantitative gend-dat section accrul0=5  
It includes all 17 paroxytone primitive lemmas that shift to isosyllabic ultima accent inflections plus the syncopated ANJR->ANDRWN
ARNWN and KUNWN would fit here but not PATERWN, QUGATERWN.
They are all syncopated except MIa,MIaS
Most non quantitative gen-dat are extended.

conditions
1 isosyl=I isosyllabic
2 prmitv=G primitive gen-dat
3a lemma accent type paroxytone (DUO->DUSI) the inflections all have ultima accent
3b or inflection and lemma ultima both long (and lemma accent type=oxytone) ANJR->ANDRWN (O->P)

No inflection is isotonic

SELECT * FROM tempdbf1 WHERE accrul00=5 AND prmitv=''G'' AND NOT isotonic AND isosyl=''I''
*18
SELECT * FROM tempdbf1 WHERE accrul00=5 AND prmitv=''G'' AND quantderiv=''C'' AND isosyl=''I''
*18

*comparison between accrule=24 and variants
SELECT * FROM tempdbf1 WHERE accrul00=5 AND prmitv=''G'' AND quantderiv=''C'' AND isosyl=''X''
SELECT accrul0,accrule,t.accrul,COUNT(*) FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND accrul00=5 AND prmitv=''G'' AND quantderiv=''C'' AND isosyl=''X'' GROUP BY accrul0,accrule,t.accrul
*104
Changing isosyllabic but keeping non quantitative primitive gen-dat, Most non quantitative gen-dat are extended in accrule=25

SELECT accrul,* FROM tempdbf1 WHERE accrul00=5 AND prmitv=''N'' AND quantderiv=''C'' AND isosyl=''I''
*10 
Chaning the case but keeping isosyllabic primitive
	accrul=62,63, accrule=33 also have nom-acc-voc primative isotonic non quantitative

SELECT distinct accrul0,accrule,t.accrul FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND accrul00=5 AND prmitv='' '' AND quantderiv=''C'' AND isosyl=''I''
SELECT accrul0,accrule,t.accrul FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND accrul00=5 AND prmitv='' '' AND quantderiv=''C'' AND isosyl=''I''
*840
Changing to non-primitive but keepin isosyllabic non quantitative gen-dat accrule=22,23 and nom-acc-voc accrule=27-30 also have non primitive isosyllabic non quantitative inflections', N'SELECT 24 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE prmitv=''G'' AND isosyl=''I'' and (lcacctyp=''A'' OR lcacctyp=''O'' AND lult+ult=''LL'') into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (5, 25, N'gen-dat acctyp cat 4: primitive jump inflections                                ', N'X', N'OP   ', N' ', 591, 104, 0, 0, N'SELECT accrule,a.accrul,cacctyp,accsyl,sylcnt,* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND isosyl=''X'' AND prmitv=''G'' AND NOT syncopat AND accsyl<sylcnt
*17 irregular quantitative inflections in sub rules accrule=82,83,85 (all with exceptional dfltrec=X) in accrule=38,39
SELECT distinct accrule,cacctyp,accsyl,sylcnt,LEFT(mword,10) FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND isosyl=''X'' AND prmitv=''G'' AND NOT syncopat AND accsyl<sylcnt
*10 distinct irregular quantitative inflections
SELECT accsyl,sylcnt,* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND isosyl=''X'' AND prmitv=''G'' AND NOT syncopat AND accsyl=sylcnt
*104 regular inflections in accrule=25
SELECT accrule,t.accrul,cacctyp,accsyl,sylcnt,* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND isosyl=''X'' AND prmitv=''G'' AND NOT syncopat AND NOT ALLTRIM(LEFT(mword,20))$''ANDRASIN, PATRASIN, FWTWN, PAIDWN, PATERWN, QUGATERWN,PANTWN,PASAIS,PASIN,PASJS,PASj''
*104
The general rule is that primitive gen-dat that add a syllable and are not syncopated accent the ultima
*104 inflections follow that general rule but there are 17 exceptions in accrule=38,39 that are quantitative.
Generally gen-dat non quantitative (section accrul0=5) are exceptions to the quantitative rules in section accrul0=7,
	but conversely, the quantitive primitive gen-dat in accrul0=7 are the exceptions to primitive gen-dat in accrul0=5.
conditions: 
1. add syllable
2. primitive gen-at
3. not syncopated
result ultima inflection (oxytone if short and paroxytone if long)

Circularity. It is circular logic to use mword or accsyl because they are attributes of cacctyp, the goal of the sql to determine.
We are assuming the thing to be determined, which is circular.
However accrule=25 is a general rule, not absolute, and remains so even if the 17 exceptions (10 distinct) are explicitly or implicitly identified)

exceptions 17 quantitative inflections (largely of PAS) that have non-ultima penult accent 
PAS is the most common adjective in the GNT and so irregular
SELECT distinct LEFT(mword,10),cacctyp,quantderiv,prmitv FROM tempdbf1 WHERE lemma=''PAS '' AND mlemml='' '' AND prmitv=''G''
*9 gen-dat inflections of PAS and  only 3 of them PANTOS, PANTI, PASWN (as though it followed non primitive accrul=60) are regular jump.
The other irregular non-ultima primitive gen-dat inflections are  ANDRASIN, PATRASIN, FWTWN, PAIDWN, PATERWN, QUGATERWN.

SELECT accsyl,sylcnt,* FROM tempdbf1 t,accrul a WHERE a.accrul=t.accrul AND isosyl=''X'' AND prmitv=''G'' AND NOT syncopat AND not all
', N'SELECT 25 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE isosyl=''X'' AND prmitv=''G'' AND NOT syncopat AND NOT ALLTRIM(word)$''ANDRASIN, PATRASIN, FWTWN, PAIDWN, PATERWN, QUGATERWN,PANTWN,PASAIS,PASIN,PASJS,PASj'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (5, 26, N'gen-dat acctyp cat 5: adj/particip gen-plur becomes extended jump perispomen    ', N'X', N'P    ', N'N', 5, 5, 0, 0, N'SELECT 26 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE isosyl=''X'' AND prmitv='' '' AND class$''pJ'' AND ''PFG''$pars7 AND subdecl$''1x,1s'' INTO CURSOR temp1', N'SELECT 26 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE isosyl=''X'' AND prmitv='' '' AND class$''pJ'' AND ''PFG''$pars7 AND subdecl$''1x,1s'' INTO CURSOR temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (6, 27, N'nom-acc-voc acctyp cat 1: perispomenon substitution                             ', N'I', N'P    ', N'N', 228, 73, 0, 0, N'SELECT 27 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE isosyl=''I'' AND lcacctyp=''O'' AND case$''NAV'' AND mlxdecl$''UM,WK,WF,WU'' AND ult=''L'' AND numb+case<>''SN'' into cursor temp1', N'SELECT 27 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE isosyl=''I'' AND lcacctyp=''O'' AND case$''NAV'' AND mlxdecl$''UM,WK,WF,WU'' AND ult=''L'' AND numb+case<>''SN'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (6, 28, N'nom-acc-voc acctyp cat 2: compound article paroxytones nom-acc                  ', N'I', N'A    ', N'N', 39, 2, 0, 0, N'SELECT 28 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE penult+ult=''LS'' AND cacctyp=''A'' AND case>'' '' INTO CURSOR temp1', N'SELECT 28 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE postcomp>'' '' AND penult+ult=''LS'' AND case$''NA'' AND gend=''F'' INTO CURSOR temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (6, 29, N'nom-acc-voc acctyp cat 3: regressive adjective                                  ', N'I', N'3    ', N'N', 8, 5, 0, 0, N'sele 29 as accrule,mword,pars7,mlemma,mart from tempdbf1 where case$''AN'' AND numb+gend+mlxdecl=''SNO '' AND class=''J'' AND lsylcnt>2 into cursor temp1', N'sele 29 as accrule,mword,pars7,mlemma,mart from tempdbf1 where case$''AN'' AND numb+gend+mlxdecl=''SNO '' AND class=''J'' AND lsylcnt>2 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (6, 30, N'nom-acc-voc acctyp cat 4: regressive primitive                                  ', N'I', N'3A   ', N'R', 154, 11, 0, 0, NULL, N'SELECT 30 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE case=''V'' AND mlxdecl=''OM'' OR word=''DESPOTA '' OR syncopat AND case$''NA'' AND lcacctyp=''O''into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (6, 31, N'nom-acc-voc acctyp cat 5: primitive imatative                                   ', N'X', N'A    ', N'N', 36, 5, 0, 0, NULL, N'sele 31 as accrule,mword,pars7,mlemma,mart from tempdbf1 where isosyl=''X'' AND prmitv=''N'' AND lcacctyp=''A'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (6, 32, N'nom-acc-voc acctyp cat 6: Hebrew oxytone                                        ', N'X', N'O    ', N'N', 1, 2, 0, 0, NULL, N'SELECT 32 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE mlxdecl=''H'' AND isosyl=''X'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 33, N'quant acctyp cat 1 isomorphic, isotonic                                         ', N'I', N'3ACOP', N' ', 28047, 5278, 20, 18, NULL, N'SELECT 33 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE accrule=0 AND INLIST(qdaccrul,1,2,3,4,5) AND accrul<>45 AND accrul<>49 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 34, N'quant acctyp cat 2: lemma accent not ultima: derived not long-short ending: paro', N'I', N'A    ', N'N', 6598, 1955, 5, 7, NULL, N'SELECT 34 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE accrule=0 AND qdaccrul=6 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 35, N'quant acctyp cat 3: lemma accent ultima: derived oxytone                        ', N'I', N'O    ', N'N', 4345, 505, 3, 2, NULL, N'SELECT 35 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE qdaccrul=7 AND accrul00=5 AND accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 36, N'quant acctyp 4: lemma accent not ultima: derived long-short ending:properispome ', N'I', N'C    ', N'N', 784, 86, 1, 0, NULL, N'SELECT 36 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE qdaccrul=8 AND accrul00=5 AND accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 37, N'quant accty 5: extended: lemma accent not ultima:added ultima short:proparoxyton', N'X', N'3    ', N'N', 3135, 1171, 2, 4, NULL, N'SELECT 37 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE qdaccrul=9 AND accrul00=5 AND accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 38, N'quant acctyp cat 6: extended: not 5 or 7: paroxytone                            ', N'X', N'A    ', N'N', 2710, 757, 2, 3, NULL, N'SELECT 38 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE qdaccrul=10 AND accrul00=5 AND accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 39, N'quant acctyp 7: extended: lemma accent ultima: derived long-short: perispomenon ', N'X', N'C    ', N'N', 1300, 441, 1, 1, NULL, N'SELECT 39 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE qdaccrul=11 AND accrul00=5 AND accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (7, 40, N'quant acctyp cat 8: elided TOUT''                                                ', N'L', N'P    ', N'N', 17, 1, 0, 0, NULL, N'SELECT 40 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE qdaccrul=12 AND accrul00=5 AND accrule=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 41, N'unparsed acctyp cat 1: monosyllabic unparsed                                    ', N'N', N'OP   ', N'R', 16398, 54, 12, 0, NULL, N'SELECT 41 as accrule,mword,pars7,mlemma,mart  FROM tempdbf1 WHERE accrul00=8 AND class$''PMBITC'' AND cacctyp>'' '' AND NOT iacctyp$''IEPep'' AND sylcnt=1  into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 42, N'unparsed acctyp cat 2: dissyllabic preposition                                  ', N'N', N'O    ', N'N', 3120, 30, 2, 0, NULL, N'SELECT 42 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class$''PMBITC'' AND cacctyp>'' '' AND NOT iacctyp$''IEPep'' AND class=''P'' and sylcnt=2 into cursor temp1s');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 43, N'unparsed acctyp cat 3: unparsed ending in WS                                    ', N'N', N'OP   ', N'=', 303, 39, 0, 0, NULL, N'SELECT 43 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE ''WS ''$word AND cacctyp=''P'' AND class=''B'' and sylcnt>1 OR word=''KAQWS ''  into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 44, N'unparsed acctyp cat 4: unparsed OQEN                                            ', N'N', N'A    ', N'N', 65, 9, 0, 0, NULL, N'SELECT 44 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class$''MBC'' AND ''OQEN ''$word AND word<>''PANTOQEN'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 45, N'unparsed acctyp cat 5; *unparsed paroxytone on properispomenon editorial compoun', N'N', N'A    ', N'N', 340, 17, 0, 0, NULL, N'SELECT 45 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE  class$''BTC'' AND penult+ult=''LS'' AND cacctyp=''A'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 46, N'unparsed acctyp cat 6: unparsed non recessive rote                              ', N'N', N'ACOP ', N' ', 2046, 143, 1, 0, NULL, N'SELECT 46 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class$''PMBITC'' AND accrul=0 AND cacctyp>'' '' AND NOT iacctyp$''IEPep'' AND not reces into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (8, 47, N'unparsed acctyp cat 7: generally unparsed are recessive default                 ', N'N', N'3AC  ', N'R', 4477, 203, 3, 1, NULL, N'SELECT 47 as accrule,mword,pars7,mlemma,mart  FROM tempdbf1 WHERE class$''PMBITC'' AND accrul=0  AND NOT iacctyp$''IEPep'' and cacctyp>'' '' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (9, 48, N'unaccented acctyp cat 1: oxytone lemma elision or crasis looses accent          ', N'N', N'     ', N' ', 1363, 24, 1, 0, NULL, N'SELECT 48 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE elision>0 and case='' '' OR sylcnt=0 into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (9, 49, N'unaccented acctyp cat 2; Hebrew word                                            ', N'N', N'     ', N' ', 15, 11, 0, 0, NULL, N'SELECT 49 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class$''fNT'' AND lcacctyp='' '' AND cacctyp='' '' AND NOT iacctyp$''IEPep'' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (9, 50, N'unaccented acctyp cat 3: editor omits inflection accent from an accented Hebrew ', N'N', N'     ', N' ', 2, 2, 0, 0, NULL, N'SELECT 50 as accrule,mword,pars7,mlemma,mart FROM tempdbf1 WHERE class$''N'' AND lcacctyp$''OP'' AND cacctyp='' '' into cursor temp1');

INSERT INTO [accrule] ([ACCRUL0], [ACCRULE], [DESCR], [ISOSYL], [CACCTYPSE], [ACCTRESOLV], [GNTCNT], [INFLCNT], [GNTPCT], [INFLPCT], [COMMENT], [ACCESQL]) VALUES (10, 51, N'clitic                                                                          ', N'N', N'AOP  ', N' ', 17806, 137, 13, 0, NULL, N'sele 51 as accrule,mword,pars7,mlemma,mart from tempdbf1 where iacctyp$''IEPep'' into cursor temp1');

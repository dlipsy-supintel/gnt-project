INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (1, 6, N'finite rule 6: verb defaults to recessive                                       ', 9779, 33, 15882, 11, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (1, 1, N'finite rule 1: present inperfect contract verbs                                 ', 738, 2, 1429, 1, True, N'All recessive contract finite  are in accrul1=1.
Accrul=2-5 contain all nonrecessive contract finite. 
Accrul=14 contains all nonrecessive contract infinitives.
accrul1=2 is for all nonrecessive finite contracts of ppart =1 and liquid future (ppart=2) finite (in accrul 2-5) 

Note that AFEIS, althouh technically contracted is not a contract conjugation (cjug).

Note especially that the  division of accrul=2,3,4,5 is not at all logical or expected
	which should be by ppart and ult into a 2x2 matrix.
Instead the partition into the 4 rules is gerymandered according to the convenience of the hit technique.
Notably ppart 2 is separated out for short ultima but not for long ultima and imperative is separated out for long ultima but not for short.

Note that this irregularity is OK in spite of appearances since no one will actually use accent rules 2-5 anyway since the direct method of doing the accent first on recessive uncontracted inflection and then contraction second is more intuitive and natural and will always produce the correct results but is not available to the SQL/replace method based on attribution.
In other words, accrul=2-5 are perfunctory to complete the accrul program for every inflection based on existing attribution, which program/task probably no one has ever done before. DA Carson probably did some attribution an a GNT data base (since he wrote the Accent Manual and then took over Gramcord), but it was partly subjective and probably not based on SQL.
In spite of this justification, I feel uneasy about this apparent messy partition of the finite contract rules and wish it could be corrected in the natural 2x2 for appearance sake. However the imperatives with long ultima simply do not cooperate well, and it is well to separate them out this way. Then it would be well to lump liquid future with ppart1 contract and reduce it to 3 rules, which could easily be done.

SELECT t.class,t.ppart,a.accrul1,a.accrul,t.cjug,COUNT(*) FROM tempdbf1 t,accrul a WHERE a.accrulor=t.accrulor AND INLIST(a.accrul1,2) GROUP BY t.class,t.ppart,a.accrul1,a.accrul,t.cjug
This shows that contract and liquid futures (all in ppart=1/2) are all that occur in accrul=2,3,4,5.
The majority of middle infinitives in N (accrul=6) are also ppart=1 contract, but ppart=3 with cjug=2 second aorist infinitives are also middle.

SELECT a.accrul1,a.accrul,a.descr,COUNT(*) FROM tempdbf1 b,accrul a WHERE a.accrulor=b.accrulor AND class$''fn'' AND b.cjug$''aoeEzL'' GROUP BY a.accrul1,a.accrul,a.descr

SELECT accrul,ppart,dfltreces,cjug,COUNT(*),MAX(sylcnt),MIN(mword),MAX(mword) FROM tempdbf1 WHERE ''N ''$mword AND NOT ''QAI ''$mword and class=''n'' group by accrul,ppart,dfltreces,cjug
The rule for infinitives in N (W verbs in ppart=1 or second aorist) is that they are recessive (accrul=1) if monosyllabic or ppart=1 and cjug=1
	but they are middle (accrul=6) if ppart=1 contract or second aorist.
	');

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (1, 2, N'finite rule 2: prepositional prefix rules                                       ', 151, 1, 372, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (1, 3, N'finite rule 3: nonrecessive noncontract subjunctive                             ', 226, 1, 445, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (1, 4, N'finite rule 4: exceptional finite verb rule, must be  learned                   ', 10, 0, 25, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (1, 5, N'finite rule 5: syncopation                                                      ', 1, 0, 1, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (2, 7, N'infinitive rule 1: ending in N                                                  ', 313, 1, 964, 1, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (3, 9, N'participial lemma rule 1: active ending WN                                      ', 661, 2, 906, 1, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (3, 11, N'participial lemma rule 3: aorist passive endin in EIS                           ', 166, 1, 13, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 13, N'noun lemma rule 1: uninfected                                                   ', 196, 1, 96, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 21, N'noun, pronoun, article, adjective lemma rule 9: general recessive default       ', 3276, 11, 8964, 6, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 35, N'quant rule 1a same LS pattern, same acc (oxytone)                               ', 2064, 18, 28047, 20, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 38, N'quant rule 2: lemma accent not ultima: derived not long-short ending: paroxytone', 1955, 7, 6598, 5, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 39, N'quant rule 3a: lemma accent ultima: derived oxytone                             ', 495, 2, 4345, 3, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 41, N'quant rule 4: lemma accent not ultima: derived long-short ending:properispomenon', 86, 0, 784, 1, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 42, N'quant rule 5: extended: lemma accent not ultima: added ultima short:proparoxyton', 1171, 4, 3135, 2, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 45, N'quant rule 7a: extended: lemma accent ultima: derived long-short: perispomenon  ', 437, 1, 1300, 1, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 43, N'quant rule 6a: extended: not 5 or 7: paroxytone                                 ', 744, 3, 2710, 2, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 22, N'gen-dat rule 1: perispomenon substitution                                       ', 695, 2, 12705, 9, True, N'SELECT * FROM tempdbf1 WHERE lemml='' '' AND case$''GD'' AND lcacctyp=''O'' AND decl<>''I'' AND addsyl=0 AND prmatv='' '' AND ult=''L''
*650
SELECT * FROM tempdbf1 WHERE accrul in (SELECT accrul FROM accrulnew WHERE accrul1=12)
*650
');

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 24, N'gen-dat rule 3a: primitive isosyllabic syncopated inflections (oxytone)         ', 15, 0, 662, 0, NULL, N'Primative derived words (nouns and adjectives) are either case (accsylshft=+,P,R,- jump, progressive, regressive, case fixed) (accrul=50-58)
or they are quantitative (accsylshft= = or S quantitative fixed or retentive shift, accrul=69-88).



SELECT t.accrul,t.prmatv,t.accsylshft,COUNT(*) FROM tempdbf1 t,accrulnew a WHERE a.accrul=t.accrul AND t.prmatv>'' '' AND t.mlemml='' ''GROUP BY t.accrul,t.prmatv,t.accsylshft

Primative nouns and adjecttives (and DESPOTA)
SELECT t.prmatv,t.accrul,t.accsylshft,t.addsyl,t.samls,t.samacc,cacctyp,t.syncopat,* FROM tempdbf1 t,accrulnew a WHERE a.accrul=t.accrul AND a.accrul1=15 ORDER BY t.accrul,prmatv

jump (104)
50 samacc BOUS-BO
51 not samacc
progressive (17) (on recessive polysyllabic MIA, QUGATJR, MJTER, KUWN but not BOOS
(BOOS is the only singular primative gen-dat that is not jump)
52,53,54
regressive (11)
55,56
case fixed (3)
57,58
');

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 23, N'gen-dat rule 2: noun gen-plur no addsyl becomes perispomenon                    ', 64, 0, 271, 0, NULL, N'case rule 3 accrul1=16 for accrul=59,60,61 
SELECT addsyl,cacctyp,accrul,COUNT(*),subdecl,prmatv,syncopat,lcacctyp,MIN(mword+mlemma),MAX(mword+mlemma),class FROM tempdbf1 WHERE numb+case =''PG'' AND addsyl=0 AND NOT decl$''2I'' AND cacctyp>'' '' AND mlemml='' '' AND class=''N'' AND prmatv<>''G'' AND lcacctyp$''3AC'' GROUP BY 
addsyl,subdecl,cacctyp,accrul,subdecl,prmatv,syncopat,class,lcaccty
*12
all gen-plur nouns with  no added syllable
	excep ultima or 2nd decl or uninflected or primative
	
SELECT accrul,* FROM tempdbf1 WHERE class$''NOoAJ'' AND numb+case =''PG'' AND addsyl=0 AND NOT decl$''2I'' AND cacctyp>'' '' AND mlemml='' '' AND class=''N'' AND prmatv<>''G'' AND lcacctyp$''3AC'' ORDER BY accrul
*64
	SELECT accrul,* F
ROM tempdbf1 WHERE INLIST(59,60,61)
SELECT accrul,* FROM tempdbf1 WHERE INLIST(accrul,59,60,61)
*64

SELECT accrul,addsyl,accsylshft,samls,samacc,cacctyp,accrul,shift,COUNT(*),subdecl,prmatv,syncopat,lcacctyp,MIN(mword+mlemma),MAX(mword+mlemma),class FROM tempdbf1 WHERE numb+case =''PG'' AND addsyl=0 AND NOT decl$''2I'' AND cacctyp>'' '' AND mlemml='' '' AND class=''N'' AND prmatv<>''G'' AND lcacctyp$''3AC'' GROUP BY accrul,addsyl,accsylshft,samls,samacc,subdecl,cacctyp,accrul,subdecl,prmatv,syncopat,class,lcacctyp,shift
*12 shows that the accrul1=16 have 3 different 4-attribute sets and thus belong to 3 different rules
');

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (6, 29, N'nom-acc-voc rule 1: perispomenon substitution                                   ', 73, 0, 223, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (6, 30, N'nom-acc-voc rule 2: compound article paroxytones nom-acc                        ', 2, 0, 5, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 54, N'unparsed rule 7: enerally unparsed are recessive default                        ', 203, 1, 4477, 3, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 53, N'unparsed rule 6: unparsed non recessive rote                                    ', 143, 0, 2046, 1, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 52, N'unparsed rule 5; *unparsed paroxytone on properispomenon editorial compound     ', 17, 0, 340, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (9, 55, N'unaccented rule 1: oxytone lemma elision or crasis looses accent                ', 24, 0, 1363, 1, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (9, 56, N'unaccented rule 2; Hebrew word                                                  ', 11, 0, 15, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (9, 57, N'unaccented rule 3: editor omits inflection accent from an accented Hebrew       ', 2, 0, 2, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (10, 58, N'clitic                                                                          ', 137, 0, 17806, 13, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 28, N'gen-dat rule 5: adj/particip addsyl gen-plur becomes jump perispomen            ', 5, 0, 5, 0, False, N'accrul1=17 for accrul=62,63: case rule 4
SELECT accrul,lcacctyp,class,subdecl,* FROM tempdbf1 WHERE mlemml='' '' AND class$''Jp'' AND addsyl=1 AND gend+numb+case$''FPG'' AND subdecl=''1'' AND prmatv<>''G''
*5
SELECT accrul,lcacctyp,class,subdecl,* FROM tempdbf1 WHERE accrul=62 OR accrul=63

adjective or participle
fem gen plural
add syllable
first declension
not primative');

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (6, 32, N'nom-acc-voc rule 4: regressive primitive                                        ', 11, 0, 190, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (6, 31, N'nom-acc-voc rule 3: regressive adjective                                        ', 5, 0, 65, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 48, N'unparsed rule 1: monosyllabic unparsed                                          ', 54, 0, 16398, 12, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 49, N'unparsed rule 2: dissyllabic preposition                                        ', 30, 0, 3120, 2, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 50, N'unparsed rule 3: unparsed ending in WS                                          ', 39, 0, 303, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (8, 51, N'unparsed rule 4: unparsed OQEN                                                  ', 9, 0, 65, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (2, 8, N'infinitive rule 2: ending in AI                                                 ', 601, 2, 1341, 1, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (3, 10, N'participial lemma rule 2: active endin in sigma                                 ', 462, 2, 366, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (3, 12, N'participial lemma rule 4: middle passive ending in MENOS                        ', 728, 2, 437, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 14, N'adjective lemma rule 2: ending in TOS                                           ', 94, 0, 25, 0, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 15, N'adjective lemma rule 3: ending in JS                                            ', 92, 0, 20, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 16, N'adjective lemma rule 4: ending in IKOS                                          ', 52, 0, 13, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 17, N'adjective or noun lemma rule 5: ending in AIOS                                  ', 48, 0, 63, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 18, N'adjective or noun lemma rule 6: noun in EUS or adjective in US                  ', 42, 0, 37, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 19, N'noun lemma rule 7: noun names in AS, OUS, JS, WS                                ', 47, 0, 606, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (4, 20, N'noun or adjective lemma rule 8: adjective or open monosyllabic noun in OUS      ', 13, 0, 6, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (6, 33, N'nom-acc-voc rule 5: primitive imatative                                         ', 5, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (6, 34, N'nom-acc-voc rule 6: Hebrew oxytone                                              ', 2, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 47, N'quant rule 8: elided TOUT''                                                      ', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 26, N'gen-dat rule 4a: primitive jump inflections (oxytone)                           ', 95, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 46, N'quant rule 7b: extended:lemma accent ultima: derived long-short: perispomenon pr', 4, 1, 1300, 1, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 44, N'quant rule 6b: extended: not 5 or 7: paroxytone (primitive)                     ', 13, 3, 2710, 2, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 36, N'quant rule 1b same LS pattern, same acc (perispomenon)                          ', 121, 18, 28047, 20, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 37, N'quant rule 1c same LS pattern, same acc (ultima)                                ', 3093, 18, 28047, 20, True, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 27, N'gen-dat rule 4b: primitive jump inflections (perispomenon)                      ', 9, 0, 0, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (5, 25, N'gen-dat rule 3b: primitive isosyllabic syncopated or MIA inflections (perispomen', 3, 0, 662, 0, False, NULL);

INSERT INTO [accrul1] ([ACCRUL0], [ACCRUL1], [DESCR], [INFLCNT], [INFLPCT], [GNTCNT], [GNTPCT], [MAJRUL], [COMMENT]) VALUES (7, 40, N'quant rule 3b: lemma accent ultima: derived oxytone (primitive)                 ', 10, 2, 4345, 3, True, NULL);

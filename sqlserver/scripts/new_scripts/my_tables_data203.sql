INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1A', N'F  ', N'alpha                                                                           ', N'NoJ     ', N' ', NULL, N'ACAiA               1DU   ', N'ZJMIA               1D    ', 3347, 4, 1);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1C', N'F  ', N'alpha contract-bgend=N                                                          ', N'J       ', N'J', N'Why is rare subdecl=1C separated off from common subdecl=1A, even though the termin are the same, down to and including the vowel lenght (long)?
Although subdecl=1A is normally for final lemma =IA and RA and is normally paroxytone, subdecl=1A lemma may also be oxytone but never perispomenon or properispomenon.


*outdated below
SELECT lemma,ptcslemma,gend,decl,subdecl,numb,case,termin,class,count(*),MIN(word),MAX(word) FROM gnt where subdecl$''DC'' group by lemma,ptcslemma,gend,decl,subdecl,numb,case,termin,class

It is obvious the these are alpha contract adjectives.
Why C-D, inherited from inst.dbf, are divided into backdomain=N and backdomain=G, I cannot tell any more (31Jan10).
I have left them that way for now to see what else emerges in future exploration of inst and regular constraints.
However It would appear at this point that C and D could be merged and the peculiar dproto=CRUSAN could be alterled to CRUSOUS', N'CRUSA               3E    ', N'SIDJROUS            3G    ', 10, 0, 2);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1D', N'F  ', N'alpha contract-bgend=G                                                          ', N'J       ', N'J', NULL, N'CRUSOUS             3F    ', N'DIPLOUS             3F    ', 3, 0, 3);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1J', N'F  ', N'eta                                                                             ', N'pNOoAJ  ', N' ', NULL, N'ABILJNJ             1GU   ', N'wDJ                 1C    ', 7042, 12, 4);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1N', N'M  ', N'alpha-sigma                                                                     ', N'N       ', N'N', NULL, N'ADRIAS              1DU   ', N'ZACARIAS            1FU   ', 116, 0, 5);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1S', N'F  ', N'short alpha noun                                                                ', N'N       ', N'N', NULL, N'ADELFEIA            1C    ', N'WLEIA               1A    ', 361, 0, 6);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1T', N'M  ', N'eta-sigma                                                                       ', N'N       ', N'N', NULL, N'AGGELISTJS          1I    ', N'aDJS                6A    ', 863, 1, 7);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1X', N'F  ', N'mixed alpha-eta                                                                 ', N'N       ', N'N', NULL, N'AKANQA              1A    ', N'TRUFWSA             3EU   ', 445, 1, 8);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1s', N'F  ', N'short alpha adjective                                                           ', N'pJ      ', N' ', N'subdecl=s/x (all alpha/mixed alpha-eta)
Class=J/p, Gend=F, decl=1,declhdwd (FSN) ends in short A.

SELECT class,decl,subdecl,gend,case,numb,count(*),MIN(iword),MAX(iword) from gnt where subdecl$''xs'' AND ''S ''$cls AND NOT case+numb$''GS,DS,DP,AP'' GROUP BY class,decl,subdecl,gend,case,numb


SELECT decl,subdecl,count(*) FROM gnt WHERE ''S ''$cls AND gend+numb+case=''FSN'' AND decl$''1''  and GROUP BY decl,subdecl
', N'BARUS               1D    ', N'TRACUS              1E    ', 130, 0, 9);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'1', N'1x', N'F  ', N'mixed eta-short alpha                                                           ', N'pJ      ', N' ', NULL, N'AGAQOPOIEW          1I    ', N'ZAW                 1B    ', 571, 1, 10);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'2', N'2H', N'M  ', N'article MSN HO                                                                  ', N'A       ', N'A', N'Masculine nominative article O,OI
(this very common inflection is the only masculine nom sgl in Greek that ends with O)', N'O                   5     ', N'O                   5     ', 3937, 5, 11);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'2', N'2M', N'MF ', N'second declension masculine/feminine                                            ', N'pNOoAJ  ', N' ', NULL, N'ABUSSOS             1A    ', N'wDOS                1C    ', 20733, 34, 12);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'2', N'2N', N'N  ', N'regular neuter                                                                  ', N'pNoJ    ', N' ', NULL, N'ACURON              1A    ', N'wON                 1B    ', 3445, 5, 13);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'2', N'2O', N'N  ', N'neuter pronoun in O, not ON                                                     ', N'OoA     ', N' ', N'2O is like 2N except for the O ending for SN-SA
SELECT class,dproto,gend,case,numb,count(*),MIN(iword),MAX(iword) FROM gnt WHERE decl+subdecl=''2O'' GROUP BY class,dproto,gend,case,numb
SELECT class,dproto,gend,case,numb,count(*),MIN(iword),MAX(iword) FROM gnt WHERE decl+subdecl=''2O'' AND numb+case$''SN,SA'' GROUP BY class,dproto,gend,case,numb

TO, AUTO,ALLO,EKEINO,O(OS), OUTOS(TOSOUTOS) and TOUTOS are the only explicit ones
', N'ALLOS               1A    ', N'TOUTOU              1C    ', 2527, 7, 14);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'2', N'2U', N'M  ', N'masculine OUS contract                                                          ', N'J       ', N'J', N'2U and 2V are the nasculine-neuter counterparts for the contract 1C/1D
', N'APLOUS              8E    ', N'TETRAPLOUS          3I    ', 8, 0, 15);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'2', N'2V', N'N  ', N'neutier OUN contract                                                            ', N'NJ      ', N' ', NULL, N'ARGUROUS            3G    ', N'TETRAPLOUS          3I    ', 17, 0, 16);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'O', N'OB', N'N  ', N'MEGA                                                                            ', N'J       ', N'J', NULL, N'MEGAS               1B    ', N'MEGAS               1B    ', 18, 0, 17);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'O', N'OM', N'MF ', N'regular 3rd masculine/feminine                                                  ', N'pNoJ    ', N' ', N'SELECT class,count(*),gend,MIN(iword),MAX(iword),count(*) FROM gnt WHERE decl+subdecl=''OM'' GROUP BY class,gend
SELECT class,dproto,gend,count(*),MIN(iword),MAX(iword) FROM gnt WHERE decl+subdecl=''OM'' GROUP BY class,dproto,gend

OM is the main regular 3rd declension (masculine terminations same as feminine).
Mainly for adjectives nouns and participles (but also for TIS or TI/S)', N'ADELFOTJS           1F    ', N'aDW                 1A    ', 6586, 11, 18);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'O', N'ON', N'N  ', N'regular 3rd neuter                                                              ', N'pNoJ    ', N' ', NULL, N'ADIKJMA             1C    ', N'ZwOPOIEW            1G    ', 2909, 4, 19);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'O', N'OU', N'MF ', N'regular US 3rd noun, femine                                                     ', N'NJ      ', N' ', N'SELECT numb,case,termin,gend,iword,dproto,lemma,class,count(*) FROM gnt where  decl+subdecl+gend=''OU'' GROUP BY numb,case,termin,gend,iword,dproto,lemma,class

All 3rd declension nouns (gen OS) except MEGAS 

This declension is nearly like the regular 3rd declension (OM) except for the sgl-accus termin N, which is especially characteristic of the U nouns.
(Some US adjectives
', N'ACLUS               1D    ', N'US                  8A    ', 107, 0, 20);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WI', N'MF ', N'regular SIS (masc/fem) recessive                                                ', N'N       ', N'N', N'The following distribution shows how the subdecl=IKMNP are derived for decl=W.
(connected with E-o-N/E-W-N and E-o_S and E-W-S.

(5Aug21 out of date)
SELECT termin,decl,subdecl,class,gend,cacctyp,count(*) FROM gnt where (''EWS ''$origspel OR ''EWN ''$origspel) AND dproto>'' '' GROUP BY termin,decl,subdecl,class,gend,cacctyp

RECESSIVE: termin (or trunk) E-o-N/E-o-S are always for cacctyp=3 (proparoxytone, accute antepenult) subdecl=I
OXYTONE: termin (or trunk) E-W-N/E-W-S are always for cacctyp=A/P (paroxytone/properispomenon) subdecl=KMN-P
(5Aug21 the first part of the above statement is logical and quite clear (although not practiced),
but the subdecl=I makes no sense because other than SUMMEWN and GIDEWN no subdecl=I has EWN/EWS and there is no subdecl=IK.
Although I am addressing the policy of which E-W->E-o in termin (see strdies) and this old comment seems to broach the subject,
	this old comment does not clarify the actual practice/policy or really shed much light on the topic.

(5Aug21 these 2 stray inflections of ERIS now have subdecl=WR, not WI.)
*************Why CARIN and ERIN and EREIS need to be part of decl-subdecl=WI,
even though the regular WI does not have stem=R.
IS In 3rd declension lemmas 
1. a third declension FSN TRUNK on a liquid-nasal-sibilant stem (OYIS, POLIS including PIST). decl=EWS
2. the third declension OFIS MSN ending 1-of-a-kind.
3. the third declensinon feminine dental stem (BACK) ending with FSN termin=S. ERIS, CARIS, ORNIS.	decl=DOS
4. rarely a masculine like the femining (TRACONIS)

There are no lemas in IS with an R stem except the clusters UBRIS and SURTIS. (see end of trunk or back).
(But since there are EWS nouns in L,M,N, it is conceivable)
BROWSE LAST FOR ''IS ''$dproto AND (''R ''$trunk AND EMPTY(back)  OR ''R ''$back )AND backdomain=''G''
Words like CARIS/ERIS actually have a T stem.

But CARIN/ERIN EREIS are irregular. The ERIS instances are standardized.
But CARIN is too common to standardize. It is left as its own separate declension.

So if CARIN did have a genitive, it would be CAREWS (like UBREWS).
So its decl=W, not O

********

SURTIS
UBRIS


O declension have stems ending in
stops (TDQ,PBF,KGC) R, N,  or vowels like U, I, A, O (TRIWN), whether the stem is in the trunk or back.

SELECT back,count(*),MIN(word),MAX(word),MIN(lemma),MIN(dproto) FROM gnt WHERE backdomain=''G'' AND decl=''O'' AND back>'' '' GROUP BY back
SELECT trunk,count(*),MIN(word),MAX(word),MIN(lemma),MIN(dproto) FROM gnt WHERE backdomain=''G'' AND decl=''O'' AND back='' '' GROUP BY trunk



W declensions (never have backs) have stems ending in
S,Y,X


All IS ssmpl are liquid-nasal-sibilant SIS (decl=W) or dental (decl=O: ITOS/IDOS/IQOS)!
The only odd ones are OFIS and SINAPI.


***************** IS decl=O (gen TOS,DOS,QOS) never use gen KOS,GOS,COS, POS,BOS,FOS, 
All 3rd declension stems ending in ID/IT/IQ are feminine and have nom-sgl=IS and gen=IDOS/ITOS/IQOS (decl=O)
(exceptions are PAIS-PAIDOS and TIS-TINOS)
lemma/DPROGO ending in IS are all TRI or dental stem!
			stem		decl
TIS			I			O (really stem=N,class=o) [TINS]
AKRIS 		T/D/Q		O all class=N,gend=F
CARIN		is completely irregular because no O decl has sgl-acc IN.

SELECT lemma,dproto,MIN(back),MAX(back),count(*) from gnt WHERE decl=''O'' AND ''IS ''$lemma AND NOT ''EIS ''$lemma GROUP BY lemma,dproto
BROWSE LAST FOR NOT ''D''$ALLTRIM(min_back+max_back) AND NOT ''T''$ALLTRIM(min_back+max_back)

*****************IS decl=W (gen SEWS,YEWS,XEWS)  [all recessive]
All 3rd declension stems ending in S/Y/X are feminine and have nom-sgl=IS and gen=SEWS/YEWS/XEWS (decl=W)
All 3rd declension stems ending in L/M/N/R are feminine and have nom-sgl=IS and gen=LEWS/REWS/MEWS (decl=W)

POLIS/DAMALIS/AULIS
DUNAMIS
ERIS
OFIS



************
SELECT lemma,dproto,gend,MIN(trunk),MAX(trunk),count(*) from gnt WHERE decl=''W'' AND ''IS ''$lemma GROUP BY lemma,dproto,gend
BROWSE LAST FOR NOT ''SIS''$lemma AND NOT ''YIS ''$lemma AND NOT ''XIS ''$lemma
', N'AFESIS              1A    ', N'ZJTJSIS             1B    ', 1252, 2, 22);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WJ', N'N  ', N'neuter SI(S) (SINAPI)                                                           ', N'N       ', N'N', NULL, N'SINAPI              1B    ', N'SINAPI              1B    ', 5, 0, 23);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WK', N'M  ', N'regular EUS                                                                     ', N'N       ', N'N', NULL, N'AGGELEUS            1G    ', N'TARSEUS             1FU   ', 334, 1, 24);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WM', N'M  ', N'adjectival US masculine oxytone                                                 ', N'J       ', N'J', N'QJLUS is classified WM, but it is technically WI (recessive) [its genitive masc/neut does not happen to occur]
even though there are no other recessive adjectives and no WI adjectives.
', N'BAQUS               1D    ', N'TRACUS              1E    ', 32, 0, 25);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WN', N'N  ', N'adjectival US neuter                                                            ', N'J       ', N'J', NULL, N'BAQUS               1D    ', N'TACUS               1D    ', 28, 0, 26);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WP', N'M  ', N'US noun                                                                         ', N'N       ', N'N', N'PJCUS is unique. It is a noun with recessive US.
Then it has the genitive with no U. It cannot even be fixed to make it like an existing declension.
', N'PJCUS               3B    ', N'PJCUS               3B    ', 2, 0, 27);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WR', N'F  ', N'CARIN-regular would be CARITA                                                   ', N'N       ', N'N', N'IS In 3rd declension lemmas 
1. a third declension FSN TRUNK on a liquid-nasal-sibilant stem (OYIS, POLIS including PIST). decl=EWS
2. the third declension OFIS MSN ending 1-of-a-kind.
3. the third declensinon feminine dental stem (BACK) ending with FSN termin=S. ERIS, CARIS, ORNIS.	decl=DOS
4. rarely a masculine like the femining (TRACONIS)

There are no lemas in IS with an R stem except the clusters UBRIS and SURTIS. (see end of trunk or back).
(But since there are EWS nouns in L,M,N, it is conceivable)
BROWSE LAST FOR ''IS ''$dproto AND (''R ''$trunk AND EMPTY(back)  OR ''R ''$back )AND backdomain=''G''
Words like CARIS/ERIS actually have a T stem.

But CARIN/ERIN EREIS are irregular. The ERIS instances are standardized.
But CARIN is too common to standardize. It is left as its own separate declension.

So if CARIN did have a genitive, it would be CAREWS (like UBREWS).
So its decl=W, not O

********

SURTIS
UBRIS


O declension have stems ending in
stops (TDQ,PBF,KGC) R, N,  or vowels like U, I, A, O (TRIWN), whether the stem is in the trunk or back.

SELECT back,count(*),MIN(word),MAX(word),MIN(lemma),MIN(dproto) FROM gnt WHERE backdomain=''G'' AND decl=''O'' AND back>'' '' GROUP BY back
SELECT trunk,count(*),MIN(word),MAX(word),MIN(lemma),MIN(dproto) FROM gnt WHERE backdomain=''G'' AND decl=''O'' AND back='' '' GROUP BY trunk



W declensions (never have backs) have stems ending in
S,Y,X


All IS ssmpl are liquid-nasal-sibilant SIS (decl=W) or dental (decl=O: ITOS/IDOS/IQOS)!
The only odd ones are OFIS and SINAPI.


***************** IS decl=O (gen TOS,DOS,QOS) never use gen KOS,GOS,COS, POS,BOS,FOS, 
All 3rd declension stems ending in ID/IT/IQ are feminine and have nom-sgl=IS and gen=IDOS/ITOS/IQOS (decl=O)
(exceptions are PAIS-PAIDOS and TIS-TINOS)
lemma/DPROGO ending in IS are all TRI or dental stem!
			stem		decl
TIS			I			O (really stem=N,class=o) [TINS]
AKRIS 		T/D/Q		O all class=N,gend=F
CARIN		is completely irregular because no O decl has sgl-acc IN.

SELECT lemma,dproto,MIN(back),MAX(back),count(*) from gnt WHERE decl=''O'' AND ''IS ''$lemma AND NOT ''EIS ''$lemma GROUP BY lemma,dproto
BROWSE LAST FOR NOT ''D''$ALLTRIM(min_back+max_back) AND NOT ''T''$ALLTRIM(min_back+max_back)

*****************IS decl=W (gen SEWS,YEWS,XEWS)  [all recessive]
All 3rd declension stems ending in S/Y/X are feminine and have nom-sgl=IS and gen=SEWS/YEWS/XEWS (decl=W)
All 3rd declension stems ending in L/M/N/R are feminine and have nom-sgl=IS and gen=LEWS/REWS/MEWS (decl=W)

POLIS/DAMALIS/AULIS
DUNAMIS
ERIS
OFIS



************
SELECT lemma,dproto,gend,MIN(trunk),MAX(trunk),count(*) from gnt WHERE decl=''W'' AND ''IS ''$lemma GROUP BY lemma,dproto,gend
BROWSE LAST FOR NOT ''SIS''$lemma AND NOT ''YIS ''$lemma AND NOT ''XIS ''$lemma
', N'CARIN               1B    ', N'ERIN                1A    ', 51, 0, 28);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'U', N'UA', N'N  ', N'neuter noun in AS                                                               ', N'N       ', N'N', NULL, N'GJRAS               3B    ', N'KREAS               1C    ', 3, 0, 29);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'U', N'UE', N'N  ', N'neuter noun in OS with EWN gen                                                  ', N'N       ', N'N', NULL, N'CEILOS              3C    ', N'OROS                1A    ', 70, 0, 30);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'U', N'UM', N'MF ', N'JS adj masc/fem                                                                 ', N'NJ      ', N' ', N'SELECT b.numb,b.case,b.termin,b.gend,b.mslemma,b.lemma,b.mword,b.class,sum(b.cnt) FROM pars7 a,parsedinfl b where  a.pars7=b.pars7 AND b.subdecl=''UM'' GROUP BY a.parsord,b.numb,b.case,b.termin,b.gend,b.mslemma,b.lemma,b.mword,b.class
Note that although technically this declension contains nouns, these are merely two proper names taken from adjectives that have retained the original adjectival declensions.
', N'ABARJS              1E    ', N'YEUDJS              1E    ', 180, 0, 31);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'U', N'UN', N'N  ', N'JS adj neut                                                                     ', N'J       ', N'J', NULL, N'AGENJS              1E    ', N'PROSFILJS           1H    ', 21, 0, 32);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'U', N'UO', N'N  ', N'neuter noun in OS with WN gen                                                   ', N'N       ', N'N', NULL, N'AGGOS               1A    ', N'ZJLOS               3B    ', 641, 1, 33);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'U', N'UW', N'F  ', N'AIDWS (one word)                                                                ', N'N       ', N'N', NULL, N'AIDWS               1D    ', N'AIDWS               1D    ', 1, 0, 34);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'N', N'NA', N'M  ', N'regular AS masculine name                                                       ', N'N       ', N'N', N'The names are all singular and have the same set of endings:
The surprising feature is that nom is inflected with S but gen is bare.

case	termin
N		AS
A		AN
G		A
D		a
Exchange vowels for I,J,U,W
(but dative OU,I cannot take iota subscript)', N'AFRAS               1A    ', N'ZJNAS               3DU   ', 226, 0, 35);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'N', N'NI', N'M  ', N'regular IS masculine name                                                       ', N'N       ', N'N', NULL, N'LEUIS               1DU   ', N'LEUIS               1DU   ', 3, 0, 36);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'N', N'NJ', N'M  ', N'regular JS masculine name                                                       ', N'N       ', N'N', NULL, N'APELLJS             3FU   ', N'MWuSJS              3EU   ', 54, 0, 37);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'N', N'NU', N'M  ', N'regular OUS masculine name                                                      ', N'N       ', N'N', NULL, N'BARIJSOUS           3HU   ', N'IJSOUS              3EU   ', 918, 1, 38);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'N', N'NW', N'M  ', N'regular WS masculine name                                                       ', N'N       ', N'N', NULL, N'APOLLWS             3FU   ', N'OLLWS               3D    ', 9, 0, 39);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'P', N'P ', N'   ', N'personal                                                                        ', N'O       ', N'O', NULL, N'EME                 1C    ', N'UMEIS               8D    ', 2907, 6, 40);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'P', N'P1', N'   ', N'personal EGW (no stem variance)                                                 ', N'O       ', N'O', NULL, N'EGW                 1C    ', N'EGW                 1C    ', 64, 1, 41);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'P', N'P2', N'   ', N'personal SU (no stem variance)                                                  ', N'O       ', N'O', NULL, N'SU                  1B    ', N'SU                  1B    ', 23, 0, 42);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'I', N'IA', N'MFN', N'uninflected alph ending                                                         ', N'N       ', N'N', N'Undeclined (decl=I) (empty back-termin-postcomp)
	(subdecl=N) numberic adjectives
	(subdecl=A) nouns ending in A
	(subdecl=I) nouns not ending in A', N'ABBA                9     ', N'ZARA                1BU   ', 67, 0, 43);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'I', N'II', N'MFN', N'uninflected not alpha ending                                                    ', N'N       ', N'N', NULL, N'AARWN               1DU   ', N'ZOROBABEL           1HU   ', 323, 1, 44);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'I', N'IN', N'MFN', N'uninflected number                                                              ', N'J       ', N'J', NULL, N'DEKA                1B    ', N'TRIAKONTA           1D    ', 372, 1, 45);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'H', N'H ', N'N  ', N'inflected Hebrew noun                                                           ', N'N       ', N'N', N'replace cacctyp2 WITH ''O'',accrul WITH 73 FOR mword=CEROUBIN '' && inflected declensional Hebrew words are oxytone
*This is the only example and in fact the inflection itself does not show because the singular lemma does not occur
*But this word could not be classified as uninflected like other hebrew words like TALIQA because its occurring plural differs from the lemma.
*In fact no uninflected declensional word in the gnt has both plural and singular
*SELECT word FROM gnt WHERE ntword+lemma+lexart in (SELECT mword+lemma+lexart FROM parsedinfl WHERE mlxdecl=''I'') GROUP BY word HAVING COUNT(distinct numb)>1
*So it is inconsistent to give BOANJRGES a plural unnflected lemma and CEROUBIN a singular inflected lemma with a unique Hebrew mlxdecl.
*Both are always plural in the GNT inherently, much like DWDEKA. John alone is not called BENRJGES.
*However, this apparent inconsistency is not introduced at the GNT GC level but stems from the Bauer Lexicon because CEROUB does actually occur in the LXX.
', N'CEROUB              1EU   ', N'CEROUB              1EU   ', 1, 0, 46);

INSERT INTO [subdecl] ([DECL], [SUBDECL], [GENDS], [DESCR], [CLASSES], [CLASS], [COMMENT], [MLEMMA], [MLEMMA2], [CNT], [PCT], [ROWORD]) VALUES (N'W', N'WF', N'F  ', N'feminine monosyllabic KLEUS                                                     ', N'N       ', N'N', NULL, N'AGGELEUS            1G    ', N'TARSEUS             1FU   ', 3, 1, 21);

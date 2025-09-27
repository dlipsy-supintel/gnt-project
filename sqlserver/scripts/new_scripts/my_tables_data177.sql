INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'1', 1, N'3', N'I', True, N'quantitative derived declensional rule 1a: isomorphic proparoxytone from proparoxytone lemma                            ', 1458, 0, N'SELECT * FROM tempdbf1 WHERE quantderiv=''C'' AND cacctyp=qdcacctyp
*0
SELECT * FROM tempdbf1 WHERE quantderiv=''Q'' AND cacctyp<>qdcacctyp
*0
');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'1', 2, N'A', N'I', True, N'quantitative derived declensional rule 1b: isomorphic paroxytone from paroxytone lemma                                  ', 1435, 0, NULL);

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'1', 3, N'C', N'I', True, N'quantitative derived declensional rule 1c: isomorphic properispomenon from properispomenon lemma                        ', 250, 0, NULL);

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'1', 4, N'O', N'I', True, N'quantitative derived declensional rule 1d: isomorphic oxytone from oxytone lemma                                        ', 2365, 0, NULL);

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'1', 5, N'P', N'I', True, N'quantitative derived declensional rule 1e: isomorphic perispomenon from perispomenon lemma                              ', 121, 0, NULL);

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'2', 6, N'A', N'I', False, N'quantitative derived declensional rule 2: isosyllabic changed ultima,not ending in LS is paroxytone from nonultima mlemm', 1988, 0, N'Conditions
1 derived declensional
2 isosyllabic
3 penult+ult<>LS
4 lemma cacctyp=3/A/C (non-ultima)
5 the ultima changed  from long to short or from short to long, i.e,  SL->SS, SS->SL, LS->LL

result: cacctyp=A

SELECT * FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp$''3AC'' AND ult<>lult AND penult+ult<>''LS'' AND not (qdaccrul=6 and qdcacctyp=''A'')
*0
\SELECT * FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp$''3AC'' AND ult<>lult AND penult+ult<>''LS'' AND qdaccrul=6 and qdcacctyp=''A''
*1988
');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'3', 7, N'O', N'I', False, N'quantitative derived declensional rule 3: isosyllabic oxytone with ultima length changed from oxytone lemma             ', 982, 0, N'SELECT * FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp$''O'' AND ult<>lult AND NOT (qdaccrul=7 and qdcacctyp=''O'')
0
SELECT * FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp$''O'' AND ult<>lult AND (qdaccrul=7 and qdcacctyp=''O'')
982
SELECT * FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp$''O'' AND ult<>lult AND qdaccrul<>7
SELECT * FROM tempdbf1 WHERE accrul00=5 AND not(isosyl=''I'' AND lcacctyp$''O'' AND ult<>lult) AND qdaccrul=7
');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'4', 8, N'C', N'I', False, N'quantitative derived declensional rule 4: isosyllabic LS properispomenon from paroxytone lemma                          ', 93, 0, N'SELECT qdaccrul,qdcacctyp,* FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp=''A'' AND ''LS ''$ls AND NOT (qdaccrul=8 AND qdcacctyp=''C'')
*0
SELECT qdaccrul,qdcacctyp,* FROM tempdbf1 WHERE accrul00=5 AND isosyl=''I'' AND lcacctyp=''A'' AND ''LS ''$ls AND (qdaccrul=8 AND qdcacctyp=''C'')
*93');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'5', 9, N'3', N'X', False, N'quantitative derived declensional rule 5: extended short ult:proparoxytone from non-utima lemma                         ', 1176, 0, N'SELECT qdaccrul,* FROM tempdbf1 WHERE accrul00=5 AND isosyl=''X'' AND lcacctyp$''3AC'' AND ult=''S'' AND qdaccrul<>9
SELECT qdaccrul,* FROM tempdbf1 WHERE accrul00=5 AND NOT (isosyl=''X'' AND lcacctyp$''3AC'' AND ult=''S'') AND qdaccrul=9
');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'6', 10, N'A', N'X', False, N'quantitative derived declensional rule 6: extended paroxytone:from(long ultima and nonultima or not LS and ultima lemma)', 835, 0, N'SELECT * FROM tempdbf1 WHERE accrul00=5 AND addsyl=1 AND (lcacctyp$''3AC'' AND ult=''L'' OR lcacctyp$''OP'' AND penult+ult<>''LS'') AND qdaccrul<>10
*0
SELECT * FROM tempdbf1 WHERE accrul00=5 AND addsyl=1 AND NOT (lcacctyp$''3AC'' AND ult=''L'' OR lcacctyp$''OP'' AND penult+ult<>''LS'') AND qdaccrul=10
*0
Paroxytone rule 10 is all extended that are not rule 9 or 11.
qd accrul =10 is the only  qdaccrul that mixes ultima and nonultima mlexeme accent. (maybe should be split out into 2 rules the way qdaccrul 1 is split for that very reason) 
');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'7', 11, N'C', N'X', False, N'quantitative derived declensional rule 7: extended LS properispomenon from utima lemma                                  ', 474, 0, N'SELECT addsyl,penult,ult,lult,qdaccrul,* FROM tempdbf1 WHERE accrul00=5 AND not(addsyl=1 AND penult+ult=''LS'' AND lcacctyp$''OP'') AND qdaccrul=11
SELECT addsyl,penult,ult,lult,qdaccrul,* FROM tempdbf1 WHERE accrul00=5 AND (addsyl=1 AND penult+ult=''LS'' AND lcacctyp$''OP'') AND qdaccrul<>11
');

INSERT INTO [qdaccrul] ([QDACCRUL0], [QDACCRUL], [QDCACCTYP], [ISOSYL], [ISOMORPHIC], [DESCRIP], [CNT], [PCT], [COMMENT]) VALUES (N'8', 12, N'P', N'L', False, N'quantitative derived declensional rule 8: elided TOUT: oxytone monosyllabic from oxytone lemma                          ', 1, 0, N'Why does TOUT have qdcacctyp=P, same as cacctyp?
TOUT is classified uner accrul0=7 as quantitatively derived. So by definition accrul0=7 has qdcacctyp=cacctyp=P (quantderiv=Q).
SELECT a.accrul0,t.quantderiv,COUNT(*) FROM accrul a,tempdbf1 t WHERE a.accrul=t.accrul AND t.accrul00=5 GROUP BY a.accrul0,t.quantderiv
The qdcacctyp population routine in accrul.prg hard codes P and P is in the qdaccrul.dbf master for qdaccrul=12.

TOUT is the only accented word in the derived declensional section with addsyl=-1 (elided but still accented unlike AF)
	so there are no comparisons.
the mlemma is taken as TOUTOU (or alternately the inflection is derived from the unelided inflection TOUTO,
	which has circumflex on syllable 1 and keep circumflex on syllable 1 in the quantitative derivation so cacctyp=P=qdcacctyp
	because circumflex on a monosyllable is P.
Theoretically tempdbf1.lmlemma could be changed from TOUTOU to TOUTON (like AUTOU to AUtON) but it does not alter the qdaccrul or qdcacctyp derivation process since the cacctyp is fixed by penult=L/S anyway on a penult accent (i.e. it doesn''t matter whether the lemma has lcacctyp=A/C)
Considerations whether cacctyp=P/O on long derived monosyllable are irrelevant
	since all but TOUT are isosyllabic from monosyllabic lemmas 
	and all those take qdcacctyp from lcacctyp and are irrelevant to addsyl=-1 (elided but accented) anyway.


SELECT t.qdaccrul,t.qdcacctyp,t.lcacctyp,COUNT(*),t.isosyl,t.isomorphic,t.lult,q.descrip,MIN(t.mword+t.mlemma) FROM tempdbf1 t,qdaccrul q;
	WHERE q.qdaccrul=t.qdaccrul AND t.isosyl=''I'' AND t.accrul00=5 AND t.qdcacctyp$''OP'' GROUP BY t.qdaccrul,t.qdcacctyp,t.lcacctyp,t.isosyl,t.isomorphic,t.lult,q.descrip INTO CURSOR temp5
*5
SELECT q.qdcacctyp,MIN(q.lcacctyp),MAX(q.lcacctyp),q.lult,COUNT(distinct q.lcacctyp),COUNT(*),MAX(sylcnt),MIN(sylcnt),q.qdaccrul,a.descrip,;
	MIN(q.mword+q.mlemma),MAX(q.mword+q.mlemma) FROM tempdbf1 q,qdaccrul a ;
	WHERE a.qdaccrul=q.qdaccrul AND q.accsyl=q.sylcnt AND q.ult=''L'' AND q.accrul00=5 AND q.laccsyl=q.lsylcnt AND q.addsyl=0;
	GROUP BY q.qdcacctyp,q.qdaccrul,a.descrip,q.lult
All isosyl inflections with accent on long ultima have the quantitative accent type the same as the mlemma accent type (qdcacctyp=O/P=lcacctyp) regardless of the syllable count or lemma ultima length; short ultima accents are all oxytone.
.

 


All long monosyllabic derived declensional inflections have accsyl=1 and come from mlemmas with accent syllable=1
	Their quantitative accent = lemma accent  
	Their quantitative accent type = lemma accent type except for TOUT from TOUTO.

All long monosyllabic derived declensional inflectinos come from monosyllabic mlemmas and keep the lemma accent type and accent
	except elied perispomenon TOUT from properispomenon TOUTO, which retains the accent syllable and accent but not the type
	and is derived from its non-elided inflection instead of from its mlemma or lemma
	and thus is consiered quantitative
	even though all the other long quantitative perispomenon monosyllabic inflections come from perispomenon lemmas 
	because TOUT keeps the circumflex on the first syllable as does the original unelidded TOUTO.
	
SELECT t.cacctyp,t.quantderiv,t.lult,t.lcacctyp,t.qdcacctyp,a.accrul0,;
	COUNT(*),MIN(t.mword+t.mlemma),MAX(t.mword+t.mlemma),t.isomorphic,t.isosyl,t.isotonic ;
	FROM tempdbf1 t,accrul a WHERE  a.accrul=t.accrul AND t.ult=''L'' AND t.sylcnt=1 AND t.accrul00=5  ;
	GROUP BY t.cacctyp,t.quantderiv,t.lult,t.lcacctyp,t.qdcacctyp,t.isomorphic,t.isosyl,t.isotonic,a.accrul0
This shows that on a long monosyllabic inflection
	all mlemmas are monosyllabic except for TOUTO from TOUTOU/OUTOS
	qdcacctyp = lcacctyp except OUTOS-TOUT
	lcacctyp+qdcacctyp OO, PP
	the length of the memma ultima does not determine the CACCTYP or QDCACCTYP.

SELECT cacctyp,quantderiv,lult,COUNT(*) FROM tempdbf1 WHERE  ult=''L'' AND lcacctyp=''O'' AND sylcnt=1 AND accrul00=5  GROUP BY cacctyp,quantderiv,lult
All lcacctyp=P monosyllabic have quantitative cacctyp=P
Long monosyllabic derived inflections are quantitative if they are oxytone but not quantitative if they are perispomenon
	because more derived long monosyllables are oxytone than perispomenon because they are declensional.
This leaves the universal definition of quantitative as 
In contrast finite and infinite verbs default to perispomenon as the default but participial lemmas are oxytone unless contract.
SELECT class,cacctyp,COUNT(*) FROM tempdbf1 WHERE (class$''fn'' OR class=''p'' AND ptclemml=''L'') AND sylcnt=1 AND ult=''L'' GROUP BY class,cacctyp

SELECT accrul00,lcacctyp,cacctyp,qdcacctyp,quantderiv,retent,lsylcnt,reces,ult,COUNT(*),MIN(mword+mlemma) FROM tempdbf1 WHERE sylcnt=1 AND ult=''L'' GROUP BY accrul00,lcacctyp,cacctyp,qdcacctyp,quantderiv,retent,lsylcnt,reces,ult
This shows that the only lcacctyp=P'' that becomes monosyllabic with long ultima stays cacctyp=P and is quantitative


Even though qdaccrul=12 with CACCTYP=P (PERISPOMENON) TOUT from TOUTOU or from OUTOS or from TOUTON is in the quantitatively derived rules qaccrul.dbf
it is NOT a quantitative rule at all because long monosyllabic quantitative derived declensional inflections are all OXYTONE so qdcacctyp=O for TOUT

SELECT * FROM tempdbf1 WHERE accrul00=5 AND sylcnt=1 AND lcacctyp=''O'' AND qdcacctyp<>''O''
*0 
Elided is neither extended nor isosyllabic, and it derives from its standard form (for the parsing), not from the lemma TOU~TOS or its MLEMMA TOU/TOU , as usual for derived.
The rule here is that the elided form retains the accent (not the accent type) of the standard form (not of the lemma)
	which is always accentless for the other lemmas like TO, except for TOUT from standard form properispomenon TOUTO.
Since the circumflex is retained on the initial syllable (now long monosyllable) it changes from the proparoxytone standard,
	not from the paroxytone genitive mlemma TOUTOU, and so must become perispomenon.
This definition of the quantitative accent type of TOUT is somewhat arbitrary (I originally made it oxytone) since there is no pattern since there is only one accented elided inflection.
An examination of the monosyllabic long inflections is not conclusive to determine the usual accent type since they are either perispomenon or oxytone depending on case, class, declension and lemma accent type.
It was not seen clearly what the quantitative accent type should be since the usual comparison with the lemma was cut adrift anyway.
The the perispomenon accent type was preferred because the accent is preserved on the lemma and standard form accent syllable 
	(and the accent type on precisely the long ultima is ambiguous)
	so the quantitative accent might as well be the preserved accent on the lemma syllable,
	even though the accent type is not preserved
	but the accent type of most other quantitative non-isosyllabic inflections is not preserved anyway.
One advantage of the quantitative over the non-quantitative nom-acc section is that it does not place the exception in the nom-acc section arbitrarily,
	the way CEROUBIN is so placed.
Conceivably CEROUBIN could be considered a new quantitative plural Hebrew accent rule
	but this muddies the distinction of the oxytone a little. ');

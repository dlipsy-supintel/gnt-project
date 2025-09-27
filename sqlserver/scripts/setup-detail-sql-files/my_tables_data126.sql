INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'O   ', N'masculine article(for noun/generic autos', N'M', NULL, 1009, 37, N'O                   5     ', 1);

INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'J   ', N'feminine article (for noun)             ', N'F', NULL, 1203, 44, N'J                   5     ', 2);

INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'TO  ', N'neuter article (for noun)               ', N'N', NULL, 508, 18, N'TO                  2B    ', 3);

INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'OI  ', N'masculine plural article (for noun)     ', N'M', NULL, 6, 0, N'OI                  5     ', 4);

INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'AI  ', N'feminine plural article (for noun)      ', N'F', NULL, 6, 0, N'AI                  5     ', 5);

INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'TA  ', N'neuter plural article (for noun)        ', N'N', NULL, 10, 0, N'TA                  2B    ', 6);

INSERT INTO [lexart] ([LEXART], [LADESCR], [GEND], [COMMENT], [CNT], [PCT], [MWORD], [ROWORD]) VALUES (N'2   ', N'second verb lexeme with same lemma      ', N' ', N'15Sep14 mart=lexart=ssart=2 is coded in all inflections and all compounds of 3 semantic simplexes (sslemma-ssart: EIMI                3B, JLOW, ERGEW) that have a similar simplex (not the same sslemma: EIMI                1D, ALISKW, ARGEW) that compounds to form the same principal part mlexeme (APEIMI 1, SUNEIMI 1, JLWSA 3, JRGJSA 3). This mart=2 allows ppmlexeme.dbf to have UK=ppmlemma+mart.

**********
Why are mart=lexart=ssart=2 used with three verbal ssmpl.sslemma and their mslexeme.mslemma,lexeme.lemma,mlexeme.mlemma when verbs do not have articles?
See lexart.comment under lexart=2.
SELECT ppmlemma,MIN(sslemma+mart),MAX(sslemma+mart),MIN(ppart),MAX(ppart) FROM parsedinfl WHERE lxclass=''V'' GROUP BY ppmlemma HAVING count(distinct sslemma)>1
The principal parts APEIMI, JLWSA, JRGJSA, SUNEIMI have two different mlemma/mslemma EIMI 1D, EIMI 3B, ALISKW, JLOW,  ARGEW, ERGEW .
mart=lexart=ssart=2 permits ppsmpl to have uk ppmlemma+mart and it allows lexemev to have uk lemma+lexart
ssmpl,msmpl,lexeme,mlexeme to have UK sslemma-ssart, mslemma-mart, lemma-lexart, mlemma-mart
**********
ssart=2 is artificially used to differentiate the two verbs with identical sslemma
[2Jun14 the statement above is simply false. lemma-sslemma is UK of lexemev.dbf
ssart=2 and lxart=2 both appear unnecessary complexitities to me.]

lemmas for APEIMI and SUNEIMI differ from eachother in lexeme.dbf (but not in lexemev.dbf)
[The statement above is simply false.
The two lexemes have identical lemmas in both files and different  sslemma in both files.
SELECT lemma,count(*),count(distinct sslemma),MIN(lexart),MAX(lexart),MIN(sslemma),MAX(sslemma) FROM lexeme GROUP BY lemma having count(*)>1]
They differ in their sslemma (which means either to go or to be).
The simplexes are differentiated by accent, but the compounds have lost their differential accents.
So, since each lexeme can have only one sslemma-ssart, and sslemma is not part of the UK for lexeme.dbf,
	the sslemma difference is transmitted artificially from sslemma=EIMI to lexart=2,
	so that each lexeme 


Six lemmas have two lexemes (lemma-lexart)
SELECT lemma,MIN(lexart+lxclass),MAX(lexart+lxclass) FROM lexeme GROUP BY lemma HAVING count(*)>1
Each of the 6 lemmas (lexeme pairs) is differentiated by article (lexart), and 3 of them are differentiated by lxclass also.
APEIMI 	2/blank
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
', 10, 0, N'                          ', 7);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'2NDNM', N'second name of a person (with report=APP)                                                           ', NULL, N' ', N'S', 9, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'2SEIF', N'to see if (a semantic use of EI)                                                                    ', N'Although semfunc=2SEIF characterizes a SUBSTANTIVAL interrogative relative clause of indirect discourse (report=''ID''), the clause neverthless simultaneously indicates purpose. Therefore it might simultaneously be considered an ADVERBIAL clause, although the FG syntax does not provide a regular structure for two functions at the same time.', N' ', N' ', 4, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ABLAT', N'ablative from/without                                                                               ', NULL, N' ', N' ', 452, 2);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ABOUT', N'about, approximately (fuzzing)                                                                      ', NULL, N' ', N'B', 23, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ADJ  ', N'predicate adjectival circumstantial participle equivalent to RC (describing the subject)            ', N'All circumstantial participles are adjectival as well as adverbial. It is the DR syntax policy to code them adverbial (circumstantial) if they are anarthrous and could function either way. However semfunc=ADJ is not arbitrary. It emphasizes the adjectival function second, especially when close to  the anarthrous reference, when the translation could easily be adjectival "who is doing this".
', N' ', N'B', 73, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ADVRS', N'contrast, adversitive, against                                                                      ', NULL, N' ', N' ', 1254, 14);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'AGNTG', N'genitive object of MESTOS or PLJRJS                                                                 ', NULL, N' ', N'S', 9, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'AGNTP', N'prepositional phrase as agent (usually but not always passive) e.g. UPO/EN                          ', NULL, N' ', N' ', 147, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ALSNT', N'not even, also not (negative class=C)                                                               ', N'4Aug17
ALSNT=not even might not be the best acronym.
Previously it was ADVRS.
However ALSNT is usually confirming.
', N' ', N'B', 21, NULL);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ALSO ', N'also                                                                                                ', NULL, N' ', N'B', 315, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ANACO', N'anacoluthon fragment                                                                                ', N'Semfunc=ANACO (anacoluthon)
The semfunc=ANACO is used programmatically to licence exceptions to normal syntactical constraints where an actual anacoluthon (break in syntactical construction) occurs that would violate normal syntactical rules if the sentence did not involve anacoluthon.
As of 7Oct17 it occurs in GA 2:6, EP 2:1, and twoce in AC27:10 (sele gnt, browse last for semfunc=''ANACO'')
The first two are are independent fragments.
Most independent fragments are discourse fragments. There are 6 kinds of independent fragmens
SELECT s.semfunc,s.semdescr,COUNT(*) FROM semfunc s,gnt a WHERE a.semfunc=s.semfunc AND a.report=''IFRAG'' GROUP BY s.semfunc,s.semdescr
ANSWR,CNFIrM,DISQ,EXCLM and even DO are essentially discourse fragments.
However, GA 2:6 and EP 2:1 are not discourse fragments. They are both independent prepositional phrases. 
They are anacoluthon, and so marked by the NU editors.

The anacoluthon in AC27:10 is quite different because it consists merely in changing finite indirect discourse with OTI into infinitive indirect discourse by changing EMELLEN/JMELLEN to MELLEIN and subject PLOUS to PLOUN. The anacoluthon is ungrammatical in two ways, but is not a broken sentences like the other anacololuthons.
First, the OTI is invalidated as a subordinator (report=IBN) and as a conjunctive marker and excepted by sqlnum=171 from the expected subordinator report.
Second, the conjunctive OU (which would normally take its negative mood from JMELLEN/EMELLEN) fails to match the actual negative mood cue verb, the infinitive MELLEIN in what would otherwise be a normal conjunctive EI MJ coordinate construction with cnstnum=10 in the cnst.prg where negative constructions are computed. Therefore, OU in AC27:10 is set aside for the special anacoluthon EI MJ (cnstnum=11) with negmorul=O instead of normal negmorul=1 as  in cnstnum=10. (This construction would still also be in cnstnum=213, second matrix verb, because of the PERFN, but is exempted from that by the fixed negative mood in the anacoluthon construction). Clearly, cnstnum=11 is an elaborate anacoluthon exception.

On the general subject of anacolutha
Supposedly 1T 1:3 is an anacoluthon, because supposedly it intends to be a main imperative, but then switches mid-sentence to an infinitive construction. Alternatively, the infinitive may be taken as depending on "urged" and then the main verb is subordinated, and then the "sentence" becomes a fragment because it lacks the main verb, but is not a discourse response fragment, and so is counted as an anacoluthon unfinished sentence:
"As I urged you to stay in Ephasis..."
However, this is easily resolved as a non-anacoluthon by supplying the elliptical DEI to turn the infinitive into a kind of main independent imperative.
"As I urged you when I wnto into Macedonia, you should stay in Ephesus." Infinitives can be used as elliptical imparatives because they inherently express purpose (of the speaker).

Some people think that Luke 21:6 is an anacoluthon because TAUTA is not a nominative pendent resumed by a pronoun. However TAUTA may simply be taken as an accusative of general reference "concerning" (report=BACC, semfunc=''CNCRN'') and is not a real nominative pendent. The same thing is true for Romans 8:3.

Some people think that Acts 10:36 is anacoluthon because the initial TON LOGON seems to break off without completion to the English ear.
However It is the same as TO RJMA, which is the DO of the main verb. So this is simply an elaborate DO construction where TON LOGON is the DO and RJMA is an appositive. English grammarians act as editors that want to break up gangly sentences into pithy sound bytes. However, Greek writers did not feel as constrained by this urge. For them, the technically grammatical sentences were actually grammatical, not anacoluthon.

Mark 6:11 is taken as anacoluthon. However this can be classed as an adverbial relative pendant, not anacoluthon. Generally English grammarians and translators of the GNT are apt to classify any pendant construction as anacoluthon. However, this is illegimate. It is illegitimate because they do not classify all pendant constructions as alacoluton and commit the basic dishonesty of most modern/postmodern grammarians of failing to supply definitions with operational tests of which cases fit the term and which do not. They need to grow up and submit to the Christian concept of testing and submitting to honest defined judgments. The Greek word for judgment is CRISIS or CRITERION. Moderns who lack definitional criteria have a moral crisis.

1 Corinthians 7:13 is taken as an anacoluthon: "and a woman, if any has an unbelieving husband and she wants to stay with him, she doesn''t need to divorce him". However, this is a nominative pendant.

****NU designation of anacoluthon (see article GC MVP anacoluthon on MAC)
SELECT senp,MIN(bkchapvers),MAX(bkchapvers),max(periodcmpl),COUNT(*) FROM gnt WHERE word=''-'' GROUP BY senp
', N' ', N' ', 4, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ANSWR', N'answer, justification for fragment: or APOKRIQEIS but not prior.                                    ', N'The special feature of APOKRIQEIS is that it violates the norm that the aorist participle occurs prior to the time of its head verb.', N' ', N' ', 35, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'APP  ', N'appositive genitive                                                                                 ', NULL, N' ', N'S', 57, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'AS   ', N'as                                                                                                  ', NULL, N' ', N'B', 98, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ASIF ', N'as if                                                                                               ', NULL, N' ', N'B', 51, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'ATTRB', N'attributive genitive (Hebrew genitive), tells what kind                                             ', NULL, N' ', N'S', 241, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'BCOME', N'EIS with EINAI meaning become                                                                       ', NULL, N' ', N'B', 19, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'BHALF', N'on behalf of, for (a kind of prepositional IO)                                                      ', NULL, N' ', N' ', 93, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'BLONG', N'BEI MIR cest a moi? like IO with estin on preposition                                               ', NULL, N' ', N' ', 75, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CALL ', N'the head of WS is like the object complement of KALEW                                               ', NULL, N' ', N'B', 2, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CAUSL', N'causal                                                                                              ', NULL, N' ', N' ', 470, 2);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CCOOR', N'conceptionally coordinate (technically adverbial) for elliptical coordination                       ', NULL, N' ', N' ', 1, NULL);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CMPLZ', N'complementizer                                                                                      ', N'see sqlnum=1884
Here are the comments from syntxsql.comment under sqlnum=1884

This error indicates that the coder has coded semfunc=CMPLZ (complementizer) on something that either 
	is not a subordinator (report=SCONJ)
	or the head is not substantival (a.dfunc=S),
	contrary to the definition of a complementizer.
By definition, a complementizer is a any subordinator of a substantival clause (b.report=SCONJ and a.hdptr=S),
	however, CMPLZ is a semantic label for only a majority subset of complementizers, which has no single attribute identifier.

Some subordinators of substantival clauses have other semfunc depending on the subordinator lexeme,
	however CMPLZ is the default and the most frequent semfunc for report=SCLAU (see repsemfunc).
Note that interrogative subordinators (report=QCONJ) are never called complementizers.
', N' ', N'C', 275, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CMPR ', N'comparative                                                                                         ', N'14Oct24 differentiation between semfunc=CMPR and THAN
SELECT acfpair,report,class,semfunc,COUNT(*),COUNT(distinct lemma),MIN(lemma),MAX(lemma) ;
	FROM gnt where semfunc=''THAN'' OR semfunc=''CMPR'' GROUP BY class,acfpair,report,class,semfunc
*17
It is clear that the intent is for class=C/P (comparator) J/PARA/UPER and class=BJNOo use CMPR.

SELECT syntxsql
BROWSE LAST FOR ''CMPR''$wholesql
BROWSE LAST FOR ''CMPR''$wholesql OR ''THAN''$wholesql
*12 constraints on these 2 semfunc but some of them are for the report=THANC/THANP
SELECT g.acfpair,g.report,g.class,g.semfunc,COUNT(*),COUNT(distinct g.lemma),MIN(g.lemma),MAX(g.lemma),l.cmpr,min(gntnum),max(gntnum) ;
	FROM gnt g INNER JOIN lexeme l ON l.lemma=g.lemma ;
	where g.semfunc=''THAN'' OR g.semfunc=''CMPR'' OR g.report=''THAN''  or report=''GCMP'' GROUP BY g.class,g.report,g.acfpair,g.semfunc,l.cmpr;
	into cursor tempcmpr
*35

class	report
N/O/o/J	DATJJ		(29)', N' ', N' ', 42, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CNCRN', N'concerning (like a PP) general reference                                                            ', NULL, N' ', N'B', 41, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CNFRM', N'yes/no confirmation                                                                                 ', N'For the confirming particle amen or yes.
', N' ', N' ', 30, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CNTNT', N'content                                                                                             ', NULL, N' ', N'S', 6, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'COMMN', N'common                                                                                              ', NULL, N' ', N' ', 6, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'COND ', N'conditional                                                                                         ', NULL, N' ', N' ', 407, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'CUMUL', N'main or regular coordinating conjunction                                                            ', NULL, N' ', N' ', 2764, 11);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'DATOB', N'this IO appears more like a dative object                                                           ', NULL, N' ', N' ', 42, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'DISJ ', N'disjunctive                                                                                         ', NULL, N' ', N' ', 223, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'DISQ ', N'discourse elliptical fragmentary question                                                           ', NULL, N' ', N' ', 8, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'DO   ', N'like a direct object (of a dative object verb)                                                      ', NULL, N' ', N' ', 11, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'DSTRB', N'distributive                                                                                        ', NULL, N' ', N' ', 6, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EMPH ', N'emphatic, emphasis                                                                                  ', NULL, N' ', N'B', 104, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EPEX ', N'epexegetical                                                                                        ', NULL, N' ', N'B', 13, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EPITH', N'epithet                                                                                             ', NULL, N' ', N' ', 188, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EVEN ', N'even                                                                                                ', NULL, N' ', N'B', 19, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EXCHG', N'exchange (instead)                                                                                  ', NULL, N' ', N'B', 5, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EXCLM', N'exclamation                                                                                         ', NULL, N' ', N' ', 1, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EXCPT', N'except, The conditional clause EI MJ (like UNLES) cannot be handled as a negative elliptical conjunc', NULL, N' ', N'B', 27, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'EXTNT', N'extent                                                                                              ', NULL, N' ', N' ', 186, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'FIG  ', N'figuratively                                                                                        ', N'This semantic function "figuratively" is used first in HB 7: 9 with the figurative report  NBVF which is additionally modified by WS to distance the infinitive from the subject and instead refer to the writer''s perspective.
', N' ', N'B', 1, NULL);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'GENER', N'generalization                                                                                      ', NULL, N' ', N' ', 3, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'GO   ', N'genitive object                                                                                     ', NULL, N' ', N' ', 27, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'IMPER', N'subjunctive with INT (report-report2=CONJ2-IMPER) has main imperative meaning                       ', NULL, N' ', N' ', 19, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'INFER', N'inference                                                                                           ', N'INFER is like COND, CAUSL, SINCE.
It is only used with report=''MCONJ''. (and once with report=CMB)
No other causal semfunc is used with MCONJ.
', N' ', N' ', 1653, 7);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'INFIN', N'INA with subjunctive functions as an infinitive                                                     ', NULL, N' ', N' ', 7, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'INHAB', N'inhabitants of a city or country                                                                    ', NULL, N' ', N'S', 11, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'INSTR', N'instrumental                                                                                        ', NULL, N' ', N'B', 12, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'INTRG', N'interrogative                                                                                       ', NULL, N' ', N'B', 8, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'IO   ', N'preposition EIS/PROS(or accusative EPI)  functioning as indirect object                             ', NULL, N' ', N' ', 1213, 5);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'IW   ', N'W as interjection before vocative                                                                   ', NULL, N'S', N'B', 8, NULL);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'JHDWD', N'the genitive functions as the head component.head functions as adjective                            ', NULL, N' ', N'S', 79, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'LEST ', N'lest (subordinator = so that not)                                                                   ', NULL, N' ', N'C', 17, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'LIKE ', N'like                                                                                                ', NULL, N' ', N' ', 79, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'LOC  ', N'locative                                                                                            ', NULL, N' ', N' ', 1352, 5);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'MAIN ', N'main clause                                                                                         ', NULL, N' ', N'B', 4, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'MANNR', N'manner                                                                                              ', NULL, N' ', N' ', 814, 3);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'MATRL', N'the material from which the head is made                                                            ', NULL, N' ', N'S', 27, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'MDEST', N'destination of a verb of motion                                                                     ', NULL, N' ', N' ', 232, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'MEANS', N'means/instrument                                                                                    ', NULL, N' ', N' ', 359, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'META ', N'a methphorical variant (non restrictive)                                                            ', NULL, N' ', N' ', 33, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'NAME ', N'name                                                                                                ', NULL, N' ', N' ', 4, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'NEG  ', N'negative                                                                                            ', NULL, N' ', N'B', 934, 4);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'NONR ', N'nonrestrictive                                                                                      ', NULL, N' ', N' ', 53, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'OATH ', N'by with oath                                                                                        ', NULL, N' ', N'B', 8, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'OBJ  ', N'objective genitive of a verbal noun                                                                 ', N'semfunc=OBJ is protected and restricted by sqlnum=1680

This error indicates that someone accidentally extended semfunc=OBJ to some other category besides the only two (very different) legitimate uses:
	1 objective genitives, which are not complements of verbs (grel=GEN semfunc=OBJ)
	2 prepositional complementary adjuncts 
Particularly semfunc=OBJ may never be used on declensional dependents of verbs.
There is a definite set of complementary adjuncts under grel=BSUBS.
SELECT dfunc,acfpair,grel,report,semfunc,count(*) FROM gnt WHERE gntnum in (sele gntnum FROM complementary WHERE complemtyp=''C'') GROUP BY dfunc,acfpair,grel,report,semfunc
However these declensional complementary adjuncts all have semfunc specifying the exact kind of complement, not the generic semfunc=OBJ.



the adverbial repsemfunc to include some class other than prepositions in repsemfunc=OBJ.
This is a misuse of semfunc=OBJ which is only for genitives and as a identifier of mediated complementary adjunct
 (report=''B,BPIO,JPREP,JPRPA).
', N' ', N' ', 370, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'OBJ2 ', N'objective genitive of a verbal noun (conceptual but verb not cognate of verbal noun)                ', NULL, N' ', N'S', 2, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'OC   ', N'object complement                                                                                   ', NULL, N' ', N'B', 15, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'OP   ', N'object of preposition-like adjective/adverb                                                         ', N'semfunc=OP only goes on reports GENB (for hclass=B) and report=GENJ/GENJP/DATJJ for hclass=J. All of these four reports have external hfunc=P. They behave like prepositions. Therefore their dependent is called the OP in its semantic funciton.
This semfunc=OP is mentioned in passing in sqlnum=221

', N'S', N'S', 45, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'OPC  ', N'genitive OP of the noun CARIN acting as a preposition                                               ', N'semfumc=OPC only goes on report=GEN with the accusative (adverbial) noun CARIN where it essentially converts the noun CARIN to a kind of preposition,
even though CARIN does not have internal head component function=P (because that is reserved for prepositions, adjectives and adverbs).
SELECT grel,report,hfunc,hclass,semfunc,count(*) FROM gnt where semfunc=''OP'' GROUP BY grel,report,hfunc,hclass,semfunc
', N'S', N'S', 3, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'PARTV', N'partitive (may be reference to substantival preposition EX)                                         ', N'substantival PP are usually articular
but partitive (semfunc=PARTV'' is one of the exceptions in sqlnum=268

SELECT acfpair,grel,report,count(*) FROM gnt WHERE semfunc=''PARTV'' GROUP BY acfpair,grel,report

Partitive genitive (semfunc=PARTV) is usually placed on acfpair=Zs-grel=GEN, or on report=JGEN with acfpair=Js.
It can also be placed on prepositions EK or EN or APO if it is partitive (with report=JPREP and acfpair=Js or report=''B'' and acfpair=BV or report=DO/SUBJ and acfpair=''SV'')

for related construction, see report=PRTVG', N'S', N' ', 190, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'POSS ', N'possessive genitive                                                                                 ', N'Possessive and subjective are the most common semantic functions of the genitive relation, which in turn is the most common substantival modifier of a substantival.
Normally these differ in the head. If it is a verbal noun (abstract), the genitive may be subjective, but if it is a material thing, the genitive will usually be possessive.
However some genitives are ambiguous between subjective and objective, like the love of God. Sometimes the phrase may refer to one and othertimes it may refer to the other and at other times it may refer to either one. If it is the either case, the semfunc can be POSS even though the head is not a thing. This is not poor exegesis, allowing two meanings. It is good translation, reflecting the full range of original meaning in the translation, if it is there in the original.
', N' ', N' ', 3276, 13);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'PRICE', N'price                                                                                               ', N'the genitive of price is exept from the prohibitions against two uncoordinated genitives per substantival head in sqlnum=173
', N'S', N' ', 4, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'PURP ', N'purpose                                                                                             ', NULL, N' ', N' ', 774, 3);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'QUOT ', N'discourse control circumstantial participle                                                         ', NULL, N' ', N'B', 56, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'RDUND', N'redundant MJ of fear or rejection                                                                   ', N'"redundant" MJ of fear which is used in Greek but not translated in English.
used for cnstnum=76 by cnst.prg
', N'S', N' ', 12, NULL);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'REASN', N'reason (an indefinite cross between causal and purpose)                                             ', N'�(���5Y�.>l8�& �t��u�w4�which was introduced then. On that date semfunc=ARGUM was normal$Coding policy: semfunc=SOTHN is only used with lemma=KAI and report=ALSEV. It is used if and only if an adverbial (non conjunctive) KAI precedes a finite verb (as its matrix verb) following an (adverbial) subordinate clause (like a protasis). Its enforcing constraints are sqlnum=744 and 745.ZCoding policy: semfunc=SOTHN is only used with lemma=KAI and grel=ALSEV (SELECT lemma,grel,count(*) FROM gnt WHERE semfunc=''SOTHN'' GROUP BY lemma,grel). It is used if and only if an adverbial (non conjunctive) KAI precedes a finite main verb (as its matrix verb) following an (adverbial) subordinate clause (like a protasis). Its enforcing constraints are sqlnum=744 and 745. The question for the interpreter is: how do you know that KAI is adverbial not conjunctive when it does not obviously mean EVEN or ALSO?  To put it another way, How do you know that the following clause is not just being coordinated with the preceding subordinate clause and hence is itself subordinate. It is an interpretation question (and a diagramming question and question of correct grammatical relation). It is a question about the objective triggers to determine the adverbial/conjunctive function of KAI. (KAI is the second most frequent word in the NT and the syntax dilemma occurs many times). Generally the syntactical answer seems to be a combination of fallthrough logic and semantics. If the coordination would leave the subordinate clause without a main clause, then the apparent coordinated subordinate clause must be considered main and the KAI must be considered adverbial. Sometimes the sense of the words also helps make this required diagramming decision necessary also.
vINFER is like COND, CAUSL, SINCE.
It is only used with report=''MCONJ''.
No other causal semfunc is used with MCONJ.
�INFER is like COND, CAUSL, SINCE.
It is only used with report=''MCONJ''. (and once with report=CMB)
No other causal semfunc is used with MCONJ.
be considered main and the KAI must be considered adverbial. Sometimes the sense of the words also helps make this required diagramming decision necessary also.
vINFER is like COND, CAUSL, SINCE.
It is only used with report=''MCONJ''.
No other causal semfunc is used with MCONJ.
�INFER is like COND, CAUSL, SINCE.
It is only used with ', N' ', N'B', 134, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'REL  ', N'relationship                                                                                        ', NULL, N' ', N' ', 28, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'RELAT', N'relational genitive (e.g. son of)                                                                   ', NULL, N' ', N'S', 112, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'REP  ', N'repetition to attach more modifiers                                                                 ', N'style: three kinds of lemma repetition: dependent, sibling, adjacent.

semfunc=REP when the appositive lemma is the same as the head lemma (usually) (dependent repetition)
However, there are actually 5 different report-semfunc combinations for this sort of literary repetition of lemmas. 
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''AP'' AND a.lemma=b.lemma;
	INTO CURSOR app_same_lemma
SELECT b.report,b.grel,b.semfunc,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''AP'' AND a.lemma=b.lemma;
	GROUP BY b.report,b.grel,b.semfunc INTO CURSOR app_same_lemma
SELECT b.report,b.grel,b.semfunc,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lemma=b.lemma;
	GROUP BY b.report,b.grel,b.semfunc INTO CURSOR same_dep_lemma

*however REP might accidentally also be used for sibling repetition):
SELECT hdptr,lemma,COUNT(*),MAX(bkchapvers),MIN(dfunc+report+semfunc),MAX(dfunc+report+semfunc),MAX(kaigrp),MIN(kaigrp),MAX(phras2) FROM gnt WHERE hdptr>0 GROUP BY hdptr,lemma HAVING COUNT(*)>1
BROWSE LAST FOR max_exp_6=''SAP''

*and here is adjacent repetition
SELECT a.case,a.* FROM gnt a,gnt b WHERE a.gntnum+1=b.gntnum AND a.word=b.word AND a.pars7=b.pars7 INTO CURSOR adjacent_repetition

', N' ', N' ', 15, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'RSPCT', N'respect                                                                                             ', NULL, N' ', N'B', 25, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'RSULT', N'result                                                                                              ', NULL, N' ', N' ', 107, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SAPP ', N'like JHDWD in that gen functions as the real head, but the syntact hdwd is not adjectival           ', N'The code name SAPP means that this genitive modifier is somewhat like semfunc=APP in that the genitive could stand in place of the head, but it does not have any appositive relation between the head and genitive.
It is possible that some JHDWD should be changed to SAPP.
', N' ', N'S', 24, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SINCE', N'since with EI  rhetorical construction (protasis is assumed. apodosis becomes like an imperative.)  ', NULL, N' ', N' ', 74, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SMTLK', N'something like (fuzzing)                                                                            ', NULL, N' ', N'B', 11, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SOTHN', N'so then                                                                                             ', N'Coding policy: semfunc=SOTHN is only used with lemma=KAI and grel=ALSEV (SELECT lemma,grel,count(*) FROM gnt WHERE semfunc=''SOTHN'' GROUP BY lemma,grel). It is used if and only if an adverbial (non conjunctive) KAI precedes a finite main verb (as its matrix verb) following an (adverbial) subordinate clause (like a protasis). Its enforcing constraints are sqlnum=744 and 745. The question for the interpreter is: how do you know that KAI is adverbial not conjunctive when it does not obviously mean EVEN or ALSO?  To put it another way, How do you know that the following clause is not just being coordinated with the preceding subordinate clause and hence is itself subordinate. It is an interpretation question (and a diagramming question and question of correct grammatical relation). It is a question about the objective triggers to determine the adverbial/conjunctive function of KAI. (KAI is the second most frequent word in the NT and the syntax dilemma occurs many times). Generally the syntactical answer seems to be a combination of fallthrough logic and semantics. If the coordination would leave the subordinate clause without a main clause, then the apparent coordinated subordinate clause must be considered main and the KAI must be considered adverbial. Sometimes the sense of the words also helps make this required diagramming decision necessary also.
', N' ', N'B', 19, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SPEC ', N'specifically                                                                                        ', NULL, N' ', N' ', 317, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SUBJ ', N'subjective genitive of a verbal noun (turn the verbal noun into a verb)                             ', NULL, N' ', N'S', 398, 2);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'SUBJP', N'subjective=agent genitive of a verbal noun (turn the verbal noun into a verb) passive construction  ', NULL, N' ', N'S', 5, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'TEMP ', N'temporal (when with EI/EAN. the protasis is assumed, not in doubt, but the time is future)          ', NULL, N' ', N' ', 1671, 7);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'THAN ', N'than (comparative) (more than, but o/w explicit comparative)                                        ', N'see CMPR for class distinction between CMPR and THAN', N' ', N' ', 26, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'THOUG', N'although (adversative) with EI/EAN KAI. the protasis is assumed to be true, concessive              ', NULL, N' ', N' ', 28, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'TOPIC', N'topic, concerning, general reference, about                                                         ', NULL, N' ', N' ', 137, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'UNLES', N'unless with EI/EAN. EAN-MJ or EI MJ                                                                 ', N'UNLES is posted in the semfunc of EI (if followed by MJ) and the funite verb (claustyp=SCLAU) both whenever the SCONJ with lemma=EI is the subordinator of the protasis with report=PROTA/PROTS.
Ordinarily EI with PROTA/PROTS is not semfunc=UNLES, (if it is not followed by MJ).
Ordinarily EI followed by MJ has semfunc=EXCPT (especially if EI does not have SCONJ).


select gnt
brow last for semfunc=''UNLES''

*constraint 1: must be UNLES
SELECT a.report,a.semfunc,b.report,b.semfunc,c.class,c.lemma,c.claustyp FROM gnt a,gnt b,gnt c  WHERE  LEFT (a.lemma,3)$'' EI ,EAN''  AND a.gntnum+1=b.gntnum AND b.lemma=''MJ''  AND a.report>'' '' AND c.gntnum=b.hdptr AND c.claustyp=''SCLAU'' AND a.report=''SCONJ'' AND (a.semfunc<>''UNLES'' or c.semfunc<>''UNLES'')

*constraint 2: SCONJ must have lemma=EI/EAN and be followed by MJ
SELECT * from gnt WHERE report=''SCONJ'' AND semfunc=''UNLES'' AND (not LEFT (lemma,3)$'' EI ,EAN'' OR NOT gntnum+1 in (sele gntnum FROM gnt WHERE lemma=''MJ''))

*the sequence EI/EAN MJxx has three sets of semfunc-semfunc codings: EXCPT-NEG, UNLES-NEG, INTRG-NEG
SELECT a.lemma,a.report,a.semfunc,b.lemma,b.report,b.semfunc,count(*) FROM gnt a,gnt b  WHERE a.report<>''EVER'' AND LEFT (a.lemma,3)$'' EI ,EAN'' AND a.gntnum+1=b.gntnum AND b.lemma=''MJ''  AND a.report>'' '' GROUP BY a.lemma,a.report,a.semfunc,b.report,b.semfunc,b.lemma
', N' ', N' ', 24, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WC   ', N'WS complement                                                                                       ', NULL, N' ', N'B', 7, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WDO  ', N'PP "with" extending the direct object                                                               ', NULL, N' ', N'B', 4, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WHOEV', N'whoever with EI TIS. the protasis is like RPEND                                                     ', NULL, N' ', N' ', 27, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WHOLE', N'the head is part of the whole genitive, not partitive.                                              ', NULL, N' ', N'S', 25, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WHTEV', N'whatever with EI TIS. the protasis is like RPEND                                                    ', NULL, N' ', N' ', 15, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WHTHR', N'whether (a interrogative semantic use of EI)                                                        ', N'This semfunc=WHTHR is only used for the conjunction EI with report=QCONJ', N'S', N'C', 9, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WIO  ', N'PP "with" extending the indirect direct object                                                      ', NULL, N' ', N' ', 3, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WISH ', N'wish                                                                                                ', NULL, N' ', N'B', 3, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WITH ', N'with, associative reference                                                                         ', NULL, N' ', N' ', 136, 1);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WITNS', N'witness, especially by the word of the Lord through the prophets or the apostles                    ', N'Semfunc=WITNS (witness) is primarily used for a parenthetical clause starting with WS or KAQWS (as it is written).
The parenthetical clause is simultaneously subordinate and seems to control the content of the discourse.

', N' ', N' ', 23, 0);

INSERT INTO [semfunc] ([SEMFUNC], [SEMDESCR], [COMMENT], [SPECIALUSE], [DFUNC], [CNT], [PCT]) VALUES (N'WSUBJ', N'PP "with" extending the subject                                                                     ', NULL, N' ', N'B', 21, 0);

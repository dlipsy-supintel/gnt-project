INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'sprattled attributive phrases(on both sides of the internally substantival head)', N'SELECT a.bk,b.* from gnt a,gnt b,gnt x,hierpair h WHERE a.gntnum=b.hdptr AND b.fpair=''Js'' AND a.gntnum2<b.gntnum2;
	AND x.gntnum=h.subgntnum AND b.gntnum=h.gntnum AND x.gntnum2<a.gntnum2 ;
UNION SELECT a.bk,b.* from gnt a,gnt b,gnt x,hierpair h WHERE a.gntnum=b.hdptr AND b.fpair=''Js'' AND a.gntnum2>b.gntnum2;
	AND x.gntnum=h.subgntnum AND b.gntnum=h.gntnum AND x.gntnum2>a.gntnum2', 1);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'KATA/ANA report=BKAQN and OPN nominative complement distributive                ', N'a subset of the distributive constructions (complete for the NT Sep 2011 first ebook construction project)', 2);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'articular substantival syntagma with gap betw article and head (odd gap)        ', N'SELECT a.word,b.word,b.class,c.* from gnt a,gnt b, gnt c,hierpair h WHERE a.hdptr=c.gntnum AND c.gntnum=h.subgntnum AND b.gntnum=h.gntnum;
	AND a.class=''A'' AND a.dfunc=''J'' ;
	AND a.gntnum2<b.gntnum2 AND b.gntnum2<c.gntnum2
This sql searches for all articular subordinates (however remote, whether substantival or adverbial or adjectival) of a direct superior
	where the direct superior intervenes between the article and its head for the NU period in 1P 2:7.
	It is intentionally general to cast a wide net for some precedent.
	
This construction search produces three hits--all DO, all legitimate.

see sqlnum=995 for a better sql (at bottom of comment)

The instigation of this idea was my initial mistake (I though OI was an article, but it was a relative pronoun).
It was instigated by the NU period inside 1P 2:8.
To accept the period there would require that we believe that the matrix verb of the subject can come immediately after the article.
I do not believe it and agree with all the translators and believe that NU made a horrible syntax mistake.
So if the articular DO can be split by the matrix verb, why can''t the subject? Is it not a precedent that legitimizes the NU construction?
No, that is not the point. All three instances of the DO have the first position attributive (preposition, pronoun, participle)
So they can be legitimized naturally be coding them, not as split articular substantivals, but as substantivized head followed by a kind of anarthrous predicate appositive.
It seems like a stretch, of course. But such a construction was probablly actually in mind when written.
However, none of the three lets the bare article precede the matrix verb.
It is this bare article that is the object of disbelief in 1P 2:8.
', 3);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'two conjuncts with the same source Granville Sharp rule                         ', N'SELECT kaigrp FROM gnt WHERE kaigrp>0 AND osrcptr>0 GROUP BY kaigrp HAVING count(distinct osrcptr)=1

This does not work currently because of the way ADELFOUS are coded, but could be made to work', 4);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'imperative-future-conjunction=conditional                                       ', N'SELECT b.word,a.* from gnt a,gnt b WHERE a.report=''IMCLA'' AND b.report=''IMCLA'' and a.kaigrp>0 and a.kaigrp=b.kaigrp and a.gntnum2<b.gntnum2;
	and a.mood=''M'' and b.tens=''F''
	
Also MT 6:33
', 5);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'detached attributives                                                           ', N'SELECT a.* from gnt a,strucbloc s WHERE a.gntnum=s.subgntnum AND a.class=''J'' AND a.report=''J '' AND a.hdptr=s.gntnum AND s.regtyp=''d''  INTO CURSOR temp1
see codepolproc.dbf under BJNUM (7.5) for example CALEPOI SFODRA
', 6);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'proleptic component of prepositional syntagma (component of object precedes prep', N'SELECT c.word,a.word,b.word,c.gntnum2,a.gntnum2,b.gntnum2,a.grel,b.grel,c.report,c.grel,c.semfunc,c.bkchapvers FROM gnt a,gnt b,gnt c WHERE c.hdptr=b.gntnum AND b.hdptr=a.gntnum;
	AND c.gntnum2<a.gntnum2 and a.gntnum2<b.gntnum2;
	AND b.hfunc=''P'' AND c.dfunc<>''C'' into cursor prolep1
SELECT c.word,a.word,b.word,c.gntnum2,a.gntnum,a.grel,b.grel,c.report,c.grel,c.semfunc,c.bkchapvers FROM gnt a,gnt b,gnt c WHERE c.hdptr=b.gntnum AND b.hdptr=a.gntnum;
	AND c.gntnum2<a.gntnum2 and a.gntnum2<b.gntnum2;
	AND b.hfunc=''P'' AND c.dfunc<>''C'' into cursor prolep1

*8Aug13 to replace nonnormalized semfunc=PROLP (not dependent on report) in the scope project.
These are largely nominative pendents and genitives before the preposition (marker=head), but may include attributives

*SELECT a.word,b.word,c.word,a.gntnum2,b.gntnum2,c.gntnum2,a.grel,b.grel,c.grel FROM gnt a,gnt b,gnt c WHERE c.hdptr=b.gntnum AND b.hdptr=a.gntnum;
	AND c.gntnum2<a.gntnum2 and a.gntnum2<b.gntnum2;
	AND b.hfunc=''P'' AND c.grel<>''NPEND'' AND c.dfunc<>''C''
', 7);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'proleptic substantival component before the marker of a matrix                  ', N'sele a.grel,b.word,b.acfpair,b.grel,a.gntnum,b.gntnum,c.gntnum,a.semfunc,b.semfunc,c.semfunc,a.periodcmpl from gnt a,gnt b,gnt c,lexeme l where b.lemma=l.lemma and l.marker=''M''  and l.postpos<>''P'' and a.hdptr=c.gntnum and b.hdptr=c.gntnum and a.gntnum2<b.gntnum2 and a.dfunc=''S'' and (b.dfunc$''CJ'' or b.dfunc=''B'' and b.interrog=''I'' or b.dfunc=''S'' and b.rptr>0 or b.report=''BIMPR'') and b.grel<>''BOTH '' and b.phras2<>''RESUM'' and b.negmo='' '' and a.grel<>''VOC'' into cursor prolep2
sele a.grel,b.word,b.acfpair,b.grel,a.gntnum,a.semfunc,b.semfunc,c.semfunc,a.periodcmpl from gnt a,gnt b,gnt c,lexeme l where b.lemma=l.lemma and l.marker=''M''  and l.postpos<>''P'' and a.hdptr=c.gntnum and b.hdptr=c.gntnum and a.gntnum2<b.gntnum2 and a.dfunc=''S'' and (b.dfunc$''CJ'' or b.dfunc=''B'' and b.interrog=''I'' or b.dfunc=''S'' and b.rptr>0 or b.report=''BIMPR'') and b.grel<>''BOTH '' and b.phras2<>''RESUM'' and b.negmo='' '' and a.grel<>''VOC'' into cursor prolep2



*sele b.word,a.dfunc,b.dfunc,a.grel,b.grel,a.gntnum,b.gntnum,c.gntnum,a.semfunc,b.semfunc,c.semfunc,a.periodcmpl from gnt a,gnt b,gnt c,lexeme l where b.lemma=l.lemma and l.marker=''M''  and l.postpos<>''P'' and a.hdptr=c.gntnum and b.hdptr=c.gntnum and a.gntnum2<b.gntnum2 and a.dfunc=''S'' and not a.grel$''NPEND,GEN  '' and (b.dfunc$''CJ'' or b.dfunc=''B'' and b.interrog=''I'' or b.dfunc=''S'' and b.rptr>0) and b.grel<>''BOTH '' and b.phras2<>''RESUM'' and b.negmo='' '' and a.grel<>''VOC'' into cursor prolep4

*Also as a third meaning of proleptic, most DOSID/DOAID precede their IO and in a sense are proleptic (and were sometimes marked semfunc=PROLP)
*Also grel=NPEND often precedes a subordinator marker, and grel=GEN or the predicate position attributive lexeme often precede the article marker (and BIMPR).

SELECT a.word,b.word,c.word,a.gntnum2,b.gntnum2,c.gntnum2,a.grel,b.grel,c.grel FROM gnt a,gnt b,gnt c WHERE c.hdptr=b.gntnum AND b.hdptr=a.gntnum;
	AND c.gntnum2<a.gntnum2 and a.gntnum2<b.gntnum2;
	AND b.hfunc=''P'' AND c.grel<>''NPEND'' AND c.dfunc<>''C''

SELECT a.word,b.word,c.word,a.gntnum2,b.gntnum2,c.gntnum2,a.grel,b.grel,c.grel FROM gnt a,gnt b,gnt c,lexeme l WHERE c.hdptr=b.gntnum AND b.hdptr=a.gntnum;
	AND c.gntnum2<b.gntnum2 and a.gntnum2<b.gntnum2;
	AND b.hfunc=''P'' AND c.grel<>''NPEND'' AND c.dfunc<>''C''
*8Aug13 to replace nonnormalized (not dependent on report) semfunc=PROLP in the scope project.

sele a.word,b.word from gnt a,gnt b,gnt c,lexeme l where b.lemma=l.lemma and l.marker=''M''  and a.hdptr=c.gntnum and b.hdptr=c.gntnum and a.gntnum2<b.gntnum2', 8);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'"proleptic" object of an adj or improper prepoaition                            ', N'SELECT a.lemma,a.class,a.dfunc,b.case,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND b.gntnum2<a.gntnum2 into cursor prolep3

', 9);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'proleptic predicate position attributive modifiers                              ', N'SELECT a.report,count(*) from gnt a,gnt b WHERE a.hdptr>0 AND  a.hdptr=b.hdptr AND a.dfunc=''J'' AND a.gntnum2<b.gntnum2 AND b.class=''A'' AND b.dfunc=''J'' GROUP BY a.report
SELECT a.report,a.gntnum from gnt a,gnt b WHERE a.hdptr>0 AND  a.hdptr=b.hdptr AND a.dfunc=''J'' AND a.gntnum2<b.gntnum2 AND b.class=''A'' AND b.dfunc=''J'' INTO CURSOR prolep4

*SELECT a.* from gnt a,gnt b WHERE a.hdptr>0 AND  a.hdptr=b.hdptr AND a.report$''GEN0 ,POPR0 ,GENPR,JPPO1'' AND a.gntnum2<b.gntnum2 AND b.class=''A'' AND b.dfunc=''J''
', 10);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'"proleptic" DO precedes indirect discours with same subject/object,but no marker', N'SELECT a.* from gnt a,gnt b WHERE a.report$''DOSID,DOAID'' AND b.report=''ID'' AND a.hdptr>0 AND a.hdptr=b.hdptr AND a.gntnum2<b.gntnum2 into cursor prolep5
This is not full proleptic, not marker proleptic.
Note that this net could theoretically be widened to include other DO as DO1,DOSUN or for example DO in James 4:14 which could be similarly considered proleptic, preceding indirect discourse. However such DO are semantically different from DOSID/DOAID because they are considered coordinated, even if asyndeton, because the DO and ID refer to two separate but coordinated objects of discourse, whereas ID is more of an epexegetical parter to the DOSID/DOAID rather than an asyndeton coordinate.

However, the asyndeton coordination of the ID and non-ID object of the discorse head verb could be considered a special construction in itself (not precisely proleptic) because it regularly has two features
1. it is asyndeton
2. the non-ID object precedes the ID object, just as in the DOSID/DOAID construction.
It is a construction because it is a syntax pattern. It is an asyndeton coordinated cousin of the DOSID/DOAID proleptic construction.

', 11);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'proleptic component of main or interrogative clause before interrogative marker ', N'SELECT b.phras2,l.postpos,b.interrog,a.word,a.report,a.class,a.mclauftyp,b.word,b.dfunc,b.kaigrp,c.word,b.grel,a.gntnum,a.claustyp from gnt a,gnt b,gnt c,lexeme l WHERE a.hdptr=c.gntnum AND b.hdptr=c.gntnum AND c.claustyp=''M'' AND b.lemma=l.lemma AND l.lemma=b.lemma AND l.marker=''M'' AND a.gntnum2<b.gntnum2 AND NOT b.grel$''K    ,MCONJ'' AND b.negmo='' '' AND a.dfunc=''S'' AND b.interrog=''I'' AND a.report<>''VOC'' AND b.phras2<>''FRAG'' INTO CURSOR prolep6
', 12);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'possessive KATA                                                                 ', N'SELECT b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lemma=''KATA                1D   '' AND a.report=''J'' AND b.class=''O'' AND b.case=''A''
This special possessive construction was isolated/identified 13Aug13 in the scope subproject of valid values project in order to offload the nonnormalized pressure from semfunc=POSS where dfunc=J so that semfunc could be eliminated.
', 13);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'partitive subject/object (anarthrous substantival EX/APO)                       ', N'SELECT artp,semfunc,caseder,periodcmpl,grel,* from gnt where LEFT(lemma,4)$''EK  APO '' AND dfunc=''S'' AND artp='' '' AND NOT ''FRAG''$phras2 AND caseder$''AN''
The semfunc=PARTV exists on some regular reports (that always have nonempty semfunc), but prior to 13Feb13 it also existed on some DO/SUBJ but most DO/SUBJ had no semfunc. This construction provides access to those particitve subject/DO without the semfunc.', 14);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'distributive constructions in ANA or KAQ EIS                                    ', N'SELECT b.dfunc,a.lemma,a.report,a.semfunc,b.* from gnt a,gnt b  WHERE a.gntnum2+1=b.gntnum2 AND (a.lemma=''KATA '' AND b.lemma=''EIS '');
 union SELECT b.dfunc,a.lemma,a.report,a.semfunc,b.* from gnt a,gnt b  WHERE a.gntnum2+1=b.gntnum2 AND (a.lemma=''ANA '' AND NOT LEFT(b.lemma,5)$''MESOS ,MEROS '')
This construction was sql''d 14Aug13 in the scope project in order to remove the remove semfunc=DSTRB because it was irregular, not part of repsemfunc under an always-semfunc report.
', 15);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'proleptic structure in a relative or interrogative relative clause              ', N'SELECT * from exapproved WHERE sqlnum=333
*see sqlnum=333
*sele p.verse,v.claustyp,p.gntnum,p.word,p.report,r.gntnum,r.word from gnt r,gnt a,gnt v,gnt p,hierpair h where a.gntnum=r.srcptr and r.rptr>0 and r.class=''o'' and  v.gntnum=r.rptr and v.gntnum=h.gntnum and p.gntnum=h.subgntnum and not p.class$''MP'' and not p.dfunc=''C'' and not p.report$''AC   ,JF   ,NECB ,BCC  ,'' and p.gntnum2<r.gntnum2 into cursor temp1', 16);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'noun gaps in the articular phrase                                               ', N'SELECT a.acfpair,a.grel,a.report,b.acfpair,b.grel,b.report,count(*)  from gnt a,gnt b, strucbloc c WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND c.sctrtyp=''g'' AND a.art$''A2'' AND b.class=''N'' GROUP BY a.acfpair,a.grel,a.report,b.acfpair,b.grel,b.report

SELECT b.*  from gnt a,gnt b, strucbloc c WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND c.sctrtyp=''g'' AND a.art$''A2'' AND b.class=''N'' 
*58
', 17);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'cognate accusative, genitive, dative                                            ', N'see report=CACCO comment for an SQL that detects some of these unmarked cognate accusative constructions, and also cognate dative and genitive ', 18);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'apodosis breakers                                                               ', N'7Jan20
*not done: consider the apodosis break construction (temporal, manner, inferencial) which is an adverbial adverb or conjunction in unit position 1 of a clause (considered the apodosis) after an adverbial subordinate clause or circumstantial participle (considered the protasis)
SELECT c.lemma as lemmaa,c.report as reporta,c.semfunc as semfunca,c.class as classa,b.* FROM gnt b,gnt a,gnt c WHERE a.gntnum=b.hdptr AND b.grel$''BSBRD,CIR  '' AND b.isrn<a.isrn AND a.gntnum=c.hdptr AND c.sibrn>b.sibrn AND c.unit=a.unit AND c.class$''BC'' AND c.dfunc=''B'' AND c.lemma<>''WS'' AND c.lemma<>''KAQWS '' INTO CURSOR temp1
SELECT classa,reporta,COUNT(*),MIN(lemmaa+semfunca),MAX(lemmaa+semfunca),COUNT(distinct lemmaa) FROM temp1 GROUP BY classa,reporta INTO CURSOR apodosis_break
The proposed construction has about  125 occurrences, mostly adverbs,  with limited reports
It is somewhat like strong adverbials before conjuncts. Possibly licensing, per lexeme/class but not by report.
SELECT c.lemma as lemmaa,c.report as reporta,c.semfunc as semfunca,c.class as classa,b.* FROM gnt b,gnt a,gnt c WHERE a.gntnum=b.hdptr AND b.grel$''BSBRD,CIR  '' AND b.isrn<a.isrn AND a.gntnum=c.hdptr AND c.sibrn>b.sibrn AND c.unit=a.unit AND c.class$''BC'' AND c.dfunc=''B'' AND c.lemma<>''WS'' AND c.lemma<>''KAQWS '' INTO CURSOR temp1
SELECT classa,reporta,COUNT(*),MIN(lemmaa+semfunca),MAX(lemmaa+semfunca),COUNT(distinct lemmaa) FROM temp1 GROUP BY classa,reporta INTO CURSOR apodosis_break
', 19);

INSERT INTO [cnstidea] ([DESCR], [COMMENT], [PRK1CNSTI]) VALUES (N'yes-no constructions                                                            ', N'SELECT lemma,dfunc,grel,report,semfunc,kaigrp,COUNT(*),asynd,fragment FROM gnt WHERE lemma=''NAI '' OR lemma=''OUCI '' OR report$''DD   ,PNS  '' AND negmo>'' '' GROUP BY lemma,dfunc,grel,report,semfunc,kaigrp,asynd,fragment

NAI is always the answer YES, but OUCI may by NO or a negator of a verb or conjunct,
	and OU is like OUCI but usually a negator.

The first question is: is it an adverbial negator like NEG or qneg? or does it mean NO.
If NO
The second question is: fragmentary conjunct or not? 
	If it is not, then it can be brought under a grammatical relation like T, PNS, DD, SUBJ, SUBJD
	(note that non-conjunct NAI=YES can have report=T but non-conjunct  OU/MJPOTE=NO cannot because it is still a potential negator.
	because the GNT does not have a confirming negative construction "no, I don''t" the way English does. 
	Instead it has "no but"
', 20);

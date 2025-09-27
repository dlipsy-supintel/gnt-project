INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (3, N' ', N'(lexical) licensing                                         ', 1, N'Lexical licensing refers to sets of lexemes that may serve as heads or dependents in certain syntactical constructions. Lexical licensing are requirements but generally not determinants in themselves. Both lexemes themselves and attributes of the lexicon (lexeme, lexemev, lxrepdtrm) like verbtype that may license certain grammatical relations or constructions are lexical licensing.
Lexical licensing is a synonym for lexical government, where some head (the governor) imposes a restriction or condition on some dependent component(s).
Lexical licensing of grammatical relations is a necessary condition for constructions, but determination, including lexical determination, is a sufficient condition for constructions. The program repderiv.prg complies with lexical licensing but gives the sufficient conditions to determine all grammatical relations (based primarily on aclass,bclass,a.dfunc,b.dfunc and some other inputs, but never on b.report and seldom on a.report.) Generally no one condition is sufficient, only a combination.  And the licensing is one of the conditions. So the difference between licensing and determination (necessary and sufficient) is often only the difference between few and more conditions. And the conditions are not strictly uniform from one construction to another. 
Licensing factors graduate to determinants when a set of licensing factors (requirements) combine to acquire sufficient force to determine (be a sufficient condition for) particular grammatical relations or constructions (all grammatical relations are at least simple constructions). 
The requirements of lexical licensing in the lexicon are contrasted with the requirements of grammatical relations as listed in the attributes of report.dbf or r2repord.dbf, which are mostly not lexical.

Determination (a sufficient set of conditions) of a construction (including report) generally consists enough licencing requirements (necessary conditions including lexical licensing) to determine the construction from all other constructions. It is often possible to identify several different but possibly overlapping sets of sufficient conditions.   ', N' ', NULL, NULL, N'                                                            ', 1);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (271, N'I', N'3 morphological verb classes                                ', 1, N'The three morphological classes of a verb are 1.) finite verb, 2.) infinitive, 3.) participle. The three morphological classes are combined into one lexical class for convenience of look-up in the lexicon/dictionary.
', N' ', NULL, N'2017-05-31', N'                                                            ', 2);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (320, N'I', N'active voice                                                ', 1, N'About 75% of GNT verbs occur in the active voic. Active is one of the three voices (active, middle and passive).
The middle voice is conceptually active also, even though it shares 4 of the tenses with the passive.
The voice of intransitive verbs is not semantically important.
Passive deponents are conceptually active, especially if they are transitive.
Middle deponents are conceptually active if middle, but passive if their voice is passive.
', N' ', NULL, N'2017-05-31', N'                                                            ', 3);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (421, N'I', N'adjectival                                                  ', 1, N'adjectival is one of the six functions (substantival, adjectival, adverbial, conjunctive, verbal, prepositional)
an adjectival word is attributive or a predicate adjective.
The attributive is case, number and gender concordant with its head. The most common attributive is the article.
The predicate adjective is nominative for finite verbs, accusative for infinitives, and case-concordant for participles. It is gender and number concordant with its uncoordinated subject.
Any class except nouns, personal pronouns, infinitives, conjunctions and interjections may be adjectival.', N' ', NULL, N'2017-06-08', N'                                                            ', 4);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (438, N' ', N'adjectival pronoun                                          ', 1, N'An adjectival pronoun is a generic pronoun occurrence with adjectival function.
Formerly this term was used as a synonym for generic pronoun, but that use is banned because the average generic pronoun is not adjectival.
', N' ', NULL, NULL, N'                                                            ', 5);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (409, N'I', N'adjective                                                   ', 1, N'adjective is one of the 12 lexical classes and is also one of the 6 lexical categories, which includes the lexical classes adjective, article and generic pronoun.
The default function of adjectives is adjectival.
Unlike substantives, adjectives may be used in any of the three standard functions:
				class	lexical category
substantival	37%	22%
adjectival		57%	75%
adverbial		6%		2%

Although 86% of adjectival function is filled by lemmas of adjectival lexical category, 14 percent is filled by participles, finite verbs or prepositions.

Adjectives are declensional like substantives or participles.
Unlike substantives, adjectives take three genders.
In GC morphology, adjectives never become adverbs, as they often do on Gramcord, because class is an invariant property of all lexemes in GC. 
Instead they become adverbial but remain adjectives.
This invariant lexical class property of lexemes in GC is made possible by being a functional grammar,
	in which class is lexical but function is coded per occurrence.

SELECT dfunc,COUNT(*),ROUND(COUNT(*)/29.86,0) FROM gnt WHERE class=''J'' AND periodcmpl=''P'' GROUP BY dfunc
SELECT dfunc,COUNT(*),ROUND(COUNT(*)/113.51,0) FROM gnt WHERE lxcat=''J'' AND periodcmpl=''P'' GROUP BY dfunc
', N' ', NULL, N'2017-06-07', N'                                                            ', 6);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (6, N' ', N'adjunct                                                     ', 1, N'An adjunct is an attributive or adverbial modifier or any substantivizer (attributive or substantival modifier). It is contrasted with a complement, which is more essential.
Adjunct is a synonym for modifier in GNTGC and often in grammar in general. dfunc=B or acfpair=Js/Zs.

', N's', NULL, NULL, N'modifier                                                    ', 7);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (8, N' ', N'adnominal                                                   ', 1, N'The term adnominal is sometimes used in grammar books to indicate that the head behaves like a noun is some unspecified way.
GNTGC syntax does not use the term "adnominal". The closest term to a concept like that is "substantivizer"
	which has acfpair=Js,Zs,BS mostly  attributive or substantival modifier like genitive or appositive.
', N's', NULL, NULL, N'                                                            ', 8);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (410, N'I', N'adverb                                                      ', 1, N'an adverb is one of the 12 lexical classes and is also one of the 6 lexical categories, which includes the lexical classes adverb, interjection and particle.
The default function of adverb is adverbial.

				class	lexical category
substantival	4%		3%
adjectival		2%		1%
adverbial		87%	90%
conjunctive	9%		5%

Almost half of adverbial lexemes are negatives, although negatives are particles. 
The separate class particle is pedantic and unnecessary and English dictionaries do not use it.
The separate class interjection was invented by the Romans merely because they lacked an article and wanted to have 8 classes like the Greeks.
Most adverbs are adverbial, but only 10% of adverbial functions are filled by words with adverb class.


SELECT dfunc,COUNT(*),ROUND(COUNT(*)/29.86,0) FROM gnt WHERE class=''B'' AND periodcmpl=''P'' GROUP BY dfunc
SELECT dfunc,COUNT(*),ROUND(COUNT(*)/21.2,0) FROM gnt WHERE lxcat=''B'' AND periodcmpl=''P'' GROUP BY dfunc
', N' ', NULL, N'2017-06-07', N'                                                            ', 9);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (422, N'I', N'adverbial                                                   ', 1, N'adverbial is one of the three standard functions (substantival, adjectival, adverbial) that words may take in the sentence and in their connection with their head.
Any class may have an adverbial function. An adverbial function may have any head although most are verbs.
About 2 thirds of grammatical relations are adverbial.', N' ', NULL, N'2019-11-22', N'                                                            ', 10);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (470, N' ', N'adverbial conjunction                                       ', 1, N'an adverbial conjunction is a conjunction with adverbial function.
adverbial conjunctions and conjunctive adverbials overlap.
SELECT * FROM gnt WHERE class=''C'' AND dfunc=''B'' into cursor advconj

*536
conjunctive adverbials overlap with coordinating adverbials and both overlap with adverbial conjunctions. grel=ALSEV are in all three categories.

Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)
', N' ', NULL, N'2019-11-14', N'                                                            ', 11);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (467, N' ', N'adverbial modifier of a nonverbal conjunct                  ', 1, N'adverbial modifiers of a nonverbal conjunct are a construction with 215 occurrences in 2 types
1. the 17 licensed lexemes of class=BCJT 95% licensed by lexeme.strongadv=C/B
2. unlicensed class=NPf 5%

SELECT b.class,b.fragment,b.lemma,l.strongadv,COUNT(*) FROM gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND b.lexart=l.lexart AND a.gntnum=b.hdptr AND a.kaigrp>0 AND a.lxclass<>''V'' AND b.dfunc=''B'' GROUP BY b.class,b.lemma,l.strongadv,b.fragment INTO CURSOR adverbial_modifiers_of_nonverbal_conjncts
SELECT b.class,b.fragment,COUNT(*),COUNT(distinct b.lemma),MIN(l.strongadv),MAX(l.strongadv),MIN(b.lemma),MAX(b.lemma) FROM gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND b.lexart=l.lexart AND a.gntnum=b.hdptr AND a.kaigrp>0 AND a.lxclass<>''V'' AND b.dfunc=''B'' GROUP BY b.class,b.fragment INTO CURSOR adverbial_modifiers_of_nonverbal_conjncts
', N' ', NULL, N'2019-07-11', N'                                                            ', 12);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (9, N' ', N'adverbial nouns                                             ', 1, N'An adverbial noun is a noun used adverbially, like TOIS SABBASIN (on the sabbaths).
Substantives (nouns and personal pronouns, may be substantival or adverbial, but never adjectival.

', N's', NULL, NULL, N'                                                            ', 13);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (471, N' ', N'adverbial to a conjunct                                     ', 1, N'an adverbial to a conjunct is an adverbial (func=B) to a conjunct head (kaigrp)>0
Unless it is clausal, it must be one of 24 strong adverbials (lexeme.strongadv=B./C)
conjunct adverbs are a subset of adverbials to a conjunct.

Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)
', N' ', NULL, N'2019-11-14', N'                                                            ', 14);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (472, N' ', N'adverbial to a substantive (noun or personal pronoun)       ', 1, N'an adverbial to a noun or personal pronoun (acfpair=Bs) is an unusual category (one of 23 acfpair for all reports)
	because, although it obviously exists, grammarians usually do not acknowledge it
	(adverb modifies verb, adjective or adverb).
Other than a few clausel modifiers, only strong 24 adverbs (lexeme.strongadv=B/N) are licensed to have this acfpair=Bs

Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)

	', N' ', NULL, N'2019-11-14', N'                                                            ', 15);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (10, N' ', N'alias (semantic and column name)                            ', 1, N'The semantic aliases (two words with the same meaning) (of interest to students) for lexemes are kept in lemma_alias.dbf. The column name aliases (two attribute of different name but whose child alias takes its values from the parent alias) (of interest only to the system programmer or normalized GNTGC data base user) are kept in colnam.vvmalias, colnam.vvmafilnam, vvmalias.dbf and alias.dbf.
', N' ', NULL, NULL, N'                                                            ', 16);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (487, N' ', N'anaphor                                                     ', NULL, N'In the GC referencing system the anaphor is the verb, pronoun or other word that has a pointer (srcptr,osrcptr) that points back (refers) to the referencing source.
The reference source is the antecedent or reference source (which may also follow the anaphor) to which the anaphor refers.
Reference is both the process of referring from the anaphor and the source refered to by the anaphor pointer.', N' ', NULL, N'2020-05-06', N'                                                            ', 17);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (307, N'I', N'aorist tense                                                ', 1, N'the aorist tense is the undefined past tense, the default past tense. 36% of verbs are aorist.', N' ', NULL, N'2017-05-31', N'                                                            ', 18);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (13, N' ', N'articular                                                   ', 1, N'*3Sep19 
The three purposes of the articular term are to describe 1.) whether the substantival does or or does not have the article, 2. the phrase name,  3. and the articular status of the head of acfpair=Js or grel=GEN.
That is why gnt.art=2/3 is coded on the head of the second position attributive (even though it is the remote superior of the article) rather than on the second or third position article itself (which has report=ART2).

Definitions:
articular means any head with with a proximal or distal article.
All trailing lexical attributives and participles of an articular head except predicate position lexemes and some PP are 2nd position attributive (art=a)
All trailing articular attributives of an anarthrous head are 3rd position
anarthrous means any substantival word with no proximal or distal article (including 
There are 6 kinds of articular (word/phrase) and 2 kinds of anarthrous (word/phrase) based on the 8 values conbinations of gnt.art-artp.
SELECT a.articular,g.art,g.artp,a.descr,COUNT(*),ROUND(COUNT(*)/182.76,1) FROM gnt g,articular a ;
	WHERE a.art=g.art AND a.artp=g.artp AND (g.dfunc=''S'' OR g.art$''A2a'') AND g.periodcmpl=''P'' GROUP BY a.articular,g.art,g.artp,a.descr

																														Art		Artp (proximately articular)
articular word/phrase																									A2a	A/-		about 36% of substantivals and other articulars are articular
	proximally articular word/phrase																					A2a	A
		1 (proximally articular substantival or adverbial word/phrase with no 2nd position articular attributive*	A		A		87% of articular or third words 
		2. proximally articular substantival or adverbial word/phrase with second position articular attributive**	2		A		4%
		3 (proximally) articular second/third position attributive word/phrase****		 							a		A		5%
	distally articular word/phrase																						A2a	-
		4 distally articular substantival or adverbial word/phrase with no 2nd position articular attributive*		A		-		2%
		5 distally articular substantival or advebial word/phrase with second position articular attributive**		2		-		0.1%
		6 distally articular second/third position attributive word/phrase****										a		-		0.6%
7 anarthrous (substantival) word/phrase with third position articular attributive***									3		-		1%
8 anarthrous word/phrase with no third position articular attributive												-		-		about 64% of substantivals and other articulars are anarthrous

*Note that the substantival word/phrase may be converted to adverbial after it is substantival to its article.
****Words with art=a have dfunc=J, and words with art=A23 have dfunc=SBi.

Each GNT word is coded with two articular attributes art and aprp
art
A articular substantival with no second position article
2 articular substantival with a second position trailing article
a articular attributive
3 anarthrous with a 3rd position trailing article
blank anarthrous with no  3rd position article

artp=A means that the article is proximal (a proximal dependent)
artp=blank means that the article, if any, is distal (a distal dependent)
', N's', NULL, NULL, N'                                                            ', 19);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (14, N' ', N'articular adverbial                                         ', 1, N'an articular adverbial is an adverbial word with an article.', N'?', NULL, N'2019-05-11', N'                                                            ', 20);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (447, N' ', N'articular phrase                                            ', 1, N'an articular phrase (also called a articular phrase or articular structure) is a structure with a proximal articular article as a dependent component (see sqlnum=1232).
The idea that an articular phrase is a structure with an article is wrong in three ways since not all articles are proximal or articular.
The articular phrase is not distally articular and not third position articular.
1% of articular words are 3rd position and another 2% are distally articular, but they do not define articular structures.
All articular phrases are headed by articular words, but not all articular words head articular phrases.

Another set of syntagmas have article dependents that are not articular and are also mostly not articular phrases.  
The following syntagmas have non-articular article dependnts, but most of them are not articular phrases
SELECT a.art,a.class,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''A'' AND b.report>'' '' AND b.grel<>''A '' GROUP BY a.art,a.class

see studies', N' ', NULL, N'2019-03-04', N'                                                            ', 21);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (451, N' ', N'articular phrase modifier                                   ', 1, N'The articular phrase modifier is an attributive or substantival modifier of an articular head (5994 other than article) except finite or infinitive verbs,
	or an adverbial modifier of an articular noun (88).
The restrictions on the order in which the types of articular phrase modifiers must occur are very regular.
There are other adverbial modifiers of articular heads (526) that are not called articular phrase modifiers because they do not modify the head as a substantival because the head is not a noun.
Adverbial modifiers of nouns (like OU MONON to a conjunct) always lead other modifiers and the head, even though MONON often trails its non-noun conjunct head.

', N' ', NULL, N'2019-10-29', N'                                                            ', 22);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (300, N'I', N'aspect                                                      ', 1, N'Verbs have six tenses in indicative but only three aspects in subjunctive, imperative and optative: continuing (present), indefinite (aorist) and completed (perfect).  In general

aspect			tense
continuing		present, imperfect
indefinite		aorist, future
completed		perfect, pluperfect

Participles and infinitives are hybreds, having four tenses.
', N' ', NULL, N'2017-05-31', N'                                                            ', 23);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (15, N' ', N'asyndeton                                                   ', 1, N'Def 1
asyndeton is an adjective/descriptor applying to conjuncts in conjunct.dbf, under kaigrp.dbf. It means that the word is a conjunct in conjunct.dbf but has no coordinating dependent.

There are 6 different kinds of asyndeton conjuncts of this type with an explisit kaigrp (see codes under colnam=''ASYNDETON''
Def 2
Potential coordinate constructions in pkaigrp.dbf may also be called asyndeton coordinate constructions because their conjuncts lack any coordinating conjunctions. 
Def 3
Also all conjuncts of asyndeton coordinate constructios are asyndeton (a 3rd use of asyndeton)
', N's', NULL, NULL, N'                                                            ', 24);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (16, N' ', N'attraction                                                  ', 1, N'attraction (see ''attraction''$syntxovervw.topic)
the case of the relative/interrogative pronoun is attracted from its proper accusative case as governed by its head (e.g. preposition or finite verb within the relative clause) to the dative/genitive case of the antecedent, in the case of adjectival RC, or to match the substantival function of the indefinite substantival RC.
(see Acts 1:1 and Acts 1:2.)
', N's', NULL, NULL, N'                                                            ', 25);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (448, N' ', N'attribute scope                                             ', 1, N'The scope of an attribute that may have empty values (fcolnam.emptyval=E) is the sql condition that identifies which rows must have values and which must be empty.
Since the data base is not third degree normalized, many attributes/columns, particularly in the big files like GNT, report, parsedinfl, have some empty values  because the measured attribute is not appropriate (does not occur) on that kind of row. There is an unfinished scope system, and the scope is often given in colnam.comment, and it is often tested in the syntxsql.dbf constraints, and it may be mentioned in the codpol, and there is an obsolescent system emptyval.dbf with a program.
Conceptually scope identifies subfiles in which the colnam has no empty values.




', N' ', NULL, N'2019-03-05', N'                                                            ', 26);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (17, N' ', N'attributive                                                 ', 1, N'An attributive is an adjectival word or structure that has a substantive or substantivized head. The only adjectival words or structures that are not attributive are predicate adjectivals, whose head is a verb, usually a link verb.

attributive is a functional term referring to one of the two types of adjectival function
	attributive has a substantival head (fpair=Js)
	predicate has a link verb head (fpair=JV)
	
All adjectival functions fall into attributive or predicate, and into fpair= Js or JV.
50% of adjectivals are adjectives.
about 15% of adjectivals are predicate (mostly class=C)
A little over half of the rest are attributive adjectives.
the other half of the attributives are broken somewhat evenly into pronouns, prepositions, finite verbs and participles.

SELECT fpair,class,count(*)*100/      2526 FROM gnt WHERE periodcmpl=1 AND dfunc$''JR'' GROUP BY fpair,class
', N's', NULL, NULL, N'                                                            ', 27);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (272, N'I', N'attributive-appositive scale                                ', 1, N'The attributive-appositive scale (gnt.attrscale) is a rating from 1 to 99, assigned lartely by class, largely determines of how likely a lexeme is to be the head in an attributive or appositive relation.
Attributives and appositives are case-concordant modifiers of a substantival head that are sometimes similar.
When two words, for example two participles or two adjectives are selected for an attributive or appositive relation, GC follows a set of policies on which word plays which role, usually based on the attributive-appositive scale but with some defined exceptions listed in the attributive-appositive scale justification (gnt.attrsjust). The objective of the attrscale/attrsjust system is to make the head/dependent and attributive/appositive decisions objective, consistent, verifiable and public.
', N' ', NULL, N'2018-11-29', N'                                                            ', 28);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (273, N'I', N'attributive-appositive scale justification                  ', 1, N'The attributive-appositive scale (gnt.attrscale) is a rating from 1 to 99, assigned lartely by class, largely determines of how likely a lexeme is to be the head in an attributive or appositive relation.
Attributives and appositives are case-concordant modifiers of a substantival head that are sometimes similar.
When two words, for example two participles or two adjectives are selected for an attributive or appositive relation, GC follows a set of policies on which word plays which role, usually based on the attributive-appositive scale but with some defined exceptions listed in the attributive-appositive scale justification (gnt.attrsjust). The objective of the attrscale/attrsjust system is to make the head/dependent and attributive/appositive decisions objective, consistent, verifiable and public.
', N' ', NULL, N'2018-11-29', N'                                                            ', 29);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (20, N' ', N'body and attachments of a structure                         ', 7, N'*****the body of the structure (structure intimlev, not architecture, not sectioning).
The bare structure is the structure minus the immediate coordinating or subordinating conjunction (which is counted as a attachment). 
The body of the structure is the head and all its immediate components. (body is a subset of the bare structure).
The attachments are the immediate components (the shell).

Shell components are
	Wholestructure like AC 
	Supplemental
	Conjunctive adverb
	Conjunction

Supplements (attachments) are divided into internal and external.
If the hfunc of the a verbal head has a standard head component function (i.e. its head component function is not verbal) then the dependent structure is not only supplemental but external.
AC and AQ are examples of external attachments.
External is not the right label since the attachments are internal to the structure (though external to the body).

Here is another proposal:
The main body excludes all attachments.
The body (of the structure) includes internal attachments only and excludes the external attachments)

Formerly I called attachments detachments. I think there was a terminological confusion with rhematic unit detachments, and these supplemental substructures should be called attachments instead of detachments.

', N'?', NULL, NULL, N'                                                            ', 30);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (328, N'I', N'chief predicate dependent                                   ', 1, N'the chief predicate dependent of a verb, if it is not terminal, is the dependent that is used to establish the predicate type in the redicate type hierarchy.
There are 32 predicate types (see predtyp.dbf). It is an important attribute (classification) of GC.', N' ', NULL, N'2017-05-31', N'                                                            ', 31);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (24, N'I', N'clause                                                      ', 1, N'The finite verb heads the CLAUSE. About 14% of words (occurrences) are finite verbs (viewid=184). About 7% of words are independent, but 99% of the independent words (independent structures) are finite verbs, i.e. independent clauses; the other 1% are independent FRAGMENTS. Almost all NT words are members of clauses. The average structure size in GNT is less than four words, but the average structure size of clauses is over 11 words (viewid=184).


A clause is a structure headed by a finite verb, explicit or elliptical.
Some grammars call participial phrases or infinitival phrases clauses, but GNTGC does not, even though participial phrases are often translated as finite clauses.  The fact that a bull can function like a horse does not make us call it a horse. That unfortunate practice is petegogically unsound and causes syntactical confusion. Finite verbs are compounds of a verb stem and a pronominal ending. Participles and infinitives and finite verbs are morphologically distinct. They have been placed under one entry in a lexicon for look-up convenience but their inflection and syntax are distinct.

The most common English definition of a clause is an expression with a subject and predicate. The wellformed English clause requires an explicit subject. But that definition does not work in Greek because a high percentage of clauses lack an explicit subject in the clause. And "subject" is a grammatical relation, and grammatical relations operate within a clause.
While it is true that the finite verb has an implicit pronominal subject (although without gender, he/she/it), the subject-predicator relation in Greek syntax cannot be with itself, intra-word. Grammatical relations require two word partners, not two morphemes.

In GNTGC, every clause contains all its subclauses. So in an if-statement, there are two clauses, but the if clause is in both of them. The if-clause is not a separate clause from the main clause.

Some grammars indicate that an if-statement consists of two separate clauses.
GNTGC syntax calls the protasis a clause, but the apodosis, the conclusion without the protasis, is a simistructure, not a clause,
	even though it may have a subject and predicate and make sense by itself,
	because the protasis is a dependent of the independent verb in the apodosis.
The grammars that make two exclusive separate clauses of the protasis and apodosis are inconsistent. If the subject is a relative clause, they cannot make two exclusive clauses out of that independent clause.
The idea of a complete thought does not work the same way in Greek as English, because it is more elliptical. It is mushy.

A verbless (nominal) clause is a clause even though it lacks an explicit verb.
For purposes of the grammatical relations, the verb is supplied.

There are four kinds of clauses:
1. main (no subordination marker)
2. subordinator
3. relative
4. relative interrogative
Independent clauses are main, but main clauses may be dependent (as discourse clauses often are the object of a discourse control verb.)

REJECT COMPOUND CLAUSES
GNTGC rejects the traditional definition of Compound Clauses (involving multiple coordinated finite verbs with the same subject).
RV 5:14 KAI OI PRESBUTEROI EPESAN KAI PROSEKUNJSAN.
In the GNTGC this compound sentence is a coordinate construction consisting of two coordinated clauses with the same subject. The first clause contains the subject and the second does not. But PRESBUTEROI is still the explicit distal subject of PROSEKUNJSAN in the sentence, even though it is not in the PROSEKUNJSAN clause and is not the proximal subordinate of PROSEKUNJSAN. In Greek sentences without explicit subjects are normal. Unlike English, half of the (finite) clauses in the NT lack an explicit subject, even a distal one, and the reason for that omission is usually not compounding.
', N's', NULL, NULL, N'                                                            ', 32);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (310, N'I', N'clause type                                                 ', 1, N'Clause types are either 
								marker type
main 66%						none or main conjunction
subordinator 22%				subordinator
relative  10%					relative pronoun
interrogative relative 1%		interrogative subordinator or interrogative pronoun

', N' ', NULL, N'2017-05-31', N'                                                            ', 33);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (495, N' ', N'clitic                                                      ', 1, N'a clitic is one of 113 lexical (lematized) inflections whose accent type and accent follows the contextual accent rules (accrul2)
All words are nonclitic, proclitic, enclitic, unenclitic (see clitictyp.dbf and iacctyp.dbf)
The last 4 are collectively called clitic and the last 2 are metaclitic
	because they occor second in the 
clitic
	proclitic 
	metaclitic
		enclitic
		unenclitic SOU~ or E/STIN
		', N' ', NULL, N'2021-10-19', N'                                                            ', 34);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (497, N' ', N'column                                                      ', NULL, N'A column (identified by colnam.dbf) is an attribute of an entity (table) identified by filnam.dbf.', N'r', NULL, N'2021-12-12', N'attribute                                                   ', 35);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (461, N' ', N'comparison (a construction)                                 ', 1, N'A comparison is a construction with three or four components
1. the comparative adjective or adverb (rarely a positive or even a finite verb)
2. the comparand (comparandum), the thing that the comparatum is to be compared to.
3. the comparatum (the thing to be compared, the object of comparison) usually genitive (grel=CMPR)
4. the than conjunctive or prepositional operator like J or JPER/PARA

There are 3 comparative constructions with comparative heads.
1. Genitive (no than) 79 (SELECT * FROM gnt WHERE grel=''GCM'' INTO CURSOR temp1)
2. Conjunctive than  19 (SELECT * FROM gnt WHERE semfunc=''THAN'' AND kaigrp>0 AND dfunc=''C'' into cursor temp2)
3. Prepositional nonconjunctionv than (7) SELECT * FROM gnt WHERE semfunc=''THAN'' AND kaigrp=0 AND dfunc=''B'')

I am greater than he							the one who is stronger than him
I 		- comparatum, the thing compared	one
greater- comparative							stronger
he 		- comparand, object of comparison, 	him
		the thing that is to be compared to.', N' ', NULL, N'2019-08-17', N'                                                            ', 36);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (369, N'I', N'comparison between unit terms and VP structure/phrase terms ', 1, N'structure (strucbloc.gntnum=subgntnum, absfolute)					unit (gnt.unit, absolute) 
	dense structure member number (hierpair.strucrn,relative)			dense unit member number (gnt.unitrn, relative)
interrupted/unterrupted structure										interrupted/unterrupted unit
gapped structure
									
	sector (strucbloc.sctr,relative)									section (gnt.sect, absolute) (gnt.sectrn
		h head sector (strucbloc.structyp=h)								head section (sect contains lxclass=V)
		d detachment (strucbloc.structyp=d)								detachment (sect does not contain lxclass=V) 
																					outlier=foreign detatchment
																					head line detachment
	interrupter															interruption (interrupting sections from a different unit)
		g gap (strucbloc.structyp=g/p)									(no parallel)
		p postpositive interrupter
					
	rank (hierpair.relrank)												unit level (gnt.mvlev of head verb or fragment) (indent level) (not the same as word level for nonverb)

	structure block (strucbloc.gntnum=subgntnum)	line
																		head line 
																			outlier line (outlier line for one unit is always head line of another unit)
		pointer from member to head								pointer from member to head (gnt.mvptr)
			a.gntnum=hierpair.gntnum and b.gntnum=hierpair.subgntnum
			
uninterrupted expressions=segments:
	book, chapter, verse, sentence, independent structure, structure block, section, sector
interrupted expressions
	structure (phrase, syntagma, clause), unit, semistructure (predicate), coordinate construction
	
Units are for verbs only, and sectioning is only done for sentences or independent structure.
In contrast, strcuture blocks are for all words and all structures.

	
	', N' ', NULL, N'2017-06-02', N'                                                            ', 37);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (25, N' ', N'complement                                                  ', 1, N'a complement is an object (acfpair=OV, OP) or predicate complement (acfpair=PV,RV)
A predicate complement is one of the two kinds of complement.
In ac grammar, most dependent words (other than subject and conjunctive) are either adjunct (modifier) or complement.
A small set of complementary adjuncts, while technically adjuncts, act like complements and thus occupy an intermediate position between complements and adjuncts.

A complement is a substantival or adjectival dependent, like an object, that is syntactically expected by the head, usually a verb or preposition. 
Link verbs generally expect predicate complements and transitive verbs generally expect transitive objects, but any verb may take an indirect object.

Complements are a kind of grammatical relation, not lexical class.
Complement status is determined by grammatical relation. Every grammatical relation either always determines a complement or never does.
For a full list of complements see reports with ac=L.

All words in the GNT and their specific grammatical relations belong to one of 6 adjunct-complement functions 1.) independent 7%, 2.) subject 8%, 3.) vocative trace, 4.) complement 24%, adjunct/modifier 48%, conjunctive 12%. Most complements are substantival, but some are adjectival; none is adverbial or conjunctive.

Complement															percent of all words, * adding to 24%
1	object (all substantival)																ac=O
	a	object of a preposition, adverb or adjective					9%						acfpair=OP
	b	object of a verb																		acfpair=OV
		1	transitive object of a transitive verb												acfpair=OV and grel<>IO						
			a	accusative object of a verb (DO like)
				1	direct object (not discourse or infinitival)			7%								grel=DO
				2	direct discourse object							1%								grel=DD
				3	indirect discourse object							1%								grel=IO
				4	nondiscourse infinitival object of a verb			0.5%							grel=NOBJ
			b	genitive object	 of a verb								0.2%							grel=GO
			c	dative object of a verb									0.4%							grel=DATOB
		2	indirect object												2%								grel=IO
2	predicate complement (of a verb) (mostly link verbs)										
	a	substantival											`		1%					ac=P	acfpair=PV
	b	adjectival														1%					ac=R	acfpair=RV
		
 While the term "complement" is ubiquitous in the grammatical and GNT literature, and grammarians regularly give examples and speak as if there is general agreement on what complement means, this is not the case at all. The reader will probably never encounter a precise operational definition that indicates for every word in the GNT whether it is or is not a complement. Accordance is one of the few syntactical diagramming systems that indicates the complement status of each word. However, the definition of complement is not operationally testable, and words and phrases like anarthrous prepositional phrases that Accordance identifies as complements, GC often identifies as complementary adverbials or merely as chief predicate dependents. They would be called adverbial or adjunct, not complements, by other grammarians. In GC anarthrous prepositional dependents of intransitive or link verbs cannot be complements or subjects.
', N's', NULL, NULL, N'                                                            ', 38);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (26, N' ', N'complementary adjunct                                       ', 1, N'I. Complements are (ac=L, acdfunc=O,P,R,T; acfpair=Os,OV,OP,PV,RV,TP,Tb), one of the two main types of adjunct-complement funcitons (adjunct, complement, ac=L,B). The other four minor adjunct-complement funciton types are subject, addressee, conjunctive and independent (ac=S,V,C,i). (see codes under colnam=AC)
There are 94 complement reports in 19 grel and 13 grel1 (SELECT * from report WHERE acdfunc$''ORPT'' ORDER BY roword3 INTO CURSOR complement_reports)

II Complementary adjuncts are modifier phrases that are technically adjuncts, but have the flavor of a complement, occupying a compromise position between complement and adjunct.
24% of words are complements and 45% are adjuncts and 2% are complementary adjuncts. They are marked by repsemfunc.intimlev=A.
They are divided into repsemfunc.ca=C/M immediate complementary adjuncts and mediated/prepositional complementary adjuncts.
Complementary adjuncts (modifiers) are adverbial, substantival or attributive.

Examples are objective genitives or prepositional phrases in EIS/PROS/accusative EPI that mimic indirect objects.
SELECT r.ca,r.srel,a.acfpair,COUNT(*),MIN(r.semfunc),MAX(r.semfunc) FROM gnt a,repsemfunc r WHERE a.report=r.report AND a.semfunc=r.semfunc AND r.intimlev=''A'' GROUP BY r.ca,r.srel,a.acfpair

Mediated complementary adjuncts are adverbial or adjectival prepositional phrases. (repsemfunc.ca=M)
All other complementary adjuncts are immediate complementary adjuncts. (repsemfunc.ca=C)

Complementaries are either complements or complementary adjuncts.
Complementary adjuncts are substantival, adjectival or adverbial, depending partly on the lexical category of the head.

Complementary adverbials are adverbial complementary adjuncts, a subset of complementary adjuncts, because some modifiers are not adverbial (repsemfunc.intimlev=A and dfunc=B)


', N' ', NULL, NULL, N'                                                            ', 39);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (269, N'I', N'complementary adverbial                                     ', 1, N'Complementary adverbials are adverbial complementary adjuncts, (repsemfunc.intimlev=A and dfunc=B, repsemfunc.adjtyp=1/2/A/B and intimlev=A and dfunc=B, repsemfunc.intimlev=A and repsemfunc.advtype>'' '')
SELECT r.ca,r.srel,a.acfpair,COUNT(*),MIN(r.semfunc),MAX(r.semfunc) FROM gnt a,repsemfunc r WHERE a.dfunc=''B'' and a.report=r.report AND a.semfunc=r.semfunc AND r.intimlev=''A'' GROUP BY r.ca,r.srel,a.acfpair into cursor complementary_adverbials
', N' ', NULL, N'2018-11-25', N'                                                            ', 40);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (270, N'I', N'complementizer                                              ', 1, N'a complementizer is a subordinator of a substantival clause (b.report=SCONJ and a.dfunc=S)
The semantic function of complementizers defaults to gnt.semfunc=CMPLZ, but may take other values depending on the subordinator lexeme.
Therefore, the labeled complementizers are only a subset of the defined complementizers. (see line 1 above for the search conditions)

To complementize means for a clause to be substantivized by a subordinator (even though it is not actually the subordinator itself that substivantizes the clause).', N' ', NULL, N'2018-11-25', N'                                                            ', 41);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (458, N' ', N'completed sentence                                          ', 1, N'GC coding of the GNT is one third completed on sentences (2019), and many other individual words are partially or fully completed in uncompleted sentences.
A completed sentence is a sentence in a completed period (gnt.periodcmpl=P). A period is all words between two periods. Some periods have more than one sentence due to question marks. A completed sentence cannot occur in a period with any uncompleted words or sentences; so completed period and completed sentence mean the same thing except for the fact that some sentences are only part of their containing period. All words in a completed period/sentence are completed.

Every word in the GNT falls in eactly one period. Period is a partition of the GNT. In a completed period, all words (class>'' '') have report>'' '' and either are dependent (hdptr>0) or independent (hdptr=0 and have a valid independent report). Reports requiring semfunc have them. Clauses have claustyp. Main clauses have mclauftyp. Dependents keep their heads in the sentence. syntxsql1/2.prg populate many gnt.dbf attributes and autogenerate or maintain many gnt.dbf support tables in completed sentences. 

gnt.periodcmpl=P is autopopulated by syntxsql1.prg every run
periodcmpl.prg is run on gnt when a period is forst coded.
*each word with a class (non punctuation) requires
*1. a valid report
*2. and IMCLA or noncircular hdptr in the period.
', N' ', NULL, N'2019-08-02', N'                                                            ', 42);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (460, N' ', N'completed word                                              ', 1, N'A complted word has report>'' '' and either hdptr>0 (dependent) or class>'' '' and periodcmpl=P, (i.e. independent word in a completed sentence).
All words in completed sentences are completed, but completed words may occur in uncompleted sentences.
Partially completed words may have report>'' '' and hdptr=0 but not report=blank and hdptr>0
Completely uncopleted words have report=blank.
', N' ', NULL, N'2019-08-02', N'                                                            ', 43);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (362, N'I', N'complex sentence                                            ', 1, N'The concept of a sentence with a subordinate clause being a complex sentence is rejected by GNTGC as confused thinking. The designation complex sentence is based on the idea that the main clause and the subordinate clause are two separate clauses. It cannot be consistently maintained. It is generally based on the vague, subjective and untestable idea of the complete thought, whatever that is. Each grammarian knows in his intuition what a complete thought is but is unable to communicate the rules operationally. Unforturnately, modern English grammarians often prefer arbitrary choice over objective conventions.

Obvously when the subordinate clause is the subject, the clause without the subordinate clause is not complete. That observation forces us to admit that if some sentences with subordinate clauses are complex, others are not. The two clauses are not both complete. The subordinate clause is IN the head clause; the part of the head clause minus the subordinate clause is not a separate clause. 

If the grammarians simply meant that every sentence with a subordinate clause is complex, they would not oppose simple to complex and they would not give two meanings to simple (not compound and not complex). But they do oppose simple to complex. And they do asign two different meanings to the idea of a simple sentence. Therefore they do not use complex sentence to mean simply any sentence with a subordinate clause. And they do leave millions of students confused over which sentence are simple and which are not. Does simple mean both non-compound and lacking a subordinate clause? Then the same word is not The grammarians leave the students with this confustion because they are confused themselves because the idea of a complex sentence is inherently confusing and confused. It is not based on objective testable thinking. It is irrational and arbitrary. Individual grammarians might have additional tests to make the term complex sentence testable, but they cannot prevail and will never get rid of the cloud of confusion. The term is unredeemable.


The sentence WHOEVER WISHES CAN COME is a simple sentence because the only independent word is CAN.  CAN COME is not an independent clause in english because it is not a complete thought because it lacks a subject, which is required to make it complete. The whole sentence is one clause that contains a relative clause. The sentence, BLESSED IS HE WHO COMES IN THE NAME OF THE LORD IS WRITTEN (it is written), is a simple sentence with only one independent word IS WRITTEN. The quote clause is the subject. IS WRITTEN is not a separate clause or complete idea because it lacks its subject. Debating whether it is complex or simple adds no light to the sentence. It is not a compound sentence; so it is a simple sentence. Simple sentences can have subordinate clauses. There is no helpful contrast between simple and complex.

', N' ', NULL, N'2017-06-01', N'                                                            ', 44);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (27, N' ', N'component                                                   ', 1, N'A multiword structure (syntagma) is partitioned into (composed of) 1.) one head component (the head, a single word, not a structure) with relative rank 0, and 2.) the dependent components (the structures of the dependents) with relative rank 1. The head component has a head component function set (derived from the head  specifiers of the dependent reports). The dependent component functions are the functions of the dependents. An independent structure is not a component, but every other structure is a component its matrix. Every member (word) of the structure is in one and only one of the components. 

A terminal word (53%) is never a head component, but the singleword structure of a terminal word is always dependent component. Every head of a connection (47%) is also the head component of the structure it defines. No remote substructure of a structure is a component that structure. 

CS syntax joins two constituent structures, (either of which may be singleword or multiword) to form a larger structure.  GNTGC joins a head component, which is never a structure, with one or more immediate substructure components (singleword or multiword) to form a matrix structure.  CS joins two like structure to form a larger structure. GNTGC connects two or more structures under a single head to form a matrix structure. 


', N's', NULL, NULL, N'                                                            ', 45);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (361, N'I', N'compound sentence                                           ', 1, N'A compound sentence is a set of adjacent independent structures, generally independent main clauses joined together by NU editing and FGENGT sentence formation principles in case of question marks. They are paratactic, not hypotactic. Often the independent clauses or fragments of the compound sentence are coordinated with coordinating conjunctions, but not always. Over 40% of sentences are compound.

', N' ', NULL, N'2017-06-01', N'                                                            ', 46);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (485, N' ', N'compound word                                               ', NULL, N'Officially a compound inflection or lemma has 2 roots. Usually one root is in the prepositional prefix, but it may be in the trunk or even rarely after the termination as in TISDE. Some adverbs like WSTE that join the enclitic without a space are compound words. The termination and back do not contribute to the root count of an inflection. Technically though any inflected word is compound because it can be analyzed into morphemes. Thus compound words and components have two levels, root and morpheme.', N' ', NULL, N'2019-12-03', N'                                                            ', 47);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (287, N'I', N'conjugation                                                 ', 1, N'Conjugation refers to the act of displaying a verb lexeme paradigm with all its inflections ordered by parsing categories.
A conjugation also refers to a coded attribute of each morphological verb lexeme.
Each morphological verb lexeme has exactly one standard termination (and back) per parsing category.
Verbs may also have irregular terminations.
Semantic verb lexemes may have more than one morphological verb.
', N' ', NULL, N'2017-05-31', N'                                                            ', 48);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (463, N' ', N'conjunct                                                    ', 1, N'A conjunct is one of a set of (sibling) dependents of the same head in a coordinate construction that are coordinated with kaigrp.
Usually the conjuncts are coordinated with conjunctions, but sometimes they are asyndeton especially if initial.
Rarely conjuncts have different heads, but those heads must be conjuncts.
conjuncts with kaigrp are autopopulated in extension table conjunct.dbf', N' ', NULL, N'2019-05-11', N'coordinate                                                  ', 49);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (473, N' ', N'conjunct adverb                                             ', 1, N'a conjunct adverb is an adverb used adverbially (class=B and dfunc=B) that modifies a conjunct (a.kaigrp>0).
It is a subset of adverbials to a conjunct.
All report=BS are conjunct adverbs, but some other reports are sometimes conjunct adverbs.

Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)
', N' ', NULL, N'2019-11-14', N'                                                            ', 50);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (426, N'I', N'conjunctive                                                 ', 1, N'conjunctive is one of the 4 dependent functions (substantival, adjectival, adverbial, conjunctive) it joins two words in an independent structure. (dfunc.dbf)
See coordinating and subordinating and main conjunctions in term.dbf for a breakdown.', N' ', NULL, N'2019-11-14', N'                                                            ', 51);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (476, N' ', N'conjunctive adverb                                          ', 1, N'a conjunctive adverb is either WS or WSPER used as a subordinator (report=SCONJ) or POQEN, POTE, POU, PWS used as an interrogative subordinator (report=QCONJ).
SELECT a.report,a.lemma,l.conjtyp,l.wstyp,COUNT(*) FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.dfunc=''C'' AND a.class=''B'' GROUP BY a.report,a.lemma,l.conjtyp,l.wstyp
', N' ', NULL, N'2019-11-16', N'                                                            ', 52);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (468, N' ', N'conjunctive adverbial                                       ', 1, N'conjunctive adverbials are one of the 23 types of adverbials (dfunc=B, see repsemfunc.advtype and advtype.dbf)
Although not conjunctive and not all conjunctions, have a conjunctive semantic flavor.
SELECT b.* FROM gnt b,repsemfunc r WHERE r.report=b.report AND r.semfunc=b.semfunc AND r.advtype=''C C'' INTO CURSOR conjunctive_adverbial
*506 class=CMPT
conjunctive adverbials overlap with coordinating adverbials and both overlap with adverbial conjunctions. grel=ALSEV are in all three categories.

Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)
SELECT b.dfunc,b.class,b.lemma,COUNT(*),MIN(b.acfpair),MAX(b.acfpair) FROM gnt b,repsemfunc r WHERE r.report=b.report AND r.semfunc=b.semfunc AND r.advtype=''C C'' GROUP BY b.dfunc,b.class,b.lemma into cursor conjunctive_adverbials
', N' ', NULL, N'2019-11-14', N'                                                            ', 53);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (475, N' ', N'conjunctive lexeme                                          ', 1, N'A conjunctive lexeme is any conjunction lexeme or lexeme that ever has conjunctive function
', N' ', NULL, N'2019-11-14', N'                                                            ', 54);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (29, N' ', N'conjunctive web vs standard hierarchy vs structure          ', 1, N'the conjunctive web of a structure is the set of conjunctive dependents (components), excluding remote conjunctive subordinates.
It contrasts with the standard hierarchy of all the other proximal connections in the core and shell, and with the distal hierarchy.
Why is the standard hierarchy called standard?
Because all the dependent functions/roles in it are standard (substantival/adverbial/adjectival/articular).
Although conjunctives in connections are dependents,
	dependency has a different meaning for conjunctives than in the core and shell standard hierarchy.
In each case it means that the dependent is IN the head matrix,
but in the core and shell it means that the dependent is under the head hierarchically.
However, in the conjunctive web
	the coordinating conjunctions are conceived as connectors between siblings, floating visually on the same level, not below one,
	while the subordinating conjunctions are conceived as connectors between head and dependent clauses, floating visually between the two levels as a mediator, above not under the subordinate clause.', N'?', NULL, NULL, N'                                                            ', 55);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (432, N' ', N'connection                                                  ', 1, N'A connectoin is a head-dependent pair (word-word relation, word pair) with a grammatical relation from the dependent to the head. The two members of the word pair have lexical categories (lxcat) that compare to the function and head specifier of the grammatical relation. Connections are the building blocks of structures and syntax. The term comes from Tesniere the modern founder of dependency grammar. A connection is called a dependency relation. Proximal connections are identified by gnt.hdptr, and distal dependencies/connections are identified by corresp.subgntnum.

', N' ', NULL, N'2018-01-27', N'                                                            ', 56);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (32, N'I', N'construction                                                ', 1, N'a construction is a phrase or expression involving two or more words fitting some named predefined relation or relations, but not necessarily a structure (with a single head and all its dependents). A construction is usually a more complex set of interralations than a single grammatical relation. Grammatical relations are a simple kind of construction. Constructions are one of the most important, unifying concepts of syntax and especially GC grammar.

', N's', NULL, NULL, N'language pattern                                            ', 57);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (33, N' ', N'construction group                                          ', 1, N'construction', N's', NULL, NULL, N'                                                            ', 58);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (34, N' ', N'construction part                                           ', 1, N'A construction is a predefined set of two or more words with predefined characteristics and interrelations.
The construction contains at least two different required word roles, called construction parts, but often more.
The construction may also contain optional parts and order restrictions and various other restrictions.
Some parts may occur only once and others may occur more than onces, as specified in the definition.
For a list of each part in each construction, see cnstpmast.dbf

', N's', NULL, NULL, N'                                                            ', 59);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (445, N' ', N'content verbid pair                                         ', 2, N'A periphrastic participle (report=PERIF) is called the content verb of the periphrastic verb pair.
A unitary infinitive (report=PERFN) is called the content verb of the unitary verb pair.
The head verbs are helping verbs. (see hlemrepsem.report=PERIF/PERFN for the 8 helping verbs)

verb pair (4327) out of 67160 reports
	verb-verbid pair (infinitival/participial pair) (2244, 59 reports)
		same-subject (samesubj) (1215, 21 reports)
		no complement sibling (nocmplsib) samesubj and nocmplsib are many to many, not subsets.(331,10 reports)
			unitary verb pair (class=n:OV:PERFN; class=p:RV:PERIF, PNJP, PAJP,  PNJTX, PNJCP; BV: FINAO, NBVM) 
			The unitary verb pair combines to act as one verb.(292,8 reports)
			(Coding Policy. Complements of the unitary verb pair report to the verbid, not to the head).
				periphrastic (PERIF)
', N' ', NULL, N'2018-10-18', N'                                                            ', 60);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (268, N'I', N'control verb                                                ', 1, N'Control verb is an invalid term by itself (in the past sometimes used for head verb) and should be replaced with head verb if found, but discourse control verb and discourse expression control verb are meaningful terms. The discourse control verb is the head verb in internal discourse but not even a suberior in extended discourse.
The helping verb is a kind of head verb, not a kind of control verb.
', N' ', 0, N'2018-10-18', N'                                                            ', 61);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (37, N'I', N'coordinate construction                                     ', 1, N'a coordinate construction (also called kaigrp) is a construction that includes all the conjuncts (also called coordinates) that share the same head and grammatical relation with it and are identified with gnt.kaigrp>0 and gnt.dfunc<>C. They usually become conjuncts by being coordinated by conjunctions like KAI but may be asyndeton.  The conjunctions, as dependents of the conjuncts, are also in the coordinate construction and also have kaigrp>0. But the head of the conjuncts is not in the coordinate construction. Other dependents of the head may also not be in the coordinate construction. So the coordinate construction is never a structure.
There is a licensing attribute report.kairep that sometimes permits conjuncts to be coordinated even if their reports differ somewhat. 
The conjuncts must always have the same acfpair except that predicate substantivals and adjectivals may sometimes belong to the same coordinate construction.
There is also a rare provision for conjuncts that are not siblings (sharing the same head) if their heads are in the same coordinate construction. These conjuncts are cousins, not siblings.
', N's', NULL, N'2019-11-14', N'                                                            ', 62);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (469, N' ', N'coordinating adverbial                                      ', 1, N'A coordinating adverbial is an adverbial report for a coordinating conjunction.
The lexemes are licensed by lexeme.conjtyp=C.
The report is licensed by report.coordadv=Y.
Coordinating adverbials are a subset of adverbial conjunctions and coordinating conjunctions .(see sqlnum=2015)
All reports are either exclusively coordinating adverbial or exclusively not coordinating adverbial

report with report.coordadv=Y, largely grel=ALSEV.
Although never conjunctive and not always conjunctions,  these reports have a conjunctive flavor.
SELECT b.* FROM  gnt b,report r WHERE b.report=r.report AND r.coordadv=''Y'' INTO CURSOR coordadv
*368, all class=C
conjunctive adverbials overlap with coordinating adverbials and with adverbial conjunctions. grel=ALSEV are in all (a subset of) three categories.

Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)
', N' ', NULL, N'2019-11-14', N'                                                            ', 63);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (411, N'I', N'coordinating and subordinating and main conjunctions        ', 1, N'Conjunctions are one of the 14 classes. There are 56 conjunction lexemes.
Most conjunction occurrences are conjunctive and most conjunctive functions are filled by conjunctions,
	but some conjunctions are adverbial and subordinators are adverbs or prepositions or particles sometimes.
There are four main conjunctive functions/grammatical relations (dfunc=C, see grel.dbf)

1. main conjunction 				grel=MCONJ			class=C
2. coordinating conjunction		grel=K,BOTH			class=C	(use kaigrp)
3. subordinator 					grel=SCONJ			class=C/B/M/T
4. contrastant list initiator	MEN	grel=MEN				class=C

Correspondingly, there are four main types of lexical conjunctions (class=C, see conjtyp1 in codes which is a grouping of lexeme.conjtyp)
	1.	coordinating conjunctions	joins two or more dependents with the same head into a coordinate construction (including BOTH) 
	2. 	subordinating conjunctions	joins a dependent clause to a head clause
	3.	main conjunctions			joins a main clause to a main clause
	4.	contrastant conjunction		joins a list of MEN contrastants starting
However there are a few conjunctions that are adverbial only. They are conjunctions in wider Greek.
Main conjunctions are subdivided into 1.) main coordinating conjunctions and 2.) inferential conjunctions (like GAR) 
Coordinating conjunctions are 1.) cumulative KAI, 2.) adverse ALLA, 3.) disjunctive J, 4.) Than-comparative J.

Technically the terms "main conjunction" and "coordinating conjunction" have two meanings, functional and lexical,
	(mainly because these conjunctives are always conjunctions, a subset),
In practice these terms are generally functional (dfunc=C) and lexical (class=C) unless they are explicitly called lexical (class=C),
	and then the lexical occurrences are called adverbial conjunctions or coordinating adverbials if they are adverbial.

There are four kinds of dependent clauses
	1.	subordinator clause									SCLAU	subordinator
	2.	relative clause											RCLAU	relative pronoun
	3.	interrogative relative clause 							QCLAU	interrogative relative pronoun
	4.	interrogative subordinator clause					QCLAU	interrogative subordinator
	5.	subordinate main clause like direct discourse		MCLAU	no subordinator or relative pronoun funciton
	
Comparison of 6 terms
coordinating conjunction		(class=C and conjtyp=C)
	coordinating adverbial
conjunctive adverbial			(dfunc=B and repsemfunc.advtyp=''C C''
adverbial conjunction			(dfunc=B and class=C)
	coordinating adverbial	(dfunc=B and class=C and a.conjtyp=C and report.coordadv=Y)
adverbial to a conjunct		(dfunc=B and a.kaigrp>0)
	conjunct adverb			(dfunc=B and class=B and a.kaigrp>0)
', N' ', NULL, N'2019-05-11', N'                                                            ', 64);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (38, N' ', N'core                                                        ', 1, N'The core of the structure is the most important components: head, subject, complement, adjunct=modifiers
	excluding  the shell components and conjunctives.
The core is a semistructure.
', N's', NULL, NULL, N'                                                            ', 65);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (311, N'I', N'declarative                                                 ', 1, N'a declarate clause is one of the main clause types. It asserts something. About three quarters of main clauses are declarative.
Declarative clauses lack imperative voice or interrogative words.
see main clause types', N' ', NULL, N'2017-05-31', N'                                                            ', 66);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (43, N' ', N'declensional                                                ', 1, N'A declensional (or declensional word) is a noun, pronoun,article,adjective or participle.
Declensional is a morphological class term. Class=NOoAJp.
', N's', NULL, NULL, N'                                                            ', 67);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (466, N' ', N'declensional adverbials                                     ', 1, N'a declensional adverbial is a noun, pronoun, adjective, article or participle (case>'' '') that is used adverbially.', N' ', NULL, N'2019-05-11', N'                                                            ', 68);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (44, N' ', N'declensional marker                                         ', 1, N'the declensional marker of a structure is the word (usually an attributive pronoun such as the article) in the structure 
	that identifies the case of the structure function when the structure head does not have a case.
the article on the substantival preposition/adverb,finite verb or infinitive verb is the case marker.
the article is a specialzed pronoun.
the attracted relative pronoun is also the case marker. Both types of markers are starters.
This shows the general logic of attraction and the affinity between the relative pronoun and the article.
', N's', NULL, NULL, N'                                                            ', 69);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (45, N' ', N'definer                                                     ', 2, N'The head of a structure heads or defines the structure. The head is the definer.', N's', NULL, NULL, N'                                                            ', 70);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (486, N' ', N'demonstrativized relative pronoun                           ', NULL, N'The demonstrativized relative pronoun (OS functions as OUTOS) is a relative pronoun that lacks the syntactical/functional force of a relative pronoun 
	(to cause the finite matrix verb to be a relative clause) 
	because the RP has been converted functionally into a demonstrative (whose matrix verb is a main clause)
	by the NU editor by putting a period close before the RC
	so as to sever the RC from the natural connection in the previous NU period/sentence (which is actually part of the same extended Greek period)
	because the NU sentence is the maximum syntax unit of connections in GC syntax.', N' ', NULL, N'2020-05-06', N'                                                            ', 71);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (347, N'I', N'dependent                                                   ', 1, N'a dependent is a dependent word that has a head in a head-dependent pair. If the pair has a grammatical relation it is a connection (either proximal or distal). The connection is the basic concept of hierarchy in a word grammar and a functional grammar like GNTGC. The connection is the building block of structures(phrases). A dependent structure is one that has a head over the head.
The head and dependent are partners. The dependent is the immediate subordinate of the head with relative rank 1.
', N' ', NULL, N'2017-05-31', N'                                                            ', 72);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (358, N'I', N'dependent clause                                            ', 1, N'A dependent clause is a clause with a matrix head. 
Usually dependent clauses are subordinate clauses, but discourse clause are often main and dependent.

', N' ', NULL, N'2017-06-01', N'                                                            ', 73);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (346, N'I', N'dependent component                                         ', 1, N'a dependent component of a structure is the structure of one of the dependents of the head of the structure. A structure with 4 dependents has 5 components: the head conponent (not a structure) and 4 dependent componnts (structures). The whole structure is the matrix of the dependent component. Every word (member) of the structure is in one and only one of the components. Each of the components has a function in the structure. The dependent components each have a single function, but the head component has a head component set consisting of one, two or rarely 3 functions that come from the head specifier of the dependent reports.
', N' ', NULL, N'2017-05-31', N'                                                            ', 74);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (419, N'I', N'dependent component function                                ', 1, N'The dependent component function is the same as the dependent function
	except that it is from the perspective of phrase components instead of from connection partners (two words).
	', N' ', NULL, N'2017-06-08', N'dependent function                                          ', 75);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (423, N'I', N'dependent component head function                           ', 1, N'The dependent component head component function (report.rephfunc, also called the report head specifier) is an attribute of the report (of a connection)
	that describes how the head is conceived of as  functioning in the relation,
	and generally, but not always, matches the lexical category of the head.
The six dependent comonent head component functions are: verbal, prepositional, substantival, adjectival, adverbal and rarely conjunctive.
The tricky part of the dependent component head component function is that it refers to the head but is really an attribute of the dependent.
Instead of having A head component function, heads have head component funciton sets because different dependents may have different dependent component head component functions (max 3)
Note that the column gnt.DHCFUNC stands for default head component function, not dependent head conponent function (gnt.REPHFUNC).', N' ', NULL, N'2017-06-08', N'report head specifier                                       ', 76);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (387, N'I', N'dependent direct discourse structure                        ', 1, N'dependent direct discourse has a discourse control word as the head of its matrix. The discourse is direct, meaning that the persons of the original speaker are retained.
', N' ', NULL, N'2017-06-02', N'                                                            ', 77);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (375, N'I', N'dependent discourse                                         ', 1, N'Dependent discourse is a discourse structure (direct or indirect) whose matrix head is the discourse control word.', N' ', NULL, N'2017-06-02', N'                                                            ', 78);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (418, N'I', N'dependent function                                          ', 1, N'Every connection has one of four dependent functions: substantival, adjectival, adverbial or conjunctive.
Dependent function is a property of the grammatical relation.', N' ', NULL, N'2017-06-08', N'                                                            ', 79);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (388, N'I', N'dependent indirect discourse structure                      ', 1, N'dependent  indirect discourse has a discourse control word as the head of its matrix. The discourse is indirect, meaning that the persons of the original speaker changed to the perspective of the quoter.

', N' ', NULL, N'2017-06-02', N'                                                            ', 80);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (284, N'I', N'dependent main clause                                       ', 1, N'A dependent main clause is a clause (VP with a finite head) that lacks a subordinator or relative or relative interrogative pronoun) but has a head. Discourse clauses are the most frequent dependent main clauses. Most dependent main clauses are substantival. They may be parenthetical (adverbial) but never adjectival. They may be epexegetical modifiers of substantival heads.

SELECT dfunc,acfpair,grel,report,count(*) FROM gnt WHERE claustyp=''M'' AND hdptr>0 GROUP BY dfunc,acfpair,grel,report

', N' ', NULL, N'2017-05-31', N'                                                            ', 81);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (47, N'I', N'dependent structure                                         ', 1, N'A dependent structure is a structure whose head has a head, although the head is in the structure and the head of the head is not.
Every dependent structure is a dependent component, and every dependent component is a dependent structure.
All structures except independent structures are dependent structures.', N's', NULL, NULL, N'                                                            ', 82);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (286, N'I', N'dependent subordinate clause                                ', 1, N'Most independent clauses are main ( 2264), but a small number have subordinators (4).

Dependent clauses have two dimensions:
3 Functions: substantival, adverbial, adjectival
4 Forms: main or substarter (relative, interrogative, subordinator).
Clauses of each of the 12 possible kinds occur.
The comprehensive term for non-main clauses is non-main. 
There is no synonym, and certainly subordinate or dependent clause is not a synonum for non-main clause.

SELECT a.dfunc,a.claustyp, count(*) FROM gnt a WHERE a.periodcmpl=1 AND a.class=''f'' GROUP BY a.dfunc,a.claustyp
formal				\functional							B-adv	J-adj	S-substant
SCLAU  with subordinator							684	43		282	
RCLAU  with rel pronoun								17		251	165
QCLAU  with interrog pronoun or Q subordinator	2		1?		59
MCLAU  without any of the 4 subordinator marks	58		43		468
', N' ', NULL, N'2017-05-31', N'                                                            ', 83);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (282, N'I', N'dependent subordinate clause fragment                       ', 1, N'A dependent subordinate clause fragment is a subordinate clause that is a discourse structure but the subordinator is not the complementizer OTI.
There is only one instance: MK 9:23. see sqlnum=2016 for definition of dependent discourse fragment.
', N' ', NULL, N'2019-11-18', N'                                                            ', 84);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (97, N'I', N'dependent-head pair                                         ', 1, N'An head-dependent pair is a head and its dependent with its identified grammatical relation.
When all the gramatical pairs from an independent word down to all its terminal words are joined, they form an independent structure.
', N's', NULL, NULL, N'head-dependent pair                                         ', 85);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (465, N' ', N'dependent/independent unit                                  ', 1, N'The independent unit has no higher unit (verb) above it and has no indent (left margin) in the unit diagram.
The dependent unit has a single unit one indent level above it that is the head unit. Usually it is obvious but occasionally needs to be disambiguated with an up or down arrow.', N' ', NULL, N'2019-05-11', N'                                                            ', 86);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (53, N'I', N'deponent                                                    ', 1, N'All simplexes are either ACTIVE  (873, 90%), SEMIDEPONENT (ERCOMAI,GINOMAI), MIDDLE DEPONENT (73, 8%) or passive DEPONENT (18, 2%). However two active simplexes are VIRTUALLY PASSIVE DEPONENT (FOBEW, ZJMIOW). (So there are four kinds of deponents: middle semideponent, middle deponent, passive or virtually passive deponent.) All lexemes of middle or passive or virtually passive deponents or semideponents are like the simplex (may not become active). However lexemes of active simplexes may be middle deponent.

All inflections of passive deponents are passive. All inflections of middle deponents are middle or passive. There are a number of active lexemes that have only passive or middle occurences, but these are mere distribution coincidences, not a properties of the lexeme.

The term voice applies to occurrence, lexeme or simplex. Both lexemes and simplexes have voices and are not always the same as eachother. (And of course occurrence voice is not necessarily the same as lexeme voice or simplex voice unless they are passive).

85% of all occurrences belong to active lexemes. 7% of all occurrences belong to the two middle semideponents. 5% of all verb occurrences belong to middle deponents, and 2% of all verb occurrences belong to passive deponents. Interestingly only 12% of occurrences are middle and only a third of those are real middle (i.e., from active lexemes) Of the 875 active lexemes, only 107 allow real middle occurrences. 

All middle deponent or semideponent lexemes (7% 2%) come from middle deponent simplexes.  4% are middle deponents from active simplexes; 1% is passive deponent from active simplex. 2% is middle deponent from passive simplex.

A lexeme is a middle or passive deponent if its lexeme has lemvoic=M/P. Obviously transitive middle/passive lexemes are deponents. But intransitive deponents could be such merely because the text is limited. Like FOBEW/ZJMIW they might be active but only happen to occur as passive/middle in the NT.

There are 1030 compound lexemes. 

SELECT l.lemvoic,c.descr100,ROUND(count(distinct l.sslemma),0) as pct,MIN(l.sslemma),MAX(l.sslemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.sslemma=l.sslemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.sslemma=l.lemma GROUP BY c.valord,l.lemvoic,c.descr100
SELECT l.lemvoic,c.descr100,ROUND(count(distinct l.sslemma)/9.69,0) as pct,MIN(l.sslemma),MAX(l.sslemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.sslemma=l.sslemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.sslemma=l.lemma GROUP BY c.valord,l.lemvoic,c.descr100

SELECT l.lemvoic,c.descr100,count(*) as cnt_occur,ROUND(count(*)/289.23,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR five_deponent_distrib

SELECT count(*) FROM gnt WHERE lxclass=''V'' AND lemma+lexart in (sele lemma+lexart FROM lexemev WHERE lemvoic=''A'')
*24591
SELECT count(*) FROM gnt WHERE lxclass=''V'' AND voic=''M'' AND lemma+lexart in (sele lemma+lexart FROM lexemev WHERE lemvoic=''A'')
*1163
SELECT count(*) FROM gnt WHERE lxclass=''V'' AND voic=''M''
*3365
SELECT count(distinct sslemma) FROM gnt WHERE lxclass=''V'' AND voic=''M''
*195
SELECT count(distinct sslemma) FROM gnt WHERE lxclass=''V'' AND voic=''M'' AND lemma+lexart in (sele lemma+lexart FROM lexemev WHERE lemvoic=''A'')
*107
SELECT count(distinct sslemma) FROM gnt
SELECT count(distinct sslemma) FROM gnt WHERE lxclass=''V''
*969
SELECT count(distinct sslemma) FROM gnt WHERE lxclass=''V'' AND lemma+lexart in (sele lemma+lexart FROM lexemev WHERE lemvoic=''A'')
*875
SELECT a.* from lexemev a,lexeme b WHERE a.sslemma<>a.lemma AND b.sslemma=a.sslemma AND b.sslemma=b.lemma
SELECT b.lemvoic,a.lemvoic,count(*) from lexemev a,lexeme b WHERE a.sslemma<>a.lemma AND b.sslemma=a.sslemma AND b.sslemma=b.lemma GROUP BY b.lemvoic,a.lemvoic
SELECT b.lemvoic,a.lemvoic,count(*) from lexemev a,lexemev b WHERE a.sslemma<>a.lemma AND b.sslemma=a.sslemma AND b.sslemma=b.lemma GROUP BY b.lemvoic,a.lemvoic
SELECT * from lexemev WHERE NOT EMPTY(lxprefix)
SELECT lexemev
BROWSE last
SELECT * from lexemev WHERE sslemma<>lemma
*1030
SELECT b.lemvoic,a.lemvoic,count(*),ROUND(count(*)/10.3,0) as pct from lexemev a,lexemev b WHERE a.sslemma<>a.lemma AND b.sslemma=a.sslemma AND b.sslemma=b.lemma GROUP BY b.lemvoic,a.lemvoic
', N' ', NULL, NULL, N'                                                            ', 87);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (450, N' ', N'determinant                                                 ', 1, N'A determinant is one of the (necesssary) licensing conditions (or factors) of some set which together is sufficient to determine a construction, particularly a report.
Since a determinant does not determine the construction by itself, the term determinant itself is awkward.
Generally there is no single sufficient condition for a construction, and often there are more than one (minimum) set of sufficient conditions. 
If a and (b or c) is a sufficient condition, then b might not be a necessary condition (licencing), but it is always part of a licinsing condition (b or c).

a determinant is a member (factor, condition, value in a column) of a determining set of factors which together determine a result, particularly a construction.The term determinant is particularly applied to the factors (such as the lexical determinants) used to derive the report (and hence grammatical relation) programmatically in order to demonstrate the internal consistency of the whole coded/attributed system and the fact that its conditions are explicit and not inutitive only.

17Mar2012
A licensing condition/factor or set is a condition or set of conditions that are necessary for a result. If the factor/condition(s) are not present, then the result cannot happen.
A determinant (determining factor) is a member of a set of conditions that are sufficient for a result. If the factor/condition(s) are present, then the result must happen.
A minimum determinant is a member of a minimum set of conditions that are sufficient for a result.
Any determinant that is not part of a minimum set is necessary and actually a licencing factor, but it is often not easy to distingush between licencing factors and minimum determinants.
There may be more than one minimum set of determinants.
There may be complex chains of dependency within a minimum determinant set.
For this reason, all determinants are also called licencing factors generally, even if they are minimum determinants.
Another complication is that frequently licensing factors are not even be sufficient by themselves.






The determinant falls under the topic of necessary and sufficient conditions, which is called licencing. Licencing is a big part of functional grammar in which the grammatical relations are largely derived from lexical attributes, according to Trask. The reason that these lexical attributes/factors are called licensing is because they are necessary (permit) but not individually sufficient (cause) to determine the grammatical relation. The inventors of the licencing term do not want to overstate the force of the factor. However, NTFG rejects the licencing terminology as inadequate. In science the term determinant is regularly used for one of a set of causal agents that together determine an outcome, even though any one of them by itself is insufficient to determine it. While it is true that each individual determinant is insufficient to determine the grammatical relation, the set of determinants IS sufficient to determine the grammatical relation. Therefore determinants (as a set) are indisputably more than mere necessary licencing factors. As a set they are sufficient. It is inappropriate to take the determinant out of the context of ithe determinant set and thus reduce its force. Therefore, the name determinant is a better descriptor than licencing factor for the derivation of grammatical relations.', N' ', NULL, N'2012-02-07', N'                                                            ', 88);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (54, N' ', N'determiner                                                  ', 2, N'The determiner in Greek is the article by itself.
That is why the Greeks made the article into a class by itself, even though it is a pronoun, and classical grammar did not invent a class called determiner. 
Determiners are important in English because they make the head definite, although proper nouns are definite without determinates. 
However Greek grammars based on modern English models have now started importing the English determiner class into Greek where it is not particularly useful, based on the prestige of English grammar theories.
There are many proofs that determiner in modern Koine grammer is a bogus class, e.g. no 2 such grammars give an exhaustive or the same lists of lexemes.
Typical words in Greek that would be determiners on the English model are EKEINOS, OUTOS and the possessive pronouns. However, these words almost always require the additional presence of the article in Greek (even though they are ignored in the translations). And so the determiner class is vertually redundant to the class of articles. There are a few constructions in which the head is definite but anarthrous and not proper. But they are so rare that it is not worth making a class out of the facilitators.

Following modern English grammar norms, modern Greek syntax models seem intent on identifying determiners (to make substantival syntagmas definite).
They are very big in English grammar.
However, I have not seen an argument explaining why they are particularly important in Greek Grammar.
The factor that renders the category unimportant is that predicate position attributives like ALL or demonstratives generally require the article also.
So most definite syntagmas are articular in Greek, even though their translations are not in English.
So any proper noun (other than a people group) or any articular head is definite.
And most definite
And if that is not adequate,
	then probably the heads of determiners can be anything with
		1.	upper case, except people groups, IOUDAIOS
		2.	articular
		3.	with a pronominal attributive modifier
		4.	with a pronadj attributive modifier like number or quantifier (many, all, none) or personal (my)
		5.	with a possessive pronoun (although these too normal also have the article in Greek, unlike in English)
			(or sometimes these are called specifiers instead of determiners).
		I need to study the justification for determiners/determinants

Here is a list of frequence of anarthrous and articular heads of second position pronouns/adjectives that generally qualify as determiners:		
SELECT b.lemma,a.art,a.artp,l.predpos,count(*),MIN(b.gntnum) from gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND b.lexart=l.lexart AND l.predpos$''PB'' AND a.gntnum=b.hdptr AND b.dfunc=''J'' GROUP BY b.lemma,a.art,a.artp,l.predpos

', N's', NULL, NULL, N'                                                            ', 89);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (384, N'I', N'direct call discourse                                       ', 2, N'direct call discourse is one of the 12 kinds of discourse.
It refers to the predicate complement of a call verb "Jesus, who is called the Christ".
', N' ', NULL, N'2017-06-02', N'                                                            ', 90);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (58, N'I', N'direct discourse                                            ', 1, N'
The discourse control verb or word involves speach or perception, including thought, feeling and belief.
All writing, including scripture, is discourse from the author to the reader.
However, in the syntax context of the GNTGC, formal discourse (also called reported speach) is limited to structures controled by a discourse verb or word.
Normally the discourse structure and discourse control verb are in the same independent structure (isn).
But independent discourse extends beyond the independent structure in longer passages.
Discourse control verbs in the first person are more tenuous somehow and possibly parenthetical.
UBS capitalizes internal direct discourse (even with OTI), but not if it is governed by first person.
(see report=DPRN1, DPRN2)

Discourse is also known as reported speach.

Discourse is governed by a verb or word of speach/communication, though or perception.
It is also called reported speach.  Constituent grammarians sometimes refer to it as content clauses.
Infinitival discourse is always indirect (probably).
Fragment discourse (nonverbal) is always direct.
Subordinating conjunction clauses or main clause (including discourse) depend on the presance or absence of a subordinating conjunction SCONJ.
Indirect clausal discourse is always dependent. (Main clause discourse is always direct) (sqlnum=276)
But direct clausal discourse may be main or non-main.
Most discourse starts as dependent discourse in one isn, governed by a discourse control verb or word.
If the same discourse continues into a subsequent isn, it is continuation discourse (extended discourse).
Continuation discourse is always direct independent discourse, usually main.
Direct discourse in the same isn with the discourse control verb is always dependent  discourse.

English must strictly distinguish between direct and indirect discourse and cannot mix the two ever.
Koine Greek preferred direct discourse over indirect more than English does, and sometimes mixed the two within the same discourse structure.
Greek punctuation has two punctuation systems for indicating dependent direct discourse: the semicolon (NA27) or the Capitalization within the same sentence and isn (UBS4, TR).

English indirect discourse has these signals, besides the lack of quotes:
1. that (subordinating conjunction)
(However modern English has another indirect syntax without the conjunction, e.g. "He said he would.")
2. change of tense from the original speaker to the reporter perspective.
3. change of pronominal person from the original speaker to the reporter perspective.

Greek can use OTI (that, subordinating conjunction) with either direct or indirect discourse as a complementizer (subordinating conjunction) in addition to its causal adverbial function.
A primary translator mistake is to assume that OTI must be translated as indirect discourse.
Greek may also use EI (whether) with an interrogative direct discourse, which English would only use in indirect.
Conversely, the omission of the subordinating conjunction in Koine is a good indication of direct discourse, unlike in English.

Greek may change from indirect to direct in midsentence or in a dependent clause, which English cannot tolerate.

Greek almost never changes tense for indirect discourse to indicate the reporter''s perspective, as English must.  Retension of original tense is no sign of indirect discourse in Greek.

Greek direct discourse always retains the pronominal person perspective of the original speaker as English does and it always changes to the reporter perspective in indirect discourse as English does.  The clear retention or change of personal perspective determines direct or indirect speach regardless of the presence or absence of subordinating conjunctions.  However in many of the dependent discourse clauses, the two perspectives are the same and the direct/inderect decision is indeterminate.  Traditionally those cases are decided arbitrarily on the bases of the presence or absence of the subordinating conjunction after the English or Latin pattern.  
', N'?', NULL, NULL, N'                                                            ', 91);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (381, N'I', N'direct discourse with licensed discourse control verb       ', 1, N'"direct discourse with licensed discourse control verb" is one of the 12 types of discourse structure (discstruhd.disctyp2=d) in which the structure head is direct discourse (report=DD)
	and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
39% of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
	', N' ', NULL, N'2017-06-02', N'                                                            ', 92);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (383, N'I', N'direct epexegetical or this cleft clause                    ', 1, N'"direct epexegetical or this cleft clause" is one of the 12 types of discourse structure (discstruhd.disctyp2=X) in which the structure head is direct discourse (grel=EPEX, TCLFt)
	and main clause and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
5% of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
	', N' ', NULL, N'2017-06-02', N'                                                            ', 93);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (385, N'I', N'direct nominative appositive of oblique head                ', 1, N'"direct nominative appositive of oblique head" is one of the 12 types of discourse structure (discstruhd.disctyp2=a) in which the structure head is direct discourse (report=APPD)
	and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
0%+ of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
	', N' ', NULL, N'2017-06-02', N'                                                            ', 94);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (386, N'I', N'direct quote marked by a quote article                      ', 1, N'The direct quote mark is an article with report=AQ or AC.', N' ', NULL, N'2017-06-02', N'                                                            ', 95);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (382, N'I', N'direct subject of a passive discourse control verb          ', 1, N'"direct subject of a passive discourse control verb" is one of the 12 types of discourse structure (discstruhd.disctyp2=s) in which the structure head is direct discourse (report=SUBJD)
	and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
3% of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
	', N' ', NULL, N'2017-06-02', N'                                                            ', 96);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (372, N'I', N'discourse                                                   ', 1, N'Discourse is one of the four main branches of GNTGC: 1.) morphology, 2.) syntax and hierarchy, 3.) discourse, 4.) referencing

The three main kinds of discourse are DIRECT (48%), INDIRECT (39%) and EXTENDED (13%) (see disctyp). All three are controled by a licensed discourse control word, which is usually but not always a discourse control verb. The discourse control verb of direct and indirect disourse is a superior of the of the discourse (words), but the discourse control word of extended discourse is in a previous independent structure. Extended discourse consists entirely of independent structures. Denpendent and independent discourse structures are entirely dependent components of the discourse control word structure. Only some members of the discourse structures may be manually excluded with qnot1/2/3.

The three discourse types are broken into 12 subtypes (disctyp2.dbf), which are in turn broken into 37 disctyp2-report combinations (see view.view=discours_distrib under prk1view=109).

Discourse occurs within discourse sometimes, up to four levels deep (rare).  The four levels of discourse are displayed for the entire coded NT in disc_view from view.comment where disctribtyp=161 (alternately from tempdbf2/tempdbf2a from disc.prt). Unlike English, Greek direct discourse may have the complementizer or other subordinator. Main clauses are direct, but subordinate clauses also default to direct unless there is a person change from the perspective of the speaker, and infinitival discourse is indirect. Indirect relative clauses are often indirect discourse; about 10% of subordinate discourse clauses are direct. Most discourse is finite, and most of the rest is indirect infinitival discourse.

Discourse is generally the object of speach or perception (including thinking) and is generally accusative if direct or indirect. The entire set of words controled by one discourse control word is called a discourse expression. It is not necessarily a structure, even if it included the head, which it does not, because it may span independent structures and may lack some subordinates.

The majority of discourse has a direct or indirect discourse report or is an independent extension, but a 15% of discourse is epexegetical, this-cleft or call complements. Normally extended discourse shares a control word with direct or indirect discourse. However rarely it does not if the control word is in an uncompleted sentence or if NU has edited the periods so as to cut the epexegical discourse into a different sentence as in Romans 10: 8 and 9 where OTI cannot be not taken as a subordinator.

Normally discourse control verbs are licensed by hlemrepsem with reports involving DD or ID or CAL.
SELECT * from gnt WHERE lxclass=''V'' AND gntnum in (sele discexpres FROM disc) AND NOT lemma in (sele lemma FROM hlemrepsem WHERE report=''DD'' OR report=''ID'' OR ''CAL''$report)
SELECT claustyp,report,count(*) FROM gnt WHERE class=''f'' AND (report=''DD'' OR report=''ID'') GROUP BY claustyp,report
', N' ', NULL, N'2017-06-02', N'                                                            ', 97);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (1, N'I', N'discourse control verb                                      ', 1, N'a discourse control verb is a discourse control word that is a verb. Most discourse control words are verbs.
', N' ', NULL, NULL, N'                                                            ', 98);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (390, N'I', N'discourse control word                                      ', 1, N'a discourse control word is the matrix head (like LEGW) of a dependent discourse structure, like dependent direct or indirect discourse. It is usually a verb, but may be something else like the noun MARTUS. The discourse control verb is the matrix head of the discourse structure. The head of the dependent discourse structure is a dependent of the discourse control verb.
discourse control word
	dependent discourse structure head

The discourse structure head is in and head of a discourse structure, but the discourse control verb is not in the discourse structure because it is above it. The discourse structure is usually a VP also; however the discourse structure head verb and the discourse control verb are parent and child.

Discourse control words head the dependent direct or indirect discourse. However they also often control independent discourse strcutures in subsequent sentences or clauses that are not its subordinate.  Independent discourse is called extended discourse. The discourse control word controls its own dependent discourse structures and the extended discourse structures. Frequently discourse control words have only dependent discourse, but rarely do they have only independent discourse.

Discourse control words control discourse expressions, consisting of dependent direct or indirect discourse structures plus independent direct extended discourse structures.

', N' ', NULL, N'2017-06-02', N'                                                            ', 99);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (59, N'I', N'discourse expression                                        ', 1, N'a discourse expression is a set of one or more dependent discourse structures under one discourse control word, plus possibly independent extended discourse. It may be confined to one independent clause or extended over chapters.
', N's', NULL, NULL, N'                                                            ', 100);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (61, N'I', N'discourse parenthesis                                       ', 1, N'Ordinarily, a direct or indirect discourse clause (whether subordinate or main) is controlled by a discourse control verb (the matrix head of the discourse structure).  The discourse control verb is the head, outside of the discourse structures.  There are two contexts in which this order is reversed:
1. first person discourse control verbs. (NU treats the capitalization different here).
2. discourse control verbs that follow the discourse (parenthetically) or are embedded in it parenthetically.
', N's', NULL, NULL, N'                                                            ', 101);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (60, N'I', N'discourse structure head                                    ', 1, N'a discourse structure head is a the head of a discourse structure and the dependent of a discourse control word.
The discourse structure head is not called the discourse control verb even if it is a verb. The discourse control word and the discourse structure head have a head-dependent relation.
', N' ', NULL, NULL, N'                                                            ', 102);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (62, N'I', N'discourse structures                                        ', 1, N'A discourse structure is a phrase that is considered direct or indirect discourse and is headed by a single discourse control word, usually a verb of communication or perception.
There are 12 kinds of discourse structures (see view disc, discstruhd)
SELECT d.disctyp,c.descr100,d.disctyp2,d.descr,d.cnt,d.pct FROM disctyp2 d,codes c WHERE c.code=d.disctyp AND c.colnam=''DISCTYP '' ORDER BY d.roword INTO CURSOR discourse_distrib
', N's', NULL, N'2019-11-21', N'                                                            ', 103);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (393, N'I', N'distal dependent                                            ', 1, N'A distal dependent  (b) of a distal head (a), two occurrences in the same GNT sentence, identifies has an implicit head-dependent relation as given by corresp.dbf where prox=2,3.
(In corresp, gntnum=distal head and subgntnum=distal dependent  where prox=2 or 3)
The distal relation contrasts with the proximal dependent, which occurs whether the head is a conjunct or not. (a.gntnum=b.hdptr),
	(which occurs in corresp as gntnum=proximal head and subgntnum=proximal dependent where prox=1).
A common example of a distal dependent is a noninitial conjunct that is explicitly (technically) asyndeton but distally (actually) syndeton because the initial conjunct is articular.




between a conjunct (head with kaigrp>0 and dfunc<>C) and a dependent of a  conjunct sibling.

with the conjunct siblings of the proximal head. Every head is a proximal head. The proximal head-dependent relation is indicated in GNTGC by (a.gntnum=b.hdptr). However, the distal head-dependent relation is given as corresp.gntnum, corresp.subgntnum in one row.
', N' ', NULL, N'2017-06-03', N'                                                            ', 104);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (397, N'I', N'distal head                                                 ', 1, N'a distal head of a dependent is a partner in an implicit head dependen relationship. The distal head is a conjunct sibling of the proximal head of the dependent. Distal heads and dependents are part of the distal hierarchy which identifies implicit head-dependent relations within coordinate constructions.
', N' ', NULL, N'2017-06-03', N'                                                            ', 105);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (392, N'I', N'distal hierarchy                                            ', 1, N'Distal hierarchy is a GNTGC provision to identify implicit head-child relations.
Distal hierarchy is a set of relations between words and the dependents of their siblings to share those siblings that are in the same coordinate construction. 

For example the DO of a finite verb is frequently understood to be also the elliptical DO of later coordinated sibling finite verbs. The DO is thus the proximal dependent of the first verb and the shared dependent or distal dependent of of the later verbs. This implicit relation is part of brachiology (a shortened form of expression), like ellipsis, in Greek.  The usual proximal dependency is programmed as a.gntnum=b.hdptr, but the distal relation is indicated by distldep and distlsub and stored in corresp.dbf with prox=2.

If the ellipsis is a head then it must be supplied because omitting it would leave the dependents hanging without a parent for relations. However if the ellipsis is a dependent, It is rarely supplied as a matter of policy because its omition does not impede the head-dependent pairs needed for the structure.


', N' ', NULL, N'2017-06-03', N'                                                            ', 106);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (65, N' ', N'domain                                                      ', 1, N'Domain = subset of a set of inflections well defined by attributes (also may be called a subdomain)
	within a larger well defined set of inflections.
Essentially a domain must partition a well defined set of inflections
	so that each inflection of the main well defined set falls in exactly one of the well defined domains
	(sometimes there are only two domains, in or out).
For example the domain aug=a is indicative historic (imperfect,aorist,pluperfic:  mood+tens=II,IA,IL)
The domain ppart=6 (sixth principal part) is passive aorist or future (tense+voice= FP or AP.)
Aspect=completed is perfect or plusperfect (tens=R or L)
class is a domain of lxclass. (e.g. lxclass contains class=f,p,n)
lxclass is a domain of category. (e.g cat=B includes lxclass=B,I,T)
The nonindicatives are broken into only 10 nonindicp domains (see ppart.dbf) instead of the full 18 tens-voic of indicative.
The verb PEIQW is divided neatly into 3 semantic-parsing domains (see lexemev.comment under lexeme.lemma=''PEIQW ''.
Standardized, contextual and lemma are the three domains of inflections in infl (stdm=S/N/s).
Essentially any column or set of attribute or key columns on an table of inflections forms the basis for domains in a partition.

', N's', NULL, NULL, N'                                                            ', 107);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (70, N' ', N'dwarf mlemma                                                ', 1, N'A dwarf mlemma is a verb morphological mlemma like OIDA that is not principal part 1 (not ending in W, MAI or MI) and different from the semantic lemma.

There are two kinds: lexical standard and not.
If the dwarf mlemma is not standard, there is another standard of the same principal part that is in the semantic lexeme, i.e. this dwarf mlexeme stands for an alternate form of the principal part.

SELECT * from parsedinfl WHERE mlemml=''L'' AND lxclass=''V'' AND not  ''W '' $mlemma AND NOT ''MI '' $mlemma AND NOT ''MAI ''$mlemma AND NOT lemma in (sele lemma FROM lexeme WHERE foreign=''F'') AND lemma<>mlemma INTO CURSOR temp1

SELECT * from temp1 WHERE stdl<>''S'' AND NOT lemma+ppart in (sele lemma+ppart FROM parsedinfl WHERE pplemml=''L'' AND stdl=''S'')


', N' ', NULL, NULL, N'                                                            ', 108);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (71, N' ', N'edge                                                        ', 1, N'An edge is the diagonal line that joins the partners of a head-dependent pair in the tree diagram. The edge is labeled with the grammatical relation of the pair. The edge is also called a diagonal relation line or an arc. The ends of the edge/arc are nodes, corresponding to the partners. In a word grammar tree, unlike the constituent structure diagram, the node is always a word. Therefore the grammatical relation label the be associated with the dependent node/word rather than with the (diagonal) edge.


', N's', NULL, NULL, N'                                                            ', 109);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (329, N'I', N'elliptical supplied verb                                    ', 1, N'An ellipsis is a word that is implied or understood but not expressed. 90% of ellipses are finite verbs. GNTGC supplies the elliptical word because it is a relational grammar. It needs a head and dependent word pair to express a grammatical realtion or component funciton in the structure.  About 60% of the ellipses are link verbs EIMI supplied for nominal clauses. Most of the rest are clones of an existing verb in the context that need another clause to properly express the groupings of grammatical relations.  Some people think that supplying the ellipsis is eisegeting. These people should just regard the supplied ellipses as nodes to organize phrases to way that any constituent grammar does. GNTGC is a word grammar and all the nodes are words, but the elliptical supplies are elliptical nodes. The nodes are an organizational necessity in a functional grammar. Ellipsis is a word economy. It is practiced in English, but more extensively in Greek.  

To supply the ellipsis, the original GNT is extended by adding elliptical occurrence rows. Less than 2% of words are supplied, but about 11% of finite verbs are supplied. Only elipses required for organization are supplied. Frequently Greek leaves subjects and direct objects understood. Such ellipes are not supplied because they are not needed to explain the verb. GNTGC furnishes a fixed set of reasons (eljust) explaining why each ellipsis was supplied.

Ellipsis comes from the Greek meaning "leaving in" The word is left in the mind or mount of the writer/reader, but not expressed explicitly. The elliptical word is implicit. Most ellipses are forms of the verb EIMI in the nominal clause. Most of the remaining ellipses are merely a word that is borrowed from the context for a second use. It lingers in the hearers mind. This is not eisegesis. Ellipsis is so much more common in Greek that the ellipsis often needs to be supplied for the translation to become good English. Ellipsis never needs to be suplied to complete the sentence or expression. Supplying ellipsis never implies that the word is missing or should be there. The reason GNTGC syntax supplies the ellipsis is because it is needed in order to identify the grammatical relation of some explicit word or words. 
', N' ', NULL, N'2017-05-31', N'                                                            ', 110);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (75, N' ', N'enclitic                                                    ', 1, N'The enclitic is one of the inflections (in enclitics.dbf) that is usually postpositive (but not always, e.g. TI\S) whose standardized (default) inflection is unaccented but which (unlike the proclitics) causes a throwback accute on the ultima of previous oxitone or perispomenon or proparoxytone word, and which itself may take a non-throwback accent (proclitics also take non-throwback accents).
 
 Words
 A	clitics
 	1	proclitics 			ge pote pou pws te tis
 	2	metaclitics
 		a	enclitics		oblique egw and su, pres finite EIMI except EI, fjmi, fjsi, fasi
 		b	unenclitics		paroxytone e/sti and perispomenon so~u
 B	nonclitics all words except clitics
 
 SELECT class,lemma,LEFT(mword,20) FROM parsedinfl WHERE iacctyp$''IEe'' GROUP BY class,lemma,LEFT(mword,20)
*29 unaccented inflections are metaclitic in 10 lemmas.
25 lemmas are metaclitic incluing TI/S, but 4 have both metaclitic and non clitic inflections.', N's', NULL, NULL, N'                                                            ', 111);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (76, N'I', N'etymology of the word ellipsis                              ', 1, N'Many (probably most) people think that ellipsis means the word that is "left out". They think that the "e''" in ellipisis means "out" like the "e" eject (from the Latin root e meaning out").   These thoughts are completely mistaken.
On the contrary, the el in ellilpsis is the crassis form of EN (meaning "in"), 
(And LIPSIS comes from LEIPW, to leave).
That''s why the "L" is doubled.
The word that the pseudoetymologists are thinking of is eclipse (where the light is left out or the body is invisible).
Ellipsis means quite literally "left in", the exact opposite of "left out".
Left in what?
The mouth (the mind).
What is left in the mind?
The implicit word.
The "im" in implicit is etymologically the same "el" in ellipsis.
Elliptical means implicit.
The author, using literary word economy, left the word implicit (unexpressed) (still in his mouth/mind)
	because he believed that the reader/hearer
	was capable of understanding and supplying the word from context to complete the idea.
Of course the word that is left in the mind is also left out of the expression. But that is not what the term refers to.

The opposite of ellipsis is expression (the thought is pressed out of the mouth).
The ellipsis is the word that is NOT expressed, that does not come out in written form.
Since it was the author''s intent that the discerning hearer understand the word,
it is the grammatical analyst''s job to identify the word as it involves grammatical relations.

Although it is absolutely essential to take stringent precautions to avoid abuse of ellipsis, the literal hermeneutic, to the extent that it is hostile to ellipsis, is hostile to the whole Greek habit of  language usage.
The legitimate hostility of literalism to eisegesis does not justify literalism''s hostility to ellipsis in general.
The analysis of grammatical relations as a preliminary to exegesis necessarily involves some interpretation, which some theologians or other will sometimes object to. This cannot be entirely avoided, with or without ellipsis. However, given the ubiquity of ellipsis, to avoid the use of ellipsis in Greek syntax is to handicap syntactical understanding severely.  The price is too high. The avoidance of all ellipsis in order to guard against eisegeses, is like avoiding eating all fat to avoid accumulating body fat. But some types of fat intake are good and necessary for health. It is harmful overkill based on one-dimensional thinking.

', N'?', NULL, NULL, N'                                                            ', 112);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (315, N'I', N'exclamatory                                                 ', 1, N'exclamatory main clauses or fragments are one of the 4 types of main clause or fragment types, 59% declarative, 34% imperative and 7% interrogative and rarely exclamatory.
Exclamatory main clause VPs or fragments contain interrogative pronouns like POSOS or WS "how great!"
Less than one persent of main clauses or fragments are exclamatory.

SELECT mclauftyp,fragment,claustyp,COUNT(*),round(COUNT(*)/54.45,0) FROM gnt WHERE mclauftyp>'' '' AND periodcmpl=''P'' GROUP BY mclauftyp,fragment,claustyp
', N' ', NULL, N'2017-05-31', N'                                                            ', 113);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (77, N'I', N'expression                                                  ', 1, N'An expression is any group of words in the NT organized by some means.', N' ', NULL, NULL, N'                                                            ', 114);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (374, N'I', N'extended discourse                                          ', 1, N'extended discourse is a set of discourse sentenses that constitute a continuation of a discourse structure from a previous sentence. Extended discourse is independent and direct, not indirect.', N' ', NULL, N'2017-06-02', N'                                                            ', 115);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (436, N'I', N'finite verb                                                 ', 1, N'The FINITE VERB, also called PERSONAL VERB or PRONOMINAL VERB or CLAUSAL VERB, as opposed to a verbid (infinitive or participle), is a compound lexeme containing both a verb stem and a nominative pronominal ending (morpheme). Unlike the English verb, the Greek verb contains both nominative pronominal subject and predicate and thus forms the natural head of the main clause VP which supplies all independent clauses except fragments. In the Greek system the verb often lacks a separate explicit subject, and if one does occur, it is epexegtical to the pronominal subject component, similar to the nominative pendant. This subject component of the pronominal verb forms the natural basis for making the subject depend on the verb in the constituent structure and CG syntax as opposed to the typical subject-predicate sentence definition and systax of diagramming systems like Reed Kellog and Accordance.

 
', N' ', NULL, N'2017-05-31', N'                                                            ', 116);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (78, N' ', N'foreign key                                                 ', 1, N'Foreign key (FK) is a column or set of columns in a child table. FK corresponds to a parent column or set of colums of a different table (source) that is/are UK 
	or that is one nonUK  parent/source column with vvtyp=Q
vvtype is an attribute of fcolnam, not colnam, although it can be put in colnam.dbf because that excludes child vvtype when the child is same-name with a parent in a FK relation..
11Feb21 I am changing my terminology once again.
FK, child, parent , parent-child relations includes both same-name and alias, both keyed and unkeyed, 
	both selfjoins (alias) and valid value relations and extensions, both immidiate and mediated, both 1-col and multi-col..
(23Jan22 this is too confusing to have an unkeyed FK (a non UK key: vvtype=q). FK should be keyed and a subset of VV child. vvtype=q should be a vv child but not a FK. Key should be synonymous with UK.


When the FK=hdptr, the child is called the dependent and the selfjoin parent is called the head
A mediated xref version with superiors occurrs with hierpair.
A mediated xref version with distal head occurs with corresp

The two purposes of FK
1 valid values of the FK
2 inheritance of the parent attributes by the child table/entity/UK.
A relational data base (RDB) is organized into tables, grids of  columns and rows. 
The tables and columns are named but rows(records) are numbered sequentially from the top. Each cell contains a value, a column-named attribute of the row.
A set of columns in a table whose values are unique per row in the table is a UNIQUE KEY (UK) of the table.

A FOREIGN KEY (FK) is a valid value column or set of columns in a table, called the child, 
	that matches, either by same name or alias, the value of a column or set of columns in another table, called the parent.



8Feb21 I have made some changes in definition

									UK	FK-VV ENT
Entities
1 basic parent-child APT-apt		t	t		t	same name Pp,Tt, alias Pa,Ta,Aa	
2 code parent-child C				t	t		t											344
3 unkeyed valid values-child Qq		t		t
4 one-table entities U				t			t
Non-entities
5 logical L (same definition in every table)
6 one-table nonentities O
7 two-table reusable name (non entities) R

Formerly
codes were not parent-child
vvcode=L/O/U were valid value
vvtype=C code is a regular parent table and all the code columns are valid value children.
vvtype=LN are not valid value columns.
vvtype=OU are not valid values 

A FOREIGN KEY (FK) is a column or set of columns in a table that is a UNIQUE KEY (UK) in another table.
However, each table in GC has a BASIC 1-column UK. So generally any multi-column FK has an equivalent single-column FK.
The file with the unique key is called the reference table
Reference tables are subdivided into valid value and extension tables.
A valid value table is a table that contains all valid values for a given column/attribute in the GC system but the extension table is not the valid values table for the FK.

The notable exception is codes.dbf, conceptually 240 separate valid values decode parent tables, 
	which although it does have a 1-col basic key, never uses that as a foreign in its valid values child tables.

There are 2 kinds of forein keys, same-name FK (where the two keys have the same name) and alias FK (where the two keys are aliases of each other)
The file with the foreign key is called the child table.

Each column in GC (except a few reusable columns) has exactly 1 valid values table.
If the valid value table has a UK that matches the FK, it is called a parent table
(There are also valid value tables where the UK does not match the FK or that have no child with a FK)
Parent tables are also called a lookup or decode table (if the UK is a code)
Parent tables whose UK has the same name as the table name are called master tables.
When the FK is also a UK in the child, the parent and child roles reverse in the parent-child and extension-child relations.
Foreign key maintenence is done in the normalization project by fkey.dbf and fkey.prg.
Parent-child relations may form a chain called ancestry to pass down inherited attributes from the 3rd and 4th generation.
The definitions of reference table, parent, valid values table, master table are specific in GC but somewhat fluid in the RDB literature.

The GNTGC system contains hundreds of codes. Code columns are foreign keys into the decode tables such as codes.dbf. The valid values of the codes are accessed and maintained as foreign keys by the normalization system.

The purposes of fireign keys are
1. to perform valid value tests to insure the validity of the keys and the parent-child relations, i.e., that the colums have value integrity system-wide
2. to increase the number of attributes that a child table (entity) has via inheritance and extension.

Normally entity is defined as a table in the RDB literature, but since most columns in GC are valid value columns with a unique valid value table, most columns are also entities in GC.
', N'r', NULL, NULL, N'                                                            ', 117);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (480, N' ', N'forerunner                                                  ', 1, N'the forerunner of a marker phrase is a subordinate of the phrase head that precedes the marker.
The number of forerunners is very limited per marer. Most forerunners are other markers or words before postpositives.
Normally the forerunners are siblings of the marker, but may be remote subordinates of the head or even non-member gaps.', N' ', NULL, N'2019-11-16', N'                                                            ', 118);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (79, N' ', N'form class                                                  ', 1, N'A form class a classification that requires a lexeme to belong to the class that is typical of its inflections, even if its function is sometimes or always different from its form class.  All classes in GNTGC are form classes.  An example is the word EUQUS, which has the inflectional forms of an third declension adjective even though it is used as an adverb. Similarly, the word KAI always retains its conjunction class, even when it serves as an adverb, just as AGAQOS is always an adjective even when it serves as a substantive.

Van Valin p. 12
"In modern linguistics, the determination of the category of a word is not based on its meaning but rather on its morph-syntactical behavior, i.e. the elements it cooccurs with and the morphosyntactical environment(s) it occurs in. Meaning is not irrelevant to the function of a word, but it does not reliably predict it either. The term which is used to refer to classes based on their morphosyntactical properties is FORM CLASS. ', N's', NULL, NULL, N'                                                            ', 119);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (80, N'I', N'fragment                                                    ', 1, N'fragments are independent or dependent discourse (gnt.fragment=I/D)

An independent fragment is any independent word that is not a main clause, i.e. it is independent but not finite or it has a subordinating marker.
A little over 1% of independent words are fragments. Normally they are extended discourse answers to questions.

Normally a dependent fragment is any nonverbal structure that is direct discourse or discourse subject or has a discourse quote (report=DD,SUBJD,AQ).
However Mark 9:23 is a subordinate clause fragment because its subordinator is EI, not the  complementizer OTI. see sqlnum=2016.
Direct discourse subordinator clauses with OTI are like declarative discourse complements and not considered fragments.
The direct discourse subordinator clause is a Greek construction, but not an English construction.

About half of fragments are dependent. About 6% of (dependent) direct discourse is fragmentary.

', N's', NULL, NULL, N'                                                            ', 120);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (81, N' ', N'full phrase, structure, unit, clause                        ', 7, N'full structure means a structure with dependents other than conjunctions or ART2 (however the full structure still includes its conjunctions and any ART2)
Basic structures and full structures are mutually exclusive, but there are some minimal structures, with conjunctions or ART2, that are neither full nor basic.
(full phrase/structure/clause)
While any word defines and heads a structure, the majority of them are only technically structure heads because they are not relational heads (they have no dependent to be the head of).  Likewise basic structures are only technically structures.  

*structures
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' ''
34805
*basic structures  53%
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND NOT gntnum in (sele gntnum FROM hierpair WHERE relrank>0)
     18481

*technical structures 2%
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele gntnum FROM hierpair WHERE relrank>0)
16324

*full structures 45%
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
15677', N'?', NULL, NULL, N'                                                            ', 121);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (21, N' ', N'function                                                    ', 1, N'In grammar (syntax) the function of a dependent  is the generalized grammatical role (like substantival, adjectival or adverbial, conjunctive) that the dependent plays in the head dependent relation.

In mathematics, function has several definitions.
The general definition is an input-output relation between two variables described by a table (which may have infinite rows as with real numbers) or algebraic formula.
The relation may be any kind but generally functions describe 1-to-many relations where the input variable is the UK of the table.
The columns of the table are the attributes or variables that take different values.
To confuse the terminology a little more, the term function frequently refers to the output variable of the table, as in the expression "b is a function of a, for example a=2*b**2.
Although the ideas of many-to-many (xref) and 1-to-many (UK) and attributes and variables and tables are often used in GC, 
	the term function itself is not used in GC in the mathematical sense (column or attribute us used instead)
	due to its confusion with the primary syntactical meaning.
GC is after all a functional grammar (in the syntactical sense).', N' ', NULL, NULL, N'                                                            ', 122);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (249, N' ', N'function conversion                                         ', 1, N'A functional conversion is a functional use of an occurrence other than the default function of the lexical category,
	for example a verb or preposition or adjective or generic pronoun is used as a substantive or adverb, or a preposition or conjunction is used as an adverb.
Functional conversion=nondefault function=nondefault use.
There are two kinds of functional conversions: dependent (32%) and head (6%).
The head component function (rephfunc) of a grammatical relation is called the head specifier of the specific grammatical relation (report) because it belongs to the dependent, not to the head.

There are 6 lexical categories (verb, preposition, substantive, adjective, adverb, conjunction) and 6 corresponding head specifiers (head component functions) and four dependent functions.
Grammatical relation have 33 lexical category pairs (6x6-3 because verbs,prepositions and adjectives do not have conjunction heads) but only 17 functional pairs.
For example, adjectives must relate to their heads as substantives or verbs because all adjectives are either attributive or predicate, regardless of the actual head lexical category.
So obviously at least half of the lexical pairs by type must undergo conversion where the default function of the lexical category is not the head or dependent function of the grammatical relation..
In practice 30 of the 33 lexical category pairs undergo conversion sometimes.
The most obvious of the 3 pristine lexical category pairs that never convert is substantive-substantive where the dependent must be a modifier like a genitive or appositive.

Dependent Conversion
SELECT lxcat,COUNT(*),ROUND(COUNT(*)/413.9,0) as pct FROM gnt WHERE dfunc>'' '' AND hdptr>0 AND fragment<>''E'' AND periodcmpl=''P'' GROUP BY lxcat INTO CURSOR temp1
SELECT b.lxcat,b.dfunc,COUNT(*) FROM gnt b WHERE b.dfunc>'' '' AND b.hdptr>0 AND b.fragment<>''E'' AND b.periodcmpl=''P'' GROUP BY b.lxcat, b.dfunc INTO CURSOR temp2
SELECT a.*,b.cnt as tot,b.pct,ROUND(a.cnt*100/b.cnt,0) as pct2 FROM temp2 a,temp1 b WHERE a.lxcat=b.lxcat INTO CURSOR temp3
Dependent conversion is primarily required by grammatical relation (function), not optional. For the adjective is converted if it serves as a subject.
However, if the head is converted to standard then the dependent may chose a grel that relates to the head before conversion 
		(the norm for adverbs and conjunctions and for verbal and prepositional heads) 
		or after conversion (the norm for attributive and substantival modifiers).

The dependent conversion rate is 32% over all, but it is 12% among standard or conjunctive words.
1. all verbs are converted to standard functions because there is no verbal dependent function (14% of dependents are verbs)
2. all prepositions are converted to standard or conjunctive because there is no prepositional dependent function (9% of dependents are prepositions)
3. 2% of substantives are converted to adverbial (31% of dependents are substantives)
4. 24% of adjectives are converted to substantival or adverbial (27% of dependents are adjectives)
5. 9% of adverbs are converted to standard or conjunctive (5% of dependents are adverbs)
6. 8% of conjunctions are converted to adverbial (14% of dependents are conjunctions) 

Head Conversion
*6% grammatical relations have a head conversion.
1. 4% of verb heads (mostly participles) are converted to substantival head component function. (verbs are 57% of heads)
2. 4% of preposition heads are converted to substantival head component function (11%)
3. 0% of substantive heads are converted (28%). Substantive heads are always subsantival.
4. 80% of adjective heads are converted to substantival or prepositional head component functions (4%)
5. 24% of adverb heads are converted to substantival or prepositional head component function (1%)
6. 69% of conjunction heads are converted to adverbial or prepositional head funcitons (0%)
Most head conversion is substantiviztion of participles and adjectives done by articles (76%) or conversion or adjectives and generic pronouns by grammatical relation (use) (16%).
SELECT * FROM gnt WHERE hdptr>0 AND rephfunc>'' '' AND fragment<>''E'' AND UPPER(rephfunc)<>hlxcat AND class=''A''
SELECT * FROM gnt WHERE hdptr>0 AND rephfunc>'' '' AND fragment<>''E'' AND UPPER(rephfunc)<>hlxcat AND hdptr in (SELECT gntnum FROM gnt WHERE art$'' 3'')

Conversion is the central feature of use comparisons, which are central to GC with fixed lexical classes per lexeme and variable function per occurrance.
SELECT hlxcat,COUNT(*),ROUND(COUNT(*)/413.9,0) as pct FROM gnt WHERE rephfunc>'' '' AND hdptr>0 AND fragment<>''E'' and periodcmpl=''P'' GROUP BY hlxcat INTO CURSOR temp1
SELECT hlxcat,rephfunc,COUNT(*),MIN(grel+report),MAX(grel+report) FROM gnt WHERE rephfunc>'' '' AND hdptr>0 AND fragment<>''E''  and periodcmpl=''P'' GROUP BY hlxcat,rephfunc INTO CURSOR temp2
SELECT a.*,b.cnt as tot,ROUND(a.cnt*100/b.cnt,0) as pct FROM temp2 a,temp1 b WHERE a.hlxcat=b.hlxcat INTO CURSOR temp3

************ The 12 conversions and their rates
I. Verb and Prepositoin standardizations (100%) 					(22% of dependents are organizers)
II. Regular conversions (78% of dependents are standard or conjunctions)
3. Substantive->adverbial (2%)										(31% of dependents are substantives)
4. Adjective->substantival/adverbial (25%)							(27% of dependents are adjectives)
5. Adverb->standard/conjunctive (10%)								(5% of dependentsare adverbs)
6. Conjunction->adverbial (8%)										(14% of dependents are conjunctions)
III. Head conversion (simple 80% or double 20%)
1. Verb->substantival (7%)											(56% of connections are headed by verbs, 38% of heads are verbs)
2. Preposition->substantival (2%)									(11% of connections are headed by prepositions, 13% of heads)
3. Substantive conversion (0%)										(28% of connections are headed by nouns or personal pronouns, 36% of heads)
4. Adjective->substantival/prepositional  (79%)						(4% of connections are headed by adjectives, 7% of heads)
5. Adverb->substantival/prepositional (24%)							(1% of connections are headed by adverbs, 1% of heads)
6. Conjunction->adverbial/prepositional (69%)						(0.1% of connections are headed by conjunctions, 0.1% of heads)

Double head conversions (rephfunc not head dfunc or hlxcat) are 67% second articles and 23% adj/adv taking objects.

SELECT lxcat,dfunc,COUNT(*),IIF(lxcat=dfunc,''*'','' '') as default FROM gnt WHERE hdptr>0 AND dfunc>'' '' AND lxcat$''SJBC'' AND periodcmpl=''P'' GROUP BY lxcat,dfunc INTO CURSOR temp7
SELECT a.lxcat,b.rephfunc,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.fragment<>''E'' GROUP BY a.lxcat,b.rephfunc
SELECT hconver,COUNT(*),ROUND(COUNT(*)/413.9,0) FROM gnt WHERE hconver>'' '' AND periodcmpl=''P'' GROUP BY hconver
SELECT lxcat,COUNT(*),ROUND(COUNT(*)/410.93,0) as pct FROM gnt WHERE class>'' '' AND hdptr>0 AND ellips='' '' AND periodcmpl=''P'' GROUP BY lxcat
SELECT a.lxcat,COUNT(*),ROUND(COUNT(*)/410.93,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.ellips='' '' GROUP BY a.lxcat

************The combined fpair conversion rate is 37%
SELECT b.* FROM gnt a,gnt b WHERE  a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.fragment<>''E''
*41390
SELECT b.* FROM gnt a,gnt b WHERE  a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.fragment<>''E'' AND UPPER(b.fpair)=b.dfunc+a.lxcat
*38803
WAIT WINDOW 38803/413.9
*93% 
SELECT b.* FROM gnt a,gnt b WHERE  a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.fragment<>''E'' AND UPPER(b.fpair)=b.lxcat+a.lxcat
*26089
*63%

If the dependent conversion rate is 32% and the head conversion rate is 6%
	how can the fpair conversion rate be 7%???
It is not.
The 	', N' ', NULL, NULL, N'                                                            ', 123);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (82, N' ', N'function: organizer, standard                               ', 7, N'For a definition of organizer and standard and conjunctive lexical and functionals, see cat.dbf

Function is the way that a component of a structure is used in the structure.
The head component is the head of the structure and its function is its head relation, e.g. verbal.
The dependent components of a structure are its immediate substructures.
Their grammatical functions are their grammatical relations, e.g. adjectival predicate nominative.
Their general dependent functions are their general dependent relations to the head,e.g. substantival.

Every dependent word (medial or terminal) has exactly one dependent function in the proximal hierarchy.
Every head (independent or medial) has one or more head component functions.
	(may or may not be the same function for all subordinates).

For example a categorical adjective, participle, PP or clause may function as a substantival.  


See functional relations for a high overview of how functions/uses operate within relations/reports/functional relations.

Lexical categories are either organizer, standard or conjunctive (just like functionals). 
Head functions are organizer or standard
Dependent functions are standard or conjunctive.

Lexical					Head				Dependent
Category				Function			Function
Organizer				Organizer
	---------------------------------------------------------------------organizer categories can organize as heads and can serve as standard heads or dependents.
	V	verb			V verbal				standard		
	P	preposition	P prepositional		standard		
	---------------------------------------------------------------------only organizer categories can organize (above) [this has been broken. adj/adv can have prepositional head component functions]
Standard				Standard
	S	substantive	s substantivized		substantival		standard categories can be head or dependent, but only as standard functions
	B	adverb			b adverbial			adverbial
	J	adjective		j adjectival				adjectival			[adjectival article is always basic]
	---------------------------------------------------------------------terminal categories are dependent only (below)
Conjunctive
	C	conjunction	none					conjunctive (coordinating/paratactic or subordinating/hypotactic)

What is the difference between organize and head?  All organizer function down.
But when nouns head their articles, they do not organize them. Even organizer head component functions are not always organizer.
For example the participle does not have an organizer head component function in its relation to its article.

The default (up or down) function for standard categories BJS is a standard function BJS.
The default down function for organizer categories VP is organizer VP.
The required standardized up function for for organizer categories VP is standard BJS.
(organizer functions cannot serve as dependent functions. an axiom of syntax.)
Up functions are dependent functions. Down functions are head component functions.

1. dependent functions (the way the dependent serves its head) are:
	B	Adverbial
	J	Adjectival
	S	Substantival
	
	C	Conjunctive (basic)
Dependent functions are never organizer functions. Both organizer and standard categories serve in standard up functions.

2. head component functions (the way the head relates to its dependent) are:
	downstandardizations (if organizer) standard or replacement (if standard):
	b	Adverbial	(standard)
	j	Adjectival (standard)
	s	Substantival (standard)
	Organizers (organizer only):
	P	Prepositional (organizer)
	V	Verbal	(organizer)

	
The up-functions are all standard (except conjunctive)
The down functions are either standard or organizer.
For example, when an adjective attributively modifies a participle, 
	the participle has a standard (downstandardization) down-function.
But when the adjective serves as a direct object of the participle, the participle has a organizer down-function.
Likewise, if an article modifies a preposition as an article, the preposition has a standard down function as a substantival.
But when the article is the substantival OP of the preposition, the preposition has its usual organizer down-function.

A standard (category) word that serves in its original function is has a standardized use.
A standard word may take a nondefault standard function (a replacement use), but not an organizer function.
', N'?', NULL, N'2012-01-19', N'                                                            ', 124);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (353, N'I', N'functional grammar                                          ', 1, N'A functional grammar separates functions of words like grammatical relation in context from their invariant morphological properties like class. Functional grammar starts by placing every word except for isolated words in head-dependent pairs and assigning a grammatical relation to the pair. It contrasts from other grammars that attempt to have the classes imply the grammatical relations. GNTGC is a functional grammar and a word grammar. In a word grammar each word has a direct relation to its head. It contrasts with a constituent component grammar that tends to pair  dependents under notes and have more nodes than words. Functions in functional grammars describe structure components as well as head-dependent pairs. The two kinds of components are head and dependent. Head components may have one of the six functions, but dependent components only have the four standard and conjunctive components. Each grammatical relation has two functions: a head component function and a dependent function. The head-dependent function pair is a way of grouping and classifying grammatical relations.



', N' ', NULL, N'2017-06-01', N'                                                            ', 125);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (306, N'I', N'future tense                                                ', 1, N'the future tense, one of six Greek non periprastic tenses. It refers to things that have not yet happened.
The future occurs in indicative participle and  infinitive but not in subjunctive, imperative or optative.
About 6% of verbs are future.
', N' ', NULL, N'2017-05-31', N'                                                            ', 126);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (88, N'I', N'gap                                                         ', 1, N'a gap is one or more words, other than postpositive conjunctions, that do not belong to the structure but occur between the first and last word of the structure.
Of course a gap in one structure is actually part of another structure, not a gap in its own structure.
The great majority of structures are ungapped.

', N's', NULL, NULL, N'hyperbation                                                 ', 127);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (90, N' ', N'genealogy                                                   ', 1, N'tables (filnam) exist in a parent-child GENEALOGY (ancestry), just as words (members) in an independent clause exist in a head-dependent HIERARCHY (connection).
Each parent or head may have several children or dependents, so both hierarchies and genealogies are ranked. 
But in a hierarchy, each dependent has at most one head, while in a genealogy each child may mave more than one parent. The difference is between one-to-many (head to dependent) and many-to-many (parent to child).
There is a strong tendency to think of genealogies as hierarchies because of the rank and because overlapping hierarchies may be isolated in genealogies. Every general is in the chain of command over every private. But not necessarily in any direct chain. In GNTGC, hierarchies proper are direct, not indirect. A tree or directory structure is hierarchical. Constituent structure and the military are hierarchical, even though individual member pairs of the hierarchy may have indirect relations. 
Attributes (colnam) and gramtags exist in a genealogy, but units and clauses, VP''s, structures,intimacy levels and components exist in hierarchies. Some hierarchies like units are partitions (a member can belong to only one) and some like structures are overlapping, not partitions (a member may belong to more than one). It is possible to isolate hierarchies within genealogies.
Dependents and heads are immediate superiors and subordinates, and children and parents are immediate descendants and ancestors. They have a relative rank of 1. Remote superiors and subordinates and ancestors and descendants have relative rank of greater than one. The difference between remote and immediate is important with hierarchies (grammatical relations do not exist between remotes), but the difference is unimportant with genealogies because all descendants inherit all properties of all ancestors, whether immediate or remote. 
Breaking the metaphore, siblings (for example conjuncts) belong to hierarchies, not genealogies.
Hierarchies can be divided into superior-subordinate chains (of command). Genealogies can be divided into descendant-anscestor lines) . Individual head-dependent (like grammatical relations) or parent-child relations (like foreign keys) are called pairs as in fpair or acfpair or pcfpair. The term pair also extends to remote pairs, as in hierpair or gramtagpair.

The proximal hierarchy is a hierarchy, but the distal ''hierarchy'' is more like a genealogy, although it too uses grammatical relations (head-dependent pairs). Since the distal heads all need the same head (all have the same grandparent, to mix metaphores), they are really a controled series of hierarchies, not an unstructured many-to-many relationship. Proximal dependencies are primarily used to organize the study and description of coordinate constructions (as with KAI), which is a major topic in syntax.

The TOC outline in the GNTGC user interface (GCUI) is constructed in hierarchies in indented order1 under syntax or morphology (or system normalization theoretically). But it also represents/embeds genealogies in attributes-values (colnam-val1) and gramtags (constructions and morphological tags) since a gramtag entery may exist several times in TOC outline, with different lines of ancestors. A search of  the TOC outline may find several entries for the same construction. A gramtag can even be its own parent/ancestor, but with different attribute-values (colnam-val1), if the parent has only one child.

Referencing is structured as a hierarchy primarily, using its referencing relations. However technically it is a genealogy since the anaphor ofter has a whole coordinate construction as its referencing source. The same is even rarely true of the discource hierarchy (discourse levels within discourse).

Theoretically the chains of hierarchy and the lines of genealogy both have one exact independent and termal member. However the chains (in hierarchy) are usually obviously definite, whereas the genealogical lines are often conceptually fuzzy, although they may be defined somehow in individual applications. For example, some child rows have foreign keys (parents) that are empty in some rows and not in others (depending on the scope). Optional or conditional foreign keys (which may be empty) receive much less attention as genealogies than ones where non-empty foreign keys (parent keys) are required for all members of the child table. Some genealogies may be limited as to the kind of participants, such as the size of the columns. For example they may need to have their own table and not just be members of the general codes table.  Coded attributes and parent entities have similar normalized parent-child relations and valid value requirements, but they may be conceptually different. Attribute codes tend to be thought of as a property under the row belonging to it. Children are thought of as belonging to parents, but here the parents belong to the children because all required codes or attributes are parents that subdivide the table into partitions. So in a real way the table belongs to the values of any attribute code, turning the ownership relationship upside down.

Table or column entity diagrams in the normalized system are not hierarchical (many-to-many) but GNTGC tree diagrams of syntactical relations are hierarchical (one head to many dependents). The morphological line of class and category is not hierarchical (there are alternate class systems). The functional lines are not hierarchical with respect to head component function because some levels or grammatical relations are head-function specified and some are not.  Nevertheless, class (morphology) and function (syntax) are generally thought of as hierarchical. This is accomplished by imposing restrictions within any particular analysis or documentation. Human classification wants to analyze and learn and organize sequentially into hierarchies, not in a complex many-to-many network all a once, even if the whole is technically a web. Often the hierarchical organization of grammar is salient and the genealogical organization is secondary.', N' ', NULL, NULL, N'                                                            ', 128);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (243, N' ', N'GNT GC grammar                                              ', 1, N'GNT GC = Greek New Testament 
Greek New Testament Grammatical Commentary Grammar is a dependency grammar that classifies GNT morphology and syntax, especially identifying constructions, to help GNT students learn the Greek language patterns.

GNT GC Grammar is
	a dependency grammar (every word except the independent word has exactly one head; every word heads exactly one structure, one node)
	a word grammar (one node/phrase/structure per word)
	a node grammar (one node per word. phrase structure grammar is also a node grammar but with more than one node/phrase per word.)
	a functional grammar (every word has its unique function, which may differ from its class; functions are defined by grammatical relations)
		(words have functions within head-dependent relations and components have functions within structures)
	a relational grammar (dependent words each have a grammatical relation; nonterminal words are heads of one or more grammatical relations)
		(GC grammar identifies a number of other relations besides the primary dependency relations)
	a phrase grammar (phrase=structure, a projection of the word, the word and all its subordinates; components are identified)
		(some experts falsely claim that because dependency grammar differs from phrase structure grammar, dependency	trees lack phrase nodes)
	a component grammar (structures have head and dependent components and their functions are identified)
	a structural grammar (phrase=structure; head and dependent components are identified; attention to phrase interruptions)
	a hierarchical grammar (Greek has natural hierarchy; some Greek classes impose inflection on subordinates)
	a case grammar (every substantival or adjectival grammatical relation has a case or case method; the majority of relations)
	a rule-based grammar (hundreds of programmatic constraints enforce grammar rules, absolute or general, and licence/determine constructions)
	a generative grammar (rule based grammars that use rules to generate constructions are often called generative grammars)
	a fixed-class grammar (every lexeme has an invariant class, unlike English where class and funciton is confused)
	a syntax grammar (syntax is demonstrated by syntax trees with hierarchal nodes for words and edges for relations; attention to word order)
	a lexical grammar (lexemes have fixed class and simplex and root families; they have subcategorization and substructure licensing)
	a morphological grammar (inflections are parsed with declension/conjugation ) 
	a VP grammar (every word except rare independent fragments are head of or in one or more verb phrases; subjects are VP dependents).
		(the other kind of diagram per verse in CG besides the syntax tree is the verbal unit diagram with its hierarchy of human-size verbal units)
	an eliptical grammar (GC supplies elliptical words needed to identify the function of components in sentences; it is not eisegesis.)
	a construction grammar (supplies organized lists of constructions and exhaustive access to the verses that use the constructions)
		(conversely supplies the constructions or language patterns per verse)
	a semantic grammar (cross-classifies grammatical relations with semantic functions)
	a marker grammar (extensive focus is placed on the type and role of markers in organizing phrases within phrases)
	an inflectional grammar (the constructions are highly correlated with declension, conjugation, class and parsing categories)
		(Greek is an inflectional language establishing functions by case and relations by agreement, not an order-driven language like English)
	a distribution grammar (constructions are based on statistics from exhaustive morphological and syntax coding of the GNT)
	a discourse grammar (the direct and indirect discourse, including perception, control of GNT words is exhaustive identified)
	a anaphore referencing grammar (the anaphores of all pronouns and verb subjects and person identities and many others sources are provided)
		(the constructions are often dependent on this type of referencing)
	an adjunct-complement grammar (GC functions are exhaustively subdivided by adjunct-complement categories)
It is not
	a phrase structure grammar (constituent structure grammar, constituency grammar) like Cascadia (more nodes and phrases than words)
	a predicate phrase grammar like Reed Kellogg or Accordance (they have a structure for predicate; GC has a predicate but no predicate phrase).
Other grammar terms that could easily apply to GNG GC grammar:
	descriptive grammar, pedagogical grammar, prescriptive grammar, reference grammar, theoretical grammar, objective grammar

The older Reed Kellogg diagrams are distructive, pulling the sentence apart from its original word order. The modern trees, dependency and phrase structure, are better because they retain the original word order for reading. All three types have room for both phrase labels like VP and NP based on class, and function or grammatical relation labels or at least symbols. However, minimalist phrase structure trees tend to avoid the functional labels; this lack of function labels works for order driven languages because function is implied by the combination of class and word order or at least binary constituent order. However, the phrase structure strategy does not work as well for Greek although Cascadia has chosen that format, perhaps because it is much more popular with English-speaking grammarians.

Phrase structure trees may be better for uninflected order-driven languages like English and Chinese where phrasal discontinuities are rare, but dependency trees are better for inflectional languages with freer word order like Greek and Latin where structures (phrases, constituents or components) are often interrupted/discontinuous (hyperbations). Dependency diagrams chosen by GC are simpler and more intuitive for inflectional languages like Koine than the Chomskyan phrase structure diagrams, which are more cluttered.

Modern grammarians like to use many synonyms for the same thing and often use the same term with conflicting definitions, presenting a challenge for readers. Both dependency trees and phrase structure trees use nodes=phrases=structures. A node occurs where edges meet, although Accordance has more than one node of this sort per phrase and as such has a difficult phrase tree. Both dependency and phrase structure grammars are phrase grammars with structures. Functional grammar (word grammar) goes more naturally with dependency trees. Constituents are part of phrase structure trees while components are part of dependency trees. The one absolute and universally acknowledged difference between the two main modern types is that dependency trees have one node and one phrase per word while phrase structure diagrams always have more nodes and phrases than words, although both have a hierarchy of phrases within phrases.



', N' ', NULL, N'2018-10-18', N'                                                            ', 129);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (371, N'I', N'GNT Greek New Testament                                     ', 1, N'GNT is the abbreviation for Greek New Testament', N' ', NULL, N'2017-06-02', N'                                                            ', 130);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (91, N' ', N'grammatical relation                                        ', 1, N'A grammatical relation is the dependent relation that a dependent has to its head, such as subject or circumstantial or direct discourse. A head dependent pair (word pair, word-word relation) with a grammatical relation is called a connection. The connection is the building block of syntax and GC coding.

A grammatical relation with a head specifier is called a report. A report is a specific grammatical relation (a detailed breakdown). There are hundreds of them, listed in report.report.

Grammatical relations are the same as grammatical functions. They are called grammatical functions when they describe how dependent components function in the structure (phrase). They are called grammatical relations when they describe dependent partners of a head-dependent pair relate to their head.
Grammatical relations have many important attributes.
', N'?', NULL, NULL, N'                                                            ', 131);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (92, N' ', N'grammatical tag                                             ', 1, N'gramtag (grammatical tag) is any attribute in fcolnam.colnam for a morphological tag or syntactical construction in GNTGC that is coded in a table for GNT.
', N' ', NULL, NULL, N'                                                            ', 132);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (93, N'I', N'head                                                        ', 1, N'a head is a word that has a dependent in a head-dependent pair. The pair is in a grammatical relation. The head-dependent pair is the basic concept of hierarchy in a word grammar and a functional grammar like GNTGC.
A structure also has a head, which is the highest ranking word in the structure and the word that is not a dependent of any other word in the structure. The head of a head-dependent pair is in the pair. The head of a structure is in the structure. The head of a structure head is called the matrix head and is not in the structure. It is the head of the matrix of the structure.
The head and dependent are parterns. The head is the immediate superior of the dependent.

', N's', NULL, NULL, N'                                                            ', 133);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (345, N'I', N'head component                                              ', 1, N'The head component of a structure is the head. It contains one word. Every structure/phrase is divided into one head component and zero to many dependent components. The head component is not a structure but the dependent components are structures. Every member of the structure is in one and only one of the components. Each of the components has a function in the structure. The dependent components each have a single dependent function, but the head component sometimes has two different head component functions, and rarely even three, derived from the head specifiers of the dependent reports.
', N' ', NULL, N'2017-05-31', N'                                                            ', 134);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (94, N' ', N'head component function                                     ', 1, N'A head component function (report.rephfunc) is an attribute of the dependent report (grammatical relation), also called a head specifier,
	that describes how the report sees its head functioning in the connection (i.e. in the structure/phrase of its head)
. In addition to the for dependent functions (substantival, adjectival, adverbial, conjunctive), the head component may also have a verbal or prepositional head conponent function).
Since heads often have more than one dependent, the head conponent may have two or rarely even three different head component functions.
He head component function is called default if it matches the head category, for example verbal, but sometimes they do not match.

Head component function is head (component function in the head structure), not THE function of the head.
There are 2 conponents in a structure, the head and dependent components.
Dependent components have dependent functions, and head components have head components.
There is no head function.
The dependent components have 4 dependent functions (dfunc=S/J/B/C substantival, adectival, adverbial,conjunctival)
(The "dfunc" of the independent word is dfunc=i, independent, which means it has no dependent function because it is not dependent.
The 
', N's', NULL, NULL, N'report head specifier                                       ', 135);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (427, N'I', N'head component function set                                 ', 1, N'A head component function set (gnt.hcfuncset) is a property of the head component of a phrase (relative rank=0), gathered up from the rephfunc of all the dependent components  (relative rank=1), stored in the head.
In contrast, A head component function (report.rephfunc) is (ironically) an attribute of the dependent report (grammatical relation), also called a head specifier,
	that describes how the report sees the head component functioning in the connection. In addition to the four dependent functions (substantival, adjectival, adverbial, conjunctive), the head component may also have a verbal or prepositional head conponent function).
Since heads often have more than one dependent, the head conponent may have two or rarely even three different head component functions.
The head conponent function set is coded with two parts, the default head component function (matching the lexical category) and the non-default head component function.
He head component function is called default if it matches the head category, for example verbal, but sometimes they do not match.
The head component function set is the set of one, two or even 3 distinct head conponent functions that its dependents have toward it. (see hcfuncset.dbf)', N' ', NULL, N'2017-06-08', N'                                                            ', 136);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (95, N' ', N'head section                                                ', 1, N'the head section is the section of a divided unit that contains the verb (underlined).', N's', NULL, NULL, N'                                                            ', 137);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (367, N'I', N'head sector                                                 ', 1, N'The head sector is the structure sector containing the structure head.', N' ', NULL, N'2017-06-01', N'                                                            ', 138);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (433, N' ', N'head-specified grammatical relation                         ', 1, N'A head-specified grammatical relation is one with only one dependnet component head component function (report.rephfunc). Most of the 61 grammatical relations are head-spefied (except 8 adverbial and conjunctive ones).
attribute: grel1.xhfunc=x means that the grel/grel1 is head-unspecified. All reports are head-specified.
', N' ', NULL, N'2018-02-01', N'                                                            ', 139);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (434, N' ', N'head-unspecified grammatical relation                       ', 1, N'A head-unspecified grammatical relation is one with more than one dependent component head component function (report.rephfunc) in its reports. Most of the 61 grammatical relations are head-spefied (except 8 adverbial and conjunctive ones whose ac-dependent function, acdfunc, is head-unspecified).
All reports are head-specified.

attribute: grel1.xhfunc=x means that the grel/grel1 is head-unspecified.
For these ten grel, the head component function is irrelevant and it would be pedantic and onerous to break them into multiple grel by rephfunc
	merely for the sake of achieving a consistent system.
SELECT b.xhfunc,a.* from grel a,grel1 b WHERE a.grel1=b.grel1 ORDER BY a.roword

Meaning of adjunct-complement head-unspecified.
attribute 2: acdfunc.xhfunc=x means that the acdfunc is head-unspecified.
Note that an ACDFUNC like O (object) can be head-unspecified,
	but the grel under that acdfunc can be head specified.
	', N' ', NULL, N'2018-02-01', N'                                                            ', 140);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (439, N'I', N'helping verb                                                ', 1, N'A helping verb is the head verb of a periphrastic participle (PERIF) or a unitary infinitive (PERFN)
																				17
The helping verbs given in hlemrepsem are

report		helping verbs
PERIF:		EIMI, GINOMAI (link verbs)
PERFN:	ARCO (incipient), DUNAMAI, ECW, ISCUW EXISCUW (modal), MELLW (periphrastic future)', N' ', NULL, N'2019-04-11', N'                                                            ', 141);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (100, N'I', N'hierarchy                                                   ', 1, N'GNTGC is a word grammar. In a word grammar, each simple sentence has only one INDEPENDENT word, the HEAD of the sentence, with no head over it. Over half of the sentences in the NT are simple sentences (only one independent word). The rest of the sentences are compound sentences with more than one head; the average sentence has 1.75 independent words. Although GNTGC recognizes simple and compound sentences, it rejects the distinction between simple and complex sentences because simple sentences with one independent word often have subordinate clauses. All the other words in the sentence are DEPENDENTS and have exactly one head; however they are not all dependents of the independent word. They are all SUBORDINATES.


 and all other words are dependent; they each have

A sentence is a set of independent (hdptr=0) structures. (a compound sentence consisting of has more than one independent structure all in the same coordinate construction.)  But a sentence may have an implicit asyndeton relation between its independent structures, or an explicit coordinate relation.

Hierarchy is the set of hierarchical relations within an independent structure of a sentence.
The standard hierarchy is the set of proximal relations.
The distal hierarchy is the set of distal relations.
Every word of a multi-word independent structure is in the standard hierarchy. (isolated structures have no hierarchy).
In the immediate hierarchical relation, the head heads the dependent (subordinate), and the dependent depends on its unique head (superior).', N's', NULL, NULL, N'                                                            ', 142);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (102, N' ', N'hierarchy between 2 adjectivals (attributive scale          ', 1, N'The operational (hierarchical/organizational) pecking order of two attributive phrases in forming a substantival structure.
LAMPEI PASIN TOIS EN Tj OIKIa.

PAS is an adjective by class.
In this sentence EN Tj OIKIa is not a nominal PP because it describes the people in the house, not where the lamp is shining.
(It does not say "It shines in the house on everyone").
So the EN Tj OIKIa is also attributive, initially.

The whole phrase PASIN TOIS EN Tj OIKIa consists of two attributives juxtaposed to form a substantival phrase describing people.
In the organizational hierarchy, one of the two will be promoted to play the substantival head, and the other will play the attributive role.
It is like PANTAS UMAS.  UMAS could be the pronomial head. Or it could be an appositive for the head PANTAS.
If one were a noun and the other not, the decision would be clear.
Sequential order is not determinative because the modifier-head order is not fixed.
Normally the article would help, but since PAS can be attributive even in the predicate position, the article TOIS is also not determinative.
PASIN could be the attributive in the predicate position, or TOIS could be the second position attributive article of the anarthrous PASIN.

The decision of hierarchy is decided on the basis of importance, not class or sequential order.
The PP, which identifies the more substantive category, is more important than PAS, which is a quantifier.
PASIN modifies the entire PP, not just the head EN.
The entire PP EN Tj OIKIa, not merely the prepositional head EN or the OP OIKIa, plays the substantive that represents the people: those in the house.
In the organizational hierarchy, PASIN, TOIS and OIKIa are all dependents of EN. But their functional relations are different in kind.
The OP, OIKa, relates to its head EN as to a preposition.
But PASIN and TOIS relate as attributive modifiers to EN as to a representative of its whole substantival prepositional phrase.
This is the agrument in favor of CS nodes that the multiple joins for a single head can be ordered to signal degrees of closeness or scope.

In the instance of PANTAS UMAS, UMAS is more important again because it identifies the person, whereas PANTAS only quantifies.
So UMAS is made the head instead of the appositive.

The instances of PANTA TAUTA or TAUTA PANTA are more equal, but follow suit with the pronoun over the adjective PAS.

1. first and second personal pronoun is always head (19)
2. OUTOS/EKEINOS is the attributive if the adject is articular (regardless of the order)
	(TOUS DWDEKA TOUTOUS, TOUTWN TWN MIKRWN)
3. the pronoun AUTOS with the article is attributive if it can be AUTIOS TOIS ENDEKA, TOIS AUTOIS ENDEKA
4. PAS modifies (6)
5. TI (anything) is heads (over adjectives)
6. EKASTOS is head over following EIS, but otherwise a number is head over pronoun (7)
(EKASTw ENI, but PENTE ALLA, ENA ON, DUO TINAS, OUDEN ETERON)
7. The adjective over TIS: PTWCOS TIS or TIS PTWCOS.
8. the first one is the head: ETERAI POLLAI, TOUTO ALJQES, TOUTON EKDOTON, AUTOS PROTOS
(PROTOS although classed as adjective, seems to function adverbially)





BROWSE LAST FOR art_a<>''A''
BROWSE LAST FOR NOT (word_a=''J'' OR word_a=''U'') AND NOT word_b=''PA'' and not word_a=''TI ''

', N'?', NULL, NULL, N'                                                            ', 143);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (103, N' ', N'highlight                                                   ', 1, N'The verbs that define the unit in (rhematic) secioning (see kenagad\rhematic_sectioning) are highlighted with OpenOffice 20% gray. I have two monitors. In one, 10% gray is perfect and 20% gray is too dark. But in the other 10%gray is nearly invisible and 20% is just right. So the highlighting standard is 20% gray.', N' ', NULL, NULL, N'                                                            ', 144);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (104, N' ', N'home detachment                                             ', 1, N'a home detachment is a division of a divided section (in sectioning) on the same line as the section verb but not in the head division.', N's', NULL, NULL, N'                                                            ', 145);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (105, N' ', N'how subordinators are not like prepositions                 ', 2, N'Why, ironically, the subordinator itself is a dependent marker of the finite verb/clause, not its head in a subordinator phrase/structure/clause, like a preposition/PP.

1. How subordinators are like prepositions in imposing morphology on their complements

*I have made a discovery: subordinators are 90-95% likely to impose mood on the finite verb.  Given the 2 or 3-case prepositions, the content and morphological dominance of the subordinator on the finit verb is about as strong as the case dominance of the preposition over its object.
*This is a fairly devastating blow to my hierarchy because by itself it would argue morphologically for the PP structure.
*However, even though both substantivals (case) and moods have morphological dimensions, they do not both have functional dimensions.  Case is quintessentially functional. In contrast, moods do not determine functions. A subjunctive and indicative clause are not different functionally.
So I am keeping the preposition-over and subordinator-under hierarchy on functional grounds anyway.

SELECT b.lemma,a.mood,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report$''SCONJ,QCONJ,NCONJ'' GROUP BY b.lemma,a.mood,b.report into cursor subordinator_mood

SELECT b.lemma,a.mood,b.report,a.dfunc,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report$''SCONJ,QCONJ,NCONJ'' GROUP BY b.lemma,a.mood,b.report,a.dfunc into cursor subordinator_mood2
******************************

2. PP are functionally different from subordinator phrases because PP are predominately adverbial (B-J-S: 89-9-3%) while subordinator phrases are only 68% adverbial (B-S: 68-31%)
So the split of subordinator clauses into adverbial clauses and discourse/content clauses is bigger than the similar split of prepositional phrases.

SELECT count(*) FROM gnt WHERE periodcmpl=1 AND class$''MP''
SELECT dfunc,count(*),ROUND(count(*)*100/ 2972,0) FROM gnt WHERE periodcmpl=1 AND class$''MP'' GROUP BY dfunc
SELECT count(*) FROM gnt a,gnt b WHERE a.periodcmpl=1 and a.gntnum=b.hdptr AND b.report$''SCONJ,QCONJ,NCONJ''
SELECT a.dfunc,count(*),ROUND(count(*)*100/965,0) FROM gnt a,gnt b WHERE a.periodcmpl=1 and a.gntnum=b.hdptr AND b.report$''SCONJ,QCONJ,NCONJ'' GROUP BY a.dfunc

*******************************
3. the complement of the preposition is 89% inherently substantival (category) while the complement of the subordinator has no inherent standard function (category) at all.  Its desirability as an entity of interest is actually negative.  Generally, the notion of a complement of the subordinator is a monster that classical grammarians never wanted, and few want today.  Therefore, the head subordinator is a monster, to be rejected because the "entitity"  without the subordinator that the subordinator would head is artificial apart from the entity-with-subordinator.
There are 5 substantival reports DD,EPEX,EPXO,PNS and SUBJ, where MCLAU and SCLAU are substantially mixed in the same relation and function.  To break those into clauses and subordinator phrases (and necessarily different reports) would cause useless havoc. Radford does not do it for substantival clauses, in which he always subordinates the complementizer to the verb the way I do. (see studies.dbf). My objection is that subordinator-over-verb lets non-lexical functions drive the categories and phrase names in Greek, just because in English Radford is somewhat more able to tie the functions to a lexical base (not even very well there). The irony is that Radford purports to be structural, i.e. lexically based rather than functional. All structuralists want function to follow form.
My most tranchant agrument against subordinator-over-verb is that it causes the pedantic proliferation of useless word groups that have no name (the best that can be devised is the disgusting complement of subordinator), no inherent function and no classical history of interest.  OP does not fall into any of these traps. The problem with structuralist subordinator phrases is that they start from a corner and then absolutize one particular line of thought without a balance consideration of all the other corners, and especially forgetting that form is not an absolute base because it is originally generated from function just as behavior is generated from purpose.


**********************************
SELECT count(*) FROM gnt WHERE report=''OP'' and not report=''OPP'' AND periodcmpl=1
      3094

*89% of OP are morphologically substantival independent of the preposition
*whereas none of the clausal complements of subordinators are have an independent morphological determination of function.
SELECT count(*),round(count(*)*100/3270,0) FROM gnt WHERE report=''OP'' and not report=''OPP'' AND periodcmpl=1 AND (class$''NO'' OR art$''A23'')
2916, 89%

93% of PP show some signs of morphological case-dominance,
or at least their objects have declensional indicators
SELECT count(*),round(count(*)*100/3270,0) FROM gnt WHERE report=''OP'' and not report=''OPP'' AND periodcmpl=1 AND (class$''NOPJA'' OR art$''A23'')
3035, 93%

Prepositions take objects (OP = prepositional complement) that are, independently functionally substantival, per se, i.e., that have become substantivized by an internal signal within the object. 
(This is not absolutely true. the only objective truth is that they usually have a substantival category/class.)
If subordinators head their clauses, the subordinator determines the funciton of the subordinator phrase.
Unlike the complement of the preposition, the clause (the complement of the subordinator) has no inherent function per se, and no signal words to indicate the function.
A number of Greek subordinators can serve either substantival or adverbial purposes.
The subordinator-over-finite-verb model leaves the clausal function completely stranded and arbitrary. The subordinator phrase has a function, but not its complement. The subordinator-over-finite-verb model creates an anomaly in the phrase-world: a phrase without any natural function.
Radford''s English attempt to separate out the substantival complementizers from the adverbial prepositions along lexical lines fails in Greek.
In Greek the lexical does not determine the functional as well as it seems to in English.
This observation bears on prepositional infinitives. Infinitives inherently tend to be substantival. They are often called verbal nouns.  Therefore it is natural for them to be subject to prepositions. This observation is enhanced by the fact that prepositional infinitives usually are articular and the articles expose the case of the infinitives and it is morphologically imposed by the prepositional case expectation (license).


*******
Q: If the subordinator does not subordinate/head its relational partner to itself, why is is still called a subordinator. A: it facilitates a binary subordinating relation in which it does not directly participate, but which is expressed directly in the standard hierarchy, between the subordinate clause and its standard, immediate head, i.e., its matrix.  A surordinator is similar to a substantivizer in this respect: as a dependent, it characterizes its head. The subordinator does subordinate its head(relational partner), but it subordinates it to a third word, not to itself.', N'?', NULL, NULL, N'                                                            ', 146);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (106, N' ', N'hub                                                         ', 2, N'The hub of a structure is the head and all its dependents, head and the first rank, the top two ranks. A hub is all head-dependent pairs of one head.', N' ', NULL, NULL, N'                                                            ', 147);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (107, N' ', N'hypotactic, paratactic                                      ', 1, N'Hypotactic means subordinate, hierarchical, dependent. It is a synonym.
	It is used for all relations, not just conjunctions (DCONJ).
	Every word except an independent word is in exactly one proximal hypotactic dependent relation.
	Structures in the dependent grammar are essentially hypotactic.
	(constituents in the constituent structure grammars and trees may be hypotactic or paratactic)
	Traditional Reed Kellogg diagramming classifies subject-verb as non-hypotactic,
	But Dependency grammar classifies it as hypotactic.
	Traditional diagramming subordinates the adverb to the verb but superordinates the dependent conjunciont,
		inconsistently since both funcions apply to the whole clause.
	My Dependency (word) grammar draws them in the conventional tree position, but does not admit that
		they belong there or anywhere hypotactically. Even subordinating conjunctions do not have a
		hypotactic unique relation to the clause.
		The independent word in "dependent clause" is "clause", defined by "finite verb".
		Therefore, finite verb should be re representative head of the clause and DCONJ should be subordinate typing factor.
Paratactic means coordinate.
	This (set) relationship is lateral, between a subset of sibs, not hypotactic. 
	Although coordinate membership is a legitimate membership relation and a legitimate phrasal construction,
	such a phrase does not participate as a phrase in grammatical relations. It does not define a phrasal entity that participates in grammatical relations.  
	The term "compound subject" suggests that the whole compound serves as subject as a unit. This is true even when the conjuncts are not coordinated at all. "Both candidates, George and John, graduated from Yale (they were there in different decades). However much the compound helps clarify the phrasal construction of the sentence, it is excess baggage in describing the relations.  Coordinate constructions are parallel to the hypotactic relations and structures, not inside them.

main conjunctions are a special case.
	If a sentence coordinates two independent clauses, I designate the clausal conjunction between them as coordinating.
	However, the main KAI at the beginning of the sentence (the first word) is conceptionally coordinating with a previous sentence, but often the coordination is vague, not specific.  The main sentence conjunction GAR is technically hypotactic. But the hypotaxis is so vague that the clause is left independent, rank 0, with no formal subordination.  So the two kinds of main conjunctions have the same effect (no effect) on the key question of hypotaxis, and they are correspondingly classified the same, even though they are theoretically different. Again, even though traditionally diagrammers draw the main conjunction on a pedistal above the verb, in my hypotactic system it, like all conjunctions, has no intrinsic stable hypotactic relation to the sentence.  This is ironic since as a subordinator/complementizer it facilitates such a hypotactic relation.  They way I put it is, conjunctions facilitate (hypotactic or coordinate) relations between two other words, but have no unique (hypotactic or coordinate relations with the non-conjunctive elements of the intrinsic structure.', N'?', NULL, N'2012-01-21', N'                                                            ', 148);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (312, N'I', N'imperative                                                  ', 1, N'imperative is one of the 4 finite moods, along with indicative, subjunctive and optative. It is used for first or second person commands.
imperative is one of the 5 main clause types, along with declarative, interrogative, exclamatory and rhetorical.', N' ', NULL, N'2017-05-31', N'                                                            ', 149);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (317, N'I', N'imperative mood                                             ', 1, N'imperative mood verbs give a second or third person present or aorist command.
There are also 4 perfect imperatives. About 9% of finite verbs are imperative.', N' ', NULL, N'2017-05-31', N'                                                            ', 150);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (305, N'I', N'imperfect tense                                             ', 1, N'the imperfect tense is the past tense in the continuing aspect, often occurring while some aorist event occurred. It emphasizes duration as apposed to the default aorist (undefined).
5% of verbs are imperfect.', N' ', NULL, N'2017-05-31', N'                                                            ', 151);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (408, N'I', N'improper preposition                                        ', 1, N'an improper preposition is a word that often takes a genitive or dative object but not always but does not serve as a prefix in compound word. Since adverbs sometimes take objects, the division between adverbs and improper prepositions is somewhat arbitrary. Thrax classified improper prepositions as adverbs.
', N' ', NULL, N'2017-06-07', N'                                                            ', 152);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (111, N' ', N'incorporation                                               ', 1, N'Incorporation is a concept in GNT grammar works where the antecedent of the definite RP is considered to be inside the RC and the syntax is constructed accordingly.
GC rejects the notion of incorporation and finds a more natural way to construct these RC. There are no RC in GC that contain the antecedent, where the relative clause precedes and follows the antecedent.
indefinite RC have no antecedent and cannot have incorporation. Only two thirds of RC are definite, mostly attributive. And  98% of these are anaphoric, with RC and RP that follow the antecedent.
1 However, there are 8 proleptic RC where the RC and RC precede the reference source. Proleptic RC are attributive to trailing anarthrous head nouns or adjectives.
2 There are also 29 attributive RP which some people consider incorporation because the RP are taken as substantival and their trailing heads are taken as "antecedents".
These attributive RP (report=JORP) are fully concordant with their anarthrous head noun or adjective which immediately follows or may be separated by a postpositive or AN.
3,4 There are also 11 other RCs that some people consider incorporation, but GC takes the RP or RC as substantival, not attributive, and it takes the apparent trailing head more naturally to be an appositive of the RP or RC. The appositive is an oblique case-concordant noun or adjective

The four well defined RC constructions that other grammars sometimes take as incorporation
1.	JRIN (RC)					7 proleptic attributive relative clause with RC verb before the anarthrous head of the RC head which is also the antecedent of the proleptic RP.
2.	JORP (RP)				29 attributive RP. 29, 6 of these have the RC preceding  their head (which looks  to some to be the antecedent so that they think of the RP as incorporated)
3.	APPIN (appsoitive of RP)	4 appositive modifying a RP. The appositive looks to some to be the antecedent so that they think of the RP as incorporated.
4.	APPF (appositive of RC)	7 appositive modifying a RC. The appositive looks to some to be the antecedent so that they think of the RP as incorporated.

The proleptic RC (report=JRIN) is an uninterrupted 2 or 3 word clause consisting of the RP and the RC verb with possibly one other open class word like OU or EGW between.
The RC verb either immediately precedes the RC head or is separated by a postpositive at most. The head is an anarthrous noun or adjective because the RP marked proleptic 
SELECT hh.art,hh.class,hh.word,hh.senrn-m.senrn,n.word,s.*,m.* FROM gnt m,strucbloc s,gnt h,gnt hh,gnt n WHERE s.gntnum=h.gntnum AND h.report=''JRIN'' AND m.gntnum=s.subgntnum AND hh.gntnum=h.hdptr AND hh.gntnum+1=n.gntnum
RC substitutes for the article.
', N's', NULL, NULL, N'                                                            ', 153);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (112, N' ', N'indefinite article                                          ', 1, N'Indefinite TIS is functionally the Greek indefinite article when attributive, in spite of what many Greek grammars teach.

It is often taught in Greek grammars that the term "definite article" for the Greek article is inappropriate because Greek has no indefinite article, so it is inappropriate to impose meaningful English distinctions on Greek where there is no distinction. However, this is not a fact, it is just playing with words by refusing to call indefinite TIS an indefinite article even though it functions like the English indefinite article when it is attributive. Singular TIS means "a" or "an" or "any", and plural TIS means "some". The fact that many people translate TIS as "a certain", in the folks narrative style, instead of plainly as the indefinite article, does not alter its indefinite status. The irony is that "a certain" means "an unspecified (uncertain)" to the hearer. The fact that Greek often omits TIS where English requires the indefinite article also does not negate the fact that TIS always functions as the indefinite article when it is used attributively. In both English and Greek, the indefinite article is optional sometimes, even if the required constructions do not coincide because they are idiomatic. The main difference between Greek and English is that in English the singular construction with the indefinite article always has at least a nuanced difference from the construction with no article, whereas in Greek they have approximately the same meaning.
Definite article "They brought the money."
Indefinite article "They brought some money."
No article "They broght money."
Definite article "It ate the egg."
Indefinite article "It ate an egg."
No article "It ate egg." "It ate some egg."
Indefinite article "He showed a certain humility" "He showed some humility"
No article "He showed humility"
In order to avoid conflict with what students have already learned, GNTGC uses the plain term "article" (not "definite article") for the Greek lexeme O, even though O is often not used as an article. (It functions as a personal pronoun "he/they" before DE.) And GNTGC does not call indefinite lexeme TIS the "indefinite article" either, because it also often functions as a substantival pronoun. However FGEGN sill insists on calling indefinite TIS an "indefinite article" when it is used attributively (modifying a noun or substantivized head)
', N' ', NULL, N'2014-02-03', N'                                                            ', 154);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (359, N'I', N'independent clause                                          ', 1, N'an independent clause is a clause whose head is an independent finite verb, but whose head has no head. Most simple sentences (one independent word, not compound) are independent clauses. Over half of independent clause are simple. Independent clauses are over 99% main, but some independent subordinate clauses exist.
', N' ', NULL, N'2017-06-01', N'                                                            ', 155);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (389, N'I', N'independent extended direct discourse structure             ', 2, N'an independent extended discourse structure is an independent structure that is controled by a discourse control word from a previous independent structure.
', N' ', NULL, N'2017-06-02', N'                                                            ', 156);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (283, N'I', N'independent main clause                                     ', 1, N'An independent main clause is a main clause that is independent (no head).
A main clause is headed by a finite verb and has no subordinator or relative pronoun or relative interrogative pronoun.
', N' ', NULL, N'2017-05-31', N'                                                            ', 157);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (114, N'I', N'independent structure                                       ', 1, N'an independent structure is the structure of a independent word.
An independent word heads its independent structure.

99% are independent clauses. About 15% are elliptical. The elliptical verbs are mostly place holders for nominal clauses or clones for of a nearby word for a dual function.', N's', NULL, NULL, N'                                                            ', 158);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (285, N'I', N'independent subordinate clause fragment                     ', 1, N'An independent subordinate clause fragment is an independent clause with a subordinator. They are rare.

SELECT * FROM gnt WHERE class=''f'' AND periodcmpl=''P'' AND hdptr=0 AND claustyp<>''M''
fragment=I
', N' ', NULL, N'2017-05-31', N'                                                            ', 159);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (348, N'I', N'independent word                                            ', 1, N'An independent word is one with no head. Each simple sentence (independent structure) has exactly one independent word. Only 7% of words are independent. 99% of these are finite verbs.
', N' ', NULL, N'2017-05-31', N'                                                            ', 160);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (316, N'I', N'indicative mood                                             ', 1, N'indicative mood verbs are the default finite verb. 82% of finite verbs are indicative.
Tenses are indicative. Nonindicative verbs have aspect rather than tense.
Future second person indicatives generally have an imperative meaning. ', N' ', NULL, N'2017-05-31', N'                                                            ', 161);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (379, N'I', N'indirect call discourse                                     ', 2, N'indirect call discourse is one of the 12 kinds of discourse.
It refers to the object complement of a call verb "You shall call his name Jesus".
', N' ', NULL, N'2017-06-02', N'                                                            ', 162);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (373, N'I', N'indirect discourse                                          ', 1, N'Indirect discourse (indirect speach) in Greek is determined by a change in person of the verb or pronoun from the original speaker''s perspective to the quoter''s perspective. It is not indicated by the complementizer as in English, because Greek can use direct discourse with or without the complementizer. However, infinitival discourse is always indirect. The proportion of direct to indirect discourse is higher in the GNT than in English. If the person does not reveal whether a change has occurred, the discourse is assumed to be direct.', N' ', NULL, N'2017-06-02', N'                                                            ', 163);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (380, N'I', N'indirect discourse of a verbal noun agent                   ', 1, N'"indirect discourse of a verbal noun agent" is one of the 12 types of discourse structure (discstruhd.disctyp2=g) in which the structure head is direct discourse (report=IDAG)
	and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
0% of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
	', N' ', NULL, N'2017-06-02', N'                                                            ', 164);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (378, N'I', N'indirect epexegetical or this cleft clause                  ', 1, N'"indirect epexegetical or this cleft clause" is one of the 12 types of discourse structure (discstruhd.disctyp2=x) in which the structure head is direct discourse (grel=EPEX, TCLFT)
	and subordinate clause and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
7% of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
disctyp2=x indirect epegetical or this cleft grel=EPEX,TCLFT and claustyp=QRS 7%
	', N' ', NULL, N'2017-06-02', N'                                                            ', 165);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (377, N'I', N'indirect infinitival discourse with licensed discourse contr', 1, N'"indirect infinitival discourse with licensed discourse control verb " is one of the 12 types of discourse structure (discstruhd.disctyp2=n) in which the structure head is direct discourse (grel=ID)
	and its head verb (the discourse expression head, disc.discexpress) is a licensed discourse control verb
7% of discourse structures are of this type. discstruhd.dbf and disc.dbf are autogenerated by syntxsql2.prg each run.
see view.view = ''disc_view_of_NT_discourse_sentences'' 
	', N' ', NULL, N'2017-06-02', N'                                                            ', 166);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (376, N'I', N'indirect noninfinitival discourse with licensed discourse co', 1, N'indirect infinitival discourse with licensed discourse control verb  ', N' ', NULL, N'2017-06-02', N'                                                            ', 167);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (275, N'I', N'infinitival phrase                                          ', 1, N'An infinitival phrase is a phrase (structure) headed by an infinitive.', N' ', NULL, N'2017-05-31', N'                                                            ', 168);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (274, N'I', N'infinitive                                                  ', 1, N'An infinitive is a morphological class of verb that is impersonal and non-declensional\. It is one of the six moods. It has voice and tense but no person, number, case or gender. Each of the six principal parts of a verb may have one infinitive per voice. There are up to ten infinitive inflections The middle and passive of the present and perfect tenses share the same inflection. Infinitive  inflections correspond to the ten participial domains. Infinitives may be substantival or adverbial but not adjectival. Participles are sometimes called verbal nouns, but there is another subset of nouns that are more properly called verbal nouns.
', N' ', NULL, N'2017-05-31', N'                                                            ', 169);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (494, N' ', N'inherited column                                            ', 1, N'An inherited column of a child table is a non-reusable column (not the foreign key) that occurs in the unconditional parent table (via a foreign key) but not in the child table
	and is not a foreign key between them or a component of some foreign key between them
	and is not a component (subpart) of some column in the child table.', N'r', NULL, N'2020-12-21', N'                                                            ', 170);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (417, N'I', N'interjection                                                ', 1, N'an interjection is a a class of emphatic words like a shout that interrupt the sentence. Their lexical category is adverb and their normal function is adverbial.
Since the connection to the clause, their head is normally a main clause or fragment.
In Thrax, interjections were adverbs, but since the Romans wanted 8 classes but lacked an article, they separated interjectoins off as a separate class, and it remains in English dictionaries to this day.
', N' ', NULL, N'2017-06-08', N'                                                            ', 171);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (313, N'I', N'interrogative                                               ', 1, N'an interrogative main clause or fragment type is one of the four main clause or fragment types(declarative, interrogative, imperative, exclamatory)
an interrogative relative clause is one of the three types of subordinate clauses (subordinator, relative, relative interrogative)
Both are marked (and licensed) by an interrogative word (lexeme.interrogat, gnt.interrog) but the interrogative main clause has the question mark (;) while the interrogative relative clause lacks it.The interrogative The interrogative word of the interrogative relative clause may be may be an interrogative pronoun or an interrogative subordinator.
Besides the 2 interrogative relative clause kinds, there are 10 types of interrogative main clauses or fragments (markimarker.qclaustyp):
SELECT q.qstructyp,a.mclauftyp,a.claustyp,q.descr,a.fragment,COUNT(*) FROM gnt a,qmarkimarker b,qstructyp q WHERE b.qstructyp=q.qstructyp AND a.gntnum=b.mgntnum GROUP BY q.roword,q.qstructyp,a.mclauftyp,a.claustyp,q.descr,a.fragment INTO CURSOR ten_kinds_of_interrogative_main_clauses_or_fragments', N' ', NULL, N'2017-05-31', N'                                                            ', 172);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (281, N'I', N'interrogative relative clause                               ', 1, N'an interrogative relative clause is one of the three types of subordinate clauses (subordinator, relative, relative interrogative)
It is marked by an interrogative word (lexeme.interrogat, gnt.interrog) but lacks the question mark (;), which is reserved for main clauses.
The interrogative word may be an interrogative pronoun or an interrogative subordinator.', N' ', NULL, N'2017-05-31', N'                                                            ', 173);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (117, N' ', N'interrupted segment                                         ', 1, N'an interrupted segment contains at least one interruptor, a non-member between the first and last word of the structure.', N's', NULL, NULL, N'                                                            ', 174);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (370, N'I', N'interrupted structure                                       ', 1, N'An interrupted structure is one with a different structure lodged between the first and last word of the structure. about 7.5% of the structures with more than two words are interrupted, although many of those are only interrupted by a postpositive.

', N' ', NULL, N'2017-06-02', N'                                                            ', 175);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (119, N'I', N'interrupter                                                 ', 1, N'an interrupter is sector in the structure block, a segment of non-structure words between the start and end of the structure.
Sectors in the structure block alternate between structure sectors and interrupters.
', N's', NULL, NULL, N'                                                            ', 176);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (118, N' ', N'interruption                                                ', 1, N'an interruption is one or more words (interrupters) that do not belong to the structure but occur between the first and last word of the structure.
Of course an interruption in one structure is actually part of another structure, not an interruption in its own structure.
The great majority of structures are uninterrupted.
The two kinds of interruptions are gaps and postpositive interrupters.
An interruption is a maximum sequence; if three interrupters (nonmembers) occur in a row between two member zones of a structure, the interruption is all three words.
An interruption is a nonmember zone in the segment block.

', N's', NULL, NULL, N'                                                            ', 177);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (120, N' ', N'intimlev of structure component: core, shell, whole-structur', 1, N'intimacy level of a connection (see intimlev.dbf)
Each connection has an absolute core-shell intimacy level for the connection between head and dependent.
The intimacy level depends on report and semantic function and is stored in repsemfunc.dbf.
It is intuitive that the complement is more intimate than the adjunct and the restrictive modifier is more intimate than the nonrestrictive.
 ', N'?', NULL, NULL, N'                                                            ', 178);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (295, N'I', N'intransitive verb                                           ', 1, N'An intransitive verb may take an indirect object not not a direct or dative or genitive object.
Verbs with objects are usually active, but middle or passive deponents may also take objects, and passive verbs may even take retained objects if they are transitive.

', N' ', NULL, N'2017-05-31', N'                                                            ', 179);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (121, N' ', N'intrinsic/extrinsic members                                 ', 7, N'every subordinate of a head is a MEMBER of the structure (expression) defined by the head.
However, the (immediate) coordinating conjunctive member (there can be at most one) of the expresion 
	is the EXTRINSIC member while the other members are INTRINSIC.
(Conjunctive is defined by dfunc, not class).
Note that all other (remote/lower) conjunctive subordinates are intrinsic members.
Derivatively, the INTRINSIC CONSTRUCTION is the structure minus the extrinsic conjunction.
It technically does not meet the definition of a structure.
However, the extrinsic conjunctions, unlike the intrinsic conjunctions, are not considered full members of the structure.
The clausal conjunctions ICONJ/DCONJ/QCONJ and the phrasal conjunction NCONJ are half way between the intrinsic and fully extrinsic conjunctions (kaityp=k).

The intrinsic construction is also called the BARE STRUCTURE', N'?', NULL, NULL, N'                                                            ', 180);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (355, N'I', N'isolated word                                               ', 1, N'an isolated word is a word with no head or dependent. It is both independent and terminal. It may be an isolated independent clause or an independent answer fragment. Isolated words are rare, only 0.05%.
', N' ', NULL, N'2017-06-01', N'                                                            ', 181);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (123, N' ', N'isolation                                                   ', 1, N'isolation refers to an independent word that has no relations, no superiors and no subordinates (proximal or distal) other than possibly a coordinating conjunction. Even though it is coordinated in a sentence as part of a combination and not the only word in its sentence, it is still isolated. Its independent structure contains only one hierarchical word, itself, since a coordinating conjunction is not a hierarchical word in the bare structure, although it facilitates the distal hierarchy and shared subordinates which affect the proximal reports.  The most common isolated words are finite verbs, although they do have implicit subjects to which they refer and possibly elliptical objects.', N's', NULL, NULL, N'                                                            ', 182);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (492, N' ', N'jump inflection                                             ', NULL, N'A jump inflection is a derived declensional inflection that accents its added syllable.

Jump inflections violate quantity rules and occur in 
	1 in primative GD jump inflections
	2 in PFG jump inflections
a primative lexeme is a regular third declension lexeme with a genitive-dative jump inflection.
a primative GD inflection is a gen-dat inflection of a primative (prim GD infl is usually jump)
a primative NA inflection is a nom-acc inflection of a primative lexeme (prim GD infl is never jump)
a primative GD jump inflection is both primative GD and jump
', N' ', NULL, N'2020-12-04', N'                                                            ', 183);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (127, N' ', N'level                                                       ', 1, N'There are two levels: the word level (gnt.mvlev in syntax diagramming) and the VP or unit level (in unit diagramming).
The word level in the diagram hierarchy is the number of superior verbs.
Like rank, level is ordinal with 0 (independent) as the highest level. The higher the level number, the lower the level.

The VP or unit level of a verb or VP or unit is its word level of the verb.
The VP or unit level of a nonverb is one minus its word level because the VP level of a nonverb is the word level of the matrix verb of the nonverb, i.e. the level of the unit that the word is in.
Related concepts are rank and clause level.
', N's', NULL, NULL, N'                                                            ', 184);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (343, N'I', N'lexical category                                            ', 1, N'A lexical category is a grouping of lexical classes. There are six lexical categories, corresponding to the six head specifiers of specific functions: verb, preposition, substantive, adject, adverb conjunction.', N' ', NULL, N'2017-05-31', N'                                                            ', 185);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (342, N' ', N'lexical class                                               ', 1, N'Lexical class is an invariant property of each in GNTGC, unlike in most grammars. In most grammars if KAI is used as a conjunction it is classed as a conjunctino, but if it is used adverbially as ALSO, it is classed as an adverb.  GNTGC, in contrast to most grammars, separates class as a lexical absolute from function, which may vary with context. There are 12 lexical classes. They are the same as morphological classes except that the lexical class VERB has three morphological classes: finite verb, infinitive and participle. The same verb lexeme has all three morphological classes, so they are not individually lexical classes.
 ', N' ', NULL, N'2017-05-31', N'                                                            ', 186);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (129, N' ', N'lexical item                                                ', 1, N'lexical item is a synonym for lexeme', N's', NULL, NULL, N'                                                            ', 187);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (490, N' ', N'lexical parsing                                             ', NULL, N'1. A lexical parsing a tag for an inflection consisting of the lemma of the lexeme and the 7 parsing categories (lemma+lexart+pars7).
The lexical parsing is the parsed, lematized inflection, the entry (row) of the parsed lexicon parsedinfl.dbf.
The lexical parsing is the main morphological tag for an inflection.
It is found in an inflection entry of a GNT inflection lexicon like Kittel, or on the hover buble of a GNT text that is morphologically tagged.
By extension, the lexical parsing is the set of inflections with that articular lexeme and parsing.
The two main features of the inflection to determine are the parsing category (one of 444) and the lexeme (1 of 5451 in GNT).
Ideally the relation between inflection and lexical parsing should be one-to-one, although inflections often have variants such as the grave or upper case or other alternate forms including crasis.
And often inflections have more than one parsing (DWDEKA has 12 parsings) or 2 lexemes.
52 (about 0.2% of) inflections in parsedinfl (and 8 of them in GNT like QEION) have two lexemes. None  has  more. 
About 5% of inflections have ambiguous parsing.
Although verbs have 369 parsing categories, the maximum for a particular lexeme LEGW is 92.
Inflected classes (VNOoAJ) have multiple lexical parsings per lexeme, but unparsed classes (PMBITC) have only one lexical parsing.
The average lexical parsing has 1.12 inflections, i.e. 10% have nonstandard variants, caused frequently by contextuals like the grave accent or the upper case.

2. The inflection with lexical parsing is the inflection with the lexeme and parsing identified in a parsing lexicon entry or in a hover bubble. 
This is called a morphologically tagged inflection.
Technically the lexeme may be morphological or semantic but these are interchngeably determined for any particular inflection.
Technically the lexeme requires the article for full identification, but not with a particular inflection.
Therefore, the inflection with lexical parsing is mword+lemma+pars7.
The full UK in parsedinfl.dbf is mword+pars7+mlemma+mart+mword or mword+pars7+lemma+lexart), but for the subset of inflections in the GNT it is mword+lemma+pars7.
Parsedinfl.dbf might  more precisely be called parsedlexinfl.dbf, parsed lexical inflections.

3. The inflection set of a lexical parsing is all inflections with a particular lexical parsing.
The term lexical parsing is often used to refer to the inflection set of a lexical parsing. 
The 5451 semantic lexemes in GNT have 18563 lexical parsings (inflection sets of lexical parsing), an average of 3.4 lexical parsings per lexeme.
There are inflection sets of morphological lexical parsing and semantic lexical parsing which are sometimes more inclusive than the inflection sets of morphological parsing.

4. The standard inflection of a lexical parsing is the representative/head of the set (stdl=S,stem=S) much as the lemma-lexart is the representative of the lexeme (lemml=L, mlemml=L). 
There is always exactly one standard form per lexical parsing.
The other inflections of the set (lexical parsing) are variants.
There are standard inflections for the morphological lexical parsing (mstword) and for the semantic lexical parsing (lstword).
The inflection set may contain up to 6 variants plus the standard (MOI, EMOI, K''AMOI, all grave or acute, plus upper case).

terms:
lexical parsing=lemma+lexart+pars7, the important information about the inflection
inflection with lexical parsing=mword+pars7+lemma (could also be mword+pars7+mlemma (parsed lexemed inflection=parsedinfl.dbf row)
inflection set of a lexical parsing=all inflections with a particular lexical parsing  (this is the target set of important information, aside from incidental diacritical and upper case variants)
standard inflection of a lexical parsing (standard morphological inflection=mstword, standard semantic inflection=lstword).

4 different ways of counting parsed inflections with two lexemes
SELECT mword,pars7,MIN(lemma+lexart),MAX(lemma+lexart) FROM parsedinfl GROUP BY mword,pars7 HAVING COUNT(distinct lemma+lexart)>1 INTO CURSOR temp1
*52
SELECT mword,pars7,MIN(lemma+lexart),MAX(lemma+lexart) FROM parsedinfl GROUP BY mword,pars7 HAVING COUNT(distinct lemma)>1 INTO CURSOR temp2
*10 The best measure of dual lexemes per parsed inflection.
SELECT mword,pars7,lxclass,MIN(lemma+lexart),MAX(lemma+lexart) FROM parsedinfl GROUP BY mword,pars7,lxclass HAVING COUNT(distinct lemma+lexart)>1 INTO CURSOR temp3
*8
SELECT mword,pars7,MIN(lemma+lexart),MAX(lemma+lexart) FROM parsedinfl WHERE cnt>0 GROUP BY mword,pars7 HAVING COUNT(distinct lemma+lexart)>1 INTO CURSOR temp4
*7
SELECT mword,MIN(lemma+lexart),MAX(lemma+lexart) FROM parsedinfl WHERE cnt>0 GROUP BY mword HAVING COUNT(distinct mlemma+mart)>1 INTO CURSOR temp2
*52
SELECT mword,MIN(lemma+lexart),MAX(lemma+lexart) FROM parsedinfl GROUP BY mword HAVING COUNT(distinct mlemma+mart)>1 INTO CURSOR temp2
*131
SELECT mword,pars7,COUNT(*) FROM parsedinfl GROUP by mword,pars7 INTO CURSOR temp6
*29491
SELECT * FROM temp6 WHERE cnt>1
*52 less than 0.2% of parsed inflections have 2 lexemes.

', N' ', NULL, N'2020-09-11', N'                                                            ', 188);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (130, N'I', N'link verb                                                   ', 1, N'LINK VERB is primarily EIMI and GINOMAI, but also UPARCW.
GINOMAI may also be an intransitive motion verb (=COME) like PARAGINOMAI.
Other names for link are copula, copulatative, equative.
Generally only non-link verbs may be transitive (taking the DO, GO or dative object) or intransitive.
In English the predicate nominative (subject complement) is generally confined to link verbs, or passive verbs.
However,  Greek is more apt to use subject complements with active/middle non-link verbs than English.

Over 10% of verbs are link.
SELECT vt,lemma,count(*) FROM gnt WHERE vt$''ec'' GROUP BY vt,lemma UNION sele '' '' as vt,MAX(lemma),count(*) FROM gnt WHERE lxclass=''V'' INTO CURSOR link_lemma

SELECT a.vt,b.report,r.svt,r.svoic,r.rcase,r.solrclass,count(*),sum(IIF(a.voic=''P'',1,0)) as voicecnt FROM gnt a,gnt b,report r WHERE a.gntnum=b.hdptr AND b.report =r.report;
	AND r.acdfunc=''R'' AND r.greport=''PC'' GROUP BY a.vt,r.svt,r.svoic,b.report,r.rcase,solrclass INTO CURSOR subject_complement

', N' ', NULL, N'2010-07-23', N'                                                            ', 189);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (277, N'I', N'main clause                                                 ', 1, N'A main clause is a clause (structure headed by a finite verb) that lacks a subordinator or relative or relative interrogative pronoun. It may be dependent, although the majority are independent.
', N' ', NULL, N'2017-05-31', N'                                                            ', 190);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (481, N' ', N'main clause or fragment type                                ', 1, N'Main clauses or fragments, whether independent or dependent, are 59% declarative, 34% imperative and 7% interrogative and rarely exclamatory.
A subtype of interrogative is rhetorical (expecting a positive or negative answer).
Rhetorical main clauses differ from ordinary interrogative clause in that they may be coordinated with declarative main clause.
Declarative clauses make assertions. Imperative clauses are second or third person commands. Interrogative clauses are questions.
Subordinate clauses do not have any of these classifications.
Interrogative relative clauses are not interrogative in this sense because there is no question mark.

80% of these are independent and 20% are dependent.
3% are fragments and 91% are main clauses and 1% are dependent subordinator clauses.
', N' ', NULL, N'2019-11-18', N'                                                            ', 191);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (131, N' ', N'main or subordinate, dependent or independent clauses       ', 1, N'MAIN (CLAUSE)
Every structure headed by a finite verb (personal or pronominal verb) is a clause.
A main clause is one that has no subordinator or relative or interrogative relative pronoun, claustyp=RCLAU
There are three kinds of subordinate clauses:
	1. subordinator clause with subordinator (subordinating conjunction) claustyp=SCLAU or claustyp=''QCLAU
	2. relative clause with relative pronoun, claustyp=RCLAU
	3. relative interrogative clause with relative interrogative pronoun, claustyp=QCLAU.
Most main clauses are independent. However direct discourse clauses are regularly main and dependent.
Most subordinate clauses are dependent. However a few subordinate clauses are independent fragments.



*distribution of subordinating conjunctions
SELECT claustyp,''dep  '' as dep,count(*) FROM gnt WHERE periodcmpl=''P'' AND class=''f'' AND hdptr>0 GROUP BY claustyp ;
	UNION SELECT claustyp,''indep'' as dep,count(*) FROM gnt WHERE periodcmpl=''P'' AND class=''f'' AND hdptr=0 GROUP BY claustyp
', N'?', NULL, NULL, N'                                                            ', 192);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (478, N' ', N'marker                                                      ', 1, N'see marker.dbf
a marker is a short unparsed word, article or pronoun that comes first or very early in its phrase that alerts the hearer/reader to the type of phrase to follow.
Marker is lexically licensed, but is ultimately functional.
The main markers are
1. articlular 38%
2. conjunctive (coordinating or subordinating) 25%
3. interrogative 2%
4. prepositional 22%
5. postpositive 8% (mostly also conjunctive)
6. relative pronoun 3%
7. adverbial conjunction 3%
Negative particles are near markers.
The marker usually marks its matrix, e.g. the articular phrase, but the preposition marks its own structure, i.e. the PP is a marker phrase.
2.5% of lexemes are markers.
39% of word occurrences are markers because articles, conjunctions and prepositions are very common.
95% of words occur in marker phrases because most words occur in PP or articular phrases or clauses, and most clauses have clausal conjunctions or subordinating markers.
The 5% that don''t occur in marker phrases are primarily independent clauses without main conjunctions.', N' ', NULL, N'2019-11-16', N'                                                            ', 193);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (132, N'I', N'matrix                                                      ', 1, N'The matrix of a word is the structure of the word''s head. The matrix of a word is the structure to which the word belongs as a dependent, not as a remote subordinate or as head.  Each dependent word has exactly one matrix, but independnt words do not have a matrix. 
The matrix of a structure is the next higher containing structure. The matrix head of a structure is the head of its matrix, the head of its head.

', N'?', NULL, NULL, N'                                                            ', 194);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (366, N'I', N'matrix head                                                 ', 1, N'the matrix head of a structure is the head of the matrix of the structure, i.e. the head of the head of the structure.
the matrix head of a word is the head of the matrix of the word, i.e. the head of the head.
The head of the structure is in the structure and the structure is in the matrix, but the head of the matrix is above the structure outside the structure. The structure is a dependent component of the matrix.
Since there are two heads associated with every dependent structure, they are distinguished by calling them the structure head and the matrix head.
The head of a word is unambiguous because a word cannot be its own head so that each word has only one head. The head of a word is its matrix head.
', N' ', NULL, N'2017-06-01', N'                                                            ', 195);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (134, N'I', N'matrix verb                                                 ', 1, N'The matrix verb of a word is the lowest (closest) superior verb in the hierarchical chain (above the word). Usually it is the head. (see colnam=mvptr)
The head is the matrix verb 57% of the time, but 43% of words are not (immediate) components of the VP themselves. They are components of conponents of components.

(SELECT count(*),round(count(*)/393.46,0) FROM gnt WHERE periodcmpl=1 AND hdptr>0 AND mvptr=hdptr)
The verb is not its own matrix verb.
For related concept, see matrix clause (the same as matrix verb except confined to finite verbs) see mcptr.
About 45% of words are components of the clause.
(SELECT count(*),round(count(*)/393.46,0) FROM gnt WHERE periodcmpl=1 AND hdptr>0 AND mcptr=hdptr)

', N' ', NULL, N'2014-02-05', N'                                                            ', 196);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (354, N'I', N'medial word                                                 ', 1, N'a medial word is a word with both a head and a dependent. 40% of words are medial.
', N' ', NULL, N'2017-06-01', N'                                                            ', 197);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (296, N'I', N'middle deponent                                             ', 1, N'A middle deponent is a verb lexeme that never takes an active form and presumably would not take one in wider Koine. It may be transitive or intransitive. Merely lacking active forms in the NT is not sufficient to be classed a deponent. It may take a passive form with a passive meaning. There are very few verbs (like APOKRINOMAI) that are both middle and passive deponent. The voice of deponents is determined by their aorist or future, not by the other tenses.
', N' ', NULL, N'2017-05-31', N'                                                            ', 198);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (321, N'I', N'middle voice                                                ', 1, N'middle voice in Greek is unfamiliar to English speakers. Generally it means "with reference to the subject". It is not reflexive, because Greek has a reflexive construction, even though occasionally reflexive is an adequate translation.
About half of these are intransitive or link, in which voice does not matter much.
About a quarter are just middle transitive deponents and are merely middle because their lexeme is middle.
Only about a quarter of the middle voice verbs are true middle variants of active transitive verbs.
Some future verbs are middle because those verbs use middle as a signal for future.

Middle voice occurrences are 12% of verbs
intransitive or link 47%
middle voice 26%
active transitive 27%
', N' ', NULL, N'2017-05-31', N'                                                            ', 199);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (135, N' ', N'modifier                                                    ', 1, N'Modifier is a synonum for adjunct.
The usual sense of modifier is adverbial, or an attributive to a substantival head (fpair=Js), including the article,
or an appositive (including epexegetical) or genitive modifier of the substantival headowrd (fpair=Ss). (so in GNTGC and OTO).
Usually adverbs are also considered modifiers (dfunc=B) as in GNTGC, but some grammar systems but not in GNTGC or OTO (where they are called adjuncts).
Other systems call all dependents modifiers (sometimes in CS grammars).

Modifier=Adjunct is one of the five kinds of structure components (the adjunct-complement classification of grammatical relations):
		(subject, vocative, complement, modifier, conjunction)
Independent (1)
Dependent
	Subject-addressee
		Subject (2)
		Vocative (3)
	Complement
		Object (4)
		Predicate complement (5)
	Modifiers (=adjuncts)
		Adverbial (6)
		Substantivizer (7)
	Conjunctive.(8)

SELECT count(*)FROM gnt a,report r,fpair f,acdfunc s WHERE a.report=r.report AND a.periodcmpl=1 AND a.tgntnum=0 AND a.ellips='' '' AND r.fpair=f.fpair AND r.acdfunc=s.acdfunc
*40680
SELECT a.fpair,r.acdfunc,f.rdescr,s.mdescr,count(*),ROUND(count(*)/406.8,1) as pct,count(distinct r.report),MIN(r.report),MAX(r.report) FROM gnt a,report r,fpair f,acdfunc s WHERE a.report=r.report AND a.periodcmpl=1 AND a.tgntnum=0 AND a.ellips='' '' AND r.fpair=f.fpair AND r.acdfunc=s.acdfunc GROUP BY f.roword,a.fpair,s.roword,r.acdfunc,f.rdescr,s.mdescr
brow last for pct>5
', N's', NULL, NULL, N'adjunct                                                     ', 200);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (302, N'I', N'mood                                                        ', 1, N'Finite verbs have four moods: indicative, imperative, subjunctive, optative. Infinitives and participles (separate morphological classes) are considered the fifth and sixth moods.
', N' ', NULL, N'2017-05-31', N'                                                            ', 201);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (484, N' ', N'morpheme                                                    ', 1, N'Greek is a conspicuously analytical language. Any semantically significant building block of an inflection, like prefix, root, suffix, stem, termination, is a morpheme (a component), even if it is obscured by crasis or elision.

Compound inflections occur at two levels, technical and official. Official compound words have two different roots. Technically all inflected word are compound. Finite verbs are technically compound because the predicate is in the stem and prefix but the subject is in the pronominal ending.
 
In GC morphology, inflections and lemmas are subdivided in distinct two compounding systems: the standard stem-suffix system and the GC trunk-termination system from which declensions and conjungations are objectively derived.
The standard stem system uses a stem and possibly a prefix and a sequence of suffix morphemes that merge according to the rules of crasis and elision.
The trunk system has two ordinary parts: the trunk and the termination, which are visible, not merged.
Any morphologically significant subpart of an inflection is a morpheme.
About 10% of GNT words are compound. There are three kinds of compound words in the trunk system that are traced.
1. prepositional prefixes (before the augment in verbs) (about 9%)
2. second parts following the termination like TISDE (less than 1%)
3. words with 2 roots in the trunk (less than 1%) like OUKOUN, AGAQPOIEW

Having morphemes and suffixes and backs and terminations does not make a word compound unless it has a prepositional prefix, two roots or a root after the termination.

SELECT SUM(cnt) FROM parsedinfl WHERE cnt>0
*138978
SELECT SUM(cnt) FROM parsedinfl WHERE cnt>0 AND EMPTY(prefix) AND EMPTY(postcomp)
*126158
SELECT SUM(cnt) FROM parsedinfl WHERE cnt>0 AND EMPTY(prefix) AND EMPTY(postcomp) AND NOT EMPTY(back)
*10681
SELECT SUM(cnt) FROM parsedinfl WHERE cnt>0 AND not EMPTY(prefix)
*12670
SELECT SUM(cnt) FROM parsedinfl WHERE cnt>0 AND not EMPTY(postcomp)
', N' ', NULL, N'2019-12-03', N'                                                            ', 202);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (488, N' ', N'morphological lexeme                                        ', 1, N'GNT words in GC morphology have 3 main levels: lexeme, inflection, occurrence.
The parsed lexical inflection set (parsed morphological inflection set or parsed semantic inflection set) is a word level between the lexeme and the inflection.
Of course the lexeme (semantic or morphological) is also an lexical inflection set which is parsed,
	but the term "parsed morpholoical inflection set" refers to a set of inflections with a single lexeme and parsing category although possbily having inflectional variants.
Lexemes have inflections (spelling with accents, diacritical marks like breathers, iota subscript and diaeresis, and upper case)  which have occurrences in the GNT.
Occasionally inflections like SOI are ambiguous and have more than one lexeme. 
Parsed lexemes (with lxclass=VNOoAJ) have more than one parsing category (pars7).
Each lexeme-pars7 is a parsed lexical inflection set, either parsed morphological inflection set or parsed semantic inflection set, 
	containing the stadard morphological/semantic inflection plus variants.
Pnparsed lexemes (foreign words, numbers, propositions, adverbs, conjunctions) have only one pars7 but may vary inflections with grave, or variant spellings).
Parsed lexemes (conjugated verbs or declined nouns, pronouns, adjectives, articles, participles) 
	have one standard inflection per parsing category (tense, mood, voice, person, number, case, gender)
	but may have regular or irregular variant inflections per parsing category with the same trunk and conjugation/declension.
All inflections of a lexeme have the same trunk (the invariant visible part of the stem per principal part) and the same conjugation and the same declension and prefix per principal part.
If additional trunks or conjugations occur within the principal part of a lexeme
	then the lexeme is a semantic lexeme, a family of morphological lexemes, each with its own trunk and conjugation per morphological lexeme and principal part.
A morphological lexeme within a semantic lexeme has one trunk and conjugation/declension per principal part 
	but all morphological lexemes per semantic lexeme have the have the same prefix.

To summarize, words have a number of levels of a word (an inflection per se may belong to more than one lexical simplex):
lexical simplex (this inflection set includes the head lexeme and all the member lexemes, whether standard or regular or not) lev=1
	morphological simplex, each msmpl has one ssmpl, and one of the msmpl paradigm sets serves as the ssmpl paradigm set. lev=2
	semantic lexeme (this includes the standard lemma and all the inflections for this semantic lexeme, whether they are standard or not). lev=2
		standard semantic lexeme (this paradigm subset is both the head inflection of the semantic lexeme and the set of all semantic inflections with parsing for the paradigm) stdl=S
		morpholoical lexeme, each mlexeme is in a single mlemma-mart. lev=3 
				standard morhological lexeme (mlemma)  (this paradigm lemma subset is both the head inflection of the morphological lexeme, stdm=S
				morphological inflection, mlemma-mart-mword, (a single inflection and mlexeme, possibly more than 1 parsing) 
					this is under inflection but a grouping of the morphological parsing inflection) lev=4
					standard morphological inflection (one of the paradigm inflections, one mlexeme and inflection, possibly with more than one parsing all with stdm=S)

					standard morphological parsing inflection, mstword, (paradigm inflection with single mlexeme,parsing, represents/heads the morphological inflection)  stdm=S
				(SELECT mlemma,mart,pars7 FROM parsedinfl WHERE stdm=''S'' GROUP BY mlemma,mart,pars7 HAVING COUNT(*)>1)
					morphological parsing inflection, parsed morphologial inflection mlemma-mart-mstword-pars7 (a single mstword inflection, mlexeme and parsing, variant inflectins grouped by the standard morphological parsing inflection mstword). lev 5

a lexeme/mlexeme is a set of inflections with a lemma.
an inflection is a set of occurrences.
a morhological parsing inflection set is a set of inflectins with the same morphological head/lemma and the same parsing and the same standard morphological parsing inflection (mword).

SELECT mlemma,mart ,COUNT(*) FROM parsedinfl GROUP BY mlemma,mart
*6344 morphological lexemes. (mlemma-mart) cardinality of mlexeme.dbf (inflection level 1)
SELECT mlemma,mart,mstword ,COUNT(*) FROM parsedinfl GROUP BY mlemma,mart,mstword
*25200 standard morphological inflections sets (cardinality of mstword, standard morphological inflections, is 25083, but both of these are unimportant intermediate entities.)
SELECT mlemma,mart,mstword,pars7,COUNT(*) FROM parsedinfl GROUP BY mlemma,mart,mstword,pars7
*26608 morphological parsing inflection sets. (mlemma-mart-mstword-pars7). This critical entity has no table of its own. (inflection level 2) 
*26608 is the number of standard morphological parsing inflections (like mlemmas)  parsed morphological inflection group
SELECT mlemma,mart,pars7,COUNT(*) FROM parsedinfl GROUP BY mlemma,mart,pars7 INTO CURSOR t26608
*26608 the mlemma-mart-mstword-pars7 entity is virtually equivalent to the mlemma-mart-pars7 entity. (inflection level 2)
SELECT mlemma,mart,pars7 FROM parsedinfl WHERE stdm=''S'' GROUP BY mlemma,mart,pars7 INTO CURSOR t26607
*26607 parsed morphological inflection set (mlemma-mart-pars7)
SELECT mlemma,mart,pars7,mstword FROM parsedinfl WHERE stdm=''S'' GROUP BY mlemma,mart,pars7,mstword INTO CURSOR t26607
*26607 note that there is one stdm=x whoes morhological parsing inflection set has no standard inflection DECESQE
SELECT mlemma,mart,pars7,COUNT(*) FROM parsedinfl GROUP BY mlemma,mart,pars7 INTO CURSOR t26608
*27773 inflections in infl.dbf
SELECT mlemma,mart,mstword,pars7,mword,COUNT(*) FROM parsedinfl GROUP BY mlemma,mart,mstword,pars7,mword
*29543 morphological parsing inflection (mlemma-mart-mword-pars7) (the cardinality of parsedinfl) (inflection level 3, below which is occurrences, above which is inflection)

Review of vocabulary
word, lexeme, inflection, occurrence
unparsed (conjugated, declined), unparsed
parsing category
6 principal parts
standard, regular, irregular or contextual variant inflection
stem, trunk, conjugation, declension, prefix, termination
morphological lexeme within semantic lexeme.


	', N'm', NULL, N'2020-06-23', N'                                                            ', 203);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (412, N'I', N'morphology                                                  ', 1, N'Grammar is divided into morphology and syntax. Morphology is the other division of grammar besides syntax. It includes the lexemes and their inflections, their morphological and lexical classes and lexical categories, declensions, conjugations and parsing. It includes their morphemes, simplex families and roots. It includes their spelling, accents, diacritical marks, elisions, crasis and other inflectionl properties. Morphological properties of word lexemes and inflections are usually fixed attributes that do not change with context the way syntax attributes of occurrences do. However some morphological properties of inflections like grave, enclytic accents and crasis also change with context, but are not semantically significant.
', N' ', NULL, N'2017-06-08', N'                                                            ', 204);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (293, N'I', N'motion verb                                                 ', 1, N'A motion verb is a verb like go that may have an origen from or destination to which often takes accusative EIS/PROS/EPI', N' ', NULL, N'2017-05-31', N'                                                            ', 205);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (364, N'I', N'multi-headed sentence                                       ', 1, N'a multi-headed sentence has multiple independent words and independnt strucutres.

This term replaces the ambiguous English term compound sentence.
A simple sentence with a compound predicate is a multi-headed sentence in GNTGC.
', N' ', NULL, N'2017-06-01', N'                                                            ', 206);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (365, N'I', N'multi-level sentence                                        ', 1, N'a multi-level sentence is a sentence with a dependent clause. The dependent clause may be main, and the sentence may lack subordinate clauses. The sentence may be a fragment.

This term replaces the confusing English term complex, which has ideas about complete idea and stand-alone that do not apply to Greek. In Greek all dependent clauses are parts of larger structures.
', N' ', NULL, N'2017-06-01', N'                                                            ', 207);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (138, N' ', N'multi-occurrence/single-occurrance                          ', 1, N'multi-occurrance means that a named individual occurs multiple times in gnt.dbf under its original lemma.
(individual IG=I. synonym=blank with unique key refid) (multi-occurrance hinstcnt=M)
(i.e. the original lemma (MORIG) with this refid (=gntnum) (i.e. this homonym) 
	has copies MCOPY) of the same lemma and refptr (nomonym)

the named individuals in refnam.dbf are divided into three types
	1. multi-occurrence (individual) originals (refid)
	2. single-occurrence individuals (refid)
	3. (individual) synonyms (do not have own refid)

multi-occurance does not refer to synonyms or to group identities in the refnam or to generic substantival epithets or individuals outside namfil.dbf

When homonyms occur (multiple refid for the same lemma)(individual, not group),
	some or all of the homonyms may be multi-occurrance
	and some or all may be single-occurrance.
	homonyms do not go on synonyms or groups.
	', N'?', NULL, NULL, N'                                                            ', 208);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (474, N' ', N'negative coordinating pointer                               ', 1, N'The negative coordinating pointer (gnt.negcptr) establishes a secondary (conjunct) head for the negative that it negates in addition to the the hierarchical head (hdptr).  ', N' ', NULL, N'2019-11-14', N'                                                            ', 209);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (430, N'I', N'negative mood cue verb                                      ', 1, N'the negative mood cue verb is either the matrix verb of the negative or the second matrix verb of the negative word; the mood of the cue verb determines the negative mood (gnt.negmo=M/O) of the negative occurrence.', N' ', NULL, N'2017-07-25', N'                                                            ', 210);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (431, N'I', N'negative mood cue verb pointer                              ', 1, N'the negative mood cue verb pointer (gnt.negptr) points from the negative word to the negative mood cue verb.
', N' ', NULL, N'2017-07-25', N'                                                            ', 211);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (141, N' ', N'node                                                        ', 1, N'In a dependency diagram, a node is the dot each end of the slant edges or the dashed vertical node connectors
The slant edges show the connections between head (higher) and dependent (lower).
The light dotted vertical nodeconnectors (at right angle to the text) are merely for visual connection between the node and the word.', N's', NULL, NULL, N'                                                            ', 212);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (142, N' ', N'nomen, nomina                                               ', 1, N'A nomen (Greek ONOMA) is a noun or adjective. The plural is nomina. It is the classical term for the combined closed declensional class from the time of Dionysios Thrax. Classical grammar until about 1760 used to distinguish between two functions of the nomen: nomen substantivus and nomen adjectivus, because the nomen adjectivus could always be promoted to the substantival function. However, since the difference was more than functional, European grammarians finally divided the class into two classes (noun and adjective) for good reasons.  They should have done the same thing to the pronomen for the same reasons.
', N's', NULL, NULL, N'                                                            ', 213);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (143, N' ', N'nominal                                                     ', 1, N'The term "nominal" is not used in GNTGC except for the nominal clause (=verbless clause),
	because "nominal" has so many conflicting and ambiguous meanings in grammar.
Some of the meanings are:
nounlike/ used like a noun (vague meaning)
substantival (dependent function)
substantivized (head component function)
substantive (class=noun/personal pronoun)
of the nomen class (class=noun/adjective)
Consider the inadequacy of these definitions.
If a noun is used like an adverb and an adverb is used like a noun, what does "used like a noun" mean?
It is circular.
The only way to exit the circularity is to define the uses, not the class.
Consider the confusion of the term nominal used for substantival. Then the substantival pronominal word is nominal, which is inherently contradictory.
', N's', NULL, NULL, N'                                                            ', 214);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (144, N'I', N'nominal clause                                              ', 1, N'The nominal clause is the verbless clause whose elliptical verb is the link verb EIMI.
Some grammarians use the term "nominal" to mean nounlike. However that term is also ambiguous, having three or four different meanings. It is not used that way in GNTGC.
', N's', NULL, NULL, N'verbless clause                                             ', 215);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (291, N'I', N'non-discourse infinitive transitive verb                    ', 1, N'This verb type is a kind of transitive verb that takes non-discourse infinitives', N' ', NULL, N'2017-05-31', N'                                                            ', 216);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (402, N'I', N'noun                                                        ', 1, N'A noun is one of the 12 lexical classes, the largest class. It is the only open substantival class.
Prior to the 18th century, nouns and adjectives were lumped together in one class: nomen, but were separated out be defalt function.
The main formal distinction between nouns and adjectives is that the noun may never have an adjectival occurrence.
Occasionally adjectives also have no adjectival occurrence, but are classified as adjectives anyway on the principles of form  class,
	possibly by the simplex family or the declension.
	', N' ', NULL, N'2017-06-07', N'                                                            ', 217);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (404, N'I', N'noun phrase (NP)                                            ', 1, N'a noun phrase (NP) is a phrase (structure) headed by a noun.', N' ', NULL, N'2017-06-07', N'                                                            ', 218);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (146, N' ', N'object                                                      ', 1, N'An object is an oblique substantival dependent of a transitive verb, preposition, adverb or adjective,
	including direct and indirect discourse and infinitival objects, which are all considered accusative,
	excluding nominatives, oblique adverbials, accusative subjects and oblique predicate complements of infinitives and participles.
Words are independent verbs 7%, subjects 8%, objects 21%, predicate complements 3%, adjuncts (modifiers) 48% or conjunctives 13%.
In the adjunct complement system, objects are complements, which are more important than adjuncts.', N's', NULL, NULL, N'                                                            ', 219);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (441, N' ', N'object complement                                           ', 1, N'an object complement is a substantival or adjectival predicate complement that exists in a two-headed triadic relation (construction) with its immediate head verb (gnt.hdptr) and with a direct object sibling (gnt.octhanptr). Make him king is an object complement construction. All object complement constructions are licensed by object-complement taking verbs licensed in hlemrepsem.dbf with report=''OC''.
', N' ', NULL, N'2018-11-25', N'                                                            ', 220);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (147, N' ', N'oblique case                                                ', 1, N'The oblique cases are genitive, dative, accusative.
Nominative and vocative are the upright cases,  not oblique.
Oblique refers to the angle of the spoke relative to the axle hub as it declines clockwise from north to south (accusative).
Case refers to the angle of the fall as it declines.
Case is Latin for fall.

', N' ', NULL, N'2014-03-15', N'                                                            ', 221);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (319, N'I', N'optative mood                                               ', 1, N'The optitive mood, exression a wish, is the least common of the 4 basic moods a verb may take (indicative, subjunctive, imperative). Participle and infinitive are also included in mood.
Optative is 0.4% of finite verbs.', N' ', NULL, N'2017-05-31', N'                                                            ', 222);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (150, N' ', N'order                                                       ', 3, N'There are two word orders: sequential (word order) and hierarchical.
	there are two kinds of hierarchical order: phrasal (set-subset constituent) and lexical (relational head-dependent)
		In CS there are two kinds of phrasal order: clausal (hypotaxis/subordination) and other constituent/sutrures.

So normally in CS and in Trask in general, the term subordination is confined to a subset of a subset of hierarchy: clausal. However, in my GNTGC, hypotaxis/subordination extends to all hierarchy: all phrases and all relations.  Subordinate and dependent are used as synonyms. Even though relational hierarchy is primarily lexical, derivatively it is also phrasal.  The relational and constituent hierarchies of phrases do not conflict. In CS the relational is secondary, but in GNTGC the relational determines the phrasal.  CS attempts to confine the phrasal structure primarily to class, but GNTGC emphasizes the functional over lexical category in cases of nondefault uses, where they lexical category and function differ.



', N's', NULL, NULL, N'                                                            ', 223);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (153, N'I', N'organizer                                                   ', 1, N'A lexical organizer is a verb or preposition (proper or improper).
A functional organizer is a word with verbal or prepositional head component function.
Head component functions, dependent functions and lexical classes are divided into three major groups: organizer, standard and conjunctive (although dependent functions lack organizers).
Two thirds of dependents have organizer heads and most of the rest have noun heads.
60% of syntagma heads are organizers. The rest are mostly nouns and adjectives. (see viewid=187, 188)
', N's', NULL, NULL, N'                                                            ', 224);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (154, N' ', N'organizer structure                                         ', 1, N'An organizer structure is a VP or PP. An organizer syntagma is a syntagma VP or PP (virtually all PP are syntagmas).


A lexical organizer is a verb or preposition (proper or improper).
A functional organizer is a word with verbal or prepositional head component function.
Head functions, dependent functions and lexical classes are all divided into three major groups: organizer, standard and conjunctive (although dependent functions lack organizers).
Two thirds of dependents have organizer heads and most of the rest have noun heads.
60% of syntagma heads are organizers. The rest are mostly nouns and adjectives. (see viewid=187, 188)



an organizer structure or organizer phrase is VP or PP or even a terminal preposition--any structure headed/formed/defined/represented by a organizer category word (verb or preposition). Even a terminal preposition or verb is an organizer. An organizer struction with dependents does not need an organizer head component function, i.e. it may not have anything to organize.

an organizer syntagma is any syntagma with an organizer head component function (V/P) like EXW TJS ALJQEIAS, even if its head is not an organizer.


', N's', NULL, N'2012-01-18', N'                                                            ', 225);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (155, N' ', N'organizer, standard function                                ', 1, N'ORGANIZER is the default head component function of the verb or preposition (VP).
All dependent components have standardized dependent functions (SJB). 
Some components also have standardized head component functions (downstandardizations SJB) 4%, but most are organizers (VP)

Default function means that the ASJB,VP category has the ASJB,VP function respectively.

a STANDARD head "functions as a the most common function of the adjective, adverb or substantive (BJS)".
It may be any category (VPBJSA)

All dependents, regareless of category, except conjunctions, 
	are standard/standardized words/structures (in their up/dependent relation).
Although a word may have nondefault uses and various relations (various functions and reports and functional relations),
	it does not usually have two different standard functions
	(the 2% exception is mostly adverbial nouns with adnominal functional relation A/J/3 modifiers)

', N'?', NULL, NULL, N'                                                            ', 226);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (157, N' ', N'organizers and mediators                                    ', 1, N'Both classes/categories and functions/relations are divided broadly into three use comparison types: organizer/standard/conjunction.
Mediators include all organizers (verbs and prepositions) plus subordinating conjunctions and relative and interrogative(=relative) pronouns.
These mediate or facilitate a relation between two words.
In some sense, the mediator may "disappear" from consideration.

1. Verbs mediate a relation between their subject (fpair=1) and the verb''s other objects (fpair=1).
The mediation may be considered to extend to adverbs (fpair=B), especially declensional like circumstantial participles.
This mediation includes all there classes of verbs fnp and all three functions SJP.
The purest mediators are link verbs, which link the subject to the predicate nominative (PN).
However, verbs also mediate between DO and OC.
2. Prepositions facilitate a relation between the substantival OP and the head of the preposition.
For example PROS UMAS relates the verb to UMAS. It substitutes for UMIN.
3. subordinating conjunctions mediate between the dependent clause and its second superior, usually a verb.

In spite of the fact that prepositions and subordinators are treated differently in the standard hierarchy (prepositions are over their objects, but subordinators are under their clausal verbs), the classification of mediator emphasized an important dimension that the two classes/functions have in common.', N'?', NULL, NULL, N'                                                            ', 227);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (158, N'I', N'outlier                                                     ', 1, N'a foreign detachment is a colored section of an interrupted unit (in a unit diagram) on a line other than the home line of the unit verb.', N's', NULL, NULL, N'foreign detachment                                          ', 228);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (398, N'I', N'parallel between class and function                         ', 1, N'lexical category is a generalization of class, and the six lexical categories are named after the six head component functions

				lexical category	head component function		class
Organizer		verb				verbal							finite verb, infinitive, participle
				preposition		prepositional					proper and improper preposition
Standard		substantive		substantival					noun, personal pronoun
				adjective			adjectival						adjective, generic pronoun, article
				adverb				adverbial						adverb, particle, interrjection
Conjunctive	conjunction		conjunctive					conjunction', N' ', NULL, N'2017-06-07', N'                                                            ', 229);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (159, N' ', N'parent/child/master table                                   ', 1, N'Parent and Master tables.
The parent table is the unique valid value (licensing) source table of a particular column or set of columns (called a foreign key, FK) that (or whose alias) occur(s) in all the child tables. 
Note that in GC every multicolumn-FK has an equivalent 1-column FK (see dualfkey.dbf). So the FK may be considered 1-column.
The master table is a parent table whose UK and filnam=the colnam of the child colnam.

I. PARENT-CHILD (with FK)
Definition of foreign keys in a parent-child table pair (relation) thus defining a parent:
A child table is one that has a foreign key (either single or multi column FK). A parent table is one that has a UK that matches the FK of a child table. The matches may be samename (same column name, 216 1-col) or one of the columns is the alias of the other (39) (SELECT * from colnam WHERE colnam in (sele vvpalias FROM colnam), SELECT * from colnam WHERE acoltype$''AB''). The coltyp and colwid of the alias UK and Fk columns are identical. If the FK is multicolumn, it also has a single-column FK in fkey1col.dbf, and the multi-column FK occurs in the Dualfkey.dbf. So all of the parent-child table pairs and their FK and corresponding UK are listed in fkey1col.dbf and dualfkey.dbf. The same child file may be in more than one parent-child pair, and so can the parent file. And the same parent-child pair may be related by more than one FK-PK. These have parent colnam have vvtype=PS or acoltype=A.

The concept of a parent table is stretched to a source table that contains all the child values even if the column is not a UK of the source file (vvtype=Q) Quelle.
Sometimes the parent table may have a defined subset on which the column is UK (vvtype=T)

II. MASTER 
If the 1-col UK of the parent table has colnam=filnam then 
If the parent table has a child table with a FK then the parent table is a master table. A master file with the PK=filnam (i.e. 1 column) is a simple master. Codes.dbf is not technically classified as a master according to the definitional criteria, even though it is like a master for many codes.

Same-name parent table have 1-col keys with vvtype=P/S/T, and parent aliases have acoltype=A/B.

A master table is one in which the primary key has colnam=filnam. Usually master tables are parents (prime) but sometimes not. About half of the tables in GNTGC are masters.
SELECT * FROM fkey1col
992 1-col parent-child table relations (in fkey1col with UK filnam+fk+pfilnam
SELECT * FROM fkey1col WHERE fk=puk AND pfilnam=fk
587 of the 992 single column foreign key parent tables are master tables

*********
Kinds and combinations of masters and parents:

vvtype	master	alias
P					10
P				A	4
P		M			117
P		M		A	34
S					48
T					2
T				A	1
U		M			20
P=prime,S=single,T=subset,U=UK but not parent.

A parent table may be either a same-name master (most common) or an alias parent or both or neither. Single and subset parents may not be masters. A subet may be an alias parent but a single may not. A non-parent table may be a master.
see sqlnum=1586.
', N' ', NULL, NULL, N'                                                            ', 230);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (160, N' ', N'parsing categories                                          ', 1, N'The seven parsing factors are tens+voic+mood+pers+numb+gend+case, in that order as reflected in gnt.pars7. Parsing factors are sometimes called grammatical categories in the literature (see Trask), but they are morphological (inflectional largly), so the name, grammatical categories, is not the best because they are not actually syntactical, although they are used in syntax as most morphology is. However, most syntax books have the table of contents organized on morphology. The most syntactical parsing factor is case, which is a required component of every substantival or adjectival report (grammatical relation), and even in many declensional adverbial reports.

Parsing factors are part of the moprhological tags distributed by Gramcord, Logos and others, along with class and subclass.

', N' ', NULL, NULL, N'                                                            ', 231);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (276, N'I', N'participial phrase                                          ', 1, N'A participial phrase is a phrase (structure) headed by a participle.', N' ', NULL, N'2017-05-31', N'                                                            ', 232);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (446, N'I', N'participle                                                  ', 1, N'A participle is a morphological class of verb that is impersonal and declensional with three genders like an adjective. It is one of the six moods. It has voice and tense, number, case or gender but no person. Each of the six principal parts of a verb may have one participle per voice. There are up to ten participial paradigms per verb lexeme, each with its own termination per number-case-gender. The middle and passive of the present and perfect tenses share the same inflection. Participial  inflections correspond to the ten participial domains. Like adjectives, participles may be substantival or adverbial or adjectival. Participles are sometimes called verbal adjectives, but there is another subset of adjectives usually in EOS that are more properly called verbal adjectives.
', N' ', NULL, N'2017-05-31', N'                                                            ', 233);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (416, N'I', N'particle                                                    ', 1, N'Particles are a confused modern class of Greek words. Particles are in the adverb lexical category. It would be more natural if they were some defined subset of the adverb class.
Almost no modern Greek grammarian that uses particles defines them. They all just give examples, and the lists differ widely. Often grammarians use the term particles to include conjunctions and prepositions and any short unparsed word. GC has carried the Gramcord classifications, largely out of Bauer, in order not to cause conflicts with those who are familiar with them, but conceptually particles may simply be regarded as a kind of adverb.

', N' ', NULL, N'2017-06-08', N'                                                            ', 234);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (241, N'I', N'partition                                                   ', 1, N'A partition of the NT is a way of dividing the new testament into identified subsets/phrases such that each word is contained in exactly one of those subset/phrases. 
A proper subset/phrase means that the subset contains part of the words of its matrix containing set, but not all.
bk=book, senp= sentence as defined by this dependent relation grammar
period=the words between 2 NU period marks. is=independent structure number, sec=section

Outline of 6 levels of partitions of fully contained subset (phrasal) identifiers
	(each lower, less-inclusive phrase fits in only one higher, more-inclusive phrase):
	(i.e. the higher partitions have a one-to-many set relation to the lower partitions)
	
NT (not an identifier, the whole table. A. referencing operates NT-wide)
1	bk (absolute sequential in NT) [proper subset] (B. discourse operates in here)
2		period (sequential in bk), technical completedness unit, not a significant syntactical set [proper subset]
		(chapter may replace period in this outline. period-chapter have a many-to-many relation with eachother.)
3			senp (absolute sequential in NT) [not proper] 
			(C. conjunctive web and some distal relations operate in here. GNTGC hierarchical tree operates here.)
			(senp is also a proper subset of chapter-bk, though period is not.)
4				is (absolute sequential in NT) (structure also has absolute id=gntnum of headowrd) [not proper]
				(D. the GNTGC proximal relations, hdptr, operate here. The main feature of the GNTGC diagram/tree)
5					unit (sequential in is) [not proper] (the only one of the 6 that may be gapped)
6						sect (sequential in unit [not proper] (rhematic sectioning operates at the unit/section level)

The 6 phasal level are partitions because every completed word of the NT
	belongs to exactly one phrase at all 6 levels. (i.e. each word has all 6 subset id''s).
Functionally, chapter could replace period at level 2 because every senp is in exactly one chapter.
Verse does not fit in the outline because, although it is a partition of the whole NT
	and each verse has only one chapter, verse has a many-to-many relation with period/senp/is.
discourse id''s (quot1/2/3) do not fit in the contained outline 
	because they have a many-to-many relation with period/senp/is,
	and of course only contain part of the NT so are not a partition at all.
Functionally the immediate substructures of is could replace levels 5 and 6 as an alternate level 5 in the outline.
	(substructure has absolute id=gntnum of head, but no seqential id) [not proper].
Additional levels of substructures do not qualify for the outline since not every word of the NT belongs to one of those levels, (i.e. they do not form a clean partition of the NT. where most of the lower levels are proper subsets.) In spite of the uneven bottom of the structure levels, those additional levels of structures are the main method of forming the phrases treated in the GNTGC of syntactical/grammatical relations, whereas bk/chapter/period/unit/sect are not syntactical determinants.
', N'?', NULL, N'2012-01-21', N'                                                            ', 235);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (161, N'I', N'partner                                                     ', 1, N'a PARTNER is the other member of a binary relation (between two words).
Normally a partner is understood to be proximal and immediate:
(the partner is the head or dependent) also called object, specifier, determiner, subject, complement, argument, adjunct, modifier)
A partner may also be remote or distal if the word "remote" or "distal" is explicitly written.
If the relationship is between a dependent function and a head component function (as in a functional relation or report) the partner is a function instead of a word.
', N's', NULL, NULL, N'                                                            ', 236);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (297, N'I', N'passive deponent                                            ', 1, N'A passive deponent always has passive forms, never active or middle, but always having passive forms is not sufficient to be classified as a passive deponent because the statistics may result merely from small sample size. Many verbs that are always passive in the NT like FOBOUMAI are not deponents because they have active forms outside the NT. Passive deponents may take direct objects (transitive) or they may be intransitive. The voice of deponents is determined by their aorist or future, not by the other tenses.
', N' ', NULL, N'2017-05-31', N'                                                            ', 237);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (322, N'I', N'passive voice                                               ', 1, N'Voice in Greek is more complex than in English because of the middle voice and the passive and middle deponents and the confusion of middle and passive forms on 4 of the 6 tenses. The passive tense is formal, not semantic on intransitive and link verbs. In active transitive verbs the voice is as in English. A transformation occurs in which the agent is a dative or  PP instead of the subject, and the patient becomes the nominative subject  instead of the accusative object. 

GC has supplied a binary voice system called true passive which indicates whether a verb is true passive or not.', N' ', NULL, N'2017-05-31', N'                                                            ', 238);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (162, N' ', N'perfect (semantic) simplex/ simplex lemma                   ', 1, N'a perfect semantic simplex a verb lemma like OIDA that is not principal part 1 (not ending in W, MAI or MI) because the verb has no first principal part. There are only 4: OIDA, 
', N' ', NULL, NULL, N'                                                            ', 239);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (308, N'I', N'perfect tense                                               ', 1, N'The perfect tense is one of the four past indicative tenses in Greek, indicating a state that was completed in the past but whose effect remains. While it is common in the participle form, it is only common in the finite form in a few special verbs.', N' ', NULL, N'2017-05-31', N'                                                            ', 240);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (163, N'I', N'person change in indirect discourse                         ', 1, N'The person is often changed in indirect discourse in both Greek and English. ("He said that he had it", as opposed to "He said ''I have it.''")
Direct discourse is very different in Greek from English. In Greek, direct discourse may start with "that", which would make it indirect discourse in English, but does not in Greek.  The only reliable way to tell if discourse must be direct rather than indirect is if the person (of a verb or pronoun) would have been different if it had been indirect.  The persons of direct discourse are spoken from the perspective of the person who is delivering the direct discourse. Indirect discourse shifts the perspective to the person who is currently speaking rather than the one who is being quoted, indirectly.

PERSON
Person per se is an identity of a personal discourse word (finite verb, personal pronoun, personal adjective) with
	1. the speaker of the discourse (first person)
	2. the addressee of the discourse (second person)
	3. neither speaker nor addressee (third person) (a variety of non-personal pronouns, e.g. AUTOS)
Person is always a relationship between someone/thing in the discourse and someone outside, though it may be an identity.
Person may additionally signal a relation between individuals within the discourse.
The issue is that while the speaker and addressee are always outside the discourse, sometimes they are inside also.
All first and second person words are inside dependent or independent discourse. independent discourse is a continuation in new sentences without the discourse control verb.
***********************

PERSON SHIFT
Person shift occurs in indirect discourse when original explicit discourse is repeated (recited, reported).
Person shift also occurs in indirect discourse governed by verbs of perception (input not output).
All first person self reporting in Greek with OTI is considered indirect.

Person shift occurs in indirect discourse when the personal word in the discourse has a difference in its personal relation
	to the new speaker from the old speaker (I/we), or the new addressee to the old addressee (you)

In half of the cases, the person should shift, and in half they should remain the same.
So there are four kinds of discourse:
1. The person did shift (definitely indirect discourse)
2. The person would shift but did not (definitely direct discourse)
3. Fragment (primary nonverbal discourse structure) or articular discourse (definitely direct discourse)
4. The person would not shift anyway:
	a. discourse control verb perception/not speach, indirect
	b. speaker self reporting "I say" even "I said" indirect (not capitalized): indirect
	c. otherwise, speach defaults to direct

', N's', NULL, NULL, N'                                                            ', 241);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (164, N' ', N'personal                                                    ', 1, N'Person is first a type of a noun (along with place or thing) refering to human or divine, or of any substantival by extension.
1. personal refers to a person (human or divine) as opposed to impersonal, referring to things. Animals are not generally considered persons. Note that there is no direct relation between personal and gender since a thing may be masculine or feminine but a boy or girl may be neuter.

Person is second an addressee referece in dialogue referring to finite verbs and personal pronouns.
Over 2/3 of pronouns and verbs are personal. 2/3 of personal verbs are third person. Half of personal pronouns are third person.
Third person verbs and pronouns, even though personal in the second sense, may refer to impersonal subjects and reference sources.
2. personal also refers to class and means "having a first, second or third person adressee orientation". Finite verbs and personal pronouns have person. Finite verbs are personal verbs, even though they often refer to things, not persons, because they have person, even if it is only third person. 

EGW, JMEIS are first person (the addressor), SU, UMEIS are second person (the addressee), and all four refer to persons almost exclusively, although an impersonal thing can be addressed exceptionally. (The vocative is conceptionally second person, but is not attributed as such.)
The personal pronoun AUTOS is generally a third person pronoun, but exceptionally can be either first or second person (I myself), unlike English. When the personal pronoun AUTOS refers to the noun O OROS, the pronoun itself is personal because it has a third person, but it has an impersonal reference, even though its gender is masculine.
The first person verb virtually always refers to a person because places and things cannot address. Hills can praise the Lord, but not in words. But theoretically a poet could write "The hills say to the Lord, ''We magnify you.''" The second person verb normally refers to a person, but may not, exceptionally. The third person verb regularly refers to persons or things. The third person verb is a personal verb because it has a person, even though its subject may be impersonal. So we see that nouns, and by extension all substantivals, may be personal or impersonal and that personal pronouns and finite verbs are always personal by class, but they may refer to sources or subjects that are personal or impersonal.


', N' ', NULL, NULL, N'                                                            ', 242);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (403, N'I', N'personal pronoun                                            ', 1, N'The 8 personal pronouns are substantive. The personal pronoun differs in parsing from all other pronouns in having person (first, second and third person).
The First and second personal pronoun also differ in lacking the gender as a parsing category. Four of them lack the nominative.
Nominative forms of the personal pronoun are optional and emphatic since the finite verb is compound and already contains a personal pronoun morpheme in the ending that specifies person and number.
All of the other pronoun lexemes belong to the generic pronoun lexical category with default adjectival function.

', N' ', NULL, N'2017-06-07', N'                                                            ', 243);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (405, N'I', N'personal pronoun phrase                                     ', 1, N'a personal pronoun phrase is a structure headed by a personal pronoun.', N' ', NULL, N'2017-06-07', N'                                                            ', 244);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (437, N'I', N'personal verb                                               ', 1, N'A personal verb or finite verb is a compound word containing a verb stem and a pronominal morpheme to indicate person and number.
It is distinguished from infinitives and participles, which are also verbs but are infinite and impersonal.', N' ', NULL, N'2017-05-31', N'finite verb                                                 ', 245);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (166, N' ', N'phrase                                                      ', 1, N'A phrase is structure (one head and all the rest subordinates) generally considered from the perspective of its head class or (dependent) function
	(as opposed to a syntagma, which is a structure considered from the perspective of the specifier set of its head component internally)
A noun phrase (NP) is a structure headed by a noun (class).
A substantive phrase is a structure headed by a substantive (lexical class= noun or personal pronoun).
A substantival phrase is a structure headed by a word with a substantival (dependent) function.
A substantival syntagma is a structure whose head has a substantival head specifier with one of its dependents.
Phrase as a synonym of structure is often used in GC to sound more natural to students,
	but runs the risk of being confused with many other incompatible definitions of phrase (like expressions) often found in grammatical works.
Both constituent structure grammars like Cascadia and dependency grammars (word grammars) like GC are phrase grammars with the projection of each node in the syntax diagram defining a phrase/structure. Some grammar "experts" like Wikipedia claim falsely that dependency grammars are not phrase grammars.

	', N' ', NULL, NULL, N'                                                            ', 246);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (167, N' ', N'phrase/structure signal, starter,clause substarter          ', 7, N'(full phrase/structure) SIGNALS
Phrases/structures are named after SIGNAL words (signals) in the (full) phrase.
The head is always the first (i.e. most important) signal word in any structure, but there may be other signals. 
For example an articular NP is named first after its head class (a noun), which is its first signal word.
But it is named second after its article, which is a dependent, but is also a signal word.

STARTERS or variable position signal words. (see 7 kinds of starters below)
The most conspicuous signals are STARTERS, which may be heads or dependents in the structure.
A starter is a signal that comes at or near the beginning of its phrase.
A starter phrase is any phrase constaining a starter at the right level.
Any elements of the starter phrase preceding the starter are known exemptions (a few) or proleptic exceptions (much fewer).
In contrast, a participle is a variable position signal word. It may start the phrase or be in the middle or the end.
The four main starters are articles, prepositions and coordinating conjunctions (including main conjunctions and the comparative conjunctive J) and the infinitival subordinators WSTE and PRIN.  
They are not equal.
Prepositions are the only starters that are also headowrds.
Coordinating conjunctions start the conjunct. 
A prepositional phrase PP can also be articular and a conjunct (having 3 starters).
The coordinating conjunction first, then the article, then the preposition.
The preposition allows coordinating conjunctions and whole-structure articles as exemptions to its first-word-in-the-phrase position.
However, if the PP has an articular OP, that does not make the PP articular.
Conjunctions and articles must be dependents to be starters of a phrase.
Likewise, a remote preposition burried down in a structure does not make a phrase a PP.  The PP can only be a starter if it is the head, in the GNTGC.

SUBSTARTERS are starters for (nonmain) clauses.
There are 4 kinds of substarters: relative pronouns, interrogative pronouns, SCONJ, QCONJ.
SCONJ and QCONJ as subordinating conjunctions must be dependents of the finite verb.
However, interrogative and relative pronouns are often remote dependents and may even be in subclauses of the relative clause.

4611 conjunctions in the 20% of completed GNT.
It will be observed that all functional conjunctions of whatever class (which equate to the conjunctive web) are starters 
	except 22 CONJ2 and CONJA.
MCONJ, QCONJ, SCONJ, infinitival NCONJ and all kaityp=k/t are starters and functional conjunctions.
The other starters are relative and interrogative pronouns, articles and prepositions.
All non-main clauses are substarter clauses (claustyp=RCLAU, QCLAU, SCLAU).  They contain one of the 4 kinds of substarters.
Main clause simply means any clause that has no substarter.
The substarters are mutually exclusive with eachother and NCONJ and MCONJ but compatible with conjunctions kaityp=k.
MCLAU and QCLAU may be articular. SCLAUS may be articular exceptionally, but never RCLAU or the NCONJ clause.


A phrase is first named after its head class. But it can secondarily be named after a dependent starter or its function or some characteristic.
There is a postmodern tendency to make the starter the head of the phrase.
Sometimes the article is made head of the definite substantival phrase because it initiates it.
Frequently the rel/interrog pronoun is made head of the relative/interrogative clause because it is the starter.
Some modern CS grammarians make the subordinator head of the dependent clause, like the preposition.
From the standpoint of linguistic clarity, these were "interesting" at first but became tiresome after a while and are generally destructive.
Anything called a clause (so named after the finite verb) should be headed by a finite verb.
The subtypes of clauses should be named after dependent starters like subordinators and and relative pronouns.
Other postmodern CS grammarians veer in the other direction. Halliday makes the preposition subordinate to the noun.
Nothing is gained by the quirk of changing the PP to a NP. And much is lost.
Classical grammarians like to separate PP (predominantly adverbial) from NP (predominantly substantival) because they tend to function differently.
Flattening out the PP into a kind of NP damages this distinction.  It is not theoretically wrong. It just increases the level of confusion about how language works.

(Note that phrase, structure are neutral words not disclosling their head class,
(so their innermost modifier designate the head class and the next adjectives designate the function)
(but clause already requires a finite head)
(so its innermost modifier designates its function.


*********************************** The 7 kinds of starters
	starter phrases/structures								Phrase starters
1.	
(29% of all full structures are finite clauses 					4 kinds of substarters:
(and 1/3 of clauses are SUBSTARTER CLAUSES)
(10% of all full structures are substarter structures)
1a. subordinator clause fP/nP								subordinator
1b. relative clause												relative pronoun (or its preposition)
1c. interrogative clause										interrogative pronoun (or its preposition) or the interrogative conjunction

2.
(18% of all full phrases are PP)								preposition

3.
(32% of all full structures are articular)						article

So 60% of full phrases contain one of these three kinds of starter phrases.

4.
(26% of all full phrases are coordinating or main conjuncts)
KAI-conjunct (any phrase)									KAI (overrides all others)

So 80% of all full phrases contain a preposition, article, substarter or other conjunctive function, all 4 kinds being phrase starters.

************************************SQL Support for stats
*nonbasic phrases
*SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele gntnum FROM hierpair WHERE relrank>0)
 *    16324

*full phrases
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
      15677
 
 *substarter clause     
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and claustyp$''RCLAU,SCLAU,QCLAU'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
10% 1527

SELECT count(*) from gnt WHERE periodcmpl=1 AND class=''n'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'') and gntnum in (sele hdptr from gnt where report=''NCONJ'')
0.1%    19
*clause
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and class=''f'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
29%  4551

*PP
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and class=''P'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
18% 2835               


*articular phrases
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and art$''23A'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
32% 4999

*NP
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and class=''N'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
34% 5407

*articular noun phrases
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and class=''N''  and art$''23A'' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
26% 4038

*one of the 3 main starter phrases
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' and (art$''23A'' OR class$''PM'' OR claustyp$''SCLAU,QCLAU,RCLAU'') AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')
60% 9403

*full phrase conjuncts
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')  AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND a.dfunc=''C'' ) 
35% 5425
*full phrases started with coordinating or main conjunctions
SELECT count(*) from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')  AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND (kaityp$''kt'' OR report$''MCONJ'') )
28% 4374


SELECT gntnum from gnt WHERE periodcmpl=1 AND gramclas>'' '' and (art$''23A'' OR class$''PM'' OR claustyp$''SCLAU,QCLAU,RCLAU'') AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'');
	union SELECT gntnum from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')  AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND a.dfunc=''C'' ) 
	12735

SELECT gntnum from gnt WHERE periodcmpl=1 AND gramclas>'' '' and (art$''23A'' OR class$''PM'' OR claustyp$''SCLAU,QCLAU,RCLAU'') AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'');
	union SELECT gntnum from gnt WHERE periodcmpl=1 AND gramclas>'' '' AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND not a.dfunc=''C'' and not report=''ART2'')  AND gntnum in (sele h.gntnum FROM hierpair h,gnt a WHERE h.relrank>0 AND a.gntnum=h.subgntnum AND (kaityp$''kt'' OR report$''MCONJ,NCONJ'') )
80% 12469
explore the firstness of the 7/8 starter types

', N'?', NULL, NULL, N'                                                            ', 247);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (334, N'I', N'physical properties of units and sections                   ', 1, N'The syntactical properties of units are the head word/class, function, level, the sibling number, the head word number in the independent section and the sentence.
The physical properties are the size, beginning and ending words and interruptions.
Sections do not necessarily have a head and are continuous segments. Their formatting (underline, color) identifies their beginning and end in the unit diagram.
', N' ', NULL, N'2017-05-31', N'                                                            ', 248);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (309, N'I', N'pluperfect tense                                            ', 1, N'the pluperfect tense refers to a time before the time of the reference past vereb.
It may also refer to a contrary to fact condition.
Most often it refers to the past tense in a verb like ISTJMI OIDA whose perfect tense has taken on a specialized present meaning.', N' ', NULL, N'2017-05-31', N'                                                            ', 249);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (168, N' ', N'postpositive                                                ', 1, N'Postpositive words may not come first in their matrix (the structure of their head) but must come early.
Their most common position is second in the matrix, but they may be up to the sixth position.
But the words between the first and the postpositive must not be substantive words like conjunction or article.
For list of postpositives, see lexeme.postp=P.
It is a mistake to think that postpositives must follow their head.
It is a mistake to think of enclitics as postpositives.

SELECT b.stword,a.strucrn,MAX(b.gntnum),count(*) FROM hierpair a,gnt b,lexeme c WHERE c.lemma=b.lemma AND c.postpos=''P'' AND b.hdptr=a.gntnum AND b.gntnum=a.subgntnum GROUP BY b.stword,a.strucrn


SELECT b.stword,a.strucrn,MAX(b.gntnum),count(*) FROM hierpair a,gnt b,lexeme c WHERE c.lemma=b.lemma AND c.postpos=''P'' AND b.hdptr=a.gntnum AND b.gntnum=a.subgntnum GROUP BY b.stword,a.strucrn


SELECT count(*) FROM hierpair a,gnt b,lexeme c WHERE c.lemma=b.lemma AND c.postpos=''P'' AND b.hdptr=a.gntnum AND b.gntnum=a.subgntnum
*1336 postpositives
*1252 in position 2
*84 of them have more than one (2-5) forrunners.
SELECT a.strucrn,a.gntnum FROM hierpair a,gnt b,lexeme c WHERE c.lemma=b.lemma AND c.postpos=''P'' AND b.hdptr=a.gntnum AND b.gntnum=a.subgntnum AND a.strucrn>2 GROUP BY a.gntnum,a.strucrn INTO CURSOR temp1

SELECT * FROM temp1 WHERE gntnum2<subgntnum2
*19 of these ', N's', NULL, NULL, N'                                                            ', 250);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (169, N'I', N'postpositive interrupter                                    ', 1, N'a postpositive interrupter is one or two postpositive words from another that interrupt a structure. It is one of the four kinds of sectors in a structure block:

Structure sectors
	1 head sector (containing the structure head)
	2 detachment (a sector of the structure not containing the head, detached from the head sector by a gap or interruption)
Not-in-structure interruptions
	3 a gap (a string of word from another structure that interrupt the sector and contain words other than postpositives)
	4 postpositive interruption (one or two postpositives 
', N's', NULL, NULL, N'                                                            ', 251);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (443, N' ', N'predicate complement                                        ', 1, N'A predicate complement is one of the two types of complements of a verb (object and predicate complement):

Complement of a verb
	object (acfpair=OV)
	substantival or adjectival predicate complement (acfpair=PV,RV).
The two kinds of predicate complements are
	object complements
	subject complements.

The subject complement is a generalization of a predicate nominative extended to infinitival and participial heads where the case may not be nominative.
Many grammarians call substantival predicate complements predicate nominatives,
	but this is a mistake since predicate nominatives may also be adjectival, and substantival predicate complements are sometimes oblique.
A subject  complement (normally a predicate nominative) matches the subject in case, even if the subject is implicit.
The great majority of subject complements are of link verbs EIMI or GINOMAI, but occasionally they occur with non-link verbs.
In that case the predicate complement might be confused with a displaced appositive to the subject, if it is substantival and the subject is explicit.
The most common signal for distinguishing the subject from the predicate complement of a link verb is the article:
	the subject is articular, and the predicate complement is anarthrous.
However there is a set of secondary signals for distinguishing subject from subject complement if the articular test fails.
', N' ', NULL, N'2018-11-25', N'                                                            ', 252);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (170, N' ', N'predicate nominative adjective                              ', 1, N'Predicate Nominative Adjective
(must be anarthrous and nominative if it has a case)
This is usually an adjective in a link (EIMI/GINOMAI) clause or participial structure, but not usually an infinitival structure.
The adjective applies to the subject (which may  be implicit), but reports directly to the verb.
The link verb is often elliptical (in a nominal sentence).
If the subject is articular, the predicate nominative adjective is in the predicate position (anarthrous).
For the anarthrous subject, the question of whether the anarthrous nomininative adjective is predicate or attributive
	is often settled in favor of predicate by a lack of another candidate (the link verb NEEDS some predicate nominative).
The exception to the need is adverbial. A link clause may may have an adverb of place or time.

(note that an exception is vt=h).
*distribution of completed link verbs (almost as many implicit as explicit finite link verbs)
SELECT vt,mood,count(*) from tempdbf3 WHERE vt$''en'' AND (report=''ICLAU'' OR hdptr>0) GROUP BY vt,mood

*********
RUL1=link verbs need some dependent other than SUBJ
(those wearing the white robes, who are they?  nom-pend,subj,link) technically, the nom pend of interrog pronoun is another depend

*link verbs with no dependents other than report=SUBJ
SELECT * from tempdbf3 WHERE vt$''en'' AND NOT gntnum in (sele hdptr FROM tempdbf3 WHERE report<>''SUBJ'')

RUL2=1S and 2S verbs (singular personal) may not have any subject except personal pronoun.
sele * from gnt where report=''SUBJ'' and hdptr>0 and not LEFT(lemma,5)$''EGW  ,SU   ,OS   ,AUTOS,TIS  ''and hdptr in ;
	(sele gntnum from gnt where pers+numb$''1S,2S'')
109136 1C15:10 needs some ellipsis because

RUL3=1S,1P,2S,2P verbs (personal) may not have neuter subject. (actually not feminine either)
sele * from gnt where report=''SUBJ'' and hdptr>0 and not(gramclas+gmorphtag=''OP'' or gend=''M'') and hdptr in ;
	(sele gntnum from gnt where pers+numb$''1S,2S,1P,2P'') into cursor temp1

even the masculine are very restricted


Never mind, this is predicate information about the DO.
Consider MT13:23.  The distributive predicate "hundred" modifies the subject, but the ', N's', NULL, NULL, N'                                                            ', 253);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (298, N'I', N'predicate type                                              ', 1, N'For verb types such as link, transitive, intransitive, etc, see the list of verb types. They are determined by usage. Verb types are attributes of verb lexemes, and they license predicate types. Predicate types are contextual preperties (descriptions) of each individual verb occurrence. A transitive verb type may have a transitive or intransitive predicate type in a given occurrence, but an intransitive verb never has a transitive predicate type.
', N' ', NULL, N'2017-05-31', N'verb type                                                   ', 254);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (171, N' ', N'prefix, trunk, back, termin, postcomp                       ', 1, N'Morphologically, every standardized inflection is divided into 5 parts (no single inflection has all 5) in the GNTGC morpheme system.
Compound words with postcomp  are only the generic pronouns OSTINES, ODE, TOIOSDE, and none of them have prefixes or backs.
postcomp is the compound part of the inflected compound word that follows inflection.
These are inflected compound words that have been compounded by editors'' by convention.
1. prefix	usually the prepositional prefix, but sometimes having other stems. The part of the lemma that is NOT part of the simplex.
2. trunk	the invariant part of the simplex (within the domain)
3. back	the part between the invariant part and the termination 
	(used only for participles and regular 3rd declension mlxdecl=O, with gen=OS, and fem adj in US)
4. termin	the part used to classify the conjunction and declension
5. postcomp	the part of the inflected word following the inflection (the 2nd, 3rd, 4th stem of unparsed compound words is not postcomp)
ending=back+termin

The reason that the compound  is separated off from the termin in the GNTGC morpheme system is because normally the termin is last and the termin needs to be isolated to determine the conjugation and/or declension. 
Of course the average unparsed word has no parts except the trunk.
Note that even though the trunk is the most essentially characteristic part of the inflection, some important words lie EIMI, O, OS, AFIJMI do not have any trunk at all.  Inflections of these words need to distinguish their lemmas by means of the prefix or conjugational endings.

The GNTGC system is different from the normal prefix-augment-stem-theme-ending system of morphological word analysis in that the GNTGC analysis identifies the visible parts after crasis and contraction, not the usual theoretical morphemes before morphological alteration. The GNTGC morpheme analysis is not a better or worse inflection analysis system than the normal stem analysis. It is just more amenable to programmatic validation and quality control.

Here is a typical word illustrating the four regular parts of the word.
EN_QUMJQ_E/NT_OS          

What is the domain for the trunk.
1. every declensional simplex (dproto) has only one trunk.
2. every unparsed simplex (ssmpl) has only one trunk.
3. every ppmlemma within one ssmpl has a unique ptrunk



SELECT dproto FROM gnt WHERE class$''NOoAJp'' GROUP BY dproto HAVING count(distinct trunk)>1
SELECT ssmpl FROM gnt WHERE class$''PMBITC'' GROUP BY ssmpl HAVING count(distinct trunk)>1
SELECT ppmlemma,ppart,ssmpl,ptrunk FROM gnt WHERE lxclass=''V'' GROUP BY ppmlemma,ppart,ssmpl,ptrunk

', N'?', NULL, N'2010-01-09', N'                                                            ', 255);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (406, N'I', N'preposition                                                 ', 1, N'A preposition is a class of nonverb that regularly takes oblique objects. Adverbs and adjectives also sometimes take objects, but not regularly.
', N' ', NULL, N'2017-06-07', N'                                                            ', 256);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (400, N'I', N'preposition and prepositional                               ', 1, N'Proposition is a lexical class, and prepositional is its head component function in its relatioin to its object.
However, not all preposition occurrences take objects (i.e. are prepositional), and some adjectives and adverbs are licensed to take objects (to be prepositional head components).
', N' ', NULL, N'2017-06-07', N'                                                            ', 257);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (172, N' ', N'preposition phrase                                          ', 1, N'A preposition phrase is a phrase (structure) headed by a proper or improper phrase. Usually it is a prepositional phrase (PP) with an object , but sometimes not.', N's', NULL, NULL, N'                                                            ', 258);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (425, N'I', N'prepositional                                               ', 1, N'Prepositional is one of the two head component organizer functions along with verbal. Organizers may take objects.
All prepositions and some adverbs and adjectives are licensed to take objects, i.e. to be prepositional head conponents.', N' ', NULL, N'2017-06-08', N'                                                            ', 259);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (173, N'I', N'prepositional phrases                                       ', 1, N'A prepositional phrase is a structure with a prepositional head component function toward its dependent object.
Generally it is headed by a proper or improper preposition, but may be headed by class=B,C,J,T,o.

Since most prepositional phrases are also preposition phrases (phrases headed by prepositions) and most preposition phrases are prepositional phrases, the two similar terms tend to be used interchangeably but are not strictly interchangeable.
', N's', NULL, NULL, N'                                                            ', 260);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (174, N' ', N'prepositional syntagma                                      ', 1, N'a prepositional syntagma is a synonym for a prepositional phrase. It has an object.', N's', NULL, NULL, N'                                                            ', 261);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (327, N'I', N'prepositions governed by verbs                              ', 1, N'About 15% of verbs are licensed to govern particular prepositions, mostly proper prepositions. In many cases the preposition mediates the object to the verb as if the OP were an object of the verb. This is particularly true when the verb has a prepositional prefix that is the same as the detached preposition.', N' ', NULL, N'2017-05-31', N'                                                            ', 262);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (304, N'I', N'present tense                                               ', 1, N'Present tense is a single word inflection in Greek.
Its meaning may be punctiliar or continuing.
Greek also has a periphrastic present tense with the present EIMI and a present participle. Its meaning is continuing.
', N' ', NULL, N'2017-05-31', N'                                                            ', 263);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (175, N' ', N'primary key, prime key                                      ', 1, N'A unique key (UK) is a column or set of columns in a table that have unique values per row (no duplicates) for all rows (unconditional). The primary key (PK) is the first and most important unique key (uknum=1) of a table. A unique key (vvtype=T) may also be defined on a defined subset of a table as if the subset where a separate table. A column may be a primary key in one table but a secondary or nonkey in another table.

A foreign key (FK) is a column or set of columns in a child table that exactly matches the UK of the parent table for all rows of the child table in which the FK exists (is not empty).
The child table inherits all the attributes of the parent table.
The FK may be same-name or alias with the parent UK.
A prime key (vvtype=P) is a is a single-column primary key that is also a parent key of the parent file (i.e. it has children).

A valid value single key (SK) is a 1-column unique key on a file that contains all the valid values for all tables with that column in GNTGC. The table is the parent source. The copies of the column in the child tables are foreign keys. If the single key is primary, it is a prime key (1K) for the whole GNTGC. A prime key is a parent primary key. A name UK or ordering UK like roword is reusable if it occurs in more than one table with no value relation. It is not any kind of valid value key.

Primary key is the single most important unqualified unique key (UK) for a table. Every table has one. 
(a table may have more than one UK)
UK may be single-column or compound-column.
There are three levels of single-column primary keys.
	1. If the column is unique and primary for a table, it is a primary key for that table
		(ukcolnam.uknum=1 and ukcolnam.compord=0)
	2. If all the values of the primary key are in that table, the colum itself is a primary key (colnam.coltyp2=PK)
	3. If all the values of the primary key are in that table, but the column has a basic alias,
		then the colum itself is a subset primary key (colnam.coltyp2=PKS)
		All the values of the colnam occur in the colnam.vvmafilnam, but not all the values of the basic alias (see sqlnum=1449)
All level 2 and 3 (mutually exclusive) are inclusive level 1, but some level 1 are not level 2 or 3.

		', N'r', NULL, NULL, N'                                                            ', 264);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (23, N' ', N'primative lexeme                                            ', 1, N'Jump inflections violate quantity rules and occur in 
	1 in primative GD jump inflections
	2 in PFG jump inflections
a primative lexeme is a regular third declension lexeme with a genitive-dative jump inflection.
a primative GD inflection is a gen-dat inflection of a primative (prim GD infl is usually jump)
a primative NA inflection is a nom-acc inflection of a primative lexeme (prim GD infl is never jump)
a primative GD jump inflection is both primative GD and jump
', N' ', NULL, N'2021-09-05', N'                                                            ', 265);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (177, N' ', N'prime and alternate mlemma/mslemma                          ', 1, N'Each (semantic) lexeme (lemma+lexart in lexeme.dbf) has one or more morphological lexemes (mlemma+mart in mlexeme.dbf).
161 of the 6161 lexemes have more than one morphological lexeme.
Each morphological lexeme has one stem-conjugation-declension per principal part. (msmpl.mscjug,msvstemiw,dbtype,mstrunk)
If the lexeme has more than one morphological lexeme, the prime mlexeme is the one that matches the lexeme and is almost always the most frequent,
	and the other(s) are alternates.
Primes and alternates may be simplex (without prepositonal prefix) or compound (with prefix), but mlexme have no alternates because they have exactly 1 ppmlemma per ppart.
This is because if the lexeme has more than one ppmlemma per ppart, it needs a new mlexeme within the lexeme.
SELECT lemma,lexart FROM mlexeme GROUP BY lemma,lexart
*6160
SELECT lemma,lexart FROM mlexeme GROUP BY lemma,lexart HAVING COUNT(*)>1
*163
SELECT lemma,lexart FROM parsedinfl GROUP BY lemma,lexart HAVING COUNT(distinct mlemma+mart)>1
*163

Similarly, each (semantic) simplex (sslemma+ssart in ssmpl.dbf) has one or more morphological simplexes (mslemma+mart in mlexeme.dbf).
127 of the 4052 semantic simplexes have more than one morphological simplex.
Each morphological simplex has one stem-conjugation-declension per principal part.
If the semantic simplex has more than one morphological simplex, the prime morphological simplex is the one that matches the semantic simplex and is almost always the most frequent,
	and the other(s) are alternates.
SELECT sslemma,ssart FROM msmpl GROUP BY sslemma,ssart
*4053
SELECT sslemma,ssart FROM msmpl GROUP BY sslemma,ssart HAVING COUNT(*)>1
*128
All inflections of a lexeme are either compound or simplex. No mixing.
The lemma of TEQLIMENJ is QLIBW, not APOQNjSKW.
Alternate is a mlexeme attribute. All inflections are prime or alternate.
', N' ', NULL, NULL, N'                                                            ', 266);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (22, N'I', N'progressive accent                                          ', 1, N'The declensional accent is on a earlier syllable than the lemma syllable, e.g. DE/SPOTA from DESPOTJ/S', N' ', NULL, N'2021-04-10', N'                                                            ', 267);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (440, N'I', N'pronominal verb                                             ', 1, N'A pronominal verb or finite verb is a compound word containing a verb stem and a pronominal morpheme to indicate person and number.
It is distinguished from infinitives and participles, which are also verbs but are infinite and impersonal.', N' ', NULL, N'2017-05-31', N'finite verb                                                 ', 268);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (407, N'I', N'proper preposition                                          ', 1, N'proper prepositions are prepositions that can become prefixes to open classes (nouns, adjectives, verbs). Prepositions govern objects as do verbs. Often the proper preposition intermediates between the verb and the object. The PP becomes a complementary adjunct. Such prepositions may be separate from the verb or prefixed to the verb or sometimes both.
In the thrax system, improper prepositions were adverbs, not prepositions. The distinction between improper prepositions and adverbs is artificial since not all occurrences of improper prepositions take objects  and likewise a number of  adverbs take objects.', N' ', NULL, N'2017-06-07', N'prefix preposition                                          ', 269);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (394, N'I', N'proximal dependent                                          ', 1, N'The proximal dependent is an ordinary explicit dependent. The "proximal" qualifier is added in context to distinguish it from the distal dependent.', N' ', NULL, N'2017-06-03', N'                                                            ', 270);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (181, N'I', N'proximal hierarchy                                          ', 1, N'The proximal hierarchy is the set of head-dependent pairs to which all NT word occurrences belong.
Each word except independent words is the dependent of exactly one head-dependent pair.
Each nonterminal word is the head of one or more head-dependent pairs.
A word that is both head and dependent (in different pairs) is medial.
The proximal hierarchy consists of the standard hierarchy (independent words and words with standard dependent functions), and the conjunctive web (words with conjunctive functions (virtually all terminal) 
The distal hierarchy is a set of binary pairs in which the dependent, which has a proximal head, also has a distal head, where the two heads are conjuncts of the same coordination construction. Each word in the distal hierarchy is in the proximal hierarchy first. The distal hierarchy is for elliptical relations.
It is simple, convenient and possible to break the proximal hierarchy into the standard hierarchy and the conjunctive web neatly because each NT word is either independent or has a standard or cunjunctive dependent function.
', N' ', NULL, NULL, N'hierarchy                                                   ', 271);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (184, N'I', N'rank                                                        ', 1, N'The (word) rank is the number of direct superior words in the chain of the organizational hierarchy. 
The rank of the independent word, the highest rank, (usually a finite verb) is zero.  
EUREQJ EN GASTRI ECOUSA has ranks 0,2,3,1.  She was found having (a child) in her womb.
The independent EUREQJ (rank 0) has no superiors.
First rank ECOUSA has 1 superior, EUREQJ. 
Second rank EN has 2 direct superiors: ECOUSA and EUREQJ.
First rank (1) is a higher rank than second rank (2) even though 2 is a higher number than 1,
	because in numbers, the higher ordernal number is always the lower cardinal number.
The higher the rank value, the lower the rank.
', N's', NULL, NULL, N'                                                            ', 272);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (493, N' ', N'redundant column                                            ', 1, N'A redundant column in a child table is a non-reusable column (not the foreign key) that also occurs in the unconditional parent table (via a foreign key), always with the same value,
	that could be removed from the child table because it is inheritable from the parent table,
	and should be removed according to the rules of normalization
	but is left in the child table for reasons of efficience (reduction of programmatic complexity or run time) or due to frequent need for reference (to reduce the need for complex views).
	', N'r', NULL, N'2020-12-21', N'                                                            ', 273);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (250, N' ', N'reflexive pronoun                                           ', 1, N'The syntactically reflexive pronoun (gnt.reflex=.T. autopopulated by syntxsql1.prg) is an occurrence one of the five candidate lexemes for reflexive pronouns whose reference source is the subject of its matrix verb (a.osrcptr=b.osrcptr). If the syntactically reflexive pronoun is singular, its person matches the person of the finite matrix verb. The plural reflexive pronoun may have a matrix verb with any person. The number of the syntactically reflexive pronoun matches that of the finite or participial matrix verb, except for the plural verb with singular EAUTOU and singular EKASTOS.

The five reflexive candidates are EMAUTOU, SEAUTOU, EAUTOU, ALLJLWN, AUTOU (with lexeme.prontyp=X,L,P respectively) (first, second and thrid person respectively). They are never nominative. EMAUTOU and SEAUTOU are always singular and ALLJLWN is always plural; these three are always syntactically reflexive. EAUTOU and AUTOU are plural or singular. EAUTOU is always syntactically reflexive except for one instance 1C10:29 where  EAUTOU is generally reflexive but not syntactically reflexive because the person does not match that of its matrix verb. 18% of AUTOU are syntactically reflexive. Reflexive AUTOU could always be replaced with EAUTOU.


Note the difference between lexically reflexive (EMAOUTOU, SEAUTOU, EAUTOU)



The lexemes EMAUTOU, SEAUTOU, EAUTOU (1st, 2nd and 3rd person repsectively) are lexically reflexive (lexeme.prontyp=X) and all occurrences are reflexive, 
	but personal pronoun AUTOU may also be contextually reflexive (gnt.reflex=R) as a substitute for EAUTOU if it refers to the subject of its matrix verb.
The lexically reciprical plural pronoun ALLJLWN (prontyp=L) intermixes with plural reflexive EAUTOU syntactically,
	although they have somewhat different meanings (eachother, themselves).
EMAUTOU and SEAUTOU are always singular and ALLJLWN is always plural but EAUTOU and AUTOU may be either singular or plural.
SELECT b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.mvptr INNER JOIN lexeme l ON b.lemma=l.lemma ;
	WHERE  (l.prontyp$''XL'' OR b.reflex=''R'') AND a.osrcptr=b.osrcptr INTO CURSOR temp1a
*446
SELECT a.class,a.numb,a.pers,b.numb,b.lemma,COUNT(*) FROM gnt b INNER JOIN gnt a ON a.gntnum=b.mvptr INNER JOIN lexeme l ON b.lemma=l.lemma ;
	WHERE  (l.prontyp$''XL'' OR b.reflex=''R'') AND a.osrcptr=b.osrcptr GROUP BY a.class,a.numb,a.pers,b.numb,b.lemma INTO CURSOR temp1
*27

The singular reflexive pronoun EMAUTOU, SEAUTOU (first, second person singular) must refer to the subject of its singular finite matrix verb (a.osrcptr=b.osrcptr).
If the singular reflexive pronoun EAUTOU has a finite third person singular matrix verb, it must refer to the subject of its matrix verb.
If the singular non-reflexive pronoun AUTOU has a finite third person singular matrix verb, it syntactically reflexive (interchangeable with EAUTOU)
	if it refers to the subject of its matrix verb, but it is not reflexive if it does not refer to its matrix verb subject.
EAUTOU may rarely have a singular first or second person matrix verb (1C10:29). In that case, although SEAUTOU is still reflexive, it is not reflexive to its matrix verb.
SELECT a.class,a.numb,a.pers,b.numb,b.lemma,COUNT(*) FROM gnt b INNER JOIN gnt a ON a.gntnum=b.mvptr INNER JOIN lexeme l ON b.lemma=l.lemma ;
	WHERE  (l.prontyp$''XL'' OR b.reflex=''R'') AND a.osrcptr<>b.osrcptr GROUP BY a.class,a.numb,a.pers,b.numb,b.lemma INTO CURSOR temp2
*1', N' ', NULL, NULL, N'                                                            ', 274);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (489, N' ', N'regressive accent                                           ', 1, N'A regressive accent is an accent of an inflection of a retentive lexeme (declensional with class=noun,pronoun,adjective,article,participle) that falls on a syllable of the word earlier than the accented lemma syllable. Retentive lexemes are declensional lexemes. Their inflections attempt to retain the inflection accent on the lemma accent syllable (counting from the left) unless they are forced back (right) by a lengthened termination or an extra syllable beyond the lemma. Such regressive accents are regular but rare. Since finite and infinitive verbs are not declensional or retentive, their accents before the lemma accent syllable are not usually called regressive. A recessive accent is an accent on the earliest possible syllable (ultima for monosyllabic, penult for dissyllabic or with long ultima, antepenult for trisyllabic words with short ultima). Finite and infinite verbs are generally recessive with regular exceptions. The 9 regressive words are all recessive with accute on the first syllable.', N' ', NULL, N'2020-08-15', N'                                                            ', 275);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (188, N' ', N'relational direction                                        ', 1, N'the relational direction or functional direction is dependent (up) from the perspective of the dependent, and head (down) from the perspective of the head
Functions or relations are considered promarily from the dependent to the head, but the head component function of the connection is conceived as going from head to dependent.
Class and category have no relational or functional direction.
', N's', NULL, NULL, N'                                                            ', 276);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (280, N'I', N'relative clause                                             ', 1, N'A relative clause (RC) is a clause containing a relative pronoun (RP).
The clausal verb must be the first clausal verb up the chain for the relative pronoun.
A clause that contains a relative clause is not a relative clause itself unless it has its own relative pronoun.
If the relative pronoun occurs too early in the sentence to permit it to be part of a dependent clause, then the RP is considered demonstrative and not part of a RC
', N' ', NULL, N'2017-05-31', N'                                                            ', 277);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (464, N' ', N'relative pronoun                                            ', 1, N'There are 10 kinds of pronouns. See PRONTYP for the list.
Relative pronouns (lexeme.prontyp=R) are OS and OSTIS with 1555 occurrences.
Normally they define a relative clause, but occasionally they come so early in the independent clause that they convert to demonstratives.

SELECT * FROM codes WHERE colnam=''PRONTYP ''
SELECT lxclass,prontyp,COUNT(*) FROM lexeme WHERE lxclass$''Oo'' OR prontyp>'' '' GROUP BY lxclass,prontyp
', N' ', NULL, N'2019-05-11', N'                                                            ', 278);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (191, N'I', N'relative rank                                               ', 1, N'The relative rank of a member of a structure or chain is its rank minus the rank of its head.
The relative rank is the number of direct superiors in the structure or in the chain.
The relative rank is relative to the head of the structure or chain, as opposed to the absolute rank up to the independent word.
"the relative rank of x in the y-structure"

If the rank of the structure head is 2 and it contains a member with rank 5, the relative rank of the member in the structure is 3.
This means that there are three direct superiors above the member in the structure up to and including the structure head.


', N's', NULL, NULL, N'                                                            ', 279);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (357, N' ', N'remote subordinate                                          ', 1, N'a remote subordinate is a direct subordinate farther down the chain from the dependent.', N' ', NULL, N'2017-06-01', N'                                                            ', 280);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (356, N' ', N'remote superior                                             ', 1, N'a remote superior is a direct superior other than the head.', N' ', NULL, N'2017-06-01', N'                                                            ', 281);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (193, N' ', N'report                                                      ', 1, N'A report (gnt.report) is a breakdown or subcategory of grammatical relation (gnt.grel).  The report has more specific syntax than the grammatical relation. The name report comes from the way that the dependent reports to its head, as in a military hierarchy.

When finding similar syntax patterns, the reader may search for all similar grammatical relations in the NT, or more narrowly, for all similar reports in the NT. Internally within the GNTGC system, the constraints operate mostly at the basic report level.

The reports (grammatical relations) are all listed in report.dbf.
each report is generalized into general report (hgrel, grel, grel1), functional pair (fpair=dfunc+hfunc) and adjunct-complement functional pair (acfpair).
', N's', NULL, NULL, N'                                                            ', 282);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (483, N' ', N'report head specifier                                       ', 1, N'A report head specifier is a deoendent component head component function (report.rephfunc).
If the grammatical relation is head specified, it makes the report more specific than the dependent function, which all grammatical relations have.
The tricky part of the report head specifier is that although it refers to the head it is actually an attribute of the report, which belongs tothe dependent.
The the corresponding attribute of the head is the head component function set.', N' ', NULL, N'2019-08-11', N'dependent component head function                           ', 283);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (194, N' ', N'representative                                              ', 1, N'The head of a structure is the representative of the structure in its grammatical relation.
The term Representative ephasizes the relation between an individual word and the set to which it belongs,
	as opposed to the head-dependent pair between two individual words.
Any conjunct of a coordinate construction is A representative of the construction.
Usually the first or proximal conjunct is chosen as the representative.
For example, if the antecedent is coordinated, it may represent the whole coordinate construction,
	not just its own structure.

', N's', NULL, NULL, N'head                                                        ', 284);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (457, N' ', N'resumption word                                             ', 1, N'A resumption word is a literary repetition of a previous conjunction or finite verb intended to remind the hearer of the continuity of the original clause but syntactically transparent (as if it did not exist).
see justreas=69
', N' ', NULL, N'2019-06-20', N'                                                            ', 285);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (429, N'I', N'reverse negative coordinate module                          ', 1, N'Reverse negative coordinate constructions are OUK EI MJ and OU MONON ALLA. constructions 8, 9, 7, 18, 6, 12. See cnstoutlin.
They are called reverse negative because they start negative negjunct=P, but at the EI-MJ inflection point (final conjunct) conjunct.negjunct=P. The OU MONON does not actually negate.', N' ', NULL, N'2017-07-25', N'                                                            ', 286);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (330, N'I', N'rhematic section                                            ', 1, N'A rhematic section (or section for short) is a maximum segment of words within a unit. The majority of units are uninterrupted and have only one section. Sections in the unit diagram have a uniform formatting (line, color, underline) to show the members and boundaries.', N' ', NULL, N'2017-05-31', N'                                                            ', 287);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (333, N'I', N'rhematic sectioning                                         ', 1, N'(rhematic) sectioning is the display of sentences, giving their formated units and secions according to the rules of sectioning. (for the rules, see es_sectioning oofilnum=33)', N' ', NULL, N'2017-05-31', N'unit diagram                                                ', 288);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (195, N'I', N'rhematic unit                                               ', 1, N'Unit is short for rhematic unit.
A (rhemtaic) secion is top the part of the verbal or independent structure, excluding any verbal substructure (VP).
It is the explicit or elliptical verb or independent word and all its subordinate words down the chains, excluding any subordinate verbs and their subordinates. It has exactly one verb or independent word, the head.

Every word belongs to exactly one unit.  (Words can belong to more than one structure).
units form a partition of the independent unit. That is, each word of the independent unit belongs to one and only one unit.', N's', NULL, NULL, N'                                                            ', 289);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (314, N'I', N'rhetorical                                                  ', 1, N'a rhetorical main clause is a kind interrogative main clause that expects a positive or negative confirmation.
Essentially it represents an assertion.', N' ', NULL, N'2017-05-31', N'                                                            ', 290);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (455, N' ', N'rift                                                        ', 1, N'A rift is a verbal unit that intervenes between the head unit and the dependent unit in the unit diagram but has a higher unit/indent level than the head unit.
The unit/indent level is the number of direct superior verbs above the unit verb.
A rift causes line crossing in the unit diagram. 
The dependent unit always has one less indent than its head.
The head unit is the nearest next-highest unit on either side, disambiguated if needed by an up or down arrow.
The rift makes identification of the unit head-dependent relation more difficult but still does not prevent this identification.
A full rift would be a verbal unit between the head unit and the dependent unit but having the same level as the head unit. 
These would prevent head-dependent unit identification. These are prohibitid.

', N' ', NULL, N'2019-08-28', N'                                                            ', 291);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (197, N' ', N'role                                                        ', 1, N'The term role in grammar syntax generallly means "function" in the structure or even "relation", and it is occasonally used that way in GNTGC. However the term is downplayed in GNTGC because more often in the grammar literature it refers to semantic roles, also called thematic roles, such as agent and patient, which parallel syntax but are not treated in GNTGC.
', N's', NULL, NULL, N'                                                            ', 292);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (11, N' ', N'same reference source                                       ', 1, N'same reference source means having the same original source.
The infinitival object or periphrastic participle has the same subject as its finite head verb  (a.osrcptr=b.osrcptr) see report.samesubj for most of them)
The conjuncts may have the same reference source. (see report=''DOSID, DOSUN)
The Granville Sharp rule involves same source (two names for the same entity).
A number of reports depend on having two words with the same original reference source.
DOSUN, DOSID, DOAID, SUBJO, and all the unitary verb reports and other reports with report.samesubj=.t. (a.osrcptr=b.osrcptr)

SELECT * FROM syntxsql where ''DOSUN''$wholesql OR ''DOSID''$wholesql OR ''DOAID''$wholesql OR ''DOAID''$wholesql OR ''SUBJO''$wholesql into dbf tempdbf1
', N'?', NULL, N'2019-04-11', N'                                                            ', 293);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (199, N' ', N'second position attributive vs. substantivized app          ', 1, N'How can the second position attributive be distinguished from the substantivized articular appositive?
(A substantivized app is not a noun, which can never be attributive.)
They are both articular nominalized structures and modifiers with case agreement, but one is attributive and one is substantival.
The attributive has gender and number concord. But the substantivized appositive lacks gender or number concord.
Otherwise, it would be second position attributive.
There are, however, rare, occasional exceptions where the "second position attributive" is far separated  or is coordinated with other noun appositives.
Then they can be called an appositive even with full concord.
', N'?', NULL, NULL, N'                                                            ', 294);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (200, N' ', N'secondary relations                                         ', 1, N'Secondary Relations (secondary means occasional and extrahierarchical and outside the discourse/conjunctive/reference systems)
It is the fifth (shadow) relation world
[Jun17 secondary relations meant r2report, which is now reduced to octyp and than)

(Putting secondary relations in perspective with other relations)
Kinds of relations
	Word relations (selfjoin) (all gnt.colnam containing ptr)
		Proxomal hierarchical head-dependent pairs
			(hdptr,mvptr,mcptr), hierpair.dbf
		Secondary relations (selfjoin)
			distal (including transv.dbf), corresp.dbf
				(distldep,distlhd,kaigrp)
			trinary relations (some implicit)
				(octhanptr for grel=OC and semfunc=THAN)
			adverbial (especailly too)
					(refadv)
			mood cue verb (negptr),negcptr,negjunct
			relative pronoun-head
				(rptr)
		Conjunctive web
		Referencing
		(eptr,osrcptr,srcptr,srcptr2)
		Discourse
		(eqptr,eqptr2)
		Secondary selfjoin relations (in gnt.dbf) always create trinary relations conceptually with gntnum and hdptr.
	Construction membership relaitons
		sib (hdptr)
		kaigrp (kaigrp)
		mengrp
		somegrp
		structure,clause,unit,(hierpair.dbf)', N's', NULL, N'2012-01-21', N'                                                            ', 295);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (331, N'I', N'section                                                     ', 1, N'A rhematic section is segment, a maximum continuous (uninterrupted) sequence of words, in a rhematic unit.
A rhematic unit is the top of any VP or independent structure (minus any subordinate VP).
Like VP, units have heads, but unlike VP they may be semistructures rather than complete structures.
Sentences are maximum coordinated independent structures.
Units and VP have heads, but sentences and sectors do not always have heads.
Units form a partition of independent structures, and sections form a partition of units.
Sentences and sections and independent structures are segments (uninterrupted), 
	but units and dependent structures (i.e. dependent components) are not necessarily segments.
Of the seven hierarchical partitions of the NT (book, chapter, period, sentence, independent structure, unit, section)
	only units are not segments (uninterrupted).
Verses, structure blocks, sectors, detachments, outliers are also segments.
The process or result of identifying the sections and units of sentences by underlining, bolding, italics, color and indenting is called rhematic sectioning.
Independent structures are unique in being partitioned into both unit/sections and components; 
	sections are the physical partition, and components are the hierarchical partition.
All structures, including independent structures, are partitioned into components, 
	but dependent structures are not partitioned into units and sections, 
	although they are partitioned into odd-numbered sectors,
	although the .
18% of units are interrupted. (5% of units are one-word).
53% of structures are one-word.
5.9% of multi-word structures (syntagmas) are interrupted.
3.5% of multi-word structures (syntagmas) are gapped.

', N' ', NULL, N'2017-04-05', N'rhematic section                                            ', 296);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (332, N'I', N'sectioning                                                  ', 1, N'(rhematic) sectioning is the display of sentences, giving their formated units and secions according to the rules of sectioning. (for the rules, see es_sectioning oofilnum=33)', N' ', NULL, N'2017-05-31', N'rhematic sectioning                                         ', 297);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (339, N' ', N'sectioning line                                             ', 1, N'Normally there is one section line per verb, but sometimes a section line has two verbs if one heads a terminal unit.  Lines always begin or end on a unit boundary The indentation of the line gives its level in the hierarchy (see es_sectioning.odt).', N' ', NULL, N'2017-05-31', N'                                                            ', 298);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (201, N'I', N'sector                                                      ', 1, N'a sector is a maximum continuous sequence of words (segments) in a structure, or a maximum continuous sequence of non-structure  words (segments) in the structure block that interrupt the structure. Most structures are uninterrupted and have only one sector. Interrupted structures alternate between structure sectors and interrupters.
There are four sector types:
s.	structure sectors
	h	head sector (containing the structure head)
	d	detachments (not containing the structure head)
i.	interrupters
	p	postpositive interrupters (containing only postpositives)
	g	gaps (containing non-postpositive non-structure wirds)

Structure blocks contain alternating structure blocks (s) and interrupters (i): s, sis, sisis. There are even 5 blocks with sisisis.

interrupters of an interrupted structure. The combination of member and nonmember sectors is a structure block. sectors alternate between member sectors and nonmember sectors. There are up to seven sectors in any structure block, but the great majority of structures only have one sector (they are uninterrupted structures). The sector boundaries are the place in the word sequence where a change between member and nonmember occurs. The first and last sectors are always member sectors. Each word may be in several different sectors because each word may be in several different structures.

', N's', NULL, NULL, N'                                                            ', 299);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (202, N'I', N'segment                                                     ', 1, N'a segment is a continuous sequence/set of NT words without any interruption by other non member words.
(segment may be interrupted by punctuation)
A segmentation (partition) is a NT-wide. For every segment type, every word in the NT must belong to a segment of that type.
It is understood that the segment is a maximum sequence of the same kind of word, not just any continuous sequence.
A random two continuous verses is not a segment, unless it belongs to another named segment type.
Examples of segments are:
book,chapter, verse, period,senp,independent structure (is); section,(detachment), line; gap, block ,colonseg
Examples of nonsegments are,structure,unit, semistructure, predicate, construction, discourse, dependent component, VP, PP, articular phrase.

There are two types of segments: partition and overlapping.
In partition segmentation, each word belongs to one and only one segment of that type.
But in overlapping segmentation (gap, structure block), a word may belong to more than one segment of the same kind.
In partition, a segment may be a subsegment of another segment but not in it. In Overlapping, a segment may contain a subsegment (a segment may be IN or include another segment).
', N's', NULL, NULL, N'                                                            ', 300);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (498, N' ', N'selfjoin                                                    ', NULL, N'A selfjoin is a FK relation between a child row and a parent row of the same table via an alias FK.
For example "SELECT b.gntnum as gntnumb,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr" is a selfjoin between the dependent GNT occurrence and its head.
', N'r', NULL, N'2020-12-12', N'                                                            ', 301);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (204, N' ', N'semantic role                                               ', 1, N'See role.  The concept of semantic role or thematic role, such as agent and patient and experiencer, is a syntax topic that is not included in GNTGC.
', N's', NULL, NULL, N'                                                            ', 302);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (205, N'I', N'semistructure                                               ', 1, N'a semistructure is a structure with one or more substructures (branches) removed.
It is like a structure in that it has only one head and all other members are its direct subordinates.
but it is unlike a structure in that some of the subordinates are missing.
A predicate is a semistructure of the clause because it is headed by the verb but missing its subject.
Core, section, layer are all semistructures.
A head with a random group of dependents is not necessarily a semistructure because if any dependent is missing, all the dependents of that missing dependent (its whole substructure) must be missing from the semistructure. Any member of the semistructure must have all the superiors in the chain of command up to the head as members of the semistructure.', N's', NULL, NULL, N'                                                            ', 303);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (206, N'I', N'sentence                                                    ', 1, N'Normally the sentence is determined by the EU editors. The sentence is normally the set of words bounded by two period marks. However 14% of the sentences end with question marks instead of period marks. Some question marks are internal to the sentence, but others end the sentence. So the decision to end a sentence with a question mark or not is made by GNTGC by a set of objective principles. The NU editors are typical modern editors who perfer to shorten sentences and make more of them. They often put periods before relative pronouns or subordinators, making the following clauses main even though their form is subordinate. GNTGC has followed all these NU periods except one, the period that the NU editors put in John 1:3. This period appears to GNTGC and to most translators in most languages to be exegetically erroneous, not merely a modern shortening editor''s punctuation option.


English grammars are a source of endless confusion between sentences and clauses, involving untestable notions of complete thoughs, standing alone and requiring subjects and predicates and impressive sounding but imprecise qualifiers like compound, simple and complex sentences, compound-complex sentences  and compound predicate. The English sentence terminology is quite inexact as applied to English. Each grammarian is sure that his description is exact but others disagree because all these terms have poorly defined subjective edges. However the attempt to apply these vague English grammar terms to Greek, as if grammar were universal, is much worse than in English. The basic rules for English and Greek clauses are different. English clauses need explicit subjects but Greek clauses do not, so the distinction between a compound sentence and a simple sentence with a compouond predicate does not apply to Greek. English grammarians often believe that their English terms apply to other languages, but this is parochial. 

It is better for Greek to declare its independence from English and develop its own terms. Therefore the terms compound sentence, simple sentence, complex sentence and compound predicate are abandoned and replaced with single-headed and multi-headed sentences. The term complex is rejected outright. In English the idea of complex sentences does not mean simply a sentence with a subordinate clause. This is clearly seen in every definition of complex sentences which include notions of complete ideas and standing alone. These vague ideas do not apply to Greek. GNTGC sees clauses as structures inside structures, not standing alone. In Greek, if not in English, it is better to say sentences with subordinate clauses than to say complex sentences because complex implies ideas of standing alone or complete ideas that are unsustainably fuzzy in Greek.  In the English sentence WHOEVER WANTS CAN COME, there are clearly two finite verbs and a subordinate and main clause and no stand-alone smaller than the whole sentence. So it is complex by the subordination definition, but not complex by the stand-alone definition? Complex sentence is an idea that tries to apply to clauses, not sentences, but is even ambiguous with clauses.

Here is a typical definition in English grammar: A complex sentence contains an indpendnt clause and a depenent clause. An independent clause can stand alone as a sentence and makes a complete thought, and a dependent clause cannot stand alone.

Consider the direct discourse sentence HE SAID "THEY SAW IT". There is no subordinate clause, although there is a dependent main clause. Although the sentence contains two clauses, they are not two stand-alone clauses because one is inside the other and part of it.
The defective idea of complex sentences refers to the stand-alone idea without clarifying anything about it.

GNTGC would be willing to have a term like multi-level sentence for a sentence with subordinate clause because it does not contain mushy ideas like stand-alone or complete thought or explicit subject.

Translation from vague English terms that do not apply well to Greek over to precise GNTGC terms for Greek
mushy English grammar terms				precise GNTGC Greek grammar terms
compound sentence 							multi-headed sentence
simple sentence with compound predicate	multi-headed sentence
simple sentence								single-headed sentence (independent structure)
complex sentence							multi-level sentence
compound-complex sentence 				multi-headed, multi-level sentence

Since in Greek there is no difference between a compound sentence and a simple sentence with compound predicate, the compound terminology is inappropriate for Greek. Since the stand-alone idea is undefined and required for the complex terminology, it is below the standards of GNTGC which requires operational definitions.






see the two, very complete, esections on sentences', N's', 11, NULL, N'                                                            ', 304);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (209, N' ', N'seven suppletives                                           ', 1, N'The Seven Verb Suppletives.

1			2				3				4			5				6th principal part	roots				second lexemes
AIREW		ELEW			EILON						jRJMAI			jREQJN			AIRE, ELE
			AIRJSOMAI	EILA
ERCOMAI	ELEUSOMAI	JLQON		ELJLUQA										ERC, ELUQ
ESQIW		FAGOMAI		EFAGON														ESQ FAG
LEGW		EREW			ELEXA						EIRJMAI		ERREQJN			LEG, EP, ER		EIPON/EIPA
ORAW		OYOMAI		WYA						EWRAMAI		WFQJN			ORA, OY, ID		EIDON/EIDA
TRECW	DRAMEOMAI	EDRAMON				DEDRAMAI						TREC, DRAM
FERW		OISW			JNEGKON		ENJNOCA	ENJNEGMAI	JNECQJN			FER, OIS, ENEGK
							JNEGKA
							
If two roots go together in one conceptual verb, the conceptual verb is called a suppletive. There are only 7 suppletives. Roots are more radical than tense stems. Two tense stems can come from the same root, for example KALEW/EKLJQJN or LAMBANW/ELABJN or ISTJMI/ESTJ. Gramcord, and GNTGC following them, has two treatments of suppletives, one-lexeme and two-lexemes. If there is no overlap of roots within the simplex within a principal part, they are combined into one semantic simplex (and one lexeme per prefix). But if overlap occurs within the simplex and principal part, then the suppletives are divided formally into two verb lexemes, even though they are conceptually the same. 

The LEGW lexeme has the roots EIPON and ELEXA in the third principal part, an overlap. The ORAW lexeme has the EIDON and WYA roots in the third principle part. So those two conceptual simplexes with overlapping roots in the same principal part are divided into two semantic lexemes, but the other five are kept in a single semantic simplex because they have no overlaps. Interestingly the original semantic lexemes, LEGW and ORAW, even after EIPON and EIDON are split off are still suppletives because they still contain two of the three original roots. So not only are there 7 consceptual suppletive simplexes, but there are also 7 actual semantic suppletive simplexes. These facts (one or two simplexes or lexemes) are necessary to understand when constructing lexeme searches. There are 22 semantic lexemes and 31 morphological lexemes in the ERCOMAI-ORAW simplex family. There are 10 more semantic lexemes and 21 more morphological lexemes in the EIPON-EIDON semantic simplex family. The statistical or cases-by-case search on the whole conceptual lexeme or simplex requires an OR. GNTGC uses both lexical and morphological simplexes, so, in addition to the two extra semantic lexemes, EIPON and EIDON for LEGW and ORAW, there is an extra morphological lexeme for each root variant.  

Although this description sounds excessively complex, it could only be simplified by saying more or oversimplifying and omitting some actual facts. Ignoring detail is OK but denying them in treatments, assertions and results is not. It could also be "simplified by building a super verb to contain both simplexes, but the "simplification" would be even more complex and for only a few exceptions. Conceptually such complexity is unnecessary and an obstacle to learning, but unfortunately Greek morphology is not necessarily as simple as we could imagine or wish. Greek suppletives derive, at least in part, from Indoeuropean. English bear is Greek and Latin fer. and English or German bring is a suppletive from ber-enek just like the two roots of the Greek suppletive. And the Latin fero, sustuli, latus is a 3-root suppletive. We see this in the related English words reference and relation. Theologians sometimes make an etymological distinction between LOGOS and RJMA, but they go together in the suppletive verb LEGW, and the Greeks felt the synonym.


Pronouns may also be suppletives. The article has two roots, one with the rough breather and one with TAU. OUTOS has the same suppletive pattern. The Personal pronoun EGW is a suppletive with ME, but SU, JMEIS, UMEIS are not suppletives. OS is also a suppletive because of genitive OUTOU.
SELECT distinct lxclass,sslemma,lxclass,ssupplet FROM lexeme WHERE ssupplet>'' '' into cursor supplet
*12 lexical suppletives

SELECT lxclass,sslemma,ssart,MIN(mslemma),MAX(mslemma),MIN(mslxdecl),MAX(mslxdecl),MIN(SUBDECL3G),MAX(SUBDECL3G) ;
	FROM parsedinfl WHERE lxclass<>''V'' AND case>'' '' ;
	AND NOT sslemma+ssart in (SELECT sslemma+ssart FROM lexeme WHERE ssupplet=''S'');
	GROUP BY lxclass,sslemma,ssart HAVING COUNT(distinct SUBDECL3G )>1 INTO CURSOR declsupplet
*51 there are 51 declensional suppletives (by declension) in addition to the 5 declnsional lexical suppletives (by root)
SELECT lxclass,sslemma,ssart,root,MIN(mslemma+ppart),MAX(mslemma+ppart);
	FROM parsedinfl WHERE mslemml=''L'' AND NOT sslemma+ssart in (SELECT sslemma+ssart FROM lexeme WHERE ssupplet=''S'');
	GROUP BY lxclass,sslemma,ssart,root HAVING COUNT(distinct mslemma+mart )>1 INTO CURSOR alternatsupplet
*78 there are 78 alternative supplements, simplexes with alternative morphological lexems (class=BJMNOV)
* but notice that in half of the verbs, the alternative has  ppart>1

But there is an overlap between the declensional and alternate suppletives of 27
SELECT * FROM declsupplet WHERE sslemma in (SELECT sslemma FROM alternatsupplet)
*27
So there is a totol of 114 simplex suppletatives (out of 4053 simplexes or 2.8%)  of all 3 kinds
WAIT WINDOW 12+51+78-27
*114
SELECT sslemma FROM supplet UNION sele sslemma FROM declsupplet UNION sele sslemma FROM alternatsupplet
*114 simplex suppletives of the 3 kinds
*see view under suppletives in comment for more comment on suppletives and  removing msupplet 15Mar27', N' ', NULL, NULL, N'                                                            ', 305);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (395, N'I', N'shared dependent                                            ', 1, N'Shared dependents are distal dependents. They are shared between two or more conjunct heads. They are part of coordinate constructions.
Shared dependents are an important part of Greek syntax. Like ellipsis and conjunctions and pronouns, they are part of brachyology, making sentences shorter.
For example it is often important to know if a word is articular or anarthrous.
An articule often modifies the first conjunct proximally and the subsequent conjuncts distally. 
The subsequent conjuncts are understood to be articular even though they lack their own article dependent. The one article is a shared dependent.
', N' ', NULL, N'2017-06-03', N'distal dependent                                            ', 306);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (212, N'I', N'sib                                                         ', 1, N'The sib or sibling of a word is another word with the same head.', N's', NULL, NULL, N'sibling                                                     ', 307);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (396, N'I', N'sibling                                                     ', 1, N'Siblings are words with the same head.', N' ', NULL, N'2017-06-03', N'sib                                                         ', 308);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (360, N'I', N'simple sentence                                             ', 1, N'a simple sentence is an imprecise English grammar term not used in GNTGC because of the ambiguity. It is usually replaced in GNTGC with single-headed sentence. However in Greek there is no difference between a simple sentence with a compound predicate and a compound sentence. They are both multi-headed sentences. A head of a Greek sentence is an independent word.

In English a simple sentence is ambiguously contrasted with a compound sentence and a complex sentence. In GNTGC, a single-headed sentence may or may not have a dependent clause. In GNTGC, a single-level sentence may be single-headed or multi-headed.', N' ', NULL, N'2017-06-01', N'                                                            ', 309);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (363, N'I', N'single-headed sentence                                      ', 1, N'a single-headed sentence is a sentence with one independent verb and one independent structure.

It replaces the confusing English term simple sentence.
Simple sentence might mean single-headed (contrasted with compound) or single level (contrasted with complex) or both.
In English a simple sentence with a compound predicate is called a multi-headed sentence in GNTGC, just like a compound sentence.
', N' ', NULL, N'2017-06-01', N'                                                            ', 310);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (428, N'I', N'single-level sentence                                       ', 1, N'A single-level sentence is a sentence (multi or single-headed) with no dependent clause. It may be a fragment.
', N' ', NULL, N'2017-06-01', N'                                                            ', 311);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (213, N' ', N'solecism                                                    ', 1, N'The term solecism refers to a grammatical error, usually in Revelation. In GNTGC this is confined to violations of case agreement primarily and sometimes in gender agreement.', N' ', NULL, NULL, N'                                                            ', 312);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (214, N' ', N'specifier                                                   ', 1, N'A specifier is a modern component structure (CS) term in x-bar grammar, rejected by GNTGC, or at least buried at a low level. It generally refers to the non-head component of the binary join, although the definition varies somewhat from modern author to author. The article determinants or adverbs are a typical examples of specifiers. They are typically modifiers. This specifier nuance is not used in GNTGC where structures are all what are called maximal projections in CS. FGENT is a word grammar and not a node grammar. From the GNTGC perspective the xbar system creates unnecessary node clutter, repeating the same word as a component node and then again as a head node. CS goes round in circles by first muddying the hierarchical concept with a false equality  in the join diagram and then trying to repair the diagram damage by labeling the head.  In spite of its wide-spread lemming-like acceptence in grammatical acedemia, the CS specifier-head join is clutzy. It violates Occam''s rasor. For more specific critique of the difficulty of the determinant concept in Greek, see the term determinant. The exact line between determiners and specifiers is fuzzy in modern grammar, but the user of GNTGC does not need to get bogged down in that ambiguity swamp because GNTGC explicitly rejects both terms as necessary for NT Greek grammar.




', N' ', NULL, NULL, N'                                                            ', 313);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (215, N' ', N'standard and nonstandard inflection                         ', 1, N'Semantic lexemes (lexeme headed by lemma-lexart) are divided into one or more morphological lexemes (mlexeme headed by mlemma-mart). The semantic lexeme always has one morphological lexeme in which lemma=mlemma. That is the primary morphological lexeme, and the others, if any, are the alternate morphological lexemes.  The lemma OUTOS has four mlexeme.  14 lexemes have 3 mlexemes.  136 lexems have 2 mlexemes.  6011 lexemes have no alternates. The 6162 semantic lexemes are grouped into 4052 semantic simplex families. The 6335 mlexeme are grouped into 4187 morphological simplexes. The morphological lexemes have a single declension, conjugation and trunk. The semantic lexeme have a single article, prefix meaning.

Each inflection has a minimum of 4 lemmas, the semantic and morphological, both in the lexeme and the simplex. Verbs all have a lexical and simplex lemma per principal part (up to 6 each). Participles all have a lexical and simplex participial lemma for each participial domain. (There are 10 domains and some verbs have up to 7 of them).

Each morphological lexeme (mlexeme) may have several different inflections (gnt.ntword) in the GNT per parsing category (pars7), particularly contextual variants such as accent or capitalization. About 10% of inflections have variants. At most one of them may be the standard inflection per mlexeme and the rest are nonstandard. If the standard inflection for an occurring parsing category does not occur anywhere in the GNT, GNTGC invents one in the lexicon (parsedinfl), so that every occurring mlemma-mart-pars7 has exactly one (one and only one) standard inflection (gnt.mstword). 

Each semantic lexeme (lexeme) may have several different inflections (gnt.ntword) in the GNT per parsing category (pars7). At most one of them may be the standard inflection per semantic lexeme and the rest are nonstandard. 

The standard inflections of the primary mlexeme are all automatically standard inflections in the semantic lexeme. If a standard inflection occurs in an alternate mlexeme for a particular pars7 and no primary inflection occurs for that pars7, the the standard inflection of the alternate becomes an alternate standard for the semantic lexeme. The standard inflections in the alternatives that are not standard in the semantic lexeme are called standard-nonstandard. In this way all inflections are divided into primary standard (59%), alternate standard (7%), standard-nonstandard (0.3%) and nonstandard (33%). These percentages are percentages of occurrances in the GNT, not percentages of inflections.

Consider the form AMOI as part of the crasis K''AMOI (and to me). It is part of the lexeme EIS, which has three mlexemes, the primary EGW and the alternates ME and EME, since there are three different trunks. AMOI is a nonstandard inflection belonging to the alternate mlexeme EME. There is no dative singular in the primary mlexeme EIS, so the alternate standard form of AMOI is MOI in the other alternate mlexeme ME . MOI is the alternate standard of AMOI in the semantic lexeme EIS. EMOI is the standard-nonstandard inflection for AMOI in the EME mlexeme since EME has no standard inflections. The mlexeme EIS has the nonstandard forms AGW with the grave and acute and EGW with the grave and capital.

From a simple perspective of the semantic lexeme, forgetting about mlexemes, the inflections are either standard or nonstandard (stdl=S). Primary and alternative standard are standard and nonstandard and standard-nonstandard are nonstandard (stdl<>S).

19Sep14 
Nonstandard are eigher regular(stdl=2R), contextual (stdl=C) or irregular (stdl=I)
The main criteria for the regular word are:
1. no termexcep=T (termexcep=A is rarely possible)
2. no trunkexcep=T (trunkexcep=A is rarely possible
3. no contextual variations like grave, crasis, elision or second accent or contextual upper case for paragraph start. (stdm=C)
4. no irregularities, even minor ones like the moveable nu. (stdm=I)

After the 4 eliminators for regular inflections are passed, review all the regular candidates for the unique standard per mlexeme-pars7 and pick the most regular/least exceptional.
Typical Regular-but-not-standard would be the contracted form of contract 1S (an elininator for standard, stdm=R), seconds and minor exceptions (not eliminator for standard, stdm=2).

Minor exceptions like augment, back and prefix are tolerated in standard inflections.
Second mscjug, augment, ptrunk is tolerated as standard for verbs.
For exact definitions and criteria for contextual and irregularities and "regular but not standard", see nstword and nstreas.

There are distinct 19027 NT inflections. There are 17527 standard inflections in gnt. 2426 of those 17527 have nonstandard variants. 1132 of the 17527 standard inflections have no standard inflection in the NT.


Standard per lexeme rules
1. semantic lexeme standard per pars7: every lemma-lexart-pars7 has exactlly 1 mword with stdl=S
2. morphological lexeme standard per pars7: every mlemma-mart-pars7 has exactly 1 mword with stdl=S/M, i.e. stlm=S
Morphological lexemes and their inflections are either primary(mlemma=lemma) or alternate (mlemma<>lemma).



Inflections are broken into four types
1. stdl=S primary standard per lexeme in this pars7 (mlemma=lemma)
2. stdl=S variant standard per lexeme if there is no pars7 of any kind in the primary verb but there is a nonsecondary alternate
3. stdl=M alternate standard, standard per this alternate mlexeme but not for the lexeme 
	(every mlemma-mart-pars7 has exactly 1 mword with stdl=S/M, i.e. stlm=S)
3. stdl=2/C/I/R nonstandard
	a.	stdl=2 regular but not standard within the mlexeme, i.e. OK but not the very best
	b.	stdl=R regular occurrence form of the present contract lemma but not the standard dictionary form
	c.	stdl=C regular contextual variant altered due to grave accent, capitalization, elision etc
	d.	stdl=I irrigular (very rare)


SELECT IIF(stdl=''S'',1,IIF(stdl=''M'',2,3)) as stat,;
	iif(mlemma=sslemma,1,0) as prim,iif(cnt>0,1,0) as real, ;
	IIF(EMPTY(lemmaid),0,1) as lem ,sslemma,stdl,cnt as cnt1 FROM parsedinfl;
	INTO CURSOR temp1
SELECT real,lem,stat,prim,count(*),sum(cnt1) as cnt1,MIN(sslemma),MAX(sslemma),MAX(stdl) FROM temp1 GROUP BY real,lem,stat,prim

GNT occurrances
	semantic standard 				infl		occur
		lemmas	
			primary standard			1721	25419
			alternate standard		732	3561
		non-lemmas
			primary standard			9660	46364
			alternate standard		5134	17484
	morphologically standard
		lemas							20		99
		non-lemmas					51		326
	nonstandard (lem & non)
		primary						2217	34853
		alternate						735	10872

Invented inflections for GNT inflecitons
	semantically standard 
		lemmas
			primary standard			4972
			alternate standard		3337
		non-lemmas
			primary standard			705
			alternate standard		225
	morphologically standard
		lemmas						144
		non-lemmas					4
Non-GNT inflections					1
primary and alternate semantic standard are also morphologically standard.
morphologically standard but not semantically standard is an obscure and rare category that is standard for the mlexeme but not standard for the semantic lexeme but is not nonstandard either in the absolute sense of being irregular or contextual. Note that no nonstandard inflections are invented by GNTGC for the lexicon. nonstandard is absolute. If an inflection is nonstandard in a morphological lexeme, then it is also nonstandard in the syntactical lexeme and vica versa.


If we forget about primary and alternate mlexeme:
GNT occurrances
	semantic standard 				infl		occur
		lemmas						2453	28980
		non-lemmas					14794	63848
	nonstandard (lem & non)
		morphological lemmas		20		99
		non-lemmas					3003	46051

Invented inflections for GNT inflecitons
	semantically standard 			
		lemmas						8309
		non-lemmas					930
	nonstandard	
		morphological lemmas		144
		non-lemmas					4
Non_GNT inflections					1

SELECT IIF(stdl=''S'',1,0) as stat,;
	iif(mlemma=sslemma,1,0) as prim,iif(cnt>0,1,0) as real, ;
	IIF(EMPTY(lemmaid),0,1) as lem ,sslemma,stdl,cnt as cnt1 FROM parsedinfl;
	INTO CURSOR temp1
SELECT real,lem,stat,count(*),sum(cnt1) as cnt1,MIN(sslemma),MAX(sslemma),MAX(stdl) FROM temp1 GROUP BY real,lem,stat

primary standard			in the primary morphological lexeme, standard for the lexeme
variant standard			in the alternate morphological lexeme, standard in both
alternate standard		standard in the morphological lexeme but not in the semantic lexeme
primary nonstandard		in the primary morphological lexeme, but nonstandard
alternate nonstandard	in the alternate morphological lexeme and nonstandard in both
', N's', NULL, N'2012-02-10', N'                                                            ', 314);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (420, N'I', N'standard function                                           ', 1, N'Standard functions are substantival, adjectival or adverbial.
Dependent functions are standard or conjunctive.
Organizer functions are verbal or prepositional and are only head component functions,
	although head components may take any of the 6 functions.', N' ', NULL, N'2017-06-08', N'                                                            ', 315);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (292, N'I', N'standard lexical set                                        ', NULL, N'The standard lexical inflection is the standard representative of the lexical parsing (the set of all inflections with the same lexeme and parsing).
But some standard lexical inflections, like TINA\S, represent more than one lexical parsing (singular masculine accusative and plural neuter nominative and accusative).

The standard lexical set is the set of inflections in all the lexical parsings with the same standard lexical inflection and lexeme.
(Note that the inflection TI/S belongs to two lexemes and hence 2 different lexical parsings and standard lexical sets).
The term "standard lexical set"  is used  to include over 100 inflectionsin the 38 standard clitics (and the 2 unenclitics within them).
', N' ', NULL, N'2020-11-10', N'                                                            ', 316);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (344, N'I', N'structure                                                   ', 1, N'a structure is any word in the GNT plus all of its subordinate words of any rank. A structure is hierarchical, like a computer directory, built from iterative connections. The word is the head of the structure.  The structure head, if there is one, is not in the structure. Each other member of the structure has exactly one head. In constituent structure or dependency or word grammar, the structure is called a projection of the word. The term phrase, as in NP, is always used as a synonym of structure in GC, even though the term phrase has many incompatible definitions in general grammatical literature.
', N' ', NULL, N'2017-05-31', N'phrase                                                      ', 317);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (217, N'I', N'structure block                                             ', 1, N'a structure block is the first and last word of a structure and all the words between, whether they are in the structure or not. A structure block is an uninterrupted segment (like an independent structure or a sentence or a section or a verse or chapter or book), but a structure may be unterrupted (like a unit).
', N's', NULL, NULL, N'                                                            ', 318);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (414, N'I', N'structure by category and class                             ', 1, N'Phrases may be named after their class, lexical category or function

				lexical category			dependent function	class
Organizer		verb phrase VP									clause, infinitive phrase, participlial phrase
				prepositional phrase PP							proper and improper prepositional phrase
Standard		substantive phrase		substantival phrase	noun phrase NP, personal pronoun phrase
				adjective phrase			adjectival phrase		adjective phrase, generic pronoun phrase, article phrase
				adverb	phrase				adverbial phrase		adverb phrase, particle phrase, interrjection phrase
Conjunctive	conjunction phrase		conjunctive phrase	conjunction phrase
Note that adjective phrase and adverb phrase are ambibuous.
', N' ', NULL, N'2017-06-08', N'                                                            ', 319);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (368, N'I', N'structure detachment                                        ', 1, N'a structure detachment is a sector of a structure that does not contain the structure head', N' ', NULL, N'2017-06-02', N'                                                            ', 320);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (477, N' ', N'structure head, head of a structure                         ', 1, N'the structure head, or head of a structure, is the word inside the structure that defines the structure; it is the head component.
The head of the head is called the matrix head of the head or of the structure.
The structure is a dependent component of its matrix.
Since there are two heads associated with every dependent structure, they are distinguished by calling them the structure head and the matrix head.
The head of a word is unambiguous because a word cannot be its own head so that each word has only one head. The head of a word is its matrix head.
', N' ', NULL, N'2019-11-16', N'                                                            ', 321);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (220, N'I', N'structure properties                                        ', 5, N'The structure properties are
	interrupted structure
	structure block
	sector
	head sector
	structure detachment
	interrupter
	segment
	comparisin between unit terms and structure terms', N' ', NULL, NULL, N'                                                            ', 322);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (318, N'I', N'subjunctive mood                                            ', 1, N'subjunctive is the finite verb mood meaning should primarily for subordinator clauses
	mainly with subordinator EAN, INA, MJ, OPWS, OTAN.
9% of finite verbs are subjunctive.
Negative aorist imperative uses subjunctive instead of aorist.
', N' ', NULL, N'2017-05-31', N'                                                            ', 323);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (349, N'I', N'subordinate                                                 ', 1, N'In GNTGC, a subordinate always refers to a direct subordinate word, the dependent of a dependent of the dependent of that dependent and so on down the chain to the terminal word.  Terminal words have no dependent or subordinate. If a word has rank 2 in a chain of three, it has one subordinate in that chain, although it could have more or less subordinates in other chains.

Theoretically every word of lower rank could be considered a subordinate as is done in the military; however GNTGC rejects this usage completely.

The term subordinate is also used to describe a non-main clause. The two uses overlap but do not coincide. The subordinate clause is virtually always a dependent (never a remote subordinate), although rarely subordinate clause are independent fragments and not dependent. The signal that makes subordinate clauses subordinate is a subordinating word like a subordinator or relative pronoun. Main clause are also often dependent (because they have a head) but are never subordinate clauses (because they lack subordinating words).
', N' ', NULL, N'2017-05-31', N'                                                            ', 324);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (278, N'I', N'subordinate clause                                          ', 1, N'All VP headed by a finite verb are clauses. Aside from the issue of dependent/independent, clauses are either main, subordinator, relative or relative interrogative.
The three caluse types that are not main are subordinate. Main clauses are clauses that lack any subordinating marker.
A subordinate clause is a subordinator clause or a relative clause or a relative interrogative clause. It has a finite head and a subordinating marker.
It contrasts with a main clause, which has no subordinating marker. Normally it is also a dependent clause but rarely it is an independent fragment.

Note that although the term "subordinate" in iteslf generally refers to hierarchy (either a dependent or a remote subordinate down the chain), 
	the term subordinate clause is irrespective of hierarchy and may be dependent or independent.

When dependence and subordination are both considered, there are 6 types of clause.
Clauses may occur in the following 6 compinations
Independent main clause					3306
Dependent main clause						789
Dependent subordinator clause				1341
Dependent relative clause					643
Dependent relative interrogative clause		93
independent subordinator clause fragment	6
There are no independent relative or relative interrogative clauses.', N' ', NULL, N'2017-05-31', N'                                                            ', 325);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (479, N' ', N'subordinating marker                                        ', 1, N'The subordinating marker is a subordinator or relative or interrogative relative pronoun used as such.
It is lexically based but syntactical/functional.
The subordinating marker identifies its matrix clause as a subordinate clause,
	as opposed to a main clause, which lacks the subordinating marker.
', N' ', NULL, N'2019-11-16', N'                                                            ', 326);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (224, N'I', N'subordinator clause                                         ', 1, N'SUBORDINATOR is a subordinating conjunction. Report=SCONJ.
It usually links a kind of subordinate clause to a head, often another clause. Subordinators are part of the conjunctive web.
(However, QCONJ is also a kind of subordinator).
A subordinator is one of the four substarters: subordinator, interrogative conjunction, relative pronoun, interrogative pronouns.
(Other starters are: coordinating conjunction, article, preposition (proper and improper))

A SUBORDINATOR CLAUSE is any clause containing an immediate subordinator.
Subordinators, like all functional conjunctions, are basic, having no dependents or head relations.
Putting the subordinator in the subordinator clause, but not as its head, is one of the most controversial hierarchical decisions of the GNTGC system (even though other systems like OTO and other CS also do it) because it seems intuitive that the subordinator goes between the subordinate and superior structures that it mediates.  In fact, in the tree diagram, the subordinator is moved up into that visable mediator position.
The main reason for making subordinators basic is to perserve the uniform character of all clauses (headed by finit verbs) and a consistent phrasal naming convention (the structure is named first after the class of its head, and the head is the definer and representative of the structure and its internal character).

Although subordinator is a standard grammatical term (Trask claims that it is replacing subordinating conjunction), subordinator clause is not a classical term.  Often grammarians try to make do with the terms independent or main clause and subordinate or dependent clause.  However, the independent-dependent/subordinate axis does not coincide with the main-nonmain axis. Lots of main discourse clauses are dependent. And some incomplete sentences have independent subordinator clauses.  The term that I have chosen to describe nonmain clauses is substarter. A starter is a signal word that signals the start (or near-start) of a type of phrase. Articles, prepositions and coordinating conjunctions are examples of starters.  Substarters are starters that start a nonmain clause. They are relative pronouns, subordinators, interrogative pronouns and interrogative conjunctions. It is not always recognized that the feature that actually characterizes a main clause is not its independence, but its absence of a substarter.  So the three substarter clauses are subordinator clause, relative clause and interrogative clause.   Subordinator clause is a particular kind of substarter clause, one that contains a subordinator.  In spite of the fact that subordinator clause is not a classical term, there is no other good name for this particular kind of clause (one of the four kinds of clauses, speaking categorically). Alternatively it could be called a subordinating conjunction clause, but that is even longer.

Some modern grammarians attempt to break subordinator clauses into adverbial clause and content or complement clauses (substantival).
They even give the subordinators different names.
Trask calls them subordinators and complementizers.
Huddleston calls them prepositions and subordinators (consistent nominclature is not a forte of modern grammarians).
In fact, Huddleston puts the "prepositions" over the verb and the "subordinators" under the verb.
All this is a very bad idea.
The the same clause might be adverbial or substantival, same subordinating conjunction, same clausal structure.  The formal, categorical structure should be named first and only then should the functional attribute be added to the structure name.
Here is a list of subordinators used for both adverbial and substantival clauses:

sele b.lemma,count(*),sum(iif(a.dfunc=''S'',1,0)) as cntsubs from gnt a,gnt b where a.gntnum=b.hdptr and b.report=''SCONJ'' and a.dfunc$''BS'' ;
	group by b.lemma having count(distinct a.dfunc)>1;
	into cursor dual_func_subordinators

SELECT dfunc,claustyp,count(*) FROM gnt WHERE class=''f'' AND claustyp>'' '' AND periodcmpl=1 ;
	GROUP BY dfunc,claustyp into cursor distrib_claus_by_dfunc_unit
There are numerous subordinators that are used either for adjectival or substantival clauses.


*Here we see a distinctuion where qconj=1 is like SCONJ/SCLAU and qconj=0 is like RCLAU
SELECT dfunc,claustyp,count(*),1 as qconj FROM gnt WHERE class=''f'' AND claustyp>'' '' AND periodcmpl=1 and gntnum in (sele hdptr from gnt where report=''QCONJ'');
	GROUP BY dfunc,claustyp ;
union SELECT dfunc,claustyp,count(*),0 as qconj FROM gnt WHERE class=''f'' AND claustyp>'' '' AND periodcmpl=1 and not gntnum in ;
	(sele hdptr from gnt where report=''QCONJ'');
	GROUP BY dfunc,claustyp into cursor distrib_claus_by_dfunc_unit
', N's', NULL, N'2012-01-21', N'                                                            ', 327);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (226, N'I', N'substantival                                                ', 1, N'A substantival is a functional description of a head or dependent word occurrence or dependent component or head component in a structure.
It refers to functions such as subject, object or genitive. Any class of word except conjunction may be a substantival.
A noun that functions adverbially is not a substantival as a dependent but is a substantival as a head component.
Substantival is not a fixed property of a lexeme except that nouns and personal pronouns always have substantival head component functions if they are not terminal.
', N's', NULL, NULL, N'                                                            ', 328);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (227, N'I', N'substantive                                                 ', 1, N'A substantive (a lexical category) is a noun or personal pronoun (class). Class and lexical category are inveriant properties/attributes of the lexeme.  
Substantives default to substantival functions.
If a lexeme is ever adjectival in any occurrence, it cannot be a substantive.
Until the 18th century, nouns and adjectives were lumped into one class, nomen.
At that time, nouns were separated from adjectives along functional lines.
Inconsistently, the same functional division has never been carried out in western grammar for pronouns until GC grammar.
The reason that GC grammar divided pronouns into two classes, substantival personal pronouns and adjectival generic pronouns, to parallel the noun-adjective division,
	was to preserve the lexeme class invariant while assigning each class a lexical category consistent with its default function.
Adjectives may have any of the three standard functions (substantival, adjectival or adverbial),
but substantives may only be substantival or adverbial, not adjectival.
Substantives and adjectives are both declensional (along with participles).
Adjectives may take any gender but nouns may not.
Nouns generally have only one gender, although a few have two.
Personal pronouns lack gender as a parsing category, but the reference source usually has some gender.

Class					substantival	adverbial
noun					71%			3%
personal pronoun		26%			0%+', N's', NULL, NULL, N'                                                            ', 329);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (399, N'I', N'substantive and substantival                                ', 1, N'Substantive refers to the class noun or personal pronoun.
Substantival refers to the function that these classes usually take.
The main substantival grammatical relations are subject, object, genitive, appositive and substantival predicate complement.
', N' ', NULL, N'2017-06-07', N'                                                            ', 330);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (401, N'I', N'substantive phrase                                          ', 1, N'A substantive phrase is a structure headed by a noun or personal pronoun, for example a NP.
A substantival phrase is a structure whose function is substantival in its matrix, for example an articular preposition functioning as a direct object.
A substantival syntagma whose head component includes a substantival head component function, for example an articular adjective.
', N' ', NULL, N'2017-06-07', N'                                                            ', 331);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (228, N' ', N'substantivized                                              ', 1, N'a substantivizer is a modifier with a substantival head component function, like attributive or genitive or appositive, that causes the non-substantive head to become substantival in context, at least internally as a head component. Usually such substantivized heads are themselves substantival in their matrix.
', N's', NULL, NULL, N'                                                            ', 332);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (229, N' ', N'substantivizer                                              ', 1, N'a substantivizer is a modifier with a substantival head component function, like attributive or genitive or appositive, that causes the non-substantive head to become substantival in context, at least internally as a head component. Usually such substantivized heads are themselves substantival in their matrix.
', N's', NULL, NULL, N'                                                            ', 333);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (230, N'I', N'substructure                                                ', 1, N'A substructure is a structure in a structure, a synonym for subordinate structure, either remote or immediate.
A structure of 10 words always contains 9 substructures, plus it may itself be a substructure.
All structures are substructures except the independent structures.
A dependent structure or component is an immediate substructure, which is the most common kind referred to.

', N's', NULL, NULL, N'                                                            ', 334);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (350, N'I', N'superior                                                    ', 1, N'In GNTGC, a superior always refers to a direct superior, the head or the head of the head and so on up the chain to the independent head. Each word has one superior of each rank higher than itself.  If its rank is 5, it has five superiors.

Theoretically every word of higher rank could be considered a superior; however GNTGC rejects this usage completely.
', N' ', NULL, N'2017-05-31', N'                                                            ', 335);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (232, N' ', N'supplement versus adjunct                                   ', 1, N'Supplements are a kind of adjunct that are more loosely connected to the head and its structure than ordinary restrictive or nonrestrictive or complementary adjuncts (modifiers).
see intimlev.dbf for a comparison of the relative intimacy of adjuncts and supplements as dependent components in the core or shell of a structure.
The components of the phrase/structure are either core or shell (more loosely connected) or conjunctive.
1.) Head, 2.) subject, 3.) complement and 4.) adjunct are in the core, and 1.) supplements and 2.) wholestructure and 3.) adverbial conjunction dependent components are in the shell.
Supplements are adverbial, mostly parentheses and interjections, while wholestructure components are substantival or attributive like clausal articles and appositives.', N'?', NULL, NULL, N'                                                            ', 336);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (233, N' ', N'supply                                                      ', 1, N'a suplied word is a Greek word supplied by GNTGC to take the place of the elliptical word (the implicit, unexpressed word) that is required by in syntax by the grammatical relation. (see ellipsis). It is mostly the form of EIMI required by the nominal clause, or a word borrowed from context that serves a dual function in an adjacent context.', N's', NULL, NULL, N'                                                            ', 337);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (235, N' ', N'syntactical                                                 ', 1, N'Syntactical is one of the two main branches of grammar along with morphological. In the word grammar it refers to the relation between dependent words and their head in the sentence (or sometimes beyond). From a different perspective it refers to the function of the components in a structure. The primary concept of syntax (besides the head-dependent pair) is the grammatical relation. The grammatical relation is then generalized into constructions, which sometimes have additional members and functions and relations. Order, hierarchy and punctuation belong to syntax.

In contrast, morphology refers to the structure of the lexeme and its inflections, particularly parsing, conjugation and declension and the morpheme breakdown including orthography, accents and diacritical marks. 

The unit of syntax is the sentence, but more especially the independent clause. Morphological words in syntax are with lexical and contextual semantics are used to convey meaning through speach. There is a circular relation between morphology and syntax. Syntax is the purpose of morphology from the speakers perspective. Morphology is the tool of syntax.
Some people use the word "syntactic" instead of syntactical. GNTGC uses "syntactical" parallel to grammatical and morphological, contextual, lexical, functional, substantival, adverbial, adjectival, relational, structural, hierarchical, etc.

The dictionary preferred form is morphological with morphologic as a variant.
The dictionary preferred form is syntactical with syntactic as a variant.
Syntax and morphology are the two branches of grammar. The majority of grammars say morphological and syntactic. None of them say  syntactical and morphologic, but some say syntactical and morphological, keping the parallel form of the parallel adjectives. That is the parallel GC has adopted.

', N' ', NULL, NULL, N'                                                            ', 338);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (449, N' ', N'syntagma                                                    ', 1, N'a syntagma is a multi-word structure (a head with one or more dependents)
a terminal structure is not a syntagma.', N' ', NULL, N'2019-03-04', N'                                                            ', 339);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (413, N'I', N'syntax                                                      ', 1, N'The 2 branches of grammar are morphology and syntax. Morphology describes the lexemes and inflections, their form and class, declension and conjugation.
Syntax builds on morphology. It describes how the words are connected to eachother hierarchally to form sentences and how the partners of the connections relate to eachother functionally.', N' ', NULL, N'2017-06-08', N'                                                            ', 340);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (496, N' ', N'table                                                       ', 5, N'A table (also called a file or an entity) is a grid of columns (identified by the column name colnam) and rows (identified by the unique key) (stored in filnam.dbf) in the Grammatical Commentary system.
The columns per table are identified by fcolnam.dbf.
', N'r', NULL, N'2021-12-12', N'file                                                        ', 341);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (499, N' ', N'table attribute                                             ', 1, N'A table attribute is a table column, but particularly a non-UK column.
The every column an attribute of any 1-column UK in the table (every table has 1 or more 1-column UK)..
The table (called an entity) is a rectangular grid of rows and colums with values per cell.
The columns of the tables are idntified in fcolnam.dbf with a fixed number of columns/attributes per table/entity.
Each row is a member (a particular kind) of the entity, identified by the unique value of one of its 1-column UKs.
The values of other attributes in that member (row) are the attributes of the member/row.
Attribute refes to the name of the column regardless of row, and value refers to the content of the column/cell in a particular row.
So either a UK/table (set) has attributes or a member (particular row/UK value) has attributes and attribute values.', N' ', NULL, N'2022-01-21', N'                                                            ', 342);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (456, N' ', N'tack-on relative clause                                     ', 1, N'20Jun19
A tack-on relative clause is a clause without subordinater that has no RP of its own (rptr=0) but has an indefinite pronoun like TI that acts like the RP.
The tack-on relative clause is coordinated with a real relative clause that does have its own RP (rptr>0).
There is only on such construction, the OP in 2C12: 6
It has justreas=68, justtyp=12, codpolnum=144, sqlnum=1864,1865', N' ', NULL, N'2019-06-20', N'                                                            ', 343);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (459, N' ', N'tack-on subject                                             ', 1, N'A tack-on subject is a nonverbal conjunct subject of a singular finite verb whose person does not agree with with the person of the verb but which is coordinated with an earlier sibling sibling that does agree in person with their common head verb. (see justreas=66)', N' ', NULL, N'2019-06-26', N'                                                            ', 344);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (301, N'I', N'tense                                                       ', 1, N'The six indicative tenses (present, imperfect, future, aorist, perfect, plusperfect) indicate both time (past, present and future) and aspect (continuing, indefinite, completed).
The other five tenses have only aspect and future tense. However aspect names the tense as follows:
aspect			tense
continuing		present
indefinite		aorist
completed		perfect

', N' ', NULL, N'2017-05-31', N'                                                            ', 345);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (238, N'I', N'terminal word                                               ', 1, N'A terminal word is a word with no dependents. 53% of GNT words are terminal. Same with a terminal phrase/structure. A terminal phrase is a 1-word phrase.', N's', NULL, NULL, N'                                                            ', 346);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (326, N'I', N'the 10 participial domains                                  ', 1, N'The ten participial domains are:
	present active
	present middle/passive
	future active
	future middle
	future passive
	aorist active
	aorist middle
	aorist passive
	perfect active
	perfect middle/passive
	
There would be 12 domains but present middle/passive and perfect middle/passive use the same inflections even though middle is active, confusingly. Each domain has one regular termination per person-number-case-gender within a conjugation. Finite verbs have person but not case-gender. Participles have case-gender but not person. Infinitives have none of these parsing categories.


', N' ', NULL, N'2017-05-31', N'                                                            ', 347);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (324, N'I', N'the 21 verb stem conjugations                               ', 1, N'semantic verbs usually have a single morphological verb, but some verbs have more than one morphological verb.
Semantic verbs and morphological verbs belong to simplex families.
Each morphological simplex has a single conjugation and a single stem per principal part and a single stem classification.
Stem classification specifies such things as first/second/third aorist, gutteral, liquid, dental, labial, W, MI endings.
There are 21 stem classifications in msvstemiw.dbf, and each morphological simplex belongs to exactly one stem classification.', N' ', NULL, N'2017-05-31', N'                                                            ', 348);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (323, N'I', N'the 28 morphological simplex conjugations by termination    ', 1, N'semantic verbs usually have a single morphological verb, but some verbs have more than one morphological verb.
Semantic verbs and morphological verbs belong to simplex families.
Each morphological simplex has a single conjugation and a single stem per principal part.
The conjugation specifies the termination per parsing category.
The conjugations also identify conjugation characteristics such as MI or w, first or second aorist, thematic or athematic, replication, alpha, epsilon and omega contract.
There are 28 conjugations for morphological verb simplexes listed in mscjug.dbf.
In addition to being classified by conjugation, verbs are also classified by stem (see msvstemiw.dbf)', N' ', NULL, N'2017-05-31', N'                                                            ', 349);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (325, N'I', N'the 6 principal parts                                       ', 1, N'The 6 principal parts of verbs are the first person singular inflection of present active, future active, aorist active, perfect active, perfect middle and aorist passive. On the stems of these six principal parts, all of the regular inflections may be derived if the conjugation is known. Some verbs have alternate principal parts. For example ISTJMI has 6 principal parts plus 3 alternates. The alternate principal parts are in alternate mlexemes with alternate mlemmas.
', N' ', NULL, N'2017-05-31', N'                                                            ', 350);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (294, N'I', N'third person verb                                           ', 1, N'A third person verb is a verb that only appears in third person.', N' ', NULL, N'2017-05-31', N'                                                            ', 351);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (246, N' ', N'to coordinate                                               ', 1, N'To coordinate (conjuncts) means to link them (one at a time) (usually via a conjunction) into the coordinate construction.  A coordinate (or coordinated) structure/word is a conjunct.  Coordinate is used as an adjective, verb and noun.', N's', NULL, NULL, N'                                                            ', 352);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (148, N' ', N'topic                                                       ', 1, N'The usual topic of a sentence is the subject or the fronted predicate complement or object, but the initial pendent construction is also a sentence topic.
A topic is an initial substantival structure or combination that opens the sentence.
The nominative pendant is a topic, like a sentence title.
Typically, the nominative pendant is an indefinite relative clause.
Later in the sentence, it is represented by a pronoun, often AUTOS.
However, the pronoun itself may be in any case.

In an infrequent variation, the topic assumes the oblique case of the pleonastic resumption pronoun.
See Act 2:22-23.
The oblique topic (sometimes an accusative of general reference) does not suffer from the same anomaly that the nominative pendant often does: having the wrong case.
Therefore, it is not necessary for the oblique topic hdptr to point to its resumsion pronoun. (it can point ot the verb as usual).
The simplest way to code this is simply to code them both as DO/IO etc and put phras2=PLEON on the pronoun.
This procedure fails to identify the oblique topic explicitly, but it can be found.', N's', NULL, NULL, N'                                                            ', 353);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (247, N' ', N'transitive complement                                       ', 1, N'A transitive complement of an adverb or preposition is a complement whose case (proto-function) is imposed by the head of the adverb or preposition, not by the adverb or preposition itself. Examples are KAQ EIS or WS ANQROPOI. Normally the preposition or adverb itself governs, not the grandparent, the case of the object.
Normally the word transitive refers to a verb type that takes direct objectives (governs the accusative). Those are then specifically called objects. However here it refers to the fact that the the case-governing word passes through the unparsed child to impose the case on the declensional grandchild. A transitive complement is not an object of its head like the OP.

', N' ', NULL, N'2014-01-30', N'                                                            ', 354);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (289, N'I', N'transitive verb, transitive object                          ', 1, N'A transitive verb is one that may take a transitive object (all objects of a verb except indirect object).
Transitive objects are 1.) accusative object or 2.) dative or 3.) genitive object. (DO, DD, ID, NC), DATOB, GO.
Accusative objects are 1.) direct object, 2.) direct discourse, 3.) indirect discourse, 4 non-discourse infinitival object.
SELECT a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/56.6,0) as pct FROM gnt a,grel g WHERE a.grel=g.grel AND a.acfpair=''OV'' AND a.grel<>''IO'' GROUP BY g.roword,a.grel,g.descr INTO CURSOR transitive_object_distrib_by_grel
All objects of verbs (acfpair=OV) are transitive objects except grel=IO.

SELECT t.verbtype1,a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/56.6,0) as pct FROM gnt a,grel g,gnt v,lexemev l,verbtype t WHERE l.verbtype=t.verbtype AND l.lemma=v.lemma AND l.lexart=v.lexart AND v.gntnum=a.hdptr AND a.grel=g.grel AND a.acfpair=''OV'' AND a.grel<>''IO'' GROUP BY g.roword,t.verbtype1,a.grel,g.descr INTO CURSOR transitive_object_distrib_by_grel
*Only transitive verbs (verbtype1=t) may take transitive objects

*accusative transitive verbs only take grel=DO,DD,ID,NC (even though DD,ID,NC are not actually accusave and even DO is sometimes not inflectionally accusative).
They are just CALLED accusative objects to distinguish them from DATOB and GO. They all have caseder=A.
SELECT t.verbtype1,a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/56.6,0) as pct FROM gnt a,grel g,gnt v,lexemev l,verbtype t WHERE l.verbtype=t.verbtype AND l.lemma=v.lemma AND l.lexart=v.lexart AND v.gntnum=a.hdptr AND a.grel=g.grel AND a.acfpair=''OV'' AND a.caseder=''A'' GROUP BY g.roword,t.verbtype1,a.grel,g.descr INTO CURSOR transitive_object_distrib_by_grel
', N' ', NULL, N'2017-05-31', N'                                                            ', 355);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (248, N' ', N'transparent report                                          ', 1, N'A report (technical grammatical relation) like WSTxx is transparent if the report is terminal and optional, i.e. if the construction and meaning were retained if it were removed.
', N' ', NULL, NULL, N'                                                            ', 356);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (252, N' ', N'trinary/mediatory functions/relations                       ', 1, N'Coordinating and subordinating conjunctions have a mediatory function in a trinary relation
	(three binary relations in a triangle).
Just as a standard relation is a pair, consiting of a dependent and a head,
	so a trinary relation is a triad, consisting of the first partner, the mediator/facilitator, and the second partner.
The hdptr of the mediator points foreward the second partner, head.
The antptr of the mediator points back to the first partner.
The mediator has a secondary relation to the partners, but facilitates/mediates a primary relation between the first partner and the second partner.
In the case of the subordinating conjunction,
	the mediated relation between the two partners is hierarchical and already explicit in the hdptr of the first partner.
In the case of the coordinating conjunction,
	the two partners are already sibs and their additional, mediated relation 
	is belonging as conjucts to the same conjunctive group.
	
coordinating adverbials like "also" (whether class=B or C) all have trinary relations, which are explicit thru antptr and restptr in the GNTGC. (Note that in this case the second partner is usually NOT the head of the mediator.)
Other non-coordinating adverbials (likewise) may also have triadic relations for limiting their scope to a substructure of their adverbial head verbs.

What is the relation between the triadic mediatory words and the conjunctive web and standard hierarchy?
The majority of the conjunctive web is explicitly mediatory. But main conjunctions are only technically mediatory. The partners that they join are sometimes vague and hard to pin down.  So the GNTGC does not track them. So this part of the conjunctive web is binary. Conversely, adverbial triadic words are part of the standard hierarchy.  So there is no close correlation between the binary-trinary division and the division between the conjunctive web and the standard hierarchy.


The main trinary relations are given in r2report.dbf
and REFADV    
', N'?', NULL, NULL, N'                                                            ', 357);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (482, N' ', N'true passive                                                ', 1, N'true passive (gnt.truepass) in GC is a status of transitive verbs (verbtype1=t) other than passive deponents (lexeme.lemvoic=P) in the passive voice (gnt.voic=P).
About a quarter of passive voice occurrences are not true passive because they are intransitive, link or passive deponents.

SELECT a.voic,a.truepass,l.lemvoic,v.verbtype1,COUNT(*),c.descr100 FROM gnt a,lexemev l,verbtype v,codes c WHERE l.lemvoic=c.code AND c.colnam=''LEMVOIC '' AND a.lxclass=''V'' AND a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=v.verbtype GROUP BY a.voic,a.truepass,l.lemvoic,v.verbtype1,c.descr100 INTO CURSOR truepass_lemvoic_verbtype1
', N' ', NULL, N'2019-11-18', N'                                                            ', 358);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (491, N' ', N'uninflected or unparsed lexemes                             ', NULL, N'Unparsed classs are preposition, adverb, interection, particle or conjunction, i.e, any word without tense or case. The other classes are parsed. 
Lexemes and occurrences are parsed or unparsed depending on class.
The two kinds of parsed classes are conjugational classes (verb: finite verb, infinitive, participle) and declensional classes (nouns, pronouns, article, adjective, participle). Participles overlap.
An uninflected lexeme is any lexeme whose standardized ending is invariant regardless of parsing changes (there may be irregular variants that are not determined by parsing).
Uninflected lexemes are  1.) a lexeme in an unparsed class or 2.) an uninflected noun or adjective, like ABEL or DWDEKA, whose ending does not vary with parsing.
This second kind of uninflectional is a declensional type.

An unparsed class is technically an uninflected class even though there are other uninflected lexemes in inflected classes. 
A parsed class is technically an inflected class, even though some lexemes may be uninflected.
Therefore, parsed and unparsed classes are better terms than inflected and uninflected classes.
Not every word in an inflected class is inflected, so unparsed lexemes are a subset of uninflected lexemes and inflected is a subset of parsed.
Inflections may be accented or unaccented. Clitics and a few other lexemes have mixed accented and unaccented inflections.

Morphology refers primarily to inflection, parsing and lexeme.
Inflection refers to the spelling, upper case, diacritical marks, prefix, stem augment, back, ending,  termination, compounding, i.e., to the physical festures of the word occurrence.
Lexeme refers to lemmas that group the inflections and to classes that group lexemes.
Parsing refers to tense, voice, mood, person, number, gender, case of the inflection and its classes.
Ideally there would be a one-to-one relation between inflection, on the one hand, and lexical parsing on the other. 
However some 5% of inflections have more than one parsing, and many lexical parsings have inflectional variants based on upper case, grave, enclitics and other irregularities.

																	Parsed Inflected	Clitic (unaccented)Compound Paroxytone
	conjugated (conjugational): finite verb and infinitive			Y			Y		EIMI, FJMI
			unaccented Hebrew verbs KUOM
	conjugated and declined: participle (inflected)				Y			Y
	declined (declensional): noun, pronoun, adjective, article	Y			Y		O, TIS, ME, SE 	OSTIS, TJNDE, TOIASDE
			higher numbers, transliterated Hebrew names.		Y			N
			unaccented Hebrew nouns ELWI
	unparsed (uninflected) preposition, adverb, conunction		N			N		EK, TE, GE, MEN	EIPER, MJTI, WSTE, WSPER
			unaccented elided (AP'', AF'', PAR'', UP'', K'', D'', T'', OUD'')
			
All inflections and classes are parsed or unparsed.			
Declined or declensional is a subset of parsed.
inflected and uninflected are subsets of  declensional.
parsed
	declensional
		inflected
		uninflected
	conjugational are all inflected.
unparsed are all uninflected, but may have variants', N' ', NULL, N'2020-09-13', N'                                                            ', 359);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (254, N' ', N'unique key                                                  ', 1, N'A unique key (UK) is a column or set of columns on a table that have unique values per row (no duplicates) for all rows (unconditional). A primary key (PK) is the first and most important unique key. A subset key as unique on a defined subset of the rows of a table.
A valid value single key (SK) is a 1-column unique key on a file that contains all the valid values for all tables with that column in GNTGC. The table is the parent source. The copies of the column in the child tables are foreign keys. If the single key is primary, it is a prime key (1K) for the whole GNTGC. A name PK or ordering UK like roword is reusable if it occurs in more than one table with no value relation. It is not any kind of valid value key.

', N'r', NULL, NULL, N'                                                            ', 360);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (255, N'I', N'unit                                                        ', 1, N'Unit is short for rhematic unit.
A (rhemtaic) unit is top the part of the verbal or independent structure, excluding any verbal substructure (VP).
It is the explicit or elliptical verb or independent word and all its subordinate words down the chains, excluding any subordinate verbs and their subordinates. It has exactly one verb or independent word, the head.

Every word belongs to exactly one unit.  (Words can belong to more than one structure).
Units form a partition of the independent structure. That is, each word of the independent structure belongs to one and only one unit.', N's', NULL, NULL, N'rhematic unit                                               ', 361);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (335, N'I', N'unit detachment                                             ', 1, N'A unit detachment is a section of a unit that is separated from the head section (containing the verb) by an interruption.  The two kinds of detachments are 1.) the inline detachment (same line as the head section) and 2.) the outlier (on a different line)', N' ', NULL, N'2017-05-31', N'                                                            ', 362);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (340, N'I', N'unit formatting                                             ', 1, N'Units are formatted by color or underlining and by line breakes. All words in the unit have the same formatting, except that a colored outlier lies on a different line.', N' ', NULL, N'2017-05-31', N'                                                            ', 363);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (337, N'I', N'unit interruption                                           ', 1, N'A unit interruption is a section belonging to a different unit that lies between two sections of another unit.', N' ', NULL, N'2017-05-31', N'                                                            ', 364);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (338, N'I', N'unit level                                                  ', 1, N'The independent unit is level 0, The level of a unit is the number of units above it in the chain up to the independent structure head (usually a finite verb). The level of a VP is the number of verbs in its chain. The level is usually a smaller number than the rank.

Subsunits and substructures are said to BELONG to units and structures, although structures contain substructures while units do not contain subunits.  So belonging is used in terms of subordination, not subsets.
', N' ', NULL, N'2017-05-31', N'                                                            ', 365);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (454, N' ', N'unitary verb pair                                           ', 1, N'A unitary verb pair is a verbid and its head verb with the same subject and all the joint complements dependent on the verbid, not on the head verb (report.unitaryv).
They two verbs act as one verb.
', N' ', NULL, N'2019-04-11', N'                                                            ', 366);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (259, N' ', N'upper and lower relative PP                                 ', 1, N'A relative PP is a prepositional phrase (headed/initiated/marked by a preposition) and containting a relative pronoun.
There are two kinds, and they both look the same.  The upper relative PP mimics the lower PP form by attraction.
Both kinds have an interrogative analogue.

The lower relative PP has pronominal OP and the upper relative PP has finite OP.
(B->A means B immediately depends on A)
(B-->A means B depends on A)

lower rel PP:		rel pro -> prep --> rel verb -> ctrl word
upper rel PP:		rel pro --> rel verb -> prep -> ctrl word (usually verb)
								lower						upper
OP is							relative pronoun			whole relative clause
prepositional head		relative verb


I. LOWER RELATIVE PP
47 instances ( 36 adjectival and 8 substantival and 3 adverbial) May 08:
SELECT a.bkchapvers,a.gntnum,a.class,a.report,a.claustyp,a.dfunc,b.gntnum,b.class,b.report,b.claustyp,c.gntnum,c.class,c.report,d.class;
	from gnt a,gnt b, gnt c, gnt d ;
	WHERE b.gntnum=c.hdptr AND c.gntnum=d.hdptr AND (d.phras2=''RP'' OR d.phras2=''QP'') ;
	AND d.report$''OP   ,OP2  '' AND a.gntnum=d.rptr ;
	INTO CURSOR lowerrelpp
SELECT a.bkchapvers,a.gntnum,a.word,a.claustyp,a.report,a.dfunc,b.gntnum,b.word,b.report,d.relrank,c.gntnum,c.word,c.report,e.relrank;
	from gnt a,gnt b,gnt c,hierpair d, hierpair e;
	WHERE LEFT(c.phras2,2)$''RP,QP'';
	AND c.gntnum=e.subgntnum AND b.gntnum=e.gntnum AND b.class=''P'';
	AND b.gntnum=d.subgntnum AND a.gntnum=d.gntnum AND a.claustyp$''RCLAU,QCLAU'';
	AND a.gntnum=c.rptr INTO CURSOR lowerrelpp
	
1a. the relative clause verb
2b. the matrix superior of the relative PP (usually but not always the relative clause verb)
3c. the relative prep
4d. the relative pronoun as OP



II. UPPER RELATIVE PP (29)
SELECT a.bkchapvers,a.gntnum,a.class,a.report,a.claustyp,b.gntnum,b.class,b.report,b.claustyp,c.gntnum,c.report,c.class,c.dfunc,d.report,d.class;
	from gnt a,gnt b, gnt c, gnt d ;
	WHERE a.gntnum=b.hdptr AND c.gntnum=d.hdptr and b.claustyp$''RCLAU,QCLAU'' and b.report$''OP   ,OP2'';
	and d.rptr=b.gntnum ;
	INTO CURSOR upperrelpp
SELECT a.bkchapvers,a.gntnum,a.word,a.claustyp,a.report,a.dfunc,b.gntnum,b.word,b.report,c.gntnum,c.word,c.report;
	from gnt a,gnt b,gnt c;
	WHERE LEFT(c.phras2,2)$''RP,QP'';
	AND b.class=''P'' and a.report=''OP'' AND a.claustyp$''RCLAU,QCLAU'' and a.hdptr=b.gntnum;
	AND a.gntnum=c.rptr INTO CURSOR upperrelpp


1a. the preposition
2b. the the relative clause verb
3c. the head of the relative pronoun (which may or may not be the relative verb)
4d. the relative pronoun


Some may doubt the existence of the upper relative PP, claiming that they all can be lower PP because the preposition of the upper relative PP structure regularly operates as a complement to both the relative clause and the matrix clause verb.  However, consider the interrogative clause in JN 13:22, APOROUMENOI PERI TINOS LEGEI.  The whole substantival clause "what he said" is the OP of PERI, which modifies APOROUMENOI.  If TINOS were made directly the OP of PERI, LEGEI would hang out there without a support syntax. Essentially it would become a dependent of TINOS, putting the direct object over its verb and disrupting the conceptual order.
', N'?', NULL, NULL, N'                                                            ', 367);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (260, N' ', N'use                                                         ', 1, N'The use of an occurrence is a combination of lexical category and dependent function. It is a comparison of the default potential of the lexeme and the actual function of the occurrence.
Use is either dependent use (max one per word) or head use (max two per word).
The dependent use of an adjective that is used adverbially is adjective-adverbial. (The adjective is used in its matrix as an adverb.)
The head use of an articular adjective is adjective-substantivized. (The adjective heads a structure internally the way a noun would).
Conversion is a use (function) other than the default function of the lexical category.
See ustyp for a list of the use types.', N's', NULL, NULL, N'                                                            ', 368);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (261, N' ', N'use and triattribute use (for use)                          ', 1, N'Change of terminology from role/bifunction/triattribute to USE.
For years I have been using the term ROLE in my GNTGC system with a private meaning, the comparison of the category with the function. And I have extended the role to the bifunction, just as the function is extended to the functional relation of the relation. functional relation is equally a private meaning of GNTGC. 
This is my proposal:
change role (the category-funciton pair) to use (it show how the word is used in this occurrance, compared to how it is normally used)
change functional relation (the dfunction-downfuntion) to functional relation.
', N'?', NULL, N'2010-06-20', N'                                                            ', 369);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (262, N' ', N'valid value source (parent, alias)                          ', 1, N'Colnam may have three different kinds of valid value sources. These source-child relations are graded into six (or eight) levels of looseness.
1. The valid value parent (vvtype=Pp)
	There is a valid value table with a 1-col UK/PK that contains all the valid values of a colnam. And there is a child table with that colnam as FK. The filnam and colnam are both called the valid value parent. The valid value parent.colnam=child.colnam.
	1b. (vvtype=D) A variant on the valid value parent is codes,
	where multiple parents exist as subsets differentiated by colnam.
	1c. (vvtype=C) A second variant on the valid value parent are the self-named columns
	Where the parent is implicit in the first letter of the column name,
	and the values are merely the first letter or N (for not).
2. The valid value parent alias.  (vvtype=A)
	This is the same as the same-name valid value parent, except that the colnames are different. The parent colnam is called the valid value parent alias, and the child colnam is called the valid value child alias.
	Mixed parent and parent alias (vvtype=Qq)
3. The valid value nonunique source. (vvtype=Ss)
	The column in a child table finds all of its valid values in the same name column in the source table, but the source column is not UK.
4. The colnam only occurs in one table and it is a UK, (vvtype=Uu)
	but has no children or aliases. It is technically a self source
5. The colnam only occurs in one table and it is a not a UK. (vvtype=Oo)
	It is technically a self source.

Other roles for filnam-colnam (in fcolnam.dbf) besides valid value source:
1.  Child of a valid value source (vvtype=XYxyz)
2. The colnam occurs (is reused) in more than one table (vvtype=R)
	but is just a generic name like cnt or descr or roword
	that has no valid value source and no common content coordination
	between tables, even if the values are unique within a particular table
', N' ', NULL, NULL, N'                                                            ', 370);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (263, N'I', N'verb                                                        ', 1, N'The VERB is a lexeme of the most complex lexical class because it contains three morphological classes, 1.) FINITE VERB, 2.) INFINITIVE and 3.) PARTICIPLE. Thrax made participles a different class from verbs because their morphology and inflection and syntax were different. The three morphological classes are combined into one lexical class for the convenience of lookup in the lexicon. The inflection of the verb is called a CONJUGATION. 


', N's', NULL, NULL, N'                                                            ', 371);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (299, N'I', N'verb parsing                                                ', 1, N'Verb parsing depends on the morphological class
	finite verbs		voice, tense, mood, person, number
	infinitive		voice, tense
	participle		voice, tense, number, case, gender
	', N' ', NULL, N'2017-05-31', N'                                                            ', 372);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (442, N'I', N'verb phrase (VP)                                            ', 1, N' The structure headed by a verb is called a verb phrase (VP). Verbs and nouns have about 20% each of the NT word occurences and their structures.  (see viewid=2)', N' ', NULL, N'2017-05-31', N'                                                            ', 373);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (288, N'I', N'verb type                                                   ', 1, N'For verb types such as link, transitive, intransitive, etc, see the list of verb types. They are determined by usage. Verb types are attributes of verb lexemes, and they license predicate types. Predicate types are contextual preperties (descriptions) of each individual verb occurrence. A transitive verb type may have a transitive or intransitive predicate type in a given occurrence, but an intransitive verb never has a transitive predicate type.
', N' ', NULL, N'2017-05-31', N'                                                            ', 374);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (424, N'I', N'verbal                                                      ', 1, N'reports or grammatical relations with verb head have a verbal head specifier. As the head conponent function set of verb always contains a verbal head conponent function. The dependent function of a verb is always standard (substantival, adjectival, adverbial) not verbal.', N' ', NULL, N'2017-06-08', N'                                                            ', 375);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (264, N'I', N'verbid                                                      ', 1, N'a verbid is a participle or infinitive, an infinite verb as opposed to a finite verb, an impersonal verb as opposed to a personal verb', N's', NULL, NULL, N'                                                            ', 376);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (265, N'I', N'verbless clause                                             ', 1, N'A verbless clause, also called a nominal clause, is an implied clause with an elliptical link verb (EIMI).
Typically it connects a subject with a predicate nominative.
Clauses whose elliptical verb is not a link verb are not called verbless clauses, even thougn they are.
', N's', NULL, NULL, N'                                                            ', 377);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (303, N'I', N'voice                                                       ', 1, N'Verb inflections have three voices: active, middle and passive. Middle is active but with reference to the subject. It is not reflexive. Middle is not passive even though the middle has the same inflecitons as the passive in present, imperfect, perfect and pluperfect.
Passive and middle deponents may be transitive or intransitive and act like active verbs.
see true passive
', N' ', NULL, N'2017-05-31', N'                                                            ', 378);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (352, N'I', N'word grammar                                                ', 1, N'a word grammar is a hierarchical syntactical organization of the words of a sentence into structures head-dependent pairs in which each node (where the edges split) is a word. This contrasts with the similar constituent structure, whose tree diagram has more nodes (branching points) than words. The hierarchical structure is the natural organization of a word grammar. A word grammar is compatible with a functional grammar because each head-dependent pair has a grammatical function or relation. Finally the word grammer also facilitates the component grammar in which each component of each structure has a head or dependent function.
', N' ', NULL, N'2017-06-01', N'dependency grammar, functional grammar                      ', 379);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (266, N' ', N'WS=as                                                       ', 1, N'The comparative, WS, meaning like or as, is probably the single most syntactically complex word in Greek.
One of the many reasons that WS is complex is because it frequently participates in ellipsis.
In perhaps the majority of cases WS participates in some kind of word economy.

All the uses of WS fall into one of four broad kinds:
1. clausal subordinator (these cases are clear when they are explicit)
	(however, many instances of WS could be made into a subordinator by supplying the ellipsis)
	(the usual criterion for requiring supplied ellipsis (transitivity principle) is the need for grouping of two or more non-coordinate elements)
2. something like a prepositional phrase, adverbial, adjectival or substantival.
3. transparent (for example, WS may be used to "clarify" an OC relation, or other function) 
	the test here is: does the clause make sense even if the WS is omitted.
4. coordinator: something like A as well as B.

Gramcord coded many WS as class=C and many as class=T. I was not able to follow the reasoning in a number of cases.
Even where I did follow it, the supply of required structural ellipsis altered the function anyway.
A number of my reports (relations) involved both the C and T class.  I was not able to make much use of Gramcord''s class on WS.
SELECT report,class,count(*) FROM gnt WHERE word=''WS '' GROUP BY report,class
', N'?', NULL, N'2019-08-20', N'                                                            ', 380);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (267, N' ', N'X-bar maximal projection                                    ', 1, N'The GNTGC structure (the phrase containint the head and all its subordinates) contains the same words as the CS constituent called the maximal projection of the head, although it is often structured differently.
The two main constituents of the binary branching maximal projection of the head are the dependent specifier constituent and the head X-bar constituent. The X-bar is an intermediate component, not containing all the subordinates of the head. The maximal projection and its subset X-bar share the same lexical head.  This is impossible in the GNTGC structure since only one structure exists for any given word. (By the way, typically the X-bar users are inconsistent in their terminology.  Some have several layers of X-bar X'' capped by XP, the max proj.  Others have X'', X'''', X'''''' and reject the XP (phrasal) notation.)
The reason that the gerpy pedantic terms x-bar, intermediate projection and maximal projection of the head were introduced by CS, as if thay had discovered something, is that they had originally rejected hierarchy and then when they discovered that they were mistaken and needed to reintroduce it, they could not use the classical hierarchical terms they had rejected because then it would be obvous that they not only had discovered nothing new but that, even worse, they had simply been ignorant in their anti-classical invective.
In its plethora of ever-changing jargon, CS is your typical social science trying to look like real science.', N'l', NULL, NULL, N'                                                            ', 381);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (500, N' ', N'priimitive accent noun or adective                          ', NULL, N'There are 41 regular (genitive in OS) third declension nouns or adjectives in the GNT whose genitives or datives have the ultima accent in Greek.
SELECT lemma,lexart,mlxdecl FROM parsedinfl p,infl i;
	WHERE i.mword=p.mword AND prmitv=''G'' AND cacctyp$''OP'' AND NOT EMPTY(prmitv) GROUP BY lemma,lexart,mlxdecl  INTO CURSOR temp1g
*32
SELECT lemma,lexart,mlxdecl FROM parsedinfl p,infl i;
	WHERE i.mword=p.mword AND prmitv=''N'' AND cacctyp$''OP'' AND NOT EMPTY(prmitv) GROUP BY lemma,lexart,mlxdecl  INTO CURSOR temp1n
38
SELECT * FROM temp1n WHERE NOT lemma in (SELECT lemma FROM temp1g)
9
None of the 492 third declension nouns and adjectives (other than the primitive accents) have genitive or dative with ultima accents .
SELECT lemma,lexart,mlxdecl FROM parsedinfl p,infl i;
	WHERE i.mword=p.mword AND mlxdecl=''O'' AND class$''NJ'' GROUP BY lemma,lexart,mlxdecl
Over 500 nouns and adectives that are not regular third declension have ultima accents on the genitive,dative or other reasons and are not primitive accent..
Suggestion: eliminate the jump criteria from GC and the definition and the accent rules.', N' ', 0, N'2022-01-21', N'                                                            ', 382);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (415, N'I', N'verb attributes                                             ', NULL, N'Three attributes of verbs given  by GC are
1. verb type (e.g. accusative transitive) attribute of the lexeme
2. predicate type (attribute of the occurrence)
3. prepositions the verb regularly governs.', N' ', NULL, N'2023-03-27', N'                                                            ', 383);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (501, N' ', N'arument                                                     ', NULL, N'generally an argument is a type of dependent that a type of head is licensed to take.
For example the verbtyp specifices the type of complement  (argument) (especially case) that each verb licenses.
CHIEFPP and LEMGOV_OPCASE specify/licence the lexemes/cases (of the dependent=arument) that the head lexeme governs. 
Argument is a general concept of functional grammar in constructions beyond grammatical relations.
', N' ', NULL, N'2023-12-28', N'                                                            ', 384);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (502, N' ', N'detail                                                      ', NULL, N'a detail file is a child file with a foreign key and a parent, generally a valid value child, containing all values of the parent uk.', N' ', NULL, N'2023-12-28', N'                                                            ', 385);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (503, N' ', N'extension                                                   ', NULL, N'A discourse extension is a phrase/structure in a subsequent senp under the original discourse control word that first controls the discourse.
A file extension b of file a is another file with the same 1-col UK but containing aditional columns/attributes.
The extension is often a subset of the "parent" table, often because the parent table contains diffrent types of rows/records.', N' ', NULL, N'2023-12-28', N'                                                            ', 386);

INSERT INTO [term] ([TID], [INTID], [TERM], [IMPORT], [COMMENT], [TERMTYP], [CC], [TDATE], [SYNONYM], [ROWORD3]) VALUES (504, N' ', N'conditionnal accent pair                                    ', NULL, N'A conditional accent pair is an original GNT word (not elliptical or punctuation) and the next word or punctuation. The carap.dbf (conditional accent pair) is a subset extension of original GNT that houses accrul2, the contextual accent rule, the caraptyp7, and the enclitic link type enclinktyp.
Each carap is either
												carap.caraptyp7
1 a break										B 60%
2 a link			
	2a	grave (2nd member not enclitic)		G 26%
	2b a proclitic link							P 9%
	2c an enclitic link							E 3%
		There are 16 types of enclitic link given in enclinktyp in carap
	2d an elided unaccented (preposition)	U 1%
Technically there are 2 other link types T (TOUT''ESTIN) and caraptyp=g
	a cross between grave and enclitic.	', N' ', NULL, N'2024-05-29', N'                                                            ', 387);

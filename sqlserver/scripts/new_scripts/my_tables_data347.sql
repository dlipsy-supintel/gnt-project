INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'f', N'finite verb (pronominal verb) ', N'V', N'indicative,subjunctive,imperative,optative        ', N'V', N'V', N'P', N'The majority of finite verbs are independent and so have no dfunc.
The next largest group of finite verbs are substantival in their dependency relation, most often as discourse objects.
But since finite verbs sometimes function adjectivally (see relative clause)
	and a substantival lexical category (default function) may not have any adjectival use,
	the finite verbs may not have a lexeme class with a substantival default function.
Since finite verbs are more adverbial than adjectival,
	and finite verbs usually report immediately to other verbs,
	finite verbs are considered to have an adverbial default dependency function (dfhfunc=B).
	
SELECT a.grel,g.descr,a.claustyp,MIN(acfpair),count(*),ROUND(count(*)/58.77,0) as pct,count(distinct report),MIN(report),MAX(report) FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''f'' GROUP BY g.roword,a.grel,a.claustyp,g.descr INTO CURSOR claus_by_grel_claustyp_distrib
pars type is the parsing type name (attribute of class)
pars class is the display format of the parsing  (attribute of pars7)
The view is actually bidirectional and complete (parstyp->parsclass and parsclass->parstyp), but the unparsed classes lack pars7.parsclass.
This relation could equally have been formed on the back of gnt.dbf instead of parsedinfl.dbf (the 2 tables with class and pars7)

2Jun21 Many classes were changed from Gramcord (gc2.dbf) to GNT
SELECT * FROM gramcord_chang WHERE gcchang=''C''
3184
SELECT gc2.gramclas1,a.class,COUNT(*),COUNT(distinct lemma+lexart),MIN(a.lemma),MAX(a.lemma) FROM gnt a,gramcord_chang g,gc2 ;
	WHERE a.gntnum=g.gntnum AND g.gcchang=''C'' AND gc2.seq=a.seq GROUP BY gc2.gramclas1,a.class INTO CURSOR class_changes_from_gramcord_to_gc
210 lemmas had class changes (other than verbs and O-o).
Vocative changes were not made. Instead they were deselected in the nominative-vocateve word row pairs from gc2.dbf
', 1, 19912, 14, N'V', N'i', 4, N'f', N'clause', N'clause                      ', N'C');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'n', N'infinitive (verbal noun)      ', N'V', N'infinitive                                        ', N'V', N'V', N'I', N'infinitives are verbal nouns.
Just like nouns, articles and personal pronouns, they may never have adjectival occurrances.
So infinitives have a substantival default function, though, like nouns, they may also have adverbial occurrances.
Although infinitives serve as periphrastic or adverbials,
	they more often serve as indirect discourse, prepositional infinitives and subjects.

The infinitive is constrained by reportcc against every being used adjectivally, just as the noun is
SELECT a.* from report a,reportcc b WHERE a.report=b.report AND a.dfunc=''J'' AND b.class$''nON''
*0

SELECT * FROM gnt WHERE class=''n'' AND grel>'' '' and gntnum<200000
*842 completed infinitives out of 2290 (37% completed)

8 grel distribution of infinitives (2 of them, NC=DO and NB are exclusively infinitival)
******
SELECT a.grel,g.descr,MIN(acfpair) as acfpair,count(*),ROUND(count(*)/8.42,0) as pct,count(distinct report),MIN(report),MAX(report) FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''n'' and gntnum<200000 GROUP BY g.roword,a.grel,g.descr INTO CURSOR infin_by_grel_distrib

SELECT a.grel,a.report,g.descr,MIN(a.acfpair) as acfpair,count(*),ROUND(count(*)/8.57,0) as pct FROM gnt a,report g WHERE a.report=g.report AND a.class=''n'' AND gntnum<200000 GROUP BY g.roword3,a.grel,a.report,g.descr INTO CURSOR infin_by_report_distrib


*******reports that infinitives may take
SELECT a.grel,a.acfpair,a.report,COUNT(*) as cnttot,SUM(IIF(a.class=''n'',1,0)) as cnt FROM gnt a,report r WHERE a.report=r.report AND a.report in (SELECT report FROM gnt WHERE class=''n'') GROUP BY r.roword3,a.grel,a.acfpair,a.report into cursor reports_of_infinitives
*32
SELECT a.grel,a.report,g.descr,MIN(a.acfpair),count(*),ROUND(count(*)/8.57,0) as pct,g.unitaryv,g.nocmplsib FROM gnt a,report g WHERE a.report=g.report AND a.class=''n'' GROUP BY g.roword3,a.grel,a.report,g.descr,g.unitaryv,g.nocmplsib INTO CURSOR infin_by_report_distrib

*32 reports
GREL=SUBJ, report=GO/PNS/EPXO/TCLF 8 reports are mixed infinitive and non-infinitive.
GREL=ID/NC/EPEX/NB 24 reports are exclusively infinitives.
The big ones are
OPI 185
IDN 112
PERFN 107
SUBJ 95 of 3553
NOBJI 51
NOBJS 44
NBVM 37
NVBP 34
NVVW 28
EPEXS 31



*3Nov18
SELECT a.dfunc,a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/6.05,0) as pct,MIN(a.acfpair),MAX(a.acfpair) ;
	FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''n'' AND a.periodcmpl=''P'' ;
	GROUP BY g.roword,a.dfunc,a.grel,g.descr INTO CURSOR infingrel
*8 infinitival grel

Functional distribution of infinitives
acfpair grel percent
SV		SUBJ	15%
OV		(all transitive objects of a verb, no IO)
		ID		16%
		NC		31% including PERFN
		GO		trace
OP		OP		11%
PV		PCS	trace
Zs	
		EPEX	6%
		TCLF	1%
B		NB		20%


****morphology
SELECT * FROM gnt WHERE class=''n'' AND gntnum<200000
*2290 1.7% of words are infinitives
SELECT * FROM gnt WHERE class=''n'' AND gntnum<200000 AND periodcmpl=''P''
*708 31% of infinitives are completed
SELECT * FROM gnt WHERE class>'' '' AND gntnum<200000
*138167


SELECT * FROM parsedinfl WHERE class=''n''
SELECT * FROM tempdbf1 WHERE class=''n''
*914 infinitive inflections

*A. voic=PM and ppart<6 has ending QAI
*211 (23%)
SELECT * FROM tempdbf1 WHERE class=''n'' AND ppart<>''6'' AND voic$''MP''
*211
SELECT * FROM tempdbf1 WHERE class=''n'' AND NOT (ppart<>''6'' AND voic$''MP'') AND  ''QAI ''$mword
*0
SELECT * FROM tempdbf1 WHERE class=''n'' AND ppart<>''6'' AND voic$''MP'' AND NOT ''QAI ''$mword
*0
SELECT m.miw,p.* FROM tempdbf1 p,mscjug m WHERE m.mscjug=p.mscjug INTO CURSOR tempmiw
SELECT ppart,miw,penult,cjug,cacctyp,COUNT(*),MIN(mlemma+mword),MAX(mlemma+mword) FROM tempmiw WHERE sylcnt>1 AND class=''n'' AND ppart<>''6'' AND voic$''MP'' GROUP BY ppart,miw,penult,cjug,cacctyp into cursor infindistrib


A1 penult=long or ppart=5 or ppart=3 and cjug=2/J has middle accent
SELECT * FROM tempmiw WHERE sylcnt>2 AND class=''n'' AND ppart<>''6'' AND voic$''MP'' AND (penult=''L'' OR cjug$''2J5'')
SELECT * FROM tempmiw WHERE sylcnt>2 AND class=''n'' AND ppart<>''6'' AND voic$''MP'' AND (penult=''L'' OR cjug$''2J5'') AND cacctyp$''CA''
*70 (33% of 211)

I have discovered something suspiciously arbitrary about infinitive accents.
there are only 3 ppart=3 voice=MP MI  simplexes with short penult QESQE, LESQE, DEIXASQAI (cjug=J, 2, 3, APOTIQJMI, APOLLUMI, ENDEIKNUMI)
3 is recessive but 2/J are middle. I now do not believe that is the true explanation. I suspect the avoidance of prefix accent.
I now have a test hypothesis.
I previusly had a cobbled infinitive accent rule. I now got a better one (active or long penult). I need to strive for an even better one.
The rule seems fairly simple: no accents on prefixes of participles or infinitives.
Accents on finite prefixes must be on the last prefix syllable (there can be 3). Most are indic or imperative but one (KATASCWMEN is subjunctive)
Those are restrictive rules but not determinative rules.
SELECT m.miw,p.* FROM tempdbf1 p,mscjug m WHERE m.mscjug=p.mscjug INTO CURSOR tempmiw

SELECT LEN(ALLTRIM(prefix))-LEN(ALLTRIM(CHRTRAN(prefix,''-'',''''))) as psylcnt,mood,tens,class,sylcnt,accsyl,ppart,dfltreces,cacctyp,cjug,voic,miw,penult,mword,accrul FROM tempmiw WHERE lxclass=''V'' AND NOT EMPTY(prefix) INTO CURSOR temp1

SELECT a.accrul1,a1.descr,a.accrul,a.descr,class,mood,COUNT(*),MIN(mword+mlemma),MAX(mword+mlemma) ;
	FROM tempdbf1 b,accrul a,accrul1 a1 WHERE a.accrul1=a1.accrul1 AND a.accrulor=b.accrulor AND class$''nf'' ;
	GROUP BY a.accrul1,a.accrul,a1.descr,a.descr,class,mood

A2 penult=short and ppart=2 or (ppart=3 and cug<>2J) is recessive
SELECT * FROM tempmiw WHERE class=''n'' AND ppart<>''6'' AND voic$''MP'' AND (penult=''S'' AND not cjug$''2J5'') AND dfltreces
SELECT * FROM tempmiw WHERE class=''n'' AND ppart<>''6'' AND voic$''MP'' AND (penult=''S'' AND not cjug$''2J5'')
*140 (67% of 212 are recessive)
B. ending NAI
A1 ppart 6 (These all have middle accent (properispomenon) as do all long penult infinitives)
A1a	QJNAI 87 (9.7%)
SELECT * FROM tempmiw WHERE class=''n'' AND ppart=''6'' AND ''QJNAI ''$mword

A1b	JNAI (2 CARJNAI, KRUBJNAI, 2nd aorist passive)
		(SELECT * FROM parsedinfl WHERE class=''f'' AND ppart=''6'' AND tens=''A'' AND NOT ''QJN''$mword AND pplemml=''L'')
		62 second aorist passive verbs. Although second aorist passive verbs are common (14%), their infinitives are rare.
		They some times involve ablaut STRAFJN for STREFW
		', 2, 2305, 2, N'V', N'S', 4, N'n', N'InfP  ', N'infinitival phrase          ', N'C');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'p', N'participle (verbal adjective) ', N'V', N'participle                                        ', N'p', N'p', N'I', N'Participles are described as verbal adjectives.
Technically the participle functions adverbially (as a nominative circumstantial participle) more often than as an adjective. But as the name in Greek and Latin indicates, and as Robertson points out, the partiples are always both verbal and declensional. Even when they function adverbially, they modify the subject attributively.  Adjectives are frequently substantivized syntactically. Adjectives are frequently adverbialized too, but when that happens they are called adverbs and no longer classed as adjectives. 

*distribution of participles by acfpair and grel
SELECT dfunc,a.acfpair,a.grel,b.descr,count(*),round(count(*)/22.69,0) as pct  FROM gnt a,grel b WHERE a.class=''p'' AND a.grel=b.grel GROUP BY b.roword,dfunc,a.acfpair,a.grel,b.descr into cursor participles_by_acfpair_grel
BROWSE LAST FOR cnt>9

Substantival and adjectival participles are equivalent to relative clauses.
Adverbial (circumstantial) participles are equivalent to subordinator clauses.
SELECT claustyp,dfunc,count(*) FROM gnt WHERE NOT EMPTY(claustyp) GROUP BY claustyp,dfunc
BROWSE LAST FOR cnt>20
(Note in general that main clauses are independent, interrogative clauses are substantival, relative clauses are attributive and subordinator clause are adverbial.)

There is an adverbial tension here between accusative and nominative. Although participles are declensional verbal adjectives and adjectives become adverbial in the accusative, nevertheless circumstantial participles are nominative, unless rarely they are oblique agreeing with the case of the oblique reference source. However, rarely predicate adjectives are nominative for ordinary verbs (e.g. stand firm in the faith). Even though these nominative non-attributive adjectives are called adjectival, they are no different from nominative circumstantial participles, which are called adverbial.

For a more in-depth analysis of the participle and its amazing morphological properties, see filnam.comment under filnam=PTCSMPL.

SELECT a.grel,g.descr,MIN(acfpair),count(*),ROUND(count(*)/23.7,0) as pct,count(distinct report),MIN(report),MAX(report) FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''p'' GROUP BY g.roword,a.grel,g.descr INTO CURSOR participle_by_grel_distrib


3Nov18
SELECT a.dfunc,a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/20.36,0) as pct,MIN(a.acfpair),MAX(a.acfpair) FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''p'' AND a.periodcmpl=''P''  GROUP BY g.roword,a.dfunc,a.grel,g.descr INTO CURSOR particip_by_grel

Subj									11%
Complements
	Obj of verb							6%
	Obj of prep						3%
	Subst pred complement of verb	1%
	Adj pred complement of verb		7%
	Adj obj complement of verb		5%
Modifiers/Adjuncts
	Genitive-App-Npend				4%
	Attributive to articular				9%
	Attributive to anarthrous			10%
	Adverbial
		Circumstantial				40%
		Genitive absolute				4%
	', 3, 6720, 5, N'V', N'B', 28, N'p', N'PtcplP', N'participial phrase          ', N'B');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'P', N'preposition (compoundable)    ', N'P', N'-                                                 ', N'P', N'P', N'I', N'Prepositions intermediate between verbs and objects primarily, so that verbs can extend the range of objects that they head via prepositonal phrases PP. Almost all prepositions in GNT head PP''s. These PP''s are adberbial modifiers, (adjuncts), not complements.  PP''s may also modify substantival heads adjectivally, and articular PP''s are also substantival.

Prepositions (proper prepositions) are a small closed set of 17 unparsed lexemes that were listed explicitly by Dionysios Thrax around 200 BC and were still the same when the NT was written and were retained by Gramcord and DR grammar. (Exceptions are AMFI which is only used as a prefix in GNT and ANA, which in the NT is confined to ANA MESON and adverbial) Even though they have no standard inflected endings (which indicate one or more of the 7 parsing dimensions), the majority of them do have more than one occurance form. The occurrance form is determined in context by the form of the following word and regularly involves elision and crasis (e.g. AF is the occurrance form of standard APO when followed by a word with an initial vowel and rough breather.) Note that although the article often follows the preposition, the nominative never follows the preposition and only the nominative article has the rough breather.

Modern grammarians like OTO typically put the proper and improper prepositions in one class. However, historically the improper prepositions were considered adverbs.  Even in KOINE as classified by Gramcord, adverbs can sometimes take objects. Improper prepositions use the genitive object for the construction of the prepositional phrase. Although proper prepositions almost always take an object, when they do not, Gramcord reclassifies them to adverb.
Improper prepositions do not serve as prepositional prefixes of compound verbs. The syntactical reason against combining proper and improper prepositions into one class is that improper prepositions never form compounds. A third of all lexemes form compounds (have prefixes) and 3/4ths of these compounds are prepositional prefixes from the 17 prepositions (66% on verbs, 25% on nouns and 9% on adjectives).

Functionally (syntactactically) prepositions (both proper and improper) and verbs are set aside from other classes in that they regularly govern objects (with particular oblique cases).  Conjunctions, adverbs, adjectives and nouns do not regularly take objects.  Prepositions and verbs are organizer classes, whereas the other classes are conjunctive or standard classes. Verbs and prepositions have the organizer head funcitons (they organize objects, complements and subjects. No other classes are organizers). But even verbs and prepositions always have standard dependency functions (substantival, adjectival, adverbial). All dependency functions are standard except the conjunctive function.

It will be observed that prepositions often are closely allied with verbs in that they contstitute an extension to the verb, either attached to it as a prepositional prefix, or separate from it in an adverbial relation to the verb. 


Prepositions form prepositional phrases. Prepositional phrases comprise a much bigger percentage (about 30%) of the Greek NT than they do in English. Often whole infinitival phrases or relative clauses are governed by prepositions.
(Only about 4% of the PP words are in PP headed by improper prepositions, even though there are more imporper preposition lexemes)
SELECT count(*) FROM gnt WHERE class>'' '' AND periodcmpl=1
SELECT count(DISTINCT b.gntnum2) FROM gnt a,gnt b,hierpair c WHERE b.periodcmpl=1 and a.gntnum2=c.gntnum2 AND b.gntnum2=c.subgntnum2 AND a.class$''PM'' AND a.gntnum in (sele hdptr FROM gnt WHERE hfunc=''P'')

The substantival function of prepositions.
Although prepositional phrases (PP) headed by the preposition normally function adverbially, Koine often explicitly makes them adjectival by putting them in the first or second attributive position. Adjectival words like participles can also generally funciton substantivally when they are substantivized by the article but do not function attributively. Oddly, the NT Greek grammar and diagramming community allows all classes except prepositions to  function substantivally.
The typical diagramming procedure for the common Greek articular adjective like TOIS ENENJKONTA ENNEA is to make the adjective substantival and the article attributive. But inconsistently and exceptionally, with a preposional phrase like TOIS EN Tj OIKIa the typical procedure is to make the article substantival and the PP attributive. (see OTO or Lexham diagrams and others). But DR grammar, agreeing with Leedy, actually makes the PP and its head preposition function substantivally, rather than the article. Although it is a minor syntax point without any translational impact, the DR grammar is more consistent and natural here than the typical syntactical practice. So this is a difference that the DR system reader may be alerted to.  A more major disruption occurs in the OTO system where OTO makes the preposition the dependent of its object, ignoring the oblique case of the object and standing the normal hierarchy on its head. That particular unfortunate decision creates a number of other disruptions and inconsistencies.
Consider the phrase TJN DE EN Tw Sw OFQALMw DOKON.  OTO makes dative OFQALMw directly modify accusative DOKON, but cannot give any reason for the case discord. The reason is obviously because of the hedword preposition EN, which heads OFQALMw. Some grammarians (Radford and Hudson) make the article the head of the noun because it precedes the noun, even though the noun governs the gender of the article. But they are pedantic and arbitrary.  As romantic postmoderns, they see syntax an expression of the individual syntacticians creative imagination, rather than than as a faithful expression of the best possible model of the inherant structure of the language.





', 4, 10391, 7, N'P', N'B', 4, N'P', N'PPP   ', N'proper preposition phrase   ', N'U');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'M', N'prepositional adverb(imporper)', N'M', N'-                                                 ', N'B', N'B', N'I', N'The prepositional adverb, or adverbial preposition, called improper preposition by Gramcord, is an artificial syntactical class, not a morphological class. It is just a specialized form of the adverb, taking an object. Most modern English put it in the same class as the classical prepositions. It would better be subsumed under the class of adverbs since it is only statistically differentiated from adverbs. Some adverbs also take (prepositional) objects, like prepositions. And sometimes the "prepositional adverbs" do not take objects, like adverbs.
GNTGC has retained the class because modern students have become used to a system that classifies these words as prepositions of some kind, in spite of the fact that they were not historically so considered. It is a compromise. If GNTGC were even more rigorous in its forms class commitment, the entire class would be eliminated and disolved into adverbs and adjectives and conjunctions.
A main point that students should understand about the unbridgable gulf between real (proper) prepositions and artificial (improper) prepositions is that real prepositions compound with verbs and improper prepositions do not. Nouns and adjectives may compound with verbs, but adverbs do not. The prepositions come before the verbs, but in classical Greek prepositions did not necessarily precede their objects.


Frequently the same adverb will usually take an object but sometimes not.
Or it will occasionally take an object but usually not.
Generally there is no firm line between the classes B and M, and Thrax put them together.
Bauer tends to put them together. 
For the most part, improper prepositions do what proper prepositions do:
	usually adverbial but may be attributive or substantive, particularly when articular.
For the most part the classes in the GNTGC grammar were sorted into class=M/B 
	depending on whether the majority of the occurrances took objects or not (Oct09)
However, there is one very significant syntactical differents between the B with object (report=GENB) and the M with object (report=OP2).  B with object may never function adjectivally or substantivally, while M with object may do either. (the B lemma without object may function adjectivally or substantivally). This fact justifies the existence of a separate M-class because of the different distributional behavior.


SELECT b.dfunc,b.class,count(*) from gnt b,gnt c WHERE b.gntnum=c.hdptr AND b.class=''M'' AND c.report=''OP2 '' GROUP BY b.dfunc,b.class
SELECT b.dfunc,b.class,count(*) from gnt b,gnt c WHERE b.gntnum=c.hdptr AND b.class=''P'' AND c.report=''OP '' GROUP BY b.dfunc,b.class


', 5, 564, 0, N'P', N'B', 4, N'P', N'MPP   ', N'improper preposition phrase ', N'U');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'N', N'noun (substantive nomen)      ', N'N', N'-                                                 ', N'N', N'N', N'I', N'Noun, personal pronoun and infinitive are the substantival lexical categories. A substantival categories is one that that may never function adjectivally in any occurrance. All dependent occurrances must have a substantival or (less often) adverbial dependency function in every particular context.
A noun always has a single root and stem. Normally the noun only has one gender for the semantic lexeme (lemma) or the morphological simplex or lexeme (ssmpl, dproto, ssmpl+lxprefix+lxsuffix+lexart+upper). However rarely it may have two genders (never three). But the genders must have the same declension???
The morphological noun (mlemma-lexart) has a unique declension even if it has two genders.
The infinitive is always neuter if gendered (articular).
The 3rd person pronoun may have 3 genders like an adjective.  However, those could be considered three different lexemes (like he, she, it) to conform to the single gender pattern of the substantive.
The three classes of the substantival category naturally differ from eachother.
The infinitive belongs to the verbal (lexical) class and the other two do not.
The pronoun is referential/anaphoric in that it must always point to a substantival source (usually a noun) outside itself, even if only an indefinite reference source.
All substantival categories are inflectional (defined explicitly as substantival by the visible form of their inflectional ending). Nouns and pronuns are declensional. Although infinitives are formally categorized as verbal, not substantival, and are not considered explicitly declensional, nevertheless they do have visible endings in addition to their tense and voice signs that identify their "substantival" mood.
In English, forms that serve as nouns often serve as adjectives also (e.g. back can be an adjective or noun). But in Greek this hardly ever happens (e.g. QEION is a form of the noun QEI~ON and of the adjective QEI~OS).
(SELECT iword,MIN(lemma+class),MAX(lemma+class) FROM instanc WHERE class$''NJ'' GROUP BY iword  HAVING count(distinct class)>1). If a word is used both adjectivally and substantivally in different occurrances, then the whole lexeme is made adjectival, and the "noun" occurrance is condidered a substantivantized adjective (substantival function in this occurrance but still and always an adjective by class).  The reason that that lexeme class procedure is not followed in the QEI~ON case is semantic. The word pitch/brimstone may be an expresson of divine wrath, but is not itself considered etymologically to be derived from the word divine.
Class is both morphological and funcitonal. The standard (syntactic) functions of substantivals are subject, object (complement, including discorse and predicate nominative), appositive and genitive (which in inflected greek is a function in addition to being a case). Nouns have other minor functions, such as predicate nominative, title, vocative, and can serve adverbially for time, place, means, manner, cause etc, often in the dative, often as an alternate equivalent for a prepositional phrase.

', 6, 28295, 20, N's', N'S', 99, N'N', N'NP    ', N'noun phrase                 ', N'1');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'O', N'personal pronoun (substantive)', N'O', N'-                                                 ', N'O', N'O', N'P', N'3April19 AUTOS with class=o has one of 3 conditions: case=N, dfunc=J, artp=A, otherwise it is AUTOU with class=O.
*The complete discriminating SQL between AUTOS and AUTOU would be:
SELECT * FROM gnt WHERE lemma=''AUTOS '' and NOT (case=''N'' OR dfunc=''J'' OR artp=''A'') OR lemma=''AUTOU '' AND (case=''N'' OR dfunc=''J'' OR artp=''A'')
see sqlnum=892

Personal pronouns (have person: gmorphtag position 2= 1,2,3).
They are always substantival and never function adjectivally.
The only lemma that is broken between class=o/O is AUTOS
	class=o for gmorphtag=AI/PI (intensifier itself, same, including all nominative)
	class=O for gmorphtag=P3/X3 (personal or reflexive)

Class is partly funcitonal and partly morphological (inflectional). Students of comparative linguistics, and particularly universal grammar (UG) have concluded that it is impossible to impose a uniform set of lexical classes on all languages. It is particularly ignorant and parochial to expect the typical traditional (dictionary) classes best suited to largely uninflected modern English (NJOAVPBIC) to fit inflected Greek whose morphology is very different.
(Gramcord adapted these 9 classes by adding TM, the particle and the improper preposition, as specially needed in Greek.)


The outstanding objective morphological dimensions of Greek are the 7 parsing factors of Gramcord: 
tense-voice-mood, person, gender-number-case. The first three are conjugational (for class=V). The last three are declensional (for class=NJA and participles). PMBITC are unparsed.
Some lexemes have some parsing dimensions and others have others. Lexemes are grouped in classes. Since parsing is so prominant and conspicuous in Greek, as opposed to English, it makes sense to require each class to have a uniform set of parsing dimensions. Generally the traditional ones do, but traditional English classes V/O do not fill this requirement. Therefore these traditional English classes are not well adapted to objective Greek morphological classes, however well they may work as conceptual superclasses.

Although all verbs have tens-voic-mood, they are broken by parsing into three morphological classes
finite:		tens-voic-mood, pers, numb
infinite:		tens-voic-mood
participle:	tens-voic-mood,		numb-gend-case

Pronouns are the most complex and varied in terms of parsing factors.
EKEINOS						numb-gend-case (like any other declensional)
AUTOS impersonal			numb-gend-case (like any other declensional)
AUTOS personal		pers, numb-gend-case
EGW					pers, numbe         -case (no gend)

Of the 7 parsing dimensions, tens-voic-mood always go together. Number is not  a discriminator since all classes except infinitive have number. Case is the essential declensional dimension. Gender almost always goes with case except for four pronouns EGW, SU, JMEIS, UMEIS.
The Lemma MJN is inflected if it is the noun, and unparsed if it is the particle. AUTOS is the only lemma in Gramcord that has two different sets of parsing factors, some with person and some without person, even though they have the same declension, inflections and Gramcord class. Grammarians divide MJN and AUTOS into two lexemes each. DR grammar divides AUTOS into two different classes: personal and impersonal pronouns. Even though their forms and declension are identical, there are two different reasons for this division. First they have different sets of parsing categories (person or not). Second, they have two different default functions, substantival and generic nominal=adjectival.

It will be seen that these parsing facts cause the Gramcord class O to be split in two and the Gramcord Class V to be split in three.

So parsing objectivelly divides all classes into six sets

1.	o			personal declensional						D	P
2.	NOJAO	impersonal declensional						D
3.	p			declensional-conjugational (impersonal)	DC
4.	f			personal conjugational						   C	P
5.	n			impersonal verb								   C
6.	PMBIT		ininflected

Why did Thrax divide out the participle and not the infinitive? Why did Thrax not divide out the personal and impersonal pronouns? Thrax focused on the main 4-way inflectional division (declensional, conjugational, both, neither). The "both" category necessitated the participle to be a separate class. Although person is inflectional in verbs (finite/infinite) and in some pronouns (the lexemes as whole are personal but not their inflection), person is not nearly as conspicuous as conjugation or declension. So he did not use it as a basis for class.

For AUTOS, if dfunc=J or art=A/a then class=o and pers=''  '', otherwise class=O and pers>'' ''
For more on AUTOS, and the personal and impersonal case, see lexeme.dbf under AUTOS.

A word needs to be said about the four pronouns without gender. Technically they could be separated off from the 3-gender personal pronouns into a different class. But it is just a technicality. Each occurrance does have a gender. But since it is not demonstrated by inflectional signs, it is left unspecified.


WARNING. Class=o (for lemma=AUTOS) is the only unstable class in the NT where the class is liable to change from o to O after coding (report) is completed. The liability to change from O to o is unknown. It depends on Gramcord''s accuracy with the byte 2 of gmorphtag1.

The following 209 occurrences of AUTOS with class=o are liable to be changed to class=O 
SELECT * from gnt where lemma=''AUTOS '' AND class=''o'' AND dfunc='' '' AND NOT gntnum in (sele gntnum+1 FROM gnt WHERE class=''A'')

Note that class change between O/o needs gramcord_change.chfield=gmorphtag, not chfield=GRAMCLAS1 (because Gramcord did not have that distinction)

Note that although the default functions of personal and imporsonal pronouns are substantival and adjectival respectively, there is a also substitution (anaphoric) "function" of pronouns  in a different dimension of of the broader meaning of function.

class	cat	substitution (where /S indicates the most frequent dfunc)
N		S
O		S		O
o		J/S		O
A		J		O
J		J
n		V/S
p		V/B
f		V/i		O
P		P/B
M		P/B
B		B
I		B
T		B
C		C

AUTOS class=o (pers='' '', i.e. may be any person, but not coded as such, e.g. AUTOS=SUBJ of 1st person singular verb)
SELECT * FROM gnt WHERE lemma=''AUTOS''
*380 total
SELECT * FROM gnt WHERE lemma=''AUTOS'' AND case=''N''
*275 nominative
SELECT * FROM gnt WHERE lemma=''AUTOS'' AND case<>''N'' AND dfunc=''J''
*70 adjectival
SELECT * FROM gnt WHERE lemma=''AUTOS'' AND case<>''N'' AND dfunc<>''J'' AND art=''A''
*35 articular
AUTOU class=O (pers=3), never nominative, adjectival or articular.
SELECT * FROM gnt WHERE lemma=''AUTOU '' AND tgntnum=0 AND ellips='' ''
*5221

', 7, 11199, 8, N's', N'S', 99, N'O', N'PPronP', N'personal pronoun phrase     ', N'2');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'o', N'generic pronoun (adjective)   ', N'o', N'-                                                 ', N'O', N'O', N'I', N'3April19 AUTOS with class=o has one of 3 conditions: case=N, dfunc=J, artp=A, otherwise it is AUTOU with class=O.
*The complete discriminating SQL between AUTOS and AUTOU would be:
SELECT * FROM gnt WHERE lemma=''AUTOS '' and NOT (case=''N'' OR dfunc=''J'' OR artp=''A'') OR lemma=''AUTOU '' AND (case=''N'' OR dfunc=''J'' OR artp=''A'')
see sqlnum=892

Generic pronouns serve as substantivals more often than as adjectivals or adverbials.
But they are given the generic pronoun class because substantival pronouns (personal pronouns) may never function adjectivally.
In other words, here the default function does not mean the most frequent one, as it usually does.
Both adjective and adverb lexical categories may be substantival, adjectival or adverbial.
Substantive lexical categories, nouns, personal pronouns and infinitives, may be substantival or adverbial but not adjectival.

For AUTOS, if dfunc=J or art=A/a then class=o and pers=''  '', otherwise class=O and pers>'' ''

WARNING. Class=o (for lemma=AUTOS) is the only unstable class in the NT where the class is liable to change from o to O after coding (report) is completed. The liability to change from O to o is unknown. It depends on Gramcord''s accuracy with the byte 2 of gmorphtag1.

The following 209 occurrences of AUTOS with class=o are liable to be changed to class=O 
SELECT * from gnt where lemma=''AUTOS '' AND class=''o'' AND dfunc='' '' AND NOT gntnum in (sele gntnum+1 FROM gnt WHERE class=''A'')

Note that class change between O/o needs gramcord_change.chfield=gmorphtag, not chfield=GRAMCLAS1 (because Gramcord did not have that distinction)', 8, 5407, 4, N's', N'S', NULL, N'o', N'GPronP', N'generic pronoun phrase      ', N'1');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'A', N'article (a generic pronoun)   ', N'A', N'-                                                 ', N'O', N'A', N'I', N'By form class, the article in Greek is merely a generic (adjectival) pronoun. The only reason that article is separated into its own class is historical. That''s how Trax started it. He did so because of the frequency and importance of the article in syntactical dererminations, especially its ability to substantivize non-declensional word and supply it case, number and gender. 

Articles functioning as articles are terminal (no dependents) and so have no head component function in those occurrances.
Occasionally articles function substantivally, and very rarely adverbially.
They normally function adjectivally as their default function indicates (and then only attributively).
When they function substantivally or adverbially (dfunc) their hfunc=S.
So the default head component function of articles (an unimportant attribute) is S, even though they seldom have any hfunc.

Theoretically the article should be neither a lexical nor morphological class (a row in class.dbf and lxclass.dbf).
By form class, the article is merely a generic pronoun, having three genders and substantival or adjectival functions in its occurrences. By lexical category and default dependency function the article is adjectival. It is not part of the basic nomen class that divides all lexemes into one of the 6 basic lexical classes, which is the parent of all class systems (see nomclass.dbf).

There is no theoretical reason for the class=A article to exist at all. There is no parsing justification for a separate article class since the parsing dimensions are no different from classes o,J. Article is not even one of the 8 traditinal classes (see tclass.dbf). Under the ubiquitous dictionary system of classes, the article is described as an article, but is not generally given its own class. It is kind of an exception, although if pressed the lexicographer would admit that it is a pronoun, if it needed to have an identified class.

Theoretically the article should be a subset of the generic pronoun, not having its own separate class, just as the subordinator is a subset of the conjunction, morphologically. In other words, "article" should be neither a morphological nor lexical class.

So if there are so many solid theoretical reasons against making the article a separate morphological or lexical class (class/lxclass), why does DR Grammar persist making the article classes in these two systems anyway. The answer in a word is integration with traditional systmes, to facilitate immediate student understanding without their needing to study definitions and theory. It is a compromose with practicality.  Articles are a class in every Greek grammar. Articles appeared on the seen with the first (8-class) system by Thrax, and have been with us ever sence, except in Latin where they do not exist and were substituted by interjections. They appear in all the classical systems (except Latin) and in the traditional systems like Gramcord. Students can understand breaking adverbs down into interjections and particles, or prepositions into proper and improper (which could as well be subsumed under advrerbs), or pronouns into personal or adjectival. But they have a harder time understanding something that they have always learned to be a class as now not a class at all.  It seems like an arbitrary or unnecessary change. And indeed it would be unnecessary, although not arbitrary.

Therefore, the DR approach is do outline several sets of classes (some of them without the article), and their inclusive relation to eachother. But the two common full 12 or 14 class systems in DR grammar include articles, as expected by traditional students, even though they do not include subordinators, as expected by many modern linguistic students. Koine is a classical language, after all. And subordinators, regardless of how different and important they may seem to some people, are obviously neither a form class nor a parsing class, nor even the highest level functional class. They are merely a functional subdivision like the article. DR grammar distinguishes subordinators competently just as any system does, but just not by full class because they do not meet the objective criteria (form, parsing, major function, classical integration). The status level is not a big deal. It just needs to be carried out consistently and justified objectively.

The English class of article, which students are familiar with and therefore think is a good standard, is messed up. It includes the singular and plural definite article THE and the singular indefinate article A/AN, but it excludes the plural indefinite article SOME and the singular article ANY.  So these inconsistent traditional grammarians have three words, ONE, AN, ANY, all from the same root and all attributive, and they might give them three or four different classes (adjective/number, article, pronoun). This confusion is seen in the eight traditional dictionary classes (parts of speach) where the article is not counted as one of the eight but is abreviated as the unmentioned ninth class anyway in the entries. (Note that SOME is also from the other intoeuropean root for ONE.) The even more irrational postmodern grammarians seek to remedy this defect by substituting an even more confusing class of determinants. This sounds more scientific to irrational sound-byte ears. But since no one can supply a definitive list of the small closed class of members, and since the various example lists that people do supply without operational definition are usually a hodge podge of classes, the determinative class is even more sloppy, if possible, than the article class. English grammarians writing Greek and NT grammars extend this English confused tradition into Greek when they claim that Greek has no indifinite article, only the article O, and therefore O should just be called THE article, not the definite article, because it is a one-lexeme class. Their claim that Greek has no indefinite article is based on the observation that Greek usually lacks the indefinite article where English idiomatically requires it. This is illogical since the fact that it usually lacks an indefinite article does not mean that it always lacks it. Indefinite TIS is the indefinite article when used attributively (estimated about 200 times in the NT, usually singular, about a third of indefinite TIS). TIS is translated AN when singular and SOME when plural. By objective standards, there should be no class of articles or determinatives, because class is morphological.  Articles are just pronouns and determanants are just an undefined grabbag. Article and determinant are basically syntactical classifications, not morphological.

articular type uses of the article
SELECT b.acfpair,b.grel,b.report,a.dfunc,b.periodcmpl,count(*),b.class,MAX(b.gntnum),a.class FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND (b.grel=''A '' OR b.report=''ART'') GROUP BY b.acfpair,b.grel,b.report,a.dfunc,b.class,b.periodcmpl,a.class


', 9, 19874, 14, N's', N'J', 2, N'o', N'ArtP  ', N'article phrase              ', N'3');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'J', N'adjective (generic nomen)     ', N'J', N'-                                                 ', N'N', N'N', N'I', N'GENERIC NOMINA
Adjectives are nomina that can take three genders. They usually are attributive modifiers (their case, gender, and number is altered to agree with the substantival head) (fpair=Js). They also may serve as adjectival predicate complements of a link verb or as adjectival object complements (fpair=JV), far less frequently. They also function as nouns and adverbs. Adjectives and nouns are both nomina. But nouns cannot change gender (gender is a lexical property), and nouns may never function adjectivally.

Greek adjectives are more properly called GENERIC NOMINA (as opposed to nouns whose function and gender is limited). This means that the generic nomina may function adjectivally or substantivally. (All nomina can funciton adverbially occasionally.) A few adjectives are always substantival. Some are never substantival. The Gramcord nouns AITIA, AITIOS, AITION and AITIOS are all part of the same nomen AITIOS (class=J). The fact that they have semantic specializations along gender lines does not make them two or three different lexemes. In Greek, many "nouns" (i.e. words like "saint" that function as nouns) are just specialized nomina (substantivized adjectives). So their class remains adjective. For Koine speekers at the time of Thrax, the LXX and the NT, adjectives were not a class.  The nomen was the class and some were used adjectivally and some were used substantivally. But those were functions, not classes. The Greek understanding of the nomen class is better suited to Greek, an inflected language, than the English system of classes is. Modern comparative linguistics have discovered that classes vary from language to language. So imposing Greek classes on English or vice versa is not a well-informed scholarly practice.

What is the practical test for sorting out the class of adjective from the class of noun, if both may serve as nouns?  There are three tests:
1. Adjectival function.  If any occurrance of a nomen lexeme functions adjectivally, the class of the whole lexeme is adjective rather than noun. A woud that functions as an adjective in some occurrance may be a generic pronoun or a participle, but never a noun. Remeber that even though the lexeme always functions as a noun within the NT-LXX literature does not mean that it is not an adjective because it might be used adjectivally in the broader language.
2. Change of inflection to indicate gender.  If a nominal lexeme takes more than one gender, and the gender differences manifest themselves in inflectional differences, then the lexeme must be an adjective and cannot be a noun. The noun ONOS (donkey) has two natural genders, but only one form.
3. Adjectival form. There are characteristic morhological developments in word derivations that indicate that the word is an adjective. Sometimes if the lexeme falls into an adjectival pattern morphologically, it may be classified an a generic nomen (adjective) instead of a noun, even though it happens to function as a noun within the scope of the new testament.


fpair=Js (a generalization of the former adjtyp)
	fpairsub
	1=first attributive position (report=J1, whether the headord.art=A/2
	2=second attributive position (report=J2, whether the head.art=2/3
	4=predicate position attributive, whether the head.art=A/2
	5=anarthrous attributive, whether the head.art=blank/3
fpair=JV
	6=predicate adjective (fpair=JV)
', 10, 8810, 6, N's', N'J', NULL, N'J', N'AdjP  ', N'adjective phrase            ', N'1');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'B', N'adverb                        ', N'B', N'-                                                 ', N'B', N'B', N'I', N'ADVERB
Surprisingly, adverbs are one of the most contraversial classes. At a simple level, sometimes interjections and particles are considered subclasses of adverbs and sometimes they are separate classes. In the Classical systems and traditional class systems, adverb is a catch-all class for any unparsed word that is not a conjunction or preposition. Thrax classified all improper prepositions as adverbs. Prepositions are etymologically a kind of adverb. Adverbs occasionally take objects, even in Gramcord. And improper prepositions frequently lack an object (and so are classified as adverbs by Gramcord). The imporper prepositions are one of the mushy points in a morphological system where class is stressed to the breaking point because it is actually a syntactical concept there rather than merely a morphological one.  The morphological tag class is too narrow to hold the information diversity.
Generally the adverb is considered as unparsed. However it would be quite possible to consider WS as an inflectional ending for adjectives, an ending that converted the function to adverbial.

The most conflicted area of adverbs are the numerous neuter accusative adjectives. Morphologically and derivationally and inflectionally they are adjectives. But are they now actually adverbs, just because they sometimes function as adverbs. The question is actually about systems, not particular words. Is class an inherent lexical property of the word that stays with the occurrances, or is class merely a syntactical concept that varies from occurrance to occurrance? The most accute instances of this conflict occur where like TRITON or OLIGON or POLLA or ESCATON the same inflection sometimes serves adverbailly and sometimes adjectivally.  If that puzzle in the traditional classification is not enough to jolt the new student, condider the procedure of the adjective and the noun. In English Jew is a noun and Jewish is an adjective. But in Greek they are the same word. But even though most occurrances of IOUDAIOS function as nouns in the NT, Bauer and Gramcord following him, classify IOUDAIOS as an adjective always. This is because in the classical system nouns and adjectives were nomina and the adjective could function as a noun (substantivally) but still retain its class. So the beginning student''s question is quite obvious. If TRITON could remain an adjective while funcitoning as a noun, why could it not remain an adjective while funcitoning as an adverb. To this the traditional Greek classifiers have no good answer at all. They are just following inconsistent habits that have grow up since the 18th century that cannot really be justified rationally.  The reason that these inconsistent, sloppy habits (there are many others) have grown up in grammar is because since the beginning grammarians have always meandered between inherent lexical class (largely based on morphology) and syntactical funciton. Both are important and cannot be subordinated to the other. In any impoverished system like a morphology classification, typified by Gramcord, the system will invariably find itself drawn into needing to do do both syntax and morphology, but being forced to cram both into a single identification slot, and severely overtaxing the single-focus classification system.  The only satisfactory system to deal with inherent lexical classification (parts of speach or lexical category) AND syntactical function (grammatical relation) is to have two parallel systems. The class is constant for the lexeme and the funciton varies with the syntactical context. It is not only Gramcord and the morphological classification systems that suffer from this defect, along with the whole history of grammatical classes. The majority of modern scientific grammar, as represented by constituent structure (CS), also suffers severly from the same defect. Building on centuries of grammatical theory that proclaims that morphology and classification should preceed syntax as its foundation, CS grammar, from infancy up, actually boasts about doing class grammar without function, as if it is being more objective. It is incredibly naive. In English, the class of the word love is interently syntactical, not morphological. We do not know if it is a noun or verb until we see it in its environment. CS grammar has not escaped the shakles of function into the objective morphology. They have merely descended into circular thinking and immature scoffing romanticism.  Fortunately there is a relatively small remnant of rational functionalists within the scholarly grammar community.

So since DR grammar is in the functionalist camp, and as such it is one of the minority of modern grammar systems that affords itself the roomy luxury to treat inherent invariant class and syntactical function separatly, DR grammar uses morphology to classify TRITON always as an instance of TRITOS whose class is always adjective, having the adverbial function in some occurrances and the adjectival or substantival function in others.  As such, DR grammar has reclassified a large number of GRAMCORD''s adverbs to adjectives.

I believe that what happened with the adverbial accusative adjectives was a case of a hint that was carried too far. Consider the adverb PLJSION in RM13:9  J AGAPJ Tw PLJSION KAKON OUK ERGAZETAI.  PLUSION COULD BE an accusative form of an adjective PLJSIOS, that has ossified into an adverb, and then later is usually used as a noun, loosing most of its adverbial characer as well. So the Greeks treated the adjective-looking word PLJSION the way they treated ininflected adverbs used nominally, even though somewhere back in history PLJSIOS might have been an actual inflected adjective.  So the grammarians decided to do that for all adjectives used adverbially. And besides, they were strongly influenced by the habit of English grammarians of using occurrance classes. If the word slow was used adverbially, it WAS and adverb. It was not merely an adjective functioning adverbially. So first let us eliminate diachronism and take the synchronistic position. The adjectival usage from Homer''s time cannot be applied to the KOINE NT. Next, let us see that TRITON, which is used adjectivally and inflected, is nothing like PLJSION, which is never used adjectivally and never inflected.  Systematizers who make big leaps based on small bits of distribution evidence should be overridden by more careful scholars who do statistics and take a wider set of criteria into consideration.
So the DR grammar generally changes ON adverbs to adjectives, but not when the weight of evidence is against it and they are never inflected or have any adjectival forms besides.




To be fair to Bauer and Gramcord, the Greeks already had some such incipient reclassification in mind, as evidenced by three occurrances of the word PLJSION. RM13:9  J AGAPJ Tw PLJSION KAKON OUK ERGAZETAI. Originally PLJSIOS was an adjective that was then used as an adverb. But somewhere along the line it oscified in the adverbial mode and lost its adjectival dimension. Then later when it lost most of its adverbial use, it was reused as a noun, as NT Koine Greek adverbs occasionally are. It actually retained its accusative case even when adjectival agreement would have called for a different case. 
However what is happened here is the case of the tail wagging the dog. Grammarians noticed a few such cases.

', 11, 3000, 2, N'b', N'B', 30, N'B', N'AdvP  ', N'adverb phrase               ', N'U');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'I', N'interjection                  ', N'I', N'-                                                 ', N'I', N'B', N'I', N'Interjections are terminal (never have dependents) and never have hfunc or dfunc.
If they did, it would be adverbial.

', 12, 424, 0, N'b', N'B', 4, N'B', N'IntrjP', N'interjection phrase         ', N'U');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'T', N'particle                      ', N'T', N'-                                                 ', N'B', N'B', N'I', N'Particle is not a real class. It originally refers to the unparsed classes in inflected languages, preposition, adverb, conjunction. It is likewise so defined in German Wortlehre quite generally. It is so defined by Trask; Trask calls classes lexical items or lexical categories. Smyth also defines particle as a group of classes, not as one of the specific classes.

The origen of particle as a specific class is uncertain. It first seems to appear in the German dictionary of Preuschen and Walter Bauer around 1910 and is preserved in the Griechische Grammatik zum Neuen Testament 2011. It is generally avoided in English dicitonaries, but has crept into the Oxford dictionary.

It would be an improvement in clarity of definition to get rid of the entire class=T and make it a adverb. Particles belong to the lexical category "adverb" in GC grammar. Particle is not an original Thrax class. It is not even a classical class, which includes interjections. It was invented by confused grammarians about 100 years ago as a particular class and its use has increased even more since then since then by modern grammarians educated in cultural marxism which avoids operational definitions. There is no official definition of particle, only examples. The term particle is completely confused. Many grammarians use it inconsistently for some unparsed words but not for all without defining it or giving exhaustive lists. For them it could almost but not quite be a group name for prepositions, conjunctions and adverbs and all interjections as it is in most modern German grammar.

Bauer and Gramcord have particle as a class, and Bauer lists MJ as a negative particle. Most English dictionaries list the class of words right after the word, but evasively refuse to call them classes (or parts of speech or lexical categories) and instead evasively list the classes as "abreviations". Abreviations for what? They never say. Usually dictionaries do not list particle as one of the abbreviations, only adverbs. In the Websters and New American Collegiate dictionaries, NO is an adverb. The German dictionary simply and cleanly lists Partikel as a superclass of unparsed classes, and this is how GNT classifications should work. In the Oxford dictionary NO is a determiner, adverb or noun, but not a particle. In the german Grammars Partikel is not listed as a particular class (Wortart). In the Oxford Greek-English Dictionary, MJ and OU are adverbs, but OUCI is an adverb or particle. 

The Wikipedia article on grammatical particle starts in complete confusion and evasiveness and then finally admits that that "particle is a somewhat nebulous term for a variety of small words that do not conveniently fit into other classes" (actually they do conveniently fit in other classes, especially adverbs). A more honest statement would have been that particle as a particular class is a completely nebulous, useless and confusing term without any operational definition whatsoever or merit, always used inconsistently by some sloppy modern grammarians. All modern cultural marxist academics needs a good sand blaster of operationally testable definitions. Typical of cultural marxist documents which try to erase history, the Wiki article does not tell when particle was first used for a grammar term for a particular part of speach.

Unfortunately GC has succumbed to the pressure of modern GNT academic experts and retained the class of particle.
The reason for this is consistency with its parent, Gramcord.

Here is a list of particles in Gramcord and GC and any changes to class
SELECT a.gramclas1,b.class,b.lemma,COUNT(*) FROM  gc2 a,gnt b WHERE b.class>'' '' AND a.seq=b.seq GROUP BY a.gramclas1,b.class,b.lemma ORDER BY b.lemma
BROWSE LAST FOR ''T''$gramclas1+class


Most exhaustive systems that code class on the GNT use the arbitrary Gramcord system of class or introduce some other inconsistent set of lexemes that is not operationally defined; they mostly do not even make class lexical.

There are 21 particles, 5 of them negative, 5 of the postpositive, some interrogative, and most of them absolutely terminal, mostly adverbial. The only two frequent particles are OU, MJ which are overwhelmingly adverbial. Particles are adverbial or conjunctive except for the substantival words YES and NO and rarely attributive OU.

Here is a functional distribution of adverbials.
SELECT r.acdfunc,r.grel,r.report,a.lemma,COUNT(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''T'' GROUP BY r.acdfunc,r.grel,r.report,a.lemma
SELECT * FROM lexeme WHERE lxclass=''T''

*these are the 21 particles (all of them) that need to be changed to B (except for LAMA to C)

SELECT * FROM elimparticle WHERE action<>''g''
SELECT SUM(cnt) FROM elimparticle WHERE action<>''g''

Although the longest adverbs are longer than the longest particles, the shorter ones are thoroughly mixed. So even though particle sounds like it could apply to short averbs etymologically, there is no basis for this distinction as the arbitrary term "particle" has been applied by Gramcord and its sources.SELECT lxclass,lemma,LEN(ALLTRIM(LEFT(lemma,20)))+0 as leng FROM lexeme WHERE lxclass$''BIT'' INTO CURSOR temp1
SELECT leng,lxclass,COUNT(*),MIN(lemma),MAX(lemma) FROM temp1 GROUP BY leng,lxclass
', 13, 3073, 2, N'b', N'B', 4, N'B', N'PrtclP', N'particle phrase             ', N'U');

INSERT INTO [class] ([CLASS], [CLASSNAME], [LXCLASS], [MOODS], [LATCLASS], [THRAXCLASS], [PERSP], [COMMENT], [ROWORD], [CNT], [PCT], [CLASSHFUNC], [CLASSDFUNC], [ATTRSCALE], [FGCLASS], [CLASSTRUC], [CLASPHRNAM], [PARSTYP]) VALUES (N'C', N'conjunction                   ', N'C', N'-                                                 ', N'C', N'C', N'I', N'A. Conjunctions
Conjunctions are one of the 12 lexical classes. They always join two specific words and their structures. Conjunctions, like adverbs and prepositions, are unparsed. 

B. Conjunctions vs Conjunctives
Words that are used in context as conjunctions are conjunctives. Conjunctive is one of the 4 dependent functions (along with substantival, adjectival, adverbial); it is a grammatical relation. Almost 95% of GNT words are dependent. Conjunction is a lexical term; conjunctive is a syntactical/functional term. 11 adverbs, particles and improper prepositions are also sometimes used as subordinating conjunctives. There are 54 conjunctions and 62 lexemes that are sometimes conjunctive. 3 conjunctions KAIPER, KAQWSPER, OUKOUN, containing a conjunction component, are rare and only used adverbially in GNT, but they are given an honorary place among the 65 conjunctive lexemes because they so serve in the wider language. 98% of conjunctive occurrences are conjunctions. 92% of conjunctions are conjunctive. 83% of conjunctive lexemes are conjunctive in context. 21 of the 54 conjunctions are used adverbially sometimes, and some adverbs are used as subordinating conjunctives. Conjunctions are adverbial when they have non-conjunctive funcitons. 

Outline of conjunctives
1. Coordinating
	a. coordinating conjunctions	(51%)			50% clausal
	b. both (1%)									100% nonclausal
	c. coordinating main conjunctions (16%)	100% main clause
2. Subordinating conjunctives
	a. inferential main conjunctives (10%)		100% main clause
	b. subordinators (21%)						100% subordinator clause
	c. interrogative subordinators. (0%)			100% interrogative subordinator clause
92% of conjunctions are conjunctive and 8% of conjunctions are adverbial.
75% of conjunctions are clausal

23% of conjunctives are also postpositive like DE, GAR. All nonpostpositive conjunctives (77% of conjunctives) precede their heads. Even 75% of postpositive conjunctives precede their heads. Most postpositive occurrences are conjunctive. Conjunctives and adverbial conjunctions are both markers, highly agressive in the marker race to come first in the marker phrase, which is their matrix. Conjunctives mark either a conjunct or a subordinator clause. Words in the phrase before the marker are called forerunners, Conjunctives have at most 5 forerunners.  There is one exception LK13: 4 where fhe nominative pendent precedes the subordinator. The nominative pendent is a first-place seeker like markers. Interestingly, the relative pendant, which is much more frequent, never precedes the subordinator.

Conjunctions are 99.5% terminal (no dependents). The conjunction PLJN may also operate as a preposition taking an object, and the conjunction KAQWS may also take an WS complement. Otherwise the only dependents that conjunctions may take are AN/EAN/GE/MJ, meaning EVER, INDEED, NOT.


C. Coordinating and Subordinating Conjunctives and the Meaning of Clause
The two principal functions of conjunctives are coordinating (syntactic) and subordinating (paratactic) (grel=K/SCONJ).
Subordinating conjunctives only subordinate clauses, but coordinating conjunctions coordinate all classes of conjuncts except interjections. Clause in CG only means finite clause. There are no participial or infinitival clause in CG, contrary to most modern English GNT grammar usages. Nobody calls all participles clause by definition. Nobody knows which participles are clauses and which are not. All participles are subordinate. Nobody defines "going" as a clause separate from "is" in the simple sentence "he is going" because there is only one clause although there are two verbs. There is no subordinate clause and it is not a complex sentence. Why would "answering, he said" be two clauses? This modern use of the term clause for an unspecified set of participles and infinitives is typically sloppy, confusing and mushy; CG follows the older, testable, precise definition of clauses refering to only finite clauses. The others are participial and infinitival phrases. Most lexical conjunctives are exclusively subordinating (51) or coordinating (13), but compound EITE may be used either way because it is a compound of both kinds. Fortnunately the two sets of functions had disjunct sets of lexemes.


D. Conjunctions occur In their Phrases; Prepositions Occur Over their Phrases.
Subordinating conjunctives occur syntactically in their subordinator clause as dependents, just as coordinating conjunctions occur in their conjuncts as dependents, even though conceptually conjunctives are seen a links between two words or phrases. Every dependent occurs in some phrase, and all conjunctives are dependent and must occur in some phrase as a dependent. Subordinating conjunctives are not over clauses hierarchically as prepositions, which join verbs to objects, are over their objects. Subordinators are in their clause typing them because the subordinator clause is a kind of clause, not a subordinator phrase. Grammarians who put subordinators over their clauses still cannot bring themselves to call them subordinator phrases like prepositional phrases. A subordinator clause is still a clause even if the subordinator is removed, but a prepositional phrase is not a PP if the preposition is removed. Our conventional language determines the head correctly; language matters. EWS as preposition is a head over its object in the PP, but as subordinator it is a dependent in its clause, typing it as one of the kinds of subordinate clauses. Coordinating conjunctives are always conjuncitons; only subordinating conjunctives may be non-conjunctions. Therefore, coordinating conjunctives and coordinating conjunctions are the same thing, but subordinating conjunctions are a subset of subordinating conjunctives.

Clause Type						independent	dependent
Main								3255			755
Subordinate
	Subordinator					5				1312
	Interrogative Subordinator					10
	Interrogative Relative							80
	Relative										635

E. Main and Subordinate Clauses and Conjunctions
There are four kinds of subordinate clause: 1.) subordinator clauses, 2.) relative clauses and 3.) relative interrogative clauses, 4.) interrogative subordinator clauses, all subordinated by different markers. Subordinator clause have conjunctive markers like OTI. Relative clauses have relative or correlative markers like OS. Relative interogative clauses have interrogative markers like TIS. Interrogative subordinator clauses have interrogative subordinators like POU (but they are rare and lumped under claustyp=QCLAU, not subordinator clauses SCLAU). Two kinds of subordinate clauses are called subordinator clauses. 

All clauses without subordinating markers are main clauses. Main clauses are usually independent clauses, but direct discourse and parenthetical and others may be main dependent clause. Subordinate clause are dependent unless rarely they are discourse fragments. It is easy to confuse main with independent and subordinate with dependent, but they have different definitional tests and are not the same thing. All four combinations exist. Subordinating conjunctions on subordinate clauses are subordinators, but on main clauses they are inferential main conjunctions. Most inferencial conjunctions are lexically unambiguous, but normal subordinator conjuncitons may become inferential main conjunctions due to an editor period placed just before the conjunction to break up run-on sentences. Because turns into for. Note that while coordinating and subordinating conjunctions link two words within a sentence, a main conjunction may link a sentence to a prior sentence.


F. Clauses Where Main and Coordinating Conjunctions Occur.
The conjunction on the first independent structure of a sentence (which is a main clause or rarely a discourse fragment) is always a main conjunction. Almost two thirds of sentences have this kind of main conjunction. Any subordinating conjunction like OUN on a main clause is a main inferential conjunction, even if it is not the first main clause in a compound sentence. Main conjunctions are 55% coordinating and 45% inferential. There are also a few other specialized places where main coordinating conjunctions occur. Coordinating conjunctions that occur in compound sentences or other clausal compounds on second or later clauses are mostly just coordinating conjunctions, not main. 35% of clausal conjunctions are coordinating conjunctions, not main conjunctions, even though the majority of main conjunctions are already coordinating main conjunctions. Coordinating main conjunctions signal new sentences (or rarely new main sections of the compound sentences), whereas nonmain coordinating clausal conjunctions signal a new independent clause in the same compound sentence. Even though subordinating conjunctive lexemes lexemes are 80% of the conjunctive lexemes, subordinators and inferential conjuncitons make up only 30% of the conjunctives and adverbial conjuncitons.

G. Conjunctive and Adverbial Conjunctions.
Almost 75% of all conjunctives are clausal. All coordinating conjunctives are conjunctions. All non-clausal conjunctions are coordinating conjunctions. 83% of nonclausal conjunctions are conjunctive, and 17% are adverbial. Why are some conjuncitons adverbial and some conjunctive? First virtually all subordinating conjunctives on anything but finite verbs are adverbial. Second, if two coordinating conjunctions occur on a word, one of them must be adverbial. Third, even if there is only one coordinating conjunction as a dependent of a word, it cannot be conjunctive unless the head qualifies as a conjunct. A conjunct must have a coordinated sibling with the same head and same function, although some conjuncts are asyndeton. About 1.5% of KAI are adverbial even/also, whether on clauses or not. All conjunctions are markers with the rare exception of 3 resumption subordinators and 2 internal BOTH. Conjunctive markers always precede adverbial conjunction markers unless rarely they are also coordinating adverbials like EI MJ in EI MJ INA (except in order to).
Not only does the Greek conjunctive link two words, but the greek adverbial conjunction always links two words, and the data base indicates which words are linked. The only difference between conjunctives and adverbial conjunctions is that the adverbial reference does not qualify as a conjunct because it is probably not even a sibling anyway. Greek conjunctives and adverbial conjuncitons are closer together than English and use the same lexemes.

H. Both
The coordinating conjunction joining two conjuncts is a dependent of the second conjunct. All the conjuncts and their conjunctions are tagged by a coordinating construction tag that relates them, even if they are asyndeton. 14% of non-conjunctive words (phrases) in the GNT are conjuncts, having an average of 2.4 and up to 14 conjuncts. In the coordinant construction, the first conjunct generally lacks its own conjunction. However, 3% of coordinate constructions have a conjunction on the first conjunct. This is called BOTH. It is correlative and uses the same lexeme as the conjunction. It is not a conjunctive in the full sense because it does not actually link two different words, but it is counted as a conjunctive anyway. The syntactical rules for BOTH are a little different from the regular coordinating conjunction. 

H. Breakdown of Conjunctive Lexemes by Subordinating or Coording, Main or not, Conjunctive or Adverbial Use.
The 65 conjunctive lexemes naturally break down into subgroups. All 7 coordinating conjunctions like KAI ALLA J that are main are sometimes also simple coordinating conjunctions, but 5 other coordinating conjucntions like OUDE are never main. These 12 are never subordinating conjunctions. Most of these may also be used adverbially. The coordinating conjunction EITE, emphasizing the TE component, is is exceptional; although never main, it may also be a subordinator, emphasizing the EI component. A clause may have both a coordinating and a subordinating conjunctive. Otherwise no phrase ever has two conjunctives except for 3 cases where there is an extra BOTH. 
The 52 subordinating conjunctives are never coordinating. There are 7 subordinating conjunctions that are only main (inferential) and never adverbial. Two more are only main if conjunctive but may be adverbial. Subordinating conjunctives are always adverbial if they are dependents of a non-clause.














SELECT * from lexeme WHERE lxclass=''C'' AND NOT lemma in (sele lemma FROM gnt WHERE dfunc=''C'')

Conjunction is usually terminal (no dependents)
Conjunctive function is always terminal.
But sometimes WS with report=WSV is indentified as class=C by Gramcord and takes a complement (complement report=WC. The WS head of the WC relation always functions adverbially. it is like a preposition but does not govern case).

[SELECT a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.dfhfunc=''C'']
So the only proper hfunc that class=C can have is B.
Therefore the default head component function (dfhfunc) for class=C is B.


', 14, 19017, 14, N'b', N'C', 1, N'C', N'ConjP ', N'conjunction phrase          ', N'U');

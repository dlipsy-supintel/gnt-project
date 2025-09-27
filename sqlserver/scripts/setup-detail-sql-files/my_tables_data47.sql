INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 1, N'A        ', 1, N'syntax                                                                                              ', N'A', 1, N'sele j.gntnum,j.bkchapvers,j.class,a.class,b.class,j.report from gnt a,gnt j,corresp c,gnt b,corresp d where a.gntnum=c.gntnum AND j.gntnum=c.subgntnum AND j.fpair=''Js'' AND j.report<>''JPPOS'' AND j.gntnum2>a.gntnum2 AND b.gntnum=d.gntnum and j.gntnum=d.subgntnum AND j.gntnum2<b.gntnum2 into cursor temp1', N' ', N'syntax                                                                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 2, N'AA       ', 2, N'  function (generalization of grammatical relations)                                                ', N'A', 1, NULL, N' ', N'function                                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (2, 3, N'AAA      ', 3, N'    substantival                                                                                    ', N'A', 1, NULL, N' ', N'substantival                                                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (3, 4, N'AAAA     ', 4, N'      subjects vs predicate complements                                                             ', N'A', 1, NULL, N' ', N'subjects vs predicate complements                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (4, 5, N'AAAAA    ', 5, N'        why substantival dependents of link verbs are sjubject or predicate complements             ', N'A', 1, N'The justification for all predicate nominatives are coded manually in gnt.pnsjust and the manual coding is validated by a large number of syntxsql.sqlnum. The predicate complements for which justification is required are licensed by report.reqpnsjust=R.
20Jan19
There is a program, pnsjustderiv.prg, that double checks the results,
	which is a vaste reduplaction of programming with the syntxsql.
I ran it,
	but it appears to be slightly less accurate than the manual coding plus syntxsql.dbf constraints.', N' ', N'subject vs predicate complement', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (4, 6, N'AAAAB    ', 5, N'        interrogative TIS defaults to predicate complement rather than subject                      ', N'B', 2, NULL, N' ', N'interrogative TIS defaults to predicate complement rather than subject          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (6, 7, N'AAAABA   ', 6, N'          reasons why TIS is exceptionally the subject                                              ', N'A', 1, N'The reasons why interrogative TIS is exceptionally subject instead of the default predicate complement are stored in gnt.tisjust,
	(see codes.dbf) which is autopopulated by syntxsql1.prg and hence does not need validation in syntxsql.dbf.', N' ', N'reasons why TIS is exceptionally the subject                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (3, 8, N'AAAB     ', 4, N'      substantival modifiers                                                                        ', N'B', 2, NULL, N' ', N'substantival modifiers                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (8, 9, N'AAABA    ', 5, N'        the difference  between appositives and epexegeticals                                       ', N'A', 1, N'There are 2442 coded participles
SELECT COUNT(*),ROUND(COUNT(*)/55.93,0) as pct FROM gnt a WHERE a.class=''p'' AND a.hdptr>0
*2422 in 9 specific functions plus independent
								articular
subject-vocative		12%	94%
complements	
	of preposition		4%		94%		(all participles with prepositional hclass=P/M are OP unless they are second position attributive J2P)
	of verb				18%	90%
modifiers
	substantival		3%		88%
	attributive			23%	59%
	adverbial			40%	0%

SELECT a.dfunc,a.acfpair,COUNT(*),ROUND(COUNT(*)/24.23,0) as pct,ROUND(SUM(IIF(a.art>'' '',1,0))*100/COUNT(*),1) as pct FROM gnt a WHERE a.class=''p'' AND a.hdptr>0 GROUP BY a.dfunc,a.acfpair into cursor grel_distrib_of_participles

SELECT dfunc,acfpair,art,COUNT(*),MIN(report),MAX(report),ROUND(COUNT(*)/24.42,0) as pct,ROUND(SUM(IIF(art>'' '',1,0))*100/COUNT(*),1) as pct FROM gnt a WHERE a.class=''p'' AND a.report>'' '' AND hclass$''PM'' GROUP BY dfunc,acfpair,art INTO CURSOR participle_dep_of_prep




Grel=GEN (87%) and grel=APP (14%) and grel=EPEX (4%) are the three most populous substantival modifiers.
Gen is always genitive, if declensional, and may follow or  precede.
APP-EPEX always follow and agree in case with the head, if declensional, or at least in report.rcase.
The difference between APP and EPEX is that EPEX is always class=f/n (nondeclensional) and APP is always one of the other cases.
APP tends to avoid prepositional because attributive is the default for articular preposition if fully concordant.


SELECT h.class,a.grel,a.acfpair,a.report,a.art,COUNT(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a ,gnt h WHERE h.gntnum=a.hdptr AND a.class=''p'' AND a.acfpair$''Js,Zs'' AND h.gntnum2<a.gntnum2 AND a.gend=h.gend AND a.case=h.case AND a.numb=h.numb GROUP BY h.class,a.grel,a.acfpair,a.report,a.art
', N' ', N'the difference  between appositives and epexegeticals                           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (8, 10, N'AAABB    ', 5, N'        2 genitives on the same head                                                                ', N'B', 2, N'11Dec19 codpolnum=160 two genitives per head
There are 4868 genitives divided into 1.) personal pronouns, 62%, report=POP, and 2.) other, 38% report=GEN.
3% are coordinated.
absolute rule: Uncoordinated personal pronominal genitives never occur 2 to a head (sqlnum=2037)
general rule 1: Uncoordinated other genitives rarely occur 2 per head (justreas=100, sqlnum=2036)
general rule 2: Rarely a head may have both a personal and other genitive, uncoordinated.



SELECT * FROM gnt WHERE grel=''GEN ''
*4868
SELECT class,COUNT(*),ROUND(COUNT(*)/48.68,0) as pct FROM gnt WHERE grel=''GEN '' AND kaigrp>0 GROUP BY class
SELECT COUNT(*),ROUND(COUNT(*)/48.68,0) as pct FROM gnt WHERE grel=''GEN '' AND kaigrp>0

*This article below is generalized and unfinished and never gets to the labeled point.

A. The relation between case, class and function.
Case is proto-function (grammatical funciton, role)
Function is a grouping of grammatical relations.

Nouns, pronouns, articles, adjectives, participles have case and are declensional. 58% of words are declensional. Declensional words also have number and gender (except that first and second person personal pronouns lack gender). Another 15%, finite verbs and infinitives are conjugational. These two are the inflected classes. The rest are unparsed classes. Participles are the only declensional and conjugational class. This is why Trax put it as a separate class from verbs, in the days before lexicons; since lexicons particples have been subsumed under verbs.
										head	head	attrib/app
Case			% of dependent words verb	prep	agreement
Nominative 	29%					69%	1%		28%
Genitive 		26%					8%		21%	31%
Dative			15.5%					37%	30%	31%
Accusative 	29%					50%	17%	32%
Vocative		0.3%					82%	0%		18%
SELECT case,COUNT(*),ROUND(COUNT(*)/257.79,0) as pct,ROUND(SUM(IIF(hclass$''fnp'',1,0))*100/COUNT(*),0) as adv,ROUND(SUM(IIF(hclass$''MP'',1,0))*100/COUNT(*),0) as prep,ROUND(SUM(IIF(not hclass$''fnpPM'' AND (acfpair=''Js'' OR grel=''APP''),1,0))*100/COUNT(*),0) as aggr FROM gnt WHERE class$''NOoAJp'' AND periodcmpl=''P'' GROUP BY case

All words in declensinal classs are declensional even if they have an invariant inflection per lexeme like PENTE or and some transliterated Hebrew names; declensional is an attribute of class, not an individual lexeme attribute; these invariant words are still declensional in the sense that their cases are tagged.
Only 1.5% of declensional words are undeclined in the sense that their endings are invariant. There are 45 different declensions, and invariant is one of them, though a minor one.
	
SELECT a.* FROM gnt a,parsedinfl p,subdecl d WHERE a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND d.subdecl=p.subdecl AND a.periodcmpl=''P'' AND a.class$''NOoJAp'' AND p.cnt>0 INTO CURSOR temp1
*25779

SELECT a.* FROM gnt a,parsedinfl p,subdecl d WHERE a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND d.subdecl=p.subdecl AND a.periodcmpl=''P'' AND p.decl=''I'' AND a.class$''NOoJAp'' AND p.cnt>0 INTO CURSOR temp1
*398

Substantival and adverbial functions have fixed cases or case deriving methods per specific grammatical relation. The case or case method can be seen in the list of specific grammatical relations. Actual cases conform to the prescribed case well over 99%, baring some identified deviation like attraction or solipsism. 

Although substantival and adjectival words always have a prescribed case if they have case, 42% of all words are nondeclensional, and some of these fill those functions, even without case. For example a finite verb may head a substantival clause. 12% of substantival words and 8% of adjectival words are nondeclensional; their case is implicit from funciton. Over 5% of articular substantivals are nondeclensional but have the declensional article to make their case explicit. These words acquire functional case (gnt.caseder) even though they lack class case (gnt.case).  Nondeclensional words still often have a functional case.

So there are declensional classes and declensional functions or declensional grammatical  relations, two related but different meanings of declensional, which itself means having case. All declensional words take a specific grammatical relation with a prescribed case or case method. 29% of adverbial grammatical relations are declensional and and the rest are not, but 38% of the 29% is still occupied by nondeclensional lexemes.. It is more of a classification than a licensing. Conjunctive words and funciton are never declensional.

Dependent words in completed sentences have the following distribution of functon
		% of words, %of words whose case is determined by grammatical relation, % unparsed
Substantival	42%	100%		12%	100% of the grammatical relations are declensional, but 12% of the words are non-declensional
Adjectival		24%	100%		8%		
Adverbial		20%	29%		38%	29% of the words are in declensional grammatical relations but 38% of those are non-declensional
Conjunctive	13%	0%

SELECT g.case,r.acdfunc,a.descr,COUNT(*),b.cnt as casecnt,ROUND(COUNT(*)*100/b.cnt,0) as pctofcase FROM gnt g,report r,acdfunc a,temp1 b WHERE g.case=b.case AND g.report=r.report AND g.periodcmpl=''P'' AND r.acdfunc=a.acdfunc GROUP BY g.case,a.roword,r.acdfunc,a.descr,b.case,b.cnt INTO CURSOR distribution_of_acdfunc_per_case
SELECT a.dfunc,count(*),ROUND(SUM(IIF(a.case='' '',1,0))*100/COUNT(*),0) as blank FROM gnt a,report r WHERE r.report=a.report AND a.hdptr>0 AND a.periodcmpl=''P'' AND r.rcase>'' '' GROUP BY a.dfunc

Grammarians often use a functional system called the adjunct-complement function (AC func) that is more differentiated than the 4 funcitons.

dependent Adjunct-Complement Functions	   	4-func							
1	subject									8%		S	declensional
2	vocative									0%		
	complements
3		object									23%	S	declensional
4		predicate substantival				2%		S	declensional
5		predicate adjectival					2%		J	declensional
	adjuncts/modifiers
6		substantival modifiers (gen, app)	9%		S	declensional
7		attributive (including articular)		22%	J	declensional
8		adverbial								20%	B	partly declensional
9	conjunctive								13%	C	nondeclensional


Agreement/concord is the other most important purpose of case besides function.  Complements are all declensional functionally, though not always in class, and their case is all determined by function, not agreement. 27% of dependent words are complements. 31% of dependent words are substantival or adjectival modifiers/adjuncts, which are also all declensional and have their case determined by function. Three quarters of  these are attributive or appositive. Attributives agree in case, number and gender; appositives agree in case. Most of the other modifiers are genitives with fixed case, like complements. The other 41% of dependent words are subject, vocative, adverbial modifiers or conjunctive. In spite of the fact that the majority of AC function is declensional and has fixed or derived cases, all the declensional ACfunctions use most of the cases liberally; case and AC function are not highly correlated.

SELECT p.acdfunc,r.dfunc,COUNT(*),ROUND(COUNT(*)/442.4,0) as pct FROM gnt a,report r,acfpair p,acdfunc f WHERE p.acdfunc=f.acdfunc AND a.report=r.report AND r.acfpair=p.acfpair AND a.periodcmpl=''P'' AND a.class>'' '' GROUP BY f.roword,p.acdfunc,r.dfunc INTO CURSOR acdfunc_distrib


B. Genitive and genitive-like functions
Genitive is the only case that is also actually a grammatical relation (plus possibly vocative). A glance at the Case Table at the top will show that adnominal genitive differs radically from the other four cases in having a vary low rate of verbal heads.
All 5 cases take about a third of their occurrences to agreement (attributive or appositive). And genitive, dative and accusative are also often OP. But only genitive has a sizable remaining percentage. That 30% of genitive cases is devoted to the genitive function.


In English and Greek genitive function may be expressed as an inflectional case or prepositionally with EK/of. However in English they are mostly prepositional while in Greek they are virtually all genitive case.

Latin has an ablative case somewhat different inflectionally from genitive, but Greek does not.
However some grammarians use an 8-case functional system instead of the 5-case inflectional system. Some of the genitives and prepositions like EK, APO, XWRIS and genitive PARA have semantic function marked ablative.
 

Genitive-like grammatical relations
	1.	genitive modifiers: substantival modifiers of substantival heads: genitive grammatical relations: grel=GEN (2646)
		1a. regular genitives (1583) 60% (10 reports)
		1b.	personal pronoun (1063) 40% (6 reports)
	2.	epexegetical genitive infinitives modified by TOU: substantival modifiers of substantival heads:  report=GENI/GEN2I grel=EPEX (8)
	3.	genitive modifiers: anarthrous partitive attributive prepositional modifier EK of substantival heads: report=''JGEN''	 (34)
	4. 	genitive objects: objects of prepositions (
		partitive anarthrous EK subject or DO of a verb (once APO and once PERI) with genitive object: report=SUBJ, class=P, art='' '' (4)
			(note that substantival prepositions are rearely anarthrous and anarthrous substantival prepositions in EK/APO are partitive)
		
Besides the real genitive (grel=GEN) there are three other four other genitive-like constructions
	1
	
C. Policy (general rule): each head has a maximum of one regular genitive (dependent) coordinate construction (grel=GEN).
SELECT hdptr FROM gnt WHERE grel=''GEN'' GROUP BY hdptr HAVING COUNT(distinct kaigrp)>1 OR CNT(*)>1 AND MAX(kaigrp)=0
SELECT a.periodcmpl,a.asynd,a.word,a.report,b.asynd,a.kaigrp,b.kaigrp,b.* FROM gnt a,gnt b WHERE a.report=''GEN'' AND a.grel=''GEN '' AND b.report=''POPR'' AND a.hdptr=b.hdptr AND a.hdptr>0 INTO CURSOR gen_popr

sqlnum=173 max_1_gen_popro_per_head    
sele a.gntnum from gnt a,gnt b,corresp c where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and (b.kaigrp=0 or b.kaigrp=b.gntnum) AND b.report=''GEN'' AND b.report<>''GENI '' and b.semfunc<>''PRICE'' group by a.gntnum having count(*)>1 into cursor (into1)
There is no special syntxsql constraint for this policy 
	because it falls under the general report.reqkaigrp=.t. enforced by sqlnum=774
	

Genitives (grammatical relation) are 6% of all GNT occurrences.
		acfpair 	%		possessive
	1	OP	99		2%		object of an adjective/adverb, hclass=B/J
	2	Zs	1843	37%	nonpossessive genitive
	2	Za 	3004	61%	genitive genitive (class=O)
				
	
There are 19 genitive reports. 3 have acfpair=OP, and 16 are substantival modifiers with acfpair (ac specific function)=Zs.
6 of these 16 have coordinated occurrences
SELECT reqkaigrp,kairep,acfpair,* FROM report where grel=''GEN''
SELECT cnt,reqkaigrp,kairep,acfpair,* FROM report where grel=''GEN''
', N' ', N'2 genitives on the same head', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (3, 11, N'AAAC     ', 4, N'      modifiers of a substantival                                                                   ', N'C', 3, NULL, N' ', N'modifiers of a substantival                                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (11, 12, N'AAACA    ', 5, N'        attributive or appositive                                                                   ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (12, 13, N'AAACAA   ', 6, N'          attrjust reason for attributive or appositive                                             ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (11, 14, N'AAACB    ', 5, N'        articular phrase modifiers                                                                  ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (2, 15, N'AAB      ', 3, N'    adjectival                                                                                      ', N'B', 2, NULL, N' ', N'adjectival                                                                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (15, 16, N'AABA     ', 4, N'      attributive                                                                                   ', N'A', 1, NULL, N' ', N'attributive                                                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (16, 17, N'AABAA    ', 5, N'        attributive modifiers of articular pronouns                                                 ', N'A', 1, NULL, N'S', N'attributive modifiers of articular pronouns                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (16, 18, N'AABAB    ', 5, N'        articular                                                                                   ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (15, 19, N'AABB     ', 4, N'      nouns, personal pronouns and conjunctions are never adjectival                                ', N'B', 2, NULL, N' ', N'nouns, personal pronouns and conjunctions are never adjectival                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (2, 20, N'AAC      ', 3, N'    adverbial                                                                                       ', N'C', 3, NULL, N' ', N'adverbial                                                                                           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (20, 21, N'AACA     ', 4, N'      nonverb adverbial: proximity to head verb (acfpair=BV): defaults to the nearest               ', N'A', 1, N'See syntxsql 1522,1523.
This constraint was created 26Dec14 and populated with all the exceptions, but only the first half of the of the trailing adverbials were actually checked then. The rest should be checked.
nonverb adverbial (acfpair=BV and lxclass<>V): proximity to head verb: hdptr defaults to the nearest left or righ verb   
Intervening verbs between the nonverbial adverbial and its head verb (mvptr) are nondefault exceptions
	coded with justtyp=1
The justreas_xref coding of these exceptions is a work in progress.	
23Jan19 there are 388 (5%) of these exceptions out of 8022 such adverbials
and 216 of the 388 remain uncoded
and the 172 that are coded have 28 different reasons in justreas.

a=head verb
c=nonverbal adverbial to a verb
b=intervening verb in same sentence
j=justreas_xref
jj=justreas
SELECT DISTINCT C.GNTNUM FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' ;
	INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' ;
	LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum ;
	LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 ;
	WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) ;
	OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3))  INTO CURSOR intervenverb
*388 adverbials with intervening verbs


SELECT j.* from justreas_xref j LEFT OUTER JOIN gnt c ON c.gntnum=j.gntnum AND c.acfpair=''BV'' AND c.lxclass<>''V'' ;
	left outer join gnt a on a.gntnum=c.hdptr and a.lxclass=''V'' ;
	LEFT OUTER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) ;
	OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) ;
	LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 ;
	WHERE ISNULL(b.gntnum) into cursor intervenverb

SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''BV''
*8022
', N'S', N'nonverbal adverbial skips intervening verb to find head', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (20, 22, N'AACB     ', 4, N'      adverbial reference (trinary) relations                                                       ', N'B', 2, N'Referencing is primarily for substantival and verbal words in the NT, but gnt.refadv extends referencing to some (pronominal-typs) adverbial lemmas or reports.
The adverbial reference source is generally different from the head and thus forms a kind of trinary relation (as does referencing in general often).
Trinary relations also occur in r2report with gnt.octhanptr>0.', N' ', N'adverbial reference (trinary) relations                                                             ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (22, 23, N'AACBA    ', 5, N'        licensing of gnt.refadv by report.refadvsw and lexeme.refadvsw                              ', N'A', 1, N'So r.refadvsw-l.refadvsw patterns 10,01,11,12,21 are required gnt.refadv>0, but patterns 22 are optional, and patterns 00,02,20 are required gnt.refadvsw=0.
These requirements for refadv are fully enforced by sqlnum=508 and 1077', N'S', N'licensing of gnt.refadv by report.refadvsw and lexeme.refadvsw                                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (22, 24, N'AACBB    ', 5, N'        proleptic and anaphoric adverbial referencing                                               ', N'B', 2, N'Normally adverbial referencing is anaphoric.
gnt.refadv points backward (anaphoric) except for OUTW (may be proleptic)', N'S', N'proleptic and anaphoric adverbial referencing                                                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 25, N'AB       ', 2, N'  syntax per class                                                                                  ', N'B', 2, NULL, N' ', N'syntax per class                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (25, 26, N'ABA      ', 3, N'    verb/VP                                                                                         ', N'A', 1, NULL, N' ', N'verb                                                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (26, 27, N'ABAA     ', 4, N'      verb parsing                                                                                  ', N'A', 1, NULL, N' ', N'parsing                                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (27, 28, N'ABAAA    ', 5, N'        voic                                                                                        ', N'A', 1, NULL, N' ', N'voic                                                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (28, 29, N'ABAAAA   ', 6, N'          true passive                                                                              ', N'A', 1, NULL, N' ', N'true passive                                                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (26, 30, N'ABAB     ', 4, N'      clause (finite or personal verb)                                                              ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (30, 31, N'ABABA    ', 5, N'        clause type                                                                                 ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (31, 32, N'ABABAA   ', 6, N'          main clause                                                                               ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (32, 33, N'ABABAAA  ', 7, N'            main clause type                                                                        ', N'A', 1, NULL, N' ', N'Main clauses (VP with class=f and no subordinator, relative or interrogative relative pronoun) are
1	declarative 78% (the default)
2	imperative 14% (mood=M or sometimes tense=F)
3	interrogative 9% (as indicated by an interrogative marker or a question mark (;)
(see codes under mclauftyp)
SELECT mclauftyp,COUNT(*),ROUND(COUNT(*)/41.23,0) as pct FROM gnt WHERE mclauftyp>'' '' AND periodcmpl=''P'' GROUP BY mclauftyp
SELECT mclauftyp,fragment,COUNT(*),ROUND(COUNT(*)/41.23,0) as pct FROM gnt WHERE mclauftyp>'' '' AND periodcmpl=''P'' GROUP BY mclauftyp,fragment
Fragments also have these three types.

Variants of interrogative clause are
4	rhetorical clause
5	exclamatory clause', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (33, 34, N'ABABAAAA ', 8, N'              declarative clause                                                                    ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (33, 35, N'ABABAAAB ', 8, N'              imperative clause                                                                     ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (33, 36, N'ABABAAAC ', 8, N'              interrogative clause                                                                  ', N'C', 3, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (31, 37, N'ABABAB   ', 6, N'          relative clause                                                                           ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (37, 38, N'ABABABA  ', 7, N'            relative clause rules                                                                   ', N'A', 1, N'*************study relative clauses (RC) and relative pronouns (RP)
A. RC and RP and rptr and the 5 RP lexemes (claustyp=RCLAU sqlnum=175 R3)
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum INTO CURSOR temp0
*641 coded relative clauses with RP (38 elliptical RC)
Every RC (with class=f and claustyp=RCLAU) has rptr pointing to its unique RP except one tack-on RC (sqlnum=1964,1965 R15). (many to one)
Every RP that functions as RP and is not demonstrativized has rptr pointing to its primary RC. (one to primary one)
The RC of the RP is always the mcptr of the RP unless mcptr is SCLAU (sqlnum=344, 1852 R8)
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.rptr AND a.claustyp=''R''
SELECT a.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.mcptr AND l.lemma=b.lemma AND l.prontyp$''RC'' AND b.periodcmpl=''P'' AND b.rptr>0
*576 coded relative prfonouns RP
SELECT distinct b.gntnum,b.distldep FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND b.distldep>'' ''INTO CURSOR temp0
*48 shared dependent RP
SELECT a.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.mcptr AND l.lemma=b.lemma AND l.prontyp$''RC'' AND b.periodcmpl=''P'' AND b.rptr=0
*45 demonstrativized RP
SELECT m.*,c.descr100 FROM mensigned m,codes c WHERE m.aox$''RO'' AND m.aox=c.code AND c.colnam=''AOX''
*45 there are two reasons for demonstrativized RP: period cutoff and OS MEN. (reasons identified in mensigned.dbf)
relative_correlative_pronouns_are_relat_or_demonst (sqlnum=165 R2)
sele lexeme
BROWSE LAST FOR prontyp$''RC''
There are 5 relative and correlative pronouns OIOS, OPOIOS, OS, OSOS, OSTIS with class=o

B. The differences between relative clauses and interrogative relative clauses and main interrogative clauses.
There are 27 interrogative lexemes, 15 intrinsic interrogatives and 12 contextual interrogatives. 
There are 335 completed main interrogative clauses (5% out of 6178) with main clause type mclauftyp=q,r,x (interrogative, exclamatory rhetorical).
Every main interrogative clause contains an intrinsic interrogative word and/or a question mark (;) or possibly the conditional interrogative EI.
There are 61 interrogative pronoun subordinate clauses with TIS (1%) that are similar to relative clauses (see vptyp in view.dbf)
There are 32 interrogative subordinator clauses. (0.5%) with an interrogative subordinator and no question mark that are similar to subordinator clauses.
These two kinds of interrogative subordinate clause are called interrogative relative clauses.
 SELECT l.interrogat,b.class,l.lemma,l.conjtyp,a.claustyp,MIN(a.grel),MAX(a.grel),COUNT(distinct a.grel),COUNT(*),MIN(a.mclauftyp),MAX(a.mclauftyp) FROM lexeme l,gnt a,gnt b WHERE a.gntnum=b.mcptr AND a.class=''f'' AND b.lemma=l.lemma AND b.periodcmpl=''P'' AND l.interrogat>'' '' AND b.interrog=''I'' GROUP BY l.interrogat,b.class,l.lemma,l.conjtyp,a.claustyp
Every 

The 9 intrinsic P interrogatives POQEN, POSAKIS, POTE, POU PWS, POTERON, POIOS, POSOS, POTAPOS  may be in either main or interrogative subordinator clauses (except POTERON is only a subordinator). OPOIS, OPOU, OPWS are not classified as interrogative syntactically in GC although they might be considered to be interrogative semantically. Note there are also 3 other noninterrogative particle P lexemes POTE, POU and PWS with a different lexeme accent.
The 4 intrinsic main interrogatives INTATI, OUKOUN, ARA, LAMA are always main conjunctions in main clauses. Note that there are also 2 other noninterrogative ARA lexemes with different accents.
Intrinsic interrogative TIS may be a main interrogative or in an interrogative pronoun subordinate clause.
Since the 9 intrinsic P interrogatives and TIS and EI may occur in main clauses or relative interrogative clauses, what syntactical clue differentiates the two types? All independent interrogative clauses (hdptr=0) are main. 
All dependent interrogative clauses (hdptr>0) are not main except for direct discourse or DD parenthetical.
Relative clauses differ from interrogative relative clause by their marker types. (sqlnum=1604, 2108 R19)
Also the majority of relative clauses are attributive while relative interroative clause are never attributive. The TIS relative clauses use rptr like the regular relative clause, but the interrogative subordinator clauses do not use rptr.
The 11 contextual interrogatives only occur in main clauses with question marks.
They are the 8 negatives OUDEPOTE, OUPW, MJPOTE, OUDE, MJ, MJTI, OU, OUCI plus 3 others conditional interrogatives WS, OTI, W.
WS and W only appear in exclamatory main clause.
EI is the most exceptional in being a contextual interrogative that may appear in main interrogative DD clauses or in interrogative subordinator (whether) clauses.
There are separate file systems for interrogative, discourse and markers.


C. RC function, definitie and indefinite
SELECT a.dfunc,COUNT(*),ROUND(COUNT(*)/6.42,0) as pct FROM gnt a,gnt b WHERE a.claustyp=''R''  AND a.rptr=b.gntnum GROUP BY a.dfunc
Relative clauses are 
1 attributive and definite 64%
2 substantival and indefinite 33% 
3 adverbial 3%
The antecedent of the RP of a definite attributive RC is the head of the RC. (sqlnum=658, 1323, 2099, R=1)
The RP of the indefinite substantival RC is usually indefinite. (sqlnum=177, 2100, 178, 445 R=1).
The number and gender of the definite RP are the same as those of the antecedent (sqlnum=197,198 R4)

SELECT acfpair,grel,COUNT(*) FROM gnt WHERE claustyp=''R'' GROUP BY acfpair,grel
SELECT acfpair,grel,report,COUNT(*) FROM gnt WHERE claustyp=''R'' GROUP BY acfpair,grel,report

RC serve in 21 grammatical relations (grel) and 34 reports.
sqlnum=1078 R22

D. Order and gaps
The RP is a marker and comes first or very early in the RC and precedes the clause verb. (sqlnum=231, 333, 360, 1892, 2101, R5) .
The preposition precedes the RP if the RP is OP, but the order is reverse if the preposition is improper. (sqlnum=243, R6
Attributive RP has head before the RC verb (sqlnum=661, R11)
Adjectival RC follows RC head
Only postpositive (DE) may intervene between the attributive RP (report=JORP) and its head (sqlnum=731, R12)
Normally a modifier RC is attributive if possible. However, if the RP gender is not equal to the antecedent gender, the RC is epexegetical.
(sqlnum=1319, R13)
If a word is concordant with the immediately following RP, it is its antecedent. (sqlnum=1322, R14)
A clause is a verb phrase (VP) including the finite verb and all of its subordinates down  the chain. 
All clauses, including relative claues, rarely have gaps.
It is a general rule that relative clauses are not gapped. Less than 2% of clauses are gapped. (sqlnum=455, R16)

E. Anaphoric and Proleptic RC
Normally  RP of the definite RC is anaphoric (refers back to a preceding referencing source) except JRIN (incorporation) (sqlnum=259, R7)
(All attributive and a few substantival and no adverbial RC are definite).


F. Attraction rules.
sqlnum=435, 732, 733, 1029, 1030, 1587, 1589, 1591, 2105, 2106 R9


G. Inner and Outer Prepositional Relative Clauses
It is often true that the same preposition is both inner and outer, e.g. MT 7: 1 EN w GAR KRIMATI KRINETE KRIQJSESQE.
All such dual prepositional relative clauses are coded as inner prepositional clauses to preserve the apparent close prepositinal OP relation.
see sqlnum=2115 comment
sqlnum=2110,2114, 2115 R20

H. Incorporation
The alleged incorporation reports are JRIN, JORP, APPIN, APPF
See term.dbf
sqlnum=259, 360, 658, 2109, 2111, 2114 R21
See report=APPIN,APPF comment



I. Correlations between RC and cnst constructions
sqlnum=628,629,627 R10

J. Person of the RC
sqlnum=1908,1909 R18

K. Completion (unimportant)
All relative clauses (claustyp=R) are in completed sentences (periodcmpl=P) (sqlnum=660, R17)
SELECT b.* FROM gnt b,lexeme l WHERE l.lemma=b.lemma AND l.prontyp$''RC''
*1684 relative pronouns
SELECT * FROM gnt WHERE class>'' '' AND gntnum<200000
*138164 words in original GNT
SELECT * FROM gnt WHERE class>'' '' AND gntnum<200000 AND periodcmpl=''P''
*44147 original words in completed sentences
SELECT * FROM gnt WHERE class>'' '' AND gntnum<200000 AND class=''f''
*19194 finite verbs in original GNT
SELECT * FROM gnt WHERE class>'' '' AND gntnum<200000 AND class=''f'' AND periodcmpl=''P''
*5449 finite verbs in original GNT in completed sentences
WAIT WINDOW 1684*576/(576+45)
*1562 estimated non-demonstrativized RP by extrapolation in GNT
WAIT WINDOW 1684*576/(576+45)*641/576
*1738 estimated relative clauses in GNT
WAIT WINDOW 641/17.38
*37% estimated % of RC completed.
', N' ', NULL, False);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (37, 39, N'ABABABB  ', 7, N'            tack-on relative clause                                                                 ', N'B', 2, N'20Jun19
A tack-on relative clause is a clause without subordinater that has no RP of its own (rptr=0) but has an indefinite pronoun like TI that acts like the RP.
The tack-on relative clause is coordinated with a real relative clause that does. It has justreas=68, justtyp=12
There is only on such construction, the OP in 2C12: 6
justreas=68 tackon construction replaces the former phras2=RCOOR which was removed.
see sqlnum=1964,1965
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (26, 40, N'ABAC     ', 4, N'      participles and grammatical relations                                                         ', N'C', 3, NULL, N' ', N'participles and grammatical relations                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 41, N'ABACA    ', 5, N'        which dependents go with periphrashic participles, infinitives or helping verbs             ', N'A', 1, N'see sqlnum=273,275. see codpolnum=51
The helping verb of the periphrastic participle may only take 
1. subject
2. conjunctive dependents
3. class=CIT (primarily negatives) and the adverbial KAI.

The helping verb of the periphrastic infinitive may only take
1. subject
2. conjunctives
3. class=AI
SELECT b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.gntnum in (sele hdptr FROM gnt WHERE report=''PERFN'') AND b.report<>''PERFN'' AND b.report<>''SUBJ'' AND b.dfunc<>''C'' AND NOT b.class$''AI'' AND b.grel<>''NEG''

The rest of the dependents of the helping-verb-periphrastic-pair must belong to the impersonal (content) verb.

17Oct18 This is a very severe restriction that causes modifiers right before the helping verb to go with the verbid causing unnatural gaps in the phrases that will cause negativity and disapproval in the users. Try to find some mitigation that will accommodate ordinary expectation and generally appear smoothe, not peculiar.

', N'S', N'which dependents go with periphrashic participles, infinitives or helping verbs                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 42, N'ABACB    ', 5, N'        dfunc/report for anarthrous nominative participles of a verb                                ', N'B', 2, N'Nominative (case=N) Anarthrous (artp=blank) Participles (class=p) of a verb (hfunc=V) default to circumstantial (dfunc=B) if nonlink, and periphrastic (dfunc=J) if link.

SELECT b.dfunc,b.acfpair,b.grel,b.report,a.class,a.vt,count(*),round(count(*)/8.79,0) as pct FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.hfunc=''V'' AND b.class=''p'' AND b.artp='' '' AND b.case=''N'' GROUP BY b.dfunc,b.acfpair,b.grel,b.report,a.class,a.vt
SELECT b.dfunc,b.acfpair,b.grel,b.report,a.class,l.linkv,count(*),round(count(*)/8.79,0) as pct FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma and a.lexart=l.lexart and a.gntnum=b.hdptr AND b.class=''p'' AND b.artp='' '' AND b.case=''N'' GROUP BY b.dfunc,b.acfpair,b.grel,b.report,a.class,l.linkv
(note that art, not merely artp, should be considered)

These participles are exceptionally subjects (acdfunc=S;dfunc=S) if the verb has no other explicit subject and they introduce a new subject (3% but actually probably only 1%)
(Normally these are plural, and if singular they are normally substantivized by another attributive)

Otherwise such participles (whose gender and number agree with the subject) are periphrastic PERIF (12%, acdfunc=R;dfunc=J) for link dependents (a.vt=e/v) and circumstantial (73%,acdfunc=B) for nonlink dependents.
Participles of link verbs are circumstantial CIRE (5%) instead of periphrastic if they have other predicate dependents besides conjunction, negative, interjection and vocative. (The 12% PERIF is for no other predicate).
Exceptionally such participles are predicate adjecteve PN (2%,acdfunc=R;dfunc=J but not PERIF) if they are coordinated (kaigrp>0) with other PN that are not participial.
', N'S', N'dfunc/report for anarthrous nominative participles of a verb                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 43, N'ABACC    ', 5, N'        oblique participle with articular accordance(=octhanptr) head is OJP if accus               ', N'C', 3, N'SELECT b.case,b.voic,a.art,b.acfpair,b.grel,b.report from gnt a,gnt b WHERE b.class=''p'' AND a.gntnum=b.octhanptr;
	union SELECT b.case,b.voic,a.art,b.acfpair,b.grel,b.report from gnt a,gnt b WHERE b.class=''p'' AND a.gntnum=b.hdptr;
	INTO CURSOR temp1
', N'S', N'oblique participle with articular accordance(=octhanptr) head is OJP if accus                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 44, N'ABACD    ', 5, N'        decision tree for anarthrous adjectival/adverbial nominative participles with fi            ', N'D', 4, N'
Putting Participles in Perspective (GNT count=6695)

5% of GNT words are participles, the only class widely distributed among the three functions.
All adjectival and adverbial reports are exclusively participial or not.

Participles					nom	gen	dat		accus 
	substantival 	24%	15%					5%
	adjectival		34%	14%					12%
	adverbial		39%	33%					1%
							62%	12%	7%		18%			

Participles with a finite verb head by function and case
	substantival 	17%	12%
	adjectival		10%	6%*
	adverbial		36%	32%*
							50%	4%		3%		7%

Therefore, this decision tree focuses on the 904 nominative adjectival and circumstantial coded participles 
	(38% of the coded partciples),
	which are all anarthrous and which includes the important circumstantial and periphrastic participles.
SELECT acfpair,grel,COUNT(*) FROM gnt WHERE class=''p'' AND periodcmpl=''P'' ;
	AND case=''N'' AND NOT art$''A2a3'' AND dfunc<>''S'' GROUP BY acfpair,grel
*975
All nominative adjectival and adverbial participles of finite verbs are samesubj except 
	1 adjectival object complements OCJP
	2 dangling participles CIRD
	3 signular circumstantial pardiciple to plural verb with tack-on subject CIRPT	


Given: adjectival or adverbial nominative participle dependent of a finite verb
	(conclusion: participle is predicate complement if adjectival because finite verbs do not permit attributives except the article)
	Question: what determines whether the participle is adverbial modifier or a predicate complment?
	

Decision Tree for nominative adverbial and substantival participles of finite verbs (class-class=f-p)  (count=767, 137 respectively)
acfpair=BV-RV depending on report.slinkv-svoic (see sqlnum=346)
SELECT acfpair,count(*) FROM gnt WHERE class=''p'' AND artp='' '' AND case=''N'' AND hclass=''f'' GROUP BY acfpair

These reports are determined/constrained  by licensing of report.dfunc,rcase and reportcc.class/classh and a separate sqlnum would be redundant.

There are 12 reports for nominative participles with finite heads and acfpair=BV/RV.
The general policy is that anarthrous nominative participles as dependents of finite verbs as a default are coded as circumstantial (CIR) or if the head verb is link they are coded as periphrastic (PERIF) if the finite verb has no predicate of its own or circumstantial otherwise (CIRE).
Most anarthrous nominative participles, if they are not subjects, fall into one of these three groups. (There are  three other tiny variations CIREP,CIRD,CIRPT).
Adjectival predicate complements other than PERIF are avoided and are exceptional.
There are five exceptional nominative adjectival participles with acfpair=RV (PCJE, PARTC, PNJCP, CALLP, PNJVP).
Their conditions are listed in the tree below.

SELECT b.acfpair,b.grel,l.linkv,b.report,count(*),MIN(b.gntnum) FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.class=''f'' AND b.class=''p'' AND b.dfunc<>''S''  AND b.case=''N'' AND b.caseder=''N'' AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY b.acfpair,l.linkv,b.grel,b.report INTO CURSOR fp
acfpair=BV and linkv/slinkv=e
	CIR-CIRE	52 (not aorist)
	CIR-CIREP 1 (sgl with pl verb)
	CIR-FINAO 4	(aorist with elliptical head)
acfpair=BV and linkv/slinkv=n
	CIR-CIR 618
	CIR-CIRD 1 (dangling)
	CIR-CIRPT 3 (sgl with pl verb)
acfpair=RV and linkv/slinkv=e
	PCJE-PERIF 110		(present and perfect tense only)
	PCJE-PNJP 5 			sqlnum=1338. (conjunct of adj)
acfpair=RV and linkv/slinkv=n	
	PCJ-PARTC svoic=n 7	lxrepdtrm.lxdtrmtyp-repset=14-PARTC and not conjunct with acfpair=RV
	PCJ-PNJCP svoic=n 8	sqlnum=1340/1342. has conjunct with acfpair=RV
	PCJ-CALLP svoic=p 1	lxrepdtrm.lxdtrmtyp-repset=16-CALL
	PCJ-PNJVP Pass 3	sqlnum-1339. lxrepdtrm.lxdtrmtyp-repset<>16-CALL.

Note that this tree is merely descriptive, not proscriptive, given the report licensing by dfunc,class,classh,rcase.
A sqlnum constraint would merely be redundant.
These 12 reports are the only such reports for adverbial/adjectival participles with finite heads, and all are anarthrous.
	(attributive participles cannot modify finite verbs).
Consequently, note that anarthrous (report.artic/articp) is a condition/requirement for these reports
	(i.e. there are no nominative adverbial/adjectival participles of a finite verb that are articular)
SELECT r.* from report r,reportcc c WHERE r.report=c.report AND hclass=''f'' AND class=''p'' AND r.dfunc<>''S'' AND r.rcase=''N''
And the linkv is automatically required by report.slinkv.', N'N', N'decision tree for anarthrous adjectival/adverbial nominative participles with finite head           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 45, N'ABACE    ', 5, N'        nominative anarthrous participles with adjectival conjunct are adjectival PN                ', N'E', 5, N'See 2.2.9 of codpolnum=17 for decision tree of the 12 reports for (anarthrous) adjectival/adverbial nominative participles with finite head.
In particular, when predicate participles and adjectives are coordinated, they are all made adjectival in accordance with the coordination requirement that all conjuncts have the same function.
This coordinated condition is an exception to the general policy that anarthrous nominative participles are circumstantial.
The use of nominative adverbial adjectives is completely avoided except for the two fossilized technical lexemes EGGUS/EUQUS, even though nominative participles are of the "adjective category" and are normally coded as circumstantial (adverbial).  There are limits to the similarities between participles and adjectives (besides the fact that adjects do not have verbal head component function). For exaple substantival adjectives often take genitives, but substantival participles virtually never take genitive except for the fossilized ARCWN and UPARCONTA.


', N'S', N'nominative anarthrous participles with adjectival conjunct are adjectival PN                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 46, N'ABACF    ', 5, N'        nominative anarthrous participles default to circumstantial rather than attribut            ', N'F', 6, N'The coding policy for anarthrous nominative participles (in the predicate position) is to code them as circumstantial (CIR/CIRE), not attributive (JPA)
	unless they do not agree with the subject (excode=J)
', N'S', N'nominative anarthrous participles default to circumstantial rather than attributive report=JPA      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 47, N'ABACG    ', 5, N'        adverbial and adjectival reports don''t mix participles and other classes                    ', N'G', 7, N'
Which adjectival or substantival report must or may not be the grammatical relation of a participle.
POLICY for adjectival and adverbial REPORTS (constraint on report.dbf and the class the reports license in reportcc.class based on report.acdfunc=J/B)
Adjectival and adverbial reports either exclude participles or allow only participles. 
Such reports are completely segregated into participial or non-participial.
Participles do not take conjunctive reports, and substantival reports often contain both participles and non-participles.
Sqlnum=1100

There are 36 adverbial or adjectival reports for participles
SELECT * FROM report WHERE dfunc$''BJ'' AND report in (SELECT report FROM gnt WHERE class=''p'') AND solrclass=''p''

*45% of substantival reports have specific class, but 75% of the other specific grammatical relations have specific class.
', N'S', N'adverbial and adjectival reports don''t mix participles and other classes                            ', True);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 48, N'ABACH    ', 5, N'        adverbial and adjectival reports don''t mix clause and nonclause                             ', N'H', 8, NULL, N'S', N'adverbial and adjectival reports don''t mix clause and nonclause                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 49, N'ABACI    ', 5, N'        adverbial and adjectival reports don''t mix infinitive and other class                       ', N'I', 9, NULL, N'S', N'adverbial and adjectival reports don''t mix infinitive and other class                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 50, N'ABACJ    ', 5, N'        participial dependents                                                                      ', N'J', 10, NULL, N' ', N'participial dependents                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (50, 51, N'ABACJA   ', 6, N'          participles take limited number of attributives                                           ', N'A', 1, N'article
relative clause
quantitative pronoun or adjective (lexeme.pronadj=q/n)
attributive of the class=o/p/P
	Note that the permission for PP to be attributive modifier of any participle is exceptional,
	justified by the exceptional report=JPRPY
	which is determined semantically
	where the PP MUST semantically refer to the participle as a substantive, not as a verb.
	Likewise the participial attributive is exceptional, only occurring twice, with exceptional report=J2PPP.
	The pronominal attributive must be TIS or a predicate position pronoun (lexeme.predpos=P/B):
	sele b.word,b.lemma,b.class,b.report,b.semfunc,l.pronadj,l.predpos,a.* from gnt a, gnt b,lexeme l where b.lemma=l.lemma AND b.lexart=l.lexart AND a.gntnum=b.hdptr AND a.class=''p'' AND b.acfpair=''Js'' AND b.class<>''A'' AND b.claustyp<>''R'' AND NOT l.pronadj$''qn'' AND NOT b.class$''Pp'' AND b.report<>''J2PAR'' and b.just<>''M'' into cursor temp1
second position attributive J2PAR
the exceptional adjective in violation of the attributive-appositive scale justified by gnt.just=M
', N'S', N'participles take limited number of attributives                                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 52, N'ABACK    ', 5, N'        circumstantial participle                                                                   ', N'K', 11, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (52, 53, N'ABACKA   ', 6, N'          participial subject                                                                       ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (40, 54, N'ABACL    ', 5, N'        anarthrous participle with substantival modifier (gen/app) other than ARCWN                 ', N'L', 12, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (26, 55, N'ABAD     ', 4, N'      verb type (verbtype)                                                                          ', N'D', 4, N'Each GNT verb has a unique verb type (lexemev.verbtype) that licenses the types of objects (acfpair=OV) or predicate complements (acfpair=PV/RV) it may take. The 1854 GNT verbs are grouped into 14 verbtypes.
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (26, 56, N'ABAE     ', 4, N'      bitransitive                                                                                  ', N'E', 5, N'A. Definition of Bitransitive constructions
Bitransitive verb constructions have 2 uncoordinated transitive objects (with 2 different reports) (Def 1).
(One of the 2 objects may be coordinated within itself with the same report, or even both sets for DD-ID.)

B. Definition of Transitive Objects
There are 25 trasitive object reports in the 6 transitive object grel=DD, ID, DO, GO, DATOB, NC with over 5000 coded constructions (Def 2).
Transitive objects are licensed by verbs by verbtype, disclem, hlemrepsem etc and are most diagnostic of VP and are central to syntax.
SELECT * FROM report WHERE acfpair=''OV'' AND grel<>''IO''
Verbs may not take more than two distinct transitive object reports, whether coordinated or asyndeton (bitransitive).(Rul 1)
	(Verbs may take up to 9 distinct transitive objects.)
Constructions reated to bitransitive: object complement, coordination, accusative of general reference.
Verbal objects (acfpair=OV) are either transitive or indirect objects (grel=IO) (Classif 1)

C. Non-bitransitive mixed transitive objects. (coordination of two different transitive object reports) (Def 3)
Objects of the verbs with the same report must be coordinated except for DD (Rul 2).
SELECT hdptr,report FROM gnt WHERE acfpair=''OV'' AND grel<>''DD'' GROUP BY hdptr,report HAVING COUNT(*)>1 AND MIN(kaigrp)=0 OR COUNT(distinct kaigrp)>1
*0

Although coordination of transitive objects with the same report is very common, coordination of two distinct transitive object reports is rare, and asyndeton transitive objects do not occur other than DD and bitransitive.(Rul 3)

There are 9 coordinate constructions (kaigrp) with mixed transitive object reports, including report= DO 
	(but not DO1, DO2, which may not be coordinated), licensed by report.kairep=DO (Licens 1).
The difference is that the coordinated transitive objects act as one object but the asyndeton bitranstives act as two objects.
Report.kairep=DO is for coordinating DO, DD, ID, IDR,NOBJI,NOBJA, NCS with eachother, rarely. (Licens 1)
These are NOT bitransitive because bitransitive are uncoordinated. (see Def 1)
Report=DO is never bitransitive even though it is 2/3 of transitive objects. (Policy 1)
If DO occurs uncoordinated with some other transitive object report, and it is not aligned (DOSUN,DOAID,DOSID),
	and not discourse or infinitival, then it is changed to DO1. (Policy 1)
SELECT a.report,b.report,r.kairep,COUNT(*),COUNT(distinct a.kaigrp),MIN(a.kaigrp),MAX(a.kaigrp) FROM gnt a,gnt b,report r WHERE a.hdptr>0 AND a.kaigrp>0 AND a.acfpair=''OV'' AND a.grel<>''IO'';
	AND a.kaigrp=b.kaigrp AND b.acfpair=''OV'' AND a.report<b.report AND a.report=r.report GROUP BY a.report,b.report,r.kairep INTO CURSOR verbobj_mixreport_kaigrp
*7
Although bitransitive verbs may also take coordinated objects, those coordinations are always same-report. (Policy 2)
No bitransitive verb may take a coordination of two different transitive object reports. (Policy 2)

The 7 coordinated transitive object pairs are all different from the 13 bitransitive pairs except for DD-ID and ID-IDR.
DD-ID is coordinated by the author with KAI, or left uncoordinated as a bitransitive pair because DD does not require coordination.
(Classif 2)

Transitive Objects of verbs with the same grel must be coordinated except for grel=DD (Policy 3)
	and the pairs DO1 and DO2 or ID and IDR
SELECT hdptr,grel,MIN(report),MAX(report) FROM gnt WHERE acfpair=''OV'' AND grel<>''DD'' AND grel<>''IO'' GROUP BY hdptr,grel HAVING COUNT(*)>1 AND MIN(kaigrp)=0 OR COUNT(distinct kaigrp)>1

B. Bitransitive constructions
There are 81 bitransitive verb occurrences/constructions. Less than 2% of verbs with transitive objects are bitransitive.
Bitrans_reports.dbf licenses the 13 licensed pairs of the 11 uncoordinated transitive objects (reports). (Classif 3)
No head has more than 2 distinct bitransitive reports. (see Rul 2)
There are two kinds of bitransitive objects: declensional (class=pNOoJA) and nondeclensional (class=fn). (Def 4)
Declensional: DATOB,DO1,DO2,DOAID,DOSID,DOSUN (in grel=DO); nondeclensional DD,ID,IDN,IDR,NCT
Other than the double-declensional bitransitive pair DO1-DO2 (Def 5), the other 12 bitransitive pairs have a discourse or infinitival sibling with nondeclensional class=fn. (Classif 4)
The double declensional bitransitive constructions DO1-DO2 are considered classical or paradigmatic or typical, although only 11 out of 81, because the objects and head verbs are so precisely defined.

There are 34 bitransitive lexemes that license general bitransitive. (Licens 2)
None of the 34 bitransitive lexemes is licensed by hlemrepsem to take object complements (OC). (Licens 3)
So these two constructions with two uncoordinated accusative complements are cleanly differentiated by having two nonoverlapping sets of licensing head verbs.

SELECT disclem,* FROM lexemev where bitranslem
There are 6 double-declensional bitransitive lexemes for DO1-DO2 (11 DO1-DO2 pairs) with hlemrepsem=DO1 (Licens 4 almost):
SELECT a.lemma,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''DO2'' GROUP BY a.lemma
The other 100 constructions have a nondeclensional object, either discourse or infinitival. (Classif 4)

Every DO2 is paired with DO1. The order is not fixed. (Rul 4 see Def 5)
There are 11 DO2 (each with 1 DO1 sibling). DO 1 is personal (lexeme.ppt) but DO2 is impersonal, equivalent to an accusative of general reference, except that the bitransitive verb may take either object without the other. So consistency requires us to call them both objects and not use the term "accusative of general reference" here to eliminate the category of bitransitive.
There are 32 DO1, and the other 21 are paired with discourse.

All DO1 head verbs are the 6 dual declensional DO2 verbs except PARAKALEW. (Licens 4)
SELECT a.report,a.class,COUNT(*) FROM gnt a,gnt b WHERE a.acfpair=''OV'' AND a.hdptr=b.hdptr AND b.acfpair=''OV'' AND a.grel<>''IO'' AND a.report<>b.report AND b.grel<>''IO'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) GROUP BY a.report,a.class.
SELECT a.hdptr,min(a.gntnum) as gntnum FROM gnt a, gnt b WHERE a.acfpair=''OV'' AND a.grel<>"IO" AND a.hdptr>0 AND a.hdptr=b.hdptr AND b.acfpair=''OV'' AND a.report<>b.report AND b.grel<>''IO'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) group by a.hdptr


SELECT a.hdptr,a.report,b.report,min(a.gntnum) as gntnum, MIN(b.gntnum) as gntnum2 FROM gnt a, gnt b WHERE a.acfpair=''OV'' AND a.grel<>"IO" AND a.hdptr>0 AND a.hdptr=b.hdptr AND b.acfpair=''OV'' AND a.report>b.report AND b.grel<>''IO'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) group by a.hdptr,a.report,b.report INTO CURSOR temp1
SELECT a.*,b.senrn,b.class,c.senrn as senrn2,c.class as class2 FROM temp1 a,gnt b,gnt c WHERE a.gntnum=b.gntnum AND a.gntnum2=c.gntnum INTO CURSOR temp2
SELECT hdptr,report_a,report_b,IIF(senrn<senrn2,class+class2,class2+class) as cc FROM temp2 INTO CURSOR temp3
SELECT cc,COUNT(*) FROM temp3 GROUP BY cc
The discourse or infinitival object almost always follows the declensional DO
but DO2 precedes the DO1 5 out of 11 times.', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (25, 57, N'ABB      ', 3, N'    PP                                                                                              ', N'B', 2, NULL, N' ', N'PP                                                                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (57, 58, N'ABBA     ', 4, N'      make PP adverbial, not substantival/adjectival, if possible                                   ', N'A', 1, N'Although the adverbial anarthrous functions are 50 to 1 over substantival, there are stil 75 of the substantival ones and they are still too numerous to identify all the exceptions
', N'N', N'make PP adverbial, not substantival/adjectival, if possible                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (58, 59, N'ABBAA    ', 5, N'        prepositional phrase (PP) defaults to adverbial of verb rather than attributive             ', N'A', 1, N'SELECT a.dfunc,a.grel,a.report,COUNT(*),ROUND(COUNT(*)/40.09,0) as pct,g.descr,r.descr,h.art FROM gnt a,grel g,report r,gnt h ;
	WHERE a.report=r.report AND a.grel=g.grel AND a.class$''PM'' AND h.gntnum=a.hdptr and a.gntnum in ;
	(SELECT hdptr FROM gnt WHERE acfpair=''OP'') AND a.dfunc$''BJ'' GROUP BY a.dfunc,a.grel,a.report,g.descr,r.descr,h.art;
	INTO CURSOR adv_adttrib_PP
SELECT b.grel,b.report,COUNT(*),a.art,a.artp,MIN(b.gntnum),MAX(b.gntnum),b.periodcmpl,g.descr,r.descr FROM gnt b,gnt a,report r,grel g ;
	WHERE a.gntnum=b.hdptr AND b.acfpair=''Js'' AND b.grel=''J'' AND b.report=r.report AND b.grel=g.grel;
	GROUP BY r.roword3,b.grel,b.report,a.art,a.artp,b.periodcmpl,g.descr,r.descr INTO CURSOR reportartartp
', N' ', N'prepositional phrase (PP) defaults to adverbial of verb rather than attributive ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (58, 60, N'ABBAB    ', 5, N'        PP other than 1st, 2nd, 3rd position attrib should be adverbial, not attributive            ', N'B', 2, N'PP other than 1st, 2nd, 3rd position attrib should be adverbial, not attributive
see justtyp=6', N' ', N'PP other than 1st, 2nd, 3rd position attrib should be adverbial, not attributive', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (58, 61, N'ABBAC    ', 5, N'        prepositional dependent of noun/personal pronoun is not adverbial                           ', N'C', 3, NULL, N' ', N'prepositional dependent of noun/personal pronoun is not adverbial               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (57, 62, N'ABBB     ', 4, N'      avoid anarthrous substantival PP strenuously except DD fragments                              ', N'B', 2, NULL, N'S', N'avoid anarthrous substantival PP strenuously except DD fragments                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (57, 63, N'ABBC     ', 4, N'      anarthrous PP with (head class=NoO or head class=J and hfunc=s)  should be adjec              ', N'C', 3, N'Policy PP with (head class=NoO or head class=J and head component function=s)  should generally be adjectival, not substantival, and never adverbial.
At first glance, this policy to make the PP modifying a substantival adjectival seems to contradict the policy to make PP adverbial when possible, but it does not. That policy is generally carried out by subordinating the PP to a verb rather than a substantive. That other policy especially applies to participles. However, if the PP must be subordinated to a verbal noun or other declensional other than the participle, then, even if the PP would be adverbial if the verbal noun were a verb, make the PP adjectival (attributive) anyway because the modifier of the nonparticipial declensional used substantivally should normally be attributive.

The normal attributive PP reports for this context are GENPA,GENPR,J1,J2,J2OP,JPREP,JPRPA.
The excptions to the general rule are the substantivized PP with report=APPIO,GENO,GENP,NPEND.
All of these exceptions are distinctly not attributive.


SELECT acfpair,report,count(*),MIN(gntnum),periodcmpl FROM gnt  WHERE hfunc=''s'' AND class=''P'' GROUP BY acfpair,report,periodcmpl

Clearly, this policy is primarily for nouns.
The exceptions like GENO/GENP are unmistakably differentiated from the normal adjectival PP because the PP is articular and cannot possibly be attributive because its article is genitive and does not agree with the case of its head, which is not genitive.

The rare exceptions in the other direction, JPRPY, where participle takes an attributive preposition, are also only accepted when definitely unavoidable.

', N'S', N'anarthrous PP with (head class=NoO or head class=J and hfunc=s)  should be adjectival               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (25, 64, N'ABC      ', 3, N'    pronouns                                                                                        ', N'C', 3, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (64, 65, N'ABCA     ', 4, N'      personal pronouns                                                                             ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (65, 66, N'ABCAA    ', 5, N'        syntactically reflexive pronouns (and reciprocals)                                          ', N'A', 1, N'Lexically reflexive pronouns (lexeme.prontyp=X) are EMAUTOU, SEAUTOU, EAUTOU with class=O (personal pronouns).

Syntactically reflexive pronoun occurrences are certain occurrences of the reflexive pronouns, or the reciprocal pronoun ALLJLWN (prontyp=L) or of the personal pronoun AUTOU (prontyp=P). They are all personal pronouns by class (class=O) and cannot be nominative, articular or adjectival.

2Apr19 gnt.REFLEX=R means that this instance of AUTOU or EMAUTOU is syntactically reflexive, and all instances of SEAUTOU, EAUTOU, ALLJLWN are reflexive, which means that it has the same osrcptr and numb as its matrix verb.
It is autopopulated by syntxsql1.prg.


', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (25, 67, N'ABD      ', 3, N'    conjunction                                                                                     ', N'D', 4, NULL, N' ', N'conjunction                                                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (67, 68, N'ABDA     ', 4, N'      coordination (coordinate construction)                                                        ', N'A', 1, N'A coordinate construction is a set of siblings (same hdptr), called conjuncts, that have the same general function (report.kairep) and are identified by gnt.kaigrp (gnt.kaigrp of all the conjuncts are the gntnum of the first conjuncts), along with the cumulative and both conjunctions (all grel=K/BOTH) which also have the same gnt.kaigrp as the conjuncts, but whose head is the conjunct and whose dfunc=C. In a broader sense, the coordinate construction contains all the structures of a kaigrp. 

A particular coordinate construction (kaigrp) may include all of the dependents of a head or just a subset of more than one conjunct. 18.5% of all GNT words are in coordinate constructions. The coded quarter of completed sentences (9Feb19) contain 2200 coordinate constructions. Coordinate constructions are the most important construction in  GNT GC beyond the simple grammatical relations. 

They indicate what the Greek speakers considered words of the same or similar grammatical relations (kairep). The conjuncts always all have a single specific AC function (acdfunc) except that predicate complement adjectives may be coordinated with predicate complement substantivals, in accordance with the original Thrax nomen class.


SELECT * FROM gnt WHERE periodcmpl=''P'' AND class>'' ''
*44245
SELECT * FROM gnt WHERE periodcmpl=''P'' AND class>'' '' AND kaigrp>0
*8176
WAIT WINDOW 817600/44245
SELECT distinct kaigrp FROM gnt WHERE kaigrp>0 AND periodcmpl=''P''

', N' ', N'coordination (coordinate construction)                                                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (68, 69, N'ABDAA    ', 5, N'        coordinate constructions (mixed reports: kairep)                                            ', N'A', 1, NULL, N' ', N'It is possible to mix several specific grammatic relations in the same coordinate construction,
	but they all need the same report.kairep; that is the limit that licenses report mixing.
	', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (68, 70, N'ABDAB    ', 5, N'        constraints based on coordinate construction kaigrp                                         ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (68, 71, N'ABDAC    ', 5, N'        grammatical relations requiring coordinations (subj, DO, IO, GEN), not PN                   ', N'C', 3, N'The general rule for required coordination is that most substantivals (dfunc=S) and adjectival predicate complements (acfpair=R) must be coordinated within report.kairep if they are siblings.
5 Nov 18 this is a very loose rule because there are 15 exceptions
	SELECT * FROM report WHERE dfunc=''S'' AND kairep>'' '' AND EMPTY(reqkairep)
I loosened it up on purpose so as not to clutter the coordinate constructions with unnecessary asyndeton.
See codpolnum=10 for the three rules of report.kairep/reqkaigrp.


today 17Jun2011 I decided to tereminate the years-long policy that multiple predicate nominatives must be coordinated (as subjects, DO, IO, genitives must be coordinated) into a kaigrp. This policy change is the alternative to the proposed policy change of permitting mixed PNJ/PNS substantivals and adjectivals. Instead of imposing my theory of a coordinated PN on Greek, I let the lack of a prime coordinate feature (same dfunc of the conjuncts, not mixed substantival/adjectival) be distribution evidence that the coordination requirement is lacking for this family of grammatical relations. It is a good resolution.

(25Sep11, apparently the PN release from the coordination requirement was not fully implemented)
see syntxsql=774 for codes of each type of report requiring coordination if siblings (decode for reqkaigrp is in CODES)
SELECT DISTINCT a.reqkaigrp,b.descr as reporttyp,a.report FROM report a, CODES b  WHERE a.reqkaigrp>'' '' AND b.colnam=''REQKAIGRP'' AND b.code=a.reqkaigrp

*what are the grammatical relations that require coordination??
SELECT fpair,report,count(*) FROM gnt WHERE dfunc$''SJ'' AND kaigrp>0 GROUP BY fpair,report INTO CURSOR report_coord

SELECT a.hdptr,r.fpair,r.greport,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.dfunc$''SJ'' AND a.hdptr>0 AND a.kaigrp=0 GROUP BY r.fpair,r.greport,a.hdptr HAVING count(*)>1 INTO CURSOR uncoord_hdptr
SELECT fpair,greport,count(*),MIN(hdptr),MAX(hdptr) FROM uncoord_hdptr GROUP BY fpair,greport INTO CURSOR report_uncoord
*the results are quite surprising and disconcerting.
BROWSE last
*DO 48,49,637; J1 69; subj 139; IO 169,638; PN 187,188, 640?; bcadv? 254; voc 639; op 641;
*OC? PA? PERIF? J2? discours?

try again
SELECT r.fpair,r.kairep,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.dfunc$''SJ'' AND a.kaigrp>0 GROUP BY r.fpair,r.kairep INTO CURSOR report_coord
SELECT a.hdptr,r.fpair,r.kairep,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.dfunc$''SJ'' AND a.hdptr>0 AND a.kaigrp=0 GROUP BY r.fpair,r.kairep,a.hdptr HAVING count(*)>1 INTO CURSOR uncoord_hdptr
SELECT fpair,kairep,count(*),MIN(hdptr),MAX(hdptr) FROM uncoord_hdptr GROUP BY fpair,kairep INTO CURSOR report_uncoord
', N'S', N'grammatical relations requiring coordinations (subj, DO, IO, GEN), not PN                           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (68, 72, N'ABDAD    ', 5, N'        coordination of mixed reports                                                               ', N'D', 4, NULL, N' ', N'coordination of mixed reports                                                                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (72, 73, N'ABDADA   ', 6, N'          dependents with mixed acfpairs not coordinated excpt predicate complement and OC          ', N'A', 1, N'Normally members of a coordinate construction (having the same gnt.kaigrp>0 and gnt.hdptr but dfunc<>C), called coordinates or coordinate construction siblings, have the same dfunc. This rule applies not only to the four dfunc but to all 23 acfpair (except the RV-PV combo).
The exception is that predicate complements and object complements may mix substantival and adjectival members as seen in actual Greek usage.

kaigrp (coordination) is coded automatically if there are Greek coordinating conjunctions like KAI that coordinate two dependents of the same head, both with the same report.kairep.
(Otherwise the conjunction is taken as a coordinating adverb).

This shows that only grel=PC (predicate complement) and grel=OC (object) tolerate mixed dfunc=S/J, as reflected in actual Greek practice, not in theory.
The practice is explained by the fact that Greeks did not recognized nouns and adjectives as classes as moderns do, but put both together in the nomen class.
The dfunc of predicate complements and object complements is somewhat artificial, but carried out in GNTGC
	since there are actual syntactical differences between nouns and adjectives in KOINE in many ways, even though Thrax did not acknowledge them as different classes.
	
This shows that coordination accually occurs (rarely) between substantival and adjectival OC and PC in Greek as witnessed by the conjunctions.
	contrary to the normal Greek practice of only coordinating coordinates with the same dependent function.
In a separate policy, the majority of the substantival reports with kairep must be coordinated with kaigrp if they have the same parent, even if they are asyndeton.

SELECT DISTINCT kairep,dfunc,grel FROM report WHERE kairep in (SELECT kairep FROM report WHERE kairep>'' '' GROUP BY kairep HAVING count(distinct grel)>1)



SELECT kairep,grel,* from report WHERE kairep in (SELECT kairep FROM report WHERE NOT EMPTY(kairep) GROUP BY kairep HAVING count(distinct dfunc)>1) ORDER BY kairep

SELECT r.kairep,g.kaigrp,MIN(g.dfunc+g.report),MAX(g.dfunc+g.report) FROM report r,gnt g WHERE r.report=g.report AND NOT g.dfunc$''C '' AND g.kaigrp>0 GROUP BY r.kairep,g.kaigrp HAVING count(distinct g.dfunc)>1


This shows that 
SELECT kaigrp,hdptr,count(*),MIN(dfunc+grel),MAX(dfunc+grel) FROM gnt WHERE kaigrp>0 GROUP BY kaigrp,hdptr HAVING count(distinct dfunc)>1 INTO CURSOR kaigrp_with_mixed_dfunc
SELECT dfunc,* from gnt WHERE kaigrp in (sele kaigrp FROM kaigrp_with_mixed_dfunc) ORDER BY rn
', N'S', N'mixed dependent functions not coordinated excpt predicate complement and OC                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (72, 74, N'ABDADB   ', 6, N'          coordinates must belong to the same coordination licensing type (report.kairep)           ', N'B', 2, N'*the constraint/policy is that each member of every coordinate construction (gntnum.kaigrp) must belong to the same coordinate construction type (report.kairep)
This is operationally what is meant by the assertion that coordination may only occur among siblings of the same coordinate type.

There are 162 reports (of the 246) that belong to the 101 coordinate constructions types. (The other reports are never coordinated)
There are 2341 coordinate constructions in GNT, all in one of the 102 coordinate construction types.
	81 of the coordinate constructions only have one report. However only 399 of the 2270 coordinate constructions are in these 81 coordinate construction types.
	The other 1871 coordinate constructions are in the 20 mixed-report coordinate construction types.
There are only 20 mixed kairep (with more than one report)
Only 129 of the 1871 kaigrp with mixed kairep actually have mixed reports.
Only 4 of the 20 mixed kairep have mixed dfunc (those containing predicate adjectives acfpair=PV,PJ, see codpoloutlin 80)
SELECT * from report WHERE kairep>'' ''
*162
SELECT kairep,count(distinct kaigrp) as kaigrpcnt FROM gnt g,report r WHERE g.kaigrp>0 and g.report=r.report AND kaigrp>0 AND NOT g.grel$''K    BOTH '' GROUP BY kairep INTO CURSOR temp1
*101
SELECT DISTINCT kaigrp FROM gnt WHERE kaigrp>0
*2270
*100
SELECT kairep FROM report GROUP BY kairep HAVING count(*)=1 INTO CURSOR only1
*81
SELECT sum(kaigrpcnt) FROM temp1 WHERE kairep in (sele kairep FROM only1) into cursor temp1a
*399
SELECT sum(kaigrpcnt) FROM temp1 WHERE NOT kairep in (sele kairep FROM only1) into cursor temp1a
*1871 mixed coordinate constructions
SELECT * FROM temp1 WHERE NOT kairep in (sele kairep FROM only1) INTO CURSOR temp2
*20 mixed coordinate construction types (kairep) with mixed reports
SELECT kairep,kaigrp FROM gnt a,report r WHERE NOT a.grel$''K    BOTH '' AND a.report=r.report AND kaigrp>0 GROUP BY kaigrp,kairep HAVING count(distinct a.report)>1 INTO CURSOR temp3
*129 kairep with more than one report
SELECT kairep,count(*) FROM temp3 GROUP BY kairep INTO CURSOR temp4
*a GNT way of identifying the 20 mixed kairep.

*the basic constraint is that each member of every coordinate construction must belong to the same coordinate construction type (i.e. have its coordination be licensed by it)
SELECT kaigrp,MIN(kairep),MAX(kairep) FROM gnt a,report r WHERE a.dfunc$''SJB'' AND a.report=r.report AND kaigrp>0 GROUP BY kaigrp HAVING count(distinct r.kairep)>1
*the basic constraint is that each member of every coordinate construction must belong to the same coordinate construction type (i.e. have its coordination be licensed by it)
*This is of course obvious except in the 129 mixed-report coordinate constructions.
', N'S', N'coordinates must belong to the same coordination licensing type (report.kairep)                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (72, 75, N'ABDADC   ', 6, N'          sibilings with same coordinatine licensing type must be coordinated if required           ', N'C', 3, N'Siblings with the same report.kairep must be coordinated if report.reqkaigrp=R.
Coordination is may (kairep>'' '') or must (reqkaigrp=R).
All kairep siblings without coordinating conjunction must be coordinated asyndeton [gnt.kaigrp>0] if any one kairep sibling is explicitly coordinated.


There are 165 out of the 414 reports that license coordination [not empty(report.kairep)]
SELECT reqkaigrp,kairep,* from report WHERE NOT EMPTY(kairep)
69 of them have required coordination if two siblings have the same kairep [report.reqkaigrp]
SELECT reqkaigrp,kairep,* from report WHERE NOT EMPTY(kairep) AND reqkaigrp

syntxsql.sqlnum=640,704,705,706,707,710,774,1345,1348 enforce the three kairep policy rules


policy rule 1b. all coordinates (conjuncts) need the same report.kairep.
SELECT a.kaigrp FROM gnt a,report r WHERE a.kaigrp>0 AND a.dfunc<>''C'' AND a.report=r.report GROUP BY a.kaigrp HAVING count(distinct r.kairep)>1 INTO CURSOR temp1
policy. all coordinates need dependent coordinating conjunction or asyndeton=A.
SELECT a.kaigrp,r.kairep,count(*),count(distinct c.gntnum),sum(IIF(a.asynd=''A'',1,0)) as asynd FROM gnt a INNER JOIN report r ON a.kaigrp>0 AND a.dfunc<>''C'' AND a.report=r.report LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND (c.report=''K'' OR c.report=''BOTH'') GROUP BY a.kaigrp,r.kairep INTO CURSOR temp1


*kairep rule1a all coordinated conjuncts (kaigrp>0 and not grel$''K    BOTH '') need report.kairep>'' ''
*SELECT a.* FROM gnt a,report r WHERE a.report=r.report AND a.kaigrp>0 AND NOT a.grel$''K    ,BOTH '' AND EMPTY(r.kairep)
SELECT a.kaigrp FROM gnt a,report r WHERE a.report=r.report AND a.kaigrp>0 AND NOT a.grel$''K    ,BOTH '' group by a.kaigrp having count(distinct r.kairep)>1 or empty(min(r.kairep))

*kairep rule1 all conjuncts of a coordinate construction need the same report.kairep
*SELECT a.kaigrp FROM gnt a,report r WHERE a.report=r.report AND a.kaigrp>0 AND NOT a.grel$''K    ,BOTH '' group by a.kaigrp having count(distinct r.kairep)>1 or empty(min(r.kairep))

*reqkairep rule3 siblings with same kairep and some report.kaigrp must be coordinated even if asyndeton if any of the reports have reqkairep.
*SELECT a.gntnum,b.report,r.reqkairep,s.reqkairep,a.kaigrp,b.kaigrp,a.hdptr,b.hdptr,b.* FROM gnt a,report r,gnt b,report s WHERE a.hdptr>0 AND a.report=r.report AND b.report=s.report AND a.hdptr>0 AND b.hdptr=a.hdptr AND a.gntnum<b.gntnum AND r.kairep=s.kairep AND NOT EMPTY(r.reqkairep+s.reqkairep) AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp)

report.reqkaigrp is used as input in the gnt.asynd autopopulate routine of syntxsql1.prg

', N'S', N'sibilings with same coordinatine licensing type must be coordinated if required                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (67, 76, N'ABDB     ', 4, N'      subordinating conjunctions                                                                    ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (67, 77, N'ABDC     ', 4, N'      main conjunctions                                                                             ', N'C', 3, N'6May19 sqlnum=1849
GC MCONJ position policy
MCONJ always goes on the first MCLAU of the senp-hdptr-colonseg set, which must also be the first conjunct in the coordinate construction if the MCLAU has kaigrp>0.

A. 2 types of main conjunctions
Main conjunctions (grel=report=MCONJ) are divided into 
	1.) coordinating like DE/KAI/ALLA (two thirds), which are restricted per coordinate construction
	2.) inferential like GAR/OUN, (one third), which are unrestricted.
	
B. Construction definition:
The compound main clause construction is either the compound sentence with all the independent clauses or the set of dependent main clauses with common hdptr-senp.
The compound main clause is a superset of the coordinate main clause construction because some main clauses do or do not have kaigrp.
This compound main construction contains the 1450 main compound clauses with MCONJ out of the 4039 main clauses.

C. GC policy on MCONJ position and colonseg exception.
The GC policy is that a coordinating MCONJ may only be coded on the first main clause of the compound main clause
	( common senp and hdptr), 
	regardless of whether the claues are explicitly coordinated with kaigrp or not.
	(Note that it is possible for MCONJ to be on a subsequent MCLAU after the first one if the first clausal sibling is SCONJ for example in an EPEX matrix)
A minor exception/adjustment is made for colon segments where the first independent clause after the colon may also have MCONJ,
	Therefore the complete group/construction tested by sqlnum=1849 is senp,hdptr,colonseg.
The reason that coordinating MCONJ never needs to be coded on interior clauses in the compound is that they are always coded with grel=K instead.
Colon marks often separate MCONJ from their MCLAU, but the colonseg segment attribute is constructed in syntxsql1.prg so that MCONJ is always in the same colonseg as MCLAU.
SELECT b.gntnum3,c.gntnum3,a.gntnum3,a.periodcmpl,a.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''MCONJ'';
	LEFT OUTER JOIN gnt c ON c.senp=a.senp AND c.word='':'' AND b.senrn<c.senrn AND c.senrn<a.senrn;
	WHERE NOT ISNULL(c.gntnum)
*12 colons occur between the MCLAU and its MCONJ.
SELECT a.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''MCONJ'' AND a.colonseg<>b.colonseg
*however, 0 of them are in different colonseg.
The way this is done is that colon marks only cause colonseg breaks if they are IS (independent structure) breaks.

D. the first-clause-in-compound-rule is closely related first MCONJ-kaigrp rule sqlnum=1846 (codpolnum=198)
Kaigrp often crosses colonseg boundaries but each coordinate construction may only have one coordinating MCONJ, 
	and it must go on the first conjunct. (sqlnum=1846)
So there are two independent first-MCLAU rules for the MCONJ MCLAU: 1.) kaigrp and 2.) senp-hdptr-colonseg.
Theoretically these are two independent requirements for MCONJ.
However, the first-mclau-in-kaigrp requirement (1846) is artificially made
	subordinate to the first-mclau-in-senp-hdptr-colonseg requirement (1849) by insisting that all mclau kaigrp
	that contain mconj start on the first mclau of the senp-hdptr-colonseg set.
	The mere enforcement of both 1849 and 1846 enforces this constraint on kaigrp.
	The constraint is easy to comply with because the grel=MCONJ/K  option is under coder control.
	
Coordinating MCONJ is somewhat like BOTH for finite verbs, but exists even where kaigrp=0.

E. Inferential MCONJ
Compound clauses or sentences may have more than  one inferential MCONJ, and they may fall on subseqent clauses in the compound.

sqlnum=1849
SELECT l.conjtyp,b.gntnum as mgntnum,b.lemma,a.sibrn,a.*  ;
	FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''MCONJ''  ;
	INNER JOIN lexeme l ON  b.lemma=l.lemma AND l.conjtyp$''CKk'' ;
	LEFT OUTER JOIN gnt f ON a.senp=f.senp AND a.hdptr=f.hdptr AND f.claustyp=''M'' AND a.colonseg=f.colonseg AND f.senrn<a.senrn ;
	WHERE NOT ISNULL(f.gntnum) ORDER BY a.hdptr,a.sibrn INTO CURSOR (into1)

This error indicates that some set of MCLAU with the same hdptr and senp has MCONJ on some sibling other than the first,
	namely that a MCLAU precedes the MCONJ MCLAU;
	this prior MCLAU is not a forerunner even though the coordinate MCONJ is a marker, because the prior MCLAU is not in the MCONJ phrase block.

F. MCONJ distributions
Most clauses (96% of 1453) with MCONJ are independent. The dependent MCLAU with MCONJ are all discourse or parenthetic.
(The coordinate and inferential MCONJ have about the same 96% independent-to-dependent distribution.)
SELECT a.grel,COUNT(*),ROUND(COUNT(*)/14.5,0) FROM gnt a,gnt b,lexeme l WHERE a.grel>'' '' AND a.gntnum=b.hdptr AND b.lemma=l.lemma AND b.report=''MCONJ'' GROUP BY a.grel
SELECT a.grel,COUNT(*),ROUND(COUNT(*)/9.03,0) FROM gnt a,gnt b,lexeme l WHERE a.grel>'' '' AND a.gntnum=b.hdptr AND b.lemma=l.lemma AND l.conjtyp$''CKk'' AND b.report=''MCONJ'' GROUP BY a.grel
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (25, 78, N'ABE      ', 3, N'    fragments                                                                                       ', N'E', 5, NULL, N' ', NULL, False);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 79, N'AC       ', 2, N'  syntax per parsing                                                                                ', N'C', 3, NULL, N' ', N'syntax per parsing                                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (79, 80, N'ACA      ', 3, N'    agreement                                                                                       ', N'A', 1, N'Agreement, also called concord or accord, means that the dependent matches the head in case, gender and number (full) or at least in case (case agreement)

report.rcase specifies case agreement is required for dependent (see master rcase.dbf)
rcase
N/G/D/A/V 	fixed case for this specific grammatical relation
*			fully concordant with head
=			case concordant with head
C			fully concordant with secondary head (octhanptr as required by r2report.report)
P			case imposed by prepositional expected case
W			case of WS complement is concordant with WSV head
', N' ', N'agreement', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 81, N'ACAA     ', 4, N'      attributives are in full agreement with their head                                            ', N'A', 1, NULL, N' ', N'attributives are in full agreement with their head                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 82, N'ACAB     ', 4, N'      appositives are in case agreement with their head                                             ', N'B', 2, NULL, N' ', N'appositives are in case agreement with their head                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 83, N'ACAC     ', 4, N'      person agreement                                                                              ', N'C', 3, NULL, N' ', N'person agreement                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 84, N'ACAD     ', 4, N'      case agrement                                                                                 ', N'D', 4, NULL, N' ', N'case agrement                                                                   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 85, N'ACAE     ', 4, N'      number agreement                                                                              ', N'E', 5, N'see syntxprojloglap 13Apr19
*not done: document the number exception system.
GC tracks 7 kinds of number agreement relations. 6 of them are absolute rules, but reference is only a general rule.
The absolute rules have exception codes numbexcep, but they are not well enforced and some of the codes like m are useless.
It would not be too much work to bring number agreement into a set of constructions with exception codes.



Study of number agreement 
A. Number agreement between subject or circumstantial participle and head personal verb or preposition
SELECT b.hdptr,b.gntnum,a.class as hclass,a.numb as hnumb,b.numb,b.grel,a.kaigrp>0 as akaigrp,b.kaigrp>0 as bkaigrp,;
	b.numbexcep,b.lemma,b.report,b.gend,b.sibrn,b.periodcmpl,a.gntnum2<b.gntnum2 as verb1st,b.claustyp,b.class ;
	FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel$''CIR  ,SUBJ '' AND a.class$''fp'' INTO CURSOR temp1
*4749 class=fp with subject/cir (pcs/pcj should probably be included)

SELECT hnumb,numb,COUNT(*),ROUND(COUNT(*)/47.49 ,0) as pct FROM temp1 GROUP BY hnumb,numb into cursor temp11
sgl-sgl 		65% match
plur-plur 	26% match
unparsed 	4% no conflict
sgl-subj-plur 	3% with 4 justifications
plur-subj-sgl 	2% with 4 justifications



SELECT * FROM temp1 WHERE hnumb+numb=''SP'' with 3$/four exception types
*150 (3%) exceptions with singular verb and plural subject
SELECT * FROM temp1 WHERE hnumb+numb=''SP'' AND gend=''N''
1. *99 of the 150 exceptions are due to the rule that neuter plurals take a singular verb. (these all have numbexcep=N''
*1 of the 25 is a virtual neuter plural exception (numbexcep=N)
SELECT * FROM temp1 WHERE hnumb+numb=''SP'' AND class=''f'' that are not expected to agree
2. *21 of the 150 are clauses whose number is not expected to match.
SELECT * FROM temp1 WHERE hnumb+numb=''SP'' AND report$''CIRD ,CIROB''
3. *10 of them are dangling (nominative) or oblique circumstantial participles that are not expected to agree
SELECT * FROM temp1 WHERE hnumb+numb=''SP'' AND gend<>''N'' and class<>''f'' and not report$''CIRD ,CIROB''
4. *20 of the 150 are tack-on plural subjects after the agreeing singular subject (numbexcep=T/A), a syntax allowed in Greek but not in English

SELECT * FROM temp1 WHERE numb=''S'' AND hnumb=''P'' with 
*107 (2%) of the 4749 are singular subjects with plural verbs
SELECT * FROM temp1 WHERE numb=''S'' AND hnumb=''P'' AND kaigrp
1. *82 of the 107 are conjuncts
SELECT * FROM temp1 WHERE numb=''S'' AND hnumb=''P'' AND NOT bkaigrp AND report$''SUBJE,SUBJP''
2. *15 of the 107 are each subjects
SELECT * FROM temp1 WHERE numb=''S'' AND hnumb=''P'' AND NOT bkaigrp AND report=''CIR''
3. *7 of the 107 are CIROB/CIREP/CIRPT and not expected to match
SELECT * FROM temp1 WHERE numb=''S'' AND hnumb=''P'' AND left(lemma,6)$''PLJQOS,OCLOS ''
4. *3 of the 107 are singular OCLOS/PLJQOS with plural meaning taking plural verbs. (numbexcep=O)

see sibset constraint sqlnum=41,43,1788,1934

B. Number Agreement between predicate adjective and verb

SELECT b.hdptr,b.gntnum,a.class as hclass,a.numb as hnumb,b.numb,b.grel,a.kaigrp>0 as akaigrp,b.kaigrp>0 as bkaigrp,;
	b.numbexcep,b.lemma,b.report,b.gend,b.sibrn,b.periodcmpl,a.gntnum2<b.gntnum2 as verb1st,b.claustyp,b.class ;
	FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel$''PCS  ,PCJE ,PCJN '' AND a.class$''fp'' INTO CURSOR temp2
*1120

Although substantival predicate complements do tend to match the number of their verb, there is no  requirement for that to happen.

SELECT b.hdptr,b.gntnum,a.class as hclass,a.numb as hnumb,b.numb,b.grel,a.kaigrp>0 as akaigrp,b.kaigrp>0 as bkaigrp,;
	b.numbexcep,b.lemma,b.report,b.gend,b.sibrn,b.periodcmpl,a.gntnum2<b.gntnum2 as verb1st,b.claustyp,b.class ;
	FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel$ ''PCJE ,PCJN '' AND a.class$''fp'' INTO CURSOR temp2
*530
SELECT hnumb,numb,COUNT(*),ROUND(COUNT(*)/5.3 ,0) as pct FROM temp2 GROUP BY hnumb,numb into cursor temp21
sgl-sgl 		62% match
plur-plur 		34% match
unparsed 		4% no conflict
*Adjectival predicate complements match 100% on number.

C. Number agreement between attributive and head
SELECT b.hdptr,b.gntnum,a.class as hclass,a.numb as hnumb,b.numb,b.grel,a.kaigrp>0 as akaigrp,b.kaigrp>0 as bkaigrp,;
	b.numbexcep,b.lemma,b.report,b.gend,b.sibrn,b.periodcmpl,a.gntnum2<b.gntnum2 as verb1st,b.claustyp,b.class ;
	FROM gnt a inner join gnt b ON a.gntnum=b.hdptr AND b.acfpair=''Js''and b.numb>'' '' and b.class<>''f''; 
	where a.report>'' '' and a.numb>'' ''INTO CURSOR temp3
*12700
SELECT hnumb,numb,COUNT(*),ROUND(COUNT(*)/127 ,2) as pct FROM temp3 GROUP BY hnumb,numb into cursor temp31
BROWSE LAST FOR hnumb<>numb
There are 11 discords in the 12700 attributive relations
1. 	3 quote articles on finite verbs
2.	2 articles on fosilized adjectives MAKRAN, EGGUS used as substantival, 
	2 article on fosilized adjective use as attributive MAKRAN, PROTERON
3.	2 plural attributive LEGONTES of OCLOS
4.	1 TIS SPLANCNA in a series of TIS, (instead of TINA APLANCNA) as if SPLANCNA were feminine singular as it appears.
5.	1 second position plural attributive participle actually modifying an entire set of singular conjuncts in a coordinate construction but whose proximal head is singular.
see subset constraint sqlnum=92

D. Number agreement between anaphore (pronoun/verb) and reference source
(Note that the original source number does not need to match the anaphore number.
(This is only a general rule at the 94% level and there are many exceptions for a variety of reasons like partitive)
SELECT b.hdptr,b.gntnum,a.class as hclass,a.numb as hnumb,b.numb,b.grel,a.kaigrp>0 as akaigrp,b.kaigrp>0 as bkaigrp,;
	b.numbexcep,b.lemma,b.report,b.gend,b.sibrn,b.periodcmpl,a.gntnum2<b.gntnum2 as verb1st,b.claustyp,b.class,b.anaclass,b.srcclass ;
	FROM gnt a inner join gnt b ON a.gntnum=b.srcptr AND b.srcptr>9 ;
	where a.report>'' '' and a.numb>'' '' AND b.numb>'' ''INTO CURSOR temp4
*18243
SELECT hnumb,numb,COUNT(*),ROUND(COUNT(*)/182.43 ,0) as pct FROM temp4 GROUP BY hnumb,numb into cursor temp41
BROWSE LAST FOR hnumb<>numb
see subset constraint sqlnum=1787

E sqlnum=59 
subj_must_agree_with_pred_nom_numb [597 hits with a few excused exceptions]    
F sqlnum=354 
OCJ_numb_agrees_with_DO_GO  generally but does not always have to. [2 unexcused exceptions out of 230, and a few excused exceptions]
G. sqlnum=1789
nominative_pendent_agrees_w_resusumption_in_number [100% of 25 instances]

Recommendations for the number accordance project:
1. clean up the numbexcep by putting constraints on them all except D. (medium size job as shown above.
2. split numbexcepr (reference) off from numbexcep as a separate attribute.
', N' ', N'number agreement                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 86, N'ACAF     ', 4, N'      gender agreement                                                                              ', N'F', 6, NULL, N' ', N'gender agreement                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (80, 87, N'ACAG     ', 4, N'      exceptions to number agreement                                                                ', N'G', 7, NULL, N' ', N'exceptions to number agreement                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 88, N'AD       ', 2, N'  report (specific grammatical relation)                                                            ', N'D', 4, NULL, N' ', N'report                                                                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 89, N'ADA      ', 3, N'    mixing multiple dependent classes in a report (segregation of reports by classd)                ', N'A', 1, N'Class=fnp do not mix with other classes in report (report.solrclass=f/n/p) for dfunc=J/B except report=B. But they normally do mix in dfunc=S.
There is also a strong tendency to segregate reports with classc=PM from other classes.
See policy sqlnum=1099-1102.

Only 152 of the 432 reports permit verbs. 121 of them permit a single morphological class=fnp.
SELECT dfunc,acfpair,grel,report,''x'' as mixed,cnt,descr from report where NOT solrclass$''fnp'' AND report in (sele report FROM reportcc WHERE class$''fnp'');
	UNION SELECT dfunc,acfpair,grel,report,'' '' as mixed,cnt,descr from report where solrclass$''fnp'' INTO CURSOR tempx

SELECT report FROM reportcc where report in (sele report FROM report WHERE dfunc$''JB'') AND class$''fnp'' GROUP BY report HAVING count(distinct class)>1
*prepositions are nearly all segregated too.
SELECT report FROM reportcc where report in (sele report FROM report WHERE dfunc$''JB'') AND class$''fnpP'' GROUP BY report HAVING count(distinct class)>1
', N'S', N'mixing multiple dependent classes in a report (segregation of reports by classd)                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 90, N'ADB      ', 3, N'    no mixing participle and nonparticiple in same report for acdfunc=PRJB (predicat                ', N'B', 2, NULL, N'S', N'no mixing participle and nonparticiple in same report for acdfunc=PRJB (predicate/attrib/adv)       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 91, N'ADC      ', 3, N'    colons do not create new independent structures converting OTI to MCONJ                         ', N'C', 3, N'26Apr12 (This is a reversal of a previous tacit colon policy that gave great weight to NU colon policy. It was instituted when I tried to make a K-MCONJ policy for conjunctions with hclass=f)', N'S', N'colons do not create new independent structures converting OTI to MCONJ                             ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 92, N'ADD      ', 3, N'    negative                                                                                        ', N'D', 4, NULL, N' ', N'negative                                                                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (92, 93, N'ADDA     ', 4, N'      reverse negative coordinate construction                                                      ', N'A', 1, N'Reverse negative coordinate constructions are OUK EI MJ and OU MONON ALLA. constructions 8, 9, 7, 18, 6, 12. See cnstoutlin.
They are called reverse negative because even though the first conjunct is apparently negated, it is positive in meaning (gntnum.negjunc=P)
', N'S', N'negative elliptical conjunctions                                                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 94, N'ADE      ', 3, N'    relative clause report                                                                          ', N'E', 5, NULL, N' ', N'relative clause                                                                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (94, 95, N'ADEA     ', 4, N'      relative clause with substantival head component function                                     ', N'A', 1, N'It is GNTGC coding policy to attempt to make all RC with substantival head component function attributive (acfpair=Js) (87%) if the RC can be made definite (osrcptr>9). The srcptr of the RP must be the hdptr of the RC finite verb, and the RP and source must agree in number and gender. No adverbial RC (acfpair=Bs) can occur with substantival head component function. All indefinite RP with substantival head component function (acfpair=Bs,Zs) are substantival.
57 Substantival reports (acfpair=Zs) must be 
	1 	GEN,GEN2,GENO  (9%)
	2	TCLFT  (12%)
	3	RPEND,RPNDN relative pendent  (74%)
	4	EPEXR (where the RP and source do not agree in gender) (4%)
	5	EPEXB (where the RP is OP of EF/EN with semfunc=PPC (the relative PP is equivalent to the subordinator since) (2%)
See syntxsql=1078,1319,1320', N'S', N'relative clause with substantival head component function                                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 96, N'ADF      ', 3, N'    report=BJNOM only for  ENGUS/QUQUS                                                              ', N'F', 6, N'(adverbial) BJNOM should not be used (for nominative adjectives) if the adjective is a detached (gapped) attributive of the subject, like CALEPOI in MT 8:28 because that becomes subjective and arbitrary.
There are already a number of detached attributives of anarthrous subjects.
SELECT a.* from gnt a,strucbloc s WHERE a.gntnum=s.subgntnum AND a.class=''J'' AND a.report=''J '' AND a.hdptr=s.gntnum AND s.sctrtyp=''d'' AND a.case=''N'' AND a.hdptr in (sele gntnum FROM gnt WHERE report=''SUBJ'') INTO CURSOR temp1
Since these are interessting separate constructions, the policy should be to make a construction category of detached (gapped) attributives:

SELECT a.* from gnt a,strucbloc s WHERE a.gntnum=s.subgntnum AND a.class=''J'' AND a.report=''J '' AND a.hdptr=s.gntnum AND s.sctrtyp=''d''  INTO CURSOR temp1
3Feb13
', N'S', N'report=BJNOM only for  ENGUS/QUQUS                                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 97, N'ADG      ', 3, N'    If the report is conjunctive (dfunc=C) then its rephfunc should equal hlxcat                    ', N'G', 7, N'If the report has a conjunctive function (dfunc=C) then its hfunc should equal the lxcat of its head (except MCONJ with hfunc=V may go on a nonverb fragment).
This policy lets the lexical category of the conjunction dictate the hdfunc flavor of the conjunction report objectively and consistently,
	since hfunc of coordinating conjunctions is does not matter but all reports need to specify hfunc explicitly as a categorical feature of reports (definitional).
	', N'S', N'If the report has is conjunctive (dfunc=C) then its hfunc should equal the lxcat                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (88, 98, N'ADH      ', 3, N'    conditions/requirements for sets of reports                                                     ', N'H', 8, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (98, 99, N'ADHA     ', 4, N'      verbid reports, especially unitary, whose head may not have (other) complements               ', N'A', 1, N'The following 36 verb-verbid pair reports do not tolerate other complements on the head verb other than conjunct siblings.
SELECT * FROM report WHERE nocmplsib
This condition is part of the definition of unitary verbs along with report.samesubj
', N'S', N'licensing perifrastic infinitives                                                                   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 100, N'AE       ', 2, N'  WS type relations                                                                                 ', N'E', 5, N'The WS type lexeme set consists of eight conjunctions and adverbs and particles starting with WS or KAQ, all with lexeme.wstyp=W.
KAQA
KAQAPER
KAQWS
KAQWSPER
WS
WSEI
WSPER
WSPEREI

validated by sqlnum=1481,1482
These words need one of four grel 
grel$''WSC  WST  ,WSC  ,WSCJ ,SCONJ'' 
', N'S', N'WS type relations                                                                                   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 101, N'AF       ', 2, N'  head or reference pointers                                                                        ', N'F', 6, NULL, N' ', N'head or reference pointers                                                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (101, 102, N'AFA      ', 3, N'    negative mood pointer points to a verb                                                          ', N'A', 1, N'The negative mood pointer (negative mood cue verb pointer) is a pointer gnt.negptr that points from the negative word (gnt.negmo=O/M) to the negative mood cue verb, which is the matrix verb (gnt.mvptr) or second matrix verb, which determines the negative mood if the negative mood rule =1 (negative has negmo=O if the mood cue verb is indicative, but has negmo=M if the mood cue verb is not indicative). Most negatives follow negative mood rule 1, but some are fixed at O or M. Negmo=O/M means that the negative word starts with O/M. The scope of negptr is for all negmo>'' '' and hdptr>0. There are currently three independent negatives (NO) that have negptr=0. Negptr is coded manually; usually negptr=mvptr.





Substantival, adjectival or conjunctive words are mixed negative or positive (mixed reports). Adverbial words are segregated into exclusevely negative (grel=NECB, NEG) and exclusevely positive (all the other adverbial grel with dfunc=B). For NECB and NEG, gnt.bneg=N, and for the other adverbial grel, gnt.bneg=P (positive). There are no exceptions; this is report coding policy. This helps trace the adverbial part of the negative word analysis and tracking, particularly in coordinate constructions.
This adverbial grel segregation into negative and positive is enforced by sqlnum=526, 527, 528.', N' ', N'negative mood  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (102, 103, N'AFAA     ', 4, N'      exceptionally, some negptr point to the second matrix verb                                    ', N'A', 1, NULL, N' ', N'exceptionally, some negptr point to the second matrix verb                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (103, 104, N'AFAAA    ', 5, N'        negative of periphrastic report=PERIF/PERFN except double negative cnstnum=75               ', N'A', 1, NULL, N' ', N'negative of periphrastic report=PERIF/PERFN except double negative cnstnum=75   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 105, N'AG       ', 2, N'  constructions                                                                                     ', N'G', 7, NULL, N' ', N'constructions                                                                   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (105, 106, N'AGA      ', 3, N'    see relative clause under class-VP-clause_clause type                                           ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (105, 107, N'AGB      ', 3, N'    articular phrase                                                                                ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (105, 108, N'AGC      ', 3, N'    negative constructions                                                                          ', N'C', 3, NULL, N' ', N'negative constructions                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (108, 109, N'AGCA     ', 4, N'      exclusively negative constructions each have a prime construction                             ', N'A', 1, N'All negatives (gnt.negmo>'' '' and (hdptr>0 or periodcmpl=P)) are in one of the 32 exclusively negative constructions (cnstmast.cnsttyp=N)
However, some negatives are in more than one negative construction.
However, each negative is in only one prime construction part (cnstpart5.primcnst).
cnstpart5.primcnst is autopopulated by cnst, which creates cnstpart5.dbf.
This rule (sqlnum=1798) guarantees that at least some negative part in every exclusively negative construction is a primcnst.
This means that to cover the gnt negatives completely in cnstpart5, all 32 of the constructions are essential.', N' ', N'exclusively negative constructions each have a prime construction               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (108, 110, N'AGCB     ', 4, N'      negative mood (gnt.negmo) of occurrence with fixed negmorul = cnstpmast.negmorul              ', N'B', 2, N'absolute rule syntxsql=778: If a construction part has fixed cnstpmast.negmorul=O/M,
	then all the occurrence must have the same negative mood (gnt.negmo=cnstpmast=negmorul).
It does not matter if this construction is prime or not (cnstpart5.primcnst).
Therefore, constructions with fixed negmorul come first on cnstfallthru.dbf.

	', N' ', N'negative mood', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (108, 111, N'AGCC     ', 4, N'      negative mood (gnt.negmo) of occurrence with negmorul1=O if indic and M otherwis              ', N'C', 3, N'general rule (sqlnum=783) for constructions with cnstpmast.negmorul=1:
	gnt.negmo=O if negptr points to indicative mood cue verb
	gnt.negmo=M if negptr points to non-indicative mood cue verb.
	
There are 22 exceptions (gnt occurrences with negmo>'' '') as of Nov17 that have negmorul=1 and violate it and do not have another construction with fixed negmo=O/M.
These are factual (exrul=1)
or separated (exrul=2)

There are no exceptions to fixed negmorul=O/M	', N' ', N'negative mood (gnt.negmo) of occurrence with negmorul1=O if indic and M otherwis', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (111, 112, N'AGCCA    ', 5, N'        exceptions to both rules are factual or separated.                                          ', N'A', 1, N'Negative construction parts in gnt negative constructions regularly have mood O/M depending on whether the matrix verb is indicative or non-indicative.
Two exceptions are:
1. Factual reversed
2. detatched structure: OU.
', N' ', N'exceptions to both rules are factual or separated.                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (105, 113, N'AGD      ', 3, N'    MEN constructoins                                                                               ', N'D', 4, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (105, 114, N'AGE      ', 3, N'    literary constructions                                                                          ', N'E', 5, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (114, 115, N'AGEA     ', 4, N'      resumption word                                                                               ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 116, N'AH       ', 2, N'  structure component order                                                                         ', N'H', 8, NULL, N' ', N'component order                                                                 ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (116, 117, N'AHA      ', 3, N'    negative dependents precede either the head or the mood cue verb                                ', N'A', 1, NULL, N' ', N'negative dependents precede either the head or the mood cue verb                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (116, 118, N'AHB      ', 3, N'    markers                                                                                         ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 119, N'AI       ', 2, N'  exceptions to syntax rules                                                                        ', N'I', 9, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (1, 120, N'AJ       ', 2, N'  syntax temporary catch-all                                                                        ', N'J', 10, NULL, N' ', N'syntax temporary catch-all                                                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 121, N'AJA      ', 3, N'    cnstpmast.negmorul=O/M needs violation of negmorul=1                                            ', N'A', 1, N' If the negative construction part is coded with fixed negmorul=O/M,
	then there must be a violation of negmorul=1 (otherwise just code it as negmorul=1 as the default).
	', N' ', N'cnstpmast.negmorul=O/M needs violation of negmorul=1                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 122, N'AJB      ', 3, N'    coordinating MCONJ goes on first IS in colonseg-hdptr (usually=0)                               ', N'B', 2, N'The syntax (order position) of grel=MCONJ in its matrix.
About 13% of words are conjunctive (dfunc=C), 
	and about 26% of conjunctives are main (grel=report=MCONJ, conjtyp=CIis), mostly KAI, DE, GAR, OUN,
	and about 16% of conjunctives are coordinating main conjunctives (grel=''MCONJ'' and conjtyp=C), mostly KAI and DE.
	
To understand main conjunctive (MCONJ) policy the following concepts are needed:
conjunctive (dfunc=C) vs conjunction (class=C)
main conjunction (grel=report=MCONJ)  are not subordinators (report=SCONJ,QCONJ) and are not coordinators (dfunc=C and not report$''MCONJ,SCONJ,QCONJ'') .
lexeme.conjtyp, particularly coordinating conjunctive lexemes with conjtyp=C/K vs inferrential conjunctives.
independent structures (independent clauses or independent fragments) (class>'' '' and periodcmpl=''P'' and hdptr=0)
dependent discourse and parenthetical structures (grel=DD, EPEX, report=''SUBJD), (grel=PAREN)
hdptr matrix and siblings.
senp and colonseg.

MCONJ are technically conjunctive but essentially adverbial within the sentence but have gnt.refadv>0 pointing to the previous conjunct.
There are 2 kinds of MCONJ: coordinating and inferential. Inferential MCONJ goes whereever it occurs and has no rules.
Normally the independent coordinating MCONJ clause/ifrag is first in the sentence but it may be first in the colonseg.
The sentence may have multiple independent inferrential MCONJ clause, but normally only one independent coording MCONJ clause.
However multiple independent inferential MCONJ clause/ifrag may occur if they are on the first clause/ifrag of each colonseg.
They can even be on an interior colonseg and not on the first one.
Likewise normally the dependent coordinating MCONJ clause/frag is first in  its hdptr matrix but it may be first in  the  colonseg.
The general idea is that any conjunctive lexeme.conjtyp=C (coordinating main) conjunction of a finite verb defaults to grel=K but should be grel=MCONJ if it qualifies for a both position but should never by grel=BOTH.

96% of MCONJ go on independent words (hdptr=0), independent clauses  or fragments, 
	but 4% go on dependent discourse grel=DD, EPEX or report=SUBJP or parenthetical (grel=PAREN), but never on any other dependent structures.
Formerly a focus was placed on the kaigrp of the head of MCONJ, but kaigrp is an irrelevant subset of hdptr,the real focus.
The rank of the parenthetical MCONJ clause may be quite deep. It is possible for an independent coordinating MCONJ 
A coordinating MCONJ clause/ifrag may not follow an inferrential MCLAU clause/ifrag in the hdptr matrix, but the reverse may occur.
Note that all independent (hdwd=0) structures are tested for firstness of the coordinating MCLAU,
	but there may be siblings of the dependent 

*2May19
There are 2619 MCONJ in GNT. Compound main clauses generally have only one MCONJ unless a later GAR/OUN occurs.
There is one case of sibling main clauses having coordinating MCONJ (EP 2:3-4), but they are in different colon-IS..
SELECT senp,hdptr FROM gnt WHERE gntnum in (SELECT b.hdptr FROM gnt b,lexeme l WHERE b.report=''MCONJ'' AND b.lemma=l.lemma AND l.conjtyp=''C'') GROUP BY senp,hdptr HAVING COUNT(*)>1
There are 108 cases  of sibling main clauses having MCONJ, but all but 3 of them are GAR,OUNSELECT senp,hdptr FROM gnt WHERE gntnum in (SELECT b.hdptr FROM gnt b,lexeme l WHERE b.report=''MCONJ'' AND b.lemma=l.lemma) GROUP BY senp,hdptr HAVING COUNT(*)>1
SELECT senp,hdptr FROM gnt WHERE gntnum in (SELECT b.hdptr FROM gnt b,lexeme l WHERE b.report=''MCONJ'' AND b.lemma=l.lemma AND b.lemma<>''GAR'' AND b.lemma<>''OUN '') GROUP BY senp,hdptr HAVING COUNT(*)>1
', N' ', N'coordinating MCONJ goes on first IS in colonseg-hdptr (usually=0)               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 123, N'AJC      ', 3, N'    dependent functions of nonverbal adjectivals by adjectival class=P/M/o/J/B                      ', N'C', 3, N'dependent functions of nonverbal adjectivals by adjectival class=P/M/o/J/B      
see syntxsql.comment for sqlnum=1860
', N' ', N'dependent functions of nonverbal adjectivals by adjectival class=P/M/o/J/B', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 124, N'AJD      ', 3, N'    adjectival articles, interjections and particles are terminal                                   ', N'D', 4, NULL, N' ', N'adjectival articles, interjections and particles are terminal                   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 125, N'AJE      ', 3, N'    dependent functions of adjectival class=PMoJB are ART2, acfpair=OP, dfunc=B/C                   ', N'E', 5, N'A. The relation between case, class and function.
Case is proto-function (grammatical funciton, role)
Function is a grouping of grammatical relations.
Classes noun, pronoun, article, adjective, participle that have case are declensional. 58% of words are declensional. Another 15%, finite verbs and infinitives are conjugational. These two are the inflected classes. The rest are unparsed. Participles are the only declensional and conjugational class. This is why Trax put it as a separate class from verbs, in the days before lexicons; after that particples were listed under verbs.
All words in declensinal classs are declensional even if they have an invariant inflection per lexeme, 
	such as big numbers and some transliterated Hebrew names;
	declensional is an attribute of class, not individual lexemes; these words are still declensional in the sense that their cases are tagged.
Only 1.5% of declensional words are undeclined in the sense that their endings are invariant.
	
SELECT a.* FROM gnt a,parsedinfl p,subdecl d WHERE a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND d.subdecl=p.subdecl AND a.periodcmpl=''P'' AND a.class$''NOoJAp'' AND p.cnt>0 INTO CURSOR temp1
*25779

SELECT a.* FROM gnt a,parsedinfl p,subdecl d WHERE a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND d.subdecl=p.subdecl AND a.periodcmpl=''P'' AND p.decl=''I'' AND a.class$''NOoJAp'' AND p.cnt>0 INTO CURSOR temp1
*398

Words with substantival and adverbial functions have fixed cases or case deriving methods per specific grammatical relation. The case or case method can be seen in the list of specific grammatical relations. Actual cases conform to the prescribed case well over 99%, baring some deviation like attraction or solipsism. 

Although substantival and adjectival words always have a prescribed case if they have case, 42% of all words are nondeclensional, and some of those fill those functions, even without case. 12% of substantival words and 8% of adjectival words are nondeclensional even though their case is implicit. Over 5% of articular substantivals are nondeclensional but have the declensional article to make their case explicit.

Conjunctive words are never declensional, but some adverbial words are sometimes declensinal, largely accusative. 29% of adverbial words are in grammatical relations with prescribed cases, but even there 38% of them are undeclined anyway.

Dependent words in completed sentences have the following distribution of functon
		% of words, %of words whose case is determined by grammatical relation, % unparsed
Substantival	42%	100%		12%
Adjectival		24%	100%		8%
Adverbial		20%	29%		38%
Conjunctive	13%	0%

SELECT g.case,r.acdfunc,a.descr,COUNT(*),b.cnt as casecnt,ROUND(COUNT(*)*100/b.cnt,0) as pctofcase FROM gnt g,report r,acdfunc a,temp1 b WHERE g.case=b.case AND g.report=r.report AND g.periodcmpl=''P'' AND r.acdfunc=a.acdfunc GROUP BY g.case,a.roword,r.acdfunc,a.descr,b.case,b.cnt INTO CURSOR distribution_of_acdfunc_per_case
SELECT a.dfunc,count(*),ROUND(SUM(IIF(a.case='' '',1,0))*100/COUNT(*),0) as blank FROM gnt a,report r WHERE r.report=a.report AND a.hdptr>0 AND a.periodcmpl=''P'' AND r.rcase>'' '' GROUP BY a.dfunc

Agreement/concord is the second most important purpose of case after function. Although function is the primary purpose of case, attributive and appositional case is about a third of declensional words and is determined by agreement, not function; the case method of these functions is agreement. Attributives agree in case, number, gender, but appositives agree only in case.

B. 
genitive is the only case that is also actually a grammatical relation (plus possibly vocative).

Words with case are declensional words.
In English and Greek genitive function may be expressed as an inflectional case or prepositionally with EK/of.
Latin has an ablative case somewhat different inflectionally from genitive, but Greek does not.
However some grammarians use an 8-case functional system instead of the 5-case inflectional system.

Genitive-like grammatical relations
	1.	genitive modifiers: substantival modifiers of substantival heads: genitive grammatical relations: grel=GEN (2646)
		1a. regular genitives (1583) 60% (10 reports)
		1b.	personal pronoun (1063) 40% (6 reports)
	2.	epexegetical genitive infinitives modified by TOU: substantival modifiers of substantival heads:  report=GENI/GEN2I grel=EPEX (8)
	3.	genitive modifiers: anarthrous partitive attributive prepositional modifier EK of substantival heads: report=''JGEN''	 (34)
	4. 	genitive objects: objects of prepositions (
		partitive anarthrous EK subject or DO of a verb (once APO and once PERI) with genitive object: report=SUBJ, class=P, art='' '' (4)
			(note that substantival prepositions are rearely anarthrous and anarthrous substantival prepositions in EK/APO are partitive)
		
Besides the real genitive (grel=GEN) there are three other four other genitive-like constructions
	1', N' ', N'dependent functions of adjectival class=PMoJB are ART2, acfpair=OP, dfunc=B/C   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 126, N'AJF      ', 3, N'    dependent functions of adjectival verbs exclude adjectival/substantival modifier                ', N'F', 6, N'Even adjectival verbs are like nonverbal adjectivals in excluding all adjectival/substantival modifiers/adjuncts (acfpair=Js/Zs) except ART2.
Adjectival verbs,like nonverbal adjectivals, take objects, conjunctives, and adverbial modifiers, but they also take subjects and predicate complements. Clauses also take vocatives.', N' ', N'dependent functions of adjectival verbs exclude adjectival/substantival modifier', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 127, N'AJG      ', 3, N'    anarthrous preps of intransitive/link verbs must be adverbial except EWS/MECRI                  ', N'G', 7, N'Anarthrous prepositional dependents of link or intransitive verbs must be adverbial or exceptionally EWS/MECRI may be subordinators. They may never be substantival or adjectival such as subjects, complements or attributives.
', N' ', N'anarthrous preps of intransitive/link verbs must be adverbial except EWS/MECRI  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 128, N'AJH      ', 3, N'    modifiers of finite verbs or infinitives must be adverbial or articular                         ', N'H', 8, NULL, N' ', N'modifiers of finite verbs or infinitives must be adverbial or articular         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 129, N'AJI      ', 3, N'    rules against strattling attributives on both sides of the head                                 ', N'I', 9, N'Definition: Strattling dependent coordinates means that the coordinates (kaigrp>0 and dfunc=S/J/B) (coordinates a and b of head h) occur on both sides of the head (a.gntnum2<h.gntnum2 and h.gntnum2<b.gntnum2).
Note that although conjunctions share the kaigrp with the coordinates, they are not themselves coordinates.

The specific absolute GNTGC rule  is that strattled attributive adjectives may not be coordinated 
	(Adjective is taken in the class sense. Technically it may also be taken a lexical category, including class adjectives and generic pronouns, but excluding articles, which are explicitly not coordinates, and participles, where are verbs by lexical category).
	(However there are only four coordinated class=o (SELECT * from gnt WHERE class=''o'' AND kaigrp>0 AND acfpair=''Js'')
	Two of these are asyndeton. The other two TINA J POIN gin 1PP 1:11 is part of an exceptional elliptical construction coordinating interrogative relative markers. )
	(In contrast, there are 111 coordinate adjectives to which the absolute rule applies.)
	
The general GNTGC rule is that strattled attributives may not be coordinated (i.e. any attributive coordinate constructions must be on one side of the head or the other).
	The General rule is only broken by one exception James 1:5, involving strattled attributive participles.
	
Sqlnum=1720 is doubled to enforce both the specific absolute prohibition against strattling attributive adjectives  and the general rule against strattling attributives.
Note that substantival and adverbial (and even predicate adjectival) strattling is common.


******from comment of sqlnum=1720 below:
This error (sqlnum=1720) indicates that a pre-head attributive (other than an article) has been coordinated (kaigrp>0) with a post head coordinate attributive, strattling non-article coordinates on both sides of the head. 
18Apr16

This constraint sqlnum=1720 supports both an absolute rule against strattling adjectival coordinates and a general rule against all strattling coordinate attributives (except the article).

There are no exceptions to the absolute rule.
There is only one know exception to the general rule where non-article attributives strattle the head, namely James 1:5, where the coordinate attributives are both participles.
The general rule rare exception is permitted for participles.
An interesting test case involving the attributive-appositive scale occurs in the Nicene Creed: ORATWN TE PANTWN KAI AORATWN.
Grammarians, tending to think in English rather than in Greek, generally believe that PANTWN is the head in Greek 
	(because it is in the English translation and because it has no component that could serve as a coordinate)
	and that ORATWN and AORATWN are the coordinated attributives (as they are in the English translation).
However GNTGC takes the content adjectives as heads (more important) and the contentless generic word ALL as the attributive.
This bothers English grammarians because they know that ALL would need to modify both heads.
However, GNTGC, agreeing with this requirement, has no difficulty supplying the dual modification by making PANTWN both a proximal and distal attributive.
The English grammarians of GNT work from incomplete statistical distribution knowledge of Greek coordination.
They think that Greek can coordinate two attributive adjectives (ORATWN and AORATWN), even though they already know that English may not do that.
But they are operating in ignorance of Greek coordination restrictions as shown in sqlnum=1720.
Note that even James 1:5 is not a violation of the prohibition against coordinating strattling attributive adjectives.
', N'S', N'rules against strattling attributives on both sides of the head                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 130, N'AJJ      ', 3, N'    which grammatical relations require verb type, report.svt to be decided,equative                ', N'J', 10, N'Some grammatical relations with verbal head component function require link verb heads, some require nonlink verbs and some are indifferent, as requred by report.svt=E/N/blank. (sqlnum=991)
(SELECT acdfunc,svt,count(*) FROM report WHERE hfunc=''V'' GROUP BY acdfunc,svt)
Rports with ac dependent functions (acdfunc=PRO) complement or object must be specified (svt=E/N but not blank)

For a good overview of the PN-PA-PC-OC policy, see comment under report.report=''PAS''.

This error means that a report.svt should be nonblank for this report because it is
1. acdfunc=O/R, report=WS, or report=OC, to a verbal head component function.
(see sqlnum=991)
svt is the superior verb type, either equative or not.
sele report
SELECT * from report where (acdfunc$''OR'' or report=''WS'' or report=''WC'') and hfunc=''V''
*84
', N'S', N'which grammatical relations require verb type, report.svt to be decided,equative                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 131, N'AJK      ', 3, N'    choice of dependent function (dfunc=S/J/B) as the first step in determining the                 ', N'K', 11, N'dfunc is one of the few determinants for the repderiv/repderiv2.prg that derive reports. It is very complex
', N'N', N'choice of dependent function (dfunc=S/J/B) as the first step in determining the report              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (120, 132, N'AJL      ', 3, N'    policy on nondefault functions (conversion)                                                     ', N'L', 12, N'(see syntxovervw under the five use comparison attributes)
The policies on head component function and dependent function conversion (nondefault head component function and nondefault dependent function conversion) are shown and enforced in husc.dbf and dusc.dbf under usctyp=N (nondefault).
Nondefault head component functions are described as follows.
1. Head: all lexical categories but conjunctions can have substantival head component function (be substantivized). 
2. Adjectives and adverbs may have prepositional head component function (take an object). 
3. Conjunctions sometimes have an adverbial head component function. Those are the only licensed head component function conversions. The dependent function of the head exercises no restriction on the nondefault head component function. (The former concepts of use linkage and conversion order are categorically rejected.)

Nondefault dependent functions are described as follows.
1. Prepositions and adverbs may be used as conjunctions (have conjunctive dependent function). 
	Otherwise the concept of nondefault dependent functions does not apply to organizers. 
	Their dependent functions are considered as substantivized, not nondefault. 
2. Conjunctions may be used adverbially.
3. Standard lexical categories may be used as other standard functions (Sb,Js,Jb,Bs,Bj) except substantives may never be used adjectivally by definition.

The head component function nondefault policy can also be derived from hfuncderiv3:
SELECT l.lxcat,a.* from hfuncderiv3 a,class c,lxclass l WHERE a.hclass=c.class AND c.lxclass=l.lxclass AND (l.lxcat<>UPPER(a.hfunc) OR  a.hfunc2>'' '' AND l.lxcat<>UPPER(a.hfunc2)) AND a.hfunc<>''s'' AND a.hfunc2<>''s''

In general the policy/preference in chosing the report for the head-dependent pair is to chose a report with a default head component function first,
	unless the head is substantivized by another dependent (e.g. an article)
	in which case the report with the substantival head component function is preferred if an appropriate one is available (licenced by report and reportcc).
	', N'S', N'policy on nondefault functions (conversion)                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 133, N'B        ', 1, N'hierarchy                                                                                           ', N'B', 2, NULL, N' ', N'hierarchy                                                                                           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 134, N'BA       ', 2, N'  the dependents of the periphrastic verb depend on the verbid not the finite verb                  ', N'A', 1, N'New policy as of 11Mar19
There are 38 reports with licensing attribute=report.nocmplsib whose occurrences, if verbids in a verbid pair, must not have any siblings that are complements of the head  (other than the verbid itself and its conjunct siblings, if the verbid is a complement. many verbids with nocmlsib are not complements themselves). The verbid pair acts as a unitary verb with any complements taken as dependents of the verbid, not the head.
Subjects and vocatives and interjections are dependents of the head, not the verbid. The head of modifiers of the pair is decided by proximity or agreement.

The 8 unitary reports are a subset of the 38 nocomplsib reports that also have the same subject (a.osrcptr=b.osrcptr/b.gntnum) (report.samesubj=.t.). The main unitary reports are verbid complements PERIF/PERIF of link or helping verbs.
 Unitary occurrences (gnt.gunitaryv=.t.) (28 reports) obey the rules of unitary reports for this particular occurrence, but the other nocomplsib 20 reports are sometimes unitary occurrences and somethimes not and sometimes verbid pairs and sometimes not. The unitary reports are always verbid pairs and always unitary occurrences.
 About 25%of unitary occurrences are unitary reports.  About half of verbid pairs are unitary occurrences. About half of verb pairs are verbid pairs.
 
 Related concepts: gnt.gunitaryv, report.unitaryv, report.samesubj, report.nocomplsib.


Head verbs of verbid reports with report.nocmplsib=.t. (no complement sibling) only take one complement, the verbid itself,
	(class=n/p and acfpair=OV/RV/PV) (and its conjunct siblings, if any)
	because the head verb and the complement verb act as one verbal unit.
14% of verbid pairs are nocmplsib, mostly PERIF/PERFN
Unitary verbid reports are a subset of no-complementary-sib verbid reports and of samesubj verbid reports
Complements of the nocomplsib verbid pair report to the verbid, not to its head.
Subject, vocative, interjection 
This new policy replaces the former policy that the predicate dependent reports to the (nodosib/nopred) verbid, not to the head verb.	
For example the helping verb of a periphrastic participles 
complement dependents (acfpair=OV,RV,PV) of a verb

See sqlnum=1920 for enforcement

*********** old below
The dependents of the periphrastic verb (pair) (report=PERIF & PERFN) are assigned as follows
	subject (and vocative) and VP conjunction and negative and interjection to the helping verb
	all the rest (complements/adjuncts) to the verbid (coordinating conjunctions for the verbids go with the verbids).
	
The reasons for this policy is that the verb type and predicate type are determined by the verbid, not the helping verb, and that these are a central part of syntax.
The second reason is that the dependents of a compound periphrastic depend on the verbid, not the helping verb.
A difficulty of this policy is that Leedy and Cascadia and Lexham do not follow it, and probably nobody else does and it will be jarring to the reader and it gaps up some structures jarringly.
The DR justification for doing it anyway is that nobody else does syntax justification via comprehensive QC.
(Those efforts have their own standards, (some quite inconsistent), but they are not enforced programmatically through the verbtype-predicatetype correlation constraints that I have.)
see sqlnum=273,275

Proposed modification: adjuncts below the EIS level could be swapped to the helping verb also.
Also structure gapping suggests that adverbial participles actually had subjects in the Greek mind that could apply elliptically to the clause.
Also some adverbs are virtual MCONJ and might go with the helping verb.
An even more radical policy suggestion is to have two hierarchies, the logical and the physically contiguous (less gapped).
	(18Oct18 this old proposal is being implemented in another way by justreas and its scope expanded to 8 grel, compound verbs)
Conjunctive negatives also fall in this dual hierarchy proposal (18Oct18 this old proposal is being implemented with negcptr).
The general opinion by me is that two hierarchies are too expensive and too complex (to the point of brittleness and exhaustion for both coder and student) and have more negatives than positives, and the small amount of gap shrapnel should be swallowed. (see studies.) [18Oct18 disagree.]




SELECT hdptr,report,count(*) FROM gnt WHERE report=''PER'' GROUP BY hdptr,report INTO CURSOR temp0
There are 177 periphrastic constructions

There are 17 VP with compound periphrastic verbids that have dependents.
SELECT hdptr,report,count(*) FROM gnt WHERE report=''PER'' AND gntnum in (sele hdptr FROM gnt) HAVING count(*)>1 GROUP BY hdptr,report;
	INTO CURSOR temp1

The policy of making the dependent section of the periphrastic verb dependent on the verbid is necessary (??) 
	it is highly controversial.
', N'S', N'the dependents of the periphrastic verb depend on the verbid not the finite verb                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 135, N'BB       ', 2, N'  the head is generally the nearer candidate caeteris paribus                                       ', N'B', 2, NULL, N'N', N'the head is generally the nearer candidate caeteris paribus                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (135, 136, N'BBA      ', 3, N'    trailing uncoordinated genitive takes the closest preceding noun as head                        ', N'A', 1, N'As a general rule, an uncoordinated trailing genitive (grel=GEN ) would not skip over an uncoordinated preceding noun to pick its earlier head, probably creating a structure interruption.
This policy is enforced by sqlnum=1900.
The exceptions are coded in justreas_xref as justreas=38/39

The two acceptable reasons for the exception are
1 semantic (at the discression of the coder)
2 syntactically determined by the articles (although not programmatically else these exceptions would be incorporated into the policy)
This policy was triggered by seeing semantic exception  to the general rule in Mark 2:28
', N' ', N'trailing uncoordinated genitive takes the closest preceding noun as head        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 137, N'BC       ', 2, N'  the attributive-appositive scale system                                                           ', N'C', 3, N'GC policies for deciding which partner in a case concondant modifier relation is head and whether the grammatical relation is appositive/attributive.

29Nov18 (revised and reprogrammed from scratch 19Dec19 to be noncircular and reflect the real reasons for the decisions/policies.)
Case concordant modifiers are attributive or appositive (grel=APP or acfpair=Js)
The attributive-appositive scale (gnt.attrscale) is a rating from 1 to 99, assigned largely by class, largely determines of how likely a lexeme is to be the head in an attributive or appositive relation. (see attrscale.dbf)
Class=A has attrscale=2. Class=N/O has attrscale=99. gnt.attrsjust gives the reason for which is dependent and goes on the dependent.
SELECT a.attrscale,b.attrscale,COUNT(*) from gnt a,gnt b where a.gntnum=b.hdptr and b.attrsjust=''B'' group by a.attrscale,b.attrscale

Attributives and appositives are case-concordant modifiers of a substantival head that are sometimes similar.
When two words, for example two participles or two adjectives are selected for an attributive or appositive relation, GC follows a set of policies coded in the syntxsql1.prg autopopulation routine for gnt.attrscale that decides whether the modifier is attributive or substantival and  which word plays which role, usually based on the attributive-appositive scale (97%), but with some defined exceptions listed in the attributive-appositive scale justification (gnt.attrsjust). The objective of the attrscale/attrsjust system is to make the head/dependent and attributive/appositive decisions objective, consistent, verifiable and public.

Attributives and appositives are case-concordant modifiers of substantival heads, often with the same classes; non-noun articular appositives are similar to second position attributives.
(SELECT class,acfpair,COUNT(*) FROM gnt WHERE acfpair=''Js'' OR grel=''APP '' GROUP BY class,acfpair INTO CURSOR classes_may_have_acdfunc_Js_Zs)

Attributive-appositive scale and attributive-appositive scale justificaiton are the two attributes that determine the head and dependent partners 
	of attributive and appositive relations.
(The column name attrscale actually refers to the attributive-appositive scale).

Attributive-Appositive Scale largely answers the question of which partner will be head and dependent in these two relations.
Every attributive and appositive grammatical relation (acfpair=Js and grel=APP, except articular and GENJ) in GNT needs a justification (gnt.attrsjust)  for which partner plays the head and dependent role (sqlnum=405). 
By default, this the attributive-appositive scale of the dependent cannot be lower than the attributive-appositive scale of the head,
	except for specially justified exceptions.
By default the modifier grammatical relation is attributive if possible rather than appositive.

System variables
gnt.attrscale with master attribscale.attribscale with group attribute attribute

The attributive-appositive scale usually decides which partner is attributive, but its justification is extended to appositives because the decision 
	whether the trailing concordant articular modifier is attributive or appositive often includes the same types of modifier pairs,
	even though the attributive-appositive scale plays no part in deciding the appositive head;
	therefore, attrsjust is technically a misnomer for the justification for appositives, but a natrual extension of attributives.


Scope policies for which GNT rows get attrsjust (mainly all attributive and appositive): 
', N' ', N'the attributive-appositive scale system                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 138, N'BD       ', 2, N'  general head licensing by hlemrepsem                                                              ', N'D', 4, N'Reports with report.rl=H/B have every h.lemma and d.semfunc in hlemrepsem.dbf and every occurrence of that report in GNT must have a semfunc and h.lemma that is licensed by hlemrepsem.
It is a very broad head licensing provision/system for a quarter of the reports, largely substantival and never conjunctive.
Although hlemrepsem head licensing is broad, head licensing is hardly limited to hlemrepsem. 
Many lemmas and reports are limited and licensed by various type codes.', N'S', N'general head licensing by hlemrepsem                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 139, N'BE       ', 2, N'  licensing lemma-report-semfunc combinations by lemrepsem                                          ', N'E', 5, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 140, N'BF       ', 2, N'  licensing all report-semfunc combinations by repsemfunc                                           ', N'F', 6, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 141, N'BG       ', 2, N'  licensing complements subordinates of a verb                                                      ', N'G', 7, NULL, N' ', N'licensing complements subordinates of a verb                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (141, 142, N'BGA      ', 3, N'    Once a DOSUN head verb, always a DOSUN head verb, except for good justification                 ', N'A', 1, N'Statement of the challenge of correctly coding the accusative near the infinitive.
Accusative dependents of infinitives are common and variable.
SELECT dfunc,grel,MIN(class),MAX(class),COUNT(distinct class),COUNT(*),MIN(art),MAX(art) FROM gnt WHERE case=''A'' AND hclass=''n'' GROUP BY dfunc,grel INTO CURSOR accus_grel_dep_of_infin
SUBJ									211
DO										372
pred OCJ,PCJE,PCJN,OCS,PCS		86
A										135
BSUBS, CIR							37

To make accusatives near infinitives even more complex, the head verb (matrix verb, sometimes helping verb) 
	of the infinitive may also have 7 accusative grels which may also be near the infinitive:
DO, SUBJ,OCS-OCJ, BSUBS-CIR, A
SELECT b.dfunc,b.grel,MIN(b.class),MAX(b.class),COUNT(distinct b.class),COUNT(*),MIN(b.art),MAX(b.art) FROM gnt b,gnt n ;
	WHERE b.hdptr>0 AND b.senp=b.senp AND b.hdptr=n.hdptr AND b.case=''A'' AND n.class=''n'' AND b.hclass$''fnp''GROUP BY b.dfunc,b.grel INTO CURSOR accus_grel_dep_of_matrix_verb


If this large number of grel and connections is not already complex enough, 
	the accusative near the infinitive is often ambiguous and could serve as either subject of the infinitive or DO of the matrix verb.
	(this subject sameness is identified by the gntnum of the DO/SUBJ and the osrcptr of the infinitive; different from report.unitaryv.)
This ambiguous status may be coded as DOSUN or SUBJO depending on whether it is closer to the infinitive or matrix verb; default=DOSUN.
Also the DOSUN must have a strictly active transitive verb while the SUBJO may be passive or not transitive.

DEFINITION
report=DOSUN/SUBJO is a direct object of a transitive verb which is also the subject of a sibling infinitive (with grel=IDN/NC/NB),
	for example, "allow them to do it."
The SUBJA with the infinitive is implied (as otherels), but not explicitly identified in the proximal hierarchy,
	and is not qualified for the distal hierarchy,
	and is not explicitly added into otherels
		because it is fully identified by a comparison of  osrcptr on the infinitive.
The hdptr of DOSUN points to the head verb of the infinitive, not to the infinitive itself.
As of 10Nov18 the relevent constraints are sqlnum=1096, 1659, 1671, 1868. Older constraints were removed.

Policy 1 CODING POLICY. codpolnum=83
	If it is obvious to a coder that an accusative object plays both the DO of the head verb and SUBJA of its infinitve,
	and the positioning or semantics allow
		then the DOSUN report and hdptr are preferred over the SUBJA.
			(And srcptr on the infinitive must reflect this samesubject)
	Note that this policy cannot be enforced by programmatic constraints.
Policy 2
	If a verb once becomes a DOSUN licensing verb in gnt, it is entered as such into hlemrepsem.dbf
	(This fact is inforced under the general hlemrepsem licensing requirement sqlnum=1632)
Policy 3 CODING POLICY
	If a DOSUN-licensing verb takes generic DO that matches the subject of its infinitive, that DO must be DOSUN specifically (see sqlnum=1659)
Policy 4 (no separate codpolnum, see conclusion below)
	As a general rule, DOSUN licensing verbs do not take infinitives with SUBJA,
		unless they show clearly different osrcptr, or have syntactical markings like the infinitival subordinator.
	Exceptions must be coded in exapproved.comment under sqlnum=1671
	Considerations of  the clear semantic type or juxtaposition type override and take precedence over the DOSUN rule.
	As of 14Jan16 there are 6 exceptions and 15 DOSUN taking verbs, taking 25 DOSUN objects.
	There are 160 SUBJA in completed sentences, but only 87 of them are not report=NBVW (the infinitival subordinator).
	There are 32 lexemes that have grandchild subja (other than through NBVW), occurring in 80 VP.
	Therefore, considering the relative frequencies of the two populations (DOSUN and SUBJA without NBWV), the picture emerges that
		The frequent population (SUBJA) is only three times the size of the special population (DOSUN)
		and the head verbs are only double.
The conclusion is that policies 1 and 2 above are good policies for consistent coding to avoid arbitrary constructions, 
	but the existence of two distinct populations of head verbs in hlemrepsem is quite week, especially since there is cross-over.	
	The requirement for written validation in exapproved is valid to enforce consistency.
	The concept of the dosun-licensing verb should be left at the hlemrepsem.report level and not elevated into a teachable concept for GNTGC to burden students with low-value categories.
	
SELECT * from hlemrepsem WHERE report=''DOSUN''
SELECT * from gnt WHERE ''DOSUN''$report
SELECT a.* from gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.gntnum=c.hdptr AND a.lxclass=''V'' AND c.report=''SUBJA''
SELECT * from gnt WHERE report=''SUBJA'' and periodcmpl=''P'' INTO CURSOR temp11
SELECT a.* from gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.gntnum=c.hdptr AND a.lxclass=''V'' AND c.report=''SUBJA'' AND b.report<>''NBVW'' INTO CURSOR temp13
SELECT DISTINCT a.gntnum from gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.gntnum=c.hdptr AND a.lxclass=''V'' AND c.report=''SUBJA'' AND b.report<>''NBVW'' INTO CURSOR temp13
80
SELECT DISTINCT a.lemma from gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.gntnum=c.hdptr AND a.lxclass=''V'' AND c.report=''SUBJA'' AND b.report<>''NBVW'' INTO CURSOR temp13
32', N'S', N'Once a DOSUN head verb, always a DOSUN head verb, except for good justification                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (141, 143, N'BGB      ', 3, N'    the generic DO of a DOSUN licensing verb must specifically have report=DOSUN                    ', N'B', 2, NULL, N'S', N'the generic DO of a DOSUN licensing verb must specifically have report=DOSUN                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (141, 144, N'BGC      ', 3, N'    as a general rule, DOSUN licensing verbs do not allow SUBJA                                     ', N'C', 3, NULL, N'S', N'as a general rule, DOSUN licensing verbs do not allow SUBJA                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (133, 145, N'BH       ', 2, N'  distal dependents                                                                                 ', N'H', 8, N'9Feb19
In addition to the normal proximal syntactical hierarchy indicated by the GNT selfjoin a.gntnum=b.hdptr,
	dependents of conjuncts are often shared as shared (distal) dependents of the conjunct siblings of the head of the dependent.
This is non-hierarchical relation.
While distal dependency is hierarchical in the sense of having a distal dependent and a distal head,
	it is extra-hierarchical in the sense of a single dependent having both 1 proximal head and 1 or more distal heads;
	i.e. the distal head-dependent relations are real but not hierarchical in the sense of having only one head per dependent.
The distal dependent relations are used to identify an inobtrusive implicit elliptical supply of dependents.
A typical example is the lone explicit subject of a compound predicate (compound VP) with conjunct verbs,
	where the subject is shared by all or some subset of the conjuncts.
The same may occur for the DO so that each of the verb may be transitive even though there is only one explicit DO
	(the rest are implicit/elliptical/distal)
Theoretically a row could be supplied elliptically for the distal DO/SUBJ,
	but this is unnatural,
	and it violates GNT GC policy to supply dependents generally,
		especially if they can be signalled with distal relations
	(Generally elliptical supply is only used if it is required as a head to indicate some explicit grammatical relation.)
A very common use of distal dependencies are the initial article that modifies each of the other conjucts distally.
This fact then gets coded in the gnt.art/artp status of the word as articular or anarthrous in various ways.
The distal dependency relations are indicated via gnt.distldep/distlhd,
	based on a completed coordinate construction with the proper kaigrp/kairep coding,
	and made explicit in corresp.prox=2/3 as autogenerated by syntxsql1.prg,
	and validated by syntxsql.dbf.
	
Coding rules for distldep=1/2/3 and gnt.distldhd=2/3
1. every proximal dependent of one conjunct (kaigrp>0) that is to be taken as a distal dependent of ALL the other conjunct siblings is coded with gnt.distldep=''1''
2. every proximal dependent of one conjunct ( kaigrp>0) that is to be taken as distal dependent of a SUBSET of the other conjunct siblings is coded with gnt.distldep=2, and the subset with kaigrp>0 that are to be distal heads are coded with distlhd=2.
Rarely the distldep/distlhd=3 if there is more than one different distal subset of conjuncts taking different distal dependents.
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (145, 146, N'BHA      ', 3, N'    distal and proximal head-dependent relations together in corresp.dbf                            ', N'A', 1, N'All distal and proximal head-dependent relations are stored in corresp.dbf autogenerated by syntxsql1.prg
The regular proximal relations have corresp.prox=1 (one head gntnum per dependent subgntnum).
The distal relations have corresp.prox=2/3 (see codes.colnam=PROX).
Corresp.dbf is used inplace of the simple proximal a.gntnum=b.hdptr in many syntxsql constraints because it extends the number of dependents that a head take.
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (145, 147, N'BHB      ', 3, N'    otherels.dbf giving alternate reports                                                           ', N'B', 2, N'Otherels is a file that has two purposes
1. othereltyp=D (distal) these distal relations have a different report in corresp than the report on the proximal relation for this dependent.
2. othereltyp=A/S these additional or substitute head-dependent relations are suggestions of additional elliptical relations that could be supplied (but are not) or substitute reports under alternate interpretations that are possible. Neigher of these relations become part of corresp.dbf the way othereltyp=D do.
SELECT a.* FROM otherels a WHERE a.othereltyp$''AS'' AND exist (SELECT c.gntnum FROM corresp c WHERE a.gntnum=c.gntnum AND a.subgntnum=c.subgntnum)
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 148, N'C        ', 1, N'referencing                                                                                         ', N'C', 3, N'sele j.gntnum,j.bkchapvers,j.class,a.class,b.class,j.report from gnt a,gnt j,corresp c,gnt b,corresp d where a.gntnum=c.gntnum AND j.gntnum=c.subgntnum AND j.fpair=''Js'' AND j.report<>''JPPOS'' AND j.gntnum2>a.gntnum2 AND b.gntnum=d.gntnum and j.gntnum=d.subgntnum AND j.gntnum2<b.gntnum2 into cursor temp1', N' ', N'referencing                                                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (148, 149, N'CA       ', 2, N'  srcptr and refrel reference to QEOS                                                               ', N'A', 1, N'

15Jun2011
SELECT a.class,b.refrel,b.anaclass,MIN(b.lemma),MAX(b.lemma),count(*),MIN(b.gntnum),sum(IIF(b.lemma=''QEOS'',1,0)) as sumqeos FROM gnt a,gnt b WHERE a.lemma=''QEOS '' AND a.gntnum=b.srcptr GROUP BY a.class,b.refrel,b.anaclass
EPITH
GREFN
MCOPY
MORIG
OANAN
SUBJG
SUBJE
SUBJG
SUBJN


1. There is only one MORIG with lemma=QEOS, gntnum=633
2. all MCOPY with lemma=QEOS have srcptr=633. 
All anaclass=N and lemma=QEOS are either refrel=MCOPY or MORIG, and have srcptr=633.
As far as I am concerned, most singular masculine lemma=QEOS should be coded MCOPY and have srcptr=633, because they are not really local, and seldom refer to a different god.
It is apparent that this is the case already.
SELECT gnt
BROWSE LAST FOR lemma=''QEOS '' AND numb=''S'' AND gend=''M'' AND refrel<>''MCOPY''
The only word with lemma=QEOS that does not have MCOPY is the one MORIG, and one EPITH for Satan in 2C2:4.
It will be the responsibility of the coder to identify any other QEOS that does not refer to God Almighty.

3. All anaclass=G with srcptr to lemma=QEOS have refrel=EPITH or GREFN.
This is appropriate. It is up to the coder to chose where it is a known epithet for God or a generic reference.

4. All anaclass=O to srcptr with lemma=QEOS have refrel=OANAN because QEOS is a named noun.

5. All anaclass=V to srctpr with lemma=QEOS have refrel=SUBJN because QEOS is a known named noun, not a generic noun.
', N'N', N'srcptr and refrel reference to QEOS                                                                 ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (148, 150, N'CB       ', 2, N'  conditions required for referencing completion of a period                                        ', N'B', 2, N'REFCMPL =R 
*31Mar19

gnt/period.refcmpl (reference completed for the period) means that this period has passed the minimum checks of refcmpl.prg (unscheduled utility) for the individual period. It does not necessarily mean that there are no referencing errors for this period. refcmpl.prg autopopulates the rows of the period with refcmpl=R for the period if the minimal checks are passed (gnt.refcmpl is technically nonnormalized, intherited from period.refcmpl) and syntxsql1 spreads it to period.dbf.

Gnt/period.refcmpl=R are not maintained and do not need such maintenence directly. If they become invalid, they are not programmatically reversed. However, as of 31Mar19, the reference validations that reside in syntxsql.dbf and that are performed by refrel.prg (unscheduled utility) will be accumulated into one gnt-wide referencing validation program (unscheduled utility) refcmpl2.prg. 

It is assumed that if a period passes the stricter refcmpl2.prg validation, then it is also reference complete (a lesser but official status). It is possible for changes to be made to a period that would make its former refcmpl=R status invalid (IF refcmpl were rerun for that period). However,. even if refcmpl.prg were rerun and that were detected, the refcmpl status is not downgraded by refcmpl.prg. Instead, the expected system programmer response is to keep fixing errors detected by refcmpl.prg, refcmpl2.prg, syntxsql1/2.prg and refrel.prg and to keep rerunning those programs until the errors are gone, at which point the gnt/period.refcmpl=R status will become valid again.

The Mar19 reference project involves the new goal of completing referencing (refcmpl=R) for every completed sentence (periodcmpl=P) and thus replace sqlnum=407 and 660 with a new one that considers period.periodcmpl=P and period.refcmpl=blank an error. The current status is that 
1529 of the completed periods are also reference completed. The other aspect of the Mar19 referencing project is to move all the refrel.prg validations into refcmpl2.prg.

Note that refcmpl is for subjects  of verbs and substantival pronouns, but not for adverbial reference (gnt.refadv) or discourse.
SELECT dfunc,grel,acfpair,report,COUNT(*),MIN(semfunc),MAX(semfunc),COUNT(distinct semfunc) FROM gnt WHERE refadv>0 GROUP BY dfunc,grel,acfpair,report
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 151, N'D        ', 1, N'discourse                                                                                           ', N'D', 4, N'Discourse is one of the four major sections of GNT GC
	1 syntax (hierarchy)
	2 grammatical relations
	3 referencing
	4 discourse
	
Discourse is direct, indirect or extended (spilling from one sentence onto subsequent sentences.
There may be up to four levels of discourse within discourse.
Discourse intends to identify the extent of all discourses (from one word to several chapters) and the discourse control word (verb) and the speaker or thinker. The extended discourse (eqptr>0 on independent structures) is only partly done for completed periods (periodcmpl=P) and there is no way to test the percent completion and there is no way to test which periods cannot have discourse.

see syntxsqlovervw under discourse.
see also filnam=DISC, DISCSTRUHD, DISCTYP2', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (151, 152, N'DA       ', 2, N'  discourse validations                                                                             ', N'A', 1, N'30Apr19
There is a dispute about GC policy on relative clauses being indirect discourse.
sqlnum=382 and 1828 say that report.frclaustyp=QS  and claurep.claurep=SID,SIDAG,QID,RIDR,RDOAID.', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 153, N'E        ', 1, N'semantic function                                                                                   ', N'E', 5, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (153, 154, N'EA       ', 2, N'  semantic relations (grouping of semantic functions)                                               ', N'A', 1, N'There are 70 semantic relations and only 60 grel.
Semantic relations (repsemfunc.srel)=report.grel for nonadverbials in repsemfunc.dbf
	but are grouped along semantic (semfunc) lines for adverbials
	in such a way as to cross grel boundaries,
	making srel somewhat more intuitive as grammatical relation labels for the diagram than grel.', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 155, N'F        ', 1, N'verbal unit diagrams                                                                                ', N'F', 6, NULL, N' ', N'sectioning                                                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (155, 156, N'FA       ', 2, N'  2 verbs per line (head colored, dependent uncolored)                                              ', N'A', 1, N'A line has 2 verbs if 
	the 2 sections, head and dependent, are adjacent (one, both or neither may be divided)
	and the (uncolored) subordinate section is TERMINAL, (the head section is colored.)
	and the terminal section is not cut off by another verb (i.e. it fits entirely on the one line with the two verbs) (but note that the head section may have a foreign detachment,
	and if the subordinate terminal VP is not SHARED, (shared  should not be included on the same line with its head, because it essentially serves several heads in parallel. see AC19:38)
	and either
		the terminal section is the only terminal section of that head section
			(but the terminal section is not encorporated in the head line if it is parallel, having the same report as other dependent subsecitons)
		or the terminal section is a subject or complement and the others are adjuncts (distinctly less intimate)
		or the divided head section completely wraps one and only one of the undivided terminal (dependent) sections. (see Ac19:4
Note that the new color rules for sectioning with 2 verbs per line were worked out 18Jun2011 with 1J 5 (see directory rhematic_sectioning).
If two verbs appear on one line, one is always colored and one is always not.
The color scheme uses a three color rotation to avoid confusion and interference.
The difference between colored and uncolored (black) is head and dependent section.
But there is NO difference between colors. One color does not dominate another.
The color has three pruposes: to identify hierarchy, to identify the verb of the home and foreign detachment, to identify continuity for long (wraparound) lines 
	(a potential wrapar is colored, even if it is undivided.)


', N'N', N'2 verbs per line (head colored, dependent uncolored)                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (155, 157, N'FB       ', 2, N'  2 verbs per line (proposed exception for periphrastic)                                            ', N'B', 2, N'Periphrastic verbid should be put on a line with its helping verb, even if it has dependents. It is more intimate than subject/complement.
Another anomaly occurs.
The dependent line is indented one instead of two, as if it were dependent on the finite verb, not the verbid.
This looks good when there is only one verbid. But when there are more than one, the system has to be abandoned.
I am uncomfortable with this proposed policy because it misrepresents (covers over) the actual subordination policy and practice.
While the policy of making the dependent section of the periphrastic verb dependent on the verbid is necessary (??) 
	it is highly controversial.
	
', N'N', N'2 verbs per line (proposed exception for periphrastic)                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (155, 158, N'FC       ', 2, N'  2 verbs per line (alternative proposed gray scale/color)                                          ', N'C', 3, N'In this alternative secioning bold,color system (see 1J3),
	the only time color is used is for sections with foreign detachments, and only the verb is colored on the home line.
	(however, this may be unsustainable if there is more than one home division on the home line? or should they too just be bolded? yes probably.)
Otherwise, when two sections can both be put on the same line, no matter how intermingled they are, the head line is bold.
In this system, the bold is abandoned for finite verbs.
1J3 has only one foreign detachment, 1 letter.
Rom 6 has only 4 foreign detachments of 5 words. Likewise Rom 2.

Even in Hebrews, there is only 4
I think this will be the standard.
The colors start with blue each sentence. A second color (rare) in the same sentence will be red.
Now the only purpose of color is foreign detachments.
The two-verb policy is set to minimize the number of foreign detachments.', N'N', N'2 verbs per line (alternative proposed gray scale/color)                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 159, N'G        ', 1, N'supplying ellipsis (under what conditions)                                                          ', N'G', 7, N'26Feb19
The elliptical type is gnt.eljust.
1	nominal 62% eljust=NOMNL
		(all supplied ellipsis with verbtype=e are nominal but some of these have eljust=CLONE/IDOU)
2	clone 28% (must be from the sentence or nearby) 
		(supplied because of 2 parallel sets of dependents that need two heads because they refer to different persons/entities in context)
		(all clones are dual function (2SETS/PARLL and gnt.edualfunc were eliminated as redundant) 
3	specialized (IDOU, DEI, DEUTE, SALUT,PARAKALEW) 7%
		(DEI and PARKL are both used to make infinitive fragments into main clauses)
4	notes 3% (the complex justification for supplying the elliptical node is given in notes.dbf)

gnt.ellips is a switch parallel to eljust to indicate elliptically supplied rows in GNT. 
Its 5 values and the values of gnt.point3 are technical and enforced but not important for GC users.
gnt.point2 points to the lemma source of the ellipsis
	which is in context for eljust=CLONE
	but may be a semantic lemma source for ellips=3 (poin2 points to a semantic lemma source, not lexically exact)

gnt.point3 the pars7 parsing source

SELECT b.eljust,b.ellips,COUNT(*) FROM gnt b,gnt a WHERE a.gntnum=b.point2 AND a.lemma=b.lemma GROUP BY b.eljust,b.ellips

elliptical fields: gnt.eljust/ellips/point1/point2/rn, notes.eljust, erel.dbf, report.negellip (apparently not used in report but insyntxsql)', N' ', N'supplying ellipsis (under what conditions)                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (159, 160, N'GA       ', 2, N'  the two-element (two-component) ellipsis policy for the compound node                             ', N'A', 1, N'25Feb19 It is assumed that any elliptical supply row in GNT (with ellips>'' '') that has eljust=CLONx is supplied because there are two sets of dependents in the structure that need separate heads because they refer to two different persons or entities in the context. In the older eljust system, there were eljusts like 2SETS or PARLL, but these were all subsumed under eljust=''CLONE/CLON2/CLON3.

As a general rule the cloned (elliptical) heads have two dependents. Ellipsis and coordination are both brachiology and if there is only one dependent the brachiology is often solved by coordinaiton. Syntxsql.sqlnum=17 checks this general rule. Exceptions are allowed and are stored under exapproved.sqlnum=17

1Feb12
The compound node.
The most common reason for supplying the ellipsis (row in gnt with ellips>'' '') (eljust=2SETS) is to subdivide a explicit structure into two (or more) structures where each subdivision/subgroup would have more than one component. Normally there is already a conjunction floating in the mix somewhere. Now the head is DUPLICATED, or virtually duplicated (same lemma), and the conjunction now coordinates the actual word and the elliptical node conjunct siblings.
In the Reed-Kellogg diagram, this is accomplished with a non-hierarchical structure node, but the FG tree and CS tree do not tollerate proximal non-hierarchy.
There are three options to deal with this common situation (involving brachyology).
1. the DR Syntax method/policy (an "elliptical supply" word-row in gnt with ellips>'' '', justified by the 2-component/element policy, CALLED a compound node
2. a new NAMELESS compound node ROW is introduced.
3. a 1-digit subgroup column is invented (for all siblings/dep-component-heads)
The defect of 3 is that it is structural but cannot be represented in the tree.
The defect of 2 is that it is identical to 1 but without a name.
The best policy is use 1 and to CALL the 2-element supplies compound nodes.

', N'S', N'the two-element (two-component) ellipsis policy for the compound node                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (159, 161, N'GB       ', 2, N'  supplying the elliptical finite verb to make WS into a subordinator of a finite                   ', N'B', 2, N'There are three main types of WS: report=WSVx, WSTx, and SCONJ (whre x stands for minor variants).
In WSTx and SCONJ, WS is terminal and is the dependent of the structure it appears to relate to (its would-be complement).
(SCONJ is a subordinator, dependent of a finite verb, but WSTx is not:
	SELECT a.* from gnt a,gnt b WHERE a.class=''f'' AND a.hdptr=b.gntnum AND b.report=''WST''
	SCONJ is used with finite verb heads (except report=WSTF for WS OTI), and WST is used for others. see sqlnum=1731.
	
But WSVx takes a (dependent) complement with report=''WC''.

', N'S', N'supplying the elliptical finite verb to make WS into a subordinator of a finite adverbial clause    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (159, 162, N'GC       ', 2, N'  the terminal ellipsis policy                                                                      ', N'C', 3, N'Ordinarily terminal elllipses are not used or permitted.
The implicit terminal dependent remains implicit and may be explained in notes.
This is most common for DO of transitive verbs.
Such elliptical parent-child pairs are sometimes distal and supplied in corresp; they may also be supplied in otherels with othereltyp=S
The usual reason for adding exceptional terminal ellipses is because some construction requires it.
It usually helps resolve tight semantic dual use also.
If, contrary to the general rule, some terminal ellipsis needs to be added,
	it must have eljust=NOTES and the verse notes muse contain the justification in the comment section where a.gntnum=n.elgntnum.
see sqlnum=1664
', N'S', N'the terminal ellipsis policy                                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (159, 163, N'GD       ', 2, N'  the nominal clause and predicate position adjectives/pronouns                                     ', N'D', 4, N'A few adjectives or adjectival pronouns are predicate position attributives (lexeme.predpos=P/B, pred or both pred and attrib).
Normally the sequence ATTRIB, ARTICLE, NOMINTAITVE-NOUN (=JAS) or ASJ, identifies a nominal clause in which the organizer node ESTIN is tacitly understood.
The adjective is not attributive but  is said to be in the predicate position. Even if the verb ESTIN is explicit (such as JEAS or ASEJ, not elliptical, the adjective/pronoun is still said to be in the predicate position.
However, If the JAS/SAJ sequence occurs with a predicate position, it is never an implicit clause. It is always a substantival structure and J is attributive.
However, the predicate position lexeme can still be predicate if the link verb is explicit.
The rule, enforced in sqlnum=1055, is that the predpos=P/B lexeme can never be made predicate by supplying the verb.

sele a.* from gnt v,gnt a,lexeme l where v.gntnum=a.hdptr and a.acfpair=''RV'' AND a.lemma=l.lemma AND a.lexart=l.lexart AND l.predpos$''PB'' and v.ellips>'' '' into cursor temp1

In contrast, the ordinary attributive position adjectives regularly require the ellipsis to be supplied
sele v.eljust,l.predpos,a.* from gnt v,gnt a,lexeme l where v.gntnum=a.hdptr and a.acfpair=''RV'' AND a.lemma=l.lemma AND a.lexart=l.lexart AND not l.predpos$''PB'' and v.ellips>'' '' into cursor temp1

This is a very trivial result since it only applies to  3 PNJ that are predpos. Many predpos are PNS.
SELECT a.ellips,b.acfpair,l.predpos,b.art,b.* from gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND b.lemma=l.lemma AND b.lexart=l.lexart AND l.predpos>'' '' AND b.hfunc=''V'' AND b.caseder=''N'' AND b.acfpair$''RV,PV''
', N'S', N'the nominal clause and predicate position adjectives/pronouns                                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (159, 164, N'GE       ', 2, N'  three conditions for independent fragments without ellipsis                                       ', N'E', 5, N'Elliptical supply coding policy: the only independent fragments that are tolerated generally as indicated by semfunc are
1 anacoluthon ANACO
2 discourse answers or questions, ANSWR, CNFRM, DISCQ
3 exclamation EXCLM
Otherwise, the syntax coder should supply the most obvious main verb needed to eliminate the independent fragment and create grammatical sentence
	in such a way that provides class and case-appropriate grammatical relations to the occurring words in the elliptical sentence.
	 
This error indicates that some other kind of independent fragment has been left in a completed sentence without supplying the ellipsis to make the sentence grammatically complete.
Here are examples of elliptical elliptical supplies, other than nominal or clone, created in GNT in order to avoid independent fragments.
SELECT * FROM gnt WHERE ellips>'' '' AND eljust$''NOTES,STRIK ''  AND hdptr=0
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 165, N'H        ', 1, N'structure gaps and interruptions (hyperbation)                                                      ', N'H', 8, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (165, 166, N'HA       ', 2, N'  gaps in articular phrases                                                                         ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (165, 167, N'HB       ', 2, N'  ungapped structures                                                                               ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (165, 168, N'HC       ', 2, N'  no sib verb interruptor between verb and VP start                                                 ', N'C', 3, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 169, N'I        ', 1, N'toc roword order policy                                                                             ', N'I', 9, NULL, N' ', N'toc roword order policy                                                                             ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (169, 170, N'IA       ', 2, N'  toc roword for aphtyp1/aphtyp                                                                     ', N'A', 1, N'The modifier order for aphtyp (sequence of modifiers of the articular phrase) is JSBC exceptionally, not the usual SJBC.

Normally the order policy is SJVPBC (particularly SJBC for dependent function), and aphtyp is a series of dfunc.
However, the majority of articular phrases are article-only, which is adjectival. The article-only needs needs to come first. So it works better to place the adjectival modifiers before the substantival modifiers.
', N'S', N'toc roword for aphtyp1/aphtyp                                                                         ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 171, N'J        ', 1, N'semfunc                                                                                             ', N'J', 10, NULL, N' ', N'semfunc                                                                                             ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (171, 172, N'JA       ', 2, N'  semfunc is the same on subordinator clause and its subordinator                                   ', N'A', 1, N'The semfunc should be the same (paired) on the subordinate clause and subordinator conjunction (report=QCONJ/SCONJ), if a.semfunc>'' ''.
a.semfunc will be nonempty if a.report has report.reqsemfunc=R.
', N'S', N'semfunc is the same on subordinator clause and its subordinator                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 173, N'K        ', 1, N'morphology                                                                                          ', N'K', 11, NULL, N' ', N'morphology                                                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 174, N'KA       ', 2, N'  lexeme                                                                                            ', N'A', 1, NULL, N' ', N'lexeme                                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (174, 175, N'KAA      ', 3, N'    negative lexeme                                                                                 ', N'A', 1, N'There are 26 negative lexemes in lexeme.dbf with lexeme.negmo=O/M
If the negative starts with O, negmo=O
If the negative starts with M, negmo=O', N' ', N'negative lexeme', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (175, 176, N'KAAA     ', 4, N'      negative mood                                                                                 ', N'A', 1, N'All negative lexemes have a negative mood, either lexeme.negmo=O or M depending on whether the negative mood is indicative or nonindicative. There are 26 negative lexemes, all starting with O or M. They are adjectives, adverbs, particles and conjunctions.

All negative word occurrences in GNT have gnt.negmo=O or M (depending on the negative mood). All non-negative words have negmo=blank.  Gnt.negmo is redundant since it is inherited from lexeme.dbf. It has been populated once and does not need to be validated.
', N' ', N'negative mood  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (174, 177, N'KAB      ', 3, N'    the difference between AUTOS and AUTOU, between class=O and o                                   ', N'B', 2, N'3April AUTOS with class=o has one of 3 conditions: case=N, dfunc=J, artp=A, otherwise it is AUTOU with class=O.
*The complete discriminating SQL between AUTOS and AUTOU would be:
SELECT * FROM gnt WHERE lemma=''AUTOS '' and NOT (case=''N'' OR dfunc=''J'' OR artp=''A'') OR lemma=''AUTOU '' AND (case=''N'' OR dfunc=''J'' OR artp=''A'')
see sqlnum=892
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 178, N'KB       ', 2, N'  lexical category verses function                                                                  ', N'B', 2, NULL, N' ', N'lexical category verses function                                                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (178, 179, N'KBA      ', 3, N'    if simplex is adjective, compound mlexeme/lexeme must be adjective unless upper                 ', N'A', 1, N'15Sep14
This policy requires the whole simplex family to be adjectives (except proper names) if the simplex is an adjective.
(Note that a noun simplex may have an adjectival compound lexeme.)
The policy recognizes that all nouns could be coded as class=J (generic nomen) in accordance with the Thrax principle of the nomen class.
It was particularly modivated by the SOFOS family (SOFOS, ASOFOS, FILOSOFOS) that had three mslxdecl per semantic simplex.
Eliminating this one 3-mslxdecl sslemma-ssart allowed mslxdecl1/mslxdecl2 to be normalized up the lexeme chain from lexeme.dbf to ssmpl.dbf.
It will be noted that this policy entailed some Gramcord class changes from noun to adjective.
Some of these changes were authorized by Bauer (where Gramcord had made Bauer adjectives into nouns if he said they were only used substantivally in the Bauer literature).
Gramcord was inconsistent in sometimes using form class and sometimes not.
German works on Greek Grammar are more consistent regarding class than English works because Genran classes are much more apt to be invariant (like Greek classes) than English classes,
	which frequently degenerate into mere contextual function.
	


', N'S', N'if simplex is adjective, compound mlexeme/lexeme must be adjective unless upper case                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (178, 180, N'KBB      ', 3, N'    the difference between lxclass=S/J of pronominal classes O/o                                    ', N'B', 2, N'3April AUTOS with class=o has one of 3 conditions: case=N, dfunc=J, artp=A, otherwise it is AUTOU with class=O.
*The complete discriminating SQL between AUTOS and AUTOU would be:
SELECT * FROM gnt WHERE lemma=''AUTOS '' and NOT (case=''N'' OR dfunc=''J'' OR artp=''A'') OR lemma=''AUTOU '' AND (case=''N'' OR dfunc=''J'' OR artp=''A'')
see sqlnum=892', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 181, N'KC       ', 2, N'  requirement for morphological simplex                                                             ', N'C', 3, NULL, N' ', N'requirement for morphological simplex                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (181, 182, N'KCA      ', 3, N'    declensional class simplexes                                                                    ', N'A', 1, NULL, N' ', N'declensional class simplexes                                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (182, 183, N'KCAA     ', 4, N'      each morphological simplex must have unique mdecl,dbtype,mstrunk                              ', N'A', 1, N'mslxdecl, a lexeme property, is the mlxdecl of class=NOoJA lexemes/mlexemes, but it is blank for participles since they are not lexical.
mstrunk=trunk for class=NOoJA but trunk for ppart=1 and aug=blank for verbs.
dbtype is btype for class=NOoJA but blank for verbs.

The unique attributes per PK requirement is enforced in the creation routine in morphchain.prg:
SELECT mslemma,mart,mslxdecl,sslemma,ssart,mscjug,msvstemiw,dbtype,mstrunk,lxclass,'' '' msupplet,0000000000 as cnt,;
	0000 as uk1msmpl,uk1ssmpl,uk1pi FROM parsedinfl WHERE mslemml=''L'' ORDER BY mslemma,mart,mslxdecl INTO dbf msmpl

', N'S', N'each morphological simplex must have unique mdecl,dbtype,mstrunk                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (181, 184, N'KCB      ', 3, N'    verb simplex                                                                                    ', N'B', 2, NULL, N' ', N'verb simplex                                                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 185, N'KCBA     ', 4, N'      each morphological simplex has unique ptrunk per ppart                                        ', N'A', 1, NULL, N'S', N'each morphological simplex has unique ptrunk per ppart                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 186, N'KCBB     ', 4, N'      each morphological simplex has unique trunk per ppart-aug                                     ', N'B', 2, NULL, N'S', N'each morphological simplex has unique trunk per ppart-aug                                           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 187, N'KCBC     ', 4, N'      each morphological simplex must have unique cjug per ppart                                    ', N'C', 3, NULL, N'S', N'each morphological simplex must have unique cjug per ppart                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 188, N'KCBD     ', 4, N'      each morphological simplex must have unique mscjug,msvstemiw                                  ', N'D', 4, NULL, N'S', N'each morphological simplex must have unique mscjug,msvstemiw                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 189, N'KCBE     ', 4, N'      each morphological simplex must have unique ptcslemma per ptcdomain                           ', N'E', 5, NULL, N'S', N'each morphological simplex must have unique ptcmslemma per ptcdomain                                 ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 190, N'KCBF     ', 4, N'      each morphological simplex must have unique ppslemma per ppart                                ', N'F', 6, NULL, N'S', N'each morphological simplex must have unique ppmslemma per ppart                                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 191, N'KCBG     ', 4, N'      justification for separating morphological simplex with higher principal part                 ', N'G', 7, N'The policy for morphological simplexes (msmpl.mslemma) with higher principal parts (ppart<>1) is that they may only be created if there is already a ppmslemma in sslemma that has a different cjug or ptrunk, since no msmpl may have two cjug or ptrunk in the same ppart.

This error indicates that some mslemma has been created in a sslemma that does not have such a primary ppmslemma. Remember the two ppmslemma do not need to reside in the same lexeme, only in the same simplex.

Currently there are 34 (out of 4053) such higher-ppart msmpl (the hits of the constraint sqlnum=1533)  comprizing less than 5% of verb occurrrences
sele msvstemiw,* from parsedinfl where mslemml=''L'' AND ppart>''1'' AND NOT msvstemiw$''R  ,F  '' AND sslemma+ppart in (sele mslemma+ppart FROM parsedinfl WHERE ppslemml=''L'') into cursor temp1

Here is the list of them with their dual cjug/ptrunk showing that each of the pairs always differs by at least one of the two discriminating factors
SELECT a.mslemma,b.sslemma,a.cjug,b.cjug,a.ptrunk,b.ptrunk,a.ppmslemma,b.ppmslemma from parsedinfl a INNER JOIN parsedinfl b ON a.mslemml=''L'' AND a.ppart>''1'' AND NOT a.msvstemiw$''R  ,F  '';
	AND a.sslemma=b.mslemma AND a.ppart=b.ppart AND b.ppslemml=''L''
BROWSE LAST FOR cjug_a=cjug_b AND ptrunk_a=ptrunk_b

', N'S', N'justification for separating morphological simplex with higher principal part                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (184, 192, N'KCBH     ', 4, N'      justification for separating out present alternate morphological simplex(the ppa              ', N'H', 8, N'no morphological simplex may have more than one root/ppvstem in any ppart.
However a semantic simplex may have more than one ppvstem in any part.
A semantic simplex may have more than one root in any ppart except 1.
Every potential alternative in ppart=1 may not become an alternative if the root differs from the primary msmpl.
This (a root difference in ppart1) is the dividing cirterion for requiring a new ssmpl to be created.
Wikipedia under ancient Greek suppletives puts PWLEW as a suppletive with PIPRASKW, but this is illogical. The two verbs have root differences in ppart=1.
There are many synonyms with root differences. They are not suppletives, because suppletives keep their root differences for different ppart, not within one ppart, except occasionally in higher pparts.

', N'S', N'justification for separating out present alternate morphological simplex(the ppart=1 suppletive rule', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (181, 193, N'KCC      ', 3, N'    each lexical simplex has 1 primary morphological simplex (same lemma) and 0-m al                ', N'C', 3, NULL, N'S', N'each lexical simplex has 1 primary morphological simplex (same lemma) and 0-m alternates            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 194, N'KD       ', 2, N'  verb                                                                                              ', N'D', 4, NULL, N' ', N'verb                                                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (194, 195, N'KDA      ', 3, N'    transitive voice and verb type coding compatibility                                             ', N'A', 1, NULL, N'S', N'transitive voice and verb type coding compatibility                                                 ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (194, 196, N'KDB      ', 3, N'    conjugations                                                                                    ', N'B', 2, NULL, N' ', N'conjugations                                                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (196, 197, N'KDBA     ', 4, N'      every cjug-pars7 has exactly 1 back+termin                                                    ', N'A', 1, NULL, N'S', N'every cjug-pars7 has exactly 1 back+termin                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (196, 198, N'KDBB     ', 4, N'      every mscjug-part1 has exactly 1 cjug                                                         ', N'B', 2, N'SELECT mscjug,ppart FROM parsedinfl GROUP BY mscjug,ppart HAVING count(distinct cjug)>1', N'S', N'every mscjug-part1 has exactly 1 cjug', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (196, 199, N'KDBC     ', 4, N'      mscjug =cjug+cjug+cjug for ppart=1,2,3                                                        ', N'C', 3, NULL, N'S', N'mscjug =cjug+cjug+cjug for ppart=1,2,3                                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 200, N'KE       ', 2, N'  standard inflections                                                                              ', N'E', 5, NULL, N' ', N'standard inflections                                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 201, N'KEA      ', 3, N'    each lexeme,mlexeme,ppsublexeme,ptcmlexeme have exactly 1 STANDARD inflection                   ', N'A', 1, N'Every one of the 8 lemma types has at least one standard form per pars7
sele pars7,lemma from parsedinfl where not empty(lemma) group by lemma,pars7 having max(stdl)<''S''
sele pars7,sslemma from parsedinfl where not empty(sslemma) group by sslemma,pars7 having max(stdl)<''S''
sele pars7,mlemma from parsedinfl where not empty(mlemma) group by mlemma,pars7 having max(stdm)<''S''
sele pars7,mslemma from parsedinfl where not empty(mslemma) group by mslemma,pars7 having max(stdm)<''S''
sele pars7,ppmslemma from parsedinfl where not empty(ppmslemma) group by ppmslemma,pars7 having max(stdm)<''S''
sele pars7,ppmlemma from parsedinfl where not empty(ppmlemma) group by ppmlemma,pars7 having max(stdm)<''S''
sele pars7,ptcmlemma from parsedinfl where not empty(ptcmlemma) group by ptcmlemma,pars7 having max(stdm)<''S''
sele pars7,ptcmslemma from parsedinfl where not empty(ptcmslemma) group by ptcmslemma,pars7 having max(stdm)<''S''

The 4 non-simplex lexeme/sublexeme have exactly one standard per lemma/pars7
sele pars7,lemma,lexart,sum(IIF(stdl=''S'',1,0)),count(distinct stdl),MIN(stdl),MAX(stdl) from parsedinfl where not empty(lemma) group by lemma,lexart,pars7 having sum(IIF(stdl=''S'',1,0))<>1
sele pars7,mlemma,mart,sum(IIF(stdm=''S'',1,0)),count(distinct stdm),MIN(stdm),MAX(stdm) from parsedinfl where not empty(mlemma) group by mlemma,mart,pars7 having sum(IIF(stdm=''S'',1,0))<>1
sele pars7,ppmlemma,sum(IIF(stdm=''S'',1,0)),count(distinct stdm),MIN(stdm),MAX(stdm) from parsedinfl where not empty(ppmlemma) group by ppmlemma,mart,pars7 having sum(IIF(stdm=''S'',1,0))<>1
sele pars7,ptcmlemma,sum(IIF(stdm=''S'',1,0)),count(distinct stdm),MIN(stdm),MAX(stdm) from parsedinfl where not empty(ptcmlemma) group by ptcmlemma,mart,pars7 having sum(IIF(stdm=''S'',1,0))<>1
sele pars7,ppmslemma,ssart from parsedinfl where EMPTY(lxprefix) and not empty(ppmslemma) and stdl=''S'' group by ppmslemma,ssart,pars7 having count(*)>1

The GNTGC has a system of simplex lemmas but no system of simplex inflections. There is not even a field for simplex inflections in general.

However, these sql show the confusion of parsedinfl for simplexes.
This shows that 15% of  inflections have no simplex inflection:
SELECT mslemma,mart,pars7 FROM parsedinfl GROUP BY mslemma,mart,pars7 HAVING NOT EMPTY(MIN(lxprefix+lxsuffix))
*3348
SELECT mslemma,mart,pars7 FROM parsedinfl GROUP BY mslemma,mart,pars7
*20814
There are three systems of inflections (ntword, mword, stword). A parsedinfl.smplxword could easily be created, but it is unnecessary because the simplex lemmas are enough to classify everything.

*failed attempts to group inflections (pars7) by simplexes (not allowed)
sele pars7,sslemma,ssart,sum(IIF(stdl=''S'',1,0)),count(distinct stdl),MIN(stdl),MAX(stdl) from parsedinfl where not empty(sslemma) group by sslemma,ssart,pars7 having sum(IIF(stdl=''S'',1,0))<>1
sele pars7,sslemma,ssart,sum(IIF(stdl=''S'',1,0)),count(distinct stdl),MIN(stdl),MAX(stdl) from parsedinfl where not empty(sslemma) and EMPTY(lxprefix) group by sslemma,ssart,pars7 having sum(IIF(stdl=''S'',1,0))<>1
sele pars7,mslemma,mart,sum(IIF(stdm=''S'',1,0)),count(distinct stdm),MIN(stdm),MAX(stdm) from parsedinfl where not empty(mslemma) group by mslemma,mart,pars7 having sum(IIF(stdm=''S'',1,0))<>1
sele pars7,sslemma,ssart,sum(IIF(stdl=''S'',1,0)),count(distinct stdl),MIN(stdl),MAX(stdl) from parsedinfl where EMPTY(lxprefix) and not empty(sslemma) and lxclass=''V'' group by sslemma,ssart,pars7 having sum(IIF(stdl=''S'',1,0))<>1

', N'S', N'each lexeme,mlexeme,ppmlexeme,ptcmlexeme have exactly 1 STANDARD inflection per ppart7          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 202, N'KEB      ', 3, N'    each lexeme has exactly one lexically standard inflection per parsing category                  ', N'B', 2, NULL, N'S', N'each lexeme has exactly one lexically standard inflection per parsing category                      ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 203, N'KEC      ', 3, N'    each GNT word has exactly 1 morphological and standard form(lstword,mstword)                    ', N'C', 3, N'SELECT DISTINCT lemma,lexart,pars7 FROM parsedinfl WHERE NOT EMPTY(lemma) and lxclass=''V'' INTO CURSOR temp1
*26491
SELECT * from temp1 WHERE NOT lemma+lexart+pars7 in (sele+lemma+lexart+pars7 WHERE stdl=''S'' FROM parsedinfl)
SELECT DISTINCT sslemma,ssart,ntword,lstword FROM gnt INTO CURSOR nt2lstword
19088

SELECT DISTINCT lemma,lexart,ntword,lstword FROM gnt INTO CURSOR nt2lstword
19088
SELECT ntword from gnt GROUP BY ntword HAVING count(distinct lstword)>1
21
SELECT lemma,lexart,ntword FROM nt2lstword GROUP BY lemma,lexart,ntword HAVING count(*)>1
12
SELECT DISTINCT lemma,lexart,ntword,lstword,pars7 FROM gnt INTO CURSOR nt2lstword
*20271
SELECT lemma,lexart,ntword,pars7 FROM nt2lstword GROUP BY lemma,lexart,ntword,pars7 HAVING count(*)>1
*0
', N'N', N'each GNT word has exactly 1 morphological and standard form(lstword,mstword)                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 204, N'KED      ', 3, N'    every standard word in GNT has exactly 1 matching standard word in parsedinfl                   ', N'D', 4, N'SELECT a.ntword,a.sslemma,a.ssart,pars7,MIN(b.stdl+'' ''+a.lstword),MAX(b.stdl+'' ''+a.lstword) from gnt a,parsedinfl b WHERE a.ntword=b.mword AND a.pars7=b.pars7 AND a.lemma=b.lemma GROUP BY a.ntword,a.sslemma,a.ssart,pars7 HAVING count(distinct a.lstword)>1
SELECT a.ntword,a.sslemma,a.ssart,a.pars7,MIN(b.stdl+'' ''+a.lstword),MAX(b.stdl+'' ''+a.lstword) from gnt a,parsedinfl b WHERE a.ntword=b.mword AND a.pars7=b.pars7 AND a.lemma=b.lemma GROUP BY a.ntword,a.sslemma,a.ssart,a.pars7 HAVING count(distinct a.lstword)>1
', N'S', N'every standard word in GNT has exactly 1 matching standard word in parsedinfl                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 205, N'KEE      ', 3, N'    mlemma,mslemma are all standard (stdm=S). lemma,sslemma are standard (stdl=S) ex                ', N'E', 5, N'All morphological lemmas and their lemmas are morphologically standard (stdm=''S'')
	SELECT stdm,count(*),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE mlemml=''L'' GROUP BY stdm

All lemmas and their lexemes are semantically standard (stdl=S) except two, EXANISTJMI and KATEFISTJMI, which are morphologically standard (stdl=M)
	SELECT stdl,count(*),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE lemml=''L'' GROUP BY stdl
	These have morphological lemmas EXISTANW and KATEFISTANW, and all their inflections belong to thost two morphological lexemes, by the chance of the GNT text,
		although the MI forms occur elsewhere.
	But only lexemes with members in the NT can be semantically standard (stdl=S) in GNTGC.

All prophological simplexes are morphologically standard (stdm=''S'')
SELECT stdm,count(*),MIN(mslemma),MAX(mslemma) FROM parsedinfl WHERE mslemml=''L'' GROUP BY stdm

All sslemmas and their simplexes are semantically standard (stdl=S) except MIMNjSKW, which is stdl=''M''
	SELECT stdl,count(*),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE sslemml=''L'' GROUP BY stdl
	MIMNjSKW is a simplex only, not a lexeme, because the lexeme is passive MIMNjSKOMAI and a standard prefixless lemma =sslemma.
	
	
SELECT lemma,mlemma,lexart,mart,mword,pars7,sslemma,ssart,lemml,mlemml,stdl,ppart,count(*),sum(cnt),sum(lstcnt) FROM parsedinfl WHERE lxclass=''V'' AND NOT EMPTY(lemma) AND NOT EMPTY(mlemma) GROUP BY lemma,mlemma,lexart,mart,mword,pars7,sslemma,ssart,lemml,mlemml,stdl,ppart INTO CURSOR temp1

SELECT b.stdl as stdll,a.* from temp1 a,temp1 b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND b.lemml=''L'' INTO CURSOR temp2
SELECT stdl,stdll,count(*),MIN(mlemma),MAX(mlemma) FROM temp2 GROUP BY stdl,stdll


SELECT b.stdl as stdll,a.* from temp1 a,temp1 b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND b.lemml=''L'' and b.stdl=''M'' INTO CURSOR temp3


There are only 10 exceptions where variants ', N'N', N'mlemma,mslemma are all standard (stdm=S). lemma,sslemma are standard (stdl=S) except 3              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 206, N'KEF      ', 3, N'    the morphological & lemma base parsedinfl contains all GNT words (stdl for non-s                ', N'F', 6, N'SELECT * from gnt WHERE class>'' '' AND NOT ntword+sslemma+pars7 in (sele mword+sslemma+pars7 FROM parsedinfl)', N'N', N'the morphological & lemma base parsedinfl contains all GNT words (stdl for non-standard variants)   ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 207, N'KEG      ', 3, N'    each of the 8 lexemes in parsedinfl has a head lemma                                            ', N'G', 7, NULL, N'S', N'each of the 8 lexemes in parsedinfl has a head lemma                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 208, N'KEH      ', 3, N'    each of the 8 lemmas in parsedinfl has mword=lemma                                              ', N'H', 8, N'SELECT * from parsedinfl WHERE lemml=''L'' AND mword<>lemma OR mlemml=''L'' AND mword<>mlemma;
	OR sslemml=''L'' AND mword<>sslemma OR mslemml=''L'' AND mword<>mslemma;
	OR pplemml=''L'' AND mword<>ppmlemma OR ppslemml=''L'' AND mword<>ppmslemma;
	OR ptclemml=''L'' AND mword<>ptcmlemma OR ptcslemml=''L'' AND mword<>ptcmslemma
', N'N', N'each of the 8 lemmas in parsedinfl has mword=lemma                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 209, N'KEI      ', 3, N'    semantic standard infl per pars7 must come from primary from mlexeme if possible                ', N'I', 9, N'This error indicates that a morphologically standard non lemma was added in an alternate mlexeme to the parsedinfl lexican that was not semantically standard (stdl=M). This is a rare condition (only 4 legitimate inflections). Additionally there is no matching inflection in the primary mlexeme. Under these conditions, the alternative morphologically standard inflection should also become the semantically standard inflection (stdl=S).
', N'S', N'semantic standard infl per pars7 must come from primary from mlexeme if possible                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (200, 210, N'KEJ      ', 3, N'    the standard form of a nonstandard form shares pars7,mlemma,ptrunk,mscjug,eldecl                ', N'J', 10, NULL, N'S', N'the standard form of a nonstandard form shares pars7,mlemma,ptrunk,mscjug,eldecl,lxprefix           ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 211, N'KF       ', 2, N'  morphological lexeme requirements per principal part                                              ', N'F', 6, NULL, N' ', N'morphological lexeme requirements per principal part                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 212, N'KFA      ', 3, N'    mslemma_ppart_has_uniq_ptrunk                                                                   ', N'A', 1, N'The domain of the csmpl-ppart-ptrunk is less than a morphological verb(lxprefix+csmpl) (because it is confined to one ppart) but extends laterally for the ppart over all verbs of the (morphological) simplex (csmpl).
The constraint states that in each simplex domain (csmpl-ppart) there is a unique ptrunk (except for occasional second ptrunks signalled by the switch secptrunk>'' '')
This is a remarkable result. It emphasizes the dominance and unity of the simplex and the peripheral status of the individual verb with its prepositional prefix.

The actual significance of the constraint is demonstrated by observing the rate of ptrunk seception.

SELECT count(*) FROM gnt WHERE lxclass=''V''
	28815
SELECT count(*) FROM gnt WHERE lxclass=''V'' AND secptrunk>'' ''
	337		just over the 1% level of secondary ptrunks within the csmpl-ppart domain.
Essentially the ptrunk as such tends to entails the csmpl and ppart.
SELECT ptrunk FROM gnt WHERE lxclass=''V'' GROUP BY ptrunk
	1988
SELECT ptrunk FROM gnt WHERE lxclass=''V'' HAVING count(distinct csmpl+ppart)>1 GROUP BY ptrunk
	233  almost 90% of the ptrunk are unambiguous. and most ambiguity is due to using the same ptrunk for 2 ppart.

ppart-ptrunk is generally related closely to pparthdwd
SELECT pparthdwd FROM gnt WHERE lxclass=''V'' GROUP BY pparthdwd
	3586
SELECT pparthdwd FROM gnt WHERE lxclass=''V'' GROUP BY pparthdwd HAVING count(distinct csmpl+ppart)>1
	12
So pparthdwd predicts the csmpl-ppart at well over the 99% level.
', N'S', N'mslemma_ppart_has_uniq_ptrunk                                                                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 213, N'KFB      ', 3, N'    mslemma_matches_ptrunk_for_ppart_1                                                              ', N'B', 2, N'This error indicates that the ptrunk of ppart1 does not match the mslemma, a violation of the general policy that they must match.
However there are exceptions for EIMI due to the I trunk, and for PARAPIPTW  since the mscjug is with mlexeme=EPESA but the lexeme itself is described by PARAPIPTW in KOINE even though the present form does not happen to occur in the NT sample.
(see lexemev.comment for lemma=PARAPIPTW for reasons for this violation.)

ptrunk only exists for lxclass=V
The form of sslemma matches ptrunk for ppart=1
The form of ptrunk matches trunk for aug=blank (unaugmented)
trunk always matches iword.

However this says nothing about the morphological relation between sslemma and the other 5 ppart.
Or with non-verbs.

The practice of tying the supletives (different root not merely different tense stem) together or not
	was quite erratic by Gramcord. I followed Gramcord anyway.
I started to sort it out in Ptrunk, but it is a huge job.

Note 23Feb22
sqlnum=572,616,859 look suspiciously identical and probably 2 of them should be made obsolete.
572 looks broader in the into name, but is misnamed because the sql content does not address nonverbs.', N'S', N'mslemma_matches_ptrunk_for_ppart_1                                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 214, N'KFC      ', 3, N'    each_mslemma_ppart_aug_has_uniq_trunk                                                           ', N'C', 3, N'constraint sqlnum=576 is a conflation of 570 and 575.
The constraint  says that excluding secaug and sectrunk, the sslemma-ppart domain will have only one ptrunk and one augmented trunk within the ppart (aug=a means mood=I and tens=I/A/L).  It is a powerful generalization in  that it describes the simplex, not just the lexeme (with its prefix). Conjugation is not a relevent factor because that applies to the termin, not the trunk.

The power of the general rule is seen by the relative infrequency of the exceptions

SELECT count(*) FROM gnt WHERE lxclass=''V''
   28815
SELECT count(*) FROM gnt WHERE lxclass=''V'' AND NOT EMPTY(secaug+sectrunk)
   376  exceptions at the 1.3% level.
   

', N'S', N'each_mslemma_ppart_aug_has_uniq_trunk                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 215, N'KFD      ', 3, N'    each_mslemma_ppart_has_uniq_cjug                                                                ', N'D', 4, N'This may be the same as codpolnum=38
Generally, each sslemma-ppart domain has a unique conjugation.
Inflections from Additional conjugations are marked as such with secjug>'' ''
To some extent there is a tradeoff between whether an exceptional inflection should be coded as a secondary conjugation or as a termination exception. The criterion for exception is low frequency and lack of pattern of forms.

The power of this general rule lies in an assessment of the level of exceptions.

SELECT count(*) FROM gnt WHERE lxclass=''V''
   28815
SELECT count(*) FROM gnt WHERE lxclass=''V'' AND NOT EMPTY(secjug)
   423  exceptions at below the 2% level.

', N'S', N'each_mslemma_ppart_has_uniq_cjug                                                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 216, N'KFE      ', 3, N'    mslemma_ppart1_musthave_uniq_trunk                                                              ', N'E', 5, N'Note Oct14: REDUNDANT This rule was the original rule for deciding when a second msmpl needed to be split off from ssmpl. However that policy was obviously superseded later by a more general rule, expressed in sqlnum=576, that each mslemma-ppart-aug of ALL mlexemes has a unique trunk. Therefore, although this sql is conceptually important, it is technically redundant.

1Rule number 1 for establishing the simplex for a verb (mslemma) and which inflections belong to it.
Each simplex verb (mslemma) needs at most one ptrunk in the first principle part (ppart=1).
Converse: if verb (lemma) has two ptrunks in the first principle part, it gets two mslemma''s.
Corellary: secptrunk must be empty for ppart=1.

Here are some examples of semantic lexemes that needed two morphological lexemes merely because of a variation in the present stem, in order to comply with the rule requiring the sslemma to conform to the actual form of the present trunk.
SELECT lemma,MIN(sslemma),MAX(sslemma) FROM gnt WHERE ppart=''1'' AND aug='' '' GROUP BY lemma HAVING count(distinct trunk)>1

This particular requirement is necessary to even have the verbal sslemma simplex. Otherwise, the sslemma could drift vaguely. The standards for when the semantic simplex/lexeme was broken into morphological simplex/lexeme would be argitrary and unpredictable. And the standard for the verbal sslemma is necessary for having an objective sslemma at all.

Note 23Feb22
sqlnum=572,616,859 look suspiciously identical and probably 2 of them should be made obsolete.
572 looks broader in the into name, but is misnamed because the sql content does not address nonverbs.', N'S', N'mslemma_ppart1_musthave_uniq_trunk                                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 217, N'KFF      ', 3, N'    mslemma_mustmatch_trunk_for_ppart_1                                                             ', N'F', 6, N'This sql was split off from sqlnum=585 24Jan11 in the utf8 project when the morphological verb simplex ssmpl was created so that sslemma could be a unique simplex umbrella for lexeme.dbf

6Nov12 This sqlnum=859 is possible the same as sqlnum=572 for mslemma and trunk/ptrunk.', N'S', N'mslemma_mustmatch_trunk_for_ppart_1                                                                 ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 218, N'KFG      ', 3, N'    pplemma_mustmatch_prefix_trunk_for_ppart_124                                                    ', N'G', 7, N'Although this sql looks gangly, it is actually very useful for making the principal part form (ppmlemma) conform to prefix-trunk.
DANEIZW is an exception because the lemma has 2 forms (I and EI) and the instances are done one way (by everybody) and the lemma is done the other.
EPEIMI is irregular in forming the lemma with I-ellision and the instances with no elision.
EIMI meaning go is irregular in that its trunk is I but its lemma is lengthened to EI.
A small amount of crasis occurs in the consonant-characteristic fifth principal parts like GEGRAPTAI, obscuring the trunk.


', N'S', N'ppmlemma_mustmatch_prefix_trunk_for_ppart_124                                                        ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 219, N'KFH      ', 3, N'    ppslemma_sslemma_has_min_1mword_with_ppslemml_eq_L                                              ', N'H', 8, N'This error indicates that a parsed inflection inflection in parsedinfl claims to belong to a particular principal part simplex (ppmslemma>'' '') but there is no such mword in parsedinfl that is marked as a principal part simplex lemma (ppslemml=L)

ppslemml=L is the UK of the subset of parsedinfl that serves as the source  table from which ppsmpl is extracted by morphchain. Essentially it is simply a fuller, parsed version of ppsmpl.dbf. For the converse of UKNUM=19, see sqlnum=975', N'S', N'ppmslemma_sslemma_has_min_1mword_with_ppslemml_eq_L                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 220, N'KFI      ', 3, N'    ptcslemma_btype_has_min_1mword_with_ptcslemml_eq_L                                              ', N'I', 9, N'''6''$LEMMAID is the UK of the subset of parsedinfl that serves as the master table of ptcsmpl. Essentially it is simply a fuller, parsed version of ptcsmpl.dbf. For the converse of UKNUM=21, see sqlnum=977', N'S', N'ptcmslemma_btype_has_min_1mword_with_ptcslemml_eq_L                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 221, N'KFJ      ', 3, N'    msmpl with higher ppart only occurs if ssmpl already has ppsmpl in that ppart wi                ', N'J', 10, N'The policy for morphological simplexes (msmpl.mslemma) with higher principal parts (ppart<>1) is that they may only be created only if there is already a ppmslemma in sslemma that has a different cjug or ptrunk, since no msmpl may have two cjug or ptrunk in the same ppart.

Definitions:
perfect ssmpl (does not have ppart=1) (only 3 OIDA, EOIKA, EIWQA) all the rest except foreign have ppart=1)
	SELECT * from ssmpl WHERE sslxclass=''V'' AND NOT sslemma+ssart in (sele sslemma+ssart FROM parsedinfl WHERE ppart=''1'')
normal verbal ssmpl has ppart=1 where sslemma=mslemma
	SELECT * from ssmpl WHERE sslxclass=''V'' AND sslemma+ssart in (sele mslemma+mart FROM parsedinfl WHERE ppart=''1'')
', N'S', N'msmpl with higher ppart only occurs if ssmpl already has ppsmpl in that ppart with other cjug/ptrunk', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 222, N'KFK      ', 3, N'    mslemma_mart_ppart_has_only1_ppslemma                                                           ', N'K', 11, NULL, N'S', N'mslemma_mart_ppart_has_only1_ppmslemma                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 223, N'KFL      ', 3, N'    primary mslemma per sslemma contains MI mslemma or second aorist if there is one                ', N'L', 12, N'GNTGC policy is to make the second aorist belong to the primary mslemma of the sslemma (mlemma of the lemma)because the second aorist should be definitional to the lexeme/ssmpl if it exists since the second aorist is the root form. There are 36 simplexes with second aorist, and several of them have a first aorist with the same trunk as the second aorist, like EIPA. In these cases, the first aorist is derived from the second aorist. PIPTW is the only exception, where the second aorist is derived from the first aorist with the SA tense sign. See lexemev.comment under lemma=''PIPTW''.
', N'S', N'primary mslemma per sslemma contains MI mslemma or second aorist if there is one (except PIPTW)     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 224, N'KFM      ', 3, N'    primary semantic simplex defined as the one that has same lemma as morphological                ', N'M', 13, N'primary semantic simplex defined as the one that has same lemma as morphological simplex
sslemma=mslemma is primary msmpl
sslemma<>mslemma is secondary msmpl
', N'P', N'primary semantic simplex defined as the one that has same lemma as morphological simplex', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 225, N'KFN      ', 3, N'    primary msmpl per ppart is more frequent than alternate as a general rule (with                 ', N'N', 14, N'The alternate msmpl should have less occurrences than its primary in the same ppart.

In stead of being enforced in syntxsql, this general rule is enforced right below because it takes 2 SQL''s.
Note that the SQL validation constraint involves a preexisting exception table LARG-ALTJUST

SELECT a.sslemma,a.mslemma,a.ppart,a.msvstemiw,count(*) FROM parsedinfl a,gnt b WHERE b.ntword=a.mword AND a.pars7=b.pars7 AND a.sslemma=b.sslemma AND a.lxclass=''V'' GROUP BY a.sslemma,a.mslemma,a.ppart,a.msvstemiw INTO CURSOR temp21
*2235
SELECT a.cnt,a.msvstemiw,b.* from temp21 a,temp21 b WHERE a.mslemma=a.sslemma AND a.sslemma=b.sslemma AND b.mslemma<>b.sslemma AND a.ppart=b.ppart AND a.cnt<b.cnt AND NOT b.mslemma+b.ppart in (sele mslemma+ppart FROM larg_altjust) into cursor not_in_approved_exceptions

', N'P', N'primary msmpl per ppart is more frequent than alternate as a general rule (with a few notable exce  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (211, 226, N'KFO      ', 3, N'    alternates per ppart must have a primary for that ppart (policy of filling out p                ', N'O', 15, N'This policy requires a ppmslemma in the primary msmpl for every ppmslemma in the ssmpl. The primary msmpl must be as full as it can be, even if it means splitting the alternate ppvstem over the primary and alternate.
Another way of saying it is that a ppmslemma may not occur in an alternate msmpl ppart if that ppart is vacant in the primary msmpl,
	in other words every alternate ppart must be a ppart duplicate of a primary ppart.
	 ', N'S', N'alternates per ppart must have a primary for that ppart (policy of filling out primary pparts to max', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 227, N'KG       ', 2, N'  declension                                                                                        ', N'G', 7, NULL, N' ', N'declension                                                                                          ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (227, 228, N'KGA      ', 3, N'    each declension-subdeclension has unique termin per numb-case                                   ', N'A', 1, NULL, N'S', N'each declension-subdeclension has unique termin per numb-case                                       ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (227, 229, N'KGB      ', 3, N'    each eldecl-gend has unique decl-subdecl                                                        ', N'B', 2, NULL, N'S', N'each eldecl-gend has unique decl-subdecl                                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 230, N'KH       ', 2, N'  the five inflectional morphemes                                                                   ', N'H', 8, N'GNTGC has developed a unique set of trunk-morphemes (subparts) of the inflection: prefix, trunk, back, termination, post-component, in contrast with the traditional stem morphemes of the inflection: prefix, augment, stem, ending, with some submorphemes such as theme and tense sign. While this departure will naturally immediately strike the morphologist as radical and arbitrary and unnecessary and cause dismissal and rejection, the GNTGC system does not supplant the stem-ending system. It merely supplements it. And it is superior to the stem morphology system of suffix modifications for the purpose for which it was designed. 
Purpose of the GNTGC trunk-morphemes
In coine some lexemes have more than one conjugation or declension. Then the semantic lexeme (all the inflections have the same meaning) is broken into morphologicl lexemes.
Consider BOUN and BOOS, accusative and genitive inflections of the lexeme BOUS, with second and third declensions. Obviously these two inflections of the same lexeme cannot belong to the same morphological lexeme, even though they may have the same theoretical stem. BOUS is a semantic lexeme with two morphological lexemes, acccording to the basic morphological criteria that each morphological simplex has a unique declension and trunk.

The basic goal of trunk morphemes is to have morphological simplexes with a unique declension and conjugation and unaugmented trunk per principal part
	where each conjugation and declension has a unique ending per parsing category (tense, voice, mood, person, number, gender, case).
To accomplish this, GNTGC needs to
1. develop an objective and exhustive system of conjugation and declension
2. develop an objective and exhustive system of lexemes and simplexes.
To do this, GNTGC needs to break the inflections into a morpheme system with the maximum transparency. Ideally the morphemes would be actual divisions of the inflection, not theoretical ones.
For example the stem of AJR is AER, which is visible in accusative AERA, but not visible as such in the nominative AJR. So since AER is not a subpart of every inflection of the lexeme, the claim that it is all one lexeme is only theoretical, based on stem-morphemes.  The morphemes are A-JR and A-ER-A (trunk-back-termination). The trunk is the initial part of the simplex inflection (after the prefix) that is constant in all inflections of the declensional word (or all inflections of verb within a principal part). The termination (termin) is the final part that is constant for all inflections of that conjugation/declension accross lexemes for any particular parsing category. The back is the interface between the common trunk (per lexeme) and the common termin per declension/conjugation and parsing category. Surprisingly the back is regular, like the termin. It is classified by backtype, which is analogous to the way termin is classified by conjugation or declension (cjug or subdecl). 
The back is the part (morpheme) of regular third declension lexeme inflection (decl=O) that is between the trunk (common to the lexeme) and the termination (common to the conjugation/declension for the parsing category). It is the euphony part where they merge, but takes an altered form in the nominative singular (btype=M/N) and dative plural (btype=D). The original generic back type (which would be part of the stem) has btype=G. The back=MEN which is part of the middle/passive participle does not undergo euphony per number-gender-case, but is still also between the common trunk per ppart and the common termin per cjug/subdecl-case-numb-ppart (or mscjug-case-numb-gend-ppart) (btype=1, decl=1/2).
The fifth GNTGC morpheme, POSTCOMP, extremely rare, is merely for three lexemes TADE, TOIOSDE and OSTIS, where a part follows the inflected termin, so that the common termin can be isolated.




 


', N' ', N'the five inflectional morphemes                                                                     ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (230, 231, N'KHA      ', 3, N'    prefix                                                                                          ', N'A', 1, NULL, N' ', N'prefix                                                                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (230, 232, N'KHB      ', 3, N'    trunk                                                                                           ', N'B', 2, NULL, N' ', N'trunk                                                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (230, 233, N'KHC      ', 3, N'    back                                                                                            ', N'C', 3, N'The back is the part (morpheme) of regular third declension lexeme inflection (decl=O) that is between the trunk (common to the lexeme) and the termination (common to the conjugation/declension for the parsing category). It is the euphony/syncopation part where they merge, but takes an altered form in the nominative singular (btype=M/N) and dative plural (btype=D). The original generic back type (which would be part of the stem) has btype=G (generic unmodified). The back=MEN which is part of the middle/passive participle does not undergo euphony per number-gender-case, but is still also a back because it is between the common trunk per ppart and the common termin per cjug/subdecl-case-numb-ppart (or mscjug-case-numb-gend-ppart) (btype=1, decl=1/2). The third place where a back occurs is in feminine subdecl=1s/1x of the 3-1-3 participle.

The stem of AJR is AER, which is visible in accusative AERA, but not visible as such in the nominative AJR. So since AER is not a subpart of every inflection of the lexeme, the claim that it is all one lexeme is only theoretical, based on stem-morphemes.  The morphemes are A-JR and A-ER-A (trunk-back-termination). The trunk is the initial part of the simplex inflection (after the prefix) that is constant in all inflections of the declensional word (or all inflections of verb within a principal part). The termination (termin) is the final part that is constant for all inflections of that conjugation/declension accross lexemes for any particular parsing category. The back is the interface between the common trunk (per lexeme) and the common termin per declension/conjugation and parsing category. Surprisingly the back is regular, like the termin. It is classified by backtype, which is analogous to the way termin is classified by conjugation or declension (cjug or subdecl). 

The attributes/columns of back (the morpheme) are bype, backdomain (the determinants), and backexcep

Just as each cjug/subdecl have one termin per cjug-pars7-ppart or per subdecl-pars7 (except for termexcep)
	so each btype has one back per backdomain (except the uncommon backexcep)
*SELECT a.mlxdecl,a.subdecl,a.termexcep,a.nstreas,a.backexcep,a.class,count(*),a.btype,a.backdomain,a.back,b.back,a.termin,MIN(a.mword),MAX(mword),n.lstword,count(distinct a.sslemma),a.pars7 FROM parsedinfl a INNER JOIN backs b ON a.btype=b.btype AND a.backdomain=b.backdomain AND a.backexcep>'' '' AND a.btype>'' '' LEFT OUTER JOIN nt2stword n ON a.mword=n.ntword AND (a.pars7=n.nt2stpars7 OR EMPTY(n.nt2stpars7)) GROUP BY a.mlxdecl,a.subdecl,a.termexcep,a.nstreas,a.backexcep,a.class,a.btype,a.backdomain,a.back,b.back,a.termin,a.pars7,n.lstword INTO CURSOR backexcep_view
5Apr17 obsolete now because nt2stword.dbf is gone.

It is true that a table could be developed with backdomain, back, class as outputs:
SELECT mlxdecl,gend,case,numb,class,count(*),btype,backdomain,back,backexcep from parsedinfl WHERE btype>'' '' GROUP BY mlxdecl,gend,case,numb,class,btype,backdomain,back,backexcep INTO CURSOR mlxdeclback
with UK=mlxdecl+gend+case+numb+btype
*SELECT mlxdecl,gend,case,numb,btype,backexcep FROM mlxdeclback GROUP BY mlxdecl,gend,case,numb,btype,backexcep HAVING count(*)>1

SELECT mlxdecl,gend,case,numb,class,count(*),btype,backdomain,back from parsedinfl WHERE btype>'' '' AND backexcep='' '' GROUP BY mlxdecl,gend,case,numb,class,btype,backdomain,back INTO CURSOR mlxdeclback2
SELECT a.mlxdecl,b.mlxdecl,a.btype,b.btype,a.* from parsedinfl a,mlxdeclback2 b WHERE a.class$''NJop'' AND a.mlxdecl=b.mlxdecl AND a.gend=b.gend AND a.case=b.case AND a.numb=b.numb AND a.class=b.class AND EMPTY(a.backexcep) AND a.btype=b.btype AND a.back+a.backdomain<>b.back+b.backdomain
', N' ', N'back                                                                                                ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (230, 234, N'KHD      ', 3, N'    termin                                                                                          ', N'D', 4, NULL, N' ', N'termin                                                                                              ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (230, 235, N'KHE      ', 3, N'    postcomp                                                                                        ', N'E', 5, NULL, N' ', N'postcomp                                                                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 236, N'KI       ', 2, N'  parsing                                                                                           ', N'I', 9, NULL, N' ', N'parsing                                                                                             ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (236, 237, N'KIA      ', 3, N'    tense                                                                                           ', N'A', 1, NULL, N' ', N'tense                                                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (236, 238, N'KIB      ', 3, N'    voice                                                                                           ', N'B', 2, N'The middle and passive forms are unambiguous for tenses future and aorist (principal parts 2 and 3) but are ambiguous for the other 4 tenses and the other four principal parts.
If gramcord coded the voice of a future or aorist verb wrong because of syntax considerations, GNTGC corrected it because syntax may interpret morphology but cannot override it. If the GNT uses an unexpected form in a particular context, GNTGC notes the exception, but does not change the parsing against the morphology.

In Greek, a transitive verb in the passive voice may keep a retained object in the accusative case, unlike English.', N' ', N'voice                                                                                               ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (238, 239, N'KIBA     ', 4, N'      lemma voice, true passive, transitive, mid/pass deponent, retained objects                    ', N'A', 1, N'This syntax focuses on lemma voice, deponents, true passive, retained objects of passive verbs, transitivity.

The lexeme FOBEW is obviously not a deponent because it is active and in the wider literaturature it means "intimidate" and its inflection is active and transitive. Yet all its in flections are passive in GNT/LXX and these passive inflections take accusative objects.FOBEW acts like a virtual passive deponent that is transitive in the passive voice but it is not a true passive. Is passive FOBEOMAI transitive? ENREPW is also active, but it has an active occurrence in the GNT. It takes an accusative DO and is transitive. But it also occurs in the passive with taking an accusative noun. Is it transitive in the active and the passive?

The complex boundries between the Greek passive and active are seen in the concept of true passive, the reports retained objects of passive verbs, in the ambiguity between accusative objects and adverbial accusatives of general rererence, in the fact that some active verbs have only passive forms in the GNT/LXX, and in the fact that middle is active semantically but takes passive forms in 4 of the 6 tenses and that thus the passive/active distinction in these inflections is ambiguous.

Grammarians know which lexemes are deponents but not the definition. Deponent status is explicit in the lemma with the MAI ending. So there is no ambiguity about their choice. The lexeme is either a deponent or not. The problem with the choice is that it is sometimes arbitrary. They make KATANUSSOMAI a deponent because "it is always passive in the GNT and LXX". It comes from an active simplex NUSSW, which is transitive and takes a DO in the GNT. Grammarians do not know if Greek speakers used KATANUSSW in active inflections or not. If they happened to dig up an active inflection, they would have to change the lexicon. That is how precarious the deponent status is.

However it is easy to prove that having all inflections in the GNT passive cannot possibly be their real definition of deponent because there are many active lexemes, whose lemma ends in W in their lexocons, that are always passive in the GNT/LXX. If al-passive-occurrence were the real definition, the real reason for making the lemma deponent, then they would have to make a couple hundred more deponents. The active lemma does not inform the student that active forms occur. So the usual obfiscation is to claim some unspecified wider body of literature supposedly known to the lexicograher as the text body in which lack of active form is found. However this is arbitrary since only a tiny fraction of Koine or classical Greek is extant. It is simply unreasonable to assume that Greeks did not use KATANUSSW sometimes in active form with a direct obkect, meaning "pierce" because its meaning is close to its active simplex. It is impossible to make the "wider body" definition testable. The "in our literature" test is hoky and sometimes arbitrary as with KATANUSSOMAI. The GNT/LXX definition is demonstrably false.

Yet the deponent status of the lexeme voice is clearly helpful in predicting inflection voice. We need a better definition of deponent and true passive occurrences. The crux of the deponent definition is transitivity, particularly the direct object. Why? The passive form of the transitive verb may take an agent, but the voice of the link verb or other intransitive does not really matter. So we can afford to let lexicographers be arbitrary with KATANUSSOMAI because there are no negative consequences.

In the expression "they were pierced to the heart", which is probably similar to "their hart was pierced", the accusative noun "heart" could be a retained direct object (DO) or it could be an adverbial accusative of general reference refering to the location or extent.

SELECT v.verbtype1,l.lemvoic,a.voic,a.truepass,COUNT(*),COUNT(distinct a.lemma),MIN(a.lemma),MAX(a.lemma) FROM lexemev l,verbtype v,gnt a WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND v.verbtype=l.verbtype GROUP BY v.verbtype1,l.lemvoic,a.voic,a.truepass




Sometimes any verb like KATANUSSOMAI that is always passive is a counted as a deponent even though its meaning appears to be passive. This is inconsistent and arbitrary because many active verbs like EKPLJSSW are also always passive but are not classified as deponents because the always-passive status is considered a sample accidental.  Even if the lexeme is always passive in some corpus, it might occur as an active inflection somewhere else. Proving a negative is challenging.

The main verb types (lexemev.verbtype) are link 13%, transitive (71%) and intransitive (15%).
Link verbs take predicate complements. Transitive verbs take transitive objects. 
Intransitive verbs take no transitive objects and few predicate complements. All 3 take indirect objects.
Transitive verbs take transitive objects (grel=DD, ID, DO, GO, DATOB or NC.) verbtype1=t (10% of all words)
grel=DO is the (non-discourse) accusative object of a verb. (2/3 of transitive objects) verbtyp=t/G

Greek divides verb occurrences into three voices: active 74%/middle 12% /passive 14%.
GC divides verb occurrences into true passive and not. True passives are a 75% subset of passive voice.
Greek is unlike English in that not only occurrences but lexemes have voice (lemvoic), i,e,deponent status. 
Greek lexemes may be middle or passive deponents, but there are 6 kinds of deponents.
Greek is unlike English in that either passive deponents or passive occurrences of active verbs may take objects.
However, hints of retained object constructions may be seen in Englist in the sentences:
	"He was given a hard task."
	"He was taught a hard lesson."

Passive deponents are verb lexemes whose occurrences are always in the passive voice (except possibly future middle) but whose meaning is active.
They may be intransitive or transitive. If accusative transitive, they take a direct object, not retained objects (DOP/RETOB).
Middle deponents are verbs with middle occurrences and lemmas, and they may take direct objects (active transitive) and may also be passive with passive meaning (not transitive).

Definition: true passive occurrences have active transitive lexemmes and passive voice (gnt.truepass=P, subset of gnt.voic=P). 
Many reports are segregated by whether the head verb is true passive or not.
Link verbs, intransitives and deponents are not true passive even if passive in voice.
The passive voices of these verbs never take transitive objects, but true passives may take transitive objects.
SELECT voic,COUNT(*),ROUND(COUNT(*)/289.31,0),truepass as pct FROM gnt WHERE voic>'' '' GROUP BY voic,truepass into cursor voic_truevoic
About 14% of verbs have passive voice, but about a quarter of those are not true passsives.

SELECT a.truepass,l.lemvoic,b.report,COUNT(*),ROUND(COUNT(*)/39.22,1)as pct FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.grel=''DO '';
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY a.truepass,l.lemvoic,b.report into cursor lemvoic_truepass_acc_trans_oblect


There are 7 lemma voices (lemvoic) for verb lexemes. All except active are kinds of deponents.
A Active -	May take DO/DOMC bitransitive DO or RETOB if true passive
a Virtially passive transitive deponent in the Bible- (always passive in GNT) may take DOP. Active lemma.
P Passive deponent -	passive but active in meaning. May take DO/DOSID. Not true passive. (future may be middle)
p Technically passive deponent. - passive and intransitive in occurrence and lemma but conceptually a normal passive of a transitive.
	The accepted dictionary deponent status of this word is dubious. (e.g. KATANUSSOMAI from transitive NUSSW)
M Middle deponent -	middle or passive voice. May take DO/DOSUM if transitive. Passive not called true passive and does not take objects
S Suppletive deponent -   Middle deponent in present and lemma but active in other principle parts.
X Middle-passive deponent  - Intransitive APOKRINOMAI. Aorist/future occurs in both middle and passive with active meaning.

SELECT l.lemvoic,COUNT(*),ROUND(COUNT(*)/281.79,0) as pct,COUNT(distinct a.sslemma+a.ssart),MIN(a.sslemma),MAX(a.sslemma) FROM gnt a,lexemev l WHERE a.ellips='' '' AND a.tgntnum=0 AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY l.lemvoic
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (173, 240, N'KJ       ', 2, N'  lexeme requirements                                                                               ', N'J', 10, NULL, N' ', N'lexeme requirements                                                                                 ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (240, 241, N'KJA      ', 3, N'    primary lexeme defined as the one that has same lemma as mlexeme                                ', N'A', 1, N'lexemes are formed from primary simplexes (sslemma=mslemma) where possible, but rarely they must be formed from alternate simplexes
SELECT sslemma,mslemma,* from parsedinfl WHERE lemml=''L'' AND sslemma<>mslemma
', N'P', N'primary lexeme defined as the one that has same lemma as mlexeme                                    ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 242, N'L        ', 1, N'sentence                                                                                            ', N'L', 12, NULL, N' ', N'sentence                                                                                            ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (242, 243, N'LA       ', 2, N'  question marks within sentences ending with period                                                ', N'A', 1, N'see sqlnum=1646
19Apr19 The default is for the senpq to be a senp. Most periods only have one senpq and senp. About 0.5% of periods have 3 or more senpq in the period. Every completed, non-discourse, non-first senpq in the period is concatenated (senp<senpq, ceases to have its on separate senp) if it lacks a main verb and would be a nondiscourse fragment. There are only 6 concatenated senpq currently. Most independent fragments are discourse fragments.
Note that a senpq can be its own non-discourse senp if it is the only one in the period, for example MT 1:1.

SELECT c.mclauftyp,a.senp,a.* from gnt a LEFT OUTER JOIN gnt c ON a.senp=c.senp AND NOT EMPTY(c.mclauftyp) LEFT OUTER JOIN gnt p ON ''.''$p.word AND a.senp=p.senp WHERE a.periodcmpl=''P'' AND a.mclauftyp=''q'' AND c.mclauftyp$''dm'' AND c.grel<>''PAREN'' AND a.gntnum3<c.gntnum3 AND c.senp<c.senpq AND NOT ISNULL(p.word)
', N' ', N'question marks within sentences ending with period                                                  ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 244, N'M        ', 1, N'user interface                                                                                      ', N'M', 13, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (244, 245, N'MA       ', 2, N'  policy outline                                                                                    ', N'A', 1, N'Codpolsqlnum and the original codpol are input to codpol.prg to produce codpoloutin, an outline of coding policies cross-indexed with syntxsql validations. This system was rewritten 17Jun17. It is part of the GNTGC user interface.
CODPOL.DBF: (UK=CODPOLNUM, POLDESCR, CORD)
	child table CODPOLSQLNUM.DBF with UK=CODPOLNUM-SQLNUM, both FK.
	
codpol.dbf is a normalization shell parent for the halfin GCUI table codpoloutlin.dbf (where the same policy as indicated by codpolnum) may occur under two outline entries.
codpo.dbf is maintained manually.

9Jan20
*operational instructions to change/maintain codpol:
*1. set order to cord
*2. add/delete row(s)
*3.	adjust cordnum so that the new row is sequenced properly within the hcodpolnum 
*	(cordnum need to be unique, sequential and positive within hdcodpolnum but the program will make them dense
*4. run codpol.prg until no errors. codpol.prg updates cord and 
Codpol.prg autopupulates/adjusts (see fcolnam.autopopula=CODPOL):
CODPOL.HCODPOLNUM (Q)
CODPOL.CORD (U)
CODPOL.LEV (R)
CODPOL.POLDESCR (U)
CODPOL.CODPOLNUM (P)
JUST.CODPOLNUM (p)
JUSTTYP.CODPOLNUM (p)
CODPOLSQLNUM.CODPOLNUM (p)
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 246, N'N        ', 1, N'system files, columns, UKs  FKs (RDB normalization)                                                 ', N'N', 14, N'For a good overview of the RDB and the columns and tables and the rules governing it, see syntxovervw under RDB 2018.', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (246, 247, N'NA       ', 2, N'  UK                                                                                                ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (247, 248, N'NAA      ', 3, N'    every table has a unique one column physical order UK                                           ', N'A', 1, N'Every table has a 1-col physical order UK (filnam.filordcol),
	equal to or in addition to the short 1-col basic UK,
	either ROWORD/ROWORD3/ROWORD7, which is not in UK/UKCOLNAM,
	or some 1-col UK in UK/UCCOLNAM with compord=0 (not necessarily short or basic).

The order UK filnam.filordcol is not in syntxsql or codpolsqlnum but its validation SQLs are in filord.prg.
Two files may have the same filordcol.

SELECT * FROM filnam WHERE filordcol<>''ROWORD'' AND NOT filordcol in (SELECT u.colnam FROM ukcolnam u,uk uu WHERE u.filnam=uu.filnam AND u.uknum=uu.uknum AND u.compord=0 AND EMPTY(uu.ukwhere))
*0	

Every table in GC has one and only one column which is a short basic UK for the table (ukcolnam.basicuk=B/b),
	and it is not reusable roword/roword3 (which are also a UK for ordering),
	although reusable ordfactor may be the basic UK; 
	the maxumum basic UK column length is 26.
The basicuk is identified by ukcolnam.basicuk=b/B where compord=0 and empty(uk.ukwhere).
It is possible for the table to have other short 1-column UK that are not designated as THE basic UK.
The same colnam may serve as basicuk for more than one table.

SELECT c.vvtype,coltyp,c.colwid,COUNT(*),MIN(c.colnam),MAX(c.colnam) FROM colnam c,ukcolnam u WHERE u.basicuk>'' '' AND c.colnam=u.colnam GROUP BY c.vvtype,c.coltyp,c.colwid

', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (247, 249, N'NAB      ', 3, N'    every UK except reusable roword/roword3/descr is stored in UK/UKCOLNAM.dbf                      ', N'B', 2, N'****************15Feb19
Policies differentiating basic Uk and order UK
	and ROWORDx/PRK1xx/UK1xx
	(ROWORD is order UK but not basic UK but UK1/PRK1 are both).

filnam.filordtyp breakes the 370 order keys into 5 types based on density, parent, basic (and 3 have special subtypes)

							dense	parent	basic
UK1		UPB	33		x		x		x		1
other		OPB	27		x		x		x		1
PRK1		K1B	70		x				x		2
			O1B	15		x				x		2
ROWORD	R1N	116	x						3
			O1N	4		x						3
			LB		100					x		4
			LN		6								5
SELECT f.filordtyp,c.vvtype,f.dens,COUNT(*) FROM filnam f,fcolnam c WHERE c.colnam<>''ROWORD'' AND f.filnam=c.filnam AND f.filordcol=c.colnam  GROUP BY f.filordtyp,c.vvtype,f.dens
In tables with dense order UK, parent order UK (UPB,OPB) has vvtype=PS and nonparent order UK (K1B,O1B) has vvtype=U.
SELECT f.filordtyp,c.vvtype,f.dens,COUNT(*),u.basicuk,MIN(c.filnam+c.colnam),MAX(c.filnam+c.filnam),y.descr FROM filnam f ;
	INNER JOIN fcolnam c ON c.colnam<>''ROWORD'' AND f.filnam=c.filnam AND f.filordcol=c.colnam  ;
	LEFT OUTER JOIN filordtyp y ON y.filordtyp=f.filordtyp;
	LEFT OUTER JOIN ukcolnam u ON u.filnam=c.filnam AND u.colnam=c.colnam GROUP BY y.roword,f.filordtyp,c.vvtype,f.dens,u.basicuk,y.descr;
	INTO CURSOR filordtyp_distrib


Decision table for the need to create UK1, PRK1, ROWORD for a table.
If a table has a natural short 1-col UK on the whole table, it will serve as the basic UK (266).
	About 2/3 of basic UKs are also order UKs; the other 1/3 are ordered by mostly ROWORD)
	but if the basic UK is not the physical order (116)
	then create ROWORDx.
	Tables may not have ROWORD and PRK1,
	but tables with ROWORD may have colnam=UK1 that are foreign keys but not basic UKs of that table.
If table has no naturally occurring 1-col basic short UK 
	if table is parent:	then create UK with colnam=UK1xxx with vvtype=P/S which is the physical order (33)
	if table is not parent:	then create UK with colnam=PRK1 with vvtype=U, which is the physical order (70)
	(PRK1 may often be a dense reflection of some main multi-col UK)

SELECT a.colnam,b.* FROM fcolnam a,fcolnam b,ukcolnam u ;
	WHERE b.filnam=u.filnam AND b.colnam=u.colnam AND u.basicuk>'' '' AND a.filnam=b.filnam ;
	AND a.colnam=''ROWORD'' AND b.colnam=''UK1'' AND a.colnam<>''ROWORDIN''
	
Here is a list of the 126 files whose basicUk<>orderUk (all R1N, O1N and LN)
SELECT f.filnam,u.colnam as basicuk,c.vvtype,f.filordcol,filordtyp FROM ukcolnam u,filnam f,fcolnam c WHERE c.filnam=u.filnam AND c.colnam=u.colnam AND u.basicuk$''Bb'' AND f.filnam=u.filnam AND u.colnam<>f.filordcol ORDER BY f.filnam INTO CURSOR basicuk_nequal_orderuk

*********

Of the 370 tables, 116 have roword as their order UK because the physical order of the table is not the basic UK order.

230 of the tables have the same basic UK and order UK.
Of these 230, 70 are PRK1 UKs because the identifying UK (usually uknum=1) is either multicol or too long.
A table does not get PRK1 if it already has a natural 1-col UK. PRK1 is dense numeric from 1 to x natural roword.
A table cannot have both roword and PRK1.

Only 10 tables have order UK other than basic UK. These tables have two 1-col UK and primary UK<>order UK.

SELECT * FROM filnam WHERE filordcol=''ROWORD''
*116
SELECT * FROM filnam WHERE filordcol=''PRK1''
*70
SELECT filordcol,COUNT(*) FROM filnam WHERE filordcol in (SELECT colnam FROM ukcolnam WHERE compord=0) GROUP BY filordcol

SELECT * FROM filnam WHERE filordcol<>''ROWORD'' AND filordcol in (SELECT colnam FROM ukcolnam WHERE compord=0 AND basicuk>'' '')
244

SELECT filordcol,COUNT(*) FROM filnam WHERE filordcol=''PRK1'' AND filordcol in (SELECT colnam FROM ukcolnam WHERE compord=0 AND basicuk>'' '') GROUP BY filordcol
70
SELECT filordcol,COUNT(*) FROM filnam WHERE filordcol=''UK1'' AND filordcol in (SELECT colnam FROM ukcolnam WHERE compord=0 AND basicuk>'' '') GROUP BY filordcol
*34 
SELECT * FROM filnam WHERE filordcol<>''ROWORD'' AND NOT filordcol in (SELECT colnam FROM ukcolnam WHERE compord=0 AND basicuk>'' '')

SELECT * FROM filnam WHERE filordcol<>''ROWORD'' AND filordcol in (SELECT colnam FROM ukcolnam WHERE compord=0 AND basicuk>'' '')
244

SELECT * FROM filnam WHERE filordcol<>''ROWORD'' AND filordcol+filnam in (SELECT u.colnam FROM ukcolnam u,uk uu WHERE u.filnam=uu.filnam AND u.uknum=uu.uknum AND u.compord=0 AND EMPTY(uu.ukwhere) AND NOT EMPTY(u.basicuk))

*244
SELECT * FROM filnam WHERE filordcol<>''ROWORD'' AND NOT filordcol+filnam in (SELECT u.colnam FROM ukcolnam u,uk uu WHERE u.filnam=uu.filnam AND u.uknum=uu.uknum AND u.compord=0 AND EMPTY(uu.ukwhere) AND NOT EMPTY(u.basicuk))
*10
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (247, 250, N'NAC      ', 3, N'    UK requirement validation                                                                       ', N'C', 3, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (247, 251, N'NAD      ', 3, N'    foreign keys                                                                                    ', N'D', 4, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (246, 252, N'NB       ', 2, N'  column types                                                                                      ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (252, 253, N'NBA      ', 3, N'    vvtype                                                                                          ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (252, 254, N'NBB      ', 3, N'    coltyp2                                                                                         ', N'B', 2, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (252, 255, N'NBC      ', 3, N'    acoltype                                                                                        ', N'C', 3, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (252, 256, N'NBD      ', 3, N'    system columns                                                                                  ', N'D', 4, N'1. SYSTCOL.dbf is master for colnam.systcol. It organizes the 1148 system columns into 106 area names (systcol families) in 6 types.
Every colunn in colnam.dbf has a unique systcol except for vvtype=R (reusable) sqlnum=2031 (scope, 1148 columns in 106 systcol)
	SYSTCOL groups the columns into 106 groups in master systcol.dbf with UK=systcol (sqlnum=2021, sqlnum=2025, sqlnum=2028)
	The 106 systcol are further organized/grouped into 6 coltopic.
2. SYSTCOL is the name of some column in its group (sqlnum=2022)
SELECT s.coltopic,d.descr100,s.systcol,s.descr,c.colnam,c.longname,c.vvtype,c.vvsourcfil FROM codes d,systcol s,colnam c;
	WHERE d.code=s.coltopic AND d.colnam=''COLTOPIC'' AND s.systcol=c.systcol ORDER BY d.valord,s.systcol,c.vvsourcfil,vvtype,c.colnam ;
	INTO CURSOR colnam_by_systcol
*1148


*systcolfil.dbf and systcol_xref were removed 20Jun20 because they were horrendously complex, tricky and fragile and did not add much to the basic idea of grouping colnam into families by systcol, similar to coltopic.

SYSTCOLFIL is merely a master table (extract) for colnam.systcol-vvsourcfil.
3. Every systcol has some child row in SYSTCOLFIL (sqlnum=2024, sqlnum=2020) with UK=SYSTCOL+FILNAM
4. Every colnam.systcol-vvsourcfil is in the child SYSTCOLFIL as systcol-filnam if colnam.vvsourcfil>'' ''. (sqlnum=2026)
	vvsourcfil='' '' if vvtype=R/C/N or vvtype=L and cnt>1.
5. Every systcol-filnam in systcolfil has a child colnam.systcol-filnam (sqlnum=2028)
SELECT distinct vvsourcfil FROM colnam WHERE NOT EMPTY(vvsourcfil)
*There are 360 source files for the 1148 columns.

6. SYSTCOL_XREF is merely a selfjoin suggestive network of systcol-systcol parent-child relations including all systcol except 6 (sqlnum=2030).
It does not license anything and there is no consistent foreign key. 
Some attempt was made to see that most of the connections had a common filnam connection. (sqlnum-2023).
Usually they have the same coltopic but not always.
SELECT distinct systcol FROM systcol_xref
There are 81 systcol children of 40 parents  in 98 connections while 6 systcol are isolated.
	
SELECT a.*,b.coltopic,c.coltopic,d.descr100,e.descr100 FROM systcol_xref a,systcol b,systcol c,codes d,codes e ;
	WHERE a.systcol=b.systcol AND a.psystcol=c.systcol AND b.coltopic=d.code AND d.colnam=''COLTOPIC'';
	AND c.coltopic=e.code AND e.colnam=''COLTOPIC'' ORDER BY e.valord,a.psystcol,a.systcol INTO CURSOR systcol_parent_child
', N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (246, 257, N'NC       ', 2, N'  columns in files                                                                                  ', N'C', 3, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (246, 258, N'ND       ', 2, N'  file completion requirements                                                                      ', N'D', 4, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (258, 259, N'NDA      ', 3, N'    report derivation system                                                                        ', N'A', 1, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (0, 260, N'O        ', 1, N'task completedness status                                                                           ', N'O', 15, NULL, N' ', NULL, NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (260, 261, N'OA       ', 2, N'  reference completed per GNT                                                                       ', N'A', 1, N'Refernce completed (gnt/period.refcmpl=R) is divided into 2 sections:
A. the criteria that must be met for a completed period (gnt/period.periodcmpl=P) to be completed.
	(see conditions required for referencing completion of a period     )
B. the progress of reference completedness for the GNT in the coding process.
	It is intended that all refrel=R if periodcmpl=P. 1500 of the periods are done but 99 are left.
	
', N' ', N' ', NULL);

INSERT INTO [codpol] ([HCODPOLNUM], [CODPOLNUM], [CORD], [LEV], [POLDESCR], [CORDLET], [CORDNUM], [COMMENT], [VALIDATE], [DESCRMEMO], [CODPOLCMPL]) VALUES (148, 262, N'CC       ', 2, N'  referencing rules and policies                                                                    ', N'C', 3, N'
1. the 4 kinds of referencing
	A. gnt.srcptr-osrcptr (24667) specific individual referece source of substantival and adverbial declensional anaphor
		osrcptr,refrel,anaclass,srcclass,osrcclass,osrcptr,osrc,derel,drel,dsrc,isrc
	B. gnt.eptr  elliptical (236) reference source of substantival and adverbial declensional anaphor (erel,esrc)
		gnt.eptr is in the process of being replaced by eref and overlaps the srcptr system.
		gnt.emos refers to the person of the possessive adjective and overlaps srcptr.
	C. gnt.octhanptr (316) DO referencing source of OC (may overlap with srcptr 142)
	D. gnt.refadv (540) adverbial referencing (mayoverlap with srcptr 59) 

C. octhanptr scope:
SELECT * FROM gnt WHERE octhanptr>0 AND NOT grel=''OC'' AND semfunc<>''THAN''
SELECT * FROM gnt WHERE octhanptr=0 AND NOT (NOT grel=''OC'' AND semfunc<>''THAN'')
SELECT * FROM gnt WHERE (grel=''OC'' or semfunc=''THAN'') AND octhanptr=0
SELECT * FROM gnt WHERE grel=''OC'' or semfunc=''THAN''
*316
For the scope overlap of 142 of 2 types, see sqlnum=2121
SELECT octhanptr,srcptr,refrel,* FROM gnt WHERE (grel=''OC'' OR report=''K'' AND semfunc=''THAN'') AND srcptr>0 AND octhanptr=srcptr
*111 of the octhanptr=srcptr overlap are OCJP/OCJPW equality
SELECT octhanptr,srcptr,refrel,* FROM gnt WHERE (grel=''OC'' OR report=''K'' AND semfunc=''THAN'') AND srcptr>0 AND octhanptr<>srcptr

D. refadv scope (550) licencing/requiring trigger: report/lexeme.refadvsw
	sufficient (required)scope: r.refadvsw=''1'' or l.refadvsw=''1'' (sqlnum=508)
	necessary (licenced) scope: refadvsw>''0'' (sqlnum=1077)
refadv was recently expanded to adverbial RP for double prepositional RC to identify the elliptical inner preposition and for TOTE and for adverbial correlative RP.
 
sele * from gnt where refadv>0
*542
sele * from gnt where refadv>0 and srcptr>0
*58 overlap see sqlnum=2124 The overlaps are report.refadvsw=''1'' or double prepositional RC with attirbutive RP or correlative RP.
sele grel,report,COUNT(*) from gnt where refadv>0 and srcptr>0 group by grel,report



The anaphor is the word with srcptr>0 or eptr>0 (or empos>0) that refers to the reference source, sometimes called the antecedent or the reference.
1. Anaphor class gnt.anaclass (autopopulated by refclass.prg)
	O pronoun anaphor: substantival or adverbial or independent article or pronoun or class=J and pronadj=npq (required srcptr/eptr)
	G generic anaphor: substantival or adverbial or independent   class=NPMBIT or class=J  and pronadj=ov/blank has (optional srcptr/eptr)
	N anaphor to named individual (named original for refrel.dbf) (refrel=MORIG,MCOPY,MSYNN,SORIG. required srcptr>0)
	V verb anaphor for class=fnp has a subject srcptr or erel  (required)
	x dfunc=''J'' or class
	replace anaclass WITH '''' for NOT EMPTY(anaclass)
replace anaclass WITH ''V'' FOR class$''fnp'' 
replace anaclass WITH ''O'' FOR class=''O''
replace anaclass with iif(dfunc$''Si'' OR grel=''BSUBS'',''O'',''x'') for class$''Ao''
replace anaclass with iif(dfunc=''S'',''G'',''x'') for class$''PMBITC''
*specific named individual (sources, copies, synonyms)
replace anaclass WITH ''N'' FOR refrel$''MORIG,MCOPY,MSYNN,SORIG''
*all other nouns are generic
replace anaclass WITH ''G'' FOR class=''N'' AND EMPTY(anaclass)
replace anaclass with ''O'' for lexeme.pronadj$''pnq'' AND (dfunc=''S'' OR grel=''BSUBS'')
replace anaclass with iif(dfunc=''S'' or art=''A'' and dfunc=''B'' OR lemma=''IOUDAIOS'' OR grel=''BSUBS'',''G'',''x'') for class=''J'' and empty(anaclass)
', N' ', NULL, NULL);

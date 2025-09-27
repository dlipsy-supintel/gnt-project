INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (42, N'Sgl nom circumstantial participle or adj predicate complement need sgl head verb', N'1', 2992, N'sele b.acfpair,b.numbexcep,a.numbexcep as numbexceph,c.gntnum,c.subgntnum,c.prox,b.* from gnt a,gnt b, corresp c, report r where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and b.report=r.report AND r.grel=''SUBJ'' AND b.numb>'' '' AND a.numb>'' '' AND b.case>'' ''  and not b.numbexcep$''AENOT'' and a.numbexcep<>''2'' and a.numb=b.numb into cursor temp1', NULL, NULL, N'NUMB      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (44, N'Personal pronoun subject agrees with person of its verb                         ', N'1', 262, N'SELECT b.* FROM gnt a,gnt b WHERE a.class=''f'' AND a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.class=''O'' AND a.pers=b.pers AND (b.kaigrp=0 or a.senrn>b.senrn) into cursor temp1', NULL, N'The person of a personal pronoun subject of a finite verb agrees with the person of the verb.', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (167, N'Explicit subject of 1st-2nd-pers verb: EGW, SU, AUTOS, OS, TIS                  ', N'2', 165, N'sele * from gnt where report=''SUBJ'' and hdptr>0 and numb+LEFT(lemma,5)$''SEGW  ,SSU   ,SOS   ,SAUTOS,STIS  ''  and hdptr in (sele gntnum from gnt where pers+numb$''1S,2S'' and eljust<>''SALUT'') and not gntnum in (sele gntnum from justreas_xref where justreas=66) into cursor temp1', 11, N'The only explicit subjects that first or second person singular verbs may take are EGW, SU, OS, TIS AUTOS.
Regular syntactical exceptions to grul sqlnum=167
1. Letter Salutations (10) (eljust=SALUT) of elliptictical GRAFW
2. tack-on subject (1) 1C15:10 (justreas=66)', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (168, N'Explicit subject of verb with pers=1/2 must be masculine or personal (class=O/f)', N'2', 352, N'sele class,lemma,gend,case,report,bkchapvers,gntnum from gnt where grel=''SUBJ '' and hdptr>0 and hdptr in (sele gntnum from gnt where pers+numb$''1S,2S,1P,2P'') and not gntnum in (sele gntnum from justreas_xref where justreas=66) into cursor temp1', 1, N'The explicit subject of a personal verb with person=1/2 must be masculine or personal with class=O/f
gend=M (85)
class=O (264)
class=f (3)
(note that masculine AUTOS may be subject of 1/2 person verb, but its parsing person='' '' (no explicit conflict).
', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (239, N'Strong adverbials are the only (rare) forerunners of non-postpositive coordinati', N'1', 2557, N'SELECT a.* FROM gnt a,lexeme l  WHERE a.kaigrp>0 AND  a.dfunc=''C'' AND a.periodcmpl=''P'' AND a.lemma=l.lemma AND l.postpos='' '' INTO CURSOR temp1', NULL, N'Non-postpositive Coordinating conjunctions are the most aggressive markers pushing toward the first position of the matrix.
Only 3 of the 2557 conjuncts with coordinating conjunctions have (strong adverbial) forerunners before the marker=C/6', N'STRONGADV ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (366, N'Nom cir participle or adj pred nom must be masculine if any subject is masculine', N'4', 400, N'SELECT b.* FROM gnt a,gnt b WHERE a.grel=''SUBJ'' AND a.case=''N'' AND a.hdptr>0 AND a.gend=''M'' AND b.grel$''CIR  ,PCJE ,PCJN '' AND b.case=''N'' AND b.hdptr=a.hdptr AND b.gend=''M'' AND b.gendexcep<>''K'' into cursor temp1', 1, N'Nominative circumstantial participle or adjectival predicate participle is masculine if any subject sibling is masculine.
Out of 401 masculine subjects with circumstantial or adjectival predicate complement siblings,
	400 of the siblings are masculine and one is feminine
However most of those subjects are simple or all masculine.
What is the rule for the gender of circumstantial participles or adjectival predicate complement siblings of mixed gender compound subjects?

SELECT a.kaigrp,MIN(a.gend),MAX(a.gend),COUNT(*),MIN(b.gend),MAX(b.gend) FROM gnt a LEFT OUTER JOIN gnt b ON b.hdptr>0 AND b.grel$''CIR  ,PCJE ,PCJN '' AND b.case=''N'' AND a.hdptr=b.hdptr;
	WHERE a.kaigrp>0 AND a.grel=''SUBJ '' AND a.case=''N'' and a.gend>'' '' and not ISNULL(b.gntnum) GROUP BY a.kaigrp HAVING COUNT(distinct a.gend)>1
 There are only 10 such compound subjects
 subject	cir/pred-nom subject count
 MF		M			4	
 MF		MF			2			
 NF		N			2
 NF		NF			1
 MN	MN			1
 
 There are no mixed 
 MF		F		1 (1)	F over M*
 MF		M		1 (3)	M over F
 MF		M		2 (1)	M over F
 MN	M		1 (1)	M over N
 NF		F		1 (1)	F over N*
 NF		F		3 (1)	F over N*
 NF		N		1 (2)	N over F
 
 ', N'GEND      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (398, N'Scope of gnt.attrsjust: grel=attributive or appositive, exc articular or JGEN   ', N'1', 4669, N'sele b.hclass,b.class,ISNULL(a.attrsjust1),r.attrsjust1,b.attrsjust,b.* from gnt b INNER JOIN report r ON b.report=r.report LEFT OUTER JOIN attrsjust a ON a.attrsjust=b.attrsjust AND a.attrsjust1=r.attrsjust1 where r.rcase$''=*'' AND (b.acfpair=''Js'' AND b.grel<>''A '' AND b.report<>''JGEN'' OR b.grel=''APP'') AND not ISNULL(a.attrsjust) into cursor temp1', NULL, N'gnt.attrsjust (with master attrsjust.dbf) gives the reason (justification) for the modifier of a substantive being attributive or appositive.
Attributives and appositives are case-concordant substantival-specified modifiers (acdfunc=J/Z).
The justification must tell which relational component is head or dependent
	and why the dependent (modifier) is appositive or attributive (if trailing).

Scope of gnt.attrsjust:
All attributives and appositives (acfpair=Js or grel=APP) need attrsjust
	except
	1	articular (grel=A)
	2	report=JGEN ', N'ATTRSJUST ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (890, N'Personal pronoun subject must agree in person with its personal verb            ', N'2', 264, N'sele a.pers,a.word,b.pers,b.* from gnt a,gnt b where b.report=''SUBJ'' AND a.gntnum=b.hdptr AND a.class=''f'' AND b.pers>'' '' AND b.class=''O'' AND a.pers=b.pers and not b.gntnum in (sele gntnum from justreas_xref where justreas=66) into cursor temp1', 1, N'Personal pronoun subject must agree in person with its personal verb.', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1610, N'Vocative of a subjunctive must be first person plural.                          ', N'1', 5, N'sele a.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.report=''VOC'' AND NOT a.mood$''IM'' and a.pers=''1'' into cursor (into1)', NULL, N'Vocative of a subjunctive must be first person plural.     ', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1721, N'Subject of a personal verb should be personal                                   ', N'3', 194, N'sele l.ppt,b.osrcptr,b.eptr,b.* from gnt a,gnt b,lexemev v,lexeme l where b.lemma=l.lemma AND b.lexart=l.lexart AND a.lemma=v.lemma AND a.lexart=v.lexart AND a.gntnum=b.hdptr AND b.grel=''SUBJ'' AND v.persubj=''P''  AND ( l.ppt$''dNTHPG'' OR b.osrcptr in (sele gntnum FROM gnt WHERE ppto$''dNTHPG'')) AND NOT b.eptr in (sele gntnum FROM gnt WHERE ppto$''dNTHPG'') into cursor temp1', 106, N'Subject of a personal verb should be personal.                                ', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1908, N'The attributive relative clause verb agrees in person with the personal pronoun ', N'4', 4, N'SELECT g.justreas,a.pers,b.pers,b.* FROM gnt a INNER JOIN gnt b on a.gntnum=b.hdptr and b.claustyp=''R'' AND a.class=''O'' AND a.pers$''12'' LEFT OUTER JOIN justreas_xref g ON g.justreas=45 AND b.gntnum=g.gntnum WHERE a.pers=b.pers AND ISNULL(g.gntnum) into cursor temp1', 2, N'The attributive relative clause verb agrees in person with the personal pronoun that it modifies
For example our Father who art in heaven.
 ', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1909, N'The attributive relative clause verb agrees in person with the modified vocative', N'1', 1, N'SELECT b.pers,a.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr and b.claustyp=''R'' AND a.grel=''VOC'' AND b.pers=''2'' into cursor (into1)', NULL, N'The attributive relative clause verb agrees in person with the modified vocative.', N'PERS      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1976, N'cir participles and adj pred complement siblings need the same gender           ', N'2', 180, N'SELECT hdptr,case,COUNT(*),MIN(gend),MAX(gend),MIN(gendexcep),MAX(gendexcep) FROM gnt WHERE grel$''CIR  ,PCJE ,PCJN '' AND gend>'' '' AND report<>''CIRD'' AND lemma<>''EGGUS '' GROUP BY hdptr,case  HAVING COUNT(*)>1 AND COUNT(distinct gend)=1 into cursor temp1', 2, N'Circumstantial participle and adjectival predicate complements must all have the same gender
	except for
	1	dangling participle
	2	the predicate nominative EGGUS, which is an adjective fossilized as a nominative adverb and then reused adjectivally.
There are 180 hdptr mono-gender sets, mostly nominative, 
	and 2 regular exceptions, dangling participle and the predicate nominative EGGUS.', N'GEND      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1978, N'Simple masculine/feminine subject agrees with finite/participial verb in number ', N'3', 2791, N'SELECT b.numbexcep,b.gendexcep,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''SUBJ '' AND b.gend<>''N''  AND b.case>'' '' AND a.numb=b.numb AND a.numb>'' '' AND b.kaigrp=0 AND NOT b.report$''SUBJP,SUBJE,SUBJC'' AND b.numbexcep<>''O'' into CURSOR temp1', 18, N'Rule 1 of subject-verb number agreement.
', N'NUMB      ');

INSERT INTO [gcrul] ([SQLNUM], [GCRUL80], [GCRULABSGN], [HITCNT], [HITSQL], [EXCEPCNT], [GCRULSQL], [COLNAM]) VALUES (1980, N'Subject usually has singular verb                                               ', N'4', 421, N'SELECT b.numbexcep,a.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.gend=''N'' AND b.kaigrp=0  AND b.numb=''S'' INTO cursor temp1
', 38, NULL, N'NUMB      ');

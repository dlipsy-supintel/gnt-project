INSERT INTO [rules] ([RULENUM], [DESCR], [MAINATTR], [COMMENT]) VALUES (1, N'ellipsis e,1,2,4 are verbal. e, 1-4 require subordinates.                       ', N'ellips                        ', N'Restrictions on the use of ellipsis attributes.
There are two main kinds of ellipsis: structural and non-structural.
Structural ellips is a clause or participial or infinitival phrase 
	required as implicit superiors for explicit subordinates.
	It is the one- (or occasionally two-) word in eword/point2/e, nothing more.
	It does not entail the subordinates of the original.

*show that every ellipsis has subordinates.
SELECT * from everse WHERE gntnum>200000 AND NOT gntnum in (sele point1 FROM everse)

Restrictions of the four pointer systems:
Ellipsis is essentially cross-clause, like antecedent/subject (though either may occasionally be intraclause)
Reporting pointers are immediate (same clause or clause to superior word)
Kaigroup are intraclause or between clauses with the same superior.
Ellipsis and reporting pointers need reporting roles.  
Antecedent/subject and kaigroup do not need roles, alghough there are varying types of kaigroups.


As of Oct 2004 this is the only kind of ellipsis I have permitted.

There are two main avenues of expansion for elllipsis usage:
1. structural substantives.
2. non-structural cross-clause sharing. (this is a big field, and what is the big advantage?)


');

INSERT INTO [rules] ([RULENUM], [DESCR], [MAINATTR], [COMMENT]) VALUES (2, N'participial roles                                                               ', N'mood,report                   ', N'Types of participles
SELECT report,case,count(*) from anarth  WHERE not report in;
	(sele report FROM report WHERE typ=''S'') GROUP BY report,case

1. articular participles are substantival in any case (report.typ=S) [MANY]
2. anarthrous participles (no article reporting to the participle)
	a. substantival in any case (report.typ=S) not common
	b. adverbial
		1. genitive absolute case=G (report=B, phras=GNABS) not very common
		2. circumstantial (report=CIR);
			a. case=N if point1=>finite verb [MANY]
			b. case=A if point1=>infinitive (rare)
				(in one case I have made the CIR=B to parallel a kaigroup member)
	c. predicate adjective (reports to verb) not very common
		1. case=N for report=PNJ (point1=>finite verb)
			periphrastic construction: case=N report=PERIF (syntax virtually same as PNJ).
		2. case=A for report=PAJ (point1=infinitive or finite verb with DO)
	d. attributive adjective 
		1. reports to articular substantive before it, any case (report=J1) [MANY]
		2. PPP reports to articular substantive after it but without the second article (report=JPPP) rare
		3. reports to articular or anarthrous substantive, after it, with the second article (report=J2) MANY
		4. reports to anarthrous substantive 
			a. report=J. reports to an oblique case), uncommon
			b. report=JNP reports to nominative case, rare, normally would be circumstantial

SELECT ''A'' as art,a.* from everse a,everse b;
	WHERE a.mood=''P'' AND NOT EMPTY(a.report) AND a.point1>0 ;
	AND b.gramclas=''A'' AND b.point1=a.gntnum INTO CURSOR artic
	
sele '' '' as art,* from everse ;
	WHERE mood=''P'' AND NOT EMPTY(report) AND point1>0 ;
	and not gntnum in (sele gntnum from artic);
	into cursor anarth
	
*articular participles must have report.typ = S (must have substantive roles) in any case
SELECT * from artic  WHERE NOT report in;
	(sele report FROM report WHERE typ=''S'');
	Into cursor articular_participle_must_have_report_type_s

*the converse is not true. Anarthrous participles may be substantive in any case.
SELECT * from anarth  WHERE report in;
	(sele report FROM report WHERE typ=''S'')
	

	
	
SELECT a.* from artic a,everse b;
	 WHERE a.point1=b.gntnum and NOT b.report in;
	(sele report FROM report WHERE typ=''S'')
');

INSERT INTO [rules] ([RULENUM], [DESCR], [MAINATTR], [COMMENT]) VALUES (3, N'ellipsis requires more than one subordinate                                     ', N'                              ', N'Ellipsis is a verb (or possibly a participle or infinitive).
It creates a new section.
Usually there is an explicit conjunction in a potential elliptical section.
When is a new section needed?
When there is too much in the potential section.

The purpose of supplying expanded rows for ellipsis is to attach stray words in the sentence through their elliptical superior to the superior of the elliptical word. It is a missing (implicit) link in the hierarchal chain.

So generally a single structure (e.g. a subject structure) 
	with a conjunction does not require a supplied section head.

If the potential section contains a subject and a DO, then it needs the supplied section verb,
	because they cannot both be conjoined to the other subject and DO.

Consider the one-word answer KAISAROS in MT 22:21.  It is report=PG predicate genitive.
Further, it refers back to EPIGRAFH.
But as a one word answer, it is direct discourse report=DD with phras=IFRAG.
');

INSERT INTO [rules] ([RULENUM], [DESCR], [MAINATTR], [COMMENT]) VALUES (4, N'men                                                                             ', N'                              ', N'usually the similar things that are contrasted with MEN/DE are 
	a. declentional (16 out of 18, the other 2 are prepositions)
	b. one position before the MEN/DE (in 16 of the 18 cases)
	c. if they are phras=SOMEx, they are the same
the one exception to the BEFORE is if the BEFORE is an articular article and the comparand FOLLOWS MEN/DE
(2 cases)

they always have the same report.
they always have the same case
their superiors have the same report?

Mt 22:5 is the most difficult. Should the second DE be added or not.
the verb mood is not parallel. the preposition is not parallel. Yet the LOIPOI is clearly a contrasting completion.

18 coded MEN/DE mengrp	(with 43 MEN/DE words)
5 MEN coded as isolated INDEED
156 uncoded MEN

all 43 MEN/DE have sup.gramclas=V''
SELECT * from gnt WHERE report=''MEN '' AND not hdptr in (sele gntnum FROM gnt WHERE gramclas=''V'')

sele * from gnt where report=''A '' and gntnum2+1 in (sele gntnum2 from gnt where report=''MEN '') into cursor temp1  && 8
sele * from gnt where report<>''A '' and gntnum2+1 in (sele gntnum2 from gnt where report=''MEN '') ;
	union sele * from gnt where gntnum2-2 in (sele gntnum from temp1);
	into cursor temp2  && 35 +8

look at MT 3:11. There is simply no coding method to find the contrastand.
');

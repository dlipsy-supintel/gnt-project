INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (1, NULL, N'lemprofil=OS must have phras=SOME1 or RP', N'gramclas, pronoun, relative, phrase     ', N'Relative pronoun (who) must have a phrase type of:
	1.	RPx relative pronoun (within a relative clause)
	2. 	SOMEx  (as in OS DE or OS MEN)
', N'if lemprofil=OS, phras=SOME1 or RPx', N'This rule gives the only allowable usage of relative pronouns.
', 133);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (2, NULL, N'some reports may not have any subordinat', N'report, inferiors                       ', N'look in report.inf=''N'' for a list of reports that may not have any subordinates,
(except for a conjunction)', N'if report.inf=''N'' where report.report=gcvers5.report (row=a), 
	then there may not exist a subordinate gcvers5 row (b) such that its a.recnum=b.suptr
	(except where the conjunction subordinate: b.kaigrp=k)', N'obviously if the word is articular (report.report for that gcvers5.row has report.artic=Y),
	then it has subordinates (report.inf=Y is redundant and does not need to be coded.)
	', 50);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (3, NULL, N'NU periods must generally be independent', N'main clause confined to 1 NU sentence   ', N'all the subordinate words of an NU bk-period must be subordinate to another word in the same NU bk-period.
This is a rough rule since NU periods include question marks.
There are certain possible exceptions. See comment.
', N'for two records: subordinate a and its superior b (with a.recnum=b.suptr
(or even secondary relations via kaigrp and possibly shardinf and kaisub)
	a.bk=b.bk and a.period=b.period.

There are a few exceptions where suptr may stray outside the gramcord period (see comments)
', N'The allowable cases where suptr corsses NU period:
1. the new period is in a gramatically subordinate clause (e.g. OTI or Relative) or circumstantial paprticiples,GENABS.
2. the new period is part of a (discourse) SUBJECT conjunction group (RM11:27 )
	(the DD/ID is an object category. This type of crossover occurs constantly, and there is no excuse for occasional exceptions)
3. the vocuative if its suptr is the same as one of the straying circumstantial participles
These x$excode crossover suptrs are necessary when:
	the highest ranking word in the NU period is dependent
	and the dependent REPORT/PHRAS is one of the 3 above.
', 136);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (4, NULL, N'some reports must have subordinates     ', N'report, inferior, some rep must have inf', N'these reports MUST be lead of multi-word unit
', NULL, NULL, 51);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (5, NULL, N'som reports must have only one inf.repor', N'report, inferior, some need particular i', N'Look in report.inf to see a list of reports that can have at most one specific sub.report.
', N'between two recnors a,b where a.recnum=b.suptr,
	and b.report=r.report
	then if r.inf<>N and r.inf<>Y and r.inf>0
		then inf contains the only allowable b.report for a.

', N'rules 2,4,5 are all focused on report.inf
the three possibilities are Y,N, or only allowable inf.report.
', 134);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (6, NULL, N'the whole NU period must be complete    ', N'sentence completion                     ', N'The words graduate from gcvers5 to everse when each word in the NU sentence is complete.
', N'the definition of completion (to graduate from gcvers5.dbf to everse.dbf) (based on NU bk-period) is that 
1	all the reports are valid in report.dbf
2	all the suptr point inside the NU bk-period
3	every suptr>0 or (suptr=0 and (phras$''ICLAU,FRAG '' or report=''DCLAU''))
	
	Any exceptions for suptr straying outside the period are registered with ''x''$excode of the sub.word whose suptr strays.
', NULL, 135);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (7, NULL, N'shared inf reports to proximal kai membr', N'kaigrp inferiors, order, proximal distal', N'subordinates to a member of a kai group must report to the proximal member (not distal),
	even if the subordinate is not shared (it should be shared).
	', NULL, NULL, 16);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (8, NULL, N'main clause/fragment has no physical gap', N'main clause gaps (intermingling)        ', N'Main clauses may not be intermingled (interrupted, gapped)
', N'everse.dbf is produced from tempdbf3(gcvers5) by everse2.prg.
same rows but 6 more columns.

everse2.prg also produces the validation file strucmast.dbf.

recnum2 is a dense key on tempdbf3/everse2 but skipping the punctuation.
the ending recnum2- beginning recnum2 + 1 should = the clause count (cnt).
When it does not, the clause is intermingled with another clause.

', N'When main clauses have physical gaps (recnum2),
the usual reason is that some (intended) shared subordinate (maybe missing the shardinf=1)
	reports to a distal superior.
The usual remedy is to change the suptr from the distal to proximal (but change them all for that suptr value).

sept 2007: test for main gaps:
sele recnum FROM unitmast where mxrec2-mnrec2>cnt-1 AND suptr=0
The first physical word of the main unit - the last physical word should = the cardinality of the unit - 1.

the error may be produced directly from everse:
SELECT mcn FROM everse WHERE NOT EMPTY(gramclas)GROUP BY mcn HAVING count(*)<MAX(recnum2)-MIN(recnum2)+1

or it may be produced from strucmast
SELECT * from strumast where cnt<mxrec2-mnrec2+1 AND suptr=0

One of the common causes for this error is a distal suptr, 
	i.e. not following the rule requiring the shared inferior to report to the proximal kai group member.
	
', 138);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (9, NULL, N'PP ma hav embed PP, but not overlap PP  ', N'prepositional gaps                      ', NULL, NULL, N'recnum=141037.
consider 2P1:4, a relative clause DEDWRJTAI. the antecedent could be TA PROS in 2Pet 1:3.
but then a foreign PP would separate PROS from its EPEX clause.
The proximal PP with OP ARETj  is chosen instead to leave the PP ungapped.', NULL);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (10, NULL, N'                                        ', N'prepositional words prededing prep      ', NULL, NULL, N'Most dependents that preced the preposition are 
	1. articles or 
	2. conjunctions.
	3. the adjectives are determinants.
	4. as(5)

Odd ones are: 
	5. not (2) and 
	6. genitive (2). (my/whose)

The four regulars could be made ONLY VALID
	and the two substantive and two adverbial types could be made exceptions with excode.




*general distribution of all report.types on completed sentences
SELECT a.typ,count(*) FROM report a,tempdbf3 b WHERE a.report=b.report GROUP BY a.typ INTO CURSOR typdistr

*preposition subordinates that follow the prep (immediate are all OP/OP2 with two postpositional TE/MONON (kaityp=k)
SELECT d.typ,count(*) from hierpair c,tempdbf3 a,tempdbf3 b,report d WHERE c.subrecnum2>c.recnum2 AND c.subrecnum=b.recnum AND c.recnum=a.recnum AND a.gramclas$''PM'' AND b.report=d.report GROUP BY d.typ INTO CURSOR typdistaft

*distribution of report types on subordinates preceding prepositions
SELECT d.typ,count(*) from hierpair c,tempdbf3 a,tempdbf3 b,report d WHERE c.subrecnum2<c.recnum2 AND c.subrecnum=b.recnum AND c.recnum=a.recnum AND a.gramclas$''PM'' AND b.report=d.report GROUP BY d.typ INTO CURSOR typdist1


a. subordinates that precede their prepositions or pseudo prepositions (mostly immediate)
SELECT b.report,b.word,b.kaityp,d.typ,a.report,a.word,c.* from hierpair c,tempdbf3 a,tempdbf3 b,report d ;
	WHERE c.subrecnum2<c.recnum2 AND c.subrecnum=b.recnum AND c.recnum=a.recnum ;
	AND a.gramclas$''PM'' AND b.report=d.report into cursor subefor
*144 (3705 follow)


b. subordinates that follow their prepositions or pseudo prepositions
SELECT b.report,b.word,b.kaityp,d.typ,a.report,a.word,c.* from hierpair c,tempdbf3 a,tempdbf3 b,report d ;
	WHERE c.subrecnum2>c.recnum2 AND c.subrecnum=b.recnum AND c.recnum=a.recnum ;
	AND a.gramclas$''PM'' AND b.report=d.report into cursor followlist
	
', NULL);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (11, NULL, N'ellipsis needs verb, 2+ immed subordinat', N'ellipsis row (when to add)              ', N'verbal ellipsis is supplied only in order to coordinate two dependent elements into a separate implied unit', NULL, N'Normally ellipsis does not need to be supplied (expanded row in gcvers5 with ellips>0 and recnum>200000).
It needs to be supplied when there are two or more direct dependents
	that need to be associated into an implicit unit and distinguished from other units.
If there are no dependents, normally it is unnecessary.
If there is only one dependent, normally it can be handled with 
	1. phras=FRAG (possibly report=DD)
	2. a conjunction with another element of an existing unit.
The objective is to have ellipses only when necessary.
Normally the elliptical gramclas=V.
excode=''e'' is the elliptical exception
sqlnum=17 is the constraint number
', 17);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (12, NULL, N'ellipsis row (recnum>200000) filled righ', N'ellipsis row (valid values)             ', N'If an ellipsis row is added to gcvers5.dbf, certain fields must be filled out, and others must not be filled out.', N'Correct completion of a new added ellipsis row in gcvers5.dbf:

Certain fields must be filled out (sqlnum 18)
The recnum must point to an original row by adding 200000.
This is the period source (the bk,period,sen,period2,verse)  (sqlnum140,141)
The point2 word source must match lemprofil (sqlnum 140,142)
The point3 parsing source must match a set of persing (sqlnum 140,143)

recnum2 is replaced in gcvers5 and everse (different number not related) in every run of everse.prg
', N'How to add an ellipsis row.
There are two methods:
1. (for the nearby supplied rule:
	a.  curson on the supply row. SCATTER MEMVAR
	b.  INSERT into gcvers5 from MEMVAR
	c.  manually change the RN to 1+ physical target RN
	d. manually change RECNUM to 200000 plus a source original row in same period.
	e. alter suptr in other rows. fix kaigrp, ellips,point2, point3, report, phras
	f. remove the fields like seq, orig, wd, etc
2. Add row manually (ctrl-Y)
	a. fill out recnum,rn,point2,point3,ellips
	(the new row should be visible in the right place)
	b. position cursor on the new row and run ellipstrans
	c. fill out report,phras,suptr and make other row pointer adjustments.

Then run everse to do syntxsql constraints.

', 18);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (13, NULL, N'verb with 2+ subj needs conj            ', N'report, subject, verb with 2 needs conj ', N'verb with 2+ subjects needs conjunction ', NULL, NULL, 139);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (14, NULL, N'irregular preposition needs OP2         ', N'report, irregular preposition needs OP2 ', N'irregular preposition needs genitive OP2         ', NULL, NULL, 137);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (15, NULL, N'kaigrp has 1 generl report, 1 typ       ', N'kaigrp, report, kairep, typ             ', N'the regular members of a conjunction group must have the same general report and the same type
', N'kaigrp generally has the same report.
specifically, it has the same report.kairep.
(every kairep has 1 report.typ)
SELECT kairep FROM report GROUP BY kairep HAVING count(distinct typ)>1
excode=K are exceptions.
', NULL, 5);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (16, NULL, N'intermingld kaigrps need dif report/clas', N'kaigrp intermingled                     ', N'intermingld kai group members need different report or gramclas to distinguish themselves', N'
Conditions (interminged kaigroups):
1. two regular members of the same kaigrp (a,c) with another regular kaigroup member between them (b)
a.kaigrp>0 AND b.kaigrp>0 AND a.kaityp$''a '' AND b.kaityp$''a '' AND c.kaityp$''a ''  AND a.kaigrp=c.kaigrp AND a.period2=b.period2 AND a.recnum2<b.recnum2 AND b.recnum2<c.recnum2  AND a.kaigrp<>b.kaigrp

Prohibited result:
2. the report and gramclas of the 2 kaigrp are the same
 AND a.report=b.report  AND a.gramclas=b.gramclas ', N'at the 10% stage, intermingled have different report except for 1 case.
That differs in gramclas.
The constraint could be improved by report.kairep and report.clas.
But that slows it down too much with 5 input dbfs.
', 147);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (17, NULL, N'original rows must lack ellipsis codes  ', N'ellipsis row (valid values)             ', N'original rows of gcvers5 (from GRAMCORD) must not have signs particular to added elliptical rows.
', N'if ellipsis='' '' and gramclas>'' '' (excluding punctuation rows)
	then the word should lack "()" except for "CRASIS" and the recnum should be less than 200000.
	', NULL, 80);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (18, NULL, N'substantive article needs phras SOME    ', N'gramclas article, substantive, phras    ', N'substantive article must have phras=SOMEx', N'if gramclas=A and report.typ=S
	then phras=SOMEx
', NULL, 132);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (19, NULL, N'if some verb is complete, finish sentenc', N'sentence completion, finite verb        ', N'The complete NU sentence needs ', NULL, N'If one verb is complete for the NU sentence, then complete all verbs.

comple verb:
1. gramclas=V and report>'' ''
2. suptr=0 and report>'' '' and phras = ICLAU or FRAG or report=DCLAU
3. suptr>0
', 30);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (20, NULL, N'sentence only has couple incomplete word', N'sentence completion, few incomplete word', N'A sentence that is nearly complete should be completed.
', NULL, NULL, 31);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (21, NULL, N'suptr>0/(phras=ICLAU/FRAG) needs report ', N'word completion                         ', N'If the word row has bare completion, it must also have report coded.
This rule applies to all rows of gramclas5 except punctuation: original and elliptical

barest definition of word completion is:
suptr>0 or phras = ICLAU or FRAG or phras=report=DCLAU
', NULL, NULL, 32);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (22, NULL, N'incomplete sentense suptr may not cross ', N'sentence completion, crossover          ', N'the incomplete sentence may not report to an element of a complete sentence.', NULL, N'Even if the NU sentence has all complete words, and all its suptr stay within bounds,
	words from other, incomplete, sentences could possibly have suptr that point into the complete sentence.
They need complete segregation.

I suspect that this is redundant,
	since the stray subordinate would come from a different NU sentence,
	and there is a prohibition against creating a main clause from two NU sentences.

However this is an early stage sql to decide which gcvers5 sentences go into everse/tempdbf3.
	It is done prior to the validation of main clauses.
	', 35);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (23, NULL, N'somegrp:1 phras=SOMx and recnum=somegrp ', N'somegrp, phras=SOMEx                    ', N'somegrp has only 2 members and the first one has phras=SOMx, and somegrp=recnum.

sele * from tempdbf3 where phras=''SOM'' and recnum<>somegrp or report=''MEN '' and word=''MEN '' and recnum<>mengrp into cursor temp1', NULL, NULL, 131);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (24, NULL, N'mengrp: 1 word=MEN recnum=mengrp        ', N'mengrp, report=MEN, word=MEN            ', N'mengrp has only 1 member where word=MEN and mengrp=recnum on that word row.
', NULL, NULL, 131);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (25, NULL, N'ellipsis recnum is 200000 + orig        ', N'ellipsis row recnum                     ', N'ellipsis rn is sequential and unique   ', N'ellipsis recnum is 200000 + orig

the recnum and rn of the elliptical rows (manually assigned), must be unique in gcvers5.dbf (sqlnum 145,146)
', NULL, 145);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (26, NULL, N'ellipsis rn is sequential and unique    ', N'ellipsis row rn                         ', NULL, NULL, NULL, 146);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (27, NULL, N'SOME1 on O/OS before MEN/DE             ', N'men/de phras=SOME1                      ', N'the phras=SOME1 must occur in a row
	1. with somegrp>0 with mengrp>0 and
	2. with the article or lemprofil=OS (with substantive report.typ=S) and
	3. one physical word before the word=MEN/DE and report=MEN (kaityp=k)
	4. it is nom or accus.
	5. it is OS, exept for plur-masc OI=articular.
	', NULL, N'phras=SOMEx is always substantive.

SOME1 always occurs in a MEN/DE set, but not on all MEN/DE sets.
It occurs on every substantive O MEN or OS MEN, but not on articular O MEN.
It occurs on O DE if O is substantive and it occurs in a mengrp, but not otherwise.
', 130);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (28, NULL, N'SOME2 artcl before DE, mengrp=0         ', N'somegrp, phras=SOME2                    ', N'indefinite (isolated SOME) phras=SOME2 needs   
	1. somegrp>0, mengrp=0
	2. substantive article, 1 word physicallly before (word=DE with no report=MEN)
	3. plural
	4. usually masculine nominative
', NULL, NULL, 125);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (29, NULL, N'SOME3 artcl/OS before DE-ICONJ          ', N'somegrp, phras=SOME3                    ', N'definite (isolated IT) phras=SOME2 needs   
	1. somegrp>0, mengrp=0
	2. substantive article, 1 word physicallly before (word=DE with report=ICONJ)
	3. usually neuter, usually singular (nom/accus)
', NULL, N'SOME and SOME1 are in the mengrp with MEN/DE
SOME2 and SOME3 are isolated article DE with no MEN.

SOME3 precedes DE with report=ICONJ  definite SOME (like pronoun IT with antecedent)
SOME2 precedes DE with report=K (it is rare)  indefinite SOME

SOME 4 has 2 articles in a row, the first one being substantive (does not modify a later substantive)
	and the second one being an articular genitive, not agreeing.
	', 128);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (30, NULL, N'SOME4 artcl before non-agreeing GEN     ', N'somegrp, phras=SOME4                    ', N'Substantive non-agreeing article before a genitive article
	(the article is substantive because its headword is verbal, not declensional)
', NULL, NULL, 129);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (31, NULL, N'Independent Fragment discourse/subject  ', N'phras=FRAG                              ', N'Independent fragment may have any report if it is main (suptr=0)
But if it is is subordinate (suptr>0) it must be discourse (report=DD or ID or the SUBJ of passive discourse GEGRAPTAI)', NULL, N'Every main unit is headed by suptr=0 and
	1. phras=ICLAU and report=ICLAU or
	2. phras=FRAG  (report=anything)
	3. report=DCLAU (and phras=DCLAU)
Every independent unit (ICLAU/FRAG)
	1  phras=ICLAU and superior.gramclas=V
	2. phras=FRAG and report=DD,ID,SUBJ
	
1. phras=ICLAU, report=ICLAU,			suptr=0		main clause
2. phras=ICLAU							suptr>0		independent (nonmain) clause
3. phras=FRAG							suptr=0		main nonverbal fragment
4. phras=FRAG, report=DD,ID,SUBJ		suptr>0		nonmain nonverbal fragment
5. phras=DCLAU, report=DD				suptr>0		nonmain infinite fragment
INCPL incomplete (may be main or not
the trouble with main is nonmain. main/bound antonyms
bound
All clauses and (verbal) units are:  independent or dependent (

************************************************************
', 148);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (32, NULL, N'ICONJ/DCONJ not on same word            ', N'policy,period2,ICONJ/DCONJ              ', N'No word may have report=ICONJ once and DCONJ another time.
Dependency is constant per conjunction. This determines clause independency.
Absolute clause dependency may override NU periods.

', NULL, N'See gcvers5.altdepend??
See excode=v
See issues.comment for issue=ICONJ/DCONJ period2 policy 
for an overview of issues connected with dependency and periods


', 149);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (33, NULL, N'DCONJ always only with DCLAU            ', N'phras=DCLAU,report=DCONJ                ', N'Every phras=DCLAU needs a subordinate report=DCONJ.
And only phras=DCONJ may have subordinate report=DCONJ.', NULL, N'frequently this problem is on the later kaigrp member with phras=DCLAU.
Then the solution is to set shardinf=1 on the row with report=DCONJ', 150);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (34, NULL, N'DCLAU and ICLAU do not mix in kaigrp    ', N'phras=DCLAU/ICLAU, kaigrp               ', N'different phras=CLAU do not mix in kaigrp.
', NULL, N'exception ''k''$excode
', 151);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (35, NULL, N'DCLAU and discourse needs justification ', N'justify phras=DCLAU discourse           ', N'if phras=DCLAU and report is discourse, 
	the type of report (mostly ID) must be tracked in the justification file discourstrack.dbf
	', NULL, NULL, 152);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (36, NULL, N'word=MEN must have report MEN/T         ', N'lemprofil=MEN, report=MEN/T             ', N'word/lemprofil=MEN must have report=MEN/T', NULL, NULL, 122);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (37, NULL, N'report=MEN needs wd=MEN/DE,mengrp,kaigrp', N'report=MEN,word=MEN/DE,mengrp,kaityp    ', N'report=MEN needs word/lemprofil=MEN/DE and mengrp>0 and kaityp=k', NULL, NULL, 120);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (38, NULL, N'mengrp 1 MEN 1st then 1+ DE order       ', N'mengrp,word=MEN/DE order                ', N'the mengrp must consist of
1. one word=MEN first
2. followed by one or more word=DE
each MEN/DE word has mengrp>0 and report=MEN
', N'
', NULL, 121);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (39, NULL, N'SOME TIS,ALLOS,ETEROS with MEN/DE       ', N'phras=SOME,wd=TIS,ALLOS,ETEROS          ', N'phras=SOME on the words TIS,ALLOS,ETEROS before MEN/DE in mengrp
', NULL, NULL, 126);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (40, NULL, N'somegrp paired with phras=SOMEx         ', N'somegrp paired with phras=SOMEx         ', N'somegrp is always paired. the first member has phras=SOMEx
the second member is word=MEN/DE
', NULL, NULL, 127);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (41, NULL, N'kaityp=k means report=K,EIMJ,OPPOS      ', N'kaityp=k means report=K,EIMJ,OPPOS      ', N'kaityp=k if and only if report=K,EIMJ,OPPOS', NULL, NULL, 1);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (42, NULL, N'typ for report & phras equal if notempty', N'report.typ = phras.typ                  ', N'If a record has a phras, and the report.typ for that phras is not empty and the report typ for the report is not empty,
	then the two types must be equal
', NULL, NULL, 153);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (43, NULL, N'somex adj men except some5              ', N'phras2=SOMEx,MEN are adjacent           ', N'in the somegrp for SOME thru SOME4 (but not SOME5) the phras2 SOMEx and MEN are adjacent in order.
', NULL, NULL, 154);

INSERT INTO [syntxrul] ([RULNUM], [OBS], [DESC], [TOPIC], [ENGRULE], [TECHRULE], [COMMENT], [SQLNUM]) VALUES (44, NULL, N'each mengrp needs somegrp               ', N'mengrp, phras2, somegrp                 ', N'1. every mengrp needs at least 4 rows with somegrp>0
2. every phras2=MEN, SOME , SOME1, SOME5 in mengrp needs somegrp>0 and the rest need somegrp=0
3. each phras2=MEN in mengrp needs a different somegrp (some mengrps have a somegrp=0 and some do not)
', NULL, NULL, 156);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (2, N'kaigrp,kaityp,distlhd,gntnum,hdptr,distldep,report=K/EIMJ/OPPOS/THAN -- conjunctive coordinating conjunctions           ', N'*out of date
kaigrp (coordinate constructions) are the primary method of word economy in greek (the second being ellipsis). kaigrp is a major issue in the word grammar.
conjunciton (report.typ=K) is one of the big 5 report types A,B,J,K,S, though only BJS lead multiword structures.
If a verb has 2 subjects, they will usually be tied together by the conjunction KAI.
This effectively forms two propositions, with each subjecting having the same predicate.
This is a sharing of inferiors of the same type as long as the inferiors are joined in a coordinate construction.
All memers of all coordinate constructions must have the same superior (hdptr) and the same generalized report report.kairep (a slight generalization of report).
kaigroup subordinates follow normal hierarchy rules, which permit multiple subordinates for each superior.
report=SUBJ/DO/IO/GEN require kaigrp if more than one report (directly) to the same superior.
Shared inferiors (distldep>1) represent a major escalation of word economy through the coordinate construction.
Shared inferiors are an anti-hierarchical method of distributing one inferior to multiple superiors.
Each shared dependent reports directly thru hdptr to its proximal superior (hierarchical), a member of a kaigrp,
	and via the kaigrp to one or more distal superiors (non-hierarchical).
In other words, the proximal hdptr-system represents all words and comprises a strictly hierarchical system, but the distal system does not.
The shared dependent may not have any distal superiors between it and its proximal superior (represented by hdptr).
Inferiors of the kaigrp often report to individual members without being shared (distldep=0).
Normally, shared dependents report to all members of the kaigrp (distldep=1). 
However, shared dependents may report to more than one of the kaigrp members, but to less than all (distldep=2).
Shared inferiors at first may appear obscure, or even unnecessary since they are not part of the regular hierarchy,
	and their relations are not much different from other distant relationships like antecedents or cross-sentence relationships.
However they are indispensible to the system because a number of grammatical functions are determined by the presence of types of inferiors,
	and often these inferiors are distal, not proximal.  DCLAU,RCLAU,QCLAU,GNABS and all the articular(report.artic=Y) reports are examples.

The kaigrp number = the gntnum of the first regular member.
Regular members have kaityp=blank or a (for asyndeton).
All the conjunctions have the same kaigrp, but their kaityp is usually k, or sometimes r/t
It is not usually understood by English speakers that Greek conjunctions are binary operators, each hooking one more member to the groop.
The English conjunciton group with three members will have a comma and one conjunction, but the Greek will have two conjunctions unless it is asyndeton.
Optionally the kaigrp may have a leading conjunction (before the first member).
In my word grammar, each conjunction (coordinating or subordinating) is a SUBORDINATE of one and only one conjunction member.
This is opposite from the diagramming systems, which put the conjunction above the member. It disturbs people who see it.
However, it represents the way the Greek conjunction works, as opposed to the way the English conjunciton works.
The Greek conjunction points from the group to the next member.  It daisychains one more member onto the group at a time.
This subordination is very carefully thought out and serves the primary goal of the word grammar: facilitating the classification of grammatical relationships.
Each conjunction points (hdptr) to the next  physical kaigrp member. Each member with kaityp=blank requires its own unique conjunciton.
If distldep=2, than kaisup=2 for the subset of kaigrp members that share the shared dependent.
If two kaigrps overlap (intermingle) physically, they must be distingushed by report or gramclas so they do not become confused.
somegrp and mengrp are independent of kaigrp, even though mengrp performs a sort of conjunctive function.
Every class of word may fall in a kaigrp, but verbs account for more than the rest combined (80% finite, 80% of those independent).
In contrast, mengrp and somegrp (except for the offbeat CNTRX) are never verbs.
kaigrp are aways intra-sentence.
The conjunction of the first member of a kaigrp of independent finite verbs has kaigrp=0 and report=ICONJ.
It may be observed that this designation depends heavily on the NU period punctuation.

 






kaigrp processing

**kaityp=rt(comparison).k(conjunction), a(asyndeton, real), blank(real).
1. kaityp=k iff report$''K    ,EIMJ ,OPPOS''	
2. kaityp=t iff report=THAN
11. cond kaityp=r/t  (uses temp2, but that seems unnecessary)
	req: they are paired in a kaigrp (note: these kaigrp also have 2 regular members)
SELECT kaigrp FROM gnt WHERE kaigrp>0 AND kaityp$''rt'' GROUP BY kaigrp HAVING count(*)<>2 OR MAX(kaityp)<>''t'' OR MIN(kaityp)<>''r''
12. cond: kaigrp>0 and kaityp='' '' and kaigrp<>gntnum (non-initial, non-asyndeton, real kaigrp members) need
	req: some subordinate conjunction (kaityp=k/r/t) (if not, it should be marked kaityp=a(syndeton)
13. cond (converse of 12): kaigrp>0 and kaityp='' '' and (asyndeton, real kaigrp members) should not have
	req: any subordinate conjunction (kaityp=k/r/t) 
	(12 and 13 together are a definition of kaityp=a

**distldep
3. condition: distldep=1
	req: its hdptr points to a gntnum of real kaigrp member with kaigrp>0 and kaityp$''a ''
**kaigrp
4. cond: kaigrp>0  and kaityp$'' a'' (real kaigrp members)
	req: kaigrp needs more than 1 member
	req: all need same hdptr
5. cond: kaigrp>0  and kaityp$'' a'' (real kaigrp members)
	req: all need the same generalized report: report.kairep (exception K$excode)
6. cond: kaigrp>0  
	req: the physically first real kaigrp member has kaigrp=gntnum (the first member defines kaigrp#)
	(there was a converse, but it is logically superfluous)


with 14 we start to get into the distal inferiors. but it should be forbidden for kaityp$''krt'' to have distldep>0, so it is unnecessary for 14.

many seem to have 2 conjunctions. what is the story?
SELECT hdptr,MAX(word),MIN(word),MAX(report),MIN(report),MAX(kaityp),MIN(kaityp),count(*) FROM gnt WHERE kaityp$''krt'' GROUP BY hdptr HAVING count(*)>1
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (3, N'main complements: SUBJ/DO/IO                                                                                            ', NULL, NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (4, N'infinitive overview                                                                                                     ', N'*24Oct12
SELECT a.acfpair,a.grel,a.report,b.descr,count(*) FROM gnt a,report b WHERE a.report=b.report AND a.class=''n'' AND a.dfunc$''SJB'' GROUP BY b.roword3,a.acfpair,a.grel,a.report,b.descr

Mar09
SELECT a.report,a.hfunc,a.dfunc,a.fpair,count(*) FROM gnt a WHERE a.periodcmpl=1 AND a.class=''n''  GROUP BY a.hfunc,a.fpair,a.report,a.dfunc INTO CURSOR infdistr

sele a.*,b.cnt from infoutline a,infdistr b where a.report=b.report order by a.typ,a.typ2 into cursor  infdistr2
SELECT chap FROM gnt GROUP BY chap HAVING MIN(periodcmpl)=1 AND MIN(refcmpl)=0 INTO CURSOR please_finish_chapter_reference

see infctrl.dbf (gone)
see infoutline.dbf and files.dbf under filename=INFOUTLINE. (gone)
updated 5 criteria:
0. hfunc (typ 1-5 have hfunc=V, 
	(within hfunc=V)
	1. subj/pn(NOMINATIVE) (typ=1)
	   (complement)
	   2 DISCOURSE (typ=2)
	   (non-discourse)
	   	3 MARKERS (article/WSTE/PRJN) typ=3
	   	   (non-marker)
	   	   4 INTRANSITIVE (no do-sib, mostly alligned) typ=4
	   	   5 TRANSITIVE typ=5
6. typ=6 has hfunc=BJSP	   	   

SELECT b.acfpair,b.grel,b.report,reporta,count(*),b.represol2,MIN(a.class),MAX(a.class),count(distinct a.class) FROM gnt a,tempdbf1 b WHERE a.gntnum=b.hdptr AND a.lxcat=''V'' AND b.class=''n'' GROUP BY b.acfpair,b.grel,b.report,reporta,b.represol2 INTO CURSOR nreport

***************************************************************************************************************
*5 criteria of infinitive reports (with head verbs) (not OPI,NBJ  ,EPEXS etc) ordered by degree of intimacy Aug 08
***************************************************************************************************************
1					2			3			4			5
rept by lemprof	samesubj	DO-sib		SUBJA/O	dfunc
PERFN*(75)		yes			no			no			B periphrastic integration of the two verbs
NOBJI  * (36)		yes			no			no			S complement
NCS* (20)		largely		no			yes			S complement/object (volition) (NCS)
NBVM * (23)		yes			no			no			B purpose/ (intrans motion) [verbtype=m] (destinaiton?)
NBVP * (22)		largely 	not	yes			yes			B purpose (transitive)
NCT  *(12)		largely 	not	yes			no			S complement (transitive)
-------------------------------------------------------------------------------------------------------------------------------------------
IDN*	(70)		?			no*			yes			S discourse object (*reflexive only)
NBVG * (18)		?			yes			yes			B result
SUBJ (61)		?			yes			yes			S complement
*sqlnum=219	sqlnum=272	=170		=218		report.dfunc

see infctrl.dbf for the report that the infin of a given ctrl-verb lemma takes.
(sqlnum=215 broader discours)
The infamous 216 prohibiting the sib-DO from having the same subject with the infin (for NBVW /P/T) has been totally scrapped.
other minor specialized reports: NOA,COMPC,NBVG ,DO,EPEXN,IDNA,PNIDN,PNS,SUBJA
sqlnum=271 requires srcptr completedness for all infin with hdptr. (counts are head verb, not infin)
also sqlnum=275 prevents helping-verb predicate-dependents for periphrastic infin (report=PERFN)
(all the predicate reports to the content verb, the infinite verb)
***************************************************************************************************************
use infinacc.prg/dbf to help classify the infin report.
note that the infin lemma is completely irrelevant for the infin report.
the 6 general (not formally specialized) infin report are determined by head verb lemma (look in infctrl.dbf).

*******infinitival Decision Tree
Verbal Headword
1	structural marker
		Article
			accusative NOA (6) (substantive)
			genitive NBVG  (8) (adverbial purpose)
			dative NBVD  (1) (adverbial causal)
		NCONJ
			NBVW  (21)	(adverbial usuall with WSTE)
2	grammatical function (not object complements) (acfpair=SV,LV)
		SUBJ (72) this infinitive is subject of its head verb
		SUBJA (2) this infinitive is subject of another infinitive
		SUBJT
		PNS (5) this infinitive is predicate nominative to a subject infinitive.
		PNIDN (1) predicat nominativ infin of indir discours, obj of pass verb (PNS/PNSVD)
		DO (1) "I considered it necessary to go" a unique occurrance requiring a DO to match the OCJ. [eliminated]
3	Indirect Discourse (look in infctrl.dbf to see if head matches)
		IDN (82)
		IDNA (1) articular infinitive of indirect discourse
		DOIDN
4	general (no marker, not discourse) (look in infctrl.dbf)
	a	infin samesubj (same osrcptr) with head verb for all infinitives of this head verb,
		and head verb has no DO/DOSUN and infin has no SUBJ/SUBJA
			non-purpose
				PERFN (82) periphrastic (head=DUNAMAI, MELLW, ISCUW, ARCEW
				NOBJI    (39) other intimate relation between infin and head verb (OFEILW, plus volitional)
			prupose
				NBVM  (25) intransitive head verbs of motion such as ERCOMAI
	b	mostly infin samesubj but sometimes with not having the same subject with subja (no sib-DO allowed)
				NCS (24) QELW,BOULOMAI
	c	transitive (may be samesubj, but usually not) often has DO. may sometimes have SUBJA/O
			non-purpose
				NCT   (12)
			purpose
				NBVP 
NBVD,NBVG,NBVW		
		
Nonverbal head
1	adjectival	NBJ   (18) 		NBJW
2	adverbial	NBB  (4)		
3	infinitival (appositive)
		EPEXN (2)				EPXIA,GEN2I,GENI,TCLFT
4	prepositional OPI (181)
5	substantival
	a	pronomial
			nominative PN headowrd
				EPXOR (8)
			other
				EPXO (4)
	b	noun/adj
			anarthrous
				EPEXS (20)
			articular
				EPEXI (7)
		
SELECT r.unitaryv,r.subjao,r.acfpair,r.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''n'' AND NOT EMPTY(r.unitaryv+r.subjao) GROUP BY r.unitaryv,r.subjao,r.acfpair,r.report

There are 31 infinitival reports, and all but NOBJI/PRFN are distinguished precisely by the 8 report conditions. NOBJI/PRFN are lexically licensed.
SELECT r.unitaryv,r.subjao,r.dosib,r.artic,r.rcase,r.ord,r.slinkv,r.acfpair,r.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''n'' AND NOT EMPTY(r.unitaryv+r.subjao) GROUP BY r.unitaryv,r.subjao,r.artic,r.rcase,r.ord,r.slinkv,r.acfpair,r.report,r.dosib INTO CURSOR nunitaryv

SELECT unitaryv,subjao,dosib,artic,rcase,ord,sartic,acfpair,MIN(report),MAX(report),count(*) FROM nunitaryv GROUP BY unitaryv,subjao,dosib,artic,rcase,ord,sartic,acfpair HAVING count(*)>1














****************the stuff after this is old and not very helpful

report	     dn/dfunc  fpair 	cnt  subja-sibdo 
modify nonverb	<-
NBJ  		JS	5	12	adv inf mod adj (maybe should be obj of adj) (no subja)
APPN		SS	2	2	subst inf mod infin (no subja)
EPEXO		SS	2	2		subst inf mod nom pronoun (is like app?)
EPXOR		SS	2	6	2	subst inf mod obliq pronoun
EPEXI		SJ	J	4	1	artic inf mod noun (no subja)
EPEXS		SJ	J	14	1	anarth inf mod NJ subst (no subja) 
OPI			PS	3	36	19	prepositional infin
modify verb as S
PNS		VS	1	3		link head verb (no subja) links to pronomial subject.
SUBJ		VS	1	37	17
SUBJA		VS	1	2	1	

IDN*		VS	1	44	14	subja, no sib-do (discourse)
IDNA
NBVD *	VS	1	17	5	subja, no sib-do (not discourse, semantic diff) ctrl.subj/antpt,inf.subj/antpt may diff

NOBJI  *	VS	1	66		no subja, no sib-do (not discourse, semantic diff)ctrl.subj/antpt=inf.subj/antpt

NBVP **	VS	1	24	-5	sib-do, no subja
COMPX**	VS	1	4	-4	sib-do, no subja (not purpose, semantic difference)

NBVW ***	VS	1	8	8-1	***NCONJ marker
NOA***	VS	1	9	-1	***articular, subja
COMPC
NBVG 

*/**IDN,NOBJI  ,NBVP ,COMPX differ by lemma.

SELECT a.report,a.hfunc,a.dfunc,a.fpair,count(*) FROM gnt a WHERE a.periodcmpl=1 AND a.class=''n''  GROUP BY a.hfunc,a.fpair,a.report,a.dfunc INTO CURSOR infdistr

sele a.*,b.cnt from infoutline a,infdistr b where a.report=b.report order by a.typ,a.typ2 into cursor  infdistr2

infin sql''s: 
170 helpverb_ofinfin_compi_or_idn_maynot_have_do      
(171) (compn)
172 lemma_cannot_govern_NOBJI  _and_NBVP            
(190)?
215 verb_maynot_head_both_infin_complem_and_discour
216 ctrl_verb_must_not_take_do_and_inf_w_same_antpt_ex
218 only_certain_inf_reports_allow_subja              
219 compi_compp_idn_compx_compd_exclusiv_ctrl_verb_lem
(271) (completeness)
see infinacc.prg/dbf


*distribution of infinitives in gnt (report)
report typ sclas cnt description
NOA B	V   4 	articular infinitive complement (TO/TOU)* (* means the report is exclusively infinitival)
NBVW  B V   7 	infinitive governed by PRIN/WSTE/WS (report=NCONJ)*
NBVP  B V 13 	inf purpose/result. =NOBJI   with other helping verbs*(compa/n/p are approx equiv semantically)

NOBJI    B  V 64 	infinitive complement * (the head verb for the infinitive is the helping verb)
EPEXN B  V   2 	inf in apposition to an infin *

EPEXI 	J   NJ 4 	articular epexegetical infin to subst *
EPEXJ J  J    11 	infinitive complement to adjective*
EPEXS J  NJ11 	anarthrous epexegetical infin to subst  *

The three accusatives (1. SUBJA of infin, 2. DO of infin, 3. sib of infin=DO of ctrl-verb)
1. it is assumed that infin.antpt<>DO.antpt.
2. it is assumed that infin.antpt=SUBJA.antpt.
3. sib may be DO of head verb if infin.antpt<>sib.antpt or if head verb=''AFIEMI or PEMPW. Otherwise, there can be no sib DO.

EPEXO S  O   8 	appos defining pronoun 
SUBJ  	S   V 35 	subject 
DO    	S   V   4 	direct object 
IDN   	S   V 40 	infinitival indirect discourse *
PNS   	S   V   3 	predicate nominative substantive
OP    	S   P 28 	object of preposition

help_verb_ofinfin_withdo_hasrep_compp HLP20 (trivial with only 2 cases) (sqlnum=170)
SELECT * from gnt a, gnt b,report r WHERE a.hdptr>0 AND a.hdptr=b.hdptr AND a.report=''DO '' AND b.mood=''N'' AND b.report=r.report AND r.typ<>''S'' AND b.report<>''NBVP ''

distribution by report of infinitives in gnt.dbf
SELECT a.report+'' ''+r.dfunc+STR(count(*),4)+'' ''+MAX(r.descr),r.sclass,r.hfunc;
	FROM everse a,everse b, corresp c,report r;
	WHERE a.gntnum=c.subgntnum AND c.gntnum=b.gntnum;
	AND a.mood=''N'';
	AND a.report=r.report ;
	group BY a.report,r.dfunc,r.sclass,r.hfunc

ordered subset of report.dbf
SELECT * from report where (report$''EPEXO,DO   ,OP   ,PNS  ,SUBJ '' OR class=''n'') AND phrasrep$''br'' ORDER BY typ,report
************
The main question is how, objectively, to tell between NOBJI   and NBVP . It is in the helping verb.
When I look at the helping verbs, they are obvious to me individually.
No verb is used both as a helping verb and for purpose/result in different places.

SELECT a.lemma,b.report,count(*),MAX(a.gntnum) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.gramclas=''V'' AND b.report$''NOBJI  ,NBVP '' GROUP BY a.lemma,b.report
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (5, N'adjectival adjuncts (including articles)                                                                                ', N'*****articles
all articles (gramclas=A) are explicit covered under report or phras2 in ''A''$report.clas.
(only ART2S/CLASA are covered in both.)
and no other gramclas shares any report with articles.
So all 16779 coded articles share one of the 6(7) article report/phras2, and no other words share one of those report/phras2.
So all articles are used in one of those 6/7 ways.

SELECT report,phras2,lemma,gntnum from gnt WHERE report>'' '' AND hdptr>0 AND gramclas=''A'' AND (not report in (sele report FROM report WHERE ''A''$clas)and not phras2 in (sele report FROM report WHERE ''A''$clas))

SELECT report,count(*) FROM gnt WHERE report>'' '' AND report<>''ART2S'' and hdptr>0 AND gramclas=''A'' AND report in (sele report FROM report WHERE ''A''$clas) GROUP BY report ;
union SELECT phras2 as report,count(*) FROM gnt WHERE phras2>'' ''  AND hdptr>0 AND gramclas=''A'' AND phras2 in (sele report FROM report WHERE ''A''$clas) GROUP BY phras2;
	into cursor artdistrib
	
16779

SELECT count(*) FROM gnt WHERE hdptr>0 AND report>'' '' AND gramclas=''A''

report=A  article before its declensional head (may also be preposition=EX, improper preposition=PERAN, even adverb=NUM or interjection=AMJN)
report=ART2 the article in second position (appositional, following the head, may be more than one)
report=AC article on finite verb
report=ARTI article on infinitive
phras=CLASA  substantive article before DE or before genitive (class shift).
phras=CNTRA substantive article in the MEN/DE contrast.
(ART2S is used with CLASA for second position substantive articles before genitive)
TA MERJ KAISAREIAS, TJS FILIPPOU', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (6, N'completion of columns for sentence, ellipsis rows                                                                       ', N'Ellipsis means "left in (the mouth/mind)" as opposed to "expressed out of the mouth"
The elliptical word is implied rather than expressed.
In order to complete the hierarchical relations between words in their clauses, SOME of the elliptical words are supplied for gnt.dbf
It is important to understand that supplying elliptical words in no way implies any kind of judgment on the original syntax, that the words were left out of that the original expression or should have included them. All languages are somewhat elliptical, but Greek is more elliptical than English.  Ellipsis is a form of word economy, like coordinate constructions and personal verb endings.

Most elliptical words are verbs because they form the syntactical structure needed to hold the words of the sentence together.  Almost all of the elliptical words are borrowed from the immediate context, or are a form of EINAI in nominative sentences (where the nominative subject is linked to a predicate (noun/adjective/adverb) without an explicit verb. The predicate positions of anarthrous adjectives often play a role in identifying nominative sentences.

Coordinate constructions theoretically form the basis for ellipsis because if a verb has a compound subject, the it could be broken into two complete sentences (by supplying another copy of the elliptical verb).  However, even if the subject and direct object are both coordinate constructions, this is not usually done.  The condition other than nominal sentences that most often requires an elliptical verb (a duplicate of an original) to be supplied is where both a additional subject and an object are supplied in way that indicates that those two go together, but they do not go with the original subject and object because they contrast somehow, for example with a negation. In that case, we have an implied multi-word unit. Supplying the ellipsis is the method of grouping these words in their own unit, separate from the words in the contrast unit. For this reason, the supply of the ellipsis must usually be justified with more than one dependent.  The majority of the elliptical words, other than nominal EINAI, will be coordinate construction members.

Most of the attributes (columns) of the elliptical supply word are borrowed from one of three sources:
1. the clause source is the word pointed to by the gntnum-200000. This gives the verse, sen, period etc.
2. point2 is the context (lemma) source.  This is the public explanation for most ellliptical words other than nominative EINAI.
3. point3 is the parsing source.

The row may be added by scatter memvar,insert into gnt from memvar.
The first trick in adding the elliptical row is to place it correctly by borrowing the previous rn and adding 1.
The next trick is to use the adjacent or nearby gntnum for the permanent row identifier, adding 200000.
Next the ellips,point2,point3 are filled and run ellipstrans.prg andor ellipsblank.prg
Of course the report,hdptr,phras,phras2 etc must be completed and the pointers of the other rows adjusted.


*****************************exhaustive list of complete word/structures: report>0 and
complete:		report is valid and structure is bound or main
complete:		report>'' '' and (hdptr>0 or hdptr=0 and (report+phras$''DCLA DCLAU,ICLA ICLAU'' or phras2=frag)
incomplete:	report='' '' or (NOT report+phras$''DCLA DCLAU,ICLA ICLAU'' and NOT report+phras2$''TITLEFRAG ,SALU FRAG '')
			sufficient													necessary

hdptr	report			phras				phras2
>0		icla/dcla/salu/ no	iclau/dclau y/n		n			bound

hdptr>0.	report<>icla,dcla,salu,title.	phras=iclau,dclau				phas2=blank				bound
hdptr>0	report<>icla,dcla				phras<>iclau,dclau			phras2=frag				bound
hdptr=0	report=icla,dcla				phras=iclau,dclau				phras2=blank				main
hdptr=0	report>DD,SUBJD			phras=blank maybe			phras2=frag				main 


report=icla,dcla (2) 	main clause, then hdptr=0 (1);	phras=iclau,dclau (3);		phras2=blank (4)
report=salu,title (2)	main fragment, then hdptr=0 (1);	phras=blank (3);			phras2=frag (4)
hdptr=0			

complete	report>'' '' and (hdptr>0										report>'' '' and hdptr>0 or hdptr
main		report=icla/dcla/title/salu or hdptr=0 and phras2=frag 	

1. 	hdptr>0		bound
2.	hdptr=0		main
	a. report=iclau							always main independent
	b. report=dclau						always main dependent (very few)
	c. report=title/salu						always main fragment
	d. phras2=frag						', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (7, N'relative and interrogative clauses                                                                                      ', N'Layers are important in determining relative and interrogative clauses.
Each relative clause must have a relative pronoun in its layer, not necessarily in its section.
Every clause that contains a relative pronoun in it its layer is a relative clause.
A clause (unit) that contains a relative pronoun in a subclause but not is its layer is not relative clause.

The relative clause phras=RCLAU requires a relative pronoun in its layer phras2=RPx.
The rptr of both rows points to the other. (they may be separated by more than one rank)
Alternatively, the RCLAU requires RCONJ, which is its immediate subordinate (proximal, or distal thru kaigrp).
The same requirements holds for QCLAU, QP and QCONJ.
(a difficult wrinkle occurs in 1C15: 6 involving shared dependent 2 ranks below the kaigrp)

	discourse (primary if hdptr>0 and report=DD,ID,IDN,SUBJD or hdptr=0 and quot1>0 discourse markers)
		independent	
			main			p(hdptr=0 and quot1>0: phras=ICLAU)
			bound			p(hdptr>0 and report=DD,SUBJD: phras=ICLAU)
		dependent			p(hdptr>0 and report=DD,ID,SUBJD: phras=DCLAU,QCLAU)/s
		infinite				p(hdptr>0 and report=IDN: phras=INF)/s
		nonverbal			p(hdptr>0 and report=DD/SUBJD: phras=FRAG)/s
	nondiscourse	(report<>DD,ID,SUBJD) (primary if hdptr=0 and quot1=0)
		independent	
			main			p(hdptr=0 and phras=ICLAU
			bound			s(hdptr>0 and report<>DD/SUBJD: phras=ICLAU)
		dependent			p(hdptr=0 and phras=DCLAU rare)/s
		infinite				s(hdptr>0 and phras=INF,PART,GNABS)
		nonverbal main	p(hdptr=0 and phras=FRAG) if main)/s

Every structure (by its lead word) falls into:
	primary
		nondiscourse  (hdptr=0 and quot1=0)
			phras=ICLAU 
			phras=DCLAU(report=DCLAU there is only one so far)
			phras=FRAG 
		main discourse (hdptr=0 and quot1>0)
			phras=ICLAU 
			phras=FRAG 
		bound discourse (hdptr>0 and quot>0) (report=DD/ID/
			phras=ICLAU 
			phras=DCLAU/QCLAU 
			phras=INFIN
			phras=FRAG 
			


Structures
	type1
		independent clause 	phras=ICLAU (hdptr>0:bound, or hdptr=0:main)
		dependent clause		phras=DCLAU/RCLAU/QCLAU (hdptr>0)
		infinite unit				phras=INF/PART/GABS (hdptr>0)
		nonverbal (nonunit)	non of the above	(hdptr=0 or report=DD/SUBJD iif phras=FRAG)
	type2
		bound discourse		in unit with hdptr>0 and report=ID,DD,IDN,SUBJD or discours=1
		main discourse		in sentence (hdptr=0) with quot1>0
		nondiscourse			not in bound or main discourse
	type3 (discourse: may be main, independent bound, dependent, infinite or fragmentary)
		primary discourse		a structure as identified in type 2 (based on the leader.report/quot1)
		secondary	 discourse	a proper substructure in a discourse structure

					direct		indirect
		ICLAU		DCLAU/RCLAU/QCLAU	INF			FRAG
Primary				
	nondiscourse (main)
		992			1									24
	main discourse
		115	
	bound discourse
		228			6		78				38			15
		ICLAU		DCLAU/RCLAU/QCLAU	INF/PART other
Secondary (proper subset of primary structures)
	nondiscourse		
		14				435					1149		32969
	discourse (may be bound or main)			
		41				229					5			2828

all words and their structures fall into one member of a 2 x 3 x 4 matrix.
primary = main (hdptr=0) or lead discourse (report=DD,ID,IDN,SUBJD) but secondary do not have the main or lead discourse markers
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (8, N'constraints from report.dbf                                                                                             ', N'report.dbf is a lookup master for three gnt.dbf columns: report,phras,phras2.
rows of report.dbf are differentiated by phrasrep=r,f,2 respectively.
The columns of report.dbf supply a matrix of intra-row and inter-row constraint values (executed by syntxsql.prg/dbf).
For more details on the column constratins of report.dbf, see the columns in dbfcols.dbf (colnam=).
For more details on the row values of report.dbf, see report.comment.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (9, N'dependent clauses and subordinating conjunctions                                                                        ', N'Overview of clause types and conjunctions.
Dependent clauses (phras=SCLAU led by finite verb) must be marked by one direct subordinate, a subordinating conjunction (report=SCONJ) and no other word may have SCONJ as an immediate subordinate. (SCONJ-SCLAU are 1-to-1).
(If the SCLAU verb has more than one conjunction, the second one is marked report=CONJ2)
phras=RCLAU/QCLAU are also subordinate (=dependent) clauses, although SCLAU is the default phras for dependent clauses.
Normally these two are distinguished from SCLAU by the having a relative or interrogative pronoun (phras2=RPx, QPx).
However in some cases they are identified by conjunctions report=RCONJ or QCONJ, instead of pronouns.
The boundary between the frequent SCONJ and the infrequent RCONJ/QCONJ may need adjusting, with the corresponding adjustment of SCLAU with RCLAU/QCLAU. (these particular boundaries are not yet defined objectively enough)
Every finite verb determines a clause and every clause is led by a finit verb, explicit or elliptical.
All finite verbs that lack SCONJ/RCONJ/QCONJ/RP/QP are leads for indepnedent clauses (phras=ICLAU), 
	whether they are main (hdptr=0) or bound (hdptr>0).
Normally a bound clause is dependent and a main clause is independent. 
But with discourse an independent clause may be bound, 
and a dependent clause may be main if the sentence is incomplete.
The infinitive phrase NCVBW is also paired with the unit conjunction NCONJ.
Conjunctions form one of the big four grammatical types (substantival, adjectival, adverbial, conjunctival). report.typ=S/J/B/K.
(report.typ=A, articular, goes essentially with J). The three big types are for multiword-structures, but the K-typ is always one-word.
There are two kinds of conjunctions: coordinating and subordinating. (besides distributing mengrp, and WS is in a kind of limbo now).
Coordinating conjunctions apply first to independent clauses.
The initial coordinating conjunciton has report=ICONJ and the subsequent ones have report=K.
The sompgrp and mengrp with their phras2 (e.g. MEN) and words (e.g. MEN/DE and substantive articles) form coordinate constructions 
	that are separate from the coordinate constructionss and do not track with them and do not distribute shared subordinates, 
	and are not confined to NU sentences as coordinating conjunctions and subordinating conjunctions are.
Subordinating conjunctions are SCONJ,RCONJ,QCONJ for dependent clauses (SCLAU,RCLAU,QCLAU), 
	and NCONJ for infinitival object (NCVBW).
Nonverbal words do not have subordinating conjuncitons.
When subordinate clauses are joined in a coordinate constructions, the first clause has a proximal subordinating conjunction or pronoun. Subsequent clauses in the coordinate constructions may or may not have their own proximal subordinating conjunction. If they do not, then they share the first subordinating conjunction (which has shrdinf=1/2). That shared dependent is their distal subordinating conjunction.


******
*Dependent conjunctions with clause.
sqlnum=149 prohibits 2 kinds of report (ICONJ,SCONJ etc) per lemma (word=EI, etc) across various occurances of lemma 
sqlnum=181 prohibits 2 subordinates (ICONJ,SCONJ etc)  (whether ths same kind or not) per 1 finit verb occurance (hdptr=gntnum).
sqlnum=179 prohibits 2 kinds of superior clause types (phras=ICLAU,RCLAU etc) for a given report (ICONJ,SCONJ etc)

5 SQL''s deal with CLAU$phras and CONJ$report.
149 each of these particular conjunction lemma only has one report value over all its occurrances in gnt
181 each occurance of a finite verb (clause leader) has at most one primary conjunction (subord) [excep report=CONJ2]
179 each kind of conjunction report has reports to only one kind of superior phras.

see related sqlnum 149,179,181

This SQL 181 is broader than the other 149 because it includes words like INA
This SQL 181 goes from 1 verb occurance to any subordinate conjunction,
	while SQL 179 goes from all occurances of a certain report to ther superior phras. 181 and 179 are like complements.
	but 179 is not confined to occurrances.
SQL 179 is broader than 149 and 181 because it extends to non-conjunctions.
SQL 149 is broader in that it addresses all reports for particular lemma.
SQL 176 requires RCLAU to have RCONJ or RP and QCLAU to have QCONJ or QP
SQL 150 requires SCLAU to have SCONJ.
(these requirements to not extend to ICLAU.)
SQL 171 requires NCVBW to be paired with NCONJ.
SQL 177,178 deal with RCLAU/QCLAU
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (10, N'discourse                                                                                                               ', N'25Apr15
The three main kinds of discourse are DIRECT (48%), INDIRECT (39%) and EXTENDED (13%) (see discstruhd.disctyp). All three are controled by a licensed discourse control word, which is usually but not always a discourse control verb (lexemev.disc1). The discourse control verb of direct and indirect disourse is a superior of the of the discourse (words), but the discourse control word of extended discourse is in a previous independent structure. Extended discourse consists entirely of independent structures. Denpendent and independent discourse structures are entirely dependent components of the discourse control word structure. Only some members of the discourse structures may be manually excluded with qnot1/2/3.
disc.dbf and discstruhd.dbf are autogenerated by syntxsql2.prg triggered on the functional side primarily by report.rdiscours and report=AQ, not on the lexical side by hlemrepsem or lexemev.disclem/disc1, which are after-creation syntxsql head lexical licensing constraints.

The three discourse types are broken into 12 subtypes (disctyp2.dbf), which are in turn broken into 37 disctyp2-report combinations (see view.view=discours_distrib under prk1view=109).

Discourse occurs within discourse sometimes, up to four levels deep (rare).  The four levels of discourse are displayed for the entire coded NT in disc_view from view.comment where disctribtyp=161 (alternately from tempdbf2/tempdbf2a from disc.prt). Unlike English, Greek direct discourse may have the complementizer or other subordinator. Main clauses are direct, but subordinate clauses also default to direct unless there is a person change from the perspective of the speaker, and infinitival discourse is indirect. Indirect relative clauses are often indirect discourse; about 10% of subordinate discourse clauses are direct. Most discourse is finite, and most of the rest is indirect infinitival discourse.

Discourse is generally the object of speach or perception (including thinking) and is generally accusative if direct or indirect. The entire set of words controled by one discourse control word is called a discourse expression. It is not necessarily a structure, even if it included the head, which it does not, because it may span independent structures and may lack some subordinates.

The majority of discourse has a direct or indirect discourse report or is an independent extension, but a 15% of discourse is epexegetical, this-cleft or call complements. Normally extended discourse shares a control word with direct or indirect discourse. However rarely it does not if the control word is in an uncompleted sentence or if NU has edited the periods so as to cut the epexegical discourse into a different sentence as in Romans 10: 8 and 9 where OTI cannot be not taken as a subordinator.

*lexical licensing
Normally discourse control verbs are licensed by hlemrepsem with reports involving DD or ID or CAL.(false for autogeneration)
SELECT * from gnt WHERE lxclass=''V'' AND gntnum in (sele discexpres FROM disc) AND NOT lemma in (sele lemma FROM hlemrepsem WHERE report=''DD'' OR report=''ID'' OR ''CAL''$report)
SELECT claustyp,report,count(*) FROM gnt WHERE class=''f'' AND (report=''DD'' OR report=''ID'') GROUP BY claustyp,report


The main columns in disc.dbf and discstruhd.dbf are
disctyp discourse type (direct-indirect-extended), type of discourse structure
disctyp2 discourse subtype
discexpress (the discourse control word)
discstruhd (the head of the discourse structure, 
			a dependent of the discourse control word in direct and indirect discourse, but independent if extended)
disclev (1,2,3,4) discourse level
eqptr/eqptr2 identifie the discourse control word for the independ structure head of extended discourse
ipers/ipersalt help identify person shift caused by indirect discourse
qnot identifies the exemptions from discourse structures
rdiscours is a complex licensing factor based on reports for discourse
lexemev.disclem: disclem=disctyp1>'' ''
lexemev.disctyp1 is another lexical licensing system (perception-expression-DOKEW) besides hlemrepsem.dbf
SELECT fcolnam. BROWSE LAST FOR ''DISC''$COLNAM 
For a discussion of why the disc system with three levels of entities is denormalized (simplified) into two tables,
	see colnam.comment under colnam.colnam=DISCEXPRES.

******** 21Apr19
What is the criterion for distinguishing which verbs take discourse and which do not?
Discourse takes up a quarter of all verb-verb pairs. It is important to define the line between discourse and non-discourse objectively, especially in the area of thought. 
Communications or involuntary perseption.
AKOUW is perception but UPAKOUW is voluntary perception and not discourse, even though control of involuntary perception may be somewhat intential.

ELPIZW takes one of the few DO subordinator clauses.
Subordinator DD/ID clauses are most common with discourse control verbs.
Discourse is for communication or perception (and involuntary thought).
Why not make ELPIZW a discourse verb of perception like DOKEW and make it a discourse control verb taking DD/ID clauses?
BOULEUW, BOULOMAI, QELW and ELPIZW are volitional choices, not mere perceptions.
They are not unitary verbs requiring the verbid to be same-subject.
In a way ELPIZW seems to govern a thought like FOBEW, which is a discourse verb, but FOBEW is considered involuntary.
SUMBOULEUW, a discourse control verb, is voluntary, but requires communicated thought, not mere perception.
SUZJTEW is discoure but ZJTEW is not. Speach and perception often both involve thought, but anything expressed is communication, involving an addressor and addressee.


*********older documentation below

22Nov15
*SELECT r.rdiscours,r.acfpair,r.grel,r.report,d.disctyp,MAX(g.claustyp),MIN(claustyp),count(*) FROM report r,gnt g,discstruhd d WHERE d.discstruhd=g.gntnum AND g.periodcmpl=''P'' AND r.report=g.report GROUP BY r.rdiscours,r.acfpair,r.grel,r.report,d.disctyp INTO CURSOR temp2
Discourse is divided into three types (disctyp=e/d/i) and 12 subtypes
I. Independent (external/extended: disctyp=e) 
	(discstruhd with hdptr=0 triggered by manually posted eqptr/eqptr2=discexpres) all direct
	reports=IMCLA (160),IFRAG (2),NO (1)
II. Dependent (internal: disctyp=d/i) 
	(discstruhd with hdptr=discexpres, triggered by report.rdiscours=DIc for report on discstruhd)
	1. direct dependent discourse (disctyp=d)
		A. direct: report=DD (rdiscours=D)
		B. call: report=OCALN,OCLAV,CALL,CALLN,CALLO,CALLP,CALNJ (rdiscours=D)
		C. subject: report=SUBJD (rdiscours=D)
		D. nominative quote appositive in REV: report=APPD (rdiscours=D)
		E. epexegetical/this-cleft clauses: report=EPEX,EPEXP,EPEXQ,EPEXO,NAMLN,TCLFT (rdiscours=c and claustyp=M)
		F. heads of a quote article: dependent report=AQ.
	2. indirect discours  (disctyp=i)
		A. indirect clause: report=ID, (rdiscours=I)
		B. infinitival indirect: report=IDN,IDNA,IDNG,DOIDN (rdiscours=I)
		C. head-noun discourse control: report=IDAG (rdiscours=I)
		D. call: report=OCALA,OCALL,CALLJ (rdiscours=I)
		E. epexegetical/this-cleft clauses : report=EPEX,EPEX1,EPEXB,EPEXR,EPEXO,TCLF2,TCLFT (rdiscours=c and claustyp=S/R/Q

The discourse tables disc.dbf and discstruhd.dbf are regenerated from report.rdiscours and eqptr/eqptr2 (minus qnot) for completed sentences each run of syntxsql2.prg. Every discourse word (gntnum=disc.gntnum) belongs to a discourse structure (identified by the head, disc.discstruhd) which in turn belongs to a discourse expression (identified by the discourse expression control word, disc.discexpres). The average discourse expression contains 1.6 discourse structures. The discourse expression control word is never the same as one of its discourse structure heads. The discourse expression control word of a dependent discourse structure is its head. Only 10% of the discourse structures are independent. Extended (independent, hdptr=0) discourse is direct and is usually an extension of the dependent direct discours in the same discourse expression. All dependent discourse heads are programmatically identified by report.rdiscours (sometimes helped by claustyp) as direct or indirect. Independent discourse heads are all identified manually by eqptr and eqptr2, which identify the discourse control verb in a previous sentence. The posting/coding of eqptr/eqptr2 is currently quite incomplete. All members of the discourse structures whether dependent or independent, are discourse words unless manually exempted by qnot. Each report with report.rdiscours=I/D/blank is either all discourse or never discourse (gntnum=disc.discstruhd). However report.rdiscours=c(onditional) (for EPEX/TCLFT) is direct if claustyp=M, indirect if claustyp=S/R/Q and otherwise not discourse. So a few of these reports have some direct and some indirect structures.

Discourse expressions sometimes occur within other discourse expressions, up to four levels (He says that they said). Each discourse expression has only one level, but some discourse structures belong to more than one discourse expression at more than one level. Some discourse expressions contain two discourse structure types (disctyp) but never all three.

Special note on the difference between English direct discourse and Greek direct discourse with OTI
Unlike English, Greek discourses with the complementizer OTI=THAT may be either direct (if the persons are expressed from the addressor''s perspective) or indirect (if the persons are altered to express the hearer''s perspective), which is signaled by IPERS/ IPERSALT.

Discourse licensing by head control verb
Dependent discourse structure head reports with report.rdiscours=D/I have licensing head verbs in hlemrepsem.dbf
SELECT a.acfpair,b.report,b.semfunc,b.lemma,a.rdiscours from report a,hlemrepsem b WHERE a.report=b.report AND a.rdiscours>'' '' ORDER BY a.roword3. There are no licensing heads for discourse on conditional reports EPEX/THCLF (with rdiscours=c). Formerly before 22Nov15 these were direct and indirect discourse reports were licensed by the lemmas in lxrepdtrm.dbf under repset=DISC and by a considerable number of predecessor discourse licensing and identification systems which have gradually fallen away and been superseded. Independent discourse (eqptr/eqptr2) cannot be licensed by discourse expression control verbs via hlemrepsem directly since the have no distinctive reports (usually report= IMCLA), but they are licensed by hlemrepsem control verbs with report in grel=DD/ID indirectly via sqlnum=1644,1645.




fields:
gnt.eqptr,gnt.eqptr2,gnt.qnot,gnt.ipers,gnt.ipersalt
report.rdiscours
desc.descexpres/descstruhd/disclev/gntnum
descstruhd.descstruhd/desctyp

14Mar15
Discourse is direct (oratio recta, quotes) or indirect (oratio obliqua or reported speach, complementizer clause). 

Discourse (a DISCOURSE EXPRESSION) is a set of one or more DISCOURSE STRUCTURES (what was communicated or perceived) controled by a DISCOURSE CONTROL WORD (largely verb). 

The discourse structures are either INTERNAL (in the same sentence as the discourse control word) or EXTERNAL (in a different sentense). The DISCOURSE HEAD is the head of the discourse structure. If the discourse structure is internal, the discourse control word is head of the discourse head (i.hdptr=c.gntnum and discours=i/d). Otherwise the extended discourse head has e.eqptr=c.gntnum and the hdptr=0, i.e., external structures are independent. In either case, the discourse control word is not in its discourse expression or discourse structure. Only direct discourse may be external.

gnt.discours is autopopulated from report.rdiscours by syntxsql1.prg or discptr.prg. Eqptr/eqptr2 are manually populated. 

tempdbf2.quot1/2/3 (for up to 3 levels of discourse) are produced by disc.prg head for every member of the discours structure except qnot (the manually coded override/exception) by discptr.prg.





Discourse control verbs are licensed by lxdtrmtyp=21






Dependint means hdptr>0 in a discourse structure whose second superior is the discourse control word, usually a verb but sometimes a substantive. Independent menas extended discourse, in a independent structure, isn, hdptr=0, the discourse control word being in a previous isn. Discourse is identified by quot1>0.  Quot1 identifies the discourse control verb of the discourse word. So all words and their structures are either 1.) non-discourse, 2.) dependent discourse or 3.) extended discourse in a subsequent isn.  Dependent discourse structures are identified by report=DD,ID,IDN,SUBJD or discours>0 in the head of the discourse structure. Independent discourse structures are marked by eqptr>0.

*********discourse example to illustrate the discourse definitions, columns and triggers:
Discourse expression and its discourse control word (and the discourse expression indicators quot1/2/3), discourse structure and its head, independent/dependent discourse, direct/indirect discourse (and qtypdi1/2/3), discourse control word signal columns on the discourse structure heads (report, discours, eqptr), suppression by qnot, discourse levels.

JN16:18 ...ELEGON OUN: "TI ESTIN TOUTO O LEGEI TO ''MIKRON''; OUK OIDAMEN TI LALEI."
ELEGON (gntnum=69686) is the discourse control verb. The senp sentence breaks at the question mark because it is followed by a declarative clause. The first senp contains other independent structures (isn) not shown. The ELEGON discourse expression contains two discourse structures: ESTIN and OIDAMEN, both main clauses are direct discourse (qtypdi1=d), but in different sentences and isn''s. The ESTIN discourse structure is dependent (original) discourse. Its discourse structure is signaled by discours=d because the report EPXOR does not necessarily signal discourse. Discours>'' '' indicates dependent discourse with hdptr pointing to the control verb. discptr.prg autopopulates quot1 for all words of the ESTIN discourse structure with the gntnum of the control verb ELEGON.
The OIDAMEN discourse expression in a new isn is independent (extended) discourse. In this instance, it is also in a new senp, but in general both the dependent and independent discourse may be in the same senp. Its control verb is signaled by manually placing the gntnum of ELEGON in eqptr of the discourse structure head OIDAMEN. discptr.prg then transfers that number from eqptr to the quot1 of all the words of the discourse structure. All independent discourse is automatically direct. (qtypdi1=d) So the discourse expression of ELEGON contains all the words of both the dependent and independent discourse structures.

TO MIKRON is a direct discourse structure within a discourse, controled by its head TOUTO (level 2). The discourse head MIKRON is manually marked by discourse=d to signal that it is a second level discourse. discptr.prg puts the gntnum of TOUTO in quot2. Although TO is in the MIKRON discourse structure, its quot2 is automatically supressed because report=AQ is outside the quote at the immediate level. So the TOUTO discourse expression contains one word. Here the discourse expression of TOUTO is smaller than its one discourse structure. Note that LEGEI in this sentence is not a discourse control verb.


Sources in info on discourse (basides the syntxovervw.dbf)
1. definition.dbf (five articles with ''disc''$term)
2. syntxsql
	47 DD_and_DO_must_nothave_same_superior    
	148 bound_FRAG_musthave_report_DD_SUBJD_discours_d    
	152 justify_dependent_discourse_discourstrack         
	170 helpverb_ofinfin_compi_or_idn_maynot_have_sib_do 
	215 verb_maynot_control_both_infin_complem_and_discour
	276 indirect_discours_may_not_be_main_or_independent  
	288 discours_dependent_but_eqptr_independent          
	308 eqptr_musthave_same_bk_dif_isn_from_disc_ctrl_vrb 
3. discourstrack.dbf, discourstrack.prg, discourstrack11.prg
4. discptr.prg
5. gnt.columns. comments in dbfcols.dbf for colnam=
	quot1/quot2,quot3
	qtypdi1/qtypdi2,qtypdi3
	qnot
	eqptr,eqptr2
	discours
	perschng
	persalt
6. report.dbf 
	DD
	ID
	IDN
	IDNA
	SUBJD
7. infctrl.dbf for report=''IDN''  (for infinitives)
	discoursctrl.dbf (see files.dbf for filename=''DISCOURSCTRL''
	
	
Indirect discourse is never used with main clauses. 
SELECT a.lemma,b.report,b.class,b.unit,count(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.periodcmpl=1 AND b.report=''ID'' GROUP BY a.lemma,b.report,b.unit,b.class INTO CURSOR temp1

	
	
	

LALEI is the head of an indirect discourse structure whose control verb is OIDAMEN. The discourse is signaled by the third method, the discourse report, ID. The main discourse reports are DD, ID and SUBJD. All discourse reports are dependent (in the original isn of the control word).  discptr.prg transfers the hdptr of LALEI to the quot2 of all its dependents and marks qtypdi2=i (indirect) for them all. The discourse expression of OIDAMEN is TI LALEI, the same as its one discourse structure.  quot1 may contain more than one quot2 plus some words that have no quot2, but no quot2 can ever have two different quot1''s (first level discourse expressions). We can put direct ''MIKRON'' in single quotes, but quotes are not used for indirect discourse.

To review, the direct discourse expression of ELEGON contains dependent and independent discourse structures. And in its second level it contains a direct and indirect discourse expression headed by the discourse control words TOUTO and OIDAMEN .  The four different discourse heads ESTIN, OIDAMEN, MIKRON, LALEI  use all three different kinds of mechanisms to signal their discourse control word (discours=d/i, eqptr>0, report=ID) that cause discptr.prg to transfer the control verb gntnum to the quot1/quot2 of all the words of the 3 discourse expressions.  The discourse expression is named after its discourse control verb, but the discourse structure is named after its own head. In the dependent discourse, the control verb is head of the discourse structure head, but in extended discourse there is no grammatical relation between the discourse words and the discourse control verb.  Discptr.prg got qtypdi1=d and qtypdi2=d from discours for the ESTIN and MIKRON structures. It got qtypdi2=i (indirect) from report=ID on the LALEI structure. It assumed qtypdi2=d from eqptr for the OIDAMEN structure. It was able to suppress quot2 from TO because of the report=AQ. The manual suppress, qnot, was not needed in this discourse. OIDAMEN is both a head of a level 1 discourse structure and a control verb of a level 2 discourse expression. The other words, ELEGON, TOUTO, ESTIN, MIKRON, LALEI serve one role or the other but not both.


***********
Primary words and their structures are the ones that have identifying markers:
1. nondiscourse			markers:	hdptr=0 and report<>DD,ID,IDN,IDP,SUBJD and quot1=0
2. extended discourse	markers:	hdptr=0 and report<>DD,ID,IDN,IDP,SUBJD and quot1>0
3. dependent discourse		markers:	hdptr>0 and report=DD,ID,IDN,IDP,SUBJD and quot1>0

Secondary words and their structures are the ones without primary markers (hdptr>0 and report<>DD,ID,IDN,SUBJD):
1. nondiscourse			quot1=0 and no superiors have report=DD,ID,IDN,IDP,SUBJD
2. extended discourse	quot1>0 and no superiors have report=DD,ID,IDN,IDP,SUBJD
3. dependent discourse		quot1>0 and some superior has report=DD,ID,IDN,IDP,SUBJD

All 6 kinds of  words and their structures may theoretically be any one of the four structure types: independent clause, dependent clause, infinite unit, nonverbal. Primary nonverbal structures are called fragments.

************direct and indirect discourse.
Infinite and interrogative discourse (phras=INF,PART,QCLAU) is always indirect, though interrogative discourse may be direct (report=DD and phras=ICLAU).

Table of allowable phras per discourse report.
SELECT reason,count(*) FROM discourstrack GROUP BY reason

			ICLAU	DCLAU	QCLAU	FRAG
DD			227	6						14
SUBJD	11		5						1
ID					53			30
(IDN 38 phras=INF)
(IDP 17 phras=PART)
SELECT phras,report,mood,count(*) FROM gnt WHERE report$''DD   ID   SUBJD,IDN  IDP  '' GROUP BY phras,report,mood

The discourse reports are DD,SUBJD,ID,IDN,IDP.  DD and SUBJD are direct and uaually independent, but occasionally dependent.

***********values for discourstrack.reason as given in codes.dbf for colnam=discourstrack.reason
report reason 	explanation of reason
ID		1 		control verb in first person
ID		p 		control verb of perception but not speach (theoretically could be direct also with retained person)
ID		= 		control verb of speach, person not changeable.
ID		perCH 	control verb of speach, person changed
ID		tenCH 	control verb of speach, tense changed (unusual)
DD		artic 	articular
SUBJD P		subject of a passive verb of speach
DD		ret		retained the person of direct speach in OTI dependent clause where person would change if indirect.
This occurs in reported speach when the reporter or current addressee is different from the original speaker or addressee (1st/2nd pers), and a pronoun in the reported speach refers to any of those four persons, some of whom may be the same or interchanged.

********Why is discourstrack.dbf necessary?
Discourse report with phras=ICLAU/FRAG must be direct (report=DD,SUBJD) depending on the voice (A,P,none).
Discourse with finite verbs or if it is marked QCLAU must be indirect. (IDN-INF, IDP-PART, ID-QCLAU) depending on the mood.
However, dependent clauses DCLAU may be discourse, indirect or occasionally direct.

So the question to answer about the finite discourse verb with a subordinating conjunction is:
	why is it direct or indirect?  what are the objective indicators?
The codes in discourstrack.dbf give the answer.
Essentially there is only one reasons why a dependent discourse finite verb would be direct:
	it could have changed person, but instead retained a person of direct speach.

**************13Apr12 introduction to the FG discourse system
Discourse consists of a discourse structure (headed by a discourse head, d, with gnt.discours=d/i)  and the discourse control verb/word c.
(gnt.discours is for dependent discourse structures. There is also extended discourse for independent discourse.)
Discourse is dependent (c.gntnum=d.hdptr, c.isn=d.isn) or extended/independent (c.gntnum=d.eqptr, d.hdptr=0, c.isn<d.isn).
	If it is dependent, the discourse control word is the discourse second superior (head of the discourse head: c.gntnum=d.hdptr).
	If it is extended/independent, c.gntnum=d.eqptr and possibly c2.gntnum=d.eqptr2.
One discourse control word may take more than one discourse structure/head.
Although the relation between discourse head and control word is hierarchical, 1-many, not many-to-many, a discourse head may have up to 3 levels of heads.
The higher levels may or may not be a superior and may not even be in the IS (covert extended).
gnt.discours is licensed by report.rdiscours (see codes.colnam=RDISCOURS) and sqlnum=1103-1107.


Extended Discourse heads are direct discourse. They all have eqptr>0 and report=IMCLA/IFRAG/NO  and discours='' '', and qtypdi1=d if report>'' ''
	SELECT report,discours,qtypdi1,hdptr,count(*) FROM gnt WHERE eqptr>0 GROUP BY report,discours,qtypdi1,hdptr
A second kind of covert extended discourst exists where quot2>0 and quot1 is in a different isn.
Dependent Discourse head reports (eqptr=0) are (there is no single comprehensive attribute to identify discours heads):
1. direct discourse with lexically constrained discourse control verbs (discours='' '', qtypdi1/2/3=d) (claustyp=M/S/blank)
	DD ,
2. indirect discourse with lexically constrained discourse control verbs (discours='' '', qtypdi1/2/3=i) (claustyp=S/R/Q if report=ID)
	ID,IDN,IDNA,DOIDN,IDAG
3. either discourse with lexically constrained discourse control verbs (they must have gnt.discours=i/d, qtypdi1/2/3=discours)
	SUBJD
4. head of AQ must have discours=d, but control word is not constrained.
5. wildly optional discours>'' '' (no report constraint, no discours control word constraint, qtypdi1/2/3=discours)
	SELECT DISTINCT report FROM gnt WHERE discours>'' '' INTO CURSOR temp1
	SELECT report,discours,count(*) FROM gnt WHERE report<>''SUBJD'' AND NOT gntnum in (sele hdptr FROM gnt WHERE report=''AQ'') AND report in (SELECT report FROM temp1) group BY report,discours
	The following reports all have discours>'' '': CALLP,EPEXP,EPEXQ,EPXIA,OCALN,OCLAV,SUBJD, but only SUBJD has more than 2.

Note that quot1,quot2,quot3,qtypdi1/2/3 are not confined to discourse heads but spread to all discourse members of the discourse structure.
SELECT * from gnt WHERE report$''ID   ,IDN  ,IDNA ,DOIDN,IDAG ,DD   ,SUBJD'' OR discours>'' '' INTO CURSOR discours_heads

*It seems that the following constraints should apply
SELECT * from gnt where (report$''ID   ,IDN  ,IDNA ,DOIDN,IDAG '' OR discours=''i'') AND qtypdi1<>''i'' AND qtypdi2<>''i'' AND qtypdi3<>''i''

The discourse reports DD/ID/IDN/IDNA/DOIDN/DO2/DOIDN/SUBJD are lexically licenced by their matrix lemma and lxrepdtrm.lxdtrmtyp=21.
DD has claustyp=blank or MCLAU
indirect discourse has claustyp=RCLAU,QCLAU.
claustyp=SCLAU is mostly indirect, as in English, but 36 of them are direct where the person is direct.


', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (11, N'clauses (independent)                                                                                                   ', NULL, NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (12, N'adverbial adjuncts and prepositions (pred nom, pred acc, gnabs)                                                         ', N'Predicate complements are divided into
I. link
2. passive


SELECT r.fpair,b.report,a.voic,a.class,r.rcase,r.descr,a.lemma,count(*) FROM gnt a,gnt b,report r WHERE b.report=r.report AND a.gntnum=b.hdptr AND ''CALL''$b.report GROUP BY r.fpair,b.report,a.class,a.voic,r.rcase,r.descr,a.lemma into dbf call_reports

overview of the call system.
Most of it is of the passive predicate complement type, though not with the usual link verb.
	(this is heavily inclined toward participial)
But some of it is with transtive object complement type.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (13, N'FGEGNT book, period, sentence, independent structure, unit, section; chapter, verse                                     ', N'See the two, very complete, esections on sentences.
19Apr19 every completed, non-discourse, non-first senpq in the period is concatenated (senp<senpq, ceases to have its on separate senp) if it lacks a main verb. There are only 6 concatenated senpq currently.
Note that a senpq can be its own non-discourse senp if it is the only one in the period, for example MT 1:1.

Overview of word address partitions written 22Aug13
There are two primary addressing systems, verse and unit, and one secondary addressing system, independent section components.
The first one is based on chapers per book. The second two are based on sentence and independent structure per book.

(I am now deemphasizing section/sectioning 7Aug14; I have completely switched to verbal units Mar18)
There are two primary address partitions (and one main variant) of the NT involving 7 basic address attributes, bk-bkchap-verse-senp-is-unit-iscompon:
	bk-bkchap-verse, bk-senp-is-unit (full:bk-period-senp-is-unit-sect), with variant bk-senp-is-iscompon and bk-bkchap-is-unit).
	The 8 corresponding basic parent-child tables are bk-bkchap-verse-period-sen-is-unit-unitsect.
1. traditional: bk-bkchap-verse [parent child chain of tables: bk,bkchap,verse]
2. GNTGC: bk-sen-is-unit [parent child chain of tables: bk-period-senp-is-unit-unitsect]
A third, hybred also exists: bk-bkchap-is-unit-sect. (Note that i.s. has two parents: sen/senp and bkchap.)
The relation between i.s. and bkchap is many-to-many [cross reference table: chapsen.dbf]
It surprises people to learn that sentences sometimes (rarely) cross chapters and are not in a chain.
Sect is a relative to unit and chapter is relative to book, but the other 6 addresses are absolute. 
Unitsect and bkchapt absolutize the two relatives.
Subsidiary columns are book,bkverse,bkabbrev1,bkabbrev2,bkname,cmpl1stdat,senp,senpq,(periodcmpl/percmplreq),isrn,unitrn
Although these 8 basic columns and tables (and the xref) seem quite complex and numerous at first,
	once the 2/3 simple chains of address partitions are grasped
	then the 8 colnam/filnam are simple and obvious and follow like clockwork.
Such a large set of tables for a simple idea like word address are a mystery to the non-programmer, who focuses on ideas,
	but to the RDB they are an absolute necessity for a system,
	and the programmar who programs the user interface will use them directly or for understanding of the relationships.
Note that the confusing duplication of sen/senp (and senq) will vanish once sentence coding is completed, but is necessary til then.
Note that period is technical and only necessary for coding completion and will become uninteresting after that
	and the 6-chain collapses to a 5-chain pedagogically: bk-sen-is-unit-sect.
Note that the grammar industry lacks the is-unit-sect concepts and regularly uses the term sentence for both sen and i.s.
The colnam (is) is confusing. 
Formerly I used isn to differentiate from the verb but still used colnam is as independent structure anyway, 
	but later I collapsed isn into is.
Maybe now I should change the colnam is all back to isn to reduce confusion.
7 of the 8 address partitions are uninterrupted segments, but unit may be interrupted (which necessitates sect).
Structures may also be interrupted, but they are not address partitions of the NT because one word can be in several.
Structure blocks and sectors are are uninterrupted segments, but not partitions.
The definition of a particion is a division of the whole NT into unique address identifiers such that each word is in one and only one division.

[Technical explanation (programmatic developmental) segments senpq and period.
The main technical equation is "senpq is in sen(=senp) is in period", referring to inclusion and segment length
senp is the permanent sentence number and sen is its temporary dense equivalent
where senpq is the words between one period/question mark up to and including another
and period  is the words between one period up to and including another.
senpq and period are the minimum and maximum (outer and inner brackets) of the sentence.
senpq=senp=period in most cases, and always where no question mark occurs between periods.
(only 17 of the 664 periods with question marks have senpq<senp<period)]
SELECT DISTINCT period FROM gnt WHERE senp<senpq
*18
SELECT period FROM gnt WHERE periodcmpl=''P'' GROUP BY period HAVING count(DISTINCT senpq)>1
*182 (90% of multi-senpq periods are not concatenated.)




Originally when periodcmpl='' '', all senp=senpq where senpq is a string whose value increments at every period or question mark.
When a sentence is coded, the first step is to concatinate as many senp as possible making them equal to the first one
	to lengthen the senp
	up to the point where an interrogative main sentence is followed by a positive declarative senp in the same period,
	at which point a new senp is allowed.
The senp concatination rule is that a series of interrogative senpq can be concatinated into one senpq 
	up to the point that it would include a declarative or imperative main clause (see sqlnum=1646).

For example if the senpq are dqqqddq, two sentences are created with the break between qd
	where p=senpq string ending with a period and q=a senpq string ending with a question mark.
	

**********************
*20Mar14 word address (all 10 segments except unit)
The 7 ancestral lines (containment sets) of GNT word address.
The two word addressing systems have 10 containment sets, all absolute partitions of the GNT. The two addressing systems are the traditional 3-part (book-chapter-verse) and the GNTGC 5-part (book-sentence-independent-structure-unit-section) with only book in common. Chapsen is an artificial segment in a slightly many-to-many relation between chapter and sentence from the two systems. Period and senq are technical internal completedness coding segments, the fixed upper and lower bounds of all sentences, whether completed or not.The relation between traditional verse and GNTGC sentence-independent-strucutre-unit-section is non-hierarchical, many-to-many, although independent structure always falls within chapter and sentence almost always falls within it. 
There are 5 hierarchical chains within the parent-child ancestry from the word to book. Line 2b represents a many-to-many-ancestral line including chapter and sentence but does not represent 100% containment sets of child within one parent. Hierarchical chain 2c represents a conceptual chain that the student may visualize which is nearly true in the integration of the traditional and GNTGC addressing system.


An attempt to represent the address table ancestry as hierarchical lines without an ancestry diagram.
Note that 7 of the 10 attributes operate GNT-wied but is,unit,sect only operate for periodcmpl=1.

1. The traditional 3-part reference system (book-chapter-verse).
book.bk (1)
	bkchap.bkchap (2)
		bkchapvers.bkchapvers (3) 
			gnt occurrence

2. GNTGC 5-part public addressing system, since sentence is the main unit of syntax (book-sentence-independent-structure-unit-section)
book.bk (1)
	senp.senp=sen (5)
		is.is (6)
			unit.unit (7)
				sect.sect (8) (bk-ssenp-is-sectinis is an alternate addressing lineage with only segments) (conceptionally section can be omitted from the line)
					gnt occurrence
	(note that sect is only a technical part of this addressing. conceptually book-senp-is-unit.)
	
3. GNTGC conceptual independent structure component addressing system
book.bk (1)
	senp.senp=sen (5)
		is.is (6)
			gnt.iscompon (11)
				gnt occurrence

4. GNTGC developmental 4-part technical addressing system indicating the upper and lower bounds/brackets of all sentences, whether coded or not.
			(book-period-sentence-period-question-mark-segment)				
book.bk (1)7
	period.period (4) (useless except for programmatic)
		senp.senp=sen (5)
			senpq (10) (useless except for programmatic)
				gnt occurrence

		
4. GNTGC nonintuitive unused alternate 5-part addressing system, an unused curiosity, since it lacks sentence. (book-chapter-independent-structure-unit-section)
(It is a merger of the tradtional and GNTGC addressing systems, but not complete for either one.)
book.bk (1)
	bkchap.bkchap (2) 
		is.is (6) (cheating. an independent structure without a sentence is true but counterintuitive)
			unit.unit (7)
				sect.sect (8)
					gnt occurrence

			
2a. GNTGC technical (developmental) 6-part addressing system (book-period-sentence-independent-structure-unit-section), merger of lines 2 and 3.
book.bk (1)
	period.period (4) (useless except for programmatic)
		senp.senp=sen (5)
			is.is (6)
				unit.unit (7)
					sect.sect (8)
						gnt occurrence

2b. GNTGC artificial hierarchical line with both chapter and sentence created by inserting the artificial m-to-m chapsen

actual ancestral line involving chapter and sentence. But not a hierarchical chain, because chapter-sentence are many-to-many in 3 instances.
			(book-chapter-sentence-independent-structure-unit-section) a more complete merger of the two systems.
book.bk (1)
	bkchap.bkchap(2)
		chapsen.chapsen=xref between chapter and sentence (9) (cheating. chapsen is an artificial technical entity, not a real conceptual entity)
			senp.senp=sen (5)
				is.is (6)
					unit.unit (7)
						sect.sect (8)
							gnt occurrence


2c. GNTGC imaginary conceptual 6-part addressing system if bkchap could be put in senp.dbf if the three sentence crossovers did not exist.
			(book-chapter-sentence-independent-structure-unit-section). The ideal GNTGC system 2b that would integrate with the traditional book-chapter system.
book.bk (1)
	bkchap.bkchap(2)
		senp.senp=sen (5) (cheating. senp is not quite a true child of bkchap)
			is.is (6)
				unit.unit (7)
					sect.sect (8)
						gnt occurrence

2d. GNTGC 4-part relative addressing system
book.bk (1)
	senp.senp=sen (5)
		is.is (6)
			isrn (relative occurrence within is)

2e. GNTGC 5-part relative addressing system
book.bk (1)
	senp.senp=sen (5)
		is.is (6)
			unit.unit (7)
				unitrn (relative occurrence within unit)
2f. GNTGC 4-part head-relative addressing system
book.bk (1)
	senp.senp=sen (5)
		hdptr (dependents grouped by head)
			sibrn (relative occurrence, sibling, within dependents of a particular head)

Related relative columns
gnt.sen is dense 1-to-1 with senp SELECT sen FROM gnt GROUP BY sen HAVING count(distinct senp)>1
gnt.unitrn word number within unit  SELECT unitrn,unit FROM gnt
gnt.sibrn relative number of sibling SELECT DISTINCT hdptr,sibrn FROM gnt WHERE hdptr>0 GROUP BY hdptr,sibrn
gnt.sectinis 1-to-1 with sect but relative within independent scructure SELECT is,sect,sectinis FROM gnt WHERE is>0
gnt.iscrn independent structure component number SELECT is,iscrn,gntnum,hdptr FROM gnt WHERE iscrn>0
gnt.isrn	word number within independent structure SELECT is,isrn FROM gnt WHERE is>0
hierpair.strucrn word number within structure.
SELECT sen,is,unit,sect,sectinis,isrn,unitrn FROM gnt WHERE is=30

Technically mvptr,mcptr, (with mvlev,clauslev)  define two additional collateral partitions of GNT (within independent segments), somewhat like units. 
However, these are not generally instructive partitions. It would add unprofitable complexity to develop them.
The purpose of mvptr and mcptr is to identify the matrix verb head or matrix clause head, for example for negative mood pointer, not to define partitions.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (14, N'structure hierarchy                                                                                                     ', NULL, NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (15, N'class                                                                                                                   ', N'gnt.class = gramclas+if gramclas=V(class=pn if mood=PN, otherwise class=f)
1. Every word and its structure falls into class A,B,C,I,J,M,N,O,P,T,f,n,p
A,C,I,T. main classes are B(I,T), J(A,p), N-O, P(M), f-n

2. every gnt.report/phras/phras2 has a report.rclass list,
	and class must be in the words 1,2,3 rclass lists.
	(few words have phras and phras2, but many have one or the other.
	[constraint enforced in sqlnum=192]
3, every bound gnt.report/phras/rep2 (b) (hdptr>0) has report.sclass list,
	and the superior a.class is in 1,2, or 3 b.sclass  lists.
	[constraint enforced in sqlnum=193]
These 2 constraints replace the constraints on report clas,sclas,mood,smood.
These 2 constraints operate on proximal and distal relations.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (16, N'antecedents                                                                                                             ', NULL, NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (17, N'WS                                                                                                                      ', N'*I deleted the whole obsolete explanation May16

SELECT dfunc,grel,acfpair,report,lemma,count(*),MIN(semfunc),MAX(semfunc),count(distinct semfunc) ;
	FROM gnt WHERE grel>'' '' AND lemma in (sele lemma FROM lexeme ;
	WHERE wstyp=''W'') GROUP BY dfunc,grel,acfpair,grel,report,lemma into cursor distrib3
', 4);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (18, N'participles (with head verb)                                                                                            ', N'Decision tree for anarthrous nominative participles of the adjecival/adverbial type
(anarthrous nominative substantive participles are very rare 8)
I. link head verb vt=e
	A. Aorist								CIRE	B	f	24
	B. Pres/Perf
		1. pred (adverb)					PNJP	J	f	15*
		2. no pred 							PERIF	J	f	72*
II. nonlink head verb vt<>e
	A. Pass head verb (EUREQJ)			PNJN	J	fnp	2
	B. Special head verb (START)			PARTC	S	f	5
	C. circumstantial
		1. finite								CIR	B	f	473*
		2. infinitive							CIRN	B	n	28
		3. participle						CIRCR	B	p	3
III. Adjectival to substantives
	A. attributive to anarthrous			JP		J	nonv	22
	B. attributive in pred position			JPA 	J	nonv	5


*distribution of reports for nominative participle dependents of  verbs.
SELECT a.vt,b.report,b.dfunc,b.fpair,b.art,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''p'' AND b.class$''fnp'' AND a.periodcmpl=1 AND b.dfunc$''JB'' AND b.case=''N'' GROUP BY a.vt,b.fpair,b.report,b.dfunc,b.fpair,b.art

Distinctions between CIRE and PNJP (both helping verbs have predicate dependents).
PNS helping verb dependent signals CIRE while B dependent goes with PNJP.
Both CIRE and PNS participles may be present tense, but perfect and aorist are  only occur with CIRE participles.
(PNJP is only present tense. however, EIDOTES is perfect PNJP, with present meaning).  CIRE is preferred if in doubt.
(PERIF is present or perfect,but never aorist).
PNJP must be used if it is coordinated with other PNJ categorical adjectives.
Both CIRE and PNS may be converted to PERIF (no predicate)
by disposing of the predicate dependents of their helping verb,
	by subordinating them (often PP) attributively to the subject,
	so the helping verb no longer has a predicate.
See case study document  participle_study.rtf in syntax subdirectory (not in gc).', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (19, N'Negatives and the negative elliptical conjunctive and adverbial constructions                                           ', N'The 25 negative lexemes are identified by lexeme.negmo=O/M depending on whether they start with MJ or OU.
They have lxclass=T (73%), C(10%), J(9%) and B (3%) by occurrence, making about 3% of all NT word occurrences, mostly OU and MJ.
gnt.negmo is redundantly repeated in gnt.dbf for all the lexemes.
82% of the negative occurrences are adverbial, 9% conjunctive, 7% substantival and 2% adjectival.
SELECT dfunc,count(*),ROUND(count(*)/11.15,0) as pct FROM gnt WHERE periodcmpl=''P'' AND negmo>'' '' GROUP BY dfunc

The 21 negative adverbial reports are divided into grel=NECB (adverbial to a negative elliptical conjunct, 47%) and regular negative with grel=NEG (53%). They are adverbial to all five head component functions (verbal, prepositional, adjectival, adverbial, substantival).

All adverbial negative reports in gnt have gnt.negmo=M/O, and among adverbial reports, only grel=NECB/NEG have negmo=O/M.
SELECT * from gnt where grel$''NECB ,NEG  '' AND EMPTY(negmo) OR dfunc=''B'' AND NOT EMPTY(negmo) AND NOT grel$''NECB ,NEG  '' AND report>'' ''

27Feb24 see new colnam.comment under colnam=CNSTMTYP for explanation of how nmcv was replaced by mvptr for cnstnumm.cnstmtyp=1 and eliminated for the other 4.

******************************
Negatives are now classified in CNSTMAST where cnsttyp=''N'' [14Dec2010]

I. Puprose of the negative system.
	A. to classify the dozen or so different main patterns and uses of the negative and the conditions that accompany them and a number of subuses and patterns under the main ones. [NEGTYP]
	B. to identify specifically the reason that the negative is the OU or MJ type [NEGMO=OoMm]. These are called the "negative mood" because they are often determined by the nood of the head verb, though of course the negative itself does not have a real mood. The verb that determines the negative mood is called the M/O mood cue verb. Usually the mood cue verb of the negative is its head. But often it is not. The negative system provides a pointer [NEGPTR] from the negative to the negative cue verb when that differs from the head in hdptr.
	C. to identify the negative elliptical conjunct constructions [CNSTNUM] and adverbial expressions and which conjuncts are negative and positive [NEGJUNCT=N/P]

	Consider the discourse sentence in MT 4:4:
	OUK EP ARTw MONw ZJSETAI O ANQRWPOS, ALL EPI  PANTI RJMATI EKPOREUOMENw DIA STOMATOS QEOU.
	
	OUK-ALL are conjunctions of report=OPPOS (kaigrp and kaityp=k). 
	The positive conjunct is EPI PANTI RJMATI (negjunct=P),
	and the negative conjunct is EP ARTw (negjunc=N). 
	For the row OU, negtyp=C (conjunctive purpose) and negmo=O (OU not MJ).  
	hdptr points to EP. But negptr points to ZJSETAI to indicate the cue verb for the negative mood.

negtyp arranged by dependency function (-and accompanying negmo) (negtyp is the main field in the negative system)
Adjectival use (e.g. MJDEIS)
	J-om 	(4/3) adjectival (negptr takes its OM cue from the negative unit, not its headowrd)
Adverbial use
	O-OM	(8/8) OU+MJ pair (the head verb is subj) negptr=0 (may be conjunctive also)
	F-OM	(1/1) Future analog for OU-MJ
	Q-OM	(21/18) interrogative particle (OU or MJ) expecting a positive/negative answer. (negptr=0)
Adverbial or substantive use
	V-OM	(371/200) with verbal head (negptr=0. word takes its OM cue from its head) (includes MJ and MJDEIS)
	N-om	(12/8) with nonverbal head (negmo its OM cue from the negptr verb, not from its hdptr head)
	E-M	(10) EI DE MJ  (an elliptical EI clause=otherwise) report=BC ,semfunc=EIMJ) negptr=0
			(note that the OU counterpart of semfunc=EIMJ/ONLY/NONLY is regular negtyp=V.
			(report=BC with kaigrp>0 is essentially an unorganized elliptical adverbial phrase.)
Substantive use 
	W-O	(7) OU meaning "yes" may be articular or simply the answer. (negptr=0)
Conjunctive use
	X-M	(23) EI MJ with conjunctive MJ (negmo=M, negptr=0)
			(but note that the OUK part of EIMJ has negtyp=C and negmo=o and 0<negptr<>hdptr)
	M-O	(18) OU MONON is a fixed conjunctive phrase independent of mood (negmo=O and negptr=0)
	C-om	(90/25) coordinating conjunctive uses of the negative modifying nonverbal heads
			(negptr takes is OM cue from the negative unit, not its head)
	v -OMom (26/16/19/1) coordinating conjunctive uses of the negative modifying verbal heads
			(generally negptr=hdptr and  takes is OM from its head verb)?
	L -M	(9) subordinator (lest) (word=MJ) (the head verb is subj) negptr=0

*0. completedness (sqlnum=289)
SELECT * from gnt where not empty(negmo) and empty(negtyp) and (report>'' '' or hdptr>0)
*As the words become completed, fill in negtyp: either lower the case of negmo or make negptr>0 as needed.

*1. permissible patterns (sqlnum=290)
	the three main patterns are a. not a negative, b. negative but not a completed word, c. completed negative word
SELECT negtyp,negmo from gnt WHERE not negtyp+negmo$''Co,Cm,EM,FO,FM,Jo,Jm,LM,MO,No,Nm,OO,OM,QO,QM,VO,VM,WO,XM,VO,VM,vO,vM,vo,vm,  , M, O''
*these negtyp need negptr>0: C,J,N and some v, to determine their MO mood.
*negtyp=V and some v use hdptr to determine their MO mood.


(sqlnum=291)
*2. upper/empty negmo has negptr=0 and lower has negptr>0 and hdptr<>negptr
SELECT * from gnt WHERE (negmo=UPPER(negmo) AND negptr>0 OR negmo<>UPPER(negmo) AND (negptr=0 OR negptr=hdptr))

(sqlnum=292)
*3. negmo=M/m for negative word lemma=MJ and O/o for lemma=OU
SELECT * from gnt WHERE negmo>'' '' AND lemma<>UPPER(negmo)

sele CHRTRAN(a.mood,''INSOMP'',''OMMMMM''),UPPER(b.negmo),b.excode,b.gntnum ;
	from gnt a,gnt b where b.negptr>0 and b.negptr=a.gntnum
BROWSE LAST FOR exp_1<>EXP_2

(sqlnum=293)
*4 if negptr>0, either mood matches negmo (OO/MM) and no N$excode, or mood=M and negmo=O and N$excode.
sele b.* from gnt a,gnt b where b.negptr>0 and b.negptr=a.gntnum;
	and not CHRTRAN(a.mood,''INSOMP'',''OMMMMM'')+UPPER(b.negmo)+IIF(''N''$b.excode,''N'','' '')$''OO ,MM ,MON''
	
sele CHRTRAN(a.mood,''INSOMP'',''OMMMMM''),UPPER(b.negmo),b.excode,b.gntnum ;
	from gnt a,gnt b where b.negptr=0 and b.hdptr=a.gntnum and b.negtyp$''Vv''
BROWSE LAST FOR exp_1<>EXP_2

(sqlnum=294)
*5 if negptr=0 and negtyp=V/v, either mood matches negmo (OO/MM) and no N$excode, or mood and negmo do not match and N$excode.
sele b.* from gnt a,gnt b where b.negptr=0 and b.hdptr=a.gntnum and b.negtyp$''Vv'';
	and not CHRTRAN(a.mood,''INSOMP'',''OMMMMM'')+UPPER(b.negmo)+IIF(''N''$b.excode,''N'','' '')$''OO ,MM ,MON,OMN''
(combining 4 and 5 with or is impossibly slow)
SELECT count(*) FROM gnt WHERE report='' '' and periodcmpl=0 AND negmo>'' '' AND hdptr=0
343 incomplete words  are fully coded with negtyp=FOQW and negmo=O/M.
2233 words are marked as negative but do not have a negtyp

(sqlnum=295)
6. a constraint on the dfunc or hfunc that can go with each negtyp.
sele negtyp+dfunc from gnt where report>'' '' and negmo>'' ''  and (negtyp$''CEFJLMQX'' and not negtyp+dfunc$''CC,EB,FB,JJ,LC,MC,QB,XC'' or negtyp$''Vv'' and not negtyp$''VB,VV,vV'' )


II. how to identify negatives lexically:
The identifier for negatives is gnt.negmo. The word/lemma is a negative if gnt.negmo >'' ''
negative lemma all start with OU or MJ and have gnt.negmo>'' ''
They are all class=CTB except OUDEIS/OUQEIS/MJDEIS which are class=J.

*here is a distribution of negative lemma by class
SELECT class,lemma,count(*) FROM gnt WHERE negmo>'' '' GROUP BY class,lemma INTO CURSOR temp1

*negmo is a property of lemma-class. the property is absolute, totally lexical and independent of syntax.
*no future work will change the fact of negativity or not. (It will change the type of negmo)
*if a lemma has negmo>'' '', all occurrances of the lemma have negmo>'' ''
*(though a negative lemma does not always necessarily have the same negmo value.)
SELECT * from gnt WHERE EMPTY(negmo) AND class$''BCJT'' AND lemma in (sele lemma FROM temp1)

*all class=CTB starting with MJ and virtually all starting with OU are negatives. 4 exceptions:
*  class=B: OU=where, OURANOQEN, OUTWS; class=C: OUN.
SELECT lemma,class,count(*) from gnt WHERE (lemma=''MJ'' OR lemma=''OU'') AND class$''CBT'' AND EMPTY(negmo) GROUP BY class,lemma

***********
III.  Columns and syntxsql constraints involved with maintianing the negative system
The other columns besides gnt.negmo and lemma are gnt.negtyp, negptr and negjunct.
The constraint is sqlnum=213.
The excode=N (exceptions to sqlnum=213)
(The excode=M goes with sqlnum=214 if the mood of the verb with INA/OPWS is not subjunctive,
(but the issue of the negative is separate).

(note that the semfunc=LEST for lemma=MJ and gmorphtag=SN/SB/CB). 
	and these are subordinators (conjunctive) with negmo=L.
SELECT semfunc,gmorphtag,class,periodcmpl,negmo,count(*) FROM gnt WHERE lemma=''MJ '' and (gmorphtag=''SF'' OR gmorphtag=''SN'' OR gmorphtag=''CB'') GROUP by semfunc,gmorphtag,class,periodcmpl,negmo

***********
IV. the 2 original (regular) classifications of gnt.negmo:
All negmo for the words in the NT, completed or not, as defined above, were originally coded as I or N.
gnt.negmo=I (indicative)			if lemma=''OU''
gnt.negmo=N (nonindicative)	if lemma=''MJ''

No N will ever change to I or vice versa, but either may change to a specialized subtype of negative.
SELECT * from gnt WHERE negmo=''N'' AND lemma=''I'' OR negmo=''I'' AND lemma=''M''
0
SELECT * from gnt WHERE negmo=''I'' AND lemma=''I'' OR negmo=''N'' AND lemma=''M''
1061

**********where is documentation about negatives stored besides in syntxovervw.comment?
1. dbfcols.dbf under colnam=NEGMO, NEGTYP, NEGPTR, NEGJUNCT 
	(negjunct not syntxsql constrained because autopopulate)
2. Report.dbf and semfunc.dbf under OPPOS, EIMI, K-NOT, K-NONLY (for negative elliptical conjunctions)
3. negative_phrases.rtf
4. syntxsql.comment for sql''s 
	213 OU_indicative_MJ_nonindicative_neg_negptr   (excode=N)
	289 negtyp_mustbe_filled_for_negative  
	290 negtyp_and_negmo_must_match_see_admissible_table
	291 negptr_is_pos_if_negmo_lower_case_mo_but_0_otherwi  
	292 negmo_is_first_letter_of_lemma_of_negative_wrd
	293 negmo_matches_mood_of_negptr_cue_verb             
	294 negmo_matches_mood_of_hdptr_for_negtyp_v       
	295 use_correct_negtyp_for_dfunc_hfunc                
	296 negptr_must_point_to_a_remote_superior_not_headwrd
	297 nonpostpos_kaigrp_k_should precede_head        
	298 report_eimj_needs_counterpart_negative_or_tis    
	300 neg_elliptical_expressions_need_negative_component 
	301 neg_elliptical_expressions_need_alla_ei_de_or_not  (not specifically negative)
	303 neg_elliptical_expressions_need_right_conjunction (not specifically negative)
	304 neg_elliptical_coordinating_conj_not_main  (not specifically negative)       
	306 negtyp_must_match_kaityp 
5. negjunct.prg (for autopopulating the conjuncts of the negative elliptical conjunctions)
6. studies.dbf under negative

***********obsolete
V. constraints on negmo=I/N (sqlnum=213 now replaced.
	negmo=N if head verb mood=N/S/O/M/P (subjunctive, optative, imperative, participial,imperative)
	negmo=I if head verb mood=indicative.
Note that sql=213 is actually using the negptr of the negative, not the hdptr. (negptr is autopopulated by syntxsql1.prg, Dec18 no longer true)

This sql shows the faithful results of sqlnum=213 on rows where negptr is left: negptr=hdptr:
(roughly 2/3- indicative OU, and 1/3+ nonindicative with MJ.
SELECT a.mood,b.negmo,b.hfunc,count(*),b.excode,MAX(b.gntnum) FROM gnt a, gnt b WHERE a.gntnum=b.hdptr AND b.negmo$''NI'' AND a.class$''fnp'' AND a.periodcmpl=1  AND b.hdptr=b.negptr GROUP BY a.mood,b.negmo,b.excode,b.hfunc


***********
VI. character and maintenance of negptr
*here is the blurb from dbfcols.dbf for colnam=negptr:
In the majority of cases, the hdptr=negptr, and that was the original population method.
However, in many cases, the OU/ME is in a kaigrp that points to another set of contrasting words below the verb.
In that case, hdptr<>negptr, which was posted manually.

*partial autopopulation of negptr:
syntxsql1.prg autopopulates negptr as soon as the negative receives a head (hdptr>0)
	IF THE negptr IS NOT ALREADY FILLED (which may be done manually).
The following routine is in syntxsql1.prg
*auto supply missing negptr
replace negptr WITH hdptr FOR hdptr>0 AND negmo$''IN'' AND negptr=0

*mystery:               124 or the 814 negmo=I/N with hdptr>0 have changed negptr. Why?
SELECT fpair,dfunc,report,class,periodcmpl,negmo,dnclass,MIN(lemma),MAX(lemma),;
	count(distinct lemma),count(*) from gnt ;
	WHERE negmo$''IN'' AND negptr<>hdptr ;
	GROUP BY fpair,dfunc,report,class,periodcmpl,negmo,dnclass ;
	INTO CURSOR ni_negptr_change
The first answer is that negmo does not do an adequate job typing.
Most of these have a conjunctive function and do not function as verbal negatives N/I.
Their dfunc=C. and some are incomplete: periodcmpl=0.
(These should have their negmo clasification changed, but it has not been done.)

VII. the special negmo codes.
2Sep08 Today I am instituting a new policy. The special functions are supposed to be coded whenever they apply, not just when they apply and the NI code causes a conflict.  

***the blurb from dbfcols.dbf for colnam=negmo
skip checking negptr on the following:
G=interrogative MJ expecting negative answer (gmorphtag=G)
(I=already interrogative OU expecting a positive answer)
S=OU MJ (Subjunctive) coded on the OU) when the verb is subjunctive, and on the MJ when the verb is future.
X=EI-MJ (except for) may point to [negptr=0] note: verbal EIMJ also negmo=X, because it goes with indic.
(but these do not seem to be connected with report=''EIMJ ''
B=this OU is in an infin unit but does not report to the infin. 
	(either OU kaigrp=0, or OU ALLA-OPPOS kaigrp) It modifies an adverb, or some nonverbal structure.
	Actually B serves for all OPPOS even if it is not infin.
O=OU MONON (ALLA KAI) sometimes applies to an infinitive or a participle, 
not an indicative (this has report=K, semfunc=NONLY)
(but these have disappeared)
W=this OU is the word "no".
T=this NOT applies to some adverb, not directly to any verb. [I only have 1 so far]
*it is questionable if the B or O in any OU MONON or EI MJ (where hdptr<>negptr) should be tested at all.
*probably the ones that hit the mood correctly are just accidental, not by conformity.


VIII. Columns in Tables.:
lexeme									negat							master
Negmast.	negtyp														master
Negreplem	negtyp	report	lemma										xref to licence 3-combos in gnt.dbf 
Gcvers5		negtyp	report	lemma		negmo	negjunct		negptr		
cnstpmast	negtyps														xref to licence negative parts of constructions in gnt.
report				rbneg=N											reports that are specifically negative.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (20, N'permissible dependents of periphrastic helping verbs                                                                    ', N'15Mar19 The definition of periphrastic as including report=PERFN is now obsolete.
Periphrastic is now confined to participial report PERIF.
Infinitival report=PERFN is unitary, the only unitary infinitival object.
There are 8 unitary verbid reports (report.unitaryv) which are both samesubj and nocmplsib.
After the justtyp=1 coding project was completed, sqlnum=273 still restricted the ESTIN/GINOMAI helping verb to the 4 adverbial exceptins below
sele a.gntnum,b.gntnum,a.word,a.class,a.dfunc,a.report,b.report from gnt a,gnt b where a.hdptr>0 and a.hdptr=b.hdptr AND b.report=''PERIF'' AND not a.report$''PERIF,I    ,NEG  ,NEGCV ,WSTF '' AND a.dfunc<>''C''  AND a.report<>''SUBJ'' AND a.report<>''VOC'' into cursor (into1)
But PERFN was allowed a few grel=B adverbials to the helping verb in order to elininate some adverbial (acfpair=BV)skipping the nearest verb (justtyp=1).
PERFN sqlmum=275 was removed from syntxsql to syntxsqlobs.
In those cases the adverbial to the helping verb was considered to modify the unitary verb pair as a whole.
Inconsistently, some of the justyp1 unitary adverbials were left on the verbid and justified. It was done subjectively based on what looked best.
However PERIF could not tolerate the adverbial on ESTIN, which is totally contentless but not for existence, but needs to remain virtually bare. 


Given that we consider the helping verb and its periphrastic infinitive or participle to be functionally one verb,
	which dependents of the one verb report to the helping verb (the rest reporting to the infinite content-verb)?

*distribution of dependents of the periphrastic participle or infinitive
SELECT c.dfunc,c.class,c.report,b.report,count(*) FROM gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND a.gntnum=c.hdptr AND b.report=''PER'' AND c.report<>''PER'' group by c.dfunc,c.class,c.report,b.report

***********************
dependents of PERIF/PERFN helping verb must be (limited to) 
1. report=SUBJ
2. conjunctive functions (to include adverbial KAI with report=ALIND/ALSEV?)
3. articles on the infinitive
4. adverbial functions with class=I/T (mainly simple negatives) 
	(in fact OU/MJ as simple report=T may not go on PERIF)
************************

A more specific breakdown of adverbial dependents: IDOU/KAI/MEN/MJ/OU/WS
SELECT c.lemma,c.class,c.report,c.neg,b.report,a.mood,count(*) FROM gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND a.gntnum=c.hdptr AND b.report=''PER'' AND c.report<>''PER''  and c.dfunc=''B'' group by c.lemma,c.class,c.report,c.neg,b.report,a.mood

sqlnum=273 specifically constrains predicate dependents of the PERIF helping verb.
sqlnum=275 specifically constrains predicate dependents of the PERFN helping verb.

*suspicious dependents of the infinite verb.
SELECT c.* FROM gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.gntnum=c.hdptr AND b.report=''PER'' AND c.report<>''PER'' and left(c.lemma,2)$''MJ,OU'' and c.dfunc<>''S''
BROWSE LAST FOR dfunc=''B''
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (21, N'the APP-EPEX-EPXO-TCLF-FEPX continuum                                                                                   ', N'I have organized the APP-EPEX continuum of 5 levels (3Oct08)
1. FEPX for anything that reports to a finite head.
2. TCLF for anything that reports to a pronomial headowrd and has the colon construction.
3. EPXO for anything that reports to a pronomial head and is appositional.
4.	no finite heads (all the remaining participles are articular) the only headowrd with class=n is EPEXN, an inf app of an inf.
	A.	EPEX has rclass=f/n
	B.	APP has class=nonverbal (or substantive articular participle)

APP, EPEX, TCLF, GEN, TCLF, NPEND, SSMOD all have acfpair=Zs but APP,EPEX,TCLF must be trailing
Generally APP is declensional (AJNOPp) and EPEX is verbal (fn) and TCLF crosses both.', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (22, N'referencing (anaphor-source)                                                                                            ', N'resources for info about referencing:
1. tables
	refrel.dbf		master for gnt.refrel/erel (stage 0-5 )
	eref.dbf			master for gnt.refrel/erel (stage 6-10)
	drel.dbf			master refrel.drel
	refnam.dbf		specific named individuals
	(refcmpl.dbf	verses with completed referencing ----now replaced by gnt.refcmpl)
	osrc.dbf 		lemmas and participial inflections (and indefinite)
	refid.dbf			list of valid named references.
2. see comment under column names in these two files: files.dbf, dbfcols.dbf
3. gnt columns (see comments in dbfcols.dbf)
	1.	srcptr (srcptr2)		1	
	2.	refrel				1,3
	3.	anaclass	auto	2,4
	4.	srcclass	auto	2,4
	5.	osrcclass	auto	2,4,5
	6.	osrcptr		auto	3,4,5
	7.	osrc		auto	5
	8.	drel(derel)	auto	5	(dptr for dsrc is in refnam)
	9.	dsrc		auto	5	source extension of the original named anaphor rows in refnam.dbf: osrc.dsrc.
	10.	eptr					1	source extension (discriminator) on original generic source rows
	11.	erel					1,3
	12.	eclass		auto	2
	13.	esrc		auto	5
	14.	emos				1	osrcptr/eptr tells what it is. emos tells whose it is.
	15.	isrc			auto	5
	16. pronadj		lexical property 0
	
	coding method.
	[1. run refclass to populate anaclass. 2. post srcptr, eptr, and tentative refrel/erel, 3. run refclass again to populate srcclas,eclass, 4. run autoosrcptr to populate osrcptr
	and the 4 lemma. 5. run refrel to do the 30 validations.
	
	
	the 4 reference relations between the columns: immediate,original, generic/pronom extension, specific extension.
	refrel (gntnum-anaclass-lemma: srcptr-srcclass-ilemma)					immediate specific reference
	?(gntnum-anaclass-lemma: osrcptr-osrcclass-osrc-dsrc-drel) 	original reference (chained) [implicit, not explicit]
	erel (gntnum-anaclass-lemma: eptr-eclass-elemma)						immediate word reference extension
	drel (refid-N-lemma: dptr-N-dsrc) 										immediate specific ref extension
		(drel from specific original refnam.drel or gcverst.erel from generic original is transferred to gnt.drel
		discriminator, qualifier, extension and word reference are almost synonymous.
	
4. referencetree.rtf
5. programs
	refnam.prg	(not run regularly)
					(manually populate srcptr,refrel,eptr,erel,
	refclass.prg*	(autopupolate reclass,eclass,dclass)
	autosrcptr.prg*(autopopulate osrc, osrcptr, osrcclass,drel,dsrc,eclass,elemma,ilemma)
	refrel.prg* (constraints will later be merged into syntxsql)
	refmenu.prg
	syntxsql1.prg do some ?
	note that many constraints occur in refclass.prg/refrel.prg instead of in syntxsql.dbf because they are only performed for verses in refcmpl.dbf rather than for all grammatically completed periods (periodcmpl=1)
6. syntxsql.dbf (constraints) see comments:
	318 erel_and_refrel_must_not_both_be_used             
	319 refrel_in_gnt_but_not_in_refrel_dbf           
	320 erel_in_gnt_but_not_in_refrel_dbf   
	321 refrel_srcptr_paired_erel_eptr_paired 
	322 erel_needs_slf_if_eptr_is_dependent          
	323 erel_with_slf_needs_eptr_to_dependent                            
7. definition.dbf
8. scope: required: all substantival pronouns, pronadj adjectives, finite verbs, infinitives, genabs participles, the 574 named individuals and all substantival references to them.
	Optionally generic substantival originals and any substantival references to them.
	

	srcptr		osrcptr		r.dptr		eptr
	srcclass	osrcclass				eclass
	isrc			osrc		dsrc		esrc
	refrel					drel/derel	erel
	
	anaclass, emos, pronadj				
	

	1.	srcptr (srcptr2)		1	
	2.	refrel				1,3
	3.	anaclass	auto	2,4
	4.	srcclass	auto	2,4
	5.	osrcclass	auto	2,4,5
	6.	osrcptr		auto	3,4,5
	7.	osrc		auto	5
	8.	drel(derel)	auto	5	(dptr for dsrc is in refnam)
	9.	dsrc		auto	5	source extension of the original on the anaphor rows: osrc.dsrc.
	10.	eptr					1	source extension (discriminator) on original source rows
	11.	erel					1,3
	12.	eclass		auto	2
	13.	esrc		auto	5
	14.	emos				1	osrcptr/eptr tells what it is. emos tells whose it is.
	15.	isrc			auto	5
	16. pronadj		lexical property 0
	17. isrc', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (23, N'relational pointers and identifiers                                                                                     ', N'For an overview of relational pointers and identifiers in the whole GNTGC system, see grelation.dbf
Since the GNTGC is relational, and relations pointers are the latticework from which the relations are hung, this subject touches the heart of the system.', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (24, N'justtyp-- system for justifying dominance in the attributive relation via the attributive scale                         ', N'
*****4Nov17 This former justtyp system is gone, replaced by gnt.attrscale,gnt,attrsjust
And the justtyp name survives in the system justtyp,justreas, justreas_xref

*Old system below
	justtyp=1, descr=appositive
	justtyp=2, descr=attributive
just.dbf
	justtyp=1,just=N,descr="noun or personal pronoun 1,2
report.dbf (intial trigger)
	report.justtyp=1 for report=APP and fpair=Ss
	report.justtyp=2 for fpair=Js
gnt.dbf
	justtyp
	just
syntxsql1.prg
	autopopulate routine
		*autopopulate justnum,just
			replace justtyp WITH report.justtyp FOR EMPTY(justtyp) AND report.justtyp>0
			replace just WITH ''N'' FOR justtyp=1 AND EMPTY(just) AND (class=''N'' OR LEFT(gmorphtag,2)$''P1,P2'')
sqlnum=394 checks that just is completed for justtyp>0

*************************
Monday, April 06, 2009
I started the just.dbf and justtyp.dbf master files (justificaiton for reports) and gnt and report columns today.
It is supposed to be a two-level general decision justification system (extensiton of discourstrack and eljust).
The initial reason for the system is justification of the attributive scale and of the appositive.
The idea is that in the majority of cases the justification is objective and gnt.just can be autopopulated by everse.dbf
But the rest require examinaiton and individual justification.
The reason that appositive was picked for justification is that appositives with class<>N overlap formally with second position attributives, and I am systematically justifying the two partners in the attributive relation.

*************comment 26Aug09
The justification system attempts to regularize which of the two declensionals plays the substantival head and its concordant modifier (attributive/appositive) in the J or 3 channels, especially paying attention to the class of each partner, so that the role patterns of the partners are consistent rather than arbitrary or random.


compare this distribution against the attrscale.dbf

SELECT a.class,b.class,b.report,a.art,x.prontyp,y.prontyp,x.pronadj,y.pronadj,a.attrscale,b.attrscale,count(*) FROM gnt a,gnt b,lexeme x,lexeme y WHERE a.gntnum=b.hdptr;
	AND b.fpair=''Js'' AND a.class+b.class$''OJ,oJ,Jo,JO'' ;
	AND a.lemma=x.lemma AND a.lexart=x.lexart	AND b.lemma=y.lemma AND b.lexart=y.lexart;
	GROUP BY a.class,b.class,b.report,a.art,x.prontyp,y.prontyp,x.pronadj,y.pronadj,a.attrscale,b.attrscale
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (25, N'five adjectival (upfunc=J) positions (obsolete see aphmtyp/aphtyp articular phrase)                                     ', N'30April basically this analysis has been superseded by aphmtyp/aphtyp (articular phrase modifier type)

Five positions for adjectival (dfunc=J) to occur (attributive fpair=Js for the first 4):
(see report.adjtyp)
1. J1 first attributive position (art='' '', head.art=A,2)
2. J2 second attributive position where the head may or may not have its own article (attrib.art=a, head.art=2,3)
4. predicate position attributive (art='' '' and head.art=A,2.
	a. Explicit: prontyp=PB (class=O/J)
	b. Surrepticious (semiadverbial): class=pPM
	c. finite relative clauses (class=f)
5. attributive to an anarthrous head (art='' '', head.art='' '' or head.art=3 (rare)
6. predicate adjective (fpair=JV) immediate dependent of the (usually link or passive) verb.
	a. adjectival predicate complement
	b. object complement adjective


SELECT int(IIF(r.fpair=''JV'',5,VAL(SUBSTR(b.report,2,1)))) as adjtyp,0 as subtyp,;
	b.gntnum,b.hdptr,b.report,b.art,a.art as hart,r.fpair,b.prontyp,b.class,a.class as hclass,b.periodcmpl,r.adjtyp as adjtyp1,r.sartic ;
	FROM gnt a,gnt b,report r ;
	WHERE b.dfunc=''J'' AND a.gntnum=b.hdptr AND b.report=r.report ;
	INTO dbf tempdbf1
REPLACE adjtyp WITH VAL(CHRTRAN(hart,'' 23A'',''4343'')) FOR adjtyp=0

REPLACE subtyp WITH VAL(CHRTRAN(class,''OJPMpf'',''112223'')) FOR adjtyp=3

SELECT adjtyp,adjtyp1,subtyp,art,hart,count(*) FROM tempdbf1 WHERE periodcmpl=1 GROUP BY adjtyp,adjtyp1,subtyp,art,hart


SELECT r.fpair,a.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND r.fpair$''Js,JV'' GROUP BY r.fpair,a.report


SELECT adjtyp,report,subtyp,art,hart,count(*) FROM tempdbf1 WHERE periodcmpl=1 GROUP BY adjtyp,report,subtyp,art,hart
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (26, N'structure gaps (discontinuity, interruptions)                                                                           ', N'************* Gap system, developed Jul09
files and columns:
[29Nov2010 It is evident that the gap system was updated after this was written because strucbloc.dbf is not mentioned strucgap.dbf has been incorporated into strucbloc.dbf and removed, and sgapjust1 is not in hierpair any more]

strucmast.sgapjust (this field could go in gnt.dbf)
hierpair.region
hierpair.regtyp
hierpair.sgapjust1
hierpair.subshead

strucgap.region (strucgap.dbf is merely a reconstitution of tempdbf1.dbf from syntxsql2.prg)
strucgap.regtyp
strucgap.sgapjust1
strucgap.subshead
strucgap.sgapjust
strucgap.ogntnum2
strucgap.sgntnum

sgapjust.sgapjust (the master lookup for strucmast.sgapjust and hierpair.sgapjust1)
sgapjust.sgaptyp
sgapjust.interrupto (detachment,interrupter)
sgapjust.report
sgapjust.manual (a/m)
sgapjust.cntdet
sgapjust.cntwhole
sgapjust.pct
sgapjust.prior
sgapjust.realgap (R/N)

********
     Structure discontinuity occurs when a word (an INTERRUPTER) that is sequentially between the first and last word of the structure is not a dependent of the structure head. Disconuity is a physical property of the structure, not a relational property of its hierarchy.  A SEPARATOR is an interrupter that is a postpositive conjunction (DE,OUN,GAR,MEN,TE,GE). Any structure containing an interrupter other than a separator is gapped.  strucmast.sgapjust classifies the types of gaps that occur. A GAP is a maximum continuous sequence of interrupters. gapped structures normally have only one gap, but rarely they may have a second gap. The HOME SEGMENT is the segment of the gapped structure containing the structure head, while the DETACHMENT is a segment not containing the structure head. So all gapped structures have the following SEGMENT configuration:
1	home segment or detachment
2	gap1
3	home segment or detachment
4	gap2 (rare)
5	home segment or detachment (rare)

***********syntxsql constraints
sqlnum=453 gapped_clause_subj_needs_sgapjust   
sqlnum=455 MCLAU_not_gapped_other_clauses_rarely_gapped

***********prg
The gap fields of strucmast, hierpair and strucgap are all autocalculated by syntxsql2.prg (no manual posting).
None of the gap fields (except sgapjust.dbf) are manually posted.

***********comparison with rhematic sectioning terminology.
Rhematic (verbal) sectioning uses a similar set of terminology involving discontinuity.
A verbal section is a part (partition) of a verbal structure.
section (not continuous)	structure (not continuous)
division (continuous)		segment (continuous)
							subsegment (not continuous)
detachment (continuous)	detachment (continuous)
home/foreign division		home segment, detachment
interrupter					interrupter/gap
level						subsegment head
line (continuous)			structure block (continuous)

(The section language columns are put at the end of everse.dbf (along with isn) by syntxsql2.prg.)
(section number and segment number both appear in hierpair.dbf)
The main difference between these two sets of terminology is that the sectioning (for verbal structures only) is a partition of the structure (every word is in only one) while the (gap) structure and segments and subsegments are concentric hierarchical sets (a word is often in several of them).
So the section is interrupted by its own subordinate subsections, while the segment is not.The isn (independent structure) is a structure not a section. The isn is never gapped, or even interrupted by a postpositive separator.


***********
SELECT * from gnt WHERE gntnum in (sele hdptr FROM gnt WHERE periodcmpl=1 AND NOT (class=''C'' AND dfunc=''C''))
SELECT count(*),ROUND(count(*)/169.67,0) as pct from strucmast WHERE sgapjust>0
*about 7% of the multiword structures have discontinuities
SELECT count(*),ROUND(count(*)/169.67,0) as pct from strucmast WHERE sgapjust>0 and sgapjust<99
*about 4% of the multiword structures are gapped (3% are separated)

SELECT realgap,count(*),ROUND(count(*)/169.67,0) as pct from strucmast a,sgapjust b WHERE a.sgapjust>0 and a.sgapjust<99 and a.sgapjust=b.sgapjust group by realgap
*about 3% of the multiword structure have real gaps, and about 1% have technical gaps (due to the syntax coding policies).

*distribution of structure gap reasons
SELECT a.sgapjust,b.realgap,b.interrupto,b.prior,b.sgaptyp,b.manual,count(*),ROUND(count(*)/11.3,0) as pct FROM strucmast a,sgapjust b WHERE a.sgapjust=b.sgapjust GROUP BY b.realgap,b.interrupto,b.manual,b.prior,a.sgapjust,b.sgaptyp INTO CURSOR sgapjust_distrib

*****results of structure gaps
The physical result of gap investigation is that they are at the 4% rate and almost always only have one gap (the sandwitch configuration), but two gaps at most. The other empirical result is that main clauses are not gapped, and other clauses are rarely gapped (7 out of 4871).
Some attempts have been made to correlate relative clause detachment with supplementation, but the correlation is not very exact. Some attempts have been made to correlate detachment with the SVCA (subject-verb-complement-adjunct) sequences, but the correlation is not very exact.
Micahel Palmer claimed that there were two kinds of adverbs based on placement, but his conclusions were exaggerated overgeneralizations based on tiny numbers of examples.
Nevertheless, the review of gaps afforded an opportunity to find coding errors and create some new relations in the interest of reducing odd gap configurations. It may still be the basis for changing syntax policies, for example with octhanptr and adverbs.  The claims that hyperbation is common, or that word order is very flexible is not supported by the results. For example articular noun phrases (articular NP) is one of the most common kind of multiword structure in the NT.  But only 3 of the 4357 articular NP have a gap between the article and the noun. The restriction against interrupters is rigid. A related area that bears investigation is gaps in coordinate constructions (and their supplementary conjuncts: see gnt.kx). The detached supplemental conjunct sometimes also causes a gap in actual structures.

*the objective basis for classifying gap reasons.
It will be noted that only a very small percent of gaps has no automatic reason (sgapjust=8), although a substantial number are merely coded as being interrupted by their superior (gapjust=28, about 12% of the gaps), which is a mere observation and not a reason. Beyond those two, it is an invalid method merely to observe some condition which frequently correlates with gaps. The correct procedure for establishing significant correlation is first to see what the rate of the condition is in the general population of multi-word structures (which would be susceptible to gapping) and compare it to the actual RATE of gapping for THAT condition. The base rate is 4%. Even if there were 200 gaps correlated with a certain condition, if that were only 4% of the population with that condition, the condition could not be correlated with gapping.  We are looking at the differential rate above 4%. In order to be included in the sgapjust, the rate of gapped structures with the condition should approach 10%, so that it is significantly higher than the base rate, and it should have a sufficient population so that the general population is not skewed by an accidental representation.




', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (27, N'secondary relations                                                                                                     ', N'29Oct11 comments.
The secrtyp-octhanptr system creates a special set of trinary constructions, triggered by report in r2report.dbf, (outside the normal proximal hierarchy), in which the word has a kind of secondary head (octhanptr).


The refadv is a newer system that does something similar for adverbs and is in the process of supplanting adverbial octhanptr.
SELECT a.acfpair,grel,b.secrtyp,a.report,r22req FROM report a,r2report b WHERE a.report=b.report ORDER BY a.acfpair,grel,b.secrtyp,a.report,r22req


Secondary relations head pointers besides proximal hdptr:

conjunctive and distal hierarchy (kaigrp and distldep),
mengrp, somegrp
octhanptr (secrtyp=3 for OC,  secrtyp=2 for some than complements THC/THCN and some WSV)
refadv
referencing system (srcptr), transv.dbf (for pronouns, finite verbs and pronominal adjectives)
discourse: quot1,2,3,  

negptr
mvptr also are secondary relational pairs, and constructions extend these non-proximal relations further.
fraghdptr (for fragments)
rptr (for relative clauses)
ogntnum,tgntnum (for transformation rows)
transv.gntnum/subgntnum (alternates or transverse constructions)

Secondary relations dependent pointers
chiefpd
rptr (for relative pronouns)
 


Secondary relations are signaled by secrtyp=1,2,3 and octhanptr>0 (secondary head pointer)
	(and for trinary relations where secrtyp=1, antptl>0, the coordinate partner). 
	Aug09 at 20% completed, 680 words (2% of the words) have secondary heads.
	
In a general way, these relations are alternates to the relations that follow the proximal hierarchy policy.
Some syntax modelers might prefer the secondary relations over the proximal relations.
In a minor way, secondary relations allow the GNTGC system to have it both ways, at least acknowledging the alternative.
Even though secondary relations are a minor phenomenon statistically, they are important because they help relieve the pressure of answering for controversial syntax coding policies (like: why does the adverb need to report to the verb?).	

Most secondary relations in a row identify a secondary head that is a dependent of the proximal head, and in that sense they are called RESTRICTIVE secondary relations [r2hdwdkind=restrictiv]. These relations indicate that in some sense, the word applies especially to a substructure of the matrix structure. For example the adverb KAI (=also) belongs immediately to the unit (the proximal relation). But it belongs specifically to an adverbial conjunct (the secondary relation).

Besides the restrictive secondary relations, there are also:
2. referencing (for OUTWS and TOTE)
3. elliptical pattern (for report=WSVO)
These two relations are exempt from requiring the secondary head to be a dependent of the proximal head.

The word KAI accounts for 37%. OUTWS, AN/EAN, WS account for another 8%, 6% and 4%.
About 70% are adverbial dependents, but about 30% are substantival or adjectival object complement reports.

files
1. r2report (master for report+r2report)
2. lemmast.dbf (master for certain lemma).

constraints: sqlnum=217,246,342,352,354,368,369,374,408,409,410,41,412,413,443,457,458,459,460,461,462,463,464

gnt fields:
1. secrtyp
2. octhanptr
3. antptl
4. r2report (and report itself)
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (28, N'nomen (lemma-lexdif-parshdwd) (obsolete)                                                                                ', N'Note 2013. These tables and columns and definitions have all been replaced by different ones in parsedinfl.dbf and mlexeme.dbf.

nomen.dbf is the master lookup table for the lexeme in gnt.dbf for class=J/N.
Each lemma+lexdif defines a lexeme. lemma+lexdif is the UK for nomen.dbf.	
SELECT lemma,lexdif FROM nomen GROUP BY lemma,lexdif HAVING count(*)>1

*******lexeme is represented by lemma+lexdif
Lexeme differs from lemma.
lemma reflects a Gramcord grouping of occurrances. Lexeme reflects a Bauer grouping of occurrances into entries. 
Some lemma (BATOS, EKATONTARCJS, DOULOS,JCOS, PLOUTOS, ZELOS) have two lexemes.
SELECT lemma FROM gnt GROUP BY lemma HAVING count(distinct lemma+lexdif)>1

Some lexemes (CRISTOS, SATANAS) have two lemmas (lemma2>'' '').
SELECT lemma,lexdif FROM gnt WHERE class$''JN'' GROUP BY lemma,lexdif HAVING count(distinct lemma)>1

One lemma (DOULOS) has two classes, but no lexeme has two classes
SELECT lemma,lexdif FROM gnt WHERE class$''JN'' GROUP BY lemma,lexdif HAVING count(distinct class)>1
**********
In Aug09, without changing lemma, I switched from gramcord classes to Bauer classes. (see gramcord_change where field=''GRAMCLASS'').
43 nomen lemma had both class=J/N.
SELECT lemma FROM gnt WHERE gramclas1$''NJ'' GROUP BY lemma HAVING count(distinct gramclas1)=2
By changing class, there was only one lemma that had 2 classes
SELECT lemma FROM gnt WHERE class$''NJ'' GROUP BY lemma HAVING count(distinct class)=2

By also switching to the lexeme, now no lexeme has two classes. Class is a property of the lexeme.
SELECT lemma,lexdif FROM gnt WHERE class$''NJ'' GROUP BY lemma,lexdif HAVING count(distinct class)=2

The problem with Gramcord lemma-gramclas1 system is that Gramcord substantivized some nomen lemma grammatically in the modern English manner by giving them class=N, and others (the majority) were left as adjectives to be substantivized syntactically (in the classical manner).
Not only were the two systems very different, but the choice of which system to used was arbitrary from lemma to lemma.
To put it another way, there are two systems of lexical class, the lexeme class and the occurrance class. Louwe and Nida chose the modern occurrance class. Bauer chooses the lexeme class. Gramcord (and OTO or Logos morphology, Lexham and Friberg, all following Gramcord in mixing the two) choose an arbitrary mixture of the two lexical class systems.


****************
lexdif codes (6 sets, kinds of distinction within the lemma):
																	lexeme
				meaning	parshdwd	declension	gender		class	upper/lower case
G		1417	same 		same		same			X*			N		same		AYINQOS,DIAKONOS,GEITWN,LEGWN,LIMOS,
																						ONOS,PAIS,PARQENOS,QEOS,QURWROS
C		589	same		same		same			same		same	X*			SATANAS,CRISTOS, NEOS
D		121	same		X			X*				X			N		same		ALABASTROS,DESMOS,EKATONDARCJS
																						GOMORRA,IEROSOLUMA,LUSTRA,STADION
MFN	48		X*			same		same			X			N		same		BATOS
MFN	48		X*			same		X*				X			N		same		JCOS,PLOUTOS,ZJLOS
LU		43		X*			same		same			N			same	X*			FOINIX,GAXA,JLI,SMURNA,STACUS,STAFANOS
JS		128	same		same		same			X			X*		same		DOULOS
JS				X*			same		same			same		X*		same		AUTOS

**************How Bauer was interpreted
Generally the genitive-art entries were nouns and the gender entries were adjectives.
However ELLJNIS, MOICALJS, EBRAIS are clearly adjectives.
They were just listed in the genitive-art form because they are 3rd declension unigenitive.
Usually the D entries are in one entry. However EKATONDARCOS was listed separately but without the genitive and with a note: 
	see EKATONDARCJS. So I take that as the usual one entry when the meanings and stem of the two declension are the same.
Even though Neos, Areios, Pisidios were part of a name Nea Polis, they are not a nouns. They are attributives.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (29, N'J=THAN and genitive comparative structure/construction                                                                  ', N'
[25Nov18 much of this below is now obsolete and many of the reports are gone.]
In English Than is a conjunction.  Gramcord makes it a particle because it is usually not a conjunction in Greek
10Apr15
							previous, foll
Parts of comparisons
	following comparand		grel=GCM	report=GMCPV	coordinate	OP
	previous comparand		hd of cmptv	none			coordinate	
	comparison operator 		hd of gen	verb			J			prep
	comparative				none		none			adj cmpr=C	none
	

1 grel=GCM on the genitive (second) comparand (report=GCMPR/GCMPB/GCMPF, acfpair=OP, (no comparison operator)
	(hdptr points to the comparative adjective); head of the comparative is the previous comparant) 3-rank construction)
2 report=GMCPV on the genitive (only) comparand , acfpair=BV, 	hdptr points to DIAFERW/UPERECW 
	the comparand is to GO since these verbs are already transitive. it is ablative.
3 semfunc=THAN on the THAN operator, J, a coordinating conjunction with kaigrp>0
	hdptr points to the following comparand, a coordinate, and the pervious comparand is the previous coordinate
	(requiring 
4 semfunc=THAN on the THAN operator, prepositional operator PARA/UPER with kaigrp=0
	(these constructions have no comparatives)

SELECT b.report,b.semfunc,b.hclass,b.acfpair,count(*),b.claustyp,b.periodcmpl,a.dfunc FROM gnt b LEFT OUTER JOIN gnt a on a.gntnum=b.hdptr where b.grel=''GCM'' GROUP BY b.report,b.semfunc,b.hclass,b.claustyp,b.periodcmpl,b.acfpair,a.dfunc
SELECT b.grel,a.lxclass,b.acfpair,count(*),b.claustyp,b.periodcmpl FROM gnt b LEFT OUTER JOIN gnt a on a.gntnum=b.hdptr where b.semfunc=''THAN'' GROUP BY b.grel,a.lxclass,b.claustyp,b.periodcmpl,b.acfpair



The comparative construction has three or four parts. It uses a comparative adjective or adverb to compare the comparand to the complement. The complement may be a genitive object of a comparative, or it may be a complement of the comparative conjunction THAN. The comparative complement of THAN has report=THCxx, a transitive complement similar to the WS complement. The comparative conjunction has report=THxx (acfpair=Tb). The THAN-complement has the pointer gnt.octhanptr pointing back to the comparand (see r2report for trinary relation licensing). The head of the comparative adjective/adverb is the comparand of the genitive comparison. The comparative adj/adv has licensing lexeme.cmpr=C. The genitive object (ablative meaning different from) usually has acfpair=OP, object of preposition. But if it is compared against a verb head, its acfpair=BV. Comparative complements are almost always substantival in their dependent function, but genitive comparative complements of a verb are adverbial.


1. COMPARATIVE constructions using an explicit THAN word. (14 occurrences so far)
The conjunctions J and JPER and the preposition PARA are used in comparative constructions meaning THAN with grel=THAN.
(report=THANJ,THANF,THANB,THANP. also see report=THFJ where the comparative complement is a clause and which should perhaps also have grel=THAN).
(see cnstnum=41,42,43)
(THAN takes a than-complement rather than an object since it does not impose case on its complement)
2. Genitive comparative constructions without an explicit than word (79 occurrences so far)
	report=GCMPR,GCMPB,GCMPV,GCMPF
3. WS/KAQWS in as or as-as comparisons (not comparative).
4. See syntxovervw topic "comparative adjectives and adverbs" for the lexical basis of all comparative constructions.
select report
BROWSE LAST FOR ''compar''$descr
BROWSE LAST FOR report=''TH''
BROWSE LAST FOR report=''GCMP''



******historical
Originally I made J=THAN a conjunction.
It was the oldest part of my system, from 2004, the first set of syntxsql.
26Aug09 I eliminated the old THAN system with kaigrp=t and kaigrp=r.
I replaced it with Three adverbial comparison structures
THANJ reports to a comparative adjective (e.g. KALON, MEIZWN) fpair=Sj
THANB reports to a comparative adverb (usually MALLON)	fpair=Sb
THANF reports to a "comparative" finite verb LUSITELEI.	fpair=BV

THAN-structure is always adverbial (headed by the adverbial particle) 
It contains J=THAN and its THC (than-complement).
The comparative structure contains the comparative (-OTEROS, MALLON, MEIZWN, KALLON, ETEROS) and the THAN-structure.
The THAN-structure is like a PP except that it does not govern a case.

J=THANx complements are:
THCS substantival complement (nominative if declensional) (any class but generally articular if nondeclensional)
THCN substantival infinitival object (compared to the subject)
THCOB oblique substantival complement (with secrtyp=2)
THCBF adverbial finite clause as complement

SELECT a.dfunc,a.lemma,a.word,a.gmorphtag,b.report,b.lemma,c.report,c.class,c.word,count(*) FROM gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.report=''THAN'' AND c.report=''THC'' AND b.gntnum=c.hdptr GROUP BY b.report,a.dfunc,a.lemma,a.word,a.gmorphtag,b.lemma,c.report,c.class,c.word

Note that Greek J (than) is similar to WS. It seems to take objects/complements, but does not impose case, the way prepositions do.  WS uses both the subordinate model (transparent) of the conjunctions AND the head model of the preposition.  Than-J only uses the prepositional model exclusively.  Now, 26Jun10 it uses exclusively substantival complements, like prepositions and WS (note that German prepositions can take 

26Jun10  A project to regularize complements and purge the adverbial elements.
When the functional domains were regularized, the acdfunc=T was eliminated.
The two adverbial reports THCB, THCBF were eliminated by supplying the elipsis so that all than-complements are substantival now.

However, I have run into a major roadblock in implementing my plan with than-complement clause. The J is obviously the subordinator.
So in this case I will need to develope a new subordinator (J-SCONJ). And the than-clause will need to function 



***********potential occurrences'' of the comparative adjective with a comparand
*coordinate J (8 semfunc=THAN)
*SELECT b.lemma,b.report,a.* from gnt a,gnt b,lexeme l WHERE a.gntnum+1=b.gntnum AND l.cmpr=''C'' AND b.class=''C'' AND a.lemma=l.lemma AND b.lemma=''J''
*prepositional PARA/UPER (5/4 THANP
*SELECT b.lemma,b.report,a.* from gnt a,gnt b,lexeme l WHERE a.gntnum+1=b.gntnum AND l.cmpr=''C'' AND b.class=''P'' AND a.lemma=l.lemma AND LEFT(b.lemma,5)$''UPER ,PARA ''
*genitive following comparand (79 GCM)
SELECT b.lemma,b.report,a.* from gnt a,gnt b,lexeme l WHERE a.gntnum+1=b.gntnum AND l.cmpr=''C'' AND a.lemma=l.lemma AND b.case=''G'' INTO CURSOR temp1
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (30, N'kinds of class                                                                                                          ', N'A lexical category (class) is any partition of the lexemes in (lemma)
lxcat, class, lxclass, gramclas,tclass, latclass,thraxclass, nomclass, m4class, fgclass
A subclass
Class (derived from 3 sources: functional category, inflecitonal morphology and the lexicon)
cattyp				nomclass	inflected		cattyp=lfcattyp		lexicon functional category type
	cat		gramclas	thraxclass				cat=lfcat			lexicon functional category
		lxclass		clasclass					lxclass=lfclass		lexicon functional class
			class					 			class=mfclass	morphological (inflectional) class

What does the parent-child table diagram mean? The class draws from 3 sources: functional category, lexicon class and inflectional morphology. Morphological refers to codes.inflected, thraxclass.cjugc/thraxclass.decld, class.persp. Functional category ignors the full morphology and lexicon. The traditional gramclas ignores functional categories and the full morphological categories. Thraxclass ignores the lexicon and the functional categories. It even ignores the personal dimension of morphology. Only in morphological class (class) do we see all three dimensions represented, (although the lexicon is actually only represented in the grouped lxclass).  The average grammarian will certainly think that even if the morphological class is objective, it should be a subclass of lxclass, according to their unthinking modern habits based on English, not on Greek.  The so-called universal grammar has discovered,against its core prejudice, that a single set of classes cannot be imposed on all languages. It is irrational to impose Greek classes on English or vice verse. The modern wish to set the lexicon and function over morphology ignores the monumental fact that morphology is more conspicuous and more objective than function in Greek and subsuming the more objective under the less objective is illogical.
			


14 mfclass			12llxclass 11gramclass	6/7 lfcat			6 morphological parsing			8 thraxclass
N	noun											S substantival		DI	declensional impersonal		N	nominal
O	personal pronoun				O				S					DP	declensional personal		O	pronominal
o	impersonal pronoun			O				J adjectival		DI									O
J	adjective										J					DI									N	nominal
A	article											J(A)				DI									A	
p	participle				V verb					V verbal			DVI	declensional-conjugational	p
n	infinitive				V						V					VI	conjugational impersonal	V
f	finite (personal) verb	V						V					VP	conjugational personal		V
P	preposition									P prepositional	U	uninflected					P
M	improper preposition							P					U									B
B	adverb											B adverbial		U									B
I	interjection									B					U									B
T	particle										B					U									B
C	conjunction									C conjunctive		U									C
			
According to Trask, class is a combination of function and morphology. The old name for class is parts of speach. The modern name is lexical category. There are many systems. Frequently the three are just three different names for the same thing. It probably goes without saying that class should also be a property of the lexeme, (one class per lexeme), and that the lexeme would ideally have a unique head (lemma) (which GNTGC does except for 5 shared lemporfil, distinguished by lexart). It is also a principle that each inflection should belong to (identify) a unique lexeme to the extent possible possible. Finally, the GNTGC principle is that each class should have a unique functional category.

The 8 classes were originally identified by Thrax about 200 BC (nomen=N+J, OAp,V=f+n,PBC). They were morphological and functional, prior to the existence of lexicons.  Inflected Greek has conjugation and declension. Conjugation has tense,voice,(mood). Declension has case. These two inflections naturally divide all words in inflected Greek into one of four classes: declensional (NOoJA), conjugational (fn), both (p) and uninflected (PMBITC). Thrax combined nouns and adjectives into nomen, which is most natural for Greek and Latin, and left substantival and adjectival distinctions as functional (syntactical) rather than class (lexical properties), which is also quite natural.

lxclass	Thraxclass	4 inflectional divisions
1	NJ		nomen		declensional
2	Oo		O			"
3	A		A			"
4	p		p			both
5	fn		verb		conjugational
6	P		P			uninflected
7	BITM	B			"
8	C		C			"

The objective facts of inflection (parsing) hit the Greek speaker like a ton of bricks as one of the most outstanding and obvious ways to classify words. But inflectional facts are vitually invisible to the modern English speaker. And most modern grammarians reject this classification criterion out of hand with deep prejudice. Most NT Greek grammarians would be totally unable to even give a defense of why partiples need to be a separate class in Greek even if they had to. It is completely foreign to them. Yet any class system for Greek that fails to make these four divisions is bad (no apologies to multiculturalists). Turning a blind eye to the most obvious is bad. One of the most comical things we see is that the prestige of modern grammar (supposedly more scientific) frequently reimposes the weak, order-driven English class systems back on the study of inflectional Greek. And the poor NT Greek students are regularly duped by it, although modern books on classical Greek are often better informed. This should be a clue to the workers in the getto of NT Greek. A primary reason that modern grammarians reject the participle as a class is because of the lexicon. The participle regularly derives as an inflection from the principal part of the verb, so to save space, the participle is of course not generally listed separately in the lexicon. Therefore, modern grammarians cannot conceive of it as a separate class and throw it in with the verb. (The normal 8 dictionary classes are NJOVPBIC, with A only occurring a couple times or may be subsumed under J or O.) However, class is a conceptual grouping of occurrance forms, independent of divices like lexicons. There is simply nothing illogical about the Greek way of considering p/f/n three separate classes assigned to three separate lexemes (words), even though they fall under one umbrella and are rolled into one lexicon entry. The participle alone has two natures, conjugational and declensional. This causes it to exhibit significantly different syntactical behavior (function) from the other two morphological classes of verbs. So the mordern insistance on patterning class after the lexicon rather than the nature and function of the form type is a step backwards from the clearer Greek logic towards divice dependency (the lexicon).  Although dependency is understandable in the inflection-impoverished English, it is inexcusable in Greek.  The compromise solution to the tension between parsing and the lexicon is fairly obvious: subsume the morphological class under the lexical class (have two interlocking class systems thus answering both the morphological and lexicon requirements):

lexical class	morphological class
N				N
O				O
o				o
J				J
A				A
V				pfn
PM				PM
BIT				BIT
C				C
To see how arbitrary the modern idea is that participles must belong to the same lexeme as the finite verb simply because they are inflections of a common stem, consider the Greek WS forms. There are a hundred such forms. They are all simple obvious inflections of their adjectival head, just as the adjectival WN form is.  They could be considered adverbial adjectives or something like that.  Yet no one would think of putting them in the same class with the adjective, simply because they are just inflections of the adjective head. They are adverbs, dispite the fact that they are just inflectional variants of the adjective with no separate semantics and could well go under the adjective in a lexicon. But this kind of double standard is irrational, which is characteristic of postmodernism. Clear thinking people with spunk should stand up and scoff at it.

The lexicon reason against the participle as class is reinforced in English by a possibly even stronger one. In English, the majority of tenses and all passive voices are periphrastic, including at least one participle. In terms of the lexicon, these are multiple lexemes, if a lexeme does not have embedded spaces. But if a lexeme includes lexical items, involving more than one form set apart by spaces, then these verbs are simple in meaning and clearly involve the participle within the periphrastic lexical item.  While periphrastic participles also occur in Greek, they occur at the 2% level compared with finite verbs in general, and can be virtually ignored in the big picture.  In English this is unthinkable. In the NT only about 6% of participles are used in periphrastic constructions. In English most participles are in periphrastic constructions. In English they are clearly parts of verbs, first and foremost.  In Greek they are mostely something separate from their finite head verb.  The common sense rule here is to stop pretending that there is some universal norm and stop attempting to impose the classes from one language on the other.  Let English participles be inflections of the verb. Let Greek participles be in a different morphological lexeme/class but in the same lexicon lexeme/class.


More morphological divisions.
The 7 parsing factors in Greek identified by a morphological data base, like Gramcord, are conjugational tense, voice, mood, and declensional gender and case, although gender fails with four personal pronouns. Number belongs to all classes except infinitives, which is already differentiated by person, and so number is never a diffentiator. But person divides both conjugational and declensional words, although not participles. Therefore, considering that a single class should not have different sets of parsing variables, there are actually 6 morphological classes.
1	NoJA		declensional						impersonal
2	O			declensional						personal
3	p			declensional	conjugational		impersonal
4	f							conjugational		personal
5	n							conjugational		impersonal
6	PMBITC	unparsed							impersonal
Technically, the personal pronouns are subdivided into gendered (AUTOS, EMAUTOU, SEAUTOU, EAUTOU) and ungendered (EGW, SU, JMEIS, UMEIS), thus theoretically creating a seventh morphological class. However, as substantival words, personal pronouns may all be considered single-gendered (e.g. AUTOS actually has 3 substantival lexemes: he, she, it).  Any Greek class system that disregards these parsing facts and lumps forms with different parsing factors into the same class is ignoring the obvious Greek facts and imposing a crude English system on Greek.  In this regard, the word AUTOS (a quarter of all pronouns) requires special attention. It is really two different lexemes, a personal pronoun (he, she, it) and a generic impersonal pronoun (same, himself). In gramcord, which lumps both kinds of pronouns together, AUTOS is the only word besides the verbs that has two diffferent sets of parsing factors (some have person and some do not). This irregularity calls out to be divided to fulfil the parsing facts.  It is possible that the grammar theoreticians could turn a blind eye to these conspicuous objective facts in Greek. However, as it happens, the personal-impersonal distinction exactly corresponds to an even more compelling set of division criteria involving functional category.  The functional division of the proniminal class into substantival and adjectival complete the uncompleted functional trajectory in class begun several hundred years ago, the division of nomina into nouns and adjectives.

Functional categories.
In the Thrax system, and in the classical system for almost two thousand years, the nouns and adjectives were combined into one class, the nomen. This works quite well in inflected languages like Latin or Greek, where the same lexeme can regularly function adjectivally AGIOS holy, or substantivally, AGIOS saint. So the difference is syntactical, not morphological. However long ago, grammarians noticed other morphological differences between nouns and adjectives even in Greek, besides the syntactical differences. The nouns only have one gender, which they impose on the adjective. The adjective is subservient and adopts or accords with the head gender. The adjective can play the noun role. But the noun can never play the attributive role.  If a case-concordant noun modifies a noun head, it must be an appositive, not an attributive, preserving its own gender. And it must follow, not precede its head. These are lexeme-wide properties that never vary with syntax. So subdividing the nomen along semi-functional lines into noun and adjective was logical, and it followed the pattern already established in ancient times, of dividing along functional lines. Yet the same conspicuous functional division lies in the pronouns, and it is even more objective since it is both morphological (parsing) and functional.  Personal pronouns can never be attributive. They can only be substantival. But impersonal nouns can usually function substantivally or adjectivally, just like the generic nomina called adjectives.  Words have a functional relation to their heads. And the structures that the words head have a functional role in the matrix structure. In addition to the conjunctive function, there are three dependency functions: substantival, adjectival and adverbial. Every structure has one of these three standard functions in its matrix structure. (The articular funciton is quite special in Greek, but it can be considered as a kind of attributive (adjectival) function.) So the four corresponding functional categories of words are conjunctive, substantival, adjectival and adverbial. But words also have functional relations down to their dependents within their own structure (the matrix structure looking down to the immediate substructures). The most conspicuos of these head component functions are the ones that take objects, verbal and prepositional functions. And so these two are added to the functional categories. Except for the independent finite verbs, every verb or preposition takes one of the three standard functions as its dependency function up to its headowrd within its matrix.	

The principle here is that each lexeme must belong to a single class, and each class must belong to a single lexical category. Therefore, the pronouns are divided into substantival and adjectival categories just as the nomina are divided into nouns and adjectives. This way the GNTGC classes satisfy the lexical and morphological and functional requirements, all three.  It should be emphasized that functional category is an abstract category, an invariant lexical property. But the function itself of a lexeme may vary with the context, both the dependency function toward the head, and the head component function toward the dependent word.


lxclass,class are current, GNTGC classes, functional, form classes
tclass, gramclass, thraxclass, latclass, clasclass are historical, not functional
nomclass is theoretical, not functional
nomclass, tclass, gramclass, lxclass are lexical (12) (also lsmpllclas for lexical simplex)
thraxclass, latclass, clasclass, class are sublexical (also dpclas for declensional simplex)
	(so are class,hclass,dnclass,srcclass,anaclass,rclass,sclass,class1,solrclas all parsing classes(14))
The 14 morphological classes differ from the12 lexical classes in breaking the verb down into finite, infinitives and participles sublexical classes.
Although gramclass is lexical with its GNTGC syntax values, the original values of gramclass were not lexical because some lemmas had two classes.



', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (31, N'5 kinds of lexemes                                                                                                      ', N'obsolete. see overnum=51

slexeme (slemma+lexdif)					generic lexemes (ignoring degree, WS)	[one or two lxclass]
	lexeme (lemma+lexdif)					lexemes									[one lxclass]
		parshdwd (parshdwd+lexdif)			parsing head						[one lxclass]
			lemslxdecl (parshdwd+lexdif+decl)	declensions within pars hdwd			[one lxclass]

1.
*what lexemes are grouped into generic (super) lexemes? i.e. what super lexemes are broken down into more than one lexeme?
*answer: comparatives of the same stem and the WS adverb of adjectives with the same stem.
SELECT * from lexeme WHERE slemma+lexdif in (SELECT slemma+lexdif FROM lexeme GROUP BY slemma,lexdif HAVING count(*)>1) INTO CURSOR slexeme_with_multiple_lexeme

2.
*what parsing heads are grouped into one lexeme? i.e. what lexemes are broken down into more than one parsing head?
*answer: the lexmes with lexdif=D
SELECT * from parshdwd WHERE lemma+lexdif in (SELECT lemma+lexdif FROM parshdwd GROUP BY lemma,lexdif HAVING count(*)>1) INTO CURSOR lexeme_with_multiple_parshdwd

3. what  lexemes are grouped into one generic lexeme ignoring upper case?
*answer: the lexemes with lexdif=C

SELECT DISTINCT lemma,lemma FROM lexeme WHERE lemma in (SELECT lemma FROM lexeme WHERE lemma>'' '' GROUP BY lemma HAVING count(distinct lemma)>1)




SELECT * from lexeme WHERE lemma in (SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1) ORDER BY lemma,lexdif
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (32, N'word formats and their conventions: accents and morphology: inflection                                                  ', N'May 2018 The word formats are largely based on the practice of using ASCII Roman characters for Greek Unicode in both the origininal Gramcord data base that I received and in FoxPro (which cannot use unicode/UTF8) . The entire subject of word formats except mwordu and utf8.dbf would disappear once conversion to unicode is complete. However, the subject of word formatting has simply been emense for many years, and the fallout still permeates GNTGC columns even after introducing mwordu). Furthermore, even the development of mwordu is a temporary solution in the FoxPro platform because FoxPro still cannot display them.

Inflections have three formats: Roman diacritical, Roman syllabic, UTF8 diacritical.
1. Roman diacritical: mwordu and all its many child aliases. mwordu=word+diacrit6.
2. Roman syllabic format: prefix-trunk-back-termin-postcome, sylword (used for accents and their attributes: parsedinfl.cls, infl.cacctyp)
3. UTF8 diacritical Greek: infl.mwordu.

Tables: parsedinfl.dbf, infl.dbf
see syntxprojlog Sunday, January 24, 2010

Syllabic inflection conventions
	C''. ai,oi->Ai,Oi if short
	D. A->a if long (macron)
	D. I->i if long (macron)
	D. U->u if long (macron)
GRAMCORD Roman letter assignments: J=eta, W=omega, C=chi, X=ksi, F=phi, Q=theta, U=upislon, Y=psi
no differentiation for stigma (final sigma)

Greek morphological elements/facts to represent in ASCII words and codes.
1 rough breether (smoothe, rough)
2-3 first accent type (none, accute, grave, circumflex) and location
	(oxytone, paroxytone, proparoxytone, perispomenon, properispomenon)
4-5 iota subscripte (first, second)
6 dieresis
7 upper case (lexeme, initial paragraph/quote)
second (accute) accent position
elision mark
crassis (2 word rows for 2 words joined into one run-together form, e.g. KAME)
compound word (two basic words run together by editorial convention, e.g. MJDE) no representation in the form itself.

conventions
I. separate package/column from the word orthography itself
1 occurrance form accent type (0,1,2,3: none, accute, grave, circumflex) (5,6,7,8 for same with rough breather)
2 lemma accent type (0,1,3: none,accute,circumflex also 2 for indefinite TIS only) (5,6,8 same with rough breather)
3 standard inflection accent type (0,1,3: none, accute, circumflex) (5,6,8 same with rough breather)
1-3 breather (0,1,2,3 smoothe. 5,6,7,8 rough) [Gramcord combined first accent type and breather into 1 code. GNTGC followed]
4 first accent position (A-N for the vowel position)
5 second accent position (accute, on vowel A-N) for the enclitic throwback accent
6 first iota subscript position (wprofil type) A-N (alternate for 21)
7 second iota subscript position (wprofil type) A-N (alternate for 21)
8 dieresis position (wprofil type) A-N (alternate for 23)
9 elision mark
10 lexeme upper case 
11 paragraph/quote upper case.

packages (columns or parts of columns in the GNTGC system, see fcolnam.dbf)
waccu 	3,4,10		used with word		
accu	3,4,10		added in iword		(position 20-23)
accu2	2,4,10		added in lemma	(position 20-23)
wprofil	3,4,6,7,8,9	
origprofil 3,4,6,7,8,9
upper	10
orig	10/11,1,5




****************Good outline of all 6-4-5-4 features of the word
--Visible features of the standardized word inflection in addition to the spelling (6 features)
A. First Accent, B. Breether 
1 first occurrance accent type: occurrance form accent type (0,1,2,3: none, accute, grave, circumflex)
2 lemma accent type: (0,1,3: none,accute,circumflex also 2 for indefinite TIS only)
3 standard inflection accent type (0,1,3: none, accute, circumflex)
1-3 breather (0,1,2,3 smoothe. 5,6,7,8 rough) [Gramcord combined first accent type and breather into 1 code. GNTGC followed]
4 first accent position (A-N for the vowel position)
C. First Iota Subscript
5 first iota subscript position (wprofil type) A-N (alternate for 21)
D. Second Iota Subscript
6 second iota subscript position (wprofil type) A-N (alternate for 21)
E. Dieresis
7 dieresis position (wprofil type) A-N (alternate for 23)
F. Initial Letter Upper Case
8 lexeme upper case 

--Visible features of the occurrence (contextual) inflection (4 features)
G. Second Accent, enclitic accent and the grave
9 second accent position (accute) for the enclitic throwback accent
H. Elision
10 elision mark
I. contextual upper case for sentence or quote
11 paragraph/quote upper case.
J. 2-word crasis (omission of the space between two occurrence words, the first being a simple 1-letter K or T)

--Theoretical morphological features (5 features, not visible representation)
K. macron
L. diphthong
M. syllabification: dash (-) after the vowel
N*. trunk morpheme (prefix-trunk-back-termin-postcomp) simplex.
O. standardized form of the prepositional prefix (involving prefix-trunk crasis)
P*. Augmentation

--Inflectional and parsing features (4 sets of features)
Q*. declension
R*. conjugation
S. parsing (7 parameters)
T. class-lxclass-category

*********** The eight (8) diacriticals really include 7 diacriticals plus upper case,
but two of the unattributed diacriticals are embedded as lower case vowels in word (=first 20 bytes) of the 26 byte diacritical format of the inflection 
	while five of the attributed diacriticals in diacrit6 are coded in the compound diacrit6 portion (the last 6 bytes) of mword (the diacritical format) 
	which format is also used as the parent alias in parsedinfl.dbf for many child aliases: ntword,mstword,lstword,lemma,mlemma, ptcmlemma,sslemma,ptcmlemma etc.
word+diacrit6=ntword.
Somewhat confusingly, the eight diacriticals also have two other seperate sets of 8 attributes in gc2.dbf and infl.dbf given in the two columns below.
They also have a fourth set of five attributes per letter in UTF8 (the positions are unnecessary and the crassis/elision is not per letter)

diacriticals in word	gc2.dbf					infl.dbf												UTF8.dbf (one letter at a time only)
1 (dieresis	)			diaerpos					diervowl,dierpos									dieresis
2 (iota subscript)		isubpos, isubpos2		iotasvowl1,iotaspos1,iotasvowl2,iotaspos2		iotasub

diacrit6 diacritical renames
3 gcacc(fgacc)			fgacc1,gcacc,breather	breather,breathpos,accent						breather,accent
4 gcaccpos			gcaccpos					acc1pos/cacctyp
5 upper				cap						upper												upper
6 caccpos2			gcaccpos2				acc2pos
7 gcelision			gcelision					elision
8 gccrasis				(CRASSIS) in word		crasis
Besides the diacritical format of the inflection, there are also the syllabic and UTF8 formats.
Note that breather is mixed with acccent in the Gramcord diacritical format (nonnormalized)
	and that that accent-acc1pos and cacctyp are two different methods of indicating the primary accent.
Here is an example of using the UTF8 rough breather attribute to identify all Roman diacritical inflections with rough breathers, showing the interchangeablity of the attribute sets for when the project swithes over to a platform that supports UTF8.
SELECT a.mword,a.mwordu,b.* FROM infl a,utf8 b WHERE ALLTRIM(b.utf8)$a.mwordu AND b.breather=''R''

values
dieresis in word: i,u,blank	SELECT diervowl,dierpos,COUNT(*) FROM infl GROUP BY diervowl,dierpos
iota subscript in word: a, j, w,blank
breather: R,S,blank
diacrit6.fgacc: 0,1,2,3,4,5,6,7,8,9
gc2.fgacc1:0,1,2,3,4,5,6,7,8,9,blank
gc2.gcacc:0,1,2,3,4,5,6,7,8,blank


infl.prg development/population order
1. acc [temporary] mword
2. infl [temporary] (prefix-trunk,back-termin+postcomp, acc
3. cls (infl)
4. cacctyp (cls)
5. origspel (mword) [temporary]
6. inflc (cacctyp,prefix+trunk+..)
7. iword (cacctyp,mword,prefix+trunk+..)
8. breathpos (origspel)
9. acc1(acc)
10. acc2pos(mword)
11. sylword', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (33, N'cnst constructions                                                                                                      ', N'8Nov17 current temporary status of cnst system redo: there are currently 44 cnstnum (all with some part with negmorul>'' ''). Those are the only constructions in cnstpart5.dbf. And all cnstnum with some cnstpmast.negmorul>'' '' are in cnstpart5. All of them except 214 and 220 have cnstmast.cnsttyp=N (some negative required in every construction). The callset=cnst syntxsql.wholesql are still run by syntxsql1.prg, but only apply to the nogmorul>'' '' constructions because they are the only ones in cnstpart5.dbf.
SELECT a.* from cnstpart5 a WHERE NOT exist (sele * from cnstpart5 c,cnstpmast p WHERE p.negmorul>'' '' AND p.cnstnum=c.cnstnum AND a.cnstnum=p.cnstnum)
95 other constructions are in cnstmast and in cnstpmast but are currently ineffective



A construction in gnt is a multiword expression (not usually a structure) within one period identified by UK=cnstnum-cnstgrp (like kaigrp)
	cnstnum is the type. cnstpart is the part played by the word-row within the construction.
[cnstgrp-cnstnum-cnstpart are usually unique in  gnt, but not always)	


I. files
Constmast.dbf [construction master] (uk=constnum), descr, partcnt
	Cnstpmast.dbf [construction part master] (uk=cnstnum+cnstpart), lemma, cnstord, report, descr,etc
		cnstpart5.dbf [xref between gnt.dbf and cnstpmast.dbf--child extension of gnt] (uk=cnstnum+cnstgrp+gntnum)
			(a single gnt.gntnum may have two different cnstgrp rows and 2 different cnstnum rows in cnstpart5.dbf)
		cnstlem.dbf [extension of cnstpmast for alternate required lemma per cnstnum-cnstpart--constrains gnt.lemma]
		cnstpreport.dbf [extension of cnstpmast for alternate required report per cnstnum-cnstpart--constrains gnt.report]
Reportcnstnum.dbf [report trigger that requires gnt.report to have gntnum-cnstnum in cnstpart5 (ignores cnstpart) prods adding to cnstpart5]
Cnstrule.dbf [a construction rule in syntxsql for this construction] (almost entirely useless)

Rel2.dbf [master. simplified binary relations/constructions, usually superior and inferior. a simplified type of construction]
		[sometimes extensions of constructions through rel2.cnstnum]
Rel5.dbf [the xref between rel2 and gnt]
rel5fix.prg [utility run after kaigrp errors are removed. often adds required rel5.dbf and cnstpart5.dbf rows.]





*****unimportant
Cnstrule.dbf is conceived for subsets of constructions (more than one but not all) that all need the same constraint (sqlnum alias cnstrule).

[Jun17 secondary relations were the r2report trinary relations that are now reduced to OCPTR or OCTYP]
How are constructions and secondary relations related. They overlap.
Secondary relations are binary.
The great majority (95%) of these secondary relations are between superior and dependent,
	although not all are, and even the ones that are are not necessarily relations between head and dependent.
Most constructions are not structures, although some are.
Most constructions are not binary, although some are, but if they are they are not generally hierarchical relations.
Secondary relations could be thought of as simpler constructions. The dividing line between binary relations and binary constructions is not exact.
*******



CNSTPMAST.DBF	
The heart of the construction system is cnstpmast.dbf, which spells out the pattern and parts order required in gnt for the construction.

The identifiers of the constructions inside gnt is cnstgrp. cnstnum is the type of construction. cnstpart is the part within the cnstgrp.
gntnum, report, lemma, cnstgrp-cnstnum-cnstpart. (where cnstgrp-cnstnum-cnstpart are always all 0 or all >0)
(cnstgrp=gntnum for a particular part in the construction (usually the first)).

CNSTPMAST.OPTREQ (R/A/O)
Every cnstnum has a core of required parts (optreq=R) for which cnstnum-cnstpart is unique within cnstgrp
Alternate parts (optreq=A) are also required, but may have alternate lemma/report.
optreq=O is optional

CNSTPMAST.CNSTORD (part order within the construciton) [unlike cnstpart, cnstord is not in gnt]
Not all parts have a cnstord, but for those that do, the gnt construction part must follow the master order.

LEADPART=* (unimportant) directs the row where cnstgrp=gntnum



III. required parts/lemma/report of a construction [unique and alternate]
	

III. If the gnt row has a cnstpart5 extension already (these constrain its permitted lemma/report for the cnstnum-cnstpart).
1. 
2. trigger is cnstpmast.report/altreport and row in cnstpart5.
if cnstpmast.report exists or cnstpmast.altreport=A 
	[then word with this cnstnum-cnstpart in cnstpart5 must have the indicated report]
	If cnstpmast.report>'' '' and gnt.gntnum has matching cnstpart5.cnstnum and cnstpart 
		then gnt.report must = cnstpmast.report (sqlnum=651)
	This means that this cnstnum-cnstpart has only one possible report.
	The converse is not necessarily true (that every report in gcversr has a matching cnstnum in cnstpart5).
	If there are alternate required reports for this cnstnum-cnstpart,
		then cnstpmast.altreport=A and the alternate reports are found in cnstpreport.dbf for sqlnum= 652 to validate
	cnstpmast.report and altreport are mutually exclusive and cannot both be coded.

IV. Requirement Triggers	for gnt to have gntnum extensions in cnstpart5.dbf
	Trigger is gnt.report and reportcnstnum.report	
If gnt.report matches reportcnstnum.report [sqlnum=739,740]
	[then this indicates that the word must have a row in cnstpart5 where report+cnstnum is in reportcnstnum.]
	a. then report is in one or more rows of reportcnstnum. (uniq=R=1 report, uniq=A=1or more.)
	b. and a row must exist in cnstpart5 with this gntnum and this (or one of these) cnstnum ].
	reportcnstnum.uniq appears perfectly useless, and even unmaintained.
	c. if gnt.report is in reportcnstnum then ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (34, N'adverbial conjunctions and coordinating adverbials                                                                      ', N'19May17

ADVERBIAL CONJUNCTIONS
Many conjunctions are sometimes adverbial. These occurrences are adverbial conjunctions. (see view 171 adverbial conjunctions). Some adverbs (the ones with conjtyp>'' '' are often conjunctive. These occurrences are conjunctive adverbs. The terms conjunctive adverbials and adverbial conjunctives are confusing and should be avoided.



There are 54 conjunctions and 65 conjunctive lexemes (lexemes that are conjunctions or function as conjunctions). Conjunctions are never used substantivally or adjectivally. 21 of the 54 conjunctions are used adverbially and 33 conjunctions are not used adverbially (conjtyp=I,K,Q,S and some s).
SELECT conjtyp,* from lexeme WHERE conjtyp>'' '' AND NOT lemma in (sele lemma FROM gnt WHERE dfunc=''B'') ORDER BY conjtyp,lemma into cursor non_adverbial_conjunctions
*33 conjunctions
SELECT conjtyp,* from lexeme WHERE conjtyp>'' '' AND lemma in (sele lemma FROM gnt WHERE dfunc=''B'') ORDER BY conjtyp,lemma into cursor adverbial_conjunctions
*32 conjunctives. These 32 lexemes are all adverbial conjunctives 
SELECT conjtyp,* from lexeme WHERE lxclass=''C'' AND lemma in (sele lemma FROM gnt WHERE dfunc=''B'') ORDER BY conjtyp,lemma into cursor adverbial_conjunctions
*21 conjunctions. These 21 conjunctions could are adverbial conjunctions in come occurrences. 3 of them are only adverbial.

COORDINATING ADVERBIALS
are adverbial coordinating conjuctions (ALLA, DE, J, KAI, MENTOI, MJDE, OUDE, PLJN, TE), a subset of adverbial conjunctions.
They have conjtyp=C/k.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (35, N'attraction                                                                                                              ', N'Attraction is a changing of an accusative form of the relative pronoun OS (with an accusative function inside the definite adjectival relative clause) to the genitive or dative case in order to agree with the case of the genitive or dative antecedent in order to facilitate case identification between the antecedent and its relative pronoun. Rarely the dative RP can be changed to genitive.  The interrogative relitive TIS may also be attracted. The relative pronoun is usually substantival, but may be adjectival, in which case the head is also attracted. Even a related substantival (like the object complement) may be attracted.

SQL identifying all instances of regular attraction (class=o)
sele r.rcase,case,a.caseder,a.* from gnt a,report r where a.report=r.report AND rcase$''NGADV'' AND case>'' '' AND rcase<>a.case AND a.phras2<>''FRAG'' and a.class$''o'' into cursor attraction1
SELECT rcase,case_a,count(*) FROM attraction1 GROUP BY rcase,case_a

functional case	attracted case			count of instances
within the RC		and antecedent case
A					D						8
A					G						15
D					G						2
G					D (2Q 1: 4) (called reverse attraction unnecessarily not coded yet)
Possible Irregular attraction (class<>o)
possibly attraction, but non-pronominal
sele r.rcase,case,a.caseder,a.* from gnt a,report r where a.report=r.report AND rcase$''NGADV'' AND case>'' '' AND rcase<>a.case AND a.phras2<>''FRAG'' and not a.class$''o'' into cursor attraction2
sele r.rcase,case,a.caseder,a.* from gnt a,report r where a.report=r.report AND rcase$''NGADV'' AND case>'' '' AND rcase<>a.case AND a.phras2<>''FRAG'' and not a.class$''o'' and not a.gntnum in (sele hdptr from gnt where dfunc=''J'' and lemma=''OS'')into cursor attraction3

How to get a list of attraction instances.
attraction is constrained in sqlnum=90 q.v.
sqlnum=90 identifies all instances of discord between the actual case and the required case of the report. Most of these are attraction (all of them were class=o). But where class<>o, a few of them are simple solipsisms, especially in Revelation.
At 25Mar10, all hits for sqlnum=90 are full or partial attraction except EGGUS and the 4 hits in Revelation where class<>o.

Note that there are many other discords, but they involve adjectival conformity of the modifier case to match the head case, where the head case is variable. Sqlnum=90 only target the dependent reports (grammatical relations) with fixed case like DO or OP.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (36, N'cognate accusative (dative)                                                                                             ', N'There are 7 related constructions of cognate accusatives (cnstnum=31-37).
31 (7) cognate accusative noun of passive transitive verb    [report=CACC]   
32 (8) cognate accusative noun of act/middle transitive/intrasitive verb  [report=CACCA]
33 (9) cognate accusative noun DO of act/middle verb  [report=DO]                                      
34 (1) semi-cognate accusative noun of passive transitive verb                              
35 (3) relative clause acting as cognate accus of intransitive head verb [report=CACCF]              
36 (9) cognate accusative relative pronoun (antecedent is cognate)  [report=CACCO]                   
37 (1) cognate accusative DO relative pronoun [report=DO]
                                         
31 MT 2:10 ECARJSAN CARAN
32 LK11:46 FORTIZETE FORTIA
33 MT 6:19 TJSAURIZETE QJSAUROUS
34 1P 3: 6  FOBOUMENAI PTOJSIN
35-36  RM 6:10 O GAR APEQANEN, Tj AMARTIa APEQANEN EFAPAX (O is 36, CACCO and APEQANAN=RC is 35 CACCF)
37 1C15: 1 TO EUAGGELION O (report=DO) EUJGGELISAMJN UMIN
(Note that in all but 33,37, the head verb is intransitive or passive so cannot take DO
(report=CACCx is not a kind of DO! It does not have an English equivalent.
Report=CGDAT is cognative dative (like cognative accusative)

*initial project
26Mar10 I looked through Word Picture in Libronix for cognative accusatives. I also had coded some others.
It was an attempt to find all the cognate accusatives in the NT while only 20% was actually coded.
Here is a list of 49 cognate accusatives(datives)
SELECT bk,a.bkchapvers,b.cnstnum FROM gnt a,cnstpart5 b WHERE a.gntnum=b.gntnum AND b.cnstnum>30 AND cnstnum<40 UNION sele bk,bkchapvers,999 FROM gnt WHERE report=''CGDAT''
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (37, N'verbtype, predtyp, advscale. varying definitions of transitivity                                                        ', N'[25Nov18 OK for verbtype and predtype but obsolete for advscale, which was replaced by objective repsemfunc.advtype 2015. compltypv was replaced. Transitivity has received a more objective definition with verbtype1=t]
On 10Jun10 the lexemev.verbtype was first completed in the lexical system, lexemev.dbf, and the adverbial scale report.advscale was first introduced into the grammatical relations, and the occurrance-based predicate type gnt.predtyp was first  integrated into the GNTGC RDB, although it was developed one and two years earlier.
lexeme.verbtype+compltypv 		lexical verb
gnt.predtyp					verb occurrance
report.advscale					report-relation

The VP is the highest structure in the standard syntax hierarchy. The predtyp is the highest summary of the VP type. The verbtype is the generalization of the predtyp to the level of the verbal lexeme. The verbtype should predict the predtyp and be a generalization of its potential.

Since transitivity (starting with the accusative DO) is the single most important factor in verbtype/predtyp and the criteria for transitivity vary along the adverbial scale, the various definitions of transitivity along the adverbial scale (report.advscale) for fpair=SV,BV and fpair=Js,BV are the deciding controversy for transitivity and verbtype and predtyp.

Typical elements that participate in the advscale:
	declensional objects and discourse objects
	infinitival objects (dfunc=B/S)
	indirect objects and dative or genitive objects
	adverbial declensionals (other than participial) (see report.decladv)
	PP (see report=BPIO, BPDAT) that mimic IO and DATOB




25Jul15
Every verb in a completed sentence has a predicate type (gnt.predtyp2), describing the most important complement or adjunct it takes, according to the fall-through hierarchy. The predicate type of the particular verb occurrence is licensed by the verb type (lexemev.verbtyp). A transitive verb may have intransitive predicate type because the object is not explicit. But the intransitive verb type may never have a transitive predicate. The gnt.chiefpd is a component pointer pointing to the chief predicate dependent of the verb, described by the predicate type. chiefpd.prg autopopulates these two attributes.

The outline of the 58 predicate types is given by predtyp2_distrib in distrib.dbf
SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,c.descr,q.preddescr,p.acdfunc FROM gnt a, predtyp2 p,predtyp q,adjcomp c WHERE c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,c.descr,q.preddescr,p.acdfunc INTO CURSOR predtyp2_distrib
It begins by breaking the predicate types into the five major categories:
	1.) link, 2. transitive, 3.) transitive true passive, 4.)intransitive, 5.) intransitive true passive.
These five in turn are broken into 19 subcategories by the adjunct-complement type.
Finally these 19 are subdivided into the 58 predicate types.
The VP is the most important structure in the NT, and the predicate type (and its chief predicate dependent) is its most important characterization/classification. It is one of the most outstanding attributes of GNTGC.
Note that in the case of the object complement predicates, that component is chosen as chief even over the object itself,
	because it is the chief typing component, even though the object may be considered more important,
	since if there is an object complement there must be an object.
	
columns in the predtype system:
lexemev.verbtype
lexemev.linkv
report.predtype
predtype.predtype
predtype.adjcomp
predtype.preddescr
predtype.fthruord
predtyp2.predtyp2
predtyp2.predtyp
predtyp2.linkv
predtyp2.truepass
predtyp2.acdfunc
gnt.predtyp2
gnt.chiefpd
gnt.argum (to override the fallthrough for PP)

Note 1Oct15. The predtyp2-chiefpd system is in good shape. However, repsemfunc.advtype and advtype.advtype1 (semantic classification of adverbials) have now superseded obsolete advscale, and to some extent even predtyp2 for adverbials, particularly in the area of complementary adverbials (repsemfunc.intimlev=A and advtype=12AB), because the fpair-report-predtype-predtyp2 system is not a good semantic classification of adverbials. (Half of repsemfunc are adverbial and all are coded with one of the 23 repsemfunc.advtype). Also note that the predtyp2-chiefpd system is a classification of verbs (head) only based on the chief component, whereas advtype is a classification of adverbials (dependent) and the verb may have many such dependents. The related ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (38, N'predicate complements of link and passive verbs (predicate nominatives etc), not object complements                     ', N'I. 	finite head PN, rcase=N
II.	infinitive head PA/PNI, rcase="A/N"
III. 	participial head PC, rcase="="


SELECT b.hclass,a.fpair,a.rcase,a.artic,a.svt,a.svoic,b.report,b.class,a.descr,count(*) from report a,reportcc b ;
	WHERE a.report=b.report AND a.dfunc<>''C'' AND LEFT(b.report,2)$''PN,PC,PA'' AND NOT b.report=''PAR'' ;
	GROUP BY b.hclass,a.fpair,a.rcase,a.artic,a.svt,a.svoic,b.report,b.class,a.descr

SELECT c.hclass,a.dfunc,a.fpair,a.rcase,a.artic,a.svt,a.svoic,b.report,a.descr,count(distinct b.gntnum) from report a,gnt b,reportcc c ;
	WHERE a.report=b.report AND a.dfunc<>''C'' AND LEFT(b.report,2)$''PN,PC,PA'' AND NOT b.report=''PAR'' AND a.report=c.report;
	GROUP BY c.hclass,a.dfunc,a.fpair,a.rcase,a.artic,a.svt,a.svoic,b.report,a.descr into cursor pred_compl
	
There are 21 predicate complement reports, each with its own distinct report-attribute set except PNJN/PNJPR
artic=Y/N for all of them.

report name codes
PN-PA/PNI-PC = mood/class of the predicate complement head verb (f/n/p)
J/S	= dfunc/fpair of the dependent  J-R/S-1
C/V=active passive nonlink (default assumption=link)
P=participle
A=articular
M=substantivized by a modifier other than the article
D=infinitival indirect discourse





', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (39, N'conjunctive reports for conjuncts                                                                                       ', N'I. REPORT.KAIREP = coordinate Report -- licences the scope of coordination for this report.

Purpose of kairep: kairep demonstrates the narrowest extended scope that includes all reports that are actually joined together in individual coordinate constructions (kaigrp) also called coordinated constructions, with any given report. This is predicated on the fundamental rule that conjuncts must be of the same kind and report to the same head.

BASIC RULE: ALL CONJUNCTS IN EACH KAIGROUP MUST HAVE THE SAME KAIREP, and EACH REPORT HAS ONLY ONE KAIREP FOR ALL OCCURRANCES.
General rules for conjunctive report.
1. kairep is only for a report that belongs to at least  one coordinate (kaigrp>0 and dfunc<>C).
2. kairep is as close as possible to the report (kairep=report unless some kaigroup with that report is multireport).
3. conversely, if some kaigrp is multireport, then a common kairep must be chosen, usually the most numerous.
4. kairep should only belong to one fpair/dfunc
	except for predicate complements or predicate objects, which may contain adjectival and substantival predicate complements (fpair=SV,JV) in the same kaigroup.

See sqlnum=5 and 702-707.

If kairep>'' '' and kairep<>report, then there must be some multireport kaigroup in which that report occurs, (which also contains a kai sib with a different report, i.e. multireport kaigrp)

Otherwise, if all kaigrp containing this report are mono-report kaigrp, then kairep must equal report.
Note that multireport kaigrp may also contain report with kairep=report. But those are the lead report in the multireport kaigrp.
kairep=report does not mean monoreport, e.g. report=B. it is a superset of monoreport.
monoreport is an attribute of the report mainly, not  just of the kaigrp.
the monoreport report must have every kaigrp as monoreport.
It is possible to have a particular monoreport kaigrp that is still not monoreport as a report.

The syntxsql helps enforce the policy of maximizing occurrances of the kairep=report  and minimizing the use of kairep<>report.

to find the monoreport report:
sele * from report where kairep>'' '' AND report=kairep AND not report in (sele a.report FROM gnt a,gnt b WHERE a.kaigrp>0 AND a.kaigrp=b.kaigrp AND b.dfunc<>''C'' and a.dfunc<>''C'' AND a.report<>b.report) into cursor temp1

to find the multireport report with kairep=report
sele * from report where kairep>'' '' AND report=kairep AND report in (sele a.report FROM gnt a,gnt b WHERE a.kaigrp>0 AND a.kaigrp=b.kaigrp AND b.dfunc<>''C'' and a.dfunc<>''C'' AND a.report<>b.report) into cursor temp1


*********distribution statistics for mono and multi report and non-coordinate report occurrances
SELECT count(*) FROM gnt a,report r WHERE a.report=r.report AND a.periodcmpl=1
40482 words in completed periods. (18Jun10)
33%	13535 (225)		kairep=blank		words with these reports are never conjuncts. they are not licenced to have kaigrp>0
23%	9423 (90)			kairep=report		monoreport.  words with these reports only coordinate with other words with the same report
32%	12985 (14)		kairep=report		multireport. words with these reports have kairep=report but their kairep occurs on some to other report(s)
11%	4530 (36)			kairep<>report	multireport. words with these reports are joind in the same kaigrp with words with other reports in some (but not all) kaigrp



***********************************************************************************************************************
II. greport
Greport is a grouping of report intermediate between the detailed report and the fpair.
Purpose: have a smaller number of grammatical relations to master, a way to pigeon-hole the obscure reports.
From generality to specific:
dfunc (4), fpair (11+conjunctive+independent), greport (51), report (365), gntnum (40482 in completed period, 65493 completed words, 138913 words, 183168 original words)
(Each completed word has one and only one report. Each report has one and only one greport. Each greport has one and only one fpair. Each fpair has one and only one dfunc.

dfunc			fpair			greport			report			word occurrance
dfunc.dbf		fpair.dbf		greport.dbf		report.dbf		gnt.dbf

*******************************************************************
III. relation/difference between greport and kairep
1. all reports have greports but many reports lack kairep.
2. all greport have a unique fpair, but predicate complements and object complements may have two fpair (SV,JV)
3. the number of kairep is maximized (ideally kairep=report or blank. never group them voluntarily), but the number of greports is kept small.
	(a greport with few reports should be grouped into a bigger group)
4. the kairep is rigorously driven by an objective process (what reports fall in the same kaigrp and what reports never do), but the greport grouping is more optional.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (41, N'negative elliptical construction                                                                                        ', N'SELECT b.report,b.gntnum,IIF(a.kaigrp>0,1,0) as ak,IIF(a.hdptr>0, 1,0) as ind FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''NE'' INTO CURSOR temp1
SELECT a.report,a.ind,a.ak,r.sconjunct,count(*),MIN(gntnum) FROM temp1 a,report r WHERE a.report=r.report GROUP BY a.report,a.ind,a.ak,r.sconjunct

Decision Tree
Negatives are now classified in CNSTMAST where cnsttyp=''N'' [14Dec2010]

9 Negative elliptical constructions (coordiating or adverbial NEC/NEB)
	are divided into 3 kinds: ou monon (6,12,17), ei mj (8,9,13,14,18,70), simple not 7,11,19) .
The clausal (not elliptical) analogues of ou monon and ei mj are included.

cnstnum			report		negative and conjunctive			
6	ou MONON alla	NEC		12	ou monon de alla		NEB	17	ou monon alla not-NEC-NEB (clausal head) [properly constrained]
8	ouk EI MJ 		NEC		13	ouk ei mj			NEB	70	clausal subordinator EI MJ
9/18tis/oudeis ei mj	NEC		14	ei de mj ge			NEB
7	not				NEC
11	ou alla			NEC										
19	ou alla 2 infl		NEC

30Jun17 critique of this NEC grid:
No definition of NEC or NEB. There are a number of constructions that are both negative and conjunctive but not elliptical (i.e. not NEC or NEB). This failure of definition allows some to be separated (6 and 17). We know what negative and conjunctive is, but what exactly is the operational definition of elliptical. It involves some kind of head hdptr/negptr distortion with the negative or the BCC adverbials somehow. 
SELECT hclass,''='' as hdneg,count(*) FROM gnt WHERE negptr>0 AND negptr=hdptr GROUP BY hclass ;
	UNION SELECT hclass,''n'' as hdneg,count(*) FROM gnt WHERE negptr>0 AND negptr<>hdptr GROUP BY hclass
Or maybe it refers to the negmorul<>1.


Negative elliptical constructions are a subset of negative constructions constructions (cnstmast.cnsttyp=N). A negative construction is any construction that has a part that must be negative (cnstpmast.negmorul>'' '')


[14Dec2010] (see outlev.dbf)
Outline of Negative Constructions
I. Negative Elliptical Conjunctive Constructions
a.	OU MONON
	6	[20] OU MONON ALLA KAI(NEC)NOT ONLY     
b.	OUK EI MJ
	8	[7]	(NEC). OUK x EI MJ y                                                               
	9	[9]	(NEC).TIS EI MJ y                                                                 
	18	[8]	(NEC).OUDEIS EI MJ y                                                              
c.	OU ALLA                                                
	11	[64] OU x ALLA/DE y OPPOS (NEC)(neg->pos inflection)                                   
	19	[1] pos OU x ALLA y OPPOS (NEC) [like 7,11 but with 2+ inflection points]             
d.	pos->neg
	7	[20] NOT (NEC) (pos->neg inflection) a not b                                            

II. Clausal construction similar to NEC                                                    
a.	OU MONON
	17	[3]	OU MONON DE ALLA KAI(nonellipt                                                    
b.	OUK EI MJ
	70	[15] clausal subordinator EI/EAN MJ                                                    
c.	OPPOS
	82	[11] OU x ALLA/DE y OPPOS (not NEC)(neg->pos inflection) class=p/n like cnstnum=11     
	83	[1] pos OU x ALLA y OPPOS (not NEC) latclass=p/n like cnstnum=19                      
d.	pos->neg
	81	[13] NOT (not NEC for class=pn) (pos->neg inflection) like cnstnum=7                   

III. Negative Elliptical Adverbial constructions
a.	OU MONON
	12	[1] OU MONON DE ALLA KAI (NEB cmpl                                                    
b.	OUK EI MJ
	13	[4] OUK EI MJ (NEB complex)                                                           
	14	[7] EI DE MJ GE (NEB complex)     


*frequency
SELECT cnstnum,count(distinct cnstgrp) FROM cnstpart5 WHERE cnstnum in (sele cnstnum FROM cnstmast WHERE cnsttyp=''N'') GROUP BY cnstnum


IV. subordinator
	10	[41] INJ MJ = LEST                                                                     
	66	[34] subordinator MJ (lest, also see 74)                                               
	74	[5]	subordinator MJ (with fear, redundant negative, see 66)                           

V.	verbal negatives
	60	[10] OU MJ subjunctive                                                                 
	61	[1] OU MJ future                                                                      
	62	[12] OU/OUCI as NO                                                                     
	63	[29] interrogative OU expecting a positive reply                                       
	64	[21] interrogative MJ expecting a negative reply                                       
	68	[594] adverbial negative except conjunctive and interrogative                           
	75	[4] double negative (in Greek and English)                                            
	76	[45] confirming negative (double negative in English but not in Greek)                 


VI. follower negatives
	69	[7] additional non-fixed negatives after the initial one in a structure (follower)    
	72	[19] negative followers of coordinated independent structures                          
	73	[10] OUDE,OUTE,MJDE follow the same negmo within period (followers)                    

VII. Catch-all (not conjunctive or verb modifiers)
	67	[64] substantival negative (other than NO)                                             
	65	[17] adjectival negative                                                               
	71	[6] negative adverb modifying an adverb                                               


Virtually all negatives (negmo>'' '') are in one of the negative construcitons (cnstmast.cnsttyp=N) (except a few MJDE/OUDE in cnstnum=100, which could have a subtype).
Negative constructions all have some all negative part (cnstpmast.negallsom=A).

SELECT * from gnt WHERE negmo>'' '' AND periodcmpl=1 AND NOT gntnum in (sele a.gntnum FROM cnstpart5 a,cnstmast b WHERE a.cnstnum=b.cnstnum AND b.cnsttyp=''N'')

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (42, N'sequential keys''s (gntnums) and set/phrase identifiers                                                                  ', N'Comparison of SEQ, GNTNUM, RN, GNTNUM2, GNTNUM3 (unique 1-column ID''s for gnt, at least partly sequential)

1. SEQ
gnt.seq is an original permanent sequence number from the original gramcord gc.dbf that survived after the weeding of duplicates was completed. Other than transformation rows (gntnum>400000), seq is unique and only occurs for original words (gntnum<200000), i.e., not for elliptical rows (200000<gntnum<400000). 

2. GNTNUM
So gntnum (which is always>0) consists of the original dense sequential numbers (seq) plus random unordered elliptical numbers and transformatin numbers. It is not sequential for elliptical words. gntnum below 200000 never deviate from the original seq order, and neither do RN.
SELECT a.* from gnt a,gnt b WHERE a.gntnum<200000 AND a.gntnum+1=b.gntnum AND (a.seq>b.seq OR a.rn>b.rn)
SELECT seq,MIN(gntnum),MAX(gntnum) FROM gnt WHERE seq>0 GROUP BY seq  HAVING count(*)>1.


3. RN
RN is nonzero for all rows of gnt. It is absolutely sequential and permanent, but not dense. Its purpose is to order the elliptical supply words between the original gntnum, leaving room for groath, but to keep transformations last. 


4, GNTNUM3
Recnum3 is a dense sequential version of RN, so that the next row can be found in relates by the +1 formula. 
 
5. GNTNUM2
Recnum2 is the same as gntnum3 except that it skips punctuation. It is used to find the next word sequentially regardless of any intervening punctuation. 

gntnum2, gntnum3 are tempory. Seq and gntnum are permanent. RN virtually permanent. Note that "temporary", as opposed to "permanent", has a very drastic meaning. Every time an ellipsis is added, which is often, all subsequent temporary gntnum2/gntnum3 are recalculated and the old values are lost, so it is forbidden to store gntnum2/gntnum3 as pointers such as hdptr,iptr,srcptr. Special provisions for NEXT and sequential processing are necessary in gnt since the platform is primarily nonprocedural sql and the file itself is maintained in physical gntnum order, not in NT (RN-gntnum3) order, so there is no efficient way to find the next RN without gntnum2/gntnum3. However, gntnum itself is often actually used to find the next word/punctuation because the constraint/context is focused on the order ORIGINAL (nonelliptical) elements. This is the case for contextual accents, elision, crasis etc.

6.  WD2, 7. ISNRN, 8. SIBRN, 9. STRUCRN, 10. SECTRN
relative (to some other main column) dense sequential uniqe ID''s, starting with 1 for each main value, are isnrn in isn, sibrn in hdptr


************
SELECT periodcmpl,gntnum,gntnum2,gntnum3,rn,word,tgntnum,bk,SUBSTR(bkchapvers,3,2) as chap,period,senp,isn,sect,sectrn,div,wd,wd2,report,hdptr FROM gnt ORDER BY gntnum3

Permanent sequence unique key''s in gnt
1.) Seq is the permanent non-dense original sequencer of of the Gramcord rows/words (with alternates). 2.) Recnum is the permanent original dense sequencer of all the Gramcord rows selected as the primary among the alternatives. 3.) RN is the permanent "original" non-dense sequencer of all gnt rows as they exist at a given moment. Additional RN may be interposed between the ten-gaps, but once an RN is assigned, it will probably never change. (The elliptical row adder could rarely alter an elliptical RN later to squeeze a new RN in order).

Temporary dense sequence unique key''s in gnt
1.) gntnum2 (for all words) and 2.) gntnum3 (for all rows, words and punctuations) are simply assigned programmatically from RN each time RN is altered (each run of syntxsql1.prg).
3.) sectrn is the temporary dense unique key within the section so that sect-sectrn is a UK for all words in gnt in completed periods.
4.) sibrn is a proposed temporary dense unique key within the substructure heads of each structure (hdptr) so hdptr-sibrn is UK for all words in gnt in completed periods.

Temporary dense sequence unique key''s in each structure that are therefore NOT unique key''s in gnt
1.) strucrn is the 

see uk.filnam=GNT
						
sequential ID	domain UK			relative	all tmp dens		UK	on gnt	uknum		qualification
1 seq		gnt gntnum<200000	abs		a	p	n		seq				10	ellips='' '' and tgntnum=0
2 gntnum	gnt					abs		a	p	d/n		gntnum			1
3 RN		gnt					abs		a	p	n		RN				2
4 gntnum2	gnt class>'' ''			abs		a	t	d		gntnum2		3	class>'' ''
5 gntnum3	gnt					abs		a	t	d		gntnum3		4
6 wd2		gnt gntnum<200000	period	a	t	d		period-wd2		8	class>'' '' and ellips='' '' and tgntnum=0
7 isnrn		gnt class>'' ''			isn		c	t	d		isn-isnrn		13	periodcmpl=1 and class>'' ''
8 sibrn		gnt class>'' ''			hdptr	c	t	d		hdptr-sibrn		14	periodcmpl=1 and class>'' ''
9 sectrn		gnt class>'' ''			sect	c	t	d		sect-secrn		12	periodcmpl=1 and class>'' ''
10 strucrn	hierpair class>'' ''			gntnum	c	t	d (hierpair.gntnum-strucrn) 2	periodcmpl=1 and class>'' '' (unique key on gnt, but not UK)

6.  WD2, 7. ISNRN, 8. SIBRN, 9. STRUCRN, 10. SECTRN

The domain is the set of words in which the column is the UK. 
Rel is the set within which the sequential number resets to 1 (or to 10 for RN). If not absolute, it is also part of the UK for the domain. 
(a=all,c=completed. a/c restricts the domain.

Hierpair is a child file of completed gnt. While hierpair.gntnum-strucnum is not a UK on gnt.dbf, 
	it is a unique identifier for gnt given any superior (superstructure) hierpair.gntnum.
Every hierpair.gntnum-strucrn identifies a unique completed word, gntnum in gnt.dbf (unique id). But some unique completed words (gntnum in gnt) have more than one hierpair.gntnum-strucnum (not unique key), just as any child can identify its parent uniquely, but the parent ID is not the childs UK.
SELECT b.gntnum,b.strucrn FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum GROUP BY b.gntnum,b.strucrn HAVING count(distinct a.gntnum)>1
Note that gntnum is dense and sequential up to 200000 (original gramcord) and not dense or sequential thereafter.

Why are there so many ID''s? 
Each ID has its specialized use. It is very important for people starting out with the GNTGC system to IGNORE all the ID''s that are NOT INTERESTING or personally useful.  For some people, no ID''s are interesting, or maybe only a couple of them. Even programmers should only look at ID''s they are interested in or want to use.  Attempting to understand a bunch of uninteresting ID''s will confuse the knowledge of the few that are interesting. However, it is not valid for a user to denounce the multiplicity of ID''s just because he personally is not interested in some or most. Somebody else will be interested in them and want them for a query. I am interested in every one of them. There are many other keys I conceived and could have developed, but did not find sufficiently useful.

Some motivation for the development of all these keys should be emphasized.  In syntax, absolute order (cardinality), relative (ordinal) order from various starting points, and adjacency are all important. These are important in an inflected language in Greek in a different way from their importance in an order-bound language like English. Order is important within sets. Adjacency is important and so is interruption. Recnum2 and gntnum3 are the primary ording ID''s. (Recnum3 also orders punctuation, but gntnum2 can find word-adjacency accross punctuation.) Even if we order all words with gntnum2, we may want to know what is the first word within some set.  We are regularly interested in adjacency within gapped sets. And frequently sets are interrupted. So we need specialized sequence numbers to find adjacency within sets across interruptions. For example the main postpositive conjunction may interrupt a structure or section but we want a sequential view of the members of the interrupted structure,section disregarding the interruption. GNTGC has a very heavy focus on order and architecture of the words in sentences. The architecture focus may be ignored, but it is available if the interest develops.



dense sequential set identifiers
			# reset within falls within	valid for					UK for gnt	conditions
gnt														gntnum,gntnum2,gntnum3,rn
bk			gnt		gnt		gnt					
chap		bk			bk			gnt					
period		bk			bk			gnt					bk-period-wd2	ellisp='' '' , tgntnum=0, word
senp		gnt		gnt		periodcmpl=1
isn			gnt		period		periodcmpl=1				isn-strucrn		periodcmpl=1, word
sect		gnt		isn			periodcmpl=1				sect-sectrn		periodcmpl=1, word
div			sect		sec			periodcmpl=1 word>'' ''

see colnam.colnam=RN
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (43, N'diagram, graph, tree                                                                                                    ', N'GNTGC syntax is essentially a word grammar. It is different from Reed-Kellogg or CS (Constituent Structure), very different from both. And very different from the OTO hybred (with the vertical verbal unit line, but the CS structure for modifiers below/right of the clause line). Even though the nodes and branches of the GNTGC tree look somewhat like CS diagram in shape, they are actually more akin to Richard Hudson''s refusal to do any graph, using mere curved arrows instead, with no labels on the lines or nodes. In essence, the GNTGC tree is merely a set of straight horizontal or diagonal dependency arrows. Like Hudson''s graphics, there are no labels on the GNTGC branches or nodes. This is the very striking distinction of the GNTGC diagram. All labels go down with the words, which are kept in original order in normal reading form (although vertical rather than horizontal, due to the scroling properties of the currrent computers).  It must be ephasized how very different GNTGC diagrams are from either Reed-Kellogg (as Leedy uses) or CS (as Cascadia uses).

To understand the superiority of the GNTGC tree, we start with a review of the defects of the alternatives.

Terrible features of Reed-Kellogg
It is DESTRUCTIVE. It anatomically destroys the original life of the sentence, disecting it to death, rearranging all its little parts, moving the actual words around in different locations and orders and relations, so that you see how it is supposed to work or once worked when it was alive. It is a one-way process, from original to intimlev. It is often nearly impossible to look at a Reed-Kellogg diagram and quickly reconstruct and then see the original living organism in the imagination.  Of course it will be objected that we have the original beside the diagram, so the intimlev is OK.  While this line of reasoning shouds plausible, when one sees the CS diagram immediately connected to the original sentence without pulling it apart, the more learning-oriented teacher and student can see that the CS or GNTGC diagram is actually much more in accord with the natural integrative method of the human mind not to need to rearrange it distructively. The whole is greater than the sum of the parts.  Looking at it differently, the direct connection between the whole sentence and the diagram in the CS or GNTGC system is far superior to the atomized relation between the original sentence and the Reed Kellog diagram. The number of searches and eye movements is much greater with the Reed-Kellogg. The reason that the diagrammer or pedagogue is sometimes unable to see this superiority of the newer diagrams from the student/learner''s perspective is because he starts from the sentence itself and diagrams or imagines himself diagramming. However, the learner starts from both the sentence and the finished diagram. Then his mind is tasked to make the correspondence. Anyone who cannot see that the correspondence between the CS or GNTGC diagram and the sentence is much more intimate and intuitive than the same correspondence between the sentence and the Reed-Kellogg diagram is probably entrenched and being stubborn. It is OK to be staunch defenders of any team. But the reason that the staunch defenders of the Reed-Kellogg teaching method should be ashamed of themselves is that they are thoughtlessly wasting the new learner''s precious time with an inefficient learning tool, just because they or some of their students have already invested in the old tool and they themselves are not wasting their own time.  
Besides the descruction, there are other negative features of the Reed Kellogg. First it is optional artwork, done somewhat differently by every single diagrammer.  And since syntax is actually not even remotely simple in all its full array of language, the more creative sentences degenerate into mere artwork in the hands of various creative diagrammers as they encounter new, one-time constructions. And Reed_Kellogg really lends itself to artwork, making nodes and connections here and there creatively. The diagrammer knew what he meant by these unusual connections, maybe. But what are the chances that the reader does? The number of individual configurations in Leedy''s BibleWorks diagrams is bewildering. But It already lumps many subconstructions in together without differentiation. In short, Reed-Kellog is more artistic and subjective than the modern systems, and more open to ambiguous interpretation.

The terrible features of the CS diagram.
CS graphs are used everywhere by postmoderns now, for the last 20 years or more. The old Greek graphs were all Reed Kellogg. OTO graduated to a compromise. Cascadia has finally bowed to the inevitable juggernaut. It is quite simple to demonstrate irrefutably how inferior and immature CS diagrams are for Greek. But postmoderns are more lemminglike than their 19th century and early 20th century predecesors and they do not care as much about logic because they are besotted with the idea that the later represents progress. They think in fragmented sound bytes and moving images.  Consider the noun and its attributive adjective. The noun imposes its gender on the adjective. The adjective cannot impose its gender on the noun because it does not have any particular gender to impose. It is built to be a conformer to the noun. Those are inescapable morphological features of the Greek language, built into it since Indo-european times, though largely lost in modern English. And semantically, the noun describes the chief thing that represents the main idea of the noun phrase. The attribute is a variant qualification, though it may be restrictive and possibly even more contentful than the noun in some cases. So the noun dominates hierarchically, both morphologically and semantically over the dependent attributive adjective. This hierarchy is inescabable in inflected languages like Greek.  But CS was developed by immature would-be Jacobins who want to pretend equality between head and dependent. This is inherently and ineradicably visible in the structure of the CS join in every diagram. There is no way do erase the defect. If it were erased, the diagram would no longer be a CS diagaram. In the typical CS binary join of the two constituents into one constituent, both constituents have the same degree of slant in their diagonal branches. The diagram CONCEILS which word is the headowrd and which is the dependent. The series of ascending nodes and branches LOOKS hierarchical, but actually conceils the hierarchy. It is like the Sweedish workers who cary their lunch to work in brief cases so they will look the same as their bosses. Any common sense Reed-Kellogg diagrammer knows that you draw the attributive adjective under the noun. But when he tries to use the CS diagram, he sees that he CANNOT do this. Originally, the immature designers of CS diagrams thought that there were no heads. But later CS grammarians found out that they needed them. So they defeloped various partial work-arounds like arrows and labels. But they still kept the equal slant lines because they are conformists and cannot raise reason above the pack instinct. So they are permanently stuck, forever locked into juvinile rebellion against better ideas from before their time.
CS diagrams represent a node grammar, where each node represents a phrase. The hiererchy is essentially just a set hierarchy, typical of mathematical set theory, little boxes in big ones. It was explicitly constructed to deemphasize relational theory, which was considered to be subjective, old-fashioned and inferior by its immature creators.  They thought that if they worked with class terminology like NP and VP they were cleaner and more objective and egalitarian than the classical grammarians.  They were wrong, and the evolution of CS diagrams is the story of backtracking from a poor start.
CS, in spite of its universalistic aspirations and worldwide acceptance, was defeloped by word-order English grammarians, not by inflectional Greek grammarians. The aroma of word order grammar clings to every pore of CS diagrams. Most grammars that use CS diagrams are fixated on English-type word order in a way that regularly does not fit Greek. It was developed for a word-order language in rebellion against classical inflected grammar. GNTGC trees are developed with inflected Greek specifically in mind. The universality of CS diagrams is a myth promoted by its users and creators. For inflected languages, they are inferior and should not be used.

GNTGC diagram.
The first thing to say about GNTGC diagrams is that they do not have the defects of Reed-Kellogg (destruction of the sentence order) or the defects of the CS diagrams (hostility toward the inherent word hierarchy of an inflected language). GNTGC syntax is a relatinal word grammar, not a phrase grammar, although it also derives phrases fully from the primary word-word relations. Theoretically each word in the GNTGC tree could be run up its pole so that it would sit over its subordinates, thus graphically demonstrating its word-word hierarchy, the way Reed-Kellogg does.  The GNTGC tree is actually a relational tree that serves the set concepts of syntax also. It does what the CS grammar aims to do, but starting from a different beginning, the binary hierarchical grammatical relations.  The GNTGC diagram has one horizontal pole (optinal, visual only) over each head, (a word with a dependent). It has one node per head. It is simpler than the CS diagram, with fewer nodes.  The simpler system is better than the more complex one if they both explain the same phenomena. It has one structure for each head. It has one slant line (branch) for each dependency relation. It has one label for each relation, at the bottom with the word. It has no labels on the nodes or branches. That is because the head always represents its structure. So the functional label of the head is the functional label of each structure in its matrix.






', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (45, N'morphological interface (inflectional interface)                                                                        ', N'29Aug20 Parsedinfl.dbf is the inflections (infl.mword) with lexical parsing. The UK for parsedinfl.dbf where cnt>0 is mword+lemma+pars7. The lexical parsing is lemma+lexart+pars7, but the lexart is unnecessary with the inflection. Lexical parsing is the word level between lexeme (lemma+lexart) and inflection (mword). The inflection set of a lexical parsing is the basic building block of parsedinfl.dbf. Each inflection set of a lexical parsing (with up to 7 members) has a standard inflection, lstword, with stdl=S and possibly variants (with stdl<>S).


Feb11

The morphological (inflectional) interface is the series of classification steps between the word occurrance and the lexeme or its simplex, based both on morphological and lexical-semantic properties of the occurrance.  Word occurs at mainly 5 levels, the occurrance, the inflection, the parsed inflection and the lexeme (the dictionary form) and the simplex. (But there are 9 levels of lexemes in the lexeme chain). 

First, the contextual occurrance inflection (like gnt.cword=AF) is standardized (gnt.cword->gnt.stword=APO). Standardization has two parts, contextual standardization and a little removal of morphological irregularities (variants). Contextual standardization involves standarding the crasis and elision of uninflectid words like OUK to OU and EX to EK, eliminating the enclitic (context based) accents and throwback accents and regularizing grave to accute (oxytone) except for TIS. These are very frequent and trivial. A very small number of irregular morphological variant forms are also standardized because they do not fit in the standard trunk-termin derivation mold, possibly due to irregular contraction, e.g. PLEIOUS for PLEIONAS.  

Second, the standardized inflections are grouped with their parsing (pars7) to form standardized parsed inflections (parsedinfl.dbf). Every combination of standardized inflection with the seven parsing parameters (tens,voic,mood,person,number,gender,case) constitutes one standardized parsed inflection. Third, the standardized parsed inflections are grouped into morphological lexemes (mlexeme.dbf) by conjugation and declension. They are differentiated primarily by conjugation, declension and trunk (the GNTGC syntax equivalent of stem). 

Fourth, groups of morphological lexemes are grouped into semantic lexemes (lexeme.dbf).  Below the lexical level, verbs have three additional sublexical groupings: princial parts, augmented principal parts, and participles.  So there are 5 levels of groupings (participles, augmented principal parts, principal parts, morphological lexeme, semantic lexeme). Fifth, four of these levels have simplexes (the form without the prepositional prefix, that is generalized over the trunk rather than the whole compound stem).


gnt (138168 original words, stparsedinfl	(18765)


lexeme (lemma,5458)			ssmpl (ssmpl,4056)
mlexeme (mlemma,5527,1878V)	msmpl (mslemma,4188,985V)
 ppmlexeme (ppmlemma,3597)	 ppsmpl(ppsmpl,2233)
 augtrunk (4531)
 ptcmlexeme (ptcmlemma,1702)	 ptcsmpl(ptcmslemma,1214)
Each is parent of the one below and left (so ptcsublexem is not a parent, and ssmpl is ancestor of all)

file				word-accent			article	class		utf8	col (prg)	inflection name
gnt				word-wprofil-orig				lxclass		wordu (prg)	occurrence inflection
stparsedinfl		stword (iacc)				lxclass		iwordu (prg)	standardized parsed inflection

ptcmlexeme	ptcmlemma-ptcacc			(class=p)	ptcmlemmau	participial lemma
ptcsmpl			ptcmslemma-ptcsacc			(class=p)	ptcmslemmau	participial simplex
ppmlexeme	ppmlemma-ppacc				(lxclass=V)	ppmlemmau	principal part lemma
ppsmpl			ppmslemma-ppsacc			(lxclass=V)	ppmslemmau	principal part simplex

mlexeme		mlemma			lexart	lxclass		mlemmau	morphological lemma
msmpl			mslemma-msacc	msart	sslxclass	mslemmau	morphological simplex
lexeme			lemma				lexart	lxclass		 (prg)	semantic lemma
ssmpl			sslemma-ssacc		ssart	sslxclass	sslemmau	semantic simplex
 



Jan11
Main Tables of the Morphological Interface (and their lemmas)
					lexeme					simplex
Lexical
	semantic		lexeme(lemma)		ssmpl(ssmpl)
	morphological	mlexeme(mlemma)		msmpl(mslemma)

Sublexical			
	participial		ptcmlexeme(declhdwd)	ptcsmpl(dproto)
	principal part		ppphdwd(ppphdwd)		ppproto(ppproto)
					augtrunk(none)
Inflectional
	instanc.
						
(declhdwd and dproto are redundant combinations of the declensional mlexeme and msmpl with participal ptcmlexeme and ptcsmpl.)
	
	
	
	
The 8 Tables of the Morphological Interface (and the 3 lexical connection tables) [written Dec2010 in the utf8 lxprotou project, exploring SQL Server]

A gnt - the occurrence (the starting point but not strictly morphological)
1 instanc - standard parsed inflection
2 mlexeme - morphological lexeme
3 ssmpl - umbrella simplex

4 declhdwd - declensional morphological parts (class=NOoAJp only, intermediate between instanc and mlexeme)
6 augtrunk - conjugational morphological parts (lxclass=V only, intermediate between instanc and ppmlemma)
7 ppmlemma - conjugational morphological parts (lxclass=V onlly, intermediate between augtrunk and mlexeme)

5 dproto	- declensional simplex (class=NOoAJp only, intermediate between declhdwd and ssmpl)
8 ppproto - conjugational simplex by principal parts (lxclass=V, intermediate between ppmlemma and ssmpl)

B lexeme - generally the same as mlexeme, but sometimes one lexeme combines more than one morphological lexeme
C lexemev - the verbal lexeme (a subset of lexeme for lxclass=V, with special lexical properties)
 
 The extensive sytem of class, category and parsing is also part of morphology in GNTGC Grammar too, but are not lebeled as the interface.
 (This area too has been extensively revised from GRAMCORD over the lines of form class and the strict division of syntactical function and lexical class.)
 
 The major components of the morphological interface are
 the trunk (visible) breakdown of the inflection, rather than the root-stem derivation (prefix-trunk-back-termin-suffix)
 the conjugations and declensions
 the simplex system
 the relation between the lexical words and the morphological words
 the standardization of irregular forms (not unusual forms) and contextual forms (like grave and enclitic)
 the natural lemma forms (with article) for  lexemes and  simplexes.
 

The morphological interface is an elegant, sophisticated analysis and classification of all NT words based on their form (still containing mistakes). It has taken many years to develop and is substantially different any other morphological classification system that I have seen (trunk, augtrunk, ppmlemma). It is an interface between the morphological and lexical aspects of lexemes and their inflections, recognizing that, although Greek has a strong inflectional regularity varying from one stem and class, nevertheless one lexical word may combine more than one morphological word stem.  The other reason the set of tables is called the morphological interface is because it interfaces from the occurrance (gnt) to the standard parsed inflection (instanc) to the morphological lexeme (mlexeme) to the simplex (ssmpl).

The heart of the morpholical interface is the mlexeme and its relation to lexeme (the lexical word). Each morphological lexeme belongs to a unique logical (umbrella) lexeme, but there are 24 umbrella lexemes that combine 2 morphological lexemes.
SELECT lemma,lexart,lxprefix,ssmpl,lxsuffix,lxclass,upper,count(*) FROM mlexeme WHERE lemma+lexart in;
	(sele lemma+lexart FROM mlexeme GROUP BY lemma,lexart HAVING count(*)>1)
This dual, slightly out-of-focus picture of the central concept of lexeme is necessary in order to classify both the semantic and morphological sides of the lexeme. Some semantic lexemes (with one lemma) have two different morphological lexemes. And of couse two different semantic lexemes sometimes have the same meaning too, but they have different lemmas and other morphological differences. 


Morphology and syntax are the two divisions of grammar, and morphology is the basis of syntax, not part of it. So, strictly speaking, the standardized trunk-inflectional-simplex system of morphology is a basis for GNTGC syntax, not a part of it.  However, since syntax is extensively based on morphology, it is necessary to regularize the morphology for the purpose of doing syntax constraints.

				UK									FK
0	gnt		occurrence	gntnum								1,2,3,B
1	instanc		parsed standard inflection		iword/stword/iwordu,pars7,ssmpl		2,3,B
2	mlexeme	morphological lexeme		lexart,lxprefix,ssmpl,lxsuffix,upper		3,B
3	ssmpl		umbrella simplex				lexart,ssmpl
B	lexeme		logical lexeme				lexart,lemma
(all 8 tables of the lexical interface contiain ssmpl

What this chart means is that there are four progressive child-partent levels of morphological generalization from the occurrence to the inflection to the lexeme to the simplex. Each child file contains all the foreign keys of its parent (and explicitly on up the chain). And also each of the lower three levels contains the lexical key (B). So this is how the lexical interfaces with the morphological word.  Particularly note that mlexeme is the crux where the morphological and the lexical Y''s off. mlexeme has two parents, the morphological ssmpl, and the lexical lexeme. lexeme does not contain ANY of the three morphological keys. It cannot since it is not strictly morphological.  Therefore there are two hierarchical chains: the morphological gnt-instanc-mlexeme-ssmpl, and the lexical gnt-instanc-mlexeme-lexeme.

The topic of the morphological simplex is conceptually simple (just peal off the prefix, and suffix if there is one) but surprisingly complex in practice.  Why would OUDEMIA and OUDENOS be in one simplex, though having different stems, and ALABASTRON and ALABASTROS be in two simplexes, though having the same stem and being part of the same word? One morphological lexeme or simplex cannot contain two cononical forms, and even all occurrances of the cononical inflection must be the same. (A word like ZELOS has two genders and two declensions, but one meaning and one lemma.) Anyway, for declensional words, the real morphological simplex is dproto. ssmpl is just an umbrella.  Dproto breaks words down by lexart-ssmpl-class-btype-trunk.

First, although each ssmpl (count=4142) has a unique lxclass and general conjugation, morphologically the ssmpl simplex should be subdivided into the 6 principal parts, as if they were different subclasses or different simplexes, because verbs are already a complex umbrella of words with different regular and irregular trunk forms. This makes 5353 principal simplexes. Next, breaking these principal simplexes down by trunk and general declension gives us one good classification of the "real" simplexes (6921). Another way to break down the simplexes is with ppproto and declproto (SELECT ssmpl,dproto,ppproto,count(*) FROM gnt WHERE class>'' '' GROUP BY ssmpl,dproto,ppproto)
SELECT ssmpl,lexart,ppart,trunk,mlxdecl FROM gnt GROUP BY ssmpl,lexart,ppart,trunk,mlxdecl) this makes 5317 simplexes.

The point here is that there are a lot of ways to count or construe the simplex.  In some sense, the (morphological) ssmpl has already been "contaminated" by lexical group considerations (the unique cononical lemma). But this is probably inevitable because any concept of simplex is inherently a broad umbrella of inflections, and the simplex members must each be designated by a single unique label, and the label must be very closely tied to an inflection (actual or theoretical).  There are many possible definitions of the simplex, and the process of unique labeling for the different systems could go on indefinitely (along the lines of declhdwd, ppmlemma, ppproto, dproto, ssmpl--all theoretically full inflecitons with full endings).  The classification system that I have chosen is based on a fairly simple, objective criterion. If the simplex the inflection belonging to the parsing form of the cononical lemma (e.g. nom-sgl or pres-act-indic) has two different forms, it is two different simplexes. Of course this rule will appear unnecessarily draconian to people who work with stem morphology. But it reflects the commitment of GNTGC Syntax to the basis of objective, systematic, programmatic (visual) testing constraints. The general stem system vagues out in the details. It has nowhere near the objectivity of the trunk system of morphemes. (However, I personally admire and value the root-stem derivation system of morphology and have nothing bad at all to say about it per say, however limited it is. I only say that the trunk system is better from the objective testable perspective.)

Uninflected words have only one ssmpl per lexeme. (SELECT lemma,ssmpl FROM mlexeme WHERE lxclass$''PMBITC'' GROUP BY lemma,ssmpl HAVING count(*)>1). The morphological interface has special organizations for declensional and conjugational words, and participles fall into both inflected kinds. Declensional lexemes in mlexemes are broken down primarily by trunk and declension in declhdwd in declhdwd.  These divisions are primarily irregular. In contrast, the conjugational variants are primarily regular. First the six principal parts have different conjugations, delensions and morphological derivations (even different roots in the 7 supplementals) derived from the stem stem from one principal part to another in the same verbal simplex. These are identified in ppmlemma. Next, there are semiregular augmentation variants in the trunk and some irregular variations, and some irregular variations in the congugations. These are identified in the augtrunk. These two intermediate conjugational files represent the two most important intermediate groupings within the conjugational simplex between the inflection and the lexeme.


Declensional interface
declhdwd has a M-M relation with dproto
Naturally a dproto may have various prefixes (many declhdws). But dproto=TIS has declhdwd=TIS and TI/S. 
Also proper name STE/FANOS is different form common noun STEPHANOS, although they have the same declhdwd.

*there are 13 mlexeme with 2 or 3 declhdwd.
SELECT lexart,lxprefix,ssmpl,lxsuffix,upper,MIN(declhdwd),MAX(declhdwd) FROM declhdwd WHERE class$''NOoAJ'' GROUP BY lexart,lxprefix,ssmpl,lxsuffix,upper HAVING count(distinct declhdwd)>1 INTO CURSOR mlexeme_with_2_declhdwd

*there are 11 lexeme with 2 mlexeme
SELECT lexart,lemma,MIN(lexart+lxprefix+ssmpl+lxsuffix+upper),MAX(lexart+lxprefix+ssmpl+lxsuffix+upper) FROM mlexeme WHERE lxclass$''NOoAJ'' GROUP BY lexart,lemma HAVING count(*)>1 INTO CURSOR lexeme_with_2_declensional_mlexeme
*(lexeme may have two lemmas)

Why are there 3 declensinal lexemes (declhdwd, mlexeme, lexeme) and 2 declensional simplexes (dproto, ssmpl)?
declhdwd and dproto are trunk-based (they match trunk) 
	but umbrella columns lemma (in lexeme and mlexeme) and ssmpl (and in mlexeme) do not necessarily match trunk.
	(mlexeme.dbf, without its own column, is merely a m-to-m xref between lemma and ssmpl: uk=lexart,lemma,lxprefix,ssmpl)
	(SELECT lexart,lemma,lxprefix,ssmpl FROM mlexeme GROUP BY lexart,lemma,lxprefix,ssmpl HAVING count(*)>1)

Policy
2 declensional words with the same inflections (including mlxdecl) must have the same declhdwd.
If their upper or accent is different, and their meaning is differnt, they are two different mlexemes


Criteria for splitting off a new mlexeme (criteria that all inflexemes of mlexeme must have in common)
	when the verb is split into class-ppart-ptcdomain
SELECT mlemma,mart,ppart,ptcdomain,class,MIN(subdecl3gp),MAX(subdecl3gp) FROM parsedinfl WHERE termexcep='' '' GROUP BY mlemma,mart,ppart,ptcdomain,class HAVING COUNT(distinct ptrunk+ppmlemma+lxprefix+lxsuffix+cjug+subdecl3g)>1
1 ptrunk (principal part trunk ignoring  the augment)
2 ppmlemma principal part lemma for this mlexeme-ppart
3 lxprefix+lxsuffix
4 conjugation (cjug) per principal part
5 declension (subecl3g) aggregated over the 3 genders, per principal part domain
SELECT mlemma,mart,MIN(prefix+trunk),MAX(prefix+trunk) FROM parsedinfl WHERE lxclass<>''V'' AND EMPTY(trunkexcep) GROUP BY mlemma,mart HAVING COUNT(distinct class+subdecl3g+trunk+lxprefix+lxsuffix)>1
*note that nonverb mlexeme must have common class, subdecl3g, trunk, lxprefix, lxsuffix, but not necessarily gender for nouns

are there 2 lemmas (including accent) in the NT (it cannot be the same lexeme/lemma/ppmlemma?
are there 2 trunks?
are there 2 mlxdecl declensions? 2 decl-subdecl per gend?
are there 2 meanings?
are there 2 inflections per pars7-lemma? (sqlnum=601) (maximize it)
are there 2 initial letter cases (upper/lower)

here are 17 declhdwd-upper with 2 declensions
SELECT declhdwd,upper FROM gnt WHERE declhdwd>'' '' GROUP BY declhdwd,upper HAVING count(distinct mlxdecl)>1 INTO CURSOR temp1
only 1 of them has 2 lexemes (AGWN class=N/p with different declensions)
AGWN is the only one with 2 meanings.
SELECT a.declhdwd,a.upper from temp1 a,gnt b WHERE a.declhdwd=b.declhdwd AND a.upper =b.upper GROUP BY a.declhdwd,a.upper HAVING count(distinct b.lemma)>1

MWuSJS 	has 1 occurrance lemma, 1 lemma/meaning, 2 declensions, 2 dproto, 1 trunk, 1 declhdwd
MANASSJS	has 1 occurrance lemma, 1 lemma/meaning, 2 declensions, 2 dproto, 2 trunk, 2 declhdwd
EI~S		has 1 occurrance lemma, 1 lemma/meaning, 1 declensions, 3 dproto, 3 trunk, 3 declhdwd
TREIS		has 1 occurrance lemma, 1 lemma/meaning, 2 declensions, 2 dproto, 1 trunk, 1 declhdwd



************************************* Old prior to Jan11

The 8 Tables of the Morphological Interface (and the 3 lexical connection tables) [written Dec2010 in the utf8 lxprotou project, exploring SQL Server]

A gnt - the occurrence (the starting point but not strictly morphological)
1 instanc - standard parsed inflection
2 mlexeme - morphological lexeme
3 ssmpl - umbrella simplex

4 declhdwd - declensional morphological parts (class=NOoAJp only, intermediate between instanc and mlexeme)
6 augtrunk - conjugational morphological parts (lxclass=V only, intermediate between instanc and ppmlemma)
7 ppmlemma - conjugational morphological parts (lxclass=V onlly, intermediate between augtrunk and mlexeme)

5 dproto	- declensional simplex (class=NOoAJp only, intermediate between declhdwd and ssmpl)
8 ppproto - conjugational simplex by principal parts (lxclass=V, intermediate between ppmlemma and ssmpl)

B lexeme - generally the same as mlexeme, but sometimes one lexeme combines more than one morphological lexeme
C lexemev - the verbal lexeme (a subset of lexeme for lxclass=V, with special lexical properties)
 
 The extensive sytem of class, category and parsing is also part of morphology in GNTGC Grammar too, but are not lebeled as the interface.
 (This area too has been extensively revised from GRAMCORD over the lines of form class and the strict division of syntactical function and lexical class.)
 
 The major components of the morphological interface are
 the trunk (visible) breakdown of the inflection, rather than the root-stem derivation (prefix-trunk-back-termin-suffix)
 the conjugations and declensions
 the simplex system
 the relation between the lexical words and the morphological words
 the standardization of irregular forms (not unusual forms) and contextual forms (like grave and enclitic)
 the natural lemma forms (with article) for  lexemes and  simplexes.
 

The morphological interface is an elegant, sophisticated analysis and classification of all NT words based on their form (still containing mistakes). It has taken many years to develop and is substantially different any other morphological classification system that I have seen (trunk, augtrunk, ppmlemma). It is an interface between the morphological and lexical aspects of lexemes and their inflections, recognizing that, although Greek has a strong inflectional regularity varying from one stem and class, nevertheless one lexical word may combine more than one morphological word stem.  The other reason the set of tables is called the morphological interface is because it interfaces from the occurrance (gnt) to the standard parsed inflection (instanc) to the morphological lexeme (mlexeme) to the simplex (ssmpl).

The heart of the morpholical interface is the mlexeme and its relation to lexeme (the lexical word). Each morphological lexeme belongs to a unique logical (umbrella) lexeme, but there are 24 umbrella lexemes that combine 2 morphological lexemes.
SELECT lemma,lexart,lxprefix,ssmpl,lxsuffix,lxclass,upper,count(*) FROM mlexeme WHERE lemma+lexart in;
	(sele lemma+lexart FROM mlexeme GROUP BY lemma,lexart HAVING count(*)>1)
This dual, slightly out-of-focus picture of the central concept of lexeme is necessary in order to classify both the semantic and morphological sides of the lexeme. Some semantic lexemes (with one lemma) have two different morphological lexemes. And of couse two different semantic lexemes sometimes have the same meaning too, but they have different lemmas and other morphological differences. 


Morphology and syntax are the two divisions of grammar, and morphology is the basis of syntax, not part of it. So, strictly speaking, the standardized trunk-inflectional-simplex system of morphology is a basis for GNTGC syntax, not a part of it.  However, since syntax is extensively based on morphology, it is necessary to regularize the morphology for the purpose of doing syntax constraints.

				UK									FK
0	gnt		occurrence	gntnum								1,2,3,B
1	instanc		parsed standard inflection		iword/stword/iwordu,pars7,ssmpl		2,3,B
2	mlexeme	morphological lexeme		lexart,lxprefix,ssmpl,lxsuffix,upper		3,B
3	ssmpl		umbrella simplex				lexart,ssmpl
B	lexeme		logical lexeme				lexart,lemma
(all 8 tables of the lexical interface contiain ssmpl

What this chart means is that there are four progressive child-partent levels of morphological generalization from the occurrence to the inflection to the lexeme to the simplex. Each child file contains all the foreign keys of its parent (and explicitly on up the chain). And also each of the lower three levels contains the lexical key (B). So this is how the lexical interfaces with the morphological word.  Particularly note that mlexeme is the crux where the morphological and the lexical Y''s off. mlexeme has two parents, the morphological ssmpl, and the lexical lexeme. lexeme does not contain ANY of the three morphological keys. It cannot since it is not strictly morphological.  Therefore there are two hierarchical chains: the morphological gnt-instanc-mlexeme-ssmpl, and the lexical gnt-instanc-mlexeme-lexeme.

The topic of the morphological simplex is conceptually simple (just peal off the prefix, and suffix if there is one) but surprisingly complex in practice.  Why would OUDEMIA and OUDENOS be in one simplex, though having different stems, and ALABASTRON and ALABASTROS be in two simplexes, though having the same stem and being part of the same word? One morphological lexeme or simplex cannot contain two cononical forms, and even all occurrances of the cononical inflection must be the same. (A word like ZELOS has two genders and two declensions, but one meaning and one lemma.) Anyway, for declensional words, the real morphological simplex is dproto. ssmpl is just an umbrella.  Dproto breaks words down by lexart-ssmpl-class-btype-trunk.

First, although each ssmpl (count=4142) has a unique lxclass and general conjugation, morphologically the ssmpl simplex should be subdivided into the 6 principal parts, as if they were different subclasses or different simplexes, because verbs are already a complex umbrella of words with different regular and irregular trunk forms. This makes 5353 principal simplexes. Next, breaking these principal simplexes down by trunk and general declension gives us one good classification of the "real" simplexes (6921). Another way to break down the simplexes is with ppproto and declproto (SELECT ssmpl,dproto,ppproto,count(*) FROM gnt WHERE class>'' '' GROUP BY ssmpl,dproto,ppproto)
SELECT ssmpl,lexart,ppart,trunk,mlxdecl FROM gnt GROUP BY ssmpl,lexart,ppart,trunk,mlxdecl) this makes 5317 simplexes.

The point here is that there are a lot of ways to count or construe the simplex.  In some sense, the (morphological) ssmpl has already been "contaminated" by lexical group considerations (the unique cononical lemma). But this is probably inevitable because any concept of simplex is inherently a broad umbrella of inflections, and the simplex members must each be designated by a single unique label, and the label must be very closely tied to an inflection (actual or theoretical).  There are many possible definitions of the simplex, and the process of unique labeling for the different systems could go on indefinitely (along the lines of declhdwd, ppmlemma, ppproto, dproto, ssmpl--all theoretically full inflecitons with full endings).  The classification system that I have chosen is based on a fairly simple, objective criterion. If the simplex the inflection belonging to the parsing form of the cononical lemma (e.g. nom-sgl or pres-act-indic) has two different forms, it is two different simplexes. Of course this rule will appear unnecessarily draconian to people who work with stem morphology. But it reflects the commitment of GNTGC Syntax to the basis of objective, systematic, programmatic (visual) testing constraints. The general stem system vagues out in the details. It has nowhere near the objectivity of the trunk system of morphemes. (However, I personally admire and value the root-stem derivation system of morphology and have nothing bad at all to say about it per say, however limited it is. I only say that the trunk system is better from the objective testable perspective.)

Uninflected words have only one ssmpl per lexeme. (SELECT lemma,ssmpl FROM mlexeme WHERE lxclass$''PMBITC'' GROUP BY lemma,ssmpl HAVING count(*)>1). The morphological interface has special organizations for declensional and conjugational words, and participles fall into both inflected kinds. Declensional lexemes in mlexemes are broken down primarily by trunk and declension in declhdwd in declhdwd.  These divisions are primarily irregular. In contrast, the conjugational variants are primarily regular. First the six principal parts have different conjugations, delensions and morphological derivations (even different roots in the 7 supplementals) derived from the stem stem from one principal part to another in the same verbal simplex. These are identified in ppmlemma. Next, there are semiregular augmentation variants in the trunk and some irregular variations, and some irregular variations in the congugations. These are identified in the augtrunk. These two intermediate conjugational files represent the two most important intermediate groupings within the conjugational simplex between the inflection and the lexeme.


Declensional interface
declhdwd has a M-M relation with dproto
Naturally a dproto may have various prefixes (many declhdws). But dproto=TIS has declhdwd=TIS and TI/S. 
Also proper name STE/FANOS is different form common noun STEPHANOS, although they have the same declhdwd.

*there are 13 mlexeme with 2 or 3 declhdwd.
SELECT lexart,lxprefix,ssmpl,lxsuffix,upper,MIN(declhdwd),MAX(declhdwd) FROM declhdwd WHERE class$''NOoAJ'' GROUP BY lexart,lxprefix,ssmpl,lxsuffix,upper HAVING count(distinct declhdwd)>1 INTO CURSOR mlexeme_with_2_declhdwd

*there are 11 lexeme with 2 mlexeme
SELECT lexart,lemma,MIN(lexart+lxprefix+ssmpl+lxsuffix+upper),MAX(lexart+lxprefix+ssmpl+lxsuffix+upper) FROM mlexeme WHERE lxclass$''NOoAJ'' GROUP BY lexart,lemma HAVING count(*)>1 INTO CURSOR lexeme_with_2_declensional_mlexeme
*(lexeme may have two lemmas)

Why are there 3 declensinal lexemes (declhdwd, mlexeme, lexeme) and 2 declensional simplexes (dproto, ssmpl)?
declhdwd and dproto are trunk-based (they match trunk) 
	but umbrella columns lemma (in lexeme and mlexeme) and ssmpl (and in mlexeme) do not necessarily match trunk.
	(mlexeme.dbf, without its own column, is merely a m-to-m xref between lemma and ssmpl: uk=lexart,lemma,lxprefix,ssmpl)
	(SELECT lexart,lemma,lxprefix,ssmpl FROM mlexeme GROUP BY lexart,lemma,lxprefix,ssmpl HAVING count(*)>1)

Policy
2 declensional words with the same inflections (including mlxdecl) must have the same declhdwd.
If their upper or accent is different, and their meaning is differnt, they are two different mlexemes


criteria
are there 2 lemmas (including accent) in the NT (it cannot be the same lexeme/lemma/ppmlemma?
are there 2 trunks?
are there 2 mlxdecl declensions? 2 decl-subdecl per gend?
are there 2 meanings?
are there 2 inflections per pars7-lemma? (sqlnum=601) (maximize it)
are there 2 initial letter cases (upper/lower)

here are 17 declhdwd-upper with 2 declensions
SELECT declhdwd,upper FROM gnt WHERE declhdwd>'' '' GROUP BY declhdwd,upper HAVING count(distinct mlxdecl)>1 INTO CURSOR temp1
only 1 of them has 2 lexemes (AGWN class=N/p with different declensions)
AGWN is the only one with 2 meanings.
SELECT a.declhdwd,a.upper from temp1 a,gnt b WHERE a.declhdwd=b.declhdwd AND a.upper =b.upper GROUP BY a.declhdwd,a.upper HAVING count(distinct b.lemma)>1

MWuSJS 	has 1 occurrance lemma, 1 lemma/meaning, 2 declensions, 2 dproto, 1 trunk, 1 declhdwd
MANASSJS	has 1 occurrance lemma, 1 lemma/meaning, 2 declensions, 2 dproto, 2 trunk, 2 declhdwd
EI~S		has 1 occurrance lemma, 1 lemma/meaning, 1 declensions, 3 dproto, 3 trunk, 3 declhdwd
TREIS		has 1 occurrance lemma, 1 lemma/meaning, 2 declensions, 2 dproto, 1 trunk, 1 declhdwd

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (46, N'form class                                                                                                              ', N'When distinguishing syntax from morphology in wading through the terms of the explanations, it is helpful to remember that syntactical function is particularly a property of the occurance while morphological class is particularly a property of the lexeme, or sublexeme in the case of participles and infinitives, although function is indirectly a property of the lexeme, and class is also a property of the occurrance.

GNTGC, like Bauer, uses form class, although Bauer''s use is only implicit. Gramcord uses a mixture occurrance class and lexical class.
Form class is a modern system of class that bases the class of the lexeme on its form (morphology), not its typical function, although the form class itself is based on the typical function of all the words of that form.  Although this sounds circular at first, it is not. For example, MOUSIKOS, meaning musician in the NT, has the form of a generic nomen or adjective (musical) because the ending IKOS is generally an adjectival ending, i.e. most words ending in IKOS are ajectival as the English ending IC indicates.  Bauer indicates that MUSIKOS is an adjective in class (although he does not use the class term) by his entry MUSIKOS, J, ON with no article. He also indicates its function in the NT as substantival by the word subst.  In contrast, Gramcord omits the information that it is an adjective and calls the class a noun, which Bauer would not do, because in the general literature, MUSIKOS means musical, not always musician specifically.  But Gramcord follows two classification principles. If the adjective is always substantival in the NT, it is classified as a noun, even though its form class is adjective, as given by Bauer implicitly. Second, it breaks some lexemes like KAI into two classes depending on the occurrence function in the context, so that class is not lexical for Gramcord for a number of lexemes. This is common practice in the lexicons of English. What this means in practice is that the lexeme in the Gramcord system (as indicated by the lemma) has different classes depending on the occurrence. Gramcord class is not an invariant property of the lexeme, as it is in form class. It varies with the function of the occurrance. Another way of viewing this variable class is that the lexeme KAI is subdivided into two sublexemes, the conjunctive KAI and the adverbial KAI, as would be done in English with the lexemes AND and ALSO.

For Trask, the word class in grammar has become meaningless because it has so many definitions, as we see in the difference between Bauer and Gramcord, and he claims that modern grammar has virtually abandoned the bare term class. He advocates the use of form class, which is more objective, basing the class of the word on its form and distinguishing the function of the word in context. GNTGC is based on this distintion between form class and function, as opposed to the Gramcord system that tries to fit occurance function into class to some extent, because it does not have two attributes to differentiate form and function because it is primarily a system of morphological tags and only secondarily a system of syntactical functions. Trask also recommends the term category over class. For GNTGC syntax, category is a generalization of class.

An example of form class is the word SPORIMOS. In general, the IMOS ending is adjectival and two-terminal (222 OS,ON and not 212 OS, J, ON). Therefore Bauer lists the entery as SPORIMOS, ON with the label subst, but Gramcord has class=N because it is always substantival in the NT. GNTGC syntax changes the form class back to J but attributes JSUBST=S to indicate that the lexeme SPORIMOS, although having the form class of adjective, always has a substantival function (it is always used as a noun in the NT).

A note about terminology in GNTGC Syntax.
GNTGC Syntax uses 3 hierarchical levels of class: category (cat), functional class (lxclass), morphological class (class), which represent fixed morphological classification, as opposed to (contextual) functional classification (func).
Category is a function-based generalization of functional classes. Each functional class has only one category. Several functional classes are grouped together into one category. For examples adverbs, particles and interjections are in the adverbial category. Category is also lexical, since each lexeme has one and only one category.
lxclass is a functional and lexical form class for a lexeme. What this means is that a lexeme (one entry in lexeme.dbf) indicated by the lemma (column name=lemma) always has this same class in every occurrence, regardless of the function of that occurrance, and that the (form) class (lxclass) is based on the typical function of the class, and usually but not necessarily on the typical function of the lexeme, but certainly not necessarily on the function of any particular occurance.
CLASS is functional and morphological, but not lexical. It is not lexical since participle is a (morphological) class based on its form and parsing values (it is both conjugational and declensional), but there is no lexeme (lexicon entry) for participles because their functional class is verb. Lexicographers sensibly refuse to break the entries down to the participial level. If there are irregular participles, they are listed under the verb entry, unless perhaps the participle has come to be regarded as a noun (like ARCWN). It is impossible for any class to be fully lexical and fully morphological. Morphological class is based on a full breakdown of the 7 parsing perameters (tens,voic,mood,pers,numb,gend,case). A morphological class must not mix declensional lexemes with non-declensional lexemes (e.g. participles with infinitives), but a lexical class must mix the two into verbs for lexical reasons. Sensible, these class systems are driven by the lexeme in the lexicon (lexeme.dbf). So in GNTGC system, category, lexical class, functional class, morphological class is partially functional, but not fully functional (per occurrance), even though the functional aspect of lxclass is specially emphasized. Likewise, functional class (lxclass) is morphological, but not fully morphological, as class is, even though the morphological aspect of class is emphasized more than the morphological aspect of functional class.

A possible exception to the form class principle was made by the Greeks themselves with the three third declension feminine lexemes EBRAiS-EBRAiDOS, MOICALIS-MOICALIDOS, ELLJNIS-ELLJNIDOS, which they clearly use as first position feminine adjectives, in addition to their use as substantivals.


', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (47, N'conjugation policy                                                                                                      ', N'Conjugation of the verb.
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.
*******rewritten 19Oct12
Verbs are by far the most complex lexical class (lxclass) in Greek morphologically and the most interesting syntactically. They are the only one that has more than one morphological class (finite verb, infinitive, participal, class=f,n,p), each with a separate set of the seven parsing factors (pars7). Verbs have far more parsing factors and inflections than other classes. Verb lexemes are also the only one that is broken into 6 subsets, principal parts (ppart) with a different primary unaugmented trunk (ptrunk) per ppart and even secondary ptrunks in ppart=2,3,4,5,6. They also may have different principal conjugations (cjug) for different ppart, and even secondary cjug (secjug) for ppart=2,3,4.  Their ppart cjug may be combined into different sets to form their lexical conjugation (mscjug).They participate heavily in standard-nonstandard inflections and in prepositional prefixes and simplexes. About half of all lexical heads in head-dependent pairs are verbs. Verbs are syntactically the most complex lexical class, providing the richest set of syntactical licensing and component specification. To handle the complex morphology of verbs, 5 special inflectional tables (plus a number of other conjugational tables) are provided for organizing participles, principal parts and augmentation (ptcsublexem, ppmlexeme, augtrunk, ptcsmpl, ppsmpl). Theoretically, participles are the most complex class since they are the only class in Greek that is both conjugational and declensional. Mercifully, participles are the most regular (without special exceptions and variations) of all the declensional classes and more regular than finite verbs. Conjugation is usally based on principal part stems and sets of parsed endings that join or blend together sometimes involving euphonic modifications of the stem. GNTGC uses a different system that is more visible and testable, the trunk-back-termin system of the simplex. Verb endings are divided into back and termin. Back is small compared to termin and has its own separate system of classification with backtype and backdomain and backexception. Conjugation is for integrated back and termin, although they are kept separate because some of the termin are declensional and those declensions spill over into other classes.
Basically the test for each cjug is one standard ending (back-termin) and participial subdecl-lxdecl per pars7. The set of all inflections with the ending belongs to a conjugation. Many verbs may belong to the same conjugation, and some verbs may have inflections from several conjugations, even in the same ppart, especially the third.


SELECT ppart,count(distinct pars7) FROM parsedinfl GROUP BY ppart
Parsing has 7 factors. Verbs have 6 principal parts.


How many distinct parsing values are there per principal part?
ppart distinct pars7
1		148
2		18
3		76
4		35
5		52
6		48 
tot		376 actual parsing values (and many more potential ones) (but the most distinct parsing values any one simplex has is 105)

Rule 1	1 back-termin per cjug-pars7 for standard verb inflections
		Ending=back+termin. Each verb occurrence has one cjug, (see fcolnam.dbf for filnam=PARSEDINFL),
	     	and each cjug has one standard regular back-termin per pars7 value (standard regular means stdm$''Ss'' and termexcep=blank) [sqlnum=568]
		sele cjug,pars7,MIN(lemml+back+termin),MAX(lemml+back+termin) from parsedinfl where empty(termexcep) and lxclass=''V'' and stdm$''Ss'' group by cjug,pars7 having count(distinct back+termin)>1 into cursor temp1
		Rule 1.1 More specifically for participles there is 1 back-termin per standard cjug-ptcdomain-numb-gend-case. [sqlnum=855]
		SELECT cjug,ptcdomain,numb,gend,case,numb,MIN(termin),MAX(termin) FROM parsedinfl WHERE class=''p'' AND stdm$''Ss'' GROUP BY cjug,ptcdomain,gend,numb,case HAVING count(distinct termin)>1

Rule 2	1 back-subdecl-mlxdecl-btype per cjug-pars7  for all verb inflections
		(i.e. for verbs there are no backexcep or variant btype/subdecl/mlxdecl per cjug-pars7, even among second cjug or inflections with termexcep)
		sele cjug,pars7,MIN(lemml+back+termin+btype),MAX(lemml+back) from parsedinfl where lxclass=''V'' group by cjug,pars7 having count(distinct back+subdecl+mlxdecl+btype)>1 into cursor temp1


Rule 3 	1 principal cjug per mslexeme-ppart
		Each mlexeme has one principal conjugation (cjug) per ppart [sqlnum=577] [principal means secjug=blank)
		sele mslemma,ppart,MIN(cjug),MAX(cjug) from parsedinfl where lxclass=''V'' AND EMPTY(secjug) group by mslemma,ppart having count(distinct cjug)>1 into cursor temp1
		(secjug also have cjug, which also follow rule 1. about 1.5% of the verbs are secondary)
Rule 4	1 cjug per mlexeme in ppart1 (no secjug, i.e. all inflections are principle for ppart 1,5,6). And only 1 ptrunk per mlexeme in ppart1.
		SELECT mlemma,mart FROM parsedinfl WHERE ppart=''1'' AND mlemma>'' ''GROUP BY mlemma,mart HAVING count(distinct cjug)>1
		SELECT mlemma,mart FROM parsedinfl WHERE ppart=''1'' AND mlemma>'' ''GROUP BY mlemma,mart HAVING count(distinct cjug+ptrunk)>1
		Also no secjug in ppart=5,6
		SELECT ppart,count(DISTINCT mlemma+mart) FROM parsedinfl WHERE secjug>'' '' GROUP BY ppart

Def 5	The 3-byte lexical conjugation (mscjug) of any mslexeme =cjug+cjug+cjug for the first 3 ppart. This is extended to the 6-byte mscjug6. [sqlnum=618]
		As a consequence, mscjug has 1 back-termin per pars7
		SELECT mscjug,pars7 FROM mscjug_termin WHERE stdm$''Ss'' GROUP BY mscjug,pars7 HAVING count(*)>1
		However there are two technical cases of a termexcep
		SELECT mscjug,pars7,MAX(termexcep),MAX(trunkexcep) FROM parsedinfl WHERE stdm$''Ss'' AND mscjug>'' '' AND secjug='' '' GROUP BY mscjug,pars7 HAVING count(distinct back+termin)>1
		(111,APM2S, J-QI; RPN, QAi- SQAI-, where termexcep=A/blank)
		
		
Terminology
		Back+termin = ending. There are no backexcep with verbs.
		Standard termin (termexcep='' '') has one termin per cjug per pars7.
		Principal cjug (secjug='' '') is the best cjug per ppart of the mlexeme (cjug is always principal for ppart=1,  with no termexcep ).
		Primary ptrunk (secptrunk='' '') refers to the most frequent ptrunk of the ppart of the mlexeme. (ptrunk for ppart=1 is always prinicipal, with no trunkexcep)
		Standard inflection (stdm$''Ss) refers to the one best representative of the mlexeme per pars7.
		(standard inflection is always principal and primary for ppart=1).
		(If a lexeme has two ptrunk or two cjug in ppart=1, then two mlexemes must be formed.)
		(Standard inflection must have standard termin. It may not have termexcep=T or trunkexcep=T in any ppart.)
		(however there are a small set of standard inflections that have technical trunkexcep=A and termexcep=A)
		For ppart 1,5,6, all standard are principal, but for ppart 2,3,4 some standard are secondary.
		For ppart 1 all primary ptrunk are except a very few non-occurring lemmas with trunkexcep=A.
		SELECT ppart,count(DISTINCT mlemma+mart) FROM parsedinfl WHERE secjug>'' '' GROUP BY ppart
		Stnadard is always regular (stdm$SsR2r). Regular is broader than standard but not unique per pars7 within the mlexeme.
		Regular does not allow termexcep=T or trunkexcep=T, but allows secjug and secptrunk.
		All serious termexcep (=T) are irregularities (stdm=I, not predictable from context) if they are not contextual varients (stdm=C).
		An attempt is made to minimize irregularities and regularize nonstandard inflections (other than contextual variants or irregularities)
			by inventing new mlexeme or new cjug	 or new secjug or new ptrunk.
		(Other irregularities besides termexcep occur infrequently.)
		(Augexcep and prefexcep are considered minor and may occur in standard, regular, contextual or irregular inflections.)
		(Casexcep, although appearing to be morphological, are not. 
		They are syntactical exceptions where the morphological case of the inflection does not match its function case. 
		The inflection may well be standard with no morphological exceptions of any kind.)


1	termin	cjug		mscjug		secjug			ppart, ptcdomain	VP
2	termin							termexcep					V
2	termin	subdecl	mlxdecl/mslxdecl		termexcep					DP
3	trunk							trunkexcep					DVP
4	ptrunk						secptrunk						VP
5	back	btype					backexcep	backdomain		D
6	aug1						secaug							V
7									augexcep	aug				V
8	prefix	preftyp					prefexcep					DV



inflection
part			exception		classifications		verb seconds
prefix		prefexcep		preftype				
trunk.aug1	augexcep							secaug
trunk.ptrunk	ptrunkexcep							secptrunk
back		backexcep		backtype
termin		termexcep		cjug			mscjug	secjug
							subdecl		mlxdecl
							
New testament word occurrences are grouped into standard inflections (mword where stdm=S) that each have a morphological lexeme (mlexeme) and a parsing value (pars7)
Inflections are divided into four main parts in GNTGC. Rarely pronouns also have a fifth part, postcomp. Trunk is sibdivided into two parts, ptrunk and aug1. Each of the five parts and subparts, except postcomp, may have exceptions in some occurrences of the mlexeme. 


4 regular parts to the inflection (prefix, trunk, back, termin) (postcomp is only used twice for pronouns)
5 exceptions (prefexcep,trunkexcep, augexcep, backexcep, termexcep) (augexcep is under trunk)
4 termin classifications (cjug, mscjug, subdecl, mlxdecl, although mscjug is only for secjug='' '')
3 verb seconds (secjug, secptrunk, secaug)
2 other classifications btype, preftype)
4 verb domains of pars7	(ppart,ptcdomain,backdomain,aug)
													scope
1	termin	cjug	*	mscjug*		VP				1 or more cjug per verbal mlexeme-ppart but one principal. mscjug=the set of principal
2	termin			secjug		VP				1 or more per mlexeme-ppart
3	termin	termexcep			VDP
4	termin	subdecl*mlxdecl*		DP
5	trunk	trunkexcep			DVP
6	ptrunk			secptrunk	VP
7	back	btype*				DP (class=JNop) (depends on cjug for class=p. 1btype per mlexeme for class=NJo.
8	back	backexcep			D				(although interesting, backexcep has no affect on standard/cjug/subdecl or trunk)
9	trunk	augexcep			V
10	trunk			secaug		V
11	prefix	preftyp*				DVP 			(although interesting, preftyp has no affect on standard/cjug/subdecl or trunk)
12	prefix	prefexcep			DV				(although interesting, except has no affect on standard/cjug/subdecl or trunk)

Table of how exceptions and seconds impact standard/nonstandard
		8 D			12 DV		9 V			3 VDP		5 VDP		10 V	6 VP		2 VP
stdm1	backexcep	prefexcep	augexcep	termexcep	trunkexcep	secaug	secptrunk	secjug
S		B			P			2			=A			=A			29		23			2
N		B			P			2			=TR		=T			29		23			2
Conclusion: only termexcep/trunkexcep affect standard/nonstandard.



V conjugational only
P participles		
D declensional only	no seconds


		
************************* material below was written before  30Oct12 and is not integrated with the summary above

Each morpological lexeme (mlexeme.dbf) has at most one first principal part lemma (ppmlemma for ppart=''1'')
	(and therefore only one trunk/ptrunk and one conjugation in the first principal part).
[SELECT mlemma,lexart,mslxdecl FROM gnt WHERE ppart=''1'' AND aug='' '' OR lxclass<>''V'' GROUP BY mlemma,lexart,mslxdecl HAVING count(distinct ppmlemma+cjug+trunk+ptrunk+mscjug)>1. 
[However 1/3 of verbal mlemma have no ppart=1.]

Within a principal part of a mlexeme (mlemma-ppart), there is a 1-1 correspondence between principal part lemma (declhdwd) and ptrunk-cjug
SELECT mlemma,lexart,ppart,ptrunk,cjug FROM gnt WHERE lxclass=''V'' GROUP BY mlemma,lexart,ppart,ptrunk,cjug HAVING count(distinct ppmlemma)>1
SELECT mlemma,lexart,ppart,ppmlemma FROM gnt WHERE lxclass=''V'' GROUP BY mlemma,lexart,ppart,ppmlemma HAVING count(distinct ptrunk+cjug)>1
Principal parts 2-6 always have a unique primary ptrunk and primary conjugation, but may have secondary ones (secptrunk, secjug).

The primary determinant of the semantic lexeme (lexeme.lemma) is semantic.The morphological determinant is secondary. Each morphological lexeme has only one semantic lexeme and each lexeme has only one simplex, so if the semantic lexeme is split, so must the morphological lexeme. Normally voice does not separate lexemes, but if they have different meanings (e.g. DEW, DEOMAI) both lexemes and both simplexes may be split by voice (as Trenchard does), although possibly inconsistently APTW with two meanings determined by voice has a combined lexeme/simplex. Often a middle/passive lexeme is joined with an active lexeme under the same active simplex. So mlemma/mslemma DEW and DEOMAI could be joined in one simplex ssmpl, but only if semantic simplex DEOMAI is subsumed under DEW, which violates the semantic meaning split.  It is not required for the joining to be carried out to the nth degree



The ppmlemma-ppart is divided into the augmented inflections (indicative inperfect, aorist, pluperfect: aug=a) and the non-augmented forms (aug=blank). The ptrunk always matches the nonaugmented forms (ptrunk=trunk) if they occur (except for a very few ppart=5 forms). There is always a unique primary augmented trunk, but there may also be secondary augmented trunks (secaug).  Unlike ptrunk and conjugation, secondary augmentation does not produce additional ppmlemma for the mlemma-ppart. (these variants are kept in augtrunk.dbf, per augmentation and trunk).

The mlemma-ppart-ppmlemma has a unique trunk for aug='' '' (the unaugmented part) 
	and trunk=ptrunk (sqlnum=584), which must be visible in the inflection.
sele mlemma,lexart,ppart,ppmlemma,MIN(trunk),MAX(trunk) from gnt where lxclass=''V'' and aug='' '' group by mlemma,lexart,ppart,ppmlemma having count(distinct trunk)>1 into cursor temp1
(except for a very small number of consonent-characteristic stems in the fifth principal part)

The principal part lemma (ppmlemma) generally matches prefix+trunk for aug='' '' and secptrunk='' ''. 
But for aorist, (ppart=3,6) it matches prefix+trunk for aug=a and secptrunk='' ''
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (48, N'enclitic or nonenclitic accent of ESTIN                                                                                 ', N'ESTIN is the single most complex, challenging, intriguing and baffling accent word (occurrence, not lexeme) in the NT. It is the only inflection with four different acdents (nonenclitic paroxytone, and enclitic unaccented or with the grave or accute oxytone following the previous paroxytone). It is one of only ten inflections that may be either enclitic or nonenclitic. (ESTIN may also lack the movable nu.)

The accents on ESTIN result from editorial policy not consistenly from original Greek MSS. To repeat, students who learn the ESTIN accent are not necessarily learning original Greek or NT exegesis. They are learning the variable and possibly inconsistent editor policies of various Greek text editors. So constraints enforcing the enclitic/nonenclitic form of ESTIN are actually merely attempts to second-guess the editorial policy of a particular editor. Editors have three sets of criteria that I have found. It appears that the Byzantine text editors (Majority text, Greek Orthodox, TR, Robinson''s Byzantine Majority) have consistent syntactical editorial policies, that are not all the same. Unfortunately, it appears that the NU, the most popular text, Nestle-Aland-UBS, contains criteria that are not entirely objective syntactical (occasionally they are subjective, semantic, voice stress-related). And this NU text is the text basis of the GNTGC Syntax. It would have been nice if NU or other editors had published their editorial policies with respect to nonenclitic ESTIN so we could see how well they did, because they are the ones who actually made the decisions on some basis, but apparently they did not publish them. Therefore, syntax accent grammar sections like the book written by D.A. Carson are reduced to guessing at what the editor''s policies must have been (usually finally depending on the EXISTS meaning for ESTIN). However I can assure readers that no set of editorial policies depends solely on the semantics of ESTIN as EXISTS. The devil is in the details.


So constraints aiming at general rules on the most interesting accentuation of ESTIN are not really syntax studies of the actual Greek like other constraints, but rather second guessing of editorial policies of editors, who may not be entirely consistent, for which the GNTGC Syntax has no responsibilty.  For this reason, the GNTGC Syntax general rules expressing the NU editorial policy with respect to nonenclitic ESTIN have a very small number of exceptions where NU did not follow an objectively consistent syntactically determined editorial policy. The GNTGC Syntax rules were formulated in such a way as to generate the smallest number of exceptions.

Two particular instances of apparent NU editorial independence from determination by objective syntactical conditions are adverbial KAI ESTIN and OU GAR ESTIN. OU GAR ESTIN occurs 4 times in Romans (GAR ESTIN also occurs elsewhere). They are always enclitic in the NU NT except in RM13: 1, where it is nonenclitic. No consistent significant semantic differences can be detected between these (of course there are always some syntacticaldiffereces between every two places in the NT if you search very far). In fact, the two enclitics without predicates appear to have more of a claim to the EXIST meaning than RM13:1. Dan Wallace recently put up a web page showing that Tragellis introduced the nonenclitic ESTIN in RM13:1. In was in WH and NU ever since. This inconsistency is not in any of the Byzantine texts. However, The Greek Orthodox text has all the OU GAR ESTIN enclitic (as do TR, Robinson, Majority Text). However, the 2002 Greek Orthodox approved text (Athens) packated with the modern Greek and approved by the Patriarch has OU GAR ESTIN consistently nonenclitic (vacillating).  From my perspective, simple consistent editorial rules (as followed by most Byzantine text editors) are superior to subjective ones (like where the reader should raise his voice). The EXIST criterion is partly obvious but objectively horrible because some of the enclitic ESTIN may also mean EXIST while some of the nonenclitic ESTIN do not mean EXISTS. Such "rules" are a headache trial for learners that grammarians should not inflict on them. KAI ESTIN is usually nonenclitic. It is always enclitic when KAI is conjunctive. However in RM 8:34 NU has non-enclitic ESTIN following adverbial KAI. (The Byzantine text editors like TR use the nonenclitic ESTIN even after adverbial KAI.) But in 2C 4: 3, NU uses the nonenclitic ESTIN even after adverbial KAI. It is possible that NU uses some other syntactical criteria that has escaped me. However I believe that the NU criterion, if there is one, is non-syntactical here. (Note that this has been examined NT-wide, not just for the completed part.)




', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (49, N'kinds of markers                                                                                                        ', N'A (structure) marker is a word that tends to come first in a structure (initiator/starter), or second if it is postpositive. There are two main kinds, dependent and head markers. Headword markers mark their own structure (prepositions and WS or J taking the complement). 
Dependent markers mark their matrix. The marker identifies the structure as being a certain kind. Even though the finite verb is an identifier of a clause (a certain kind of structure), it is not the marker because there is no special tendency for the verb to initiate the clause (structure). The marker is generally short, monosyllabic or disyllabic. Many of the markers are uninflected. They are in closed classes (conjunction, article, pronoun,preposition, particle, interrogative adverb). Most dependent markers are immediate terminal dependents of their structure that is being marked. (The Cascadia syntax system makes prepositions dependents of the PP also, thus eliminating head markers). All class=ACPM and postpositives, interrogatives, relatives and proclitics are markers, but not all enclitics.

Prepositions (definite or indefinite)					marker of the definite or indefinite prepositional phrase (marker=head)
Conjunctions
	Main (KAI, GAR, OUN)						marker of the main clause, often postpositive
	Coordinating (KAI, ALLA, J etc) 				marker of the conjunct
	Subordinating (OTAN, EI, INA, WSTE, OPOU)	marker of the subordinator clause or verbal unit
	Contrasting/Substantivizing (DE)				marker of the definite pronoun structure after OS or the article O.
Pronouns
	Relative (OS, OSTIS, OIOS)					marker of the relative clause
	Interrogative  (TIS, POIOS, POTAPOS)		marker of the interrogative clause, either relative or main.
Article (O)										marker of the substantival clause (which may then be adverbiaized in the matrix of the marker structure)
Interrogative Adverb (POU, POTE, PWS)			marker of the interrogative main or relative clause.
Particles
	Vocative (W)								marker of the vocative structure
	Contrastive (MEN)							marker of the of the contrastive men-group (with DE as a secondary marker)
	Generalizer (AN EAN) like EVER				marker of a generalized structure, e.g. OS AN, EWS AN, JNIKA EAN
	Negative (enclitic OU) along with all proclitics	marker of the negated structure
	

*Original population of lexeme.marker
All lexemes with one of the four classes or four conditions are markers, and only they are markers
REPLACE marker WITH ''M'' FOR lxclass$''APMC''
REPLACE marker WITH ''M'' FOR fconj>'' ''
REPLACE marker WITH ''M'' FOR postpos>'' ''
REPLACE marker WITH ''M'' FOR INTERROGAT >'' ''
REPLACE marker WITH ''M'' FOR lextyp>'' ''

sele lemma,lxclass,fconj,postpos,marker,clitictyp,interrogat,lextyp from lexeme where marker=''M'' AND NOT lxclass$''ACMP'' AND EMPTY(fconj+postpos+interrogat+lextyp)
Really the only lexemes that need fconj are AN and WS/WSPER.  But complexly, these both operate as two or three different words, a subordinator and a modifier and a complement taker.

Although OU is technically a marker (as a proclitic), it is a marginal one because its average position is fourth in its matrix.
SELECT b.strucrn,count(*) from gnt a,hierpair b WHERE a.lemma=''OU                  0     '';
	AND b.gntnum=a.negptr AND b.subgntnum=a.gntnum GROUP BY b.strucrn
SELECT avg(b.strucrn) from gnt a,hierpair b WHERE a.lemma=''OU                  0     '';
	AND b.gntnum=a.negptr AND b.subgntnum=a.gntnum



sele lexeme
BROWSE FIELDS lemma,lxclass,fconj,postpos,marker,clitictyp,interrogat,lextyp FOR marker=''M'' AND NOT lxclass$''ACMP''
BROWSE FIELDS lemma,lxclass,fconj,postpos,marker,clitictyp,interrogat,lextyp FOR marker=''M''

There are 131 marker lexemes
SELECT lxclass,lemma,clitictyp,postpos,marker,fconj,interrogat,lextyp from lexeme WHERE marker=''M'' group BY lxclass,lemma,clitictyp,postpos,marker,fconj,interrogat,lextyp INTO CURSOR marker_distrib

*
SELECT lxclass,count(*),MIN(lemma),MAX(lemma) from lexeme WHERE marker=''M'' group BY lxclass



*******study

***32% of words in completed sentences are markers (32% of words are article/conjunction/preposition)
SELECT a.* from gnt a,lexeme b WHERE a.lemma=b.lemma AND a.periodcmpl=''P''
*43828
SELECT a.* from gnt a,lexeme b WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND b.marker=''M''
*13991

*WAIT WINDOW 13991/438.28
SELECT a.* from gnt a,lexeme b WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND class$''ACPM''
WAIT WINDOW 1501600/47643
15016

***However apparently only 40% of all words are markers (why the big discrepancy?):
SELECT count(*) from gnt WHERE class>'' ''
    138945
SELECT lxclass,count(*),ROUND(count(*)/1389.45,1) as pct, MIN(lemma),MAX(lemma) from gnt WHERE class>'' '' AND lemma+lexart in (sele lemma+lexart FROM lexeme WHERE marker=''M'') group BY lxclass


*******terminal
*83% of the markers are terminal
SELECT a.* from gnt a,lexeme b WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND b.marker=''M'' AND gntnum in (sele hdptr FROM gnt)
*3745 of the 22233 are not basic


dependent markers
SELECT a.* from gnt a,lexeme b WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND b.marker=''M'' and a.lemma<>''WS'' and not a.class$''PM''
*18450
SELECT a.* from gnt a,lexeme b WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND b.marker=''M'' ;
	and a.lemma<>''WS'' and not a.class$''PM'' AND gntnum in (sele hdptr FROM gnt)
*158
over 99% of dependent markers are terminal
WAIT WINDOW 15800/18450



SELECT a.* from gnt a,lexeme b,gnt c WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND b.marker=''M'' ;
	and a.lemma<>''WS'' and not a.class$''PM'' AND a.gntnum=c.hdptr
*193 subordinates of dependent markers

Aside from substantival article, the than-complement and AN/EAN, there are only 52 dependents of the dependent markers.
SELECT a.class,c.class,a.lemma,c.fpair,c.report,c.lemma,count(*),MIN(c.gntnum) from gnt a,lexeme b,gnt c WHERE a.lemma=b.lemma AND a.periodcmpl=''P'' AND b.marker=''M'' ;
	and a.lemma<>''WS'' and not a.class$''PM'' AND a.gntnum=c.hdptr AND NOT (a.class=''A'' OR c.word=''AN '' OR c.word=''EAN '' OR c.report=''THC'') GROUP BY a.class,c.class,a.lemma,c.fpair,c.report,c.lemma


*******', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (50, N'prepositions and prepositional prefixes and contextual inflections                                                      ', N'The high level concept that GNTGC tracks for prepositional prefixes is allignment between verbs and prepositions. The colmn is gnt.prepprfx. It is autopopulated by syntxsql1.prg (see colnam.colnam=PREPPRFX and its 4 codes).

1. LEXEME.COM
There are 18 proper prepositions, (all uninflected in sprep/sprep1), all 3 or 4 letters.
They either occur as stand-alone words or prefixes in compounds.
All proper prepositions compound with simplex verbs. No improper prepositions compound with verbs. 
(In Ancient times, improper prepositions were considered adverbs. Adverbs may take objects sometimes.)
Herein preposition will be understood to refer to proper preposition.
12 prepositions end with short vowels A/I/O except the 3 proclitics (EIS, EN, EK and its variant EX) and PROS, SUN, UPER.
Note  that EK and OUK are the only Greek words in the NT than end with anything besides a vowel, sibilant or N or R.
EIS,EK,EN PRO,SUN are monosyllabic
Ten oxytone dissylabic prepositions ending in short vowels are elided before a vowel and/or undergo crasis, but not PERI and UPER.

Prep	Gend	Variant
AMFI*			AMF*
ANA	A		AN*
ANTI	G		ANQ,ANT*
APO	G		AP,AF
DIA		AG		DI, DIAR*
EIS		A
EK		G		EX
EN		D		EM*,EL*,EG*
EPI		ADG	EP, EF
KATA	AG		KAT,KAQ
META	AG		MET,MEQ
PARA	ADG	PAR,PARAR*
PERI	AG		
PRO	G
PROS	A
SUN	D		SU*,SUG*,SUL*,SUM*,SUS*
UPER	AG
UPO	AG		UP,UF
*variants with asterisk only occur in compounds, not in stand-alone prepositions.
All variants are determined morphologically by the following word (contextual) and are regular, not optional.
All prepositions take trailing objects, (i.e. are not terminal but occur as heads of prepositional phrases PP), 
	except UPER occurs once adverbially without an object, and rarely KAQ and ANA take nominative complements).
Technically AMFI is also a preposition, but only occurs as a compound prefix, not as a stand-alone word.
ANA occurs only in stock phrases like ANA MESON, ANA DJNARION, ANA DUO, ANA MEROS, ANA EIS EKASTOS,
meaning something like "each", and its status as a preposition may be questioned.
Prepositions and their PP usually funciotn adverbially in their matrix, but may also funciton adjectivally or substantivally especially when articular.
Prepositions seldom take any other dependent besides their object(s), conjunctions, and the article.
When prepositions take forms of SU as their object, it is the non-enclitic form, except PROS takes SE.

2. NMSTWORD.DBF, PREFIXES.DBF, SLXPREFIX.DBF
nmstword.dbf contains all standardized-nonstandard pairs of stand-alone prepositions, but not as prepositional prefixes.
[SELECT DISTINCT LEFT(mstword,4),LEFT(nmstword,4) from nmstwords WHERE mstword in (sele lemma FROM lexeme WHERE lxclass=''P'')]
master prefixes.dbf contains all equivalences between the contextual and standardized form of any preposition where not empty(sprep), whether standalone or prefix.
prefixes.dbf has all combinations of prefix and lxprefix (and their standardized slxprefix)
master slxprefix (UK=slxprefix) breakes the compound slxprefix into prepinit-prefix. prepinit=prep1 if prepinit is a proper preposition.
slxprefix (UK=slxprefix,) prepinit-sprep with slxprefix=prepint-sprep and prepint=prep1 if prepint is a preposition.

Improper prefixes do not have variants and do not frequently serve as compound prefixes.
Compound words may have prepositional prefixes (the most common) or nonprepositional prefixes. They may have two or three.
Nouns, adjectives, verbs, adverbs, improper prepositions and conjunctions may have prepositional prefixes.

3. ACCENTS
Any lemma that has a prefix is a member of a simplex family (sometimes of only 1 members)
Simplex families are very important in Greek and Latin and German (unlike English) because generally all the members have the same conjugation and declension. A very useful and not well-published fact is that most compound adjectives are recessive and the feminine takes the second declension (OS) if the masculine does.

The alpha privative is very common in compounding (and also usually causes adjectives to be recessive and two-terminal), and is often used with prepositional prefixes but not on verbs. Normally indicative, optative and imperative verbs are recessive (except contract) and often take the accent on the prefix if they are short enough. But this is not allowed on augmented forms. The accent never precedes the augment.

4. PREFIX & AUGMENT
Prepositional prefixes have a special interaction with augmented (imperfect/aorist/pluperfect indicative) verbs. Only the simplex is augmented, not the prefix, except for rare notorious exceptions. Since this uaually alters the simplex from a consonant to a vowel, it regularly requires a different variant of the prefix. Improper prepositions do not serve as compound prefixes. For non-prepositional prefixes in compound verbs, the prefix itself is augmented.

Verbs are more complex morphologically than other classes because they have 6 principal parts (with potential variants) whose stems (or principal part simplex) all differ from eachother and differ even more if augmented. So a verb like AFISTJMI may use the APO prepositional prefix and both variants (APOSTJTE, APESTJ, AFISTATO). The same for ANQISTJMI, EFISTJMI, KAQISTJMI, METHISTJMI, and APOKAQISTJMI (which also has the irregular APEKATESTJ with the double augment.

The parallels between prepositions and verbs are extensive. Verbs, prepositions and improper prepositions are the only unit classes that normally take objects, oblique objects. No other classes regularly functions as a verb or preposition toward their dependents, although adjectives and adverbs can function prepositionally. They are also similar in always requiring a change in dependency function toward their matrix or head. Substantivals, adjectives and adverbs regularly function as such toward their matrix or headdword. However verbs and prepositions must always standardize their dependency function (substantival, adjectival or adverbial) within their matrix.

5. GNT.PREPPREFX (verb-preposition matching)
Verb simplexes not only take prepositional prefixes in their componds, but they also govern prepositions in their expected syntactical completion. Both verbs and prepositions expect their declensional objects to be in certain prescribed oblique cases. There is a deep coordination between the verb and its preposition. Sometimes, as with a number of motion verbs, it is optional whether the preposition goes on the verb or off the verb or in both positions redundantly, so that it is hard to tell if the object of the verb is the object of its simplex or of its prepositional prefix (EISERCOMAI EIS). The addition of a prepositional prefix to a simplex regularly changes the expected case that the compound verb lemma takes for its object. Good lexicons indicate the case(s) that simplex and compound verbs normally govern, just as they do for prepositions.

C(238)	prepositional prefix governing dative/genitive object takes object of verb with case of OP 
P(162)	prepositional prefix takes the same adverbial preposition (duplicate preposition)    
c(15)	prepositional prefix governing ablative genitive takes adverbial declensional with genitive case    
p(499)	simplex verb takes preposition. this pair is elsewhere a compound verb.  

Columns
PREF		t (=lxprefix)
SPREP		g,t
PREFIX		g,t,p
LXPREFIX	
VERBTYP	p

6. SYNTXSQL
594,598,601,602
620 prepinit+sprep_eq_pref_in_prepform 
639,853,854,855,856,858,861,867,879,880
882 lxprefix_matches_prefix  
893 sprep_only_for_prefix_or_prepositions  
919
939,940,953,954,955,956,956,974,978,1298,13021306
1310 prepprfx
1372,1454,1510

6Jun13 
Chain of parent-child files from gnt (NT occurrence) up to sprep/sprep1 (standardized prepositional prefixes) change made 5Jun13
slxprefix-prefixes-parsedinfl-gnt
UK''s: slxprefix, lxprefix-prefix, mword-pars7-sslemma, gntnum
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (51, N'the lexemes (ancestral lines) and the differences between them                                                          ', N'The morphological classification of inflections in parsedinfl.dbf takes two major directions based on its trunk morophemes. 

In the macro direction, the inflection is classified into mlexeme, lexeme and simplex (and the whole 8-lexeme ancestry) and finally into morphological class, lexical class and lexical category. This direction involves generating lemmas-only inflecitons  in parsedinfl if they do not occur in gnt. 

In the micro direction, based largely on the termin and back morphemes, the inflection is parsed (pars7) and classified by conjugation and/or declension (if inflected). Then, using both lexeme and inflectional classifications, inflections are classified as standard or nonstandard, and the various types of nonstandard inflections are classified. This step involves generating standard inflections (rows) of nonstandard occurrences (stdm=D) in parsedinfl. 

The finished product of the classification coding in the attributes appears simultaneously to the GNTGC user as an interdependent set with proper constraints to assure definitions and eliminate inconsistencies. But it is not a straight linear determination process. In fact the the classification process by GNTGC progressed in a somewhat circular fashion (some backtracking) because the mlexemes affect the morphemes and vice versa, and the morphemes affect the conjugations and declensions and vice versa, and the form class idea altered many of the classes inherited from Gramcord, which affect the conjugations and declensions, and the syntax sometimes affected the pars7 classifications. The interdependence of morphological classification extends to syntax. It is impossible to determine gender parsing of many second declension neuter/masculine second declension genitives or datives without syntax.  It is impossible to determine voice parsing of many middle active verbs other than future and aorist. It is impossible to determine the gender of the first and second declension plural ultima genitives in WN without syntax. It is even sometimes impossible to determine lexical classifications with syntax (for example MJN or ZJLOS. But the interdependence between morphology and syntax is otherwise fairly limited. Contextual inflections are determined syntactically, at least by juxtaposition. But they are initially classified without reference to syntax. Accents of clitics are determined syntactically. But again, they are initially classified without reference to syntax. Standard and nonstandard and the lemmas, conjugations and declensions themselves are defined via comparison of multiple inflections. But those groups do not depend on order or functional relations.

Step 1: the morphemes. 



The 4 main lexeme ancestral lines are

			morphological	semantic		UK
lexeme		mlexeme.dbf	lexeme.dbf		mlemma-mart (5527)				lemma-lexart (5458)
simplex		msmpl.dbf		ssmpl.dbf		mslemma-mart-mslxdecl (4188) 	sslemma-ssart (4056)
Lexeme and ssmpl are semantic groupings (parents) of mlexeme and msmpl. 
There are also 4 sublexemes (ptcmlexeme, ptcsmpl, ppmlexeme, ppsmpl), plus augtrunk.

mlexeme->lexme:  same lxclass, meaning, prefix, root. different declension, conjugation, trunk, gender, case, article.
Morphological lexemes TO ALAS and O ALS are grouped toghether into one semantic lexeme TO ALAS.
They have the same lexical class, meaning and root and prefix (none), but they differ in gender, article, declension and trunk.
Morphological lexemes J QRIX and TJS TRICOS are grouped together into one semantic lexeme J QRIX.
They have the same lexical class, meaning and root and prefix (none), but they differ in trunk and article/gender. Their declension is the same.
Morphological lexemes APOKAQISTJMI and APOKAQISTANW are grouped together in one parent semantic lexeme APOKAQISTJMI.
They have the same lexical class, meaning, root and prefix, but they differ in unaugmented first principal part conjugation and trunk.
SELECT lemma,lexart,lxclass,count(*),MIN(mlemma+mart),MAX(mlemma+mart) FROM parsedinfl GROUP BY lemma,lexart,lxclass HAVING count(distinct mlemma+mart)>1
67 semantic lexemes have more than one morphological lemma.
(Note that in the sql above, lxclass is only informational, not a condition of the grouping. The sql without lxclass also selects 67 multi-mlexeme lexemes.)
SELECT mword,pars7,sslemma,mlemma,lemma,lxclass from parsedinfl WHERE mlemma>'' '' AND lemma>'' '' AND ppart$'' 1'' AND lemmainfl>0 AND NOT ALLTRIM(LEFT(mlemma,20))$lemma AND mword<>ptcmlemma
variant mlexeme within the 67 primary lexems

mlexeme->msmple: same lxclass, declension, conjugation, trunk, back type, article. different prefix.
The morphological lexemes ARCISUNAGWGOS and PAIDAGWGOS are grouped together into the simplex AGWGOS.

SELECT mslemma,mart,lxclass,mslxdecl,count(*) FROM parsedinfl WHERE mslemma>'' '' AND mlemma>'' '' GROUP by mslemma,mart,lxclass,mslxdecl HAVING count(distinct mlemma)>1
*593 morphological simplexes with more than one morphological lexeme (varying only by prefix)


msmpl->ssmpl:	same meaning, same root (no prefix). different lxclass

SELECT sslemma,ssart,sslxclass,count(*) FROM parsedinfl WHERE mslemma>'' '' GROUP by sslemma,ssart,sslxclass HAVING count(distinct mslemma+mart+lxclass+mslxdecl)>1
*454

Note about tricky mart. It is mostly correlated with gender for nouns but not strictly.
ZJLOS has mart=TO and O because it has two different declensions (2 mlexeme)
ONOS has mart=O even though it has 2 genders because it has only 1 declension. (DIAKONOS, GEITWN, ONOS, PAIS, PARQENOS,QURWROS). These are combined into one morphological lexeme.
So are LIMOS and AYINQOS because they have 2 genders but the gender differences are not natural.
BATOS has mart=O and J (two different meanings although the same declension)
	but The J lexeme also has two genders due to an irregular variant in the NT.
The morphological simplex of O AUTOCEIR and J CEIR are O CEIR and J CEIR respectively
	because even though they have the same declension, the meaning of CEIR is altered in the compound.
	
SELECT mlemma,mart,MIN(&xg),MAX(&xg) FROM parsedinfl WHERE mlemma>'' '' AND lxclass=''N'' GROUP BY mlemma,mart HAVING count(distinct &xg)>1


The higher groupings (lexeme/msmpl) may not group two mlexeme of different lxclass. All of the lxclass in a parent-child relation for mlexeme, lexeme and msmpl are the same.  Groupings of different lxclass into ssmpl.sslxclass only occur at the final ssmpl level.

26Jul14
I hate the fact that some lemmas and mlemmas etc are empty in parsedinfl. I think that those rows have empty lemmas if the lexeme does not occur in GNT, only the simplex. These are forms for the simplex (stdm=q/z).
Why couldn''t they all be nonempty and the 9 lexeme tables include them and just include a count to indicate non-occurring.


14Nov12
8 levels of lemmas of the lemma ancestry reside as columns in parsedinfl simultaneously and form the basis for the morphchain.prg extract that autogenerates 7 of them (but not lexeme.dbf).
Lemma policy

Policy1  (sqlnum=935, the xlemma ancestry for occurrences, the standard for nonstandard)
Every occurring verb row (stdm=SD2RCI) has all 6 lemmas nonempty and ppmlemma and ppmslemma nonempty for participles.
stdm=S2RCI always have cnt>0 (occurs)
But stdm=D does not occur as such; it is the standard form of an inflection that does occur as stdm=2RCI.
In this way there are two levels of occurrence (occurrence cnt>0 and stcnt>0 in the exact form or in some form).
(SELECT stdm,sum(cnt),sum(stcnt) FROM parsedinfl GROUP BY stdm)
(policy 1.1, the morphological standard 1.1, is that for every nonstandard inflection with stdm=2RCI, there is a standard row with the same mlexeme-pars7 with stdm=S/D. (sqlnum=1305) 
see gnt.stword-ntword and nstword.dbf)
(policy 1.2 stdm=s/z/p/q are lemma-only rows. the lemma does not occur as such. (sqlnum=1295) (cnt=0,stcnt=0)
Lemma-only rows may also have mlemma. 
(policy 1.3 if lemma-only rows [not empty(parsedinfl.mlemma)and cnt=0], then stdm=s/p. if lemma-only rows have empty(mlemma), then stdm=z/q.) 
(p/q for class=p, s/z for class=f/N/J/o)

Policy 2 [the xlemml lemma row policy]
every nonblank xlemma in one of the 8 xlemma columns must have at least one xlemma row  with corresponding xlemml=L 
(sqlnum=971 through 978)
policy 2.1 every xlemml=L must have the corresponding xlemma=mword
This policy generates all the stdm=s/z/p/q. (sqlnum=1295)
SELECT * from parsedinfl WHERE stdm$''szpq'' AND (EMPTY(lemmaid) OR cnt>0 AND lxclass=''V'')

SELECT * from parsedinfl WHERE stdm$''szpq'' AND ptcmlemma>'' '' AND ptclemml='' ''

Policy 3 [The unique standard per mlexeme-pars7 policy]
every occurrence of mlexeme-pars7 in (gnt.dbf) has exactly one row in parsedinfl with stdmm=S. (the at most condition)
(this policy is in parsedinfl, not gnt. It cannot be tested directly since mlemma is not in gnt)
(policy 3.1 every mlexeme-pars7 in pars7? has exactly one row in parsedinfl with stdm=Ss.
correlary: every mlexeme-pars7 has a row with stdm=''Ss (the at most condition)

Policy 4 [The unique standard per lexeme-pars7 policy]
every occurrence of lexeme-pars7 in (parsedinfl.dbf or gnt.dbf) has exactly one row in parsedinfl with stdml=S (the at most condition)
Correlary, every lexeme-pars7 has a row with stdml=S (the at least condition)

Policy 5 [
every stword or ntword in gnt (occurrences) has exactly one mword row in parsedinfl with matching pars7 and sslemma and stdm=SR2CI

Policy 6
every participle (class=p) in parsedinfl has a ptcmslemma and ppmslemma (parents) in that row 
policy 6.1 every participle with prefix has ptcmlemma
policy 6.2 row with ptcmslemma has a ppmslemma and it is the same per ptcmslemma except for DOKWN (which has DOKAW and DOKEW)
policy 6.3 every 
policy 6.4 every ptcmlemma has 

Policy X mlemma always has lemma (but 12 lemmas have parsedinfl rows with no mlemma)
SELECT * from parsedinfl WHERE NOT empty(mlemma) AND empty(lemma)
SELECT * from parsedinfl WHERE NOT empty(lemma) AND empty(mlemma)

see colnam.comment under stdm for policies on determining stdm=pqsz and on empty(parsedinfl.mlemma).

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (52, N'the unity of all conjunctions, (coordinating, subordinating, main; conjunctive/adverbial)                               ', N'see f86r3.odt for unicode HTML comment
', 3);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (53, N'the term-definition system in the GNTCG RDB                                                                             ', N'The GNTGC RDB, as it exists 13Jun2011 prior to the purchase of the ebook writer, contains two tables, term.dbf and defintion.dbf with a many-to-many relation between them 
(Some definitions may also be in the c:\documents and settings\dkenaga\drhtmlbook\f17r2.odt, where 17 is the file-comment number in fcolnam and 2 is the comment number in definition.cc.)

Tables:
term.dbf = the bare definition
definition.dbf = the context definition, a set of paragraphs (like a small article) with the term in a larger setting along with other related terms.
dtid.dbf = the many-to-many crossreference between tid and dtid for the secondary tid references to dtid.


Term..dbf columns
term.term =	the bare term itself (UK of term.dbf)
term.tid=the term ID (UK of term.dbf)
term.import=the level of importance of the term from 1 to 99
term.comment = the definition of the term, if the definition is not set in a larger context of a set of terms (in definition.dbf)
term.dtid=the primary reference ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (54, N'ebook organization                                                                                                      ', N'19Jul2011 for an overview of the present state of the ebook, and especially the ccfcc.dbf system for relating the FoxPro comment columns to the ebook odt files and ultimately to the organized HTML ebook, see nextcc.prg
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (55, N'articles overview                                                                                                       ', N'see sqlnum=1006 comment.

SELECT t.decld,a.class,b.report,a.dfunc,count(*),MIN(b.gntnum),MAX(b.gntnum) FROM GNT A,GNT B,class c,thraxclass t WHERE c.thraxclass=t.thraxclass AND a.class=c.class AND A.GNTNUM=B.HDPTR AND B.CLASS=''A'' AND B.DFUNC=''J'' AND b.report<>''AQ '' AND (a.hdptr>0 OR a.periodcmpl=1) GROUP BY c.roword,t.decld,a.class,b.report,a.dfunc

Five normal Reports for attributive article (Dependent class=A, Dependent dfunc=J)
HEAD CLASS		HEAD DFUNC	HEAD CLASS	REPORT
	declensional 	SBi				NOoJAp 	A
	infinitival			SB				n			ARTI
	personal/finite	SB				f			AC
	uninflected		SB				PMBIT		ART
	attributive		J				oJpPMB		ART2	
But discourse article report=AQ may override substantival head class=JBT.
Note that other than the rare AQ, articular report for attributive article (report=A,ARTI,AC,ART,ART2, grel=A) 
	is completely determined by a.dfunc and a.class.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (56, N'articular phrase                                                                                                        ', N'ASTYP (articular phrase type) consists of the ordered string of ASMTYP (articular phrase modifier types) that are components of the articular phrase. Note that articular the head and the subordinates of the components are not included. Heads with art=A,a,2 are considered articular phrases but not art=3. Components of the head (e.g. conjunctive) that are not  modifiers are also not included. Modifiers are mostly articles, attributives, genitives and adverbials. [included components are a.gntnum=b.hdptr and b.rephfunc=''s'' and b.dfunc$SJB, but not dfunc=C. Specifically dependents of the articular head with rephfunc=VPbj are not counted as articular phrase modifiers

The purpose of the articular phrase system is to classify them by the string of modifiers (aphtyp) in their positions,
	which is broken out into aphtyp1 (string of modifier types) and asmposstr (string of modifier positions).
gnt.aphtyp is autogenerated for the articular phrase heads by syntxsql1.prg based on report.aphmtyppos.

8 entities/columns in the system (1-6 plus asmposstr,asmposstr2).

6 Tables (with prime key of same name)
individual modifiers (for decoding the sequences)
1 aphmtyp		7		modifier types
2 asmpos		9		modifier position
3 aphmtyppos	12		modifier positions-types (xref between 1 and 2) UK=aphmtyppos, aphmtyp+asmpos
modifier strings
4 aphtyp1			22		modifier type sequences (without positions or adverbs or argicles) (general organizer for 5 and 6)
5 aphtyp2			52		modifier position-types sequences (without adverbs or articles) UK=aphtyp2, aphtyp1+asmposstr2
6 aphtyp			64		modifier position-types sequences (with adverbs), UK=aphtyp, aphtyp1+asmposstr
(There are no master tables for asmposstr (47), asmposstr2 (37) because they are self-explanitory.)
Theoreticlly the composit entities (xref between typ and pos) aphmtyppos,aphmtyp,aphmtyp2 could be eliminated, leaving only the critical aphmtyp, asmpos, aphmtyp1, asmposstr/asmposstr2. Alternatively, the other 5 could be eliminated, leaving only composits. But that would be opaic conceptually.


Child		Parent
Entity		Entity
aphmtyp		acdfunc,aphmtyp2, aphmtyp1
aphmtyppos	aphmtyp,asmpos
asmposstr2	asmposstr

Row Orders within tables:	
aphmtyp: attributive, substantival, adverbial
aphtyp1: aphmtyp order and in order of complexity (number of modifier types)
aphtyp2: aphmtyp order, order of complexity, position order
aphtyp: aphmtyp order, order of complexity, position order
asmposstr: position order

Columns Grid classifying the 8 entities
				modifier type position			composit xref modifier type-position (theoretically expendable)
individual		1 aphmtyp	2 asmpos		3 aphmtyppos
general string	4 aphtyp1		7 asmposstr2	5 aphtyp2
specific string	4 (aphtyp1)	8 asmposstr		6 aphtyp

See es_articular_phrase_stations
See tocprg.dbf for the ordering of the aphtyp toc.

As of 29Dec11 this system is incomplete. I am working out the report breakdowns and adjtyp (something like aphmtyppos) for the modifiers by adding articp/sarticp (proximal corresponding to gnt.artp=A/blank) to report as opposed to report.artic/sartic (distal corresponding to gnt.art=A23a/blank).


****5Mar19 putting the articular phrase in perspective.
Of the 44281 words in the completed sentences (32%) of GNT, all have hcfuncset, and 52% are terminal, leaving 20954 multiword phrases. 9196 (44%) of these multiword phrases have have substantival head specifiers and are mostly substantival but sometimes adverbial. 6417 of these (31% of the multiword phrases) are articular phrases. That is a large part of the multiword phrases.




SELECT * FROM gnt WHERE  periodcmpl=''P'' AND class>'' ''
*44281
SELECT hcfuncset,COUNT(*),ROUND(COUNT(*)/442.81,0) as pct, hcfuncset FROM gnt WHERE hcfuncset>'' '' AND periodcmpl=''P'' GROUP BY hcfuncset INTO CURSOR hcfuncset_distrib
*52% terminal
SELECT * FROM gnt WHERE  periodcmpl=''P'' AND class>'' '' AND hcfuncset<>''T''
*20954
SELECT * FROM gnt WHERE  periodcmpl=''P'' AND class>'' '' AND ''s''$hcfuncset
*9196 (44%)
SELECT * FROM gnt WHERE  periodcmpl=''P'' AND class>'' '' AND ''s''$hcfuncset AND artp=''A''
*6417
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (57, N'prepositional phrases, preposition phrases, prepositional syntagmas                                                     ', N'prespoitional phrase (PP) � a structure like APO TJS ANQRWPWN headed by a proper or improper preposition (lexical category) and taking an object, i.e. having a prepositional head component function (functional category). Prepositoin phrases like KAQ'' EIS and adverbial UPER or ANA with no object are not prepositional phrases even though they are headed by a preposition because they lack the prepositional head component function. A prepositional syntagma like EXW TJS OIKIAS is not PP even though it has an object and a prepositional head component function toward it because EXW is an adverb and the structure is not headed by a preposition. The PP is the intersection of the preposition phrase and prepositional syntagma.

Prepositional syntagma � any syntagma with a prepositional head component function, wheather headed by a preposition, adverb or adjective. All PP are prepositinal syntagmas, but some prepositional syntagmas are not PP because they are not headed by prepositions.

preposition phrase � any phrase headed by a preposition, regardless of its dependents or head component function. All PP are preposition phrases. OPISOU MOU is a preposition phrase but EXW TJS OIKIAS is not because it is not headed by a preposition. KAQ'' EIS and adverbial UPER (without an object) are preposition phrases, but not PP.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (58, N'hfunc determinant/derivation                                                                                            ', N'The main process for deriving gnt.hfunc comes from hfuncderiv3.dbf
The default hfunc is the hlxcat. This is the main policy. Three exceptions to this use (comparison between hfunc and hlxcat) are permitted. See sqlnum=1243-1248, see husc.dbf.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (59, N'kinds of DO                                                                                                             ', N'3Apr12 Overview of kinds of DO reports (either report=DO or grel=DO)

list of 11 reports
I. infinitives with object complement
grel=ID
DOIDN discourse IDN as DO because it has OC                                                                                                                                                                                                                                                                                                                  grel=NC (non-discourse infinitival object)
DONA  articular infinitive DO with OC                                                                                                                                                                                                                                                                                                                  DON   anarthrous nondiscourse infinitive DO with OC                                                                                                                                                                                                                                                                                                                  
II. grel=DO
DO    unspecialized direct object                                                                                                                                                                                                                                                                                                                                    
passive head verb
DOP   object of general ref of passive nondepon verbs like ENDUW                                                                                                                                                                                                                                                                                       RETOB retained object passive depon verbs like DEOMAI                                                                                                                                                                                                                                                                                                  

second uncoordinated DO or DO with accusative object sibling  with grel=ID/DD/FC/NC
DO2   second DO taken by 5 bitransitive some active/middle verbs								before ID/DD or after DO
DOSID direct object which is also subj of ID clause (samesource)										before ID
DOAID direct object which is not subject of ID clause. DO is preappositive of ID, which is  epex.	before ID
DOSUN direct object which is also subja of the infin compl (sibdo) (samesource)						before IDN,NCT                                                                                                                                                                                              
very specialized distal epexegetical-like construction
DOEPX epexegetical(appositive) to distal accusative RP DO of a conjunct RC

I. and II. grel=NC/ID
Normally infinitival dependents of verbs are classified as grel=NBV,ID,NC,SUBJ,
Substantival infinitival objects of verbs (acfpair=OV) have grel=ID/NC/GO.
Normally DO reports are not infinitival.
(So there is a clean separation between class=n  and grel=DO: no report with grel=DO has class=n, even though infinitival objects act like DO).
But infinitives that have OC act even more like DO than other infinitives, (because the OC complements the DO)
	and so their report names (DOIDN,DON,DONA) start with DO, even though their grel is not ID/NC and not DO.
This crossover of report and grel names is helpful and confusing because the reality behind it is not simple.
Most reports with grel=NC have report=PERFN or report=NCxx.
However, infinitival reports DON,DONA (currently empty),DOIDN are also grel=ID/NC, not grel=DO.
No other DO can have class=infinitive, because infinitives are normally infinitival indirect discourse or have an infinitival object report.
DOIDN/DON are substantival infinitive complements of a verb (like DO) but also having an object complement.
These infinitives are named report=DOxx, even though they are infinitival, because OC is paired with DO.
DOIDN has a discourse head verb in lxrepdtrm (and would be IDN without the OC), but DON/DONA does not have a discourse head verb.
OC is licensed by lxrepdtrm.

III.grel=DO
DOSUN is a DO that has an infinitival sibling whose subject is the same as the DO (a.osrcptr=b.osrcptr) for which it could serve as SUBJA/O (as long as SUBJA is actually the subject of the infinitive)
	It is essentially the same as SUBJO (which also could play either role but is considered primarily subject of the verb)		
	If the infinitival report has nosubja, then the accusative must be DOSUN (sqlnum=218)
	If the infinitival report has nocmplsib, then the accusative must be SUBJA (sqlnum=1920)
	If the head verb is not transitive, then the accusative must be SUBJA
	
	If the infinitival report has nosubja=.f. and nocmplsib=.f. and the head verb is transitive, 
		then the accusative OV goes with the closer.
	Note that nosubja refers to no explicit subject; the infinitive still has a reference subject in every instance.
	
RETOB and DOP are essentially DO of passive verbs (not middle).
5 verbs are identified in lxrepdtrm as licensing RETOB. lexemev.depon=R. (not deponents).
6 verbs (functionally passive deponent) are identified in lxrepdtrm as licensing DOP. lexemev.depon=P. They are mutually exclusive.
Middle deponents take regular DO like active non-deponents.
The DOP verbs have no voic=AM. The RETOB verbs have both voic=P and voic=A/M. The difference between RETOB and DOP is objective.
DOP is the direct object of the passive deponent, but RETOB has a DO in the A/M form which is retained as accusative in the passive form,
although normally the object of the active form is transformed into the subject of the passive. Neither the passive deponent nor the retained object is an English construction.
SELECT a.report,b.voic,a.lemma,count(*) from lxrepdtrm a,gnt b WHERE a.lemma=b.lemma AND a.report$''DOP  ,RETOB'' GROUP BY a.report,a.lemma,b.voic
(System programmers note that the lexemev.depon and the lxrepdtrm.lxdtrmtyp=9 systems overlap redundantly.)

sele l.verbtype,l.depon,b.report,count(*) from gnt a,gnt b,lexemev l where a.gntnum=b.hdptr AND a.lemma=l.lemma AND (b.report=''DO'' or b.report=''RETOB'')AND l.depon>'' ''  group by l.verbtype,l.depon,b.report

DO2 (a second, uncoordinated DO) is licensed by 6 verbs in lxrepdtrm. (current count=12, uncommon phenomenon).

*no DO has two kaigrp (even a DO with kaigrp=0 and another with kaigrp>0).
*i.e. DO siblings are coordinated with kaigrp>0, even if they are asyndeton.
SELECT hdptr FROM gnt WHERE report=''DO'' OR grel=''DO'' GROUP BY hdptr HAVING count(distinct kaigrp)>1
*no uncoordinated DO has a DO sibling unless it is DO2, a resumption.
SELECT hdptr FROM gnt WHERE (report=''DO'' OR grel=''DO'') AND kaigrp=0 AND report<>''DO2'' GROUP BY hdptr HAVING count(*)>1

The DO2 system should be developed to distinguish between DO of person and DO of thing.
DO2 should be compared with RETOB (e.g. ANAMIMNjSKW is common).

Here is a list of all the specialized DO that are licensed to coexist with ID (DO2, DISOD,DORID,DOAID,DOKID).
(Only DO2 is licensed to be a sibling of DD).
sele a.report,b.report,a.gntnum,a.phras2,b.phras2 from gnt a,gnt b where a.report=''DO'' AND (b.grel$''DD   ,ID   '' OR b.report=''SUBJD'') AND a.hdptr>0 AND a.hdptr=b.hdptr into cursor temp1
The only licenced uncoordinated accusative objects with report=DO are:
sele a.report,b.grel,b.report,count(*),MIN(a.hdptr),MAX(a.hdptr) from gnt a,gnt b where a.report=''DO'' and a.report<>''DO '' AND (b.grel$''DO   ,DD   ,ID   ,NC   ,FC   '' OR b.report=''SUBJD'') AND a.hdptr>0 AND a.hdptr=b.hdptr AND not a.phras2$''RESUM'' and not b.phras2$''RESUM'' and (b.kaigrp=0 or b.kaigrp<>a.kaigrp) and a.kaigrp<>24343 and a.gntnum<>b.gntnum group by a.report,b.grel,b.report into cursor temp1
DO2		DO		10
DO2		DD		1
DO2		ID		6
DOAID		ID		16
DOSID		ID		13
DOSUN		IDN		3
DOSUN		NCT	8


Background.
Verbal objects (acfpair=OV) are divided into 3 oblique cases and 8 grammatical relations:
SELECT r.rcase,r.obj2,r.grel,count(*) FROM gnt a,report r WHERE a.report=r.report AND r.acfpair=''OV'' GROUP BY r.rcase,r.obj2,r.grel
The 5 accusative grammatical relations are similar (even though 4 of them are not declensional) functionally to accusative DO.
A property of grel=DO is that it cannot be duplicated with siblings unless the siblings are coordinated (all considered as a single DO group), whether asyndeton or not.
This property is generally extended to not mixing DO and discourse as uncoordinated siblings, even though discourse (ID/DD) is generally uncoordinated.
The exceptions are the 5 bitransitive DO2 verbs.


', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (61, N'deponent                                                                                                                ', N'A deponent is a lexeme/mlexeme/mslexeme/sslexeme that ends in MAI and whose parsedinfl.voic=M/P for lemml=L, mlemml=L, mslemml=L or sslemml=L.
parsedinfl.dbf is the primary place to see lemma voice; however, the lemma voice is also transferred from there to lexemev.lemvoic for semantic lexemes.
GNTGC did not change Gramcord deponents to active or Gramcord active to deponents because the set of Gramcord choices, based on Bauer, was good. It could be disputed occasionally, but the choice is not strictly objective anyway.
However, Gramcord did not identify the voice of the lemma unless it occurred (a small minority). GNTGC populated the voice of every lexeme in parsedinfl and sometimes changed the Gramcord M/P voice (see gramcord_change and the comparison between gnt.pars7 and pars71), since inflections from ppart=1,4,5 (tens=P/I/R/L) are ambiguous between voice=M/P. GNTGC used 8 policies to determine the voice of the deponent (M/P) as seen in mlexemevoic.prg as established in the lemma voice project in Oct 2012.

Prior to Oct 2012, a more elaborate but less objective system of tracking deponents was used. Although it seemed to supply more information and used the deponent name directly in the colnam, this previous system was decidedly inferior because of its subjectivity and dense complexity. 
A comparison of the three systems shows an impenitrable maze of complex and conflicting info (too much undigested info with too many subtypes).
SELECT depon,depon2,voic,count(*) FROM lexemev GROUP BY depon,depon2,voic

lexeme.depon - deponent (no active voice for this lexeme) and the values in codes
M	middle deponent transitive (with some DO occurrance) 
m	middle deponent intransitive     
R	transitive with some occurrance of retained object (RETOB-p)-not a deponent 
P	passive deponent (with DOP-p)     
p	passive deponent intransitive 
lexeme.depon2 -Gramcord lemma deponent based on MAI ending    
X	mixed MAI deponent: present step deponent but active principal part 3 and/or 4   
D	deponent with lemma ending in MAI (no active occurrance)  

*************
DEPON generic (objective) deponent.
decode in colvalc1.dbf

see depon2 for a coordinated discussion of the two deponent codes: strict and general
 Note that all lemma in lexemev with voica=0 are marked as deponents (depon=PpMm) unless they are marked as verbtype=T (this is actually a transitive verb, but transitive forms do not happen to occur in the NT corpus).

sele l.verbtype,l.depon,b.report,count(*) from gnt a,gnt b,lexemev l where a.gntnum=b.hdptr AND a.lemma=l.lemma AND (b.report=''DO'' or b.report=''RETOB'')AND (l.depon>'' '' or b.report$''DOP  ,RETOB'') group by l.verbtype,l.depon,b.report

note that lexemev.depon=P is the same as lxrepdtrm.report=DOP
and lexemev.depon=R is the same as lxrepdtrm.report=RETOB except for one verb.
DEPON is used for licensing DOP/RETOB, see sqlnum=694.


*********
DEPON2
Except for slemma=ERCOMAI and GINOMAI (which have depon2=X),
	all lemma ending in MAI have depon2=D

*one-time systematic population of depon2
select lexemev
REPLACE depon2 WITH ''D'' FOR ''MAI ''$lemma AND EMPTY(depon2)

The purpose of depon2 is as a check and balance against depon, which is calculated objectively based on dependents (the same way predtyp is)

depon2 is a subset of depon1.
(but 25Sep11 SELECT depon,depon2,count(*) FROM lexemev GROUP BY depon,depon2 shows that this is not true)

It is an absolute requirement that a lemma with depon>'' '' or depon2=X cannot have a single active occurrance.

So there are two definitions of deponent,
	the stricter one (depon2 based on Gramcord lemma ending)
	the more general one, based on verbtype and voica.

Every lemma in lexemev with voica=0 has depon=MmPp except for verbtype=T.

Note that the verb KATEFISTJMI was changed in GNTGC syntax from Gramcord KATEFISTAMAI (from Bauer)

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (62, N'augment                                                                                                                 ', N'GNTGC systems explanation of the augmentation attributes and their purposes. (trunk,ptrunk,aug1,aug2,augexcep,secaug,aug, all in parsedinfl.dbf)

The trunk is one of the 4(5) morphemes of the inflected inflection (prefix+trunk+back+termin).
Each morphological simplex verb (mslemma-mart) has one unaugmented trunk (ptrunk) per principal part (ppart) in ppsmpl.dbf. The ptrunk=trunk for the unaugmented domain. But for the augmented domain (indicative imperfect, aorist, pluperfect), the ptrunk is augmented (usually) and trunk<>ptrunk, usually. Parsedinfl.trunk is always the actual trunk and is a physical, visible morpheme of the inflection, and it is the same as ptrunk for the unaugmented domain, but parsedinfl.ptrunk is only a conceptual attribute for the augmented trunk, inferred from the unaugmented domain. Trunks and ptrunks are per simpl-ppart, not per tense, even though the augment domain is per tense. The augment for ppart=6 may be diffferent from the augment for ppart=3 even though they are both aorist.

Aug2 is a submorpheme of the trunk for the augmented domain. It consists of the first letter or few letters of the trunk that differ from the ptrunk. Aug1
is the analogous submorpheme of ptrunk, so that replaceing  aug1 in ptrunk with aug2 results in trunk. Aug1-aug2 is a system that describes the transformation undergone in augmentation. The aug1-aug2 system would not be necessary for normal single-consonent trunks that have no blending of augment and trunk, but the system is general to account for the transformation of vowel trunks or double consonent stems or other irregularities.

Secaug and aug2 are two attributes that identify irregularities in the augment system of aug1-aug2.

Greek learners learn the regular (default) augmentation (aug1-aug2 where secaug='' '' and augexcep='' '').
And they have access to the GNTGC exaustive index of irregularities.
GNTGC classifies, counts and locates both the regular and irregular augmentation.
Secaug=2 means that the same ssmpl-ppart has more than one aug1-aug2 combination (in the augment domain) and this one is not the default.
There are 14 ppart1-simplexes that have secaug (under 1% of augmented occurrences).

augexcep=2/9 means that some aug1 has more than one aug2 (regardless of the simplex or ppart) and this one is not the default.
All secaug involve augexcep (is exceptional), but many augexcep (exceptional augmentation) occur in different mlexeme and so are not secaug (per ssmpl-ppart). Augexcep is absolutely exceptional, but secaug means that both the default and exception occur in the same ppart-simplex.
Over 5% of augmentation is exceptional.

Secaug and augexcep to not affect the definition of the standard inflection directly (even though they are irregular). Standard inflections may occasionally have either secaug or augexcep. This occurs if there is no inflection for the mlexeme-pars7 with secaug='' ''. If such an infleciton occurs, even if it is contextual, then that other, better inflection will be preferred as standard.  inflections with secaug>'' '' or augexcep>'' '' are not considered irregularities (stdm=I) in the full sense. They may be regular and have stdm=2.


The tables for augmentation are (besides parsedinfl.dbf) augment.dbf and augtrunk.

Augtrunk is a sublexeme table for verbs, a part of the inflectional interface along with the 8 lemma tables, extracted from parsedinfl by morphchain.prg.
It shows all augment and trunk facts (aug1,aug2, secaug, augexcep,trunk,ptrunk) and augment variants. It also shows the unaugmented trunk variants in ppart=5 due to the blending of consonant trunks with termin. The conceptual UK for this table is mlexeme-ppart-aug, where each mlexeme may have up to 11 ppart-aug. Only 20 of the 4506 mlemma-ppart-aug show variants:
SELECT mlemma,ppart,aug FROM augtrunk GROUP BY mlemma,ppart,aug HAVING count(*)>1


AUGMENT is a catelog of the 34 blended augmentations (aug1>'' '' and aug2>'' '') and whether they are default or exceptional.
The following sql, which also includes the default augmentation, might form the basis for instruction on augments.
SELECT aug1,aug2,augexcep,sum(cnt) FROM parsedinfl WHERE aug=''a'' GROUP BY aug1,aug2,augexcep
Maybe augment.dbf should be changed to that more comprehensive format with 37 rows.

Although augmentation seems something like perfect reduplication, reduplication does not vary within the ppart.

syntxsql constraints for augment are 573-584, 603 and 1296.


Comments from syntxprojlog.rtf for Saturday, November 10, 2012





I read in sqlnum=578 and colnam=SECAUG that secaug is per ssmpl-ppart-ptrunk.
secaug means second aug1 set per ssmpl-ppart-ptunk.
augexcep means second aug2 per aug1.
aug1, aug2, augexcep,secaug are all in the aug domain (indicative aorist, imperfect, plusperfect)
Have the secaug shifted now that I have done the project to make mscjug/ptrunk properties of the msmpl-ppart?

Here are the 17 mlemma-ppart that have coded secaug in 15 ssmpl
SELECT sslemma,ppart,count(*),count(distinct mlemma),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE secaug>'' '' GROUP BY sslemma,ppart into cursor temp1

*the 15 ssmpl with secaug seem to be born out by TEST.
SELECT sslemma,ppart,ptrunk,min(aug1+aug2),max(aug1+aug2),min(secaug),max(secaug),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE aug=''a'' GROUP BY sslemma,ppart,ptrunk HAVING count (DISTINCT aug1+aug2)>1 into cursor temp2

However, OIKODOMEW shows up in the coded ppart6 but not in the tested
but KLINW shows up in the test (kindof) but not coded.
No, that was a coding mistake on stdm=s. I fixed it.
And secaug for OIKODOMEW ppart=6 is clearly inappropriate. I removed it.
Now the test matches the coding for 14 semantic simplexes with 16 mlexemes.

There essentially 8 different issues with second aug.
ASCUNW		ai-ai, ai-j
OIKODOMEW		oi,w

ANOIGW		A-A, A-J and the most complex
DUNAMAI		E,J
MELLW

ERGAZW		E-J,E-EI (due to the old digamma werg)
EUCARISTW		eu,ju
EUKAIREW
EURISKW

GINOMAI		lack of augment in pluperfect, trivial
OIDA			the orthographic ei-JI
PROFITEUW		PRO,PRO-E--the confustion between keeping PROFJTJS unbroken
RJSSW			R-ER,R-ERR

Here is the test for augexcep:
SELECT sslemma,ppart,ptrunk,aug1,min(aug2),max(aug2),min(secaug),max(secaug),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE aug=''a'' GROUP BY sslemma,ppart,ptrunk,aug1 HAVING count (DISTINCT aug2)>1 into cursor temp3
Suspiciously, it produces the same list of 14 sslemma-ppart.
We have to consider the possibility that secaug and augexcep are merely two aspects of the same phenomenon.
But the mistake was in the assumption. augexcep is independent of ssmpl. It is absolute per aug1.

22 aug1 that have more than 1 aug2:
SELECT aug1,count(distinct aug2),MIN(aug2),MAX(aug2),count(*) FROM parsedinfl GROUP BY aug1 WHERE aug=''a''


SELECT aug1,aug2,count(*),sum(cnt),count(distinct mlemma),MIN(mlemma),MAX(mlemma)  FROM parsedinfl WHERE aug=''a'' GROUP BY aug1,aug2 INTO CURSOR temp4
SELECT * from temp4 WHERE aug1 in (SELECT aug1 FROM temp4 GROUP BY aug1 HAVING count(*)>1)
I created sqlnum=1296 to show the scope of augexcep and the exceptions.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (63, N'semfunc                                                                                                                 ', N'SQLNUM containing semfunc:
SELECT sqlnum,into FROM syntxsql WHERE ''semfunc''$wholesql INTO CURSOR temp1

302report_k_no_semfunc_has_only_kai_de_men_or_clas_c
304neg_elliptical_coordinating_conj_not_main
424gnt_needs_semfunc_as_requredby_reqsemfunc
439b.gntnum,b.lemma,b.report,b.semfunc,a.*
510policy_restricted_attrib_modifiers_of_anarth_pron
684weed_semfunc_in_rsemfunc
689semfunc_mdest_dependent_of_verbtyp_m
701b.bkchapvers,b.gntnum,b.lemma,b.report,b.semfunc,l.*
744semfunc_sothn_must_meet_conditions
745semfunc_mustbe_sothn_because_conditions_are_met
774report_sets_with_reqkaigrp_require_kaigrp_if_sibs
1007b.word,b.report,b.semfunc,a.voic,a.art,a.dfunc,a.*
1039weed_repsemfunc
1040remove_repsemfunc_from_report
1041semfunc_in_repsemfunc_mustbein_semfunc
1042these_lemmas_require_semfunc
1238anarth_particip_rejects_possess_except_arcw
1239particip_usually_does_not_take_gen_except_arcw
1240particip_takes_limited_attrib
1241particip_doesnot_take_first_pos_attrib_J1
1257genitive_obj_subj_goes_on_verbal_noun
1320epexb_musthave_semfunc_ppc__suppl_to_sql1078
1321grel_requires_semfunc
1326subordinator_claus__subordinator_have_same_semfunc
1327chiefpd_should_match_licensed_chiefpp_argument
1346accusative_noun_pronoun_maynotbe_local
1380fragrel_fragrel2_mustmatch_report_semfunc


***************all out of date below
There are 32 sql constraints that use semfunc

1. RDB constraints
a. gnt.report+semfunc is FK to the master lookup.repsemfunc.dbf (with uk=report+semfunc) for gnt.semfunc>'' '' (sqlnum=269)
b. weed repsemfunc (sqlnum=1039)
c. repsemfunc.semfunc is FK to master lookup semfunc.dbf (with uk=semfunc) (sqlnum=1041)
d. weed semfunc (sqlnum=684)
e. gnt.report needs semfunc if report.reqsemfunc=R (sqlnum=424)

report requires semfunc
weed report.reqsemfunc (sqlnum=1040)

grel requiring semfunc (a step up from report requires semfunc) (sqlnum=1321)


2. exempetions (sqlnum=167)
semfunc, like report2 before it, is used as a big switch to signal special requirements or exemptions.
SEMFUNC
semfunc=SALU except from prohibition of noun subject for 1st/2nd person finite verbs.(for claustyp=MFUNC) (sqlnum=167)
SEMFUNC=PRICE exempts the second uncoordinated genitive in sqlnum=173
semfunc=OP excepts epxo in sqlnum=221. It for hfunc=P on adjectives and adverbs.
semfunc=OPC is used to identify the prepositional like function of the CARIN with its genitive.





', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (64, N'review of accents                                                                                                       ', N'The place where the Jun24 2-stage simplified accrul2 process, including the 24 rules and the 48 resolutions, is described is in accrul2.prg

A. Tables and columns
The 24 accent colnam.columns with systcol=ACCENT (plus sylword) occur in 19 tables in 46 table-columns.
SELECT f.filnam,c.* FROM fcolnam f,colnam c WHERE f.colnam=c.colnam AND c.systcol=''ACC'' order by f.filnam,f.colnam,f.filnam
The most important are infl.cacctyp, gnt.accrul,gnt.accrul2,gnt.clitic

infl.accent  (codes, 3)
	A=accute
	C=circumflex
	G=grave
infl.acc1pos n(2)
infl.acc2pos n(2)
infl.cacctyp (codes, 5)
	A=paroxytone (accute penult)
	C=properispomenon (circumflex penult)
	3=proparoxytone (accute antepenult)
	O=oxytone (accute ultima)
	P=perispomenon (circumflex ultima)
infl.sylcnt n(2)
infl.wlen n(2)
parsedinfl.cls (based on inflc) (pattern of LS/) from extract master cls.dbf (no decode needed)
parsedinfl.sylword (extract master=sylword.dbf)
parsedinfl.reces=R
gnt.accrul (accrul.dbf)
gnt.accrul2 (codes)
gnt.clitic
lexeme.clitictyp
However, diacrit6 is a redefine of the last 6 ASCII diacritical codes of gc columns like ntword,lemma,sslemma,lstword,mstword
gc2.dbf also has fgacc1,gacc,gaccpos,gaccpos2

clitics.dbf, enword, clitic,ncstword
clitictyp
nuacc_clitireg
nuacirreg.nuacirreg


utf8.accent [utf8 tables are for autogeneration of utf8 blob infl.mwordu from the FoxPro diacritical codes.
utf8m.accent
utf8pmega2.accent
utf8pmega2.preacc
utf8p.accent

acclemmas.acclemma (the theoretical declensional (class=NOojA) SMN accent lemma of lemmas that are not SMG)
	to serve as anchors for the retentive syllable)

SELECT a.* from gnt a,parsedinfl p, parsedinfl q,infl x,infl y;
	WHERE a.ntword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma AND p.cnt>0 AND a.class$''NOoJA'';
	AND a.lemma=q.lemma AND q.lemml=''L'' AND a.lexart=q.lexart;
	AND a.ntword=x.mword AND a.lemma=y.mword AND x.sylcnt=y.sylcnt
? don''t run this sql above. Takes over 3 minutes.
masters
accrul.dbf for gnt.accrul
acctyps.dbf for accrul.acctyps
diacrit6.dbf decode for the diacritical 6 bytes at the end of the FG and gramcord ASCII coding of utf8 diacritical Greek
diacrit6_xref.dbf
fgacc.dbf for diacrit6.fgacc (which is for any ASCII inflection, e.g. lemma,sslemma,mxlemma,ntword,mword,stdword)
		fgacc is a GRAMCORD nonnoralized micture of accent and breather.

accrul
accrul2
acctyps (clusters of cacctyp)
fgacc
fgacc1
gcacc
gcaccpos
gcaccpos2
preacc

B. Programs
accrul.dbf (populate gnt.accrul,gntaccrul2
infl populate the parsedinfl and infl accent columns, especially the UTF8 mwordu.

C. sqlnum
clitics
870,1,2,3,4,5,6,1352
accent
(873,4,5,6),899,901,907,908,1824,

D. views
see view.dbf
NT_accented_clitics_and_following_word 
accent_corrections_by_FGENTG_to_NU
accent_derivation_rules_distrib 
oxytone_grave_and_second_accent     
tis_distrib  
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (65, N'clitic system                                                                                                           ', N'Clitic is a completed system for the NT, not depending on syntax coding completion.
The population of gnt.clitic is complete for the NT and does not need maintenence.

Every word (class>'' '') in the NT is either
	enclitic: gnt.clitic=E
	proclitic: gnt.clitic=P
	neither: gnt.clitic=N (not actually a clitic, whether a potential or not)
	
The master table for gnt.stword where clitic=E/P is clitics.dbf with UK=clitics.stword
(sqlnum=871 and SELECT * from gnt WHERE clitic$''PE'' AND NOT stword+clitic in (sele stword+clitic FROM clitics)

Lexeme.clitictyp is an unimportant licensing column that identifies lemmas whose inflections may serve as clitics in occurrences in the NT.
clitics.enword is an unimportant clitic word that is the normal clitic form in gnt.stword (but not always):
	SELECT * from clitics WHERE NOT enword+clitic in (sele ntword+clitic FROM gnt)

SELECT lemma,stword,ntword,clitic,count(*),MIN(gntnum),MAX(gntnum) FROM gnt WHERE stword in (sele stword FROM clitics) GROUP BY lemma,stword,ntword,clitic
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (66, N'interrogatives                                                                                                          ', N'There are two types of interrogative clauses (class=f), 1.) main (claustyp=M and mclauftyp$''qxr'', interrogative, exclamation, rhetorical, plus fragments) and 2.) relative-interrogative dependent (claustyp=''Q'', mostly substantival). 
	SELECT class,dfunc,claustyp,mclauftyp,phras2,periodcmpl,count(*),MIN(gntnum) FROM gnt WHERE mclauftyp$''qxr'' GROUP BY phras2,class,dfunc,claustyp,mclauftyp,periodcmpl INTO CURSOR interrogative_main_claus_or_frag_by_class_dfunc_mfclauftyp_fras2)
	(SELECT class,dfunc,claustyp,count(*) FROM gnt WHERE claustyp=''Q'' GROUP BY class,dfunc,claustyp).
	
There are two necessary and sufficient triggers/catalysts within interrogative clauses, 1.) interrogative words (gnt.interrog=I) or 2.) the question mark (gnt.word='';'').

There are two types of interrogative lexemes, 1.) the inherently interrogative (lexeme.interrogat=I) , lexically licensed
	pronouns POIOS, POSOS, POTAPOS
	adverbs POQEN, POSAKIS, POTE, POU, PWS
	particles ARA, LEMA
	conjunctions INATI, POTERON, interrogative TIS
and 2.) the licensed potential interrogative lexemes (lexeme.interrogat=i). 
	particles MJ, MJTI, OU, OUCI
	conjunctions EI, MJPOTE, OUDE
	adverbs OUDEPOTE, OUPO, WS
	
interrogative EI usually has report=''BEI'' or report=''QCONJ'' with semfunc=2SEIF
interrogative negatives usually have report=QNEG, but may have report=''KV''
WS is only used as an interrogative once for PWS in RM10:15.

There are 4 interrogative sqlnum=483, 801, 1121, 1351.
There are 4 columns lexeme.interrogat=I/i and gnt.interrog=IQq and mclauftyp$''qxr'' and claustyp=QCLAU and report=QNEG, QCONJ.
(SELECT class,lemma,count(*) FROM gnt WHERE report=''QCONJ'' GROUP BY class,lemma)
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (67, N'required coordination (kaigrp>0) for most substantival siblings with the same gramatical relation (grel)                ', N'Coordinate Construction Coding Rules
1. kaigrp=gntnum of first conjunct
2. all conjuncts have same head
3. all conjuncts have  same report.kairep even if reports are not all the same (1st rule of kairep); every conjuncts needs kairep.
4. if more than one siblings have the same reqkairep, then all siblings with that reqkairep need kaigrp>0 even if asyndeton

Internal Rules in Report
1. Every kairep = report for one of its members

Most substantival siblings with the same grammatical relation (grel) must be coordinated (kaigrp>0) into a single coordinate construction under one head even if asyndeton (asynd=A) (see sqlnum=1344). Besides the no-siblings (all grel), there are five possible levels of same-grel siblings: unrequired (uncoordinated, syndeton and asyndeton for DD,EPEX,GEN) and required (syndeton and asyndeton for the 19).
1344 is a powerful enforcer of the coordination requirements of a large number of substantival sibling sets.
SELECT acfpair,grel,MIN(kairep),MAX(kairep) FROM report WHERE dfunc=''S'' GROUP BY acfpair,grel INTO CURSOR temp1
There are 25 substantival gramatical relations, but three have no compound siblings (coordination).
And by sqlnum=1344, three (DD,GEN,APP) can occur uncoordinated as siblings without kaigrp. (there are 19 required)


SELECT acfpair,grel,kaigrp,asynd,count(*) FROM gnt WHERE kaigrp>0 AND dfunc=''S'' AND kaigrp<>gntnum GROUP BY acfpair,grel,kaigrp,asynd INTO CURSOR temp2
SELECT acfpair,grel,round(100*sum(IIF(asynd=''S'',cnt,0))/sum(cnt),1) as syndcnt,ROUND(100*sum(IIF(asynd=''A'',cnt,0))/sum(cnt),1) as asynd,sum(cnt) as cnt FROM temp2 GROUP BY acfpair,grel INTO CURSOR temp3

This gives the asyndeton rate (the rate at which the rule is general or absolute) for the 22 grel (19 required and 3 optional).
All of them except OCS and GENOB are 33% or under, with a weithted average of about 10% asyndeton.



acfair		grel                 
  LP			OPN		no siblings           
  LV			OCS                  
  LV			PCS                  
  Lb			THC                  
  Lb			WC                   
  OP		GCM                  
  OP		GENOB                
  OP		OP                   
  OV		DATOB                
  OV		DD			no requirement
  OV		DO                   
  OV		FC			no siblings
  OV		GO                   
  OV		ID                   
  OV		IO                   
  OV		NC                   
  Os		Os			no siblings
  SV			SUBJ                 
  VV			VOC                  
  Zs			APP                  
  Zs			EPEX		no requirement (like DD)
  Zs			GEN		normally coordinated, but exceptionally not required
  Zs			NPEND                
  Zs			SSMOD                
  Zs			TCLF                 


see also syntxovervw.dbf and sqlnum=1344 and colnam.colnam=ASYND and policy.dbf
There is no special attribute for licensing report/grel for the required coordinate constructions because dfunc=S is already adequate with a few provisos.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (68, N'refadv system                                                                                                           ', N'gnt.refadv
report.refadvsw
lexeme.refadvsw (required for MALISTA, OMOIWS, OUTWS, 
	optional for ALLA,DE,EI,KAI,MALLON,MONOS,NUNI,OSOS,OUDE,PERISSOTERWS,PLEISTOS,TE,TOTE
	primarily for KIA,OUTWS,(MALISTA)
	SELECT lemma,acfpair,grel,report,count(*) FROM gnt WHERE refadv>0 GROUP BY lemma,acfpair,grel,report


constraints
508 lexeme_or_report_requires_occurrence_tohave_refadv
752	hdptr_points_forward_for_report_ALS
753 refadv_points_back_except_outws     
1077 refadv_mustbe_licencedby_refadvsw_in_report_lexeme

refadv is primarily for report=''ALSxx'' OUTWS, OMOIWS, MALISTA
SELECT a.acfpair,a.grel,a.report,r.refadvsw,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.refadv>0 GROUP BY a.acfpair,a.grel,a.report,r.refadvsw
SELECT a.gntnum2,b.gntnum2,c.gntnum2, a.word,b.word,c.* from gnt a,gnt b,gnt c WHERE a.gntnum=c.hdptr AND b.gntnum=c.refadv INTO CURSOR refseq
SELECT a.acfpair,a.grel,a.report,r.refadvsw,a.lemma,l.refadvsw,count(*) FROM gnt a,report r,lexeme l WHERE a.lemma=l.lemma AND a.report=r.report AND a.refadv>0 GROUP BY a.acfpair,a.grel,a.report,r.refadvsw,a.lemma,l.refadvsw INTO CURSOR refdistrib

All of the ALS sequences with KAI are simple and work similar to the conjunctive counterpart, a binary join,
	only refadv is the backward pointer to the previous adverbial conjunct (sqlnum=752),
	whereas kaigrp is a group attribute joining multiple conjuncts and has no backward or forward pointer.
	hdptr points forward (sqlnum=753)
	The use of KAI is totally simplified into 4 grel: SELECT dfunc,grel,count(*) FROM gnt WHERE lemma=''KAI '' GROUP BY dfunc,grel
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (69, N'compare fpair,acfpair,husc,dusc,uscpair,structyp,hfuncderiv3                                                            ', N'5Apr17
At an earlier point the five use comparison attributes LXCAT, DFUNC, REPHFUNC, DHCFUNC, NHCFUNC had been combined into STRUCTYP. Then I realized that REPHFUNC was part of the dependent component (as part of acfpair), not of the head component, (and that hfuncset=dhcfunc+nhcfunc referred to the head component), and that therefore lxstructyp has only three components, lxcat, acfpair and hfuncset. These correspond to the three methods of naming structures, after 1.) the class, 2.) the head component function in its matrix down toward the dependent component, and 3.) the dependent component function in the structure. These are component functions within structures and matrixes, not merely head-dependent word pair relations.

For a human grasp of the independent structure, units (and sections) are best, but for grammatical relations (function) components are the best for all structures. Structyp identifies the three most important basic typing facts of every structure, both as a head component and a dependent component (whether independent, terminal, medial or isolated).

***************
Sandwiched between every head-dependent pair of words is a head component function and dependent function (fpair/acfpair). The head and dependent words each have a lexical category. The heart of GNTGC is to compare lexical category with functional category (use). Since there are two functions, head and dependent, there are two uses (dus and ihus). These pairs of lexical and functional categories form a chain of four categories: head lexical category (gnt.hlxcat), dependent external head component function (gnt.rephfunc), dependent function (gnt.dfunc), and dependent lexical category (gnt.lxcat). Independent words do not have any real hlxcat or rephfunc. Medial words are both dependent and head. Tracking the lexical categories of their dependents is not usually useful, but tracking their head component functions (hcfuncset) is useful because ordinarily there is only one, or at most two. Grammatical relations (report,hgrel,grel,grel1) are children of fpair/acfpair.
Chain of categories: 1 hlxcat, 2 rephfunc, 3 dfunc, 4 lxcat, 5 (dhcfunc-nhcfunc):
The first four categories are in one head-dependent pair. And in fact this pair also includes the dfunc of the dependent function of the head (0 adfunc).
The final chain including 5 could be for a chain of three ranks, but generally it is for a dependent structure.

The following 9 tables (and concepts) are just sequential subsets of the chain of three categories.
fpair/acfpair 23 (an attribute of a single head-dependent pair: hd)
ihus (12, or 45) (conceived as an attribute of a single head-dependent pair: lh) 
dus (34) (an attribute of a single head-dependent pair: ld)
threecat 234 (an attribute of a single head-dependent pair: hdl)
hfuncderiv3: 01234 (an attribute of a single head-dependent pair: dlhdl)
uspair 345 (conceived as an attribute of a single head-dependent pair: dlh)
hcfuncset (55 dhcfunc-nhcfunc: h)
lxstructyp 2345 (an attribute of a structure:hdlh)
Note that in spite of the 5 or 6 or even 7 categories and the double names (rephfunc/dhcfunc-nhcfunc), there are only three basic categories: lexical, dependent functional and head component functional. And threecat and uspair (which could also be called threecat) both contain all three categories. The difference is that in uspair the dhcfunc-nhcfunc belongs to the lxcat, whereas in threecat the rephfunc belongs to the hlxcat, not to the dependent lxcat.

parent-child tables:
dh: fpair-report, acfpair-report, fpair-hgrel, acfpair-hgrel, fpair-threecat, acfpair-threecat, fpair-lxstructyp, acfpair-lxstructyp
dl: dus-uspair, dus-threecat, dus-lxstructyp
hl: ihus-uspair, ihus-lxstructyp
hdl: threecat-lxstructyp
dlh: uspair-lxstructyp



', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (70, N'summary of validation constraint SQL''s (tucked in various places)                                                       ', N'SELECT b.filnam,a.* from colnam a,fcolnam b WHERE a.colnam=b.colnam AND  (''SQL''$UPPER(a.longname) OR ''SQL''$UPPER(longname)) AND a.coltyp=''M'' ORDER BY b.filnam,b.colnam

Validation sqls
Major
syntxsql.wholesql
DO uk.prg (not stored)
DO refcmpl.prg
DO refclass.prg
DO autoosrcptr.prg
DO refrel.prg
DO discrptr.prg
DO repderiv/repderiv2
cnstpmast.regensql
redund.sql
tocprgs.tocprg
pcfcolnam.pcfsql

Medium
cnt.wholesql
fkeys.fkeysql (from fkey.prg)(now eliminated)

Minor
nonnorm.nnsql
studies2.sql


Other sqls
views, distrib', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (72, N'valid values and foreign key validation                                                                                 ', N'Valid values and integrity and identification of UK''s and FK''s are the basic requirements of an internally consistent RDB.
There are two levels of valid values validation: table and system (particular fkey and anclins).
Level 1: table level: uk.dbf, ukcolnam.dbf, fcolnam.filuk,fcolnam.emptyval
Level 2: system level: foreign keys, valid values, column/fcolnam types (vvtype,acoltype),anclin

Rule 1: every column except reusable with vvtype=R has a  valid value source 
1 Parent tables with vvtype=PSTQ with child columns vvtype pstq (colnam.vvsourcfil)
2 one table columns vvtype=UO (colnam.vvsourcfil)
3. codes.dbf is parent vvtype=C
4. self defining logical columns vvtype=N (vvsourcfil) L
Rule 2 every table has a unique 1-col unconditional basic UK (ukcolnam.basicuk=B/b
Rule 3 every table has a unique 1-col file order UK (filnam.filordcol)
Rule 4 every multi-col UK is in dualuk as well as the basic  UK.dbf, ukcolnam.dbf
Rule 5 every alias is marked with colnam.acctype and is part of the valid values validation.
Rule 6 Every UK is validated

Level 2 involves the fact that there are three kinds of columns, 1.) multi-table columns with the same meaning and values in the tables, 2.) 1-table columns and 3.) reusable. These are tracked via vvtype, which is a type for fcolnam and colnam.
13% are in code tables (C), 10% are parent (PST). 3% are unkeyed source (Q), and 30% are children (pstq). 2% take values from column name (N). 
20% are 1-table (OU).
25% are reusable (R). 
These percentages are in terms of fcolnam
SELECT vvtype,COUNT(*),round(COUNT(*)/28.13,1) as pct FROM fcolnam GROUP BY vvtype INTO CURSOR temp1
see vvtype.dbf

However, from the column perspective the percentages are quite different
Parent-child: 21%
Source-child: 6%
Codes and column names: 23%
One-table: 46% (64% of columns are 1-table if the 1-table codes and name columns are included)
Reusable: 3%

Rule 1 Every parent-child FK relation (with parent  for every non-empty FK) is in FKEY1COL with sgl FK
Rule 2 Every parent-child multi-col FK relation (with parent for every non-empty FK) is in dualfkey/dualfkeym
Rule 3 Every valid value (not rusable) is validated.


The big idea is that columns have meaning and valid values in the system as a whole and not merely per table as with reusable columns. Reusable column occurs in more than one table but the values are uncoordinated, and there is no system-wide meaning source for the column values. For example the label and ordering columns for two files might both be descr and roword, but the values of the one table are not derived from the values of the other.

Valid values focuses on making sure that the values of the children come from their parent, source and code tables. The columns and columns in files (fcolnam) are specifically typed with colnam.coltyp2/vvacoltype and fcolnam.vvtype/acoltyp to help this process. Then foreign keys in fkey1col.dbf and dualfkey.dbf are built on those types and table-table relations and the UK of the parents.
There are three factors that complicate the UK and valid values validation process, multicolumn keys and aliases and subset tables. 1.) multi-column UK and FK, 2.) alias parents, 3.) non-unique valid value sources vvtype=Q, 4.) conditional UK as parents vvtype=T, 5.) codes.dbf as the valid value parent.

There are many, many multicolumn keys and foreign keys in the system. The primary validation of all such possibilities is of a nearly impossible complexity, especially in a rapidly developing system such as GNTGC has been for 8 years. The policy method for axing this complexity is to require all tables to have a 1-column basic UK (sqlnum=1506)
SELECT filnam FROM ukcolnam GROUP BY filnam HAVING max(basicuk)='' ''
SELECT b.filnam FROM ukcolnam b,uk a WHERE b.basicuk>'' '' AND a.filnam=b.filnam AND a.uknum=b.uknum GROUP BY b.filnam HAVING count(*)>1 OR MAX(b.compord)>0 OR NOT EMPTY(MAX(a.ukwhere))
After the relations between parent and child are traced via FK, then only the dualuk/dualfkey(now eliminated) tables are produced to "track" the multi-column name relations. (Of cource the multi-column UK are already traced in UK). The basic table for all the parent-child table relations via their 1-col foreign keys, whether same-name or alias, is fkey1col.dbf. This is the basis for dualuk,dualfkey,inheritcol,anclins,ancpair,gramtag and others.

Many columns have valid value parents in the form of a colnam alias, where the FK of the child is an alias of the UK of the parant, not using the same column names. These relations are identified via acoltype independently of vvtype and coltyp2. See vvmalias and vvsourcfil.





colnam.VVMALIAS valid value master (parent) colnam in vvsourcfil (alias of child with coltyp2=FKA [alias.vvmalias, vvmalias.vvmalias]
colnam.VVMAFILNAM valid value master filnam of alias 

colnam.VVSOURCFIL valid value master file

colnam.VVCCFILNAM  valid value complete child filnam in which all valid values of this column occur

ukcolnam.UKSOURC this colnam-filnam-uknum contains the original complete valid values of this col
fcolnam.vvparent valid value parent   
	(ukcolnam.uksourc is a straight reflection of colnam.vvsourcfil)
	sele * from ukcolnam where uksourc=''U''


fcolnam.VVTYPE (vvtype.dbf)
fcolnam.ACOLTYPE
colnam.coltyp2
colnam.VVACOLTYPE (vvacoltype.dbf)
vvsscope.prg


SELECT a.filnam,b.* from fcolnam a,colnam b WHERE a.colnam=b.colnam AND a.colnam=''VV'' ORDER BY b.colnam

vvtype_deriv
coltyp2


*******************
5Dec17
The valid values of filnam-colnam are determined by vvtype, coltyp2, acoltype supported by colnam, fcolnam, ukcolnam, uk.
The first rule of valid values is that every table needs one and only one short 1-col UK. Multi-column UKs are equivalenced to basic UKs. 
Each table also has a unique primary UK, but that may be multi-column or long, not necessarily the same as the basic uk.
The primary key tends to be the human meaning and the table ordering factor.

Column types:
Parent sources
I. parent-source (relate directly to foreign keys)
	vvtype=P primary 1-col uk parent
	vvtype=S secondary 1-col UK parent
	vvtype=T subset 1-col UK parent
	vvtype=Q non-UK parent source for children/foreign keys of the same colnam in different filnam
2. 1-table (no foreign keys)
	vvtype=U UK of a table with no foreign keys under this colnam
	vvtype=O non-UK with other table containing this colnam
3. foreign keys (relate directly to parent-source master)
	vvtype=p/s/t/q These foreign keys 	must all match a unique master source of the same colnam in the mater table where it is UK.
	vvtype=C The source of these foreign keys is codes.dbf
	vvtype=N this self-defining column only contains the first letter of the colnam (essentially a true/false variant) as the valid value.
4. reusable colnam (neither source nor foreign key nor 1-table)
	vvtype=R This colnam is reused in more than one table. The values may or may not be the same
				but there is no parent-child coordination between the values.
				They may be UK. They are generally self-defining, like English descriptions or sequence numbers.
	
In addition to the direct parent-child relations where the same colnam is used in the parent and child table, 
	colnam-aliases constitute a second, parallel parent-child relation between two different colnam, usually in two different filnam.
Significntly, the parent source files are often vvtype=U/O/R, keys on tables that cannot be parent source tables via the direct colnam.
	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (73, N'diacritical indicators (3 sets)                                                                                         ', N'Diacrticial marks (including upper case) occur in three places, in the individual letter and in the original Gramcord and in the GNTGC word.
Diacrit6 is a wierd, counterintuitive table because it groups(redefines) the last 6 bytes of mword (for GNT,ntword,lemma etc with colwid=26) , and for gc2.lemma1,
	(but diacrit6 only identifies 6 of the 9 diacritical attributes. the other 3 are ientified by lower case in the word.)
	but the 6 column names in diacrit6.dbf are only used in gc2, which only matches on gc2,lemma1
Althouh diacrit6 validates the 6 gc2 diacritical attributes of infl.mword in 2 syntxsqls, mword does not occur in gc2 except for lemma1,
	which Gramcord template was the original pattern for constructing mword=ntword with the 10 diacritical attributes packed into the spelling.
Diacrit_xref is an xref between diacrit6 (gc2) and the equivalent 10 diacritical attributes in infl. (It is never used by syntxsql for validation}
(It can be reconstructed by an extract from gc2 and infl here gnt.seq=gc2.seq)

	Unicode (per letter)	Gramcord		GNTGC (per word) outdated now in infl
	in UTF8.dbf			in GC2.dbf		in GNT.dbf
1	ACCENT			GCACC (GC2,CODES)								FGACC (XREF,DIACRIT,FGACC) (gcacc<>ffg for crassis, 1 word-2 words=GCrows)
																				ACCENT (INFL, XREF (gcacc an fcacc combine ACCENT and BREATHER)
1a	BREATHER 		(GC2,INFL,XREF)										BREATHER (GC2,INFL,XREF)
2						GCACCPOS (GC2,DIACRIT,XREF,CODES)			ACC1POS (INFL, XREF)
3	UPPER			CAP (GC2,XREF)							UPPER (INFL,GNT, DIACRIT6,XREF)
4						GCACCPOS2 (GC2,DIACRIT,XREF,CODES)		ACC2POS (INFL, XREF)
5						GCELISION (GC2, DIACRIT,XREF)					ELISION (INFL, XREF)
6						GCCRASIS (DIACRIT)								CRASIS  (INFL)
																				=1/2 (the first word is T/K and the second starts with A or OU and has the breather)
																				althouh codes for the  2 differ the values are 1-1 and they could be collapsed into one colnam
																				since the crasis attribute 
7	DIERESIS			DIAERPOS(INFL, XREF)								DIERPOS (INFL, XREF)
8	IOTASUB			ISUBPOS (GC2,ISUBPOS,XREF)						IOTASPOS1 (INFL,XREF)
9						ISUBPOS2 (GC2,XREF)								IOTASPOS2 (INFL,XREF)
The rough breather is packed into Gramcord''s gc2.gcacc but not the distinction between smooth breather and no breather.
The cross reference between the Gramcord word and the GNTGC word is supposed to be in diacrit_xref,
but it does not function for crasis,
	storing some attributes in the first word that actually belonged to the second word.
Even worse, the two sets cannot be cross referenced with respect to the breather because Gramcord breather info in gcacc is defective.
GNTGC uses the 20-6 inflectional format to store Roman representations of the Greek word (FoxPro cannot do Unicode).
All 8 lemmas plus the standard and contextual inflection of the word use this format.
The first 20 are for the spelling of the word and the attributes 7,8,9, dieresis and iota subscript.
The method of embedding these in the 20 orthographic bytes is lower case.
This is possible since diaeresis is only i/u and iota subscript is only a/j/w. (see the tables gclet and utf8).
The formatting section of the 20-6 inflectional format is 6 bytes. It contains the other 8 attributes in Gramcord format.
See redefines and diacrit.dbf
1 breathacc1 is the same as acc.-gcacc
2 accpos1let is the same as accpos.->gcaccpos
3 upper
4 elsionlet is the same as elispos
5 accpos2let is the same as accupos2
6 mcrasis is the same as typ2=C/D
The breather position, (attribute 6 in the top list) and even the difference between smooth breather and no breather, is not coded in Gramcord.




	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (75, N'Changes from Gramcord to FGEGNT                                                                                         ', N'SELECT g.gcchang,c.descr100,count(*),count(distinct b.lemma) FROM gc2 a,gnt b, gramcord_chang g,codes c WHERE g.gcchang=c.code AND c.colnam=''GCCHANG'' AND a.seq=b.seq AND b.gntnum=g.gntnum GROUP BY g.gcchang,c.descr100 INTO CURSOR gramcord_chang_distrib
The majority of changes are to class (in the creation of a lexical class)
The next biggest set of changes were to lemmas.

SELECT a.gramclas1,b.class,count(*),count(distinct b.lemma) FROM gc2 a,gnt b, gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum and g.gcchang=''C'' GROUP BY a.gramclas1,b.class INTO CURSOR class_chang_distrib
95 nouns were changed to adjectives (nomen) based on form class. 40 adverbs were changed to adjective. 18 lemmas were switched between adverb and improper preposition. Returning KAI from adverb to conjunction accounted for the largest number of class changes.


SELECT a.gramclas1,b.class,count(*),count(distinct b.lemma),MIN(a.lemma1+b.lemma),MAX(a.lemma1+b.lemma) FROM gc2 a,gnt b, gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum and g.gcchang=''L'' GROUP BY a.gramclas1,b.class INTO CURSOR lemclass_chang_distrib
The largest number of verb lemma changes came from separating out the comparative and superlative from the positive.
These were considered different lexemes so that they could have their own trunk and declension.


sele seq,substr(pars71,2,1) as voic from gc2 where gramclas1=''V'' into cursor temp1
 SELECT a.voic,b.voic,count(*),count(distinct b.lemma) FROM temp1 a,gnt b, gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum and g.gcchang=''P'' and a.voic<>b.voic GROUP BY a.voic,b.voic INTO CURSOR voic_chang_distrib
*210 of the 256 parsing changes were voice changes, mostly from middle to passive on 16 verbs.
The rest are mostly gender or case changes (nom/accus) where the inflection is ambiguous.

The forth set of changes were to person in AUTOS to make it personal.
SELECT a.gramclas1,b.class,count(*),count(distinct b.lemma),MIN(a.lemma1+b.lemma),MAX(a.lemma1+b.lemma) FROM gc2 a,gnt b, gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum and g.gcchang=''L'' GROUP BY a.gramclas1,b.class INTO CURSOR lemclass_chang_distrib

SELECT chrtran(a.fgacc1,''012356789'','' AGC AGC '') as acc2,c.accent FROM gc2 a,gnt b,infl c,gramcord_chang g where b.ntword=c.mword AND a.seq=b.seq AND b.gntnum=g.gntnum and g.gcchang=''D'' into cursor temp1
sele acc2,accent,count(*) from temp1 group by acc2,accent into cursor accentchange
The majority of diacritical changes are involve the grave and accute, often when NU changed punctuation from an earlier edition.

Of particular interest are the 18 changes to TIS:
SELECT b.bkchapvers,a.*,b.ntword,b.lemma,g.lemma1 FROM gramcord_chang a,gnt b,gc2 g WHERE g.seq=b.seq AND a.gntnum=b.gntnum AND b.lemma=''TIS ''

Also of particular interest are the 7 words that GNTGC considered mistaken in NU accents.
SELECT ntword,* from gramcord_chang a,gnt b WHERE a.gntnum=b.gntnum AND a.errororig=''N''
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (76, N'predicate position                                                                                                      ', N'Predicate position is primarily a position of the predicate adjective (class=J/o/p) with respect to the subject and its article in a verbless link clause: PAS,ASP.
(SELECT class,grel,report,count(*),count(distinct lemma) FROM gnt WHERE acfpair=''RV'' and hdptr in (sele a.gntnum FROM gnt a,gnt b WHERE a.ellips>'' '' AND a.gntnum=b.hdptr AND b.report=''SUBJ'') GROUP BY class,grel,report)
However 10 adjective or adjectival pronoun lexemes default to attributive function in the predicate position, not to predicate function. Ironically the predicate position attributive lexemes default to a non-predicate function. The predicate adjective is asserted/predicated. The attributive adjective (in predicate position) is assumed in a clause or VP that makes a different assertion/predication. The attributive or predicate function of the adjective/pronoun with anarthrous noun/substantival is syntactically ambiguous.


Predicate function (acfpair=RV)
	adjtyp.adjtyp=p/e
	report.adjtyp=p/e
	predtyp_lem_adjtyp=p/e

Predicate position attributive (acfpair=Js)
	adjtyp.adjtyp=P	
	report.adjtyp=P (confined to report=JPPO1,JPPO2)
	predtyp_lem_adjtyp.adjtyp=P.

	lexeme.predpos=P
	(lexeme.pronadj=q)
	(lexeme.prontyp=D)

	aphmtyp.aphmtyp=P
	aphmtyppos.aphmtyp=P

	aphmtyppos.aphmtyppos=P/p 
	report.aphmtyppos=P/p (confined to report=JPPO1,JPPO2 with rare exceptions JPPOX, JRAX,JPRPX,JPAX,JPPAX, 19 occurrences)
	asctyp.aphmtyppos=P/p
	gnt.aphmtyppos=P/p

(Predicate type, predtyp.predtyp, report.predtyp, predtyp2.predtyp2,gnt.chiefpd,artpns,artsubj,pnspron,subjpron do not identify or correlate with predicate position attributive.) Predicate position attributives are not licensed in the lxrepdtrm.dbf system, which is functional, not positional. No attributive, let alone predicate position, has lexeme.jsubst=S or lexeme.cmpr=C/S.



Predicate position attributive of an articular head is one of the 7 adjective types in the master adjtyp.dbf (adjtyp is a functional, not lexical category).
Predicate position attributive is determined functionally (report.adjtyp=P, a necessary and sufficient condition).
It is also licensed lexically (lexeme.predpos=''P'' a necessary but not sufficient condition).

Five adjectives and five adjectival pronouns are licensed by lexeme.predpos=P to take a predicate position.
All five predicate position attributives that are lexically adjectives (lexeme.predpos=P and lxclass=J) are quantitative (lexeme.pronadj=q), but some quantitative adjectives are not predicate position attributives.
Three of the predicate position attributives (the most important, EKEINOS, OUTOS, and TADE) that are lexically pronouns(lexeme.predpos=P and lxclass=o) are demonstrative (lexeme.prontyp=D), but two are not and some demonstratives are not predicate position attributives. All demonstratives are determinants (lexeme.determ=G/S).
These same ten lexemes are alternately licensed by predtyp_lem_adjtyp.dbf
Predtyp_lem_adjtyp.dbf gives more info than lexeme.predypt because it also lists the alternative adjective types that those ten lexemes are licensied to assume.


TOIOUTOS is only predicate position attributive once but otherwise a normal adjective.
MONOS is a switch hitter between predicate and attributive position and even takes predicate function.
None of the other 8 ever takes predicate function (adjtyp=e/p, acfpair=RV). They are lexically attributive (acfpair=Js if adjectival).
O AUTOS has two regular adjective types, and articular phrase positions: predicate and attributive positions, with two different meanings (ITSELF, SAME)
AMFOTEROS, EKEINOS, OLOS, OUTOS, TADE never take the attributive position (adjtyp=J).
But PAS/APAS  (8 out of 362, 1 out of 4) can exceptionally take an attributive position besides the regular predicate position.
Most of the 10 can also modify an anarthrous head (adjtyp=N), but not EKEINOS
All 10 could theoretically be substantival.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (77, N'tocoutlin                                                                                                               ', N'First written 3Feb14
Purpose of the TOC outline. This is the table of contents for the GNTGC ebook. It organizes the information of ebook. It is the gateway to the constructions. It is the center of the user interface for GNTGC. Hopefully it will also organize the articles, lexicon, dictionary, paradigms, policies, enforced rules of syntxsql, secioning, sentence and structure diagrams, etc. The population of the tocoutlin rows is not just a technical fill work. The exercise of organizing the GNT attributes forces clarity and improvements on the attributes. The organization of reports in tocoutlin forced a number of imporvements in the reports, making the decision trees simpler and more transparent and consistent and rational. It had an effect on the reports similar to the effects of repderiv/2.prg on reports.

The four attribute/column pillars/foundations of the TOC system are tocoutlin.outdescr-order1-order2, tocoutlin.const, tocoutlin.colnam-val1, and constgntnum.const-gntnum-senp (TOC entry, construction, construction attribute, GNT occurrence), and the four main files are gnt.dbf, tocoutlin.dbf, constgntnum.dbf and the attribute master tocfcolsql.
Constgntnum is the crossreference between the construction TOC entries in tocoutlin and the construction sentences and bkchapvers occurrences in gnt.dbf. 
Tocfcolsql is the master for the attributes colnam-val1.
The other tables: tocpath,tocpair,tocstat,tocfind,tocfcolconst, merely serve the display, organization and navigation of the four foundations in tocoutlin.
The plan, after getting a number of regular existing attributes operational in the tocoutlin display system,  is to introduce a table of arbitrary construction attributes (const1.val1, tocfcolsql.filnam=const1) that will have their own val1 that will connect/mediate the TOC outline entries with GNT construction occurrences. This will make the connection between constructions, the outline and the GNT occurrences a flexible tool to introduce any kind of construction, even ones that do not have normal syntactical attributes with a master table or codes.


Tables of the TOC outline
1.	tocoutlin.dbf contains the indented TOC entries (outdescr) and constructions (const) 
		and entry-defining attributes (filnam-colnam-val2)
		to connect GNT attribute values with TOC rows and const with both via the cross-referenced (constgntnum.dbf.)
	It uses FoxPro browser in the command window environment 
		to simulate a TOC/directory as a crude prototype for how the real user interface will operate.
	It is maintained by manual insertions and by tocoutlin.prg and order1.prg
	Its run is prepared by tocfkey to initialize the fkeys.
	The TOC outline is navigated by fkey1-8. which run toc1,toc2,...toc8.prg.
	The navigation of outlin and expansion and contraction is somewhat like the manipulation of a file directory.
	The restriction on its rows are governed by tocstat.dbf.
	The TOC path to the current cursor entry(selected row) in tocoutline is displayed by tocpath.dbf.
	A special feature of the two UK of tocoutlin (order1,order2) is that both are temporary. The table has no permanent UK.
	Currently outdescr still happens to be a UK, but there is no guarantee that that will last. descr is certainly not a UK.
	Tocpair.dbf relates every superior-subordinate pair of rows in tocoutlin. 
	It is analogous to hierpair and the proximal hierarchy of NT words in the tree diagram.
2.	constgntnum.dbf is the const-gntnum cross-reference between the constructions in tocoutlin, and the occurrences in gnt.
	It is autogenerated every run of constgntnum.prg
	It is used for the construction occurance picklist (fk10,11,12) to display constructions in GNT.
	tocoutlin.outdescr is simultaneously the description of the outnum and the TOC entry.
	the constgntnum.gntnum pointer links the construction to the NT sentence/bkchapvers in gnt.
3.	tocfcolconst.dbf cross reference between tocoutlin colnam.val1 and const. generated by tocfcolconst.prg. 
4.	Tocpair.dbf relates every superior-subordinate pair of rows in tocoutlin. 
	It is analogous to hierpair and the proximal hierarchy of NT words in the tree diagram.
	It is autogenerated by order1.prg
	Its only current used in the construction of tocpath (critical) but will probably have other uses.
5.	tocpath.dbf is a simultaneously maintained display of the TOC hierarchal path of the cursor-selected row in tocoutlin.
	Its purpose is to orientate the TOCoutlin reader when down in the lower indent levels
		or when the rows are restricted by the select block or the indent restriction.
	It is autogenerated by order1.prg from tocpair.dbf
6.	tocstat.dbf. governs the select block and the indent restriction on the display and manipulation of tocoutlin.dbf
	It is used by fkeys 1,2,3,4. It is set by fkeys 5,7 and cleared by fkey6.
7.	tocfind.dbf temporary input for function key 8 (the find string to search the tocoutlin.outdescr (used by toc8.prg, toc9.prg)
8.	tocfcolsql.dbf (the master table for tocoutlin.filnam+tocoutlin.colnam. It contrains the fcolcntsql to generate tocoutlin.cnt)
	It is used by constgntnum.prg to generate cnstgntnum.dbf
	Each row with filnam<>GNT must contain the contributing sql in consstl.cnstsql1
	(used for the attribute track picklist in tocoutlin ctrl-F1)
	UK=colnam
9	const.dbf (a mere extract master containing one column for regular RDB), not used.
Programs of the TOC outline
1.	tocoutlin.prg populates columns (indented outdescr,order2,order3) of tocoutlin.dbf
2.	order1.prg populates columns order2, order1, order2h, order2n, order2p, order2eb, order2d1 
	It clears the select block and indent restriction of tocstat.dbf.
	It autogenerates tocpath.dbf and tocpair.dbf
	It validates UK''s order2,order1 and that every filnam-colnam-val1 has a unique const.
3.	constgntnum.prg autogenerates constgntnum.dbf
	It autopopulates tocoutlin.cnt
4.	tocfkey.prg initiates the f-keys
	It clears tocstat.dbf.
	It opens tocoutlin and tocpath and orders and displays them
5. 	on key label f1 do toc1 &&cursor down (same indent level)within the head block
	on key label f2 do toc2	&&cursor up (same indentlevel) within the head block
	on key label f3 do toc3	&&cursor down-right to the first dependent entry
	on key label f4 do toc4	&&cursor up-left to the head(parent) entry
	on key label f5 do toc5	&&set select block in tocstat.dbf
	on key label f6 do toc6	&&clear select block and indent restriction in tocstat.dbf
	on key label f7 do toc7	&&set indent restriction in tocstat.dbf
	ON KEY LABEL f8 do toc8 &&find test strings in tocoutlin.
	ON KEY LABEL f9 DO toc9 &&display construction list for the construction.
6.	tocfcolconst.prg to maintain tocfcolconst.dbf for the TOC attribute track.


', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (78, N'gnt1 RDB project (programmed, but not yet impmlemented)                                                                 ', N'
Input
GNTNUM3
	gntnum3.punctuat = gnt.word if punct, otherewise =W if gntword is not punct










************
2Sep15 I started over with the explanation. So all below is older.

Input: gnt (rows and columns), gnt1 (columns), gntnum3 (rows and columns)
Output: gnt, gnt1, gntnum3










Old gnt (all columns and rows and punctuation including redundant) temp, not in RDB,
	maintenance and validations.
gnt1.dbf (the RDB with filnam and colnam, no punctuation rows)  the delivery GNT.dbf
	(columns are maintained parallel with changes in gnt.dbf
	(but values, rows and content are never maintained. only extracted.)
	(the rows are repopulated from old gnt every run of syntxsql1.prg, some rows are populated (fluid).
gntnum3.dbf -- the sequential structure integrating word and punctuation rows. UK=rn, gntnum3, gntnum

	The columns of gnt1+gnt2+gntnum3 always must equal the columns of gnt.dbf
	with no redundancy except gntnum
rn, gntnum,gntnum3,seq,bkchapvers,tgntnum are in gnt,gntnum3
gntnum,gntnum2 are in gnt,gnt1


When syntxsql1.dbf runs, the old gnt.dbf is disassembled and reassembled into the new gnt.dbf with the same rows and columns but different value content.
The colnam from old gnt whose word values are to be saved/transferred into the new gnt are recorded in gnt1.dbf.  All other columns will be lost and recreated.
The punctuation and row order is in gntnum3.dbf


gnt1.dbf is the caryover column templat from old gnt to new gnt. 
when a new column is added to gnt, it must be added to gnt1 in parallel or else the contents will be lost.




The plan is for gnt1.dbf (with 50 less columns) and gntnum3.dbf to replace gnt.dbf in the permant GNTGC flinam.dbf,
	and relegate gnt.dbf to a temporary table whose 50 columns do not need to be validated and related in the RDB.
This will take out a lot of parent-child relations that burdon the foreign key relations and RDB format in pcfcolnam.
The innerds are programmed and lying dormant, waiting to be activated when the gnt1 RDB project is resumed.


Extracts from syntxsql1.dbf

*****main part: reconstitute the test gnt2, after reconstituting gnt1

SELECT * from gnt WHERE NOT rn in (sele rn FROM gntnum3) INTO dbf tempdbf1
IF RECCOUNT()>0  && a new word row has been inserted into gnt.dbf
	SELECT rn FROM gnt GROUP BY rn HAVING count(*)>1 INTO CURSOR error1
	IF RECCOUNT()>0
		WAIT WINDOW ''rn is not unique in new gnt''
		RETURN
	ENDIF
	SELECT gntnum FROM gnt GROUP BY gntnum HAVING count(*)>1 INTO CURSOR error2
	IF RECCOUNT()>0
		WAIT WINDOW ''gntnum is not unique in new gnt''
		RETURN
	ENDIF
	
	SELECT * from gntnum3 INTO dbf tempdbf1a
	APPEND FROM tempdbf1
	SELECT * from tempdbf1a ORDER BY rn INTO dbf gntnum3
	replace ALL gntnum3 WITH RECNO()
	replace tgntnum WITH 0 FOR gntnum<400000 AND tgntnum>0
	replace punctuat WITH ''W'' FOR seq=0 AND EMPTY(punctuat)
*	unfinished: need more work to move punctuat if elliptical row disturbed that.
ENDIF
SELECT * from gntnum3 WHERE NOT STR(gntnum3,6)+STR(rn,7)+STR(gntnum,6)+STR(seq,6)+bkchapvers+STR(tgntnum,6) in ;
	(sele STR(gntnum3,6)+STR(rn,7)+STR(gntnum,6)+STR(seq,6)+bkchapvers+STR(tgntnum,6) FROM gnt) INTO CURSOR notingnt
IF RECCOUNT()>0
	WAIT WINDOW ''gnt does not match gntnum3.dbf''
	RETURN
ENDIF

*routine to create gnt1
SELECT * from gnt WHERE class>'' '' ORDER BY rn INTO dbf tempdbf1 &&gnt
replace ALL gntnum2 WITH RECNO()
sele gnt1
ZAP
append from tempdbf1 &&&&& gnt1.dbf =gnt.dbf with less columns but same rows.
sele b.mword,b.pars7,b.sslemma,b.class,b.lxclass,b.tens,b.voic,b.mood,b.pers,;
	b.numb,b.gend,b.case,SUBSTR(b.lemma,23,1) as upper,b.lemma,b.lexart,b.ssart,;
	a.lxcat,c.attrscale,d.mword as stword ;
	from parsedinfl b,lxclass a,class c,parsedinfl d where b.class=c.class and a.lxclass=b.lxclass ;
	and b.stdm$''SR2CI'' and b.mlemma=d.mlemma and b.mart=d.mart and b.pars7=d.pars7 and d.stdm$''SD'';
	into cursor temp1
sele g.bkchapvers,g.gntnum3,g.seq,g.rn,g.tgntnum,	iif(empty(a.ellips),;
	left(a.ntword,20),PADL(''(''+ALLTRIM(LEFT(ntword,20))+'')'',20)) as word,0000 as sen,;
	b.class,b.lxclass,b.tens,b.voic,b.mood,b.pers,b.numb,b.gend,b.case,;
	b.upper,b.lemma,b.lexart,b.ssart,b.lxcat,b.attrscale,b.stword,p.bk,a.*;
	from gnt1 a, temp1 b, gntnum3 g,book p where LEFT(g.bkchapvers,2)=p.bkabbrev1 ;
	and a.gntnum=g.gntnum and a.ntword=b.mword ;
	and a.pars7=b.pars7 and a.sslemma=b.sslemma order by g.rn ;
	into dbf tempdbf1c &&gnt1
SELECT a.*,padr(punctuat,20) as word,b.bk,b.senp,b.period,periodcmpl,refcmpl,b.is,b.unit,b.sect,b.senpq ;
	FROM gntnum3 a,tempdbf1c b WHERE a.gntnump=b.gntnum INTO dbf tempdbf1b && punctuation rows
select tempdbf1c
append from tempdbf1b 
SELECT * from tempdbf1c ORDER BY gntnum3 INTO dbf tempdbf1e &&gnt
sele gnt
zap
append from tempdbf1e &&gnt is created

****************
SELECT * from gnt WHERE class>'' '' INTO dbf tempdbf1
sele gnt1
ZAP
append from tempdbf1 &&gnt1.dbf created 2nd (after programmatic updates)
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (79, N'order of parsing factor                                                                                                 ', N'17Jun14
No, the contents and order of pars7 was not changed. It is still TVMPNGC.
But two new attributes were added, parsclass and parsread.


1April14
The order of the parsing factors has been pars7=TVMPNGC for many years.

Today it was changed to pars7=CPNGTVM, the reading/display order.
Parsord will run from left to right (reverse order) from reading order, MVTGNPC, the organization of inflections within a list or table,
	because person and case both vary within number and case-number varies within gender,
	but people want to see 1S and CN, not S1 and NC. Or maybe that''s pars7.

1. TVM are verbal (infinitive) and TVMPN (finite) orders. 
Finite inflections are often inticated by tense,voice,mood,person,number.
NGC are declensional and adjectives can be indicated by number,gender,case.
PNGC are pronominal for EAUTOU. 
PN are the swing categories between conjugational and declensional.
Technically it does not matter what order the parsing factors go in as long as they are in the same slot for all classes.
Parsord puts 
Even if they are in the wrong order, a different order can be developed with a different parsord.
However, there are some natural orders.
Two main ideas are the set of parsing factors per class, and the left to right order of the categories from major to minor in order to set them in desplay order.
For example, in finite verbs, the person varies within the number, 
	so person should be in the minor right position and number in the major left position (NP),
	even though the reading order of the parsing factors PN is opposite, e.g. first person singular.
Likewise we see case read before number (CN), e.g. genitive plural, but the more-rapidly-varing order is NC, so this should be the parsing order.
Tense is always listed individually before voice, e.g. aorist passive, but is generally more rapidly varying (more minor) in tables. So the parsing order should be VT.
Mood is frequently listed after voice, e.g. aorist passive indicative (although not always).
Clearly mood is more major than voice since participles are more different from finite verbs than middle is from passive. So we should have MVT.
And clearly the NP sets occur within the MTV divisions and so the order is MVTNP.
In all this, we see that the reading order is generally from right to left, from the minor (most rapidly varying within the table) to the most major.
morphological Tags in Greek NT tests are generally given in reading order.
So Mounce gives pai.1s (TVM.PN) for a finite verb. Within the two sets he goes from less to more major, but inconsistently between the sets he goes the other way.
It is a predictable system and readily understandable, but not entirely consistent in the ordering principle.
For the participle, he puts pt..am.gsm (M.TV.CNG) for the participle. This conjutation order MTV is inconsistent with the finite verb TVM if you count participle in the mood slot as Gramcord does (how else?)
Also although the three sections go from most to least important, within the two sections the progression is from least to most important.


There are 6 formats for parsing (sets of parsing factors per class)
1. finite verb PN.TVM  1st person plural aorist active indicative
2. infinitive TVM	aorist active indicative
3. participle C.NGTVM genitive plural  masculine present passive participle
4. declensional (class=NoJA) C.NG genitive plural feminine, although nouns usually have invariant lexical gender per lexeme
5. nongendered personal pronoun CPN nominative first person singular, although they usually have invariant lexical person and number per lexeme
6. EAUTOU (AUTOS) CPNG accusative second person singular neuter, although they usually have invariant lexical person per lexeme.
(a more natural order would be CGPN, or probably genitive plural feminine of the third person personal pronoun.
In fact, CPNG is so outrageously arbitrary and confusing for personal AUTOU when generic AUTOS has CNG that it is unacceptable.
The reading display of pars7 should never be CPNG.


CPNGTVM


comparison of orders of parsing factors per parsing class
GNTGC		Mounce
1	PNTVM		TVM.PN
2	TVM		TVM
3	CNGTVM	TVM.CNG
4	CN.G		CNG
5	C.PN		CN.P
6	CPNG		CNG.P', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (80, N'five use comparison attributes and their files                                                                          ', N'5Apr17
At an earlier point the five use comparison attributes LXCAT, DFUNC, REPHFUNC, DHCFUNC, NHCFUNC had been combined into LXSTRUCTYP. Then I realized that REPHFUNC was part of the dependent component (as part of acfpair), not of the head component, (and that hfuncset=dhcfunc+nhcfunc referred to the head component), and that therefore lxstructyp has only three components, lxcat, acfpair and hfuncset. These correspond to the three methods of naming structures, after 1.) the lexical category, 2.) the head component function in its structure down toward the dependent component, and 3.) the dependent component function in its matrix. These are component functions within structures and matrixes, not merely head-dependent word pair relations.

For a human grasp of the independent structure, units (and sections) are best, but for all structures, head component functions and dependent component functions (broken down into grammatical relations) are best. Structyp identifies the three most important basic facts of every structure, both as a head component and a dependent component (whether independent, terminal, medial or isolated).


11Apr14
The five use comparison attributes (columns) (taking the six use comparison values) and their combinations in 24 tables.
Use comparison is the comparison of the fixed morphological lexical inherent (default) function of a lexical category of a word with the variable syntactical function of its occurrence.

I. The SIX USE COMPARISON VALUES for use comparison attributes are 
Organizer
1	V verb/verbal
2	P preposition/prepositional
Standard
3	S/s substantive/substantival
4	J/j adjective/adjectival
5	B/b adverb/adverbial
Conjunctive
6	C/c conjunction/conjunctive
The same six category values occur in both the lexical category and some of the functions in order to facilitate the use comparison between fixed lexical categories and variable functional categories. Organizer values differ from standard and conjunctive in that organizer lexical categories have no default dependent functions.

The three extra values are
i independent
F fragment
T terminal

II. The FIVE USE COMPARISON ATTRIBUTES (one lexical and four functional attributes) are: 
morphological
1 LXCAT lexical category:  also sometimes HLXCLASS [class>'' '']
	(broken down into lexical or morphological LXCLASS/CLASS)
syntactical
	dependent component function (major and minor)
2 DFUNC dependent function  (SDFUNC,HDFUNC,DEFDFUNC,CLASSDFUNC) [report>'' '']
	(ACDFUNC is the 9-value adjunct-complement breakdown of dfunc) also grel1,grel,hgrel,report
3 REPHFUNC head component function (XHFUNC is a pseudo rephfunc with some of the rows ambiguous) [report>'' '']
	rephfunc is stored with the dependent because it is a property of the head-dependent pair which is a property of the dependent; 
	rephfunc is not a property of the head even though it appears to belong to the head.
	head component function (major and minor)
4 DHCFUNC default internal head component function of a head-dependent (dhcfunc and nhcfunc are grouped into HFUNCSET) [report>'' '']
	each word may have default head component function or not toward some dependents
5 NHCFUNC [exceptional]
	each word may have a nondefault head component function or not toward some dependent
	(four words have two different nondefault head component functions)
	(this "table" is in codes.dbf)
Breakdown attributes (children of the five use comparison attributes)
6 LXCLASS (lxcat)  [class>'' '']
7 CLASS (lxcat) (also a variety of historic classes, also lexemes and their breakdowns under morphemes, conjugation, declension and parsing) [class>'' '']
8 ACDFUNC (dfunc) [not in gnt]
	
The feature that characterizes the five use comparison attributes is that they take the six use comparison values.
The six use comparison values are designed to facilitate a central purpose of GNTGC, namely to compare the default (inherent) function of a lexical category (morphology) with the actual (occurrence) function (syntax). In other words, is the word used normally (e.g. an adjective acjectivally) or has it been converted to a use other than the inherent default function of its lexical category (e.g. an adjective substantivally)? Note that rephfunc is the function that the word has from its head, but the dhcfunc and nhcfunc of a word are constructed from the rephfunc''s that the word has toward its dependents. Since the dhcfunc and nhcfunc of a word are constructed from the rephfunc of the dependent of the word, at a higher level there are only three basic use comparison attributes, lxcat,dfunc,rephfunc whereas dhcfunc,nhcfunc are derived. 


III. The five perspectives on the use comparison attributes, especially the head component functions explain the 24 tables.
A. LEXICAL CATEGORY: a generalization of lexical class, a generalization of lexeme (the morphological side of use comparison). Lexical category as a generalization of class is designed to facilitate the integration of syntax (function) with morphology. The common method of grammar since Thrax has been to use class as a proto-function. GNTGC has made two modifications. First class (lexical category) and function have been separated explicitly into two parallel attributes that facilitate comparison. Second, the function of each grammatical relation between the dependent and head has been divided into two functions, dependent and head component functions.
B. USE COMPARISON:  rephfunc is associated with the HEAD (hlxcat) in a head-dependent pair, as in husc. 
C. tree CONSTRUCTION and RDB: rephfunc is associated with the DEPENDENT (lxcat) in a head-dependent pair, as in lxacfpair. Except for the use comparison, it is better to think of rephfunc as associated the grammatical relation, which is associated with the dependent. All programmatic operations and sql constraints are performed from the dependent perspective. 
D. head component in the STRUCTURE: rephfunc is abandoned for structures and nhcfunc and nhcfunc are associated with the head component, as in hcusc. 
E. relations between FUNCTIONS: fpair and acfpair are associated with the dependent in a head-dependent pair; they are also associated with dependent components in a structure; hfuncset is a property of a head component in a structure as in hcusc.

Gnt, uscpair and lxstructyp include all five perspectives. For example uscpair is so named from the use comparison perspective. But from the construction perspective, it could be named fpaircc, on the analogy of its child table reportcc. Use comparison and the six vaues are the common thread that ties the 24 tables together. However, use comparison is not prominent in perspectives A,C,D and E. It might not be necessary to understand the five perspectives. However the 24 tables that are tied together by the common thread will not be understood in their complexity without seeing the five perspectives. If only some of the perspectives are understood, the 24 tables will seem confusing.


IV. The FIVE USE COMPARISON MASTER TABLES 
9. dusc (compares the lexical category/default function of a word with the actual occurrence dependent function [report>'' '']
10. husc (compares the lexical category/default function of the head with the actual head component function in a head-dependent pair with some particular dependent.
	(This use comparison is somewhat artificial since rephfunc is associated uniquely with the dependent, not the head, and this comparison lacks the dependent)
	[report>'' '']
11. hcusc (compares the lexical category/default function of a word as a head component with the dhcfunc-nhcfunc set of head component functions in a structure) [report>'' '']
12. uscpair (includes both dusc and husc of a single head-dependent pair) Unlike husc, this one is natural since it includes the dependent. reportcc is a detail.
	[report>'' '' and periodcmpl=1 or hdptr>0]
13. lxstructyp (includes both dusc and hcusc in a full structure, not a mere pair) dusc and hcusc are the functions of the dependent and head components of a structure.
	(lxacfpair and hfuncderiv3 both contain dusc) [report>'' '']
*****************************************************************************************************************************************************
*Conceptually, the construction of the syntax diagram starts with the head-dependent pair, their lexical categories and the report between them (uscpair/reportcc). 
*(This implies dusc,fpair,husc,lxacfpair, acfpair.) Then, as a second step, it groups all uscpairs for a single head to form lxstructyp (which contains hcfuncset,hcusc).
*****************************************************************************************************************************************************
(uscpair is a sixth conceptual use comparison table (the dusc and husc of a medial word within a chain) It is just a distrib.dbf cursor because it is even more artificial than husc by itself.) 

Structyp contains all 5 use comparison attributes plus additional info in acdfunc (the adjunct complement dependent function breakdown of dfunc).
The UK is lxcat-acdfunc-rephfunc-dhcfunc-nhcfunc. 
Even though acdfunc is not one of the five use comparison attributes, because it has values other than the 6, it is part of the UK.
Even though dfunc is in the file and one of the five use comparison attributes, it is not in the UK of lxstructyp because it is already implied by acdfunc (child inherits parent attributes).

The five use comparison attributes only occur all together in lxstructyp.dbf (in no other table except GNT itself.). The most important attributes of a word in GNTGC are lemma, class, pars7; verse, gntnum, hdptr; report, grel, acfpair, lxstructyp. These are morphological, address and hierarchy, functional/relational. 

The table uscattr5_synopsis also technically contains all five categories. However it merely for users and programmers, not a master table of value compinations. It is a synopsis of the locations where empty values or the extra three occur and which are upper and lower case. Uscattr5_synopsis contains dfunc instead of acdfunc (acfpair) because 

V. The remaining 22 tables containing use comparison attributes, explicitly or implicitly
V a. The five use comparison tables that compare lexical category to function explicitly
				category column combinations
				1		23			4		5		6		7
Tables			lxcat	dfunc-rephfuncdhcfunc	nhcfunc	hlxcat	hdfunc
9 dusc-			lxcat	dfunc											gnt,lxstructyp,uscpair [report>'' '']
10 husc					rephfunc						hlxcat				gnt,uscpair	[report>'' '']
11 hcusc		xcat		dhcfunc 	nhcfunc								gnt,lxstructyp	 [report>'' '']		
12 uscpair		lxcat	dfunc-dcrephfunc				hlxcat				gnt [report>'' '' and periodcmpl=1 or hdptr>0]
13 lxstructyp		lxcat	dfunc-rephfunc	dhcfunc	nhcfunc						gnt [report>'' '']

V b. Other tables containing use comparison explicitly
14 lxacfpair		lxcat	dfunc-rephfunc									gnt,lxstructyp [report>'' '']
15 gnt			lxcat	dfunc-rephfunc	dhcfunc	nhcfunc	hlxcat
16 hfuncderiv3	class	dfunc-(rephfunc)				hclass	hdfunc
V c. Tables containing two functional use comparison attributes explicitly
17 fpair					dfunc-rephfunc										gnt,acfpair,report,lxstructyp,uscpair [report>'' '']
18 report				dfunc-rephfunc										gnt,lemreport,r2report,reportcc,repsemfunc,wstrack
19 hcfuncset-			dhcfunc		nhcfunc								report [report>'' '']

V d. Other tables that contain at least two kinds of use comparison attributes implicitly.
20 acfpair				fpair											gnt,report,lxstructyp,hgrel,asctyp,represol2,lxacfpair [report>'' '']
21 uscattr5_synopsis lxcat fpair 		dhcfunc	nhcfunc	(not a master table)	
22 reportcc		class	report						hclass				gnt [not in gnt'']


VI Typing tables (do not contain use comparison attributes explicitly but group/type the ones that do).
23 osc (organizer-standard-conjunctive) are types of use comparison attributes. OSC is a column in rephfunc, dfunc, nomclass, uscattr5_synopsis,lxcat. Conjunctions are a different type of function (in the conjunctive web but not in the proximal hierarchy). Organizer differ from standard functions in that they lack default dependent functions of their own (e.g. a preposition can not be used with a prepositional dependent function as a dependent component). All functional rows of dhcfunc have osc indicated by dhcfunc=rephfunc. (dhcfunc=-/F/T have no osc) Most rows of nhcfunc have osc indicated by nhcfunc=rephfunc for Psb (nhcfunc=2/blank are not specific).
24 usctyp describes the use comparison type (primarily default or nondefault). The nondefault are considered conversion. usctyp=2 means that the head component has both default and nondefault head component functions. usctyp=Z (standardized) means that the dependent organizer has a standard dependent function (which is not the default) but it is not a conversion (nondefault) because organizer lexical categories V/P cannot take organizer dependent functions. Dusc,hfuncset,hcusc,husc,uscpair have the column usctyp, but uscpair also has husctyp for hlxcat. Structyp as the fifth use comparison table could also have columns usctyp and husctyp.


VII scope
report>'' '': dusc+lxstructyp+fpair+dfunc+rephfunc+acfpair+dhcfunc+hcfuncset+hcusc+lxacfpair
hdptr>0: hlxcat
hdptr>0 OR report>'' '' AND periodcmpl=1: husc,uscpair (all words with report>'' '' except the uncompleted with hdptr=0)

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (81, N'child foreign keys and the parent UK/CODES they refer to.                                                               ', N'4Jul14
Parent-child table relations through foreign keys have four main parts
				child file foreign key	parent file	parent UK	inherited column
fkey.dbf			cfilnam	fkeycol		pfilnam		pcolnam
tocfcolsql.dbf	filnam	colnam		pfilnam		pcolnam
fkey1col.dbf		filnam	fkey			pfilnam		puk
inheritcol.dbf		filnam	fkey			pfilnam		puk			pcolnam
fkeysqls.dbf		cfilnam				pfilnam
cfilfkeynum.dbf	cfilnam				pfilnam
pcflinview/pcflinview2 (ancestral lines) have the same columns as fkey1col

31Mar18 fkey.dbf/prg now eliminated.

1. Why are the child files inconsistently named? No real reason except avoiding aliases, but not confusing.
2. Why are the foreign keys variously named?
fkey is a 1-col foreign key in the child table that corresponds to a 1-col UK in the parent table.
tocfcolsql.colnam is either a 1-col FK in the child that corresponds a 1-col UK in the parent table or a 1-col code from codes.dbf.
fkeycol is a colunn name in a child file foreign key that corresponds to a column name in the UK of the parent table,
	but the child foreign key and parent UK may be compound.
Note that now compound foreign keys must all be paralleled by a 1-col FK (project from Jun14) (see dualuk.dbf)
3. Why are the parent UK''s variously named.
puk is a 1-col parent UK corresponding to the 1-col fkey in the child table.
tocfcolsql.pcolnam is either a 1-col parent UK corresponding to the 1-col fkey in the child table or it is a code in codes.
fkey.pcolnam is a column of the parent UK corresponding to a child FK column, but the UK-FK may be compound.', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (82, N'gnt relation with parsedinfl including standard inflections stdm/stdl                                                   ', N'20Oct14

*lemma-lexart-pars7 is UK of parsedinfl where stdml/stdl=S. 
Each lemma-lexart-pars7 has at most/least one row in parsedinfl where stdml=S, and each lemma_lexart_pars7 has at most 1 row where stdml=S
SELECT lemma,lexart,pars7,count(*) FROM parsedinfl WHERE lemma>'' '' GROUP BY lemma,lexart,pars7 HAVING MAX(stdml)<''S''
SELECT lemma,lexart,pars7,count(*) FROM parsedinfl WHERE lemma>'' '' GROUP BY lemma,lexart,pars7 HAVING MAX(stdl)<''S''
SELECT lemma,lexart,pars7,count(*) FROM parsedinfl WHERE stdml=''S'' GROUP BY lemma,lexart,pars7 HAVING count(*)>1
SELECT lemma,lexart,pars7,count(*) FROM parsedinfl WHERE stdl=''S'' GROUP BY lemma,lexart,pars7 HAVING count(*)>1

*mlemma-mart-pars7 is UK of parsedinfl where stdmm=S or stdm=S
mlemma-mart-pars7 has at most/least one row in parsedinfl where stdmm=S, and each mlemma_mart_pars7 has at most 1 row where stdmm=S

SELECT mlemma,mart,pars7,count(*) FROM parsedinfl WHERE mlemma>'' '' and stdm in (sele stdm FROM stdm WHERE stdmm=''S'') GROUP BY mlemma,mart,pars7 HAVING count(*)>1
SELECT * from parsedinfl WHERE NOT mlemma+mart+pars7 in (sele b.mlemma+b.mart+b.pars7 FROM stdm a,parsedinfl b WHERE a.stdm=b.stdm AND a.stdmm=''S'')


SELECT mlemma,mart,pars7,count(*) FROM parsedinfl WHERE mlemma>'' '' AND stdm=''S'' GROUP BY mlemma,mart,pars7 HAVING count(*)>1
SELECT mlemma,mart,pars7,count(*) FROM parsedinfl WHERE mlemma>'' '' GROUP BY mlemma,mart,pars7 HAVING MAX(stdm)<''S''



*each gnt word (row) relates uniquely to exactly one syntactical or morphological inflection in parsedinfl via ntword and stword and the parsedinfl.UK=mword+lemma+lexart+pars7 (uknum=23, new since the nonempty lemma project). 

at least one standard hit in parsedinfl via uknum=23
1 SELECT * from gnt WHERE class>'' '' AND NOT ntword+lemma+lexart+pars7 in (sele mword+lemma+lexart+pars7 FROM parsedinfl)
1a SELECT * from gnt WHERE class>'' '' AND NOT ntword+lemma+lexart+pars7 in (sele mword+lemma+lexart+pars7 FROM parsedinfl WHERE stdm$''SR2CI'')
1b SELECT * from gnt WHERE class>'' '' AND NOT ntword+lemma+lexart+pars7 in (sele mword+lemma+lexart+pars7 FROM parsedinfl WHERE cnt>0)
at most one standard hit in parsedinfl via uknum=23
2 SELECT gntnum FROM gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 GROUP BY gntnum HAVING count (DISTINCT a.uk1pi)>1
2 SELECT gntnum FROM gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 GROUP BY gntnum HAVING count (*)>1
2a SELECT gntnum FROM gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 and not a.stdm$''SR2CI''
2b SELECT gntnum FROM gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 and cnt=0


at least one (standard or nonstandard) morphological hit in parsedinfl via uknum=23
3 SELECT * from gnt WHERE class>'' '' AND NOT stword+lemma+lexart+pars7 in (sele mword+lemma+lexart+pars7 FROM parsedinfl)
3a SELECT * from gnt WHERE class>'' '' AND NOT stword+lemma+lexart+pars7 in (sele mword+lemma+lexart+pars7 FROM parsedinfl WHERE stdm$''SD'')
3a SELECT * from gnt WHERE class>'' '' AND NOT stword+lemma+lexart+pars7 in (sele mword+lemma+lexart+pars7 FROM parsedinfl WHERE stdm=''S'' and cnt+stcnt>0)

*gnt also relates to parsedinfl via nword and stword and the parsedinfl.UK=mword+pars7+sslemma (uknum=6)

at least one standard hit in parsedinfl via uknum=6
5 SELECT * from gnt WHERE class>'' '' AND NOT ntword+pars7+sslemma in (sele mword+pars7+sslemma FROM parsedinfl)
at least one (standard or nonstandard) morphological hit in parsedinfl via uknum=23
6 SELECT * from gnt WHERE class>'' '' AND NOT stword+pars7+sslemma in (sele mword+pars7+sslemma FROM parsedinfl)

*each ntword/stword gets only (at most) one hit in parsedinfl on UK=mword+lemma+lexart+pars7
SELECT gntnum FROM gnt b,parsedinfl a WHERE a.mword=b.stword AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 GROUP BY gntnum HAVING count (DISTINCT a.uk1pi)>1

*each lemma,lexart,pars7 in parsedinfl gets at least one stdml=S and at most one stdml=S (sqlnum=1304,1488)
sele lemma,lexart,pars7 from parsedinfl where lemma>'' '' group by lemma,lexart,pars7 having MAX(stdml)<''S'' into cursor temp1
sele lemma,lexart,pars7 from parsedinfl where stdml=''S'' group by lemma,lexart,pars7 having count(*)>1 into cursor temp1

*each mlemma,mart,pars7 in parsedinfl gets at least one stdmm=S and at moste one stdmm=S (sqlnum=969 ,1487)
sele * from parsedinfl where mlemma>'' '' AND NOT mlemma+mart+pars7 in (sele b.mlemma+b.mart+b.pars7 FROM stdm a,parsedinfl b WHERE a.stdm=b.stdm and a.stdmm=''S'') into cursor temp1
sele mlemma,mart,pars7 from parsedinfl where mlemma>'' '' AND stdm in (sele stdm from stdm where stdmm=''S'') group by mlemma,mart,pars7 having count(*)>1 into cursor temp1


select b.ppart,b.mscjug,b.mlxdecl,a.* from gnt a,parsedinfl b where a.stword=b.mword and a.pars7=b.pars7 and a.sslemma=b.sslemma and b.stdm$''SD''
select b.ppart,b.mscjug,b.mlxdecl,a.* from gnt a,parsedinfl b where a.ntword=b.mword and a.pars7=b.pars7 and a.sslemma=b.sslemma and b.stdm$''SR2CI''

Each stword/ntword with pars7-sslemma has at least and at most one hit in parsedinfl
2a SELECT * from gnt WHERE class>'' '' AND NOT stword+pars7+sslemma in (sele mword+pars7+sslemma FROM parsedinfl WHERE stdm$''SD'')
1a SELECT * from gnt WHERE class>'' '' AND NOT ntword+pars7+sslemma in (sele mword+pars7+sslemma FROM parsedinfl WHERE stdm$''SR2CI'')
select a.stword,a.sslemma,a.pars7 from gnt a,parsedinfl b where a.stword=b.mword and a.pars7=b.pars7 and a.sslemma=b.sslemma and b.stdm$''SD'' GROUP BY a.stword,a.sslemma,a.pars7 HAVING count(distinct b.uk1pi)>1
select a.ntword,a.sslemma,a.pars7 from gnt a,parsedinfl b where a.stword=b.mword and a.pars7=b.pars7 and a.sslemma=b.sslemma and b.stdm$''SR2CI'' GROUP BY a.ntword,a.sslemma,a.pars7 HAVING count(distinct b.uk1pi)>1


*each ntword/stword gets only one hit in parsedinfl on UK=mword+sslemma+pars7
*No not true, but would be true with lexart, but not with ssart; but lxart is strange.
SELECT gntnum FROM gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.sslemma=b.sslemma AND a.pars7=b.pars7 GROUP BY gntnum HAVING count (DISTINCT a.uk1pi)>1

SELECT a.* from gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 AND a.uk1pi<>b.uk1pi
SELECT a.* from gnt b,parsedinfl a WHERE a.mword=b.ntword AND a.sslemma=b.sslemma AND a.pars7=b.pars7 AND a.uk1pi<>b.uk1pi
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (83, N'comparative and superlative adjectives and adverbs                                                                      ', N'10Apr15
Comparative and superlative adjectives and adverbs
Comparative constructions are built on comparative adjectives/adverbs.
(see "J=THAN and genitive comparative structure/construction" in syntxovervw.topic for info on comparative constructions.)

Tables (filnam):
	comparsup (not in syntxsql)
	positive (merely a one-column RDB master)
	lemma_alias (not in syntxsql with equalt=C)
	report (see reports below)
Code fields (colnam) [SELECT * from codes where colnam=''EQUALT '' OR colnam=''CMPR'']
	lexeme.cmpr=P/C/S [SELECT cmpr,count(*) FROM lexeme WHERE lxclass$''BJ'' GROUP BY cmpr]
		(see syntxsql.sqlnum=552,654 relating comparative adj/adv to constructions)
	lemma_alias.equalt=C/S
	gnt.octhanptr points to the THAN comparand

Other than lexeme.cmpr, the systems are apparently only informational.	
Although comparsup and lemma_alias both seem to have been created May 2013, I don''t see that they are integrated. They seem redundant. Lexeme.cmpr was created 2009.

All comparsup.comparsup are in parsedinfl as adjective or adverb lemmas
and they are all in lexeme with cmpr=C/S and are all in lemma_alias.
SELECT * from comparsup WHERE NOT comparsup in (sele lemma FROM parsedinfl WHERE lemml=''L'' AND lxclass$''BJ'')
SELECT * from comparsup WHERE NOT comparsup in (sele lemma FROM lexeme WHERE cmpr$''CS'' AND lxclass$''BJ'')
SELECT * from comparsup WHERE comparsup in (sele lemma FROM lexeme WHERE cmpr=''C'') and NOT comparsup in (sele lemma FROM lemma_alias WHERE equalt=''C'')
SELECT * from comparsup WHERE NOT positive in (sele lemma FROM parsedinfl WHERE lemml=''L'' AND lxclass$''BJ'')

Some (7) of the positives of comparsup.dbf are not in the GNTGC word list, parsedinfl.dbf, or in the GNT lexical word list lexeme.dbf:
(They should be added with stdl=x)
SELECT * from comparsup WHERE NOT positive in (sele lemma FROM parsedinfl WHERE lemml=''L'' AND lxclass$''BJ'')

A few (6) comparisons are in lemma_alias with equalt=C that are missing from comparsup.
SELECT * from lemma_alias where equalt=''C'' and not lemma+lemma2 in (SELECT comparsup+positive FROM comparsup)
These are mostly superlatives (3) or comparatives of positives not in lexeme (2).
KALWS-KALLION is recorded as KALOS-KALLION.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (84, N'fragment types                                                                                                          ', N'*9Jun17  (see viewnum=191)
Fragments are the equivalent of main clauses that are not main clauses. They are either independent structures (hdptr=0 and report=ISCLA/IFRAG/TITLE/NO/MOROV) or dependent discourse structures (hdptr>0 and report=DD, SUBJD or TCLEFT). They all require main clause or fragment type to be filled out (declarative, interrogative, exclamatory).

Any independent structure that is not finite and not main is a fragment. There is one participle, no infinitive and a couple subordinator clauses (no other kind of subordinate clause), but the majority of independent fragments are non-verbs. Independent fragments are titles, salutations or answers to questions,extended discourse. Nominal (verbless) and elliptical clauses are not fragments; the verb is supplied. Some NT sentences are participial. These are normally considered nominal clauses, and the finite periphrastic helping verb EIMI is supplied. Some imperative type sentences are actually infinitives; the verb DEI is supplied for these to make them main clauses. Independent fragments are sentence fragments.

There is no indirect discourse fragment since indirect discourse does not require main clauses anyway.

Verbs are not dependent fragments. Any dependent non-verb direct discourse structure (report=DD or report=SUBJD or TCLFT) is a dependent fragment. Finite or infinitive dependent direct discourse with these reports are indirect or non-fragment; participles are not discourse fragments.  All words marked by the quote article (report=AQ) are one of these three reports and are fragments.

All independent fragments are units, but no dependent fragment is a unit; independent fragments are part of the unit of their verb matrix.
Call complements, object complements and absolute nominative appositives are considered direct discourse (filnam=DISC) but are not marked as fragments in phras2. This is not inconsistent. The reason is that these structures are not expected to be main clauses anyway and so it does not make sense to contrast them as fragments. The one non-verbal TCLFT (not explicitly called discourse) is called a fragment since most TCLFT are clauses.



The distinction between the quote article (marks a fragment) and call complements (not fragment) is somewhat gray but at least it is objective.



**********************************

27Apr15	There are four types of fragments, suspended unfortunately in two different columns of gnt.
gnt.fragment		gnt.phras2
F				FRAG (33)	discourse fragment                                                                                  
I				IFRAG (35)	independent fragment    
E (16)						dependent of a fragment. dependent has invalid rephfunc=V because head lxcat<>V                       
H				SFRAG	((6) internal head component function is invalid because head (dependent of fragment) has invalid ehfunc  
							(independent discourse subordinate clause fragment )

So basically it appears that the three FRAG values in phras2 are the three types of fragments and the fragment=E is not a fragment at all but merely a dependent of a fragment whose report might not follow the hfunc and hclass rules. So fragment=E primarily gives exceptional warning for constraints.

							
There are 44 constraints that reference fragments
 SELECT * from syntxsql where ''fragment''$wholesql OR ''FRAG''$wholesql
 
The codes fragment=F/I/H are unused.
It is clear from syntprojlog that in Apr14 I started some kind of systematization, and probably intended to remove the three FRAG values from phras2 and unify the area under gnt.fragment, which field I had only just created earlier in 2014. But the switchover stopped with fragment=E and was never completed and codes=FIH remain unused and phras2=FRAG/IFRAG/SFRAG remain populated.
It is also clear that the 4 fragment values are independent and could all go in one or the other of the two columns:
SELECT * from gnt WHERE ''FRAG''$phras2 AND fragment=''E''

Also see columns FRAGREL, FRAGREL2,FRAGHDPTR.

The possible motive for offloading fragment info from phras2 to fragment was system separation by colnam rather than mere value, because the column gnt.phras2 is too heterogeneous, just a catchall.

Typing of phras2 values
fragment FRAG-IFRAG-SFRAG
somegrp/mengrp (MEN/DE/OS): all the rest.
independent: DEM,RCOOR,RESUM

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (85, N'declension                                                                                                              ', N'Declensions fall into four class groups, 1.) noun have one subdeclension (subdecl) per mlexeme 2.) class=OoAJ have one 3-gender declension (subdecl3g) per mlexeme, 3.) participles have one 10-domain-3-gender (subdecl3gp) per parsdomain, 4.) class=PMBITCfn nondeclensional,

I. The five declensinoal levels providing declensions for ever more extended (aggregated) domains
1 subdecl-decl (over number-case within gender-ptcdomain) for noun (subdecl-decl are for the same level of domain, not two levels)
2 subdecl3g (over 3 genders) for lxclass=OoAJ at mlexeme level, not msmpl, not for verbs [aggregate genders]
3 subdecl3gp (over participial domains) class=p, for participles, for morph class within mlexeme, but not for verbs as a lexical class
	[aggregate over ptcdomain]
4 mlxdecl (mlexical) lxclass=VNOAJ and all mlexeme, finally, the main goal [aggregate over class within lxclass]
5 mslxdecl (mslexeme) all simplex classes (msmpl) solving the compound 2-terminal adjectives [aggregate over mlexeme to msmpl]

The first three declension levels are real declensions that predict the termin from numb,gend,case,ptcdomain 
		and are only on class=NOoAJp,
	and the last levels two are merely spred declensions 
		that are spread to the other eight classes to make them mlexical or mslexical
		but do not actually determin termin per "decl"-gend-numb-case
	

Here are the five levels of declension over the five expanding domains
	(note that the first two exclude finite and infinitive verbs, and even the third level does not extend to the whole verb)
SELECT mlemma,mart,gend,ptcdomain FROM parsedinfl GROUP BY mlemma,mart,gend,ptcdomain HAVING count(distinct subdecl)>1
SELECT mlemma,mart,ptcdomain,class FROM parsedinfl GROUP BY mlemma,mart,ptcdomain,class HAVING count(distinct subdecl3g)>1
SELECT mlemma,mart,class FROM parsedinfl GROUP BY mlemma,mart,class HAVING count(distinct subdecl3gp)>1
SELECT mlemma,mart FROM parsedinfl GROUP BY mlemma,mart HAVING count(distinct mlxdecl)>1
SELECT mslemma,mart FROM parsedinfl GROUP BY mslemma,mart HAVING count(distinct mslxdecl)>1

SELECT subdecl,numb,case FROM parsedinfl WHERE class$''NOoAJp'' GROUP BY subdecl,numb,case
*245
SELECT subdecl,numb,case,termin FROM parsedinfl WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY subdecl,numb,case,termin
*245
SELECT subdecl,numb,case,termin FROM parsedinfl WHERE class$''NOoAJp'' GROUP BY subdecl,numb,case,termin
*268
SELECT subdecl3g,gend,numb,case FROM parsedinfl WHERE class$''NOoAJp'' GROUP BY subdecl3g,gend,numb,case
*447
SELECT subdecl3g,gend,numb,case,termin FROM parsedinfl WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY subdecl3g,gend,numb,case,termin
*447
SELECT subdecl3g,gend,numb,case,termin FROM parsedinfl WHERE class$''NOoAJp'' GROUP BY subdecl3g,gend,numb,case,termin
*477
SELECT subdecl3gp,gend,numb,case,ptcdomain FROM parsedinfl WHERE class$''NOoAJp'' GROUP BY subdecl3gp,gend,numb,case,ptcdomain
*625
SELECT subdecl3gp,gend,numb,case,ptcdomain,termin FROM parsedinfl WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY subdecl3gp,gend,numb,case,ptcdomain,termin
*625
SELECT subdecl3gp,gend,numb,case,ptcdomain,termin FROM parsedinfl WHERE class$''NOoAJp'' GROUP BY subdecl3gp,gend,numb,case,ptcdomain,termin
*657



lev	declension 	decl cnt	domain definition with 1 decl	# of domain slots/cells, each with one termin
1	subdecl-decl	45 		mlexeme,gend,ptcdomain	245/268 (with 48 distinct regular termin)
2	subdecl3g	45 		mlexeme,ptcdomain			447/277
3	subdecl3gp	47 		mlexeme,class				625/657
4	mlxdecl		47		mlexeme (=subdecl3gp)		(spread, decl=lexical code over non-declensional classes)				
5	mslxdecl	47		msmpl (=subdecl3gp)		(spread)
(domain cells are the domain above divided by the determinants below)

SELECT mlemma,mart,subdecl,numb,case FROM parsedinfl  WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY mlemma,mart,subdecl,numb,case HAVING count(distinct termin)>1
SELECT mlemma,mart,subdecl3g,numb,case,gend FROM parsedinfl  WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY mlemma,mart,subdecl3g,numb,case,gend HAVING count(distinct termin)>1
SELECT mlemma,mart,subdecl3gp,numb,case,gend,ptcdomain FROM parsedinfl  WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY mlemma,mart,subdecl3gp,numb,case,gend,ptcdomain HAVING count(distinct termin)>1

SELECT subdecl,numb,case FROM parsedinfl  WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY subdecl,numb,case HAVING count(distinct termin)>1
SELECT subdecl3g,numb,case,gend FROM parsedinfl  WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY subdecl3g,numb,case,gend HAVING count(distinct termin)>1
SELECT subdecl3gp,numb,case,gend,ptcdomain FROM parsedinfl  WHERE class$''NOoAJp'' AND EMPTY(termexcep) GROUP BY subdecl3gp,numb,case,gend,ptcdomain HAVING count(distinct termin)>1

				determinants needed with decl to determine termin		termin determining table from decl + determinants
				per mlexeme
subdecl			numb,case											subdecl_termin
subdecl3g		numb,case,gend										subdecl3g_termin
subdecl3gp		numb,case,gend,ptcdomain							subdecl3gp_termin (cursor see below)
mlxdecl			(spread, decl=lexical code over non-declensional classes)
mslxdecl		(spread, does not directly determine termin)

*This level 3 termin table is not part of filnam.dbf but could be.
SELECT b.subdecl3gp,b.subdecl3g,b.gend,b.numb,b.case,b.ptcdomain,b.termin FROM parsedinfl b,subdecl3gp a WHERE a.subdecl3gp=b.subdecl3gp AND EMPTY(b.termexcep) AND b.class$''NOoAJp'' GROUP BY a.roword,b.subdecl3gp,b.subdecl3g,b.gend,b.numb,b.case,b.ptcdomain,b.termin INTO CURSOR subdecl3gp_termin

The most efficient heuristic way (recipe) to determine termin from mlexeme and parsing parameters
[inputs: mlexeme, gend, numb, case, ptcdomain; tables: mlexeme for mlxdecl, subdecl_termin for termin, subdecl3gn, subdecl3g_ptcdomain]  
[tables not needed to determine termin: decl, subdecl, subdecl3g, subdecl3g_termin, subdecl3g_classgend, subdecl3gp, mslxdecl_mlxdecl, (back_subdecl3g, btypesubdecl3g)]

Find TERMIN
1. noun. find subdecl for mlexeme, then get subdecl=subdecl3g=mlxdecl from mlexeme
	then get numb-case and use subdecl-numb-case as input to subdecl_termin to get termin.
	SELECT p.subdecl,p.numb,p.case,p.termin,p.termexcep,s.subdecl,s.termin,p.* from parsedinfl p INNER JOIN mlexeme m ON m.mlemma=p.mlemma AND m.mart=p.mart LEFT OUTER JOIN subdecl_termin s ON m.mlxdecl=s.subdecl AND p.numb=s.numb AND p.case=s.case AND s.termexcep='' '' WHERE p.lxclass=''N'' AND EMPTY(p.termexcep) AND (ISNULL(s.subdecl) OR p.termin<>s.termin)
	SELECT p.subdecl,p.numb,p.case,p.termin,p.termexcep,s.subdecl,s.termin,p.* from parsedinfl p INNER JOIN mlexeme m ON m.mlemma=p.mlemma AND m.mart=p.mart LEFT OUTER JOIN subdecl_termin s ON m.mlxdecl=s.subdecl AND p.numb=s.numb AND p.case=s.case WHERE p.lxclass=''N'' AND (ISNULL(s.subdecl) OR p.termin<>s.termin and p.termexcep=s.termexcep)
	(this second test even includes the exceptional terminations and the only exception is KLEIS that has two exceptions per numb-case so that the exception gets a double hit)

2. class=OoAJ. find subdecl3g=mlxdecl from mlexeme
	then get subdecl from subdecl3gn.dbf using subdecl3g and gend,
	then get termin from subdecl_termin.dbf using subdecl and numb-case.
	[subdecl3g_termin and subdecl3g_clasgend are nice but less efficient heuristically since they are larger than subdecl_termin]
3. class=p get subdecl3g from subdecl3g_ptcdomain where subdecl3gp=p1 with ptcdomain
	then get subdecl from subdecl3gn.dbf using subdecl3g and gend,
	then get termin from subdecl_termin.dbf using subdecl and numb-case.

Find BACK+TERMIN for class=p using mscjug-pars7 against MSCJUG_TERMIN
SELECT p.termin,l.termin,p.termexcep,p.* from parsedinfl p,mscjug_termin l WHERE p.class=''p'' AND p.mscjug=l.mscjug AND p.pars7=l.pars7 AND p.termexcep=l.termexcep AND p.back+p.termin<>l.back+l.termin

Find BACK for class=NOoAJ using subdecl3g-gend-numb-case  against back_subdecl3g
SELECT p.backexcep,p.* from parsedinfl p LEFT OUTER JOIN back_subdecl3g b on p.btype=b.btype AND p.backexcep=b.backexcep AND p.subdecl3g=b.subdecl3g AND b.gend=p.gend AND p.numb=b.numb AND p.case=b.case WHERE p.class$''NOoAJ'' AND p.back>'' '' AND p.back<>b.back

Distribution of declensions
There are 30 different noun declensions and 17 adjective declensions (even though adjective have three times as many genders). Declined mlexemes are about half, quarter and quarter (noun, participle, adjective respectively). Even though participles have over ten participial domains and times as many potential inflections as adjectives, they only have three declensions, All verbs have the same declension per participial domain. Even ISTJMI, which is the only verb to have two participial sets, still has only one declension per ptcdomain. The contrast between the complexity of parsing for participles and the extreem regularity/predictability of the declensions is merciful. The article and pronoun occurrences bear no relation to the mlexeme proportions.

Half and a quarter of declined word occurrences are nouns and adjectives respectively.
There are only four generic and four personal pronoun declensions. The one word article has two declensions.

SELECT class,count(distinct mslemma+mart) as msmpl_cnt,count(*) as infl_cnt,sum(cnt) as occur_cnt,MIN(subdecl3g),MAX(subdecl3g) FROM parsedinfl WHERE subdecl3g>'' '' GROUP BY class INTO CURSOR temp1
SELECT class,count(distinct subdecl3g) as subdecl3g_cnt FROM parsedinfl WHERE subdecl3g>'' '' GROUP BY class INTO CURSOR temp2
SELECT class,count(distinct mlemma+mart) as mlexeme_cnt FROM parsedinfl WHERE subdecl3g>'' '' GROUP BY class INTO CURSOR temp3
SELECT a.subdecl3g_cnt,b.*,c.mlexeme_cnt from temp2 a,temp1 b,temp3 c WHERE a.class=b.class and a.class=c.class INTO CURSOR decl_by_class_distrib

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (86, N'inflection files: declension, conjugation, back type                                                                    ', N'BACKS              master table of backs (a morphological lexeme)                                                                                                                                                                                                                                                                                                    BTYPE              back type                                                                                                                                                                                                                                                                                                                                         BTYPEMLXDECL       cross reference between declension and back type (part of morphological interfac                                                                                                                                                                                                                                                                  

CJUG               master lookup table for conjugations (cjug)                                                                                                                                                                                                                                                                                                       CJUG_TERMIN        master tables of termin (a morpheme) by conjugation and pars7                                                                                                                                                                                                                                                                                     MSCJUG             master table of conjugations for msmpl on down                                                                                                                                                                                                                                                                                                    MSVSTEMIW            master decode table for msvstemiw  (a verbal simplex conjugation) (morphol i                                                                                                                                                                                                                                                                  MSCJUGPPRT         cjug per mscjug-ppart (cjug=mssmpl-ppart cojugation per mscjug=mssmpl conjugatio                                                                                                                                                                                                                                                                  MSCJUG_TERMIN      master table of standard termin by mscjug/pars7/cjug                                                                                                                                                                                                                                                                                              
DECL               generalization of subdecl                                                                                                                                                                                                                                                                                                              MDECL              generalization of mlxdecl                                                                                                                                                                                                                                                                                                                         MLXDECL            master code table for mlexeme declension for class$''NOoAJ''                                                                                                                                                                                                                                                                                        MLXDECLBACK                                                                                                                                                                                                                                                                                                                                                          MLXDECLGND         a table of groups of declensions (super table for decl-subdecl) UK=mlxdecl-gend                                                                                                                                                                                                                                                                   MLXDECL_CLASSGEND  master table constraining the mlxdecl by gender and class                                                                                                                                                                                                                                                                                         MLXDECL_TERMIN     master table of termin by mlxdecl,decl,subdecl,gend,numb,case                                                                                                                                                                                                                                                                                     MSLXDECL           lexical declension, main kinds of mlxdecl                                                                                                                                                                                                                                                                                                         MSLXDECL_MLXDECL   master of licensed xref ssmpl.mslxdecl and mlexeme.mlxdecl in parsedinfl                                                                                                                                                                                                                                                                         SUBDECL            master lookup table for second level of declension classification (decl-subdecl)                                                                                                                                                                                                                                                                 SUBDECL_TERMIN     declensional termin is determined by decl-subdecl-numb-case (+termexcep=T)                                                                                                                                                                                                                                                                      ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (87, N'gramtag and const constructions                                                                                         ', N'Gramtags and const constructions are part of the grammatical classification system that supports the TOC interface (GCUI) of the GNTGC ebook.
As of 1May16, gramtags are a combination of gramtag attributes 
Columns:
	gramtag

Tables			 Generating Program
	gramtag				tocfcolgramtag (gramtag is extracted from tocoutlin, the complete valid child table of gramtag)
	tocfcolgramtag		gramtaggntnum
	gramtaggntnum		gramtaggntnum	 an xref between gramtag and gntnum
	gramtag_attrib
	tocoutlin
	(tocstat)
	
	
gramtag (parent)
	tocfcolgramtag (other parent colnam)
	gramtaggntnum (other parents: senp, gnt)
	tocoutlin
	tocstat
	
Programs
	gramtaggntnum
	tocfcolgramtag
	
Aug16 
Normally each gramtag has one colnam-val1. However, at this initial development point, gramtags are collapsed with their parrent 
if the parent only has one child. Then both parent and child colnam-val1 appear in tocfcolgramtag (the basic source of definition of gramtag manually developed in the outline). It is too complex and fragile and manual. 
I have halfway planned to get rid of this relation and make one colnam-val1 per gramtag,
	and let the directory collapsing be optionally automated. 
Then, theoretically, the gramtag could be defined automatcially from all attributes and values,
	and the outline could be derived programmatically from anclin.
Gramtag should be sturdier and more basic.
At this point I am working on the labels for the gramtag codes. (attrlabel.dbf and colnam.attrnam)

Aug16 report.
There are 15 colnam in tocoutlin and all are gramtag_attrib.
There are 52 other colnam in gramtag_attrib that are not in tocoutlin
SELECT * from gramtag_attrib WHERE NOT colnam in  (sele colnam FROM tocoutlin)
*51
SELECT * from gramtag_attrib WHERE colnam in  (sele colnam FROM tocoutlin)
*15
SELECT DISTINCT colnam FROM tocoutlin

Each gramtag in tocoutlin has a unique colnam-val1
SELECT colnam,* from tocoutlin WHERE NOT EMPTY(colnam) AND NOT colnam in (sele colnam FROM gramtag_attrib)

SELECT DISTINCT a.ancfilnam,c.colnam,c.coltyp,c.colwid,c.longname,c.vvtype,c.coltyp2,coltopic FROM anclin a,fcolnam b,colnam c WHERE a.ancfilnam=b.filnam AND b.colnam=c.colnam AND c.colwid<27 AND NOT coltyp$''M'' ;
	AND NOT c.coltyp2$''%!'' AND NOT coltopic$''N'' INTO CURSOR temp1
*1117 
*colwid>27, not memo or statistic or order number (like roword), not RDB code
SELECT colnam,count(*) FROM temp1 GROUP BY colnam INTO CURSOR temp2
*573 candidates for gramtag
*Suggestion: this should be the autogenerated list of gramtags, not an extraction from 
BROWSE LAST
SELECT * from gramtag_attrib WHERE NOT colnam in (sele colnam FROM temp2)


	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (88, N'relation between mood and claustyp-mclauftyp                                                                            ', NULL, NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (89, N'const constructions                                                                                                     ', N'The const construction system was an attempt to replace the more complex cnstmast system.
It has extensive sets of constructions.
It is now (Nov17) in limbo waiting reincorporation into the cnstmast system (or some kind of coexistence).
The cnstmast system was revived for negatives Nov17 and integrated into cnstoutlin in the SCR GCUI.


const 6			construction number [like filnam]
constpart 4		absolute construction part number (not tied to a specific construction) [like colnam]
constp 1		relative construction part number within each particular construciton 
constpnum	5	absolute const-constp number [like fcolnam/fcolnum]
constgrp 5		relative construction group number within each construction
gntnum 6		absolute construction group within each construction
gntnum 6		absolute construction part within each construction group.


Input tables 
construction
consttyp		consttyp			intermediary construction number (equivalent to gramtag or const number)
consttyp		descr			construction description/label
consttyp		comment		comment
consttyp		constprg		derivation program for tempdbf1a to accumulate to the accumulator tempdbf1
consttyp		cnt				stat
consttyp		colnam 			some constructions are gramtags

construction part
consttypp	consttypp		intermediary (absolute) construction part number (equiv to const+constp) prime key
consttypp	consttyp			intermediary construction number (equivalent to gramtag or const number)	
consttypp	constp			output ordered relative construction part number 
consttypp	optreq			optional or required part
constpart	partdesc		description of the construction part


Output tables
construction master 
const		const			construction number derived by constpgntnum.prg each run
								(const is derived from consttyp-relconst)
const		descr			construction description/label

constpgntnum		const		construction number
constpgntnum		constp		relative construction part number within construction
constpgntnum		constgrp	construction group (within construction)
constpgntnum		gntnum		GNT ID of the particular part.
constpgntnum		prk1const  (1-col UK for constpgntnum)


SELECT a.*,b.descr,c.optreq,c.partdescr from constpgntnum a,const b,cconstp c ;
	WHERE a.const=b.const AND a.const=c.const AND a.constp=c.constp;
 	INTO CURSOR constpgntnum_view
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (90, N'GNT punctuation as used by FGEGNT                                                                                       ', N'GNT.dbf is inherited from Gramcord and kept the Gramcord format with one row per GNT word occurrence or punctuation mark, stored in the first byte of gnt.word.  The punctuation is always only 1 byte. In GNT.dbf, Class>'' '' is a word row. Class='' '' is a punctuation row. The maximum number of punctuation rows in a row is three. GNT consists of alternations of word strings and punctuation strings, both numbered sequentially in one section called gnt.wdpunctstr. 

The punctuation string (the 1,2 or 3 punctuation marks in a row) that occurs between two word strings, has been accumulated into gnt.punctstr and stored in a column of the last word of each word string. see master punctstr.dbf. Punctstr.dbf stores all punctuation strings. Individual punctuation marks are not marked as punctstr.pmark=P.

*This SQL shows that punctstr is always stored in the last word of the word string inside the wdpunctstr section.
SELECT a.gntnum,a.punctstr FROM gnt a,gnt b WHERE a.gntnum3+1=b.gntnum3 AND a.class>'' '' AND b.class='' '' AND NOT a.punctstr in (sele punctstr FROM punctstr) INTO CURSOR temp1
In this way, the subset of gnt.dbf where class>'' '' can be extracted into a seminormalized table gnt1.dbf with each row representing a word occurrence, while still preserving the punction string in a column instead of in rows.

GNT rows fall into five kinds, (but I am going to eliminate the transformation rows):

			
1. original word				class>'' '' and ellips='' '' and tgntnum=0 	(gntnum<200000)
2. original punctuation		class='' '' and ellips='' '' and tgntnum=0	(gntnum<200000)
3. GNTGC supplied ellipsis	class>'' '' and ellips>'' '' and tgntnum=0 	(200000<gntnum<400000)
4. transformation words		class>'' '' and ellips='' '' and tgntnum>0	(400000<gntnum)
5. transformation punctuation	class='' '' and ellips='' '' and tgntnum>0 	(400000<gntnum)

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (91, N'gnt1/gntnum3/gntrowsource RDB                                                                                           ', N'I am returning to the documentation and review of the gnt RDB project 3Sep15 after long neglect.



Wednesday, January 08, 2014
I have been working on putting gntnum3.dbf/gnt1.dbf into syntxsql1.prg.
*not done: document the gntnum3/gnt1 RDB and its relation to temporary gnt.dbf
Extend the implementation from the syntxsql1.prg stage to real RDB.


My scheme is this:
Gnt columns are divided into five kinds
1. sequence and punctuation gnt columns inherited from gntnum3 or in gntnum3 but maintained by syntxsql1.prg
	(not in gnt1.dbf except gntnum, in fcolnam under filnam=GNTNUM3) [rowsource=3]
2. redundant gnt columns not in gntnum3 or gnt1 but populated by syntxsql1.prg (not in fcolnam under GNT) [rowsource=D]
3. manual gnt columns from gnt1 that are not maintained by syntxsql1.prg or syntxsql2.prg (autopopula=blank) [rowsource=1]
4. programmatic gnt columns from gnt1 that are modified by syntxsql1.prg (autopopula=SYNTXSQL1) [rowsource=D]
5. programmatic gnt colunns from gnt1 that are modified by syntxsql2.prg (autopopula=SYNTXSQL2) [not used]


Nine programmatic steps by syntxsql1.prg/syntxsql2.prg for maintaining gnt.dbf and RDB gnt1/gntnum3
(It is kind of complicated. Could it be simplified.)
1. recreate gntnum3.dbf if necessary (and verify that it matches gnt)
2. recreate gnt1.dbf the first time from gnt (from coder changes, if any)
3. recreate temp gnt (word-only not punctuation) from gnt1 and populate some redundant colums from parsedinfl,lxclass,class.
4. recreate gnt-full-row-col, add bk and the punctuation rows from gntnum3.dbf, senp; 
	(At this point new and old gntnum match on all but columns type 2)
5. update grel,acfpair,fpair from report, osrc,isrc,esrc,dsrc,drel,derel,esrc,attrscale,osrcclass
	(This completes the maintenance of the redundant gnt columns type 2)
	(At this point new and old gntnum match on all but columns type 2)
6. autopopulate columns of type 4 (by syntxsql1.prg)
7. recreate gnt1.dbf the second time with modifications from syntxsql1.prg
8. autopopulate columns of type 5 (by syntxsql2.prg)
9. recreate gnt1.dbf the third time with modifications from syntxsql2.prg.
	(At this point gnt.dbf could be reituted by temp154.prg (steps 3,4,5) from gntnum3, gnt1.

*Purpose of the bi-directional programmatic conversion between temporary gnt.dbf and "permanent" gntnum3.dbf/gnt1.dbf
Gnt.dbf is the operational Greek New Testament, full of redundant columns, used by syntxsql.dbf validations and other programs. Gntnum3.dbf and gnt1.dbf are the RDB Greek New Testament tracked by colnam, fcolnam, uk, ukcolnam, fkey, filnam, pcfpair, pcfcolnam, redund. Gnt.dbf is not in the RDB, but is a table programmatically reitutable from the RDB (not a mere view, but still not containing any new info).


My worry about the negative impact of removing GNT from the RDB.
DO c:\dkkenaga\gc\dbfcompar.prg
SELECT colnam,MAX(filnam) FROM fcolnam WHERE colnam in (sele LEFT(field_name,30) FROM tempdbf4) GROUP BY colnam HAVING count(*)=1
The only fields that are done out of the system completely are AUTOPT, ESCR,ISCR,SEN
But DSCR,DREL,FPAIR,SSART,STWORD are weakened. Take STWORD in its relation to PARSEDINFL.STNST, for example. How can the standard words in parsedinfl (stnst=S/D) be identified or counted in cnt.dbf when stword does not occur in gnt1 at all and not in parsedinfl explicitly????? All the former simplicity and transparency has evaporated into a sea of trickiness and complexity and workarounds.

All counts in cnt.dbf are based on gnt.
Fromfil=GNT is the most common row (over 80%).
It is presently inconceivable how the program and table can even work without fromfil=GNT.
(much of them will be transferred to GNT1, the rest can be implicitly in GNT1 even though not actually)
29 different colums in 20 different files contain filnam, and most of these have filnam=GNT.
SELECT * from fcolnam WHERE ''FILNAM''$colnam
Half of the rows in fkey are cfilnam=GNT
Monday, January 06, 2014
adjective type 2
ordinal
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (92, N'unparsed classes (rewrite according to particletyp                                                                      ', N'The class lines are blurred between all the uninflected classes, preposition, adverb, interjection, particle and conjunction.
All of them except the prepositions and adverbs (including most of the improper prepositions) may be called particles and are so called by some grammarians. 

PROPER and IMPROPER PREPOSITION CROSSOVERS
Many grammarians, not understanding the major differences between Greek proper and improper prepositions, classify them all as simply prepositions, thinking of the English translation rather than from the Greek perspective. Thrax had a better understanding and classified the improper prepositions as adverbs. Most English speaking Greek grammarians are unaware that adverbs and adjectives can take objects sometimes just as improper prepositions usually do. 

Therefore, the difference between prepositions and adverbs is not whether they take objects, as in English, but how they coordinate with and compound with verbs to govern objects. Improper prepositions never compound with verbs, as Thrax understood. But real prepositions, whether compounded or separate, form an extension of verbs to govern objects of prepositional phrases (either complements or as OP of the prepositions). 

ADJECTIVE crossovers with UNINFLECTED NUMBERS
Numbers are also undeclined, largely. Therefore some grammarians make them a separate class. But this is problematic since they inconsistently do not do that for nouns that are declined. And EIS is by far the most common number, and it is declined. And numbres are often used attributively.

ADJECTIVE crossovers with ADVERB
Traditionally accusative adjectives used adverbially have been reclassified as adverbs. This is grossly inconsistent with the practice of leaving accusative adjectives used substantivally as class adjectives. When adverbs are used adjectivally or substantivally they are not reclassified according to function.

NOUNS crossovers with UNINFLECTED CLASSES
Foreign nouns are often transliterated and uninflected, or inconsistently inflected.

PROPER PREPOSITION crossovers with ADVERB
The prepositions ANA and UBER are used without objects, and even KATA is used without governing case in KAQ EIS. Since English speaking Greek grammarians usually think that prepositions must govern objects, they then begin to classify these prepositions as adverbs.

IMPROPER PREPOSITION and ADVERB crossover. Thrax had a better understanding of "improper prepsoitions" and classified them as adverbs. Most English speaking Greek grammarians are unaware that adverbs and adjectives can take objects sometimes just as improper prepositions usually do. 

IMPROPER PREPOSITION and SUBORDINATOR crossovers.
EWS, MECRI, ACRI and PLJN are considered improper prepositions and prepositions. For English speaking grammarians these lexeme have no fixed class but only functional class depending on context.

COORDINATOR and ADVERB crossovers (the most common).
When KAI coordinates, English speaking grammarians class it as a conjunction functionally, but when it does not have immediate conjuncts, they reclassify it functionally as an adverb ALSO. Similarly with ALLA and various other conjunctions. These grammarians have a mushy concept of a lexical class. Their practice could conceivably be consistent if they abandoned the idea of lexical class altogether and just made class functional. However they don''t do that either. They consistently leave the adjectival lexical class intact even when the lexeme functions substantivally.  They waffle back and forth, having no fixed principles or starting poiint.  English speaking grammarians of Greek have a similar confusion with main coordinating conjunctions. They claim that the sentence is the unit of syntax, but main conjunctions frequently coordinate with clauses in different sentences.

PARTICLE crossovers with other classes.
Nobody knows what a particle is. Most English speaking grammarians never use operational (testable) definitions and do not even think in those terms. The chances that any two lists of Greek particles coincide without deriving from the same list are quite small. Some grammarians call all conjunctions and interjunctions and many other small uninflected words particles.  Gramcord calls 15 lexemes particles that it also calls other classes in other NT locations, usually conjunctions or adverbs. For example, WS and WSPER are classed as conjunctions or particles. WSEI is just a particle, but WSTE is just a conjunction. However, inspite of these classifications, the most common way for WS to be used in the GNT is adverbially (consider the English word as), describing manner.




INTERJECTIONS
The supposed interjections EA and IDE and AGE are clearly just imperative verbs with special uses. Otherwise Gramcord only has 6 interjections. However there are a number of other words or phrases that are emphatic or interrupting (parenthetic). So there is no clear definition of what an interjection really is with a test to test it. Thrax would have classed these words as adverbs. The origin of interjections as a class is comical. Thrax had eight classes, including participles and articles, but not including interjections or nouns or adjectives. So when the Romans used his 8-class system in Latin, which lacked an article (the romance languages have since acquired articles), they invented the interjection class so that they could still keep the magic number eight.  All of western Europe adopted the 8-class systems, including the stunted interjections. However, since they all had articles, that had to pretend that the article itself was a classless word, so they would not spoil the magic number eight and have nine classes. This farce continues to the present day.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (93, N'stem system comparing to trunk system and msvstemiw                                                                     ', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.
The stem system was started 26Feb16
I have made a mistake spreading these to pplemml=L.
All four should be confined to ppslemml=L

msvstemtyp
ppvstem
ppstemtyp
vssuffix


msvstemtyp,ppstemtyp are populated iif pplemml=''L'' and tens$''PA'' (skipping tens$FR), even though msvstemtyp has ppslemml=L and tens$PA.

SELECT ppslemml,pplemml,ppart,msvstemtyp,PPSTEMTYP,tens,count(*),MIN(mslemma),MAX(mslemma),count(distinct mslemma) FROM parsedinfl WHERE pplemml=''L'' GROUP BY ppslemml,pplemml,ppart,msvstemtyp,PPSTEMTYP,tens

vstemptyp is a subset of the ppmlemma=L tens$PA domain.

ppvstem is on all pplemml', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (94, N'alternate morphological simplexes                                                                                       ', N'
There are 4051 semantic simplexes (with 4042 semantic simplex lemmas) in gnt (1). There are 4191 morphological simplexes (with 4134 morphological simplex lemmas) in gnt (2).
Therefore there are 140 alternate morphological

*1
SELECT DISTINCT sslemma,ssart FROM parsedinfl
SELECT DISTINCT sslemma,ssart FROM gnt
SELECT DISTINCT mslemma,mart FROM parsedinfl WHERE mslemma+mart=sslemma+ssart

*2
SELECT DISTINCT mslemma,mart FROM parsedinfl into cursor temp2
*3
SELECT DISTINCT mslemma,mart FROM parsedinfl WHERE mslemma<>sslemma into cursor temp2

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (95, N'ancestral lines                                                                                                         ', N'(anclin.prg was largely rewritten Feb18 to include inner pivots and make all open/pivot lines actual subsets of full lines in anclin and to eliminate/incorporate the ancconcat program and table.)
However, even though the rewrite included a streamline, it still took 10 minutes and resulted in extravigant bloat.
Then Aug18 it was rerun and overran the limit imposed in error12. Still unresolved.
It involves some kind of tradeoff to limit the lines, but I have forgotten how to reprogram the tradeoffs.
Ancestral lines are a theoretical issue anyway since there is probably no  practical use for 18 generations.


Ancestral Lines are the set of parent-child table ancestral lines through the table ancestry stored in anclin.dbf/anclins.dbf
Each table in an ancestral line is a generation. The lines are interations of fkey1col, which is the original 2-generation ancestral line based on the unconditional basic 1-col foreign key relation. Equivalently the lines are lists of the generations of files. All rows of the child table may or may not have the FK, but all rows of the parent table match any FK of the child uniquely as the parent''s 1-col UK.
For closely related system topics see files fkey1col,dualuk,inheritcol, and even uk. 
Uk/ukcolnam are the basis of fkey1col, which is the basis for anclin, dualuk and inheritcol.
fkey1col,dualuk,uk,ukcolnam,fcolnam,colnam are the basis for dualfkey/dualfkeym.dbf

Tables						UK
columns in files
	COLNAM				COLNAM
		FCOLNAM			FILNAM-COLNAM, FCOLNUM
unique keys
	UK						FILNAM-UKNUM, FILNAM-UKCOLS-UKWHERE, UK1UK
		UKCOLNAM		FILNAM-UKNUM-COLNAM, FILNAM-UKNUM-COMPORD,UK1UKCOLN
			DUALUK		FILNAM-COLNAM-UKCOLS, UK1DUALUK, UK1UK-UK1UKCOLN
foreign keys
	FKEY1COL			FILNAM-FKEY, FKEY1COL, FCOLNUM, FILNAM-PFILNAM-FORK
		INHERITCOL		FILNAM-FK-pcolnam, FKEY1COL-pcolnam, FILNAM-PFILNAM-FORK-pcolnam, PRK1INHER	
		DUALFKEY		FILNAM-FK-UKCOLS, UK1DUALFK, FKEY1COL-UK1DUALUK
			DUALFKEYM	FILNAM-FK-UKCOLS-PCOLNAM, PRK12FK, UK1DUALFK-UK1DUALFK-P
ancestral lines of parent-child
	ANCLIN				ANCLIN
		ANCLINS			ANCLIN-ANCPAIR, ANCLIN-FKEY1COL,PRK1ANCLIN


COLNAM (FILNAM)
	FCOLNAM
FILNAM (SUBFILNUM)
	UK (COLNAM, FCOLNAM)
		UKCOLNAM
			DUALUK
FILNAM
	ANCLIN	(FKEY1COL)
		ANCLINS
FKEY1COL (DUALUK)
	DUALFKEY
		DUALFKEYM
FILNAM,COLNAM,FCOLNAM,FKEY1TYP,UKCOLNAM
	FKEY1COL
FILNAM,COLNAM,FCOLNAM,FKEY1COL
	INHERITCOL
FILNAM,COLNAM,FKEY1COL,DUALUK
	DUALFKEY
FILNAM,UK,UKCOLNAM
	DUALUK
	
Each table may have 0, 1 or more parents and 0, 1 or more children related by 1-col FKs. The lines are complicated by alias FKs and by circularities and by selfjoins and by multiple attributes/FKs that link a child file to the same parent via different attributes (foreign keys) known as branching. The ancestry is a maze/matrix rather than a hierarchy. 


The ancestral lines in anclin.dbf, either in the ancestral or dependent direction, break/terminate
	1 at natural terminai (when no more child/parent candidates occur for expansion in that direction) (anclin.dscntminus=T, anctminus=T) 
	2 at circular points of redundancy (where the only candidate tables have already occurred in the line)  (anclin.dscntminus=C, anctminus=C) 
	3 at pivot points  (anclin.dscntminus=P, anctminus=P)  See the 9 pivot tables in ancpivot.dbf.
	4 at every open point (all anclin with one or two open termini occur inside a longer anclin)   (anclin.dscntminus=O, anctminus=O) 
Ancestral lines are either full lines or sublines but not both.
Full lines have both termini (the ancestor or descendant) =T/C.  (TT 72%) (TC,CT,CC 72%). No full line is a subline. Full lines are atoms.
Sublines have one or both termini=O/P. 
All sublines are proper subsets of some full line. (OC,OT,OP,OO,TO; PO 2%) (PT,PC,TP,CP,PP 0.5%) CO does not occur.
Anclin contains all sublines with no inner pivots, but no sublines with inner pivots.
Anclin contains all full lines with 0,1 or 2 inner pivots and some with 3 pivots, but not all full lines with 3 pivots, and none with more than 3 pivots.
Anclin contains all full lines with 10 or less generations, I think. All lines with more than 10 generations have inner pivots.
The sublines that are terminal and pivot (PT,PC,TP,CP,PP) are called building blocks. (2423 out of 15034 no-inner-pivot)
All possible full lines not in anclin would be composed of a sequence of four or more of these building blocks already in anclins.
Compared to the trillions of theoretical full lines, circularity restricts the actual potential to only billions.
However, really, the circular selfjoin of head gnt to child gnt is essential but not included in anclin.
Many tables like fpair, reportcc, acfpair uscpair, hierpair escape the selfjoin technically by giving the two columns two different names.

Files/tables are of 4 main kinds with respect to ancestral lines:
	0 isolated, no parent or child (26); not in fkey1col or anclin
	1 ancester, no parent (86); ancfilnam for all naturally full lines
	2 descendant, no child (104); desfilnam for all naturally full lines
	3 intermediate (148); have both child are parent tables
Pivots are a special kind of intermediate file (9 out of the 148) that allows the potential exponential quantity of ancestral lines to be managed/contained within the limits of the table system/platform, which could otherwise easily grow to billions of records.
New lines with more than 2 pivots (not in anclin) can be formed by joining four or more sublines from anclin
	such that the middle lines have pivots at both ends and each ancester file equals the next descendent file, like DNA strands.
Although the full lines and sublines in anclin are both limited by pivots, 
	the pivots are natural break points
	and the limits are only on the exorbitant line lengths; all reasonable full lines and sublines are included.


Tables (anclin, anclins, ancconcat are auto generated by anclins.prg primarily from iterations fkey1col)
	anclin (master with termini desfilnam-ancfilnam)
	anclins (detail with all generations and ancpairs per anclin (filnam-pfilnam)
	ancpivot (list of 10 tables that cause automatic termini breaks in anclin)
	
	
Purpose of anclin
	1 show inherited columns via an ancestral line
	2 form the basis of the TOC


SELECT a.dscntminus,d.descr100,a.anctminus,c.descr100,count(*) from anclin a,codes d,codes c WHERE a.dscntminus=d.code AND d.colnam=''DSCNTMINUS'' AND a.anctminus=c.code AND c.colnam=''ANCTMINUS'' GROUP BY a.dscntminus,a.anctminus,d.descr100,c.descr100 INTO CURSOR anclin_seg_types_by_termini_reasons

note 23Feb18 I discovered that the foundation of anclin seemed inadequate because it contains no CT lines with no pivots. CT, CP lines only come in with inner pivots. The original method with no inner pivots expanded in the ancestor direction. I reprogrammed the system and demonstrated that if I started with the ancestors and expanded on the child/descendant end, I obtained the identical same set of ancestral lines. I also redid the anctminus/dscntminus calculation and proved it correct. The conclusion is that the three continuations on the ancestor end (OC, PC, TC are natural while the single circularity on the descendant end (CP) is a peculiar consequence of the choice of pivots, not an error.

The mothod must have started with terminal descendants and worked back to ancestors, rather than vice versa.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (96, N'declension new                                                                                                          ', N'*******1Aug18
The six declensions are decl, subdecl,subdecl3g, subdecl3gp on case>'' '' and mlxdecl, mslxdecl on all inflected rows of parsedinfl.
SUBDECL3G is the important declension?
Consider the 16 rows of FKEY1COL where ''DECL''$filnam and ''DECL''$pfilnam
	in attempting to construct the aluring decl ANCESTRAL LINES from the 11 declensional tables.
They are much less profitable than might be hoped.
	because aside from the simple subdecl-decl there is no line for the declensions.
	The trivial lines are entirely centered on the insignificant 4 xrefs children
	plus the spurious subdecl3p alias of mlxdecl/mslxdecl
	plus the obvious TERMIN definitions.
These minor ancestral lines are not very revealing or informative;
	so the whole intuitive fcol1col enterprise is way overrated in even understanding the 12 decl entities.

btypesubdecl3g subdecl3g/subdecl3gn
subdecl3g_classgend subdecl3gn subdecl3g/subdecl
subdecl3g_termin subdecl3gn subdecl3g/subdecl
subdecl3g_termin subdecl_termin subdecl decl

********
The 12 declensional entities in the 11 declensional tables (all 12 parents of parsedinfl, i.e. FKs in parsedinfl)
SELECT * FROM ukcolnam WHERE ''DECL''$filnam AND compord=0 ORDER BY filnam,colnam into cursor twelv_decl_entities

(2 of them (mlxdecl,mslxdecl are subfiles and 2 (ddescr,uk1mslxmlx) are extraneous.
The 6 declensions DECL, SUBDECL, SUBDECL3G, SUBDECL3GP, MLXDECL, MSLXDECL
(Decl is a generalization/parent of subdecl but the other 5 are the chain of aggregations with ever increasing scope)

A. subdecl (scope: case>'' '') is the zero aggregation non-gendered declension unique on mlexeme,gend,ptcdomain
(note that gend distinguishes between class=fnp because class=fn have no case)
The rule is one unique subdecl per mlexeme-ptcdomain-gend ("areggated over", i.e. reardless of, numb-case)
This allows adjectives and pronouns and participles and articles to have 3 subdecl per mlexeme, one per gender.
This also allows participles for ERCOMAI to have  7 different standard subdecl depending on gend and varying with ptcdomain:
	SELECT distinct subdecl,stdm FROM parsedinfl WHERE class=''p'' AND mlemma=''ERCOMAI             1A  ''
	SELECT subdecl,stdm,class,gend,COUNT(distinct ptcdomain),MAX(ptcdomain) FROM parsedinfl WHERE class=''p'' AND mlemma=''ERCOMAI             1A  '' GROUP BY subdecl,stdm,class,gend
	SELECT subdecl,stdm,class,gend,ptcdomain,ptcmlemma,COUNT(*) FROM parsedinfl WHERE class=''p'' AND mlemma=''ERCOMAI             1A  '' GROUP BY subdecl,stdm,class,gend,ptcdomain,ptcmlemma

SELECT mlemma,mart,ptcdomain,gend,MIN(subdecl),MAX(subdecl) FROM parsedinfl ;
	GROUP BY mlemma,mart,ptcdomain,gend HAVING COUNT(distinct subdecl)>1
1. DECL							DECL (9)
2. SUBDECL						SUBDECL (46)
Each subdecl has up to 9 TERMIN values.
SELECT subdecl,COUNT(distinct termin+numb+case) FROM parsedinfl WHERE stdm=''S'' GROUP BY subdecl

B. TERM definition of subdecl is determined by subdecl-numb-case (i.e. standard termin is determined by numb-case within subdecl)
The rule is one standard termin per subdecl-numb-case (regarless of gender)
SELECT subdecl,numb,case FROM parsedinfl WHERE EMPTY(termexcep) and case>'' '' ;
	GROUP BY subdecl,numb,case HAVING COUNT(distinct termin)>1
3. SUBDECL_TERMIN			UK1SUBDT  (269) 

C.subdecl3g (scope: case>'' '')is the first aggregation of subdecl over gend on mlexeme,ptcdomain for declensional class NOoAJp
The rule is that each mlexeme-ptcdomain has a unique subdecl3g
Note that all classes have subdomain>'' '' and subdecl3g>'' '' or subdomain='' '' and case>'' '' or case='' '' and subdecl3g='' '' so class=p is segregated from class=fn 
	and subdecl3g is uniques per mlexeme-class.
SELECT mlemma,mart,ptcdomain,MIN(subdecl),MAX(subdecl) FROM parsedinfl WHERE case>'' '' GROUP BY mlemma,mart,ptcdomain HAVING COUNT(distinct subdecl3g)>1
4. SUBDECL3G					SUBDECL3G (46)
Each SUBDECL3G has up to 25  (standard) TERMIN
SELECT subdecl3g,COUNT(distinct termin+gend+numb+case) FROM parsedinfl WHERE stdm=''S'' GROUP BY subdecl3g
except for the personal pronoun, which theoretically has more but actually does not:
SELECT subdecl3g,COUNT(distinct termin+gend+numb+case+pers) FROM parsedinfl WHERE stdm=''S'' GROUP BY subdecl3g

D. TERM definition of subdecl3g deteremined by subdecl3g-gend-numb-case
SELECT subdecl3g,gend,numb,case FROM parsedinfl WHERE EMPTY(termexcep) AND case>'' '' GROUP BY subdecl3g,gend,numb,case HAVING COUNT(distinct termin)>1
5. SUBDECL3G_TERMIN 		SUBDECL3GT (478)

E. xref between subdecl and subdecl3g (0 and 1) based on gend (unimportant xref)
6. SUBDECL3GN					SUBDECL3GN (80)
SELECT distinct subdecl FROM SUBDECL3GN
*46
SELECT distinct subdecl3g FROM SUBDECL3GN
*46

F. subdecl3gp (scope: case>'' '') is the second aggregation of subdecl over ptcdomain 
	but like subdecl,subdecl3g still within scope=class=NJOoAp on mlexeme for declensional classes
SELECT mlemma,mart,MIN(subdecl),MAX(subdecl) FROM parsedinfl WHERE case>'' '' GROUP BY mlemma,mart HAVING COUNT(distinct subdecl3gp)>1
7. SUBDECL3GP					SUBDECL3GP (48)
Some participial declensions include up to 40 TERMIN
SELECT subdecl3gp,COUNT(distinct termin+gend+numb+case) FROM parsedinfl WHERE stdm=''S'' GROUP BY subdecl3gp


G. mlxdecl and mslxdecl with master mslxdecl_mlxddecl.ddbf are the third and fourth aggregation (scope pars7>'' '' 
	extended to include class=f/n so that these attributes are unique to mlexeme and  mssmpl unlike subdecl, subdecl3g, subdecl3gp)
mslxdecl_mlexdecl contains two subfiles, mslxdecl and mlxdecl and the xref between them (they are many-to-many in a very minor way).
SELECT mlemma,mart,MIN(subdecl),MAX(subdecl) FROM parsedinfl GROUP BY mlemma,mart HAVING COUNT(distinct mlxdecl)>1
SELECT mslemma,mart,MIN(subdecl),MAX(subdecl) FROM parsedinfl GROUP BY mslemma,mart HAVING COUNT(distinct mslxdecl)>1
8. MSLXDECL_MLXDECL		MLXDECL (47) where empty(ambig2)
9. MSLXDECL_MLXDECL		MSLXDECL (47) where empty(ambig2)
Note that technically subdecl3gp is a parent of mlxdecl and mslxdecl, and that mlxdecl and subdecl3gp are the same on the declensional domain (case>'' '') so that mdecl could be considered a parent of subdecl3g in a trivial sense on the declensional classes, but that mslxdecl is not a parent of subdecl3gp
SELECT subdecl3gp FROM parsedinfl  WHERE  case>'' ''GROUP BY subdecl3gp HAVING COUNT(distinct mlxdecl)>1
SELECT subdecl3gp FROM parsedinfl  WHERE  case>'' ''GROUP BY subdecl3gp HAVING COUNT(distinct mslxdecl)>1

H. xref between declension (0  and 1) and class and btype/back
10. SUBDECL3G_CLASSGEND	SUBDECL3GT (107)
12. BTYPESUBDECL3G			UK1BTYPDCL (75)
These tables are children of the xref subdecl3gn and hence of subdecl3g, subdecl and decl. 

The 5-link declensional aggregation chain is SUBDECL (45), SUBDECL3G (45), SUBDECL3GP (47), MLXDECL (47), MSLXDECL (47), although it is not a parent-child ancestral line.
Although subdecl and subdecl3g are parents of the four declensional xrefs and parsedinfl, they are not parents of any of the four aggregations. DECL is parent of subdecl but not of the four aggregations.

What does aggregation mean in the zero and four aggregations?  It means an extension of scope of the values of the previous level. In the first aggregation (subdecl->subdecl3g) the same subdecl3g occurs for all three genders of the 3-gender classes. In the second aggregation (subdecl3g->subdecl3gp) the same subdecl3g occurs for all 10 participial domains. In the third and fourth aggregation, the same mlxdecl and mslxdecl occur for all members of the mlexeme or msmpl even nondeclensional members.

SUBDCL3G is the heart of declension. Its definitional table subdecl3g_termin has all the terminations. Aggregations 3, 4 and 5 are just technicalities to accommodate lexical attributes. At first glance it would seem that subdecl is the basic building block of subdecl3g and is equally important with subdecl3g (its definitional table subdecl_termin also contains all terminations and even contains the irregular ones. However, with subdecl there is no way to predict which subdecls go on which genders per lexeme or participle. Subdecl3g does that job. With subdecl3g there is only one declension attribute per lexeme (or per ptcdomain for participles) on the declensional members (case>'' ''), and it determines the termin, given the numb-case. Subdecl by itself is not an attribute of either the lexeme or the ptcdomain. It is an attribute of an nameless entity of unknown scope. 

Grammar books usually talk about the three declensions. They may give declensional paradigms. But they never define the scope of the declension or the population of the paradigm. That is left for the student imagination and groping. In GNT CG the scope of the 5 declensions is explicit. Each class=NOoAJ has exactly one of the 45 declensions (SUBDECL3G). Each participial domain has exactly one of the 3 declensions (SUBDECL3g), except ESTWS.  (SELECT ptcdomain,subdecl3g,tens,MIN(voic),MAX(voic),COUNT(*),MIN(ptcmslemma),MAX(ptcmslemma),COUNT(distinct mslemma) FROM parsedinfl WHERE class=''p'' GROUP BY ptcdomain,tens,subdecl3g into cursor declensions_per_ptcdomain)

***************

The Declension Story
Lexemes are grouped into 12 lexical classes based mainly on their normal function in the sentence. Unlike in English, in Greek each lexeme belongs to a unique lexical class, although in particular sentences lexemes may sometimes function as if they belonged to a different class.

6 of the lexical casses (VNOoAJ) have inflections (variants in form), and the other 6 (PMBITC) are uninflected. Inflections of a lexeme have the same prefix and stem, but the endings vary. The endings vary to help indicate 7 parsing categories: tens, voic, mood, person, gend, numb, case.


Verbs are more complex than the other inflected classes. First they are subdivided into three morphological classes (=fnp) finite verbs, infinitives and participles. Considering the other classes as a single morphological class, we make 14 morphological classes that inflections belong to. Nouns may have up to 9 inflections; adjectives may have up to 17, but verbs may have up to 81 distinct standard inflections (plus other irregular ones). Second, verbs may have 6 different stems, one per principal part, while lexemes of the other 11 classes only have one stem. Third, verb inflections vary according to all 7 parsing categories.

Verbs are called a conjugational class because endings vary with all 7 parsing categories. Morphological classes NOoAJp are called declensional because their endings vary according to gend-numb-case (and even person in the case of a few personal pronouns). The other 6 classes (PMBITC) are uninflected. They are mostly uninflected, and when rarely thy are inflected (like OU OUK OUC) it is based merely on the phonology of the adjecent word, not on the 7 parsing categories. The participle is the only one of the 14 morphological classes that is conjugational and declensional both; it is the only morphological class that uses 6 parsing categories (counting participles as one of the 6 moods as Gramcord does).

The simplest declensional class is the noun because it does not vary with gender; the other 5 do. The most complex declensional class is the participle because each mlexeme participle is subdiveded into up to 10 different participial domains (PTCDOMAIN) depending on tense and voice. Essentially there are 15 different declensional subclasses (NOoAJ plus 10 of them for the participle).

Inflection refers to both the visible form of the word and to a process. Infleciton (conjugation and/or declension) is the process of varying the ending within the lexime based on the 7 parsing categories.


Morphological Classes=NOoAJp generally have different terminations per gend-numb-case per mlexeme (except the uninflected mlexeme like numbers and transliterated names) to help indicate those three parsing categories. The terminations are placed on a common trunk (per lexeme or per ppart-lexeme for verbs). With verbs, the terminations also very with the 10 participial domains (ptcdomain, which depends on tens-voic-mood), not on just gend-numb-case. 

Noun endings vary within lexeme with number-case but not with gender. Ideally, there would be a single set with 9 members (one per number-case; there is no plural vocative inflection distinct from nominative). Or possibly there would be one set per gender. Unfortunately for students there are 30 different sets of noun ending, called declensions. Adjectives, the article and personal pronouns add another 15 declensions--15 more sets of endings per mlexeme-gender--making 45 declensions with up to 9 values and terminations per set. Participles and general pronouns do not add any new declensions. 

These 45 declensions (varying by number and case) correlate with both class and gender. 33 declensions have only one class, and 37 have only one gender, but the others cross over gender and/or class. There are 73 class-declensions and 56 gender-declensions. Gender is a good determinant of declension, but class is not a very good determinant of declension since most of the declensional classes also contain all three genders. About 79% of declensional occurrences are in mixed-class declensions, but only 48% of declensional occurrences are in mixed-gender occurrences..

This leads us to three conclusions. First, numb-case naturally vary within gender and hence within declension. Of the three declensinal parsing categories, gender is the major one and number-case are the minor ones. Gender-case varying within number may be humanly acceptable, but it is not a morphologically natural organization of declensional paradigms.


Second, although class is correlated with declension and somewhat predictive of ending, the correlation is too weak to make class a determinant of ending (and inflection) and hence a factor of declension. Morphological class is not a parsing variable. Instead, class may be used as a licensing variable to restrict what declension a lexeme may take. The determinants of the 9 values of the 45 ending sets discussed so far are simply number and case within declension. The declensional table of declension, number, case returns a unique standard ending (plus rare irregular endings).

Third, the mixtures of declensions for the three genders per lexeme is not random but highly patterned. This leads us to consider a new set of 3-gender declensions for class=OoAJ. This level 3-gender declension has 26 values and 26 endings (one per gend-numb-case 3x2x6 plus the masculine and feminine singular vocative), instead of the 9 values of the the non-gendered declension.

The intuition including gender, not class, in declension is confirmed when we discover that there are only 45 distinct sets of the 3-gender terminations and declensions (SUBDECL3G). This is a notable tightness from the 45 non-gendered declensions (SUBDECL) when the potential combinations are considered. And all the participles fall into only 3 of those 45 3-gender declensions. In this respect (but not in the tense-voice respect) participles are much simpler than the other declensional classes. 

Although the count is the same and the non-gendered declensions compose the 3-gender declensions, the 45 3-gender declensions are not the same as the 45 non-gender declensions, and the two declensions do not even correlate well. The non-gendered declensions can be subsumed under the 3 gender declensions. The 45 9-value non-gendered declensions can be subsumed under the 45 25-value 3-gender declensions. Therefore, the three-gender declensions are the heart of declensions.

So far we have extended declension from noun to class=OoAJ. Next we extend it to participles (SUBDECL3GP). Participle declension operates quite differently from the other five declensional classes, both simpler and more complex in different ways. Participial declensions vary with the ten participial domains (PTCDOMAIN), not with the lexeme, with the one exception of ESTWS. In general, all active participles have 1J and all middle-passive participles have subdecl3g=O3.

Finally, subdecl3gp is extended to the mlexeme by simply spreading the participial values to the finite and infinite verbs of the mlexeme (MLXDECL) and subsequently by making the dominate mlexeme MLXDECL the MSLXDECL of the msmpl.


', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (97, N'report-semfunc-lemma licensing                                                                                          ', N'report.rl=R means that every lemma-semfunc with this report in gnt must occur in lemrepsem to licence it. (sqlnum=1654)
report.rl=H means that every a.lemma-b.semfunc with this b.report in gnt a-gnt b must occur in hlemrepsem to licence it. (sqlnum=1632)
report.rl=B = R & H, requireing every b.lemma-b.semfunc with this b.report in gnt to be in lemrepsem (sqlnum=1632,1654)
			and requiring every a.lemma-b.semfunmc with this b.report in gnt a,gnt b to be in hlemrepsem
lexeme.lrstyp=L means that every gnt row with a report and this lemma has report+semfunc+lemma in lemrepsem
			
if trigger							then												
report in gnt and report.rl=R/B		gnt.report+semfunc+lemma must be in lemrepsem		lemma+semfunc license report
report in gnt and report.rl=H/B		b.report+b.lemma+a.lemma must be in hlemrepsem	a.lemma+b.semfunc license report
lemma in gnt and lexeme.lr=L		gnt.report+semfunc+lemma must be in lemrepsem		report+semfunc license lemma

lemrepsem.lrstyp does not license anything.
It is merely a lemrepsem row type determined by report..rl and lexeme.lr.

lemrepsem.lrstyp is an extension of lr and rl (subsumes them) that extends to
1 class=ABCIT
2 dfunc=C
3 dfunc=B for class=PMOo
75% of occurences and 50% of combos are basic.

sele * from gnt where report>'' '' AND (class$''PMOo'' and dfunc=''B'' OR class$''ABCIT'' OR dfunc=''C'') and NOT lemma+report+semfunc in (sele lemma+report+semfunc FROM lemrepsem where lrstyp$''LRBX'') into cursor temp1 

SELECT DISTINCT report,semfunc,lemma from gnt WHERE report+semfunc+lemma in (sele report+semfunc+lemma FROM lemrepsem)
*1481
SELECT DISTINCT report,lemma,lemma from gnt WHERE report>'' '' AND (lemma in (sele lemma FROM lexeme WHERE lr=''L'') OR report in (sele report FROM report WHERE rl$''RB''))
*692
SELECT * from gnt WHERE report+semfunc+lemma in (sele report+semfunc+lemma FROM lemrepsem)
*43327
SELECT * from gnt WHERE report>'' '' AND (lemma in (sele lemma FROM lexeme WHERE lr=''L'') OR report in (sele report FROM report WHERE rl$''RB''))
*34349
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (98, N'dependent and head component functions                                                                                  ', N'
Every head-dependent pair of GNT words in the syntax hierarchy has one grammatical relation between them.
Every grammatical function (grammatical relation) has one dependent function from the dependent to the head,
	and one head component function from the head to the dependent both stored in the dependent occurrence row in gnt.dbf.
There are six functions corresponding to the six lexical categories.
Functions are either default (the function matches the lexical category of the word)
	or nondefault (the function differs from the lexical category of the word).
Use comparisons compare the lexical category to the head and dependent function.
 


***********
The relation between functions and function sets: DFUNC, HFUNC, HCFUNCSET, DHCFUNC, NHCFUNC, FPAIR, (AC, ACFPAIR) 

Dependent function (DFUNC) goes in the row of the word (each dependent occurence only has one).
It is the function that the dependent has toward the head.
Head function (HFUNC) goes in the row of each dependent. (each head occurrence may have up to three different hcfunc).
It is the function that the head has toward one of its dependents
(hcfunc is an attribute of the dependent occurrence/row; it is a head component function of the head, although not a attribute in the head row.)
Hfunc is expanded to three more attributes by aggregating and puting the set of hfunc in the head row.

Head component function (HCFUNCSET) set is the head component of the occurrence
	or the pair of head components
	in the row of the head, not in the rows of the dependents.
If the head component function is non-default only (not matching the lexical category) it starts with a dash.
Besides the 17 natural combinations, hcfuncset=hfunc has T=terminal and F=fragment with no default head component function.
HCFUNCSET=default head component function (DHCFUNC)+nondefault head component function (NHCFUNC), all three in the head row of gnt.dbf.
All four functions are stored in gnt.dbf. 
If the head component functions are stored in their own rows, they have HC; if they are stored in the dependent row they have H in the name, not  component.
This is to alert the user that hcfunc is the function of the head stored in the dependent.
The head component functions do not count the occurrences (number of dependents with that hfunc), just the values.
Default means that the function matches the lexical category LXCAT. Nondefault means that the function has been converted or standardized to a different function from the lexical category.

ACDFUNC is dfunc broken down by adjunct-complement (AC), a common alternate dependent function system.
Function pair (FPAIR) is hfunc+dfunc, bidirectional, and ACFPAIR is fpair broken down by adjunct-complement, an alternate dfunc system.

SELECT h.cnt,h.pct,h.hcfuncset,h.dhcfunc,h.nhcfunc,h.descr,h.usctyp,u.descr from hcfuncset h, usctyp u WHERE h.usctyp=u.usctyp INTO CURSOR hcfuncset_view
*************', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (100, N'2014 old user interface (fkey driven)                                                                                   ', NULL, NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (101, N'2017 new user interface (fkey driven)                                                                                   ', N'User interface 2 (SCR) was started Aug2017.
Start the user interface (GCUI) by DO SCRINIT at the command line.

Programs
scrinit.prg
scrprocs.prg (first called by scrinit). A set of procedures called by alt-keys (mostly alt-R, alt-N, alt-B)
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (102, N'2017 attributive-appositive scale                                                                                       ', N'For an overview of the attributive-appositive scale system, see codpol=166.

attrscale in gnt, class, attrscale
attrscale1 in attrsjust, report
attrsjust in gnt, attrsjust


4Nov17
The attributive scale system (attrscale
The attributive scale (1-99) attrscale is posted on all gnt rows with class>'' '', but is only useful on 258 pairs with b.acfpair=Js. (see colnam.comment under colnam=ATTRSCALE) gnt.attrscale is posted mostly from lexeme.attrscale by the routine in colnam.comment.
The attributive justification (attrsjust.dbf) is posted on all gnt.attrsjust is autoposted by syntxsql1.prg on all acfpair=Js or grel=APP, but is not useful on any of them except possibly one exception where gnt.attrsjust=M

Theoretically attrscale is to tell which partner of an attributive pair should be attributive (a.attrscale>b.attrscale where b.acfpair=Js).
The main enforcement is sqlnum=401
Sqlnum=339 tries to make sure that articular heads (other than NO) are report=J2 rather than APP)
However positional attributives (J1, J2, J3, JR, JPPO1,JPPO2) are exempt, not subject to the constraint. (over a quarter of non-articles).
There are      23198 attributives, 83% of them articles (no class=NnOC). 3909 attributive non-articles.
SELECT count(*) from gnt WHERE acfpair=''Js'' AND hdptr>0
SELECT class,attrscale,count(*),ROUND(count(*)/231.98,0) as pct from gnt WHERE acfpair=''Js'' AND hdptr>0 GROUP BY class,attrscale
SELECT count(*) from gnt WHERE acfpair=''Js'' AND hdptr>0 AND class<>''A'' and report

sele a.gntnum,a.word,a.report,a.art,a.attrscale,b.word,b.report,b.attrscale from gnt a, gnt b,report r where a.gntnum=b.hdptr AND b.report=r.report AND r.fpair=''Js'' AND not b.report$''JPPO1,JPPO2'' AND b.report<>''J2''  AND b.report<>''J3'' and not (a.class=''A'' and b.report=''JR'')  and b.class<>''A'' and b.report<>''JGEN''
2782 of the 3909 are non-positional

Removing the obvious (where a.class=NO and b.class<>NO) leaves 258 pairs that are actually judged by attrscale.
sele a.gntnum,a.word,a.report,a.art,a.attrscale,b.word,b.report,b.attrscale from gnt a, gnt b,report r where a.gntnum=b.hdptr AND b.report=r.report AND r.fpair=''Js'' AND not b.report$''JPPO1,JPPO2'' AND b.report<>''J2''  AND b.report<>''J3'' and not (a.class=''A'' and b.report=''JR'')  and b.class<>''A'' and b.report<>''JGEN'' and not (a.class$''NO'' and not b.class$''NO'')

There is one exceptoin in the 258
sele a.gntnum,a.word,a.report,a.art,a.attrscale,b.word,b.report,b.attrscale from gnt a, gnt b,report r where a.gntnum=b.hdptr AND b.report=r.report AND r.fpair=''Js'' AND not b.report$''JPPO1,JPPO2'' AND b.report<>''J2''  AND b.report<>''J3'' and not (a.class=''A'' and b.report=''JR'')  and b.class<>''A'' and b.report<>''JGEN'' and not (a.class$''NO'' and not b.class$''NO'') and a.attrscale<b.attrscale


  
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (103, N'2017 exrul system                                                                                                       ', N'2Dec17 The exrul.dbf system is for accepted categories of syntxsql exceptions in exapproved.dbf. 

It is a ragged tempory system under development. Probably it is slated for replacement/elimination by cnstmast as was done Nov17 for the two classical negative cnstnum=230 exrul from sqlnum=783. 

The basic idea of exrul is a "regular exception", a kind of oxymoron. There are a lot of general rules in syntxsql and codpol (not absolute rules) that have a few exceptions. These need to go into constructions so that they can be organized and made accessable to the GC GCUI. 

The exrul system was designed sloppily for future expansion for the same exrul to be coded into verious sqlnum in exapproved.dbf. It had 2 tables, exrul and exruls. Exrul.dbf was supposed to be the master exrul and the exruls.dbf was supposed to be an xref between exrul and sqlnum (where the same exrul could be used for various sqlnum) So the UK of exrul should have been sqlnum (but somehow sqlnum got in it as a limiting factor, then sqlnum got in all of them).

At a larger level see projects 17Nov17 hit-miss syntxsql validation, flexible outlines and the user interface. It was planned to eliminate both exapproved and exrul altogether in the ambitious revamping of syntxsql.dbf (which is an undeveloped hulk with only wholesql functioning in syntxsql1/2.prg).

I had changed exrul from character (in exruls and in exrul.exrulo) to numeric in exrul and exapproved, for future expansion.

I removed syntx.reqexrul (there were only 2 of them sqlnum=63,1323) to wind the system down. There were only 21 examples.
One of the 8 exrules was not used and needed weeding. Of the 7 used exrules 4 of them only had one example (hardly a category).

4 of the exrul in exruls where not used in exrul  or exapproved.

The current state of exapproved was
3 502	1
4 784	1
5 63	6
7 63	1
8 1323	7
9 1323	5
9 1671	3 (this one is missing in exrul)
10 1323	1
SELECT exrul,sqlnum,count(*) FROM exapproved  WHERE exrul>0 GROUP BY exrul,sqlnum

with sqlnum=1013 (the only one to mention exrul) showing gntnum=91137 requiring exapproved but lacking it .
sele * from exapproved a,syntxsql b where a.sqlnum=b.sqlnum AND b.reqexrul=''R'' AND EMPTY(a.exrul) into cursor (into1)




', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (104, N'2017 GCUI outline systems                                                                                               ', N'Outline				program		ordfactor	input					hier								other output
CODPOLOUTLIN	CODPOL	cord		CODPOL					CODPOLHIER.codpolord
RTREEOUTLIN	RTREE	rord		RTREE					RTREEHIER.rtreeord					input:RTREE2.PRG
ORGANIZOUTLIN	ORGANIZ	ordfactor	ORGANIZ, ORGANIZ2		ORGANIZHIER.topord
TERMOUTLIN		TERM		ordfactor	TERM, DTERM			TIDHIER.termord
CNSTOUTLIN		CNSTOUTLIN ordfactor CNST, CNSTROWS	CNSTHIER.cnstord	CNSTROW_CNSTNUM, CNSTGNT, CNSTVERS, VERSCNST
CNSTPART5		CNST			GNT,CNSTMAST,CNSTPMAST
					
program					
SCRINIT,SCRPROCS, inputs: RTREEOUTLIN,CODPOLOUTLIN,VERSREP,(SCRHIST),CNSTVERS,CNSTGNT,VERSREP2,GNT,CNSTREP, (SCRFILTER) 


Preparation of the outlines
do cnstoutlin
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (105, N'2017 gnt attribute scope (vvempty)                                                                                      ', N'
level 1 (the class level)
class>'' ''

level2 (the report level) report>'' '' 

report
	dfunc
	rephfunc
	fpair
	grel
	dhcfunc
	dusc
	lxstructyp
	structyp
	hcfuncset
	husc
	hcusc
	lxacfpair

sele * from gnt where report>'' '' and (empty(dfunc) or empty(rephfunc) or empty(fpair) or empty(grel) or empty(dusc) or empty(acfpair)  or empty(hcfuncset) or empty(lxstructyp) or empty(structyp) or empty(lxacfpair) or empty(hcusc) or empty(dhcfunc))
sele * from gnt where EMPTY(report) and not empty(dfunc+rephfunc+fpair+grel+dusc+acfpair+hcfuncset+lxstructyp+structyp+lxacfpair+hcusc+dhcfunc)

sele * from gnt where report>'' '' and (empty(dfunc) or empty(rephfunc) or empty(fpair) or empty(grel) or ;
	empty(dusc) or empty(lxstructyp) or empty(structyp) or empty(hcfuncset) or empty(husc) or empty(hcusc) or empty(lxacfpair))

level 3 hdptr>0 or periodcmpl=''P'' and class>'' ''

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (106, N'2017 ellipsis rules                                                                                                     ', N'26Feb19
The elliptical type is gnt.eljust.
1	nominal 62% eljust=NOMNL
		(all supplied ellipsis with verbtype=e are nominal but some of these have eljust=CLONE/IDOU)
2	clone 28% (must be from the sentence or nearby) 
		(supplied because of 2 parallel sets of dependents that need two heads because they refer to different persons/entities in context)
		(all clones are dual function (2SETS/PARLL and gnt.edualfunc were eliminated as redundant) 
3	specialized (IDOU, DEI, DEUTE, SALUT,PARAKALEW) 7%
		(DEI and PARKL are both used to make infinitive fragments into main clauses)
4	notes 3% (the complex justification for supplying the elliptical node is given in notes.dbf)

gnt.ellips is a parallel switch to indicate elliptically supplied rows in GNT. 
Its 5 values and the values of gnt.point3 are technical and enforced but not important for GC users.
gnt.point2 points to the lemma source of the ellipsis
	which is in context for eljust=CLONE
	but may be a semantic lemma source for ellips=3 (poin2 points to a semantic lemma source, not lexically exact)

gnt.point3 the pars7 parsing source

SELECT b.eljust,b.ellips,COUNT(*) FROM gnt b,gnt a WHERE a.gntnum=b.point2 AND a.lemma=b.lemma GROUP BY b.eljust,b.ellips

IDOU is always ellips=e
NOMNL is usually ellips=e but may be 1/2
CLONE/CLON2 are always ellips=1/2 
CLON3 is always ellips=3
DEI,DEUTE,SALUT,PKALW,STRIK are always ellips=4
NOTES is usually ellips=4 but may be 1/2/3


Ellipsis rules
if ellips=e then it is a link verb  (sqlnum=338)
If ellips=1 then point2=point3  (the elliptical word matches the source word in lemma and parsing) (sqlnum= 245)
if ellips>'' '' then gntnum>200000 and gntnum<400000 (sqlnum=140) (required range of gntnum for ellipsis)
if ellips=12 then point2 and point3 point to real sources (sqlnum=140) (this part is redundant with sqlnum=1813)
if ellips=12 then s.lemma=e.lemma for s.gntnum=e.point2 (the source lemma equals the ellipsis lemma) (sqlnum=142)
if point3>0 (all ellipsis) then s.class+s.pars7=e.class+e.pars7 (sqlnum=144) (point3 is the parsing source, s.lemma<>e.lemma for ellips=3
if eljust=CLON (s.senp must be close to e.senp) (clones are contextual) (sqlnum=1812)
if ellips=1234e then the ellipsis needs point2>0 and point3>0 and eljust>'' '' (sqlnum=1813, 659) ellipsis needs lemma and parsing sources both specified.
	(new simplified standard set 10Dec17)
if ellips=3 then s=lemma<>e.lemma for s.gntnum=e.point2
if ellips=23 then point2<>point3 (sqlnum=1814)

elliptical link verbs fall into 5 categories
SELECT ellips,eljust,count(*) FROM gnt WHERE ellips>'' '' AND lemma in (sele lemma FROM lexemev WHERE linkv=''e'') GROUP BY ellips,eljust
ellips	eljust
1		CLONE	8
1		NOMNL	52
2		NOMNL	4 (these might as well be e)
e		IDOU	21
e		NOMNL	436

distribution of eljust
SELECT ellips,count(*) FROM gnt WHERE ellips>'' '' GROUP BY ellips
ellips
1	227
2	62
3	10
4	32 (6 of them are DEI)
e	457

Real clones (ellips=4, not CLON or NOMNL) have 4 categories:
SELECT eljust,count(*) FROM gnt WHERE ellips=''4'' GROUP BY eljust
eljust
DEI	6
DEUTE 	2
NOTES	12
SALUT	12 (but I am planning to eliminate these)

link ellipsis is either eljust=NOMNL or IDOU', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (107, N'2018 comparative constructions                                                                                          ', N'

	comparative		comparative operator		second comparand	first operand	verse		
146	verb (R2)		prep uper/para(R1=L)	OP					(subject)	2C12:13		you are less favored than they
147 none			prep uper/para(R1=L)	OP							RM 1:25		they worshiped the creature more than the creator
148	adj pseudo(R2)	prep uper/para(R1=L)	OP							LK13: 2		they are sinful more than others

R1=the marker member on which octhanptr is coded
R2=the member that restr points to (for inclusion in the construction)

In 146,147,148 
The marker is the THAN preposition uper/para with cnstpart=C, 
	which is the comparison operator, 
	which is the home of the octhanptr and the lead part.
The second comparand is its OP with cnstpart=O.
In 146 the first comparand is the subject, but not an identified part in the construction
	and the comparative is the verb with part=
In 147 the first comparand is a substantival identified by octhanptr
	and the comparative is implicit in the preposition.
In 148 the first comparand is the subject (not a part) along with the adjective, the target of octhanptr
	and the "comparative" is the positive adjective.', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (108, N'2018 order of routines and tasks in syntxsql1.prg                                                                       ', N'*initial weedout validations before syntxsql.dbf in order not to waste time.

*********start gnt attribution autopopulation


', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (109, N'2018 induction of tables from dkkenaga/gc directory into the GNTGC RDB                                                  ', N'Induction means bringing new filnam/colnam/fcolnam from the gc directory into the GNTGC RDB system (and weeding obsolete ones) and maintaining their specs as given in the rows of those tables.

Sequence of induction operations
1 run files.prg to induct directory tables into files.dbf. set order to. goto bott. brow last.
2. for any new tables that have been added at the unordered bottom, fill in files.systm to direct the induction decision
	a. systm=SYNTAX if the file should be added to GNTGC
	b. systm=TEMP or BACK (if the filename contains BK) if the file is just temporary or a backup
	(The file may also be manually deleted from the directory)
	c. systm=HALFIN if the table is used by the induction system or by GNTGC, but does not go into colnam/filnam/fcolnam/uk/ukcolnam/prg
		the induction tables are files/dbfcol/dbfcols/system.
		some tables are output dbfs for viewing
3. run dbfcol.prg to create filenam/colnm (UK) rows in dbfcol.dbf for all tables (.DBF in files.filename) except systm=TEMP/BACK.
4. run dbfcols.prg 
	a. to transfer all systm=SYNTAX filnam/colnam to dbfcols
	b. and to add rows to colnam/fcolnam/filnam if the filnam/colnam is new
	c. or make delstat=D in colnam/fcolnam/filnam if the column has been removed.
	d. to update colnam.colwid/coltyp automatically
	e. dbfcols.prg will prevent completion in case of a colwid/coltyp discrepency in the rows of a single colnum
		which must be fixed in the underlying tables first and then rerun dbfcol.prg/dbfcols.prg.
5. for deleted colnam (colnam.delstat=''D'', fcolnam=''D'')
	a. transfer the data from longname and comment into dbfcols for that filnam/colnam and document why it was deleted
	b. delete the colnam/fcolnam
6. for deleted filnam (filnam.delstat=''D'') 
	transfer filnam.comment and descr to files.comment and tell why it was deleted. Do not transfer this info to dbfcols.comment. leave blank.
7. for added filnam/colnam/fcolnam, fill out all the columns of the new rows.
	
	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (110, N'2018 redundancy (GNTGC is a RDB, not a normalized system with redundancy removed.)                                      ', N'A. Columns are divided into system columns (1142) and reusable (37 colnam.vvtype=R) in colnam.dbf.
The 1142 system columns are grouped into 106 system column families (colnam.systcol).
B. Filnam-colnam are divided into 2154 system fc-pairs and 689 reusable fc-pairs in fcolnam.dbf.
C. The inheritence set is filnam-pk-pfilnam-puk-pcolnam. 20,157 inheritence sets are in inheritcol.dbf, none reusable.
There are 3 inheritence set types (inheritcol.inhertyp):
	I (19,152) the colnam inherited from the parent does not  occur in the child
	R (640) the inherited parent  colnam occurs in the child filnam with the corresponding values and is thus redundant.
	N (365) the inherited parent colnam also occurs in the child filnam with sometimes different alues and is thus is not redundant.
		The child table has its own column plus by inheritence the parent colnam but with sometimes different values.

D. The inheritence pair is the child-filnam-parent-colnam. inheritcol contains 13,336 inheritence pairs.



All columns of a parent table except the foreign keys are inherited in some sense. inheritcol.cnt=20157
SELECT filnam,pcolnam FROM inheritcol UNION sele filnam,fk FROM inheritcol INTO CURSOR temp1
* 13,336 child-filnam-parent-colnam inheretence pairs none of them reusable.
SELECT distinct pcolnam FROM inheritcol
*798 inherited colnam from the parent (out of 1107 system columns) because some tables are not parent tables.

SELECT * FROM fcolnam WHERE filnam+colnam in (SELECT filnam+pcolnam FROM temp1)
*1055 of the 13336 inheritance pairs have matching child-parent inherited colnams that are potentially redundant.
Sometimes matching colnam of parent-child tables are redundantly inherited and sometimes they are different-value.


of the 1629 potentially inheritable filnam-colnam from fcolnam are actually inherited.

Even reusable columns are inherited unless they are in both tables.
SELECT * FROM fcolnam WHERE filnam+colnam in (SELECT filnam+pcolnam FROM inheritcol)
*564
inhertyp=I means that the column is in the parent but not in the child
inhertyp=K means that the column is 

Columns that are shared by both the parent and child table in a parent-child foreign key relation are potentially inherited but often not 

29Jun20 I scrapped the old fcolnam.inhertyp2 and redundcol.dbf and inhertyp2.prg and write a new inhertyp.prg to pupulate inheritcol.inhertyp=R(inherited redundant). fcolnam.inhertyp2->fcolnam.inheredund and is now derived from inhertyp and autopopulated by inhertyp.prg.


******************************
  FILNAM			COLNAM			VVTYPE

A. scale back normalization attempt to identify redundant columns (some survives in fcolnam.inhertyp2 but only for gnt)
Note that the new inheritcol.inhertyp=S is a far better indicator of technical redundancy than the discarded redundcol ever was.
3 REDUNDCOL.	REDUNDSQL		M (replaced by redundcol.comment/comment2)
6 NONNORM.DBF 
nonnorm.dbf and redundcol.dbf were removed from the RDB 30Mar18 as the coup de grace against the normalization project when it was realized that  accurate identification of column redundancy is difficult and dubious and that elimination of redundancy in the GNTGC RDB that is efficient enough to enforce the SQL restraints for UKs, FKs and valid values is impossible due to the complexity and size of the systems and FoxPro limitations. On that date GNTGC was renamed from a normalized system to a RDB. Normalization was rejected en toto as incompatible with RDB of this scale. The method of identifying redundancy in the normalization project was altered. Actually redundcol.dbf was just moved to the HALFIN systm and is still used to autopopulate fcolnam.inhertyp2

B. retained imperfect attempt to identify inheritence type including normalized colnam redundancy
	(i.e. although normalization of GNTGC was abandoned, identification of reduntant inherited colums was still attempted exhaustively for gnt.dbf)
1 FCOLNAM		INHERTYP2		C (see inhertyp2.prg)
2 INHERITCOL	INHERTYP		C (see filnam=inheritcol and temp256.prg, with colnam and codes.colnam=inhertyp=S)

C. retained redundancy identification for redundant keys
4 UK				REDUNDKEY		N (now decimated with elimination of the FKEY system and replacement of normalization by RDB).
5 UKCOLNAM		REDUND			O (now eliminated with the old FKEY system)


SELECT a.colnam,a.filnam, a.uknum,a.compord,b.uknum as uknum2,b.compord as compord2,x.cnt,y.cnt as cnt2,x.redundkey,y.redundkey as redundkey2 ;
	FROM ukcolnam a,ukcolnam b,uk x,uk y WHERE x.filnam=a.filnam AND a.colnam=b.colnam AND y.filnam=b.filnam ;
	AND a.uknum=x.uknum AND b.uknum=y.uknum AND a.colnam=b.colnam AND a.filnam<b.filnam AND EMPTY(y.ukwhere) ;
	AND EMPTY(y.ukwhere) AND a.compord>0 AND b.compord>0 AND a.uknum<b.uknum INTO CURSOR temp1

1. 18 columns are considered redundant (fcolnam.redundcol=R
SELECT redundcol,COUNT(*) FROM fcolnam GROUP BY redundcol

3. Redundcol.dbf is some unmaintained, undocumented file for colnam.redundcol=R with nonempty redundscq in only one row
The sql for gnt.REPHFUNC
SELECT a.hfunc,a.* from gnt a,report r WHERE a.report=r.report AND a.hfunc<>r.hfunc INTO CURSOR temp1

Study of redundcol concept
SELECT * FROM fcolnam WHERE NOT vvtype$''ROU''
*There are 1621 shared non-reusable filnam-colnam.
SELECT f.fk,f.puk,a.filnam as pfilnam,b.* ;
	FROM fcolnam a,fcolnam b,fkey1col f WHERE f.fork<2 AND a.colnam=b.colnam AND a.filnam=f.pfilnam ;
	AND b.filnam=f.filnam AND a.vvtype<>''R'' AND a.colnam<>f.fk AND f.fk<>''UK1'' AND f.fk<>''FCOLNUM'' INTO CURSOR temp1
*300 of these are redundant in some significant sense of being inherited from the a parent other than the master.
However, probably the majority of those 300 are components of a compound 1-col FK and hence not positively redundent/inherited, 
	just a decomposition/decoding of columns already in the file itself.
For example REPHFUNC is technically redundant in 6 tables, but only in GNT is it copied directly from report and not a component of the FK.
In the other five tables it is a component of the FK.

We know that parsedinfl is parent of gnt on MWORD     PARS7     LEMMA for many inheritances, but these results are not in temp1.

GNTGC is a RDB, not a normalized system.
Removal of redundancy is critical to normalization, and it must be admitted that there is no identification of redundency in GNTGC and there is not even an operating definition of redundancy and  redundancy is rampant.
The 10 rows of nonnorm are just another completely inadequate list of redundant-inherited-nonnormalized filnam-colnam.
Inheritcol.dbf in contrast excludes any real redundant columns even though it has inheritcol.inherredund.

So many of these columns are technically redundant based on the parent-child relation established via the short basic FK,
	but the basic FK relation is only derived from the muli-col key relations whose columns are the tecnhical redundancies.
So they are not practically redundant.
SELECT f.fk,f.puk,a.filnam as pfilnam,b.* ;
	FROM fcolnam a,fcolnam b,fkey1col f WHERE f.fork<2 AND a.colnam=b.colnam AND a.filnam=f.pfilnam ;
	AND b.filnam=f.filnam AND a.vvtype<>''R'' AND a.colnam<>f.fk INTO CURSOR temp11
*870
SELECT filnam,colnam,MAX(emptyval) FROM temp11 GROUP BY filnam,colnam INTO CURSOR temp12
*563
 The big picture is that there are probably a couple hundred that are unequivocably redundant filnam-colnam,
 	and there are another three hundred that are used to establish the basic FKs and hence practically necessary for maintianing proper FKs.
 Hundreds are ambiguous. VVtYPE is in parent colnam and child fcolnam but not inherited/redundant.
 Many of them are difficult to determine exactly even after careful consideration. 
 
 Indeterminate redundancy is a sad state of confusion in the field of normalization within the GC system. However it needs to be kept in perspective; it is primarily a purist theoretical failure. The UKs and FKs and valid values are intact. There is a vaste number of frequent SQL validations. They would be greatly bogged down by full unredundant normalization. The identification of redundant columns (inherited from parent with same values) is redeemed largely by inheritcol.inhertyp=S for technical redundancy. The difference between technical and real redundancy is still hard to pin down systematically.

', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (111, N'2018 relation between GNT and the original GC2                                                                          ', N'GC2.dbf has 158481 with UK=seq, which is the FK in gnt.
GC2 has 157569 primary word.  990 of them have one secondary alternates/variants and 1 has two secondary rows/variants/alternates.
Words have a primary (seq=seq1 and seqg=G) and secondary alternates (seq<>seq1 and seqg=N, but seq1 and seqa point to the primary seq)
These 157569 primary words are a subset of GNT, which also has elliptically supplied rows and a few transformations.


gc2.SEQ	PK of the original GRAMCORD GC2.dbf
gnt.SEQ	UK of the subset of orininal GNT.dbf derived from gc2.dbf (where gnt.seq>0), FK from GNT to parent GC2.        
gc2.SEQA	alternate pointer (=seq1 primary if seqg=N but points to secondary if seqg=G), =0 if no alternate. (complex and unnecessary, ignore) 
gc2.SEQ1	a pointer from the alternate to the primary
			seqa=seq: primary/original/selected, copied from gc2 to gnt
			seqa<>seq alternate/variant/not selected points to the original/primary/gnt (not in gnt.dbf) 
			SELECT seqg,a.word,b.* FROM gc2 a,gnt b WHERE a.seq1=b.seq AND a.seq<>b.seq AND a.word<>b.word
gc2.SEQG	code: G=primary match for GNT.dbf, N=alternate inflection or  parsing (not in gnt.dbf)
	SELECT a.seqg,COUNT(*) FROM gc2 a,gnt b WHERE a.seq=b.seq GROUP BY a.seqg
	156518 original    seqg=G only
	SELECT a.seqg,COUNT(*),MAX(a.seq) FROM gc2 a LEFT OUTER JOIN gnt b on a.seq=b.seq WHERE ISNULL(b.gntnum) GROUP BY a.seqg
	1962 seqg=N only
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (112, N'inflections with ambiguous lemmas                                                                                       ', N'
SELECT ntword,MIN(class),MAX(class),COUNT(*) FROM gnt WHERE class>'' '' GROUP BY ntword HAVING COUNT(distinct lemma)>1 INTO CURSOR ambig2
SELECT mword,MIN(class+lemma),MAX(class+lemma) FROM parsedinfl WHERE cnt>0 GROUP BY mword HAVING COUNT(distinct lemma)>1 INTO CURSOR ambig1
*49 inflections with ambigous lexemes
SELECT ntword,MIN(class),MAX(class),COUNT(*) FROM gnt WHERE class>'' '' GROUP BY ntword HAVING COUNT(distinct lemma+lexart)>1 INTO CURSOR ambig2b
*50 inflections with ambiguous lexemes counting MJN (where the lemmas are the same)
SELECT a.lemma,a.lexart,a.class,SUM(a.cnt) FROM parsedinfl a,parsedinfl b WHERE a.cnt>0 AND b.cnt>0 AND a.mword=b.mword AND a.lemma<>b.lemma group BY a.lemma,a.lexart,a.class
*in 58 lexemes that have a inflections with ambiguous lexemes
SELECT mstword FROM parsedinfl WHERE cnt>0 GROUP BY mstword HAVING COUNT(distinct lemma)>1 INTO CURSOR ambig3
*39 ambiguous morphologically standard inflections
SELECT lstword FROM parsedinfl WHERE cnt>0 GROUP BY lstword HAVING COUNT(distinct lemma)>1 INTO CURSOR ambig3
*37 ambiguous lexically standard inflections
SELECT mword,MIN(stdl),MAX(stdl),MIN(class),MAX(class) FROM parsedinfl WHERE cnt>0 AND EMPTY(nstreas)GROUP BY mword HAVING COUNT(distinct lemma)>1 INTO CURSOR ambig5
*34 standard inflections with ambiguous lexemes.
SELECT ntword,class,COUNT(*) FROM gnt WHERE class>'' '' GROUP BY ntword,class HAVING COUNT(distinct lemma+lexart)>1 INTO CURSOR ambig2b
*all of the 50 inflections with ambiguous lexemes except 4 are disambiguated by class', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (113, N'2018 RDB policies                                                                                                       ', N'The big 10 Relational Data Base (RDB) concepts:
1.) column, 2.) table, 3.) UK, 4.) foreign key (parent/child), 5.) 1-col/compound UK/FK, 6.) unconditional/conditional=whole-file/subset UK, 7.) primary/secondary UK, 8.) basic UK,
	9.) reusable/valid-value-column/source, 10.) one-table/valid-value-sourced for all nonreusable columns

The basic system files of the RDB that list tables and columns and their UKs are filnam.dbf, colnam.dbf and their xref fcolnam.dbf, uk.dbf (and its detail ukcolnam.dbf) and fkey1col and dualuk.dbf (the xref between every compound UK and its 1-col equivalent)
The 1-col foreign keys are in fkey1col.dbf, and the compound foreign keys are in dualfkey.dbf (and its detail dualfkeym.dbf)

1. UK
A unique key UK of a table is a set of columns whose combination of values is unique per row (empty(uk.ukwhere)).
A 1-col UK of a table is a column that has unique values per row over the whole table. 
	Every 1-col unconditinoal UK is in fcolnam.dbf with filuk=P/U (subset 1-col UK has filuk=S)
	Every fcolnam.filuk=P/U is an unconditional 1-col UK. 

1a. basic UK
The basic UK is THE designated single 1-col unconditional UK of each table. (unconditional means empty uk.ukwhere, conditional means subset.).
	Every table in filnam.dbf (GNTGC RDB) has one and only one basic UK (ukcolnam.basicuk=B/b where compord=0).
(the vvtype and filuk are various SELECT b.vvtype,b.filuk,COUNT(*) FROM ukcolnam a,fcolnam b WHERE a.filnam=b.filnam AND a.colnam=b.colnam AND a.uksourc=''U'' GROUP BY b.filuk,b.vvtype,b.filuk)
The length of the basic key is 26 bytes max.

1b. primary key, secondary key
Every table has a primary key (uk.uknum=1). Three quarters of the primary key are single-column.
Every primary key is unconditional.
Every UK with uknum>1 or not in uk.dbf (e.g. roword,descr) is a secondary key.
Every 1-col primary key has fcolnam.filuk=P.
Every 1-col unconditional secondary key has fcolnam.filuk=U.

1c. UKs in uk.dbf
Every UK is in uk.dbf (and its detail ukcolnam), numbered per filnam (uk.uknum)
	except reusable 1-col UK, DESCR, ROWORD, ROWORD3, which are always UK,
	and even DESCR is in uk.dbf if it is a primary key.

1d. UKs in cdx.dbf (coordinating uk.cdxtag with tags in xxx.cdx)
Every whole-file UK is in the cdx of its table except DESCR when it is not primary.
Every table has a cdx.

1e. cdxtag naming convensions. (making them consistent for xxx.cdx and tag autogeneration from uk.dbf)
1-col tags are named after the column if short enough, otherwise UKx where x=uknum.
m-col tags are named after the table if short enough and appropriate, otherwise UKx where x=uknum.
Other stray cdx tags not identified in uk.cdxtag are named IDx. These are for order and other purposes.
The order of tags in cdx does not necessarily match uk.uknum order.
All key components have coltyp=C/N/L.
	1 1-col tagname=colnam if short enough and unconditional. Otherwise tagnam=filnam or UKxx or SUBKxx where xx=uknum
	2 m-col concatenation if all coltyp=C
	3 m-col concatenation with str() from mixed coltyp
	4 m-col concatenation with *1000 for all coltyp=N
	5 coltyp=L has iif(colnam,"T","F")
The tag name conventions propagate to all the many autogeneration routines and the FK maintenance routines. It is extensive.
Validation and autocorrection might be concentrated in cdx.prg.


	
1f. compound (multi-col) UK are in dualuk.dbf
Every compound key is in dualuk.dbf with its corresponding basic UK. (sqlnum=1827)

2. subset tables
Virtual (conditional) subset tables are defined subsets of a table defined by the condition uk.ukwhere. 
Every subset table has one or more specific subset UKs (ukcols, where uk.ukwhere>'' '') that are NOT UKs of the whole table.
subfilnum.dbf is the superset of files and subfiles in the RDB (the set of distinct uk.filnam+ukwhere)

3. Foreign Key (FK), parent-child tables
A foreign key is a column or set of columns in a table (the child table) that matches a corresponding uk in a parent table.
Every 1-col foreign key is in fkey1col.dbf along with the child table, the parent table and the parent table UK that matches the child FK.

Every compound forein key is in dualfkey.dbf (and detail dualfkeym.dbf) with the child table, the parent table and the matching parent UK.

4. Colums: Valid Value Sources
Colums are system columns or file colnums. 1-col UK/FK are file columns (primary, secondary, basic, unconditional).
There are two kinds of system columns, valid value sourced columns (particularly multi-table colums) and reusable columns (vvtype=R)
There are 14 file colum types (vvtype) in fcolnam.dbf (2874), but only the 10 sustem column types (vvtype) in colnam.dbf (1177),
	and only 9 of these are valid value source colums (vvtype=PSTQ,UONLC).
vvtype is the primary classification for column types and their valid value sources, but coltyp2 is a secondary system for classification,
	and alias is a secondary system for valid value sources.
	
4a. reusable columns (vvtype=R)
Reusable columns occur in multiple table by name but the values are not coordinated and have no common source table.
There is no relation between reusable columns in two different tables. They do not form foreign key relations.
Every sourced column has a single valid value master source table (colnam.vvsourcfil) (or colnam subsection of codes.dbf) that contains all the valid values for that column.

4b. code table source and T/F colum types (vvtype=C/L/N).
Codes.dbf is a source table that contains the valid values of a number of columns (vvtype=C) by colnam+code, which occur in one or more tables.
vvtype=N is a semilogical binary column that occurs in one or more tables but needs no souruce table because its name is its source.
Codes is the parent of all the tables containing a column with vvtype=C, and vvtype does not need a parent table.
Otherwise, all multi-table sourced columns have one parent master table and one or more child tables.

4c. one-table columns (vvtype=U/O)
Other than vvtype=C/N, columns are one-table or multi-table.
One-table colums are either 
UK (vvtype=U)
not UK (vvtype=O) 
In either case, the table is the source of all the values of the column. There are no foreign keys (parent/child tables).

4d. multi-table sourced columns. (PST,Q)
4dA. non-UK multi-table sourced columns.
Multi-table sourced columns are divided into two types, UK-sourced (vvtype=PST), and non-UK-sourced (vvtype=Q).
The values of colnam with vvtype=Q  inchild tables all come from the one parent table with vvtype=Q, which column,  
	however, the column is not UK of the parent table or FK of the child table.
These Q  values have intuitive meaning and do not need a separate UK source table (although one could be created. change vvtype from Q to P).

4dB. UK multi-table sourced columns
The values of columns with vvtype=p/s/t in child tables all come from the one valid values parent source table with vvtype=PST, which is UK.
P=primary, S=secondary, and T=subset. The only significant column with vvtype=T is gntnum2, which is the UK for the words in GNT ignoring the punctuation rows.
All colnam of vvtype=PSTU have exactly one filnam-colnam in ukcolnam.uksourc=U for the source table.

UK		UK			FK			Whole				VV			basic
1-col	primary	parent		unconditional UK	Source
1		P			P			U
					N
		S			P
					N
m
		P			P
					N
		S			P
					N
		
4dC. prim key
A prime key (vvtype=P) is a primary 1-col UK that is a parent. Vvtype=U may be a primary 1-col UK.
	A primary 1-col UK (fcolnam.filuk=P) may have vvtype=P/R/U/p/t. So prime keys are the subset of primary 1-col UKs that are colnam parents
	(not counting alias parents).

4e. valid value parent-child aliases.
There are two types of 1-col sourced parent-child relations, column name and alias.
The alias relations have a parent alias and a child alias with different column names. 
They are not multi-column, althouh the foreign key relations in fkey1col include both column name and alias parent-child relaitons.
(see colnam.vvpalias colnam.vvpafilnam)

5. sourced columns in child tables.
All columns are previously identified by vvtype:
vvtype=R reusable
vvtype=U/O one-table
vvtype=N T/F columns needing no source
vvtype=C code source table
vvtype=Q non-UK source table
vvtype=PST UK source table.
If columns are in child tables then they have fcolnam.vvtype=pstq if their corresponding valid value parent source UK has vvtype=PSTQ respectively.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (114, N'roots                                                                                                                   ', N'root
parsedinfl.root

syntxsql
1526,1532 suppletive has two roots per semantic simplex. There are 12: the 7 verbs, EIS, EGW, O, OS, OUTOS. ssupplet is in both lexeme and ssmpl.
1527 nonsuppletive has one root per semantic simplex simplex.
1708 ppart=1 has only one root per ssmpl. Nonverbs may have more than one root.
1709 ppmslemma has only one root (a consequence of sqlnum=1831)
1831 the morphological simplex has one root per ppart. If a principal part has more than one root, it needs to start a new morphological simplex.

The root files root and srootnum are extracts from parsedinfl.

Every sslemma-ssart has a unique root except the suppletives.
Compound lexemes may have two (possibly three) roots: parsedinfl.root2.
Root2 an alias of root and unique per lemma-lexart, not simplex.
Normally root1=root, but occasionally some roots are grouped together under root1 (see halfin file dualroot1.dbf)

The root project was completed for the first few roots (see root.rootcmpl=.t.) July 18. root.prg and root2.prg were written then, and root.dbf and srootnum.dbf were organized and parsedinfl.root2/srootnum2 were added. ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (115, N'unicode utf8 system                                                                                                     ', N'
Files:
UTF8			UTF8 master over the three UTF8 detail conversion tables 
UTF8CODE	wordu.prg uses UTF8code.dbf to translate gnt.word into wordu for unicode      
UTF8INDX		xref index to connect FoxPro dbf row (memo) with OpenOffice utf8 file name/path
UTF8M			monotonic UTF8 (unicode transformation format)                                  
UTF8P			polytonic UTF8 (unicode transformation format)            ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (116, N'physical order rows in tables                                                                                           ', N'All tables are physically ordered by filnum.filordcol, a 1-col UK, which is validated by filord.prg and reordered if out of order.
filordcol is also renumbered in the file if filnam.dens and it is not dense. There are 8 types of filordcol, indicated by filnum.filordtyp


		FILORDTYP
dense
	basic parent
		UPB (34)	UK1 dense parent basicUK
		OPB (26)	other dense parent basicUK (UK1-like)
	basic non-parent
		K1B (67)	PRK1 dense non-parent basicUK
		O1B (15)	other dense non-parent basicUK (PRK1-like)
	non-basic non-parent
		R1N (112)	ROWORD dense non-parent nonbasicUK
		O1N (3)	other dense non-parent nonbasicUK (ROWORD-like)
non-dense
		OLB (101)	other non-dense basicUK
		OLN (7)	other non-dense nonbasicUK

components of the filordtyp code:
1 dense non-parent
B basic
K PRK1
L non-dense
N non-basic
O not PRK1/ROWORD/UK1 dense
P dense parent
R ROWORD/3/7
U UK1


UK1, PRK1 and ROWORD illustrate the three filordtyp1 types of dense filordcol UKs.
ROWORD is only used if basic UK does not give the physical order. PRK1 is only used (as a basic UK) for files with no other basic UK.
UK1 is only used as a basic UK parent (vvtype=PS) if the file is a parent that lacks a natural basic UK.
Each of the three filordtyp1 has files with other filordcol names. Non-dense files are divided into basicUK and non-basicUK.

260 of the 366 files have dense filordcol.
159 of those (with  filordtyp=UPB, OBP, K1B, R1N) have instructions on how to recreate filordcol with uknum>0 or filordSQL (which may be a program). The rest of the dense ordering UKs (filordcol) are ordered manually and conceptually.
  

FILUK															VVTYPE
P	primary 1-col UK of file (UK1)								P primary parent (prime) 
S 	1-col UK of subset										S secondary parent UK
U	secondary 1-col UK of file (PRK1 and ROWORD)		T secondary parent on a subset
S->T															U 1-table (nonparent) UK

The correlation between filuk and vvtype is fairly poor since vvtype is a column type while filuk and basicuk are filnam-colnam types,
	or we should say that basicuk-colnam is per file.								
SELECT filuk,vvtype,COUNT(*),MIN(filnam+colnam),MAX(filnam+colnam) FROM fcolnam GROUP BY filuk,vvtype
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (117, N'each                                                                                                                    ', N'
functional distribution of EKASTOS where there are 2 adverbial EACH and the rest are ordinary substantivals
SELECT r.dfunc,r.acdfunc,r.acfpair,r.grel,r.report,a.semfunc,a.case,COUNT(*) from gnt a,report r WHERE a.lemma=''EKASTOS '' AND a.report=r.report GROUP BY r.dfunc,r.acdfunc,r.acfpair,r.grel,r.report,a.semfunc,a.case

functional distributions of adverbial nominatives (all to a verb)
SELECT grel,acfpair,report,class,COUNT(*),COUNT(distinct lemma),MIN(lemma),MAX(lemma) FROM gnt WHERE dfunc=''B'' AND case=''N'' GROUP BY grel,acfpair,report,class
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (118, N'anarthrous nominative participles of link verbs                                                                         ', N'SELECT b.dfunc,b.grel,b.acfpair,b.report,b.grel2,b.report2,COUNT(*),b.tens FROM gnt a,gnt b,lexemev l ;
	WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND b.art='' '' AND b.class=''p'' AND b.case=''N'' ;
	AND l.verbtype=''e''  GROUP BY b.dfunc,b.grel,b.acfpair,b.report,b.tens,b.grel2,b.report2
SELECT b.dfunc,b.grel,b.acfpair,b.report,b.grel2,b.report2,COUNT(*),b.tens,MIN(b.kaigrp) FROM gnt a,gnt b,lexemev l ;
	WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND b.art='' '' AND b.class=''p'' AND b.case=''N'' ;
	AND l.verbtype=''e''  GROUP BY b.dfunc,b.grel,b.acfpair,b.report,b.tens,b.grel2,b.report2

MAINLY CIRCUMSTANTIAL OR PERIPHRASTIC	
Most anarthrous nominative participles of link verbs are circumstantial (adverbial) or periphrastic (adjectival).
The only substantival ones are a few rare subjects, vocatives and one predicate complement with a genitive modifier.

THE VOICE
Most anarthrous participles of link verbs are present except for perfect periphrastic participles.
They are rarely aorist (except report=FINAO and a few report=CIRE and one report=BPABS).
There are no aorist predicate complements.

Anarthrous circumstantial participles of link verbs are rarely perfect, but perfect periphrastic is common.
The only reason for other predicate participles of a link verb besides periphrastic (PCJPP,PNJP) is to coordinate with adjectives.


THE PREDICATE DISCRIMINATOR BETWEEN CIRCUMSTANTIAL AND PREDICATE ADJECTIVAL PARTICIPLE.
The matrix verb of a participial predicate complement may not have other predicate besides conjunctions or the negative
	unless it is conjunct sibling of a predicate adjective.
Conversely, the matrix link verb of the circumstantial participle requires predicate besides conjunction and negative.
 
SELECT b.dfunc,b.grel,b.acfpair,b.report,b.grel2,b.report2,COUNT(*),b.tens,MIN(b.kaigrp) FROM gnt a ;
	inner join gnt b on a.gntnum=b.hdptr AND b.art='' '' AND b.class=''p'' AND b.case=''N''; 
	inner join lexemev l on a.lemma=l.lemma AND  l.verbtype=''e''  ;
	GROUP BY b.dfunc,b.grel,b.acfpair,b.report,b.tens,b.grel2,b.report2

SELECT b.dfunc,b.grel,b.acfpair,b.report,b.grel2,b.report2,COUNT(*),b.tens,MIN(b.kaigrp) FROM gnt a ;
	inner join gnt b on a.gntnum=b.hdptr AND b.art='' '' AND b.class=''p'' AND b.case=''N''; 
	inner join lexemev l on a.lemma=l.lemma AND  l.verbtype=''e''  ;
	left outer join gnt p on a.gntnum=p.hdptr  and p.class<>''p'' and p.dfunc<>''C'' and p.report<>''SUBJ'' and p.report<>''VOC'';
	where not isnull(p.gntnum);
	GROUP BY b.dfunc,b.grel,b.acfpair,b.report,b.tens,b.grel2,b.report2

SELECT b.dfunc,b.grel,b.acfpair,b.report,b.grel2,b.report2,COUNT(*),b.tens,MIN(b.kaigrp) FROM gnt a ;
	inner join gnt b on a.gntnum=b.hdptr AND b.art='' '' AND b.class=''p'' AND b.case=''N''; 
	inner join lexemev l on a.lemma=l.lemma AND  l.verbtype=''e''  ;
	left outer join gnt p on a.gntnum=p.hdptr AND p.class<>''p'' AND p.dfunc<>''C'' AND p.report<>''SUBJ'' AND  p.report<>''VOC'';
	where not isnull(p.gntnum);
	GROUP BY b.dfunc,b.grel,b.acfpair,b.report,b.tens,b.grel2,b.report2
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (119, N'list of justification systems                                                                                           ', N'A justification is a reason for an exception or subcategory.
	Often it may be an exception to a general rule that may be listed in codpol or syntxsql.
It may be autogenerated by a population routine or it may be manually coded.
If it is manually coded, the code values for the justification may be enforced with syntxsql.dbf or not.
	(Many justifications are required by syntxsql, but the value of the justification code itself is not usually enforced if manual)
From another perspective, the exceptions may be considered legitimate constructions.
	This is due to the fact that a violation of a general rule may become regular if the exception is described and considered regular.
From another perspective, the exceptions may be considered types, kinds, classification of the members of a particular construction.

Justification is a subcategory of exception, which is a subcategory of type/category/classification/kind. 
Exception and type are descriptions, not reasons, although they may have reasons.
The resons may make the exceptions regular or they may not.

justification	master			coded location					generalization
ALTJUST		CODES		LARG_ALTJUST.ALTJUST
ATTRSJUST	ATTRSJUST	GNT.ATTRSJUST (ALTJUST1)	attributive scale 
ELJUST		ELJUST		GNT.ELLIPS						elliptically supplied rows of GNT', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (120, N'Dec 2018 modular report derivation (rrepder-grel2rep)                                                                   ', N'8Sep19 the rrepder-grel2rep system overview.
The rrepder (4th report derivation project) along with the acfpair and grel decision trees (and the follow-up purpose grel2rep autosyntax) was started Dec18 but kicked into high geer Aug19.
1. It first aims at a derivation sql per report in report.rrepdersql for all reports.
The standard determinants are significantly expanded from the previous 4 report  derivation projects) including acdfunc and claustyp and kaigrp-distldep-distlhd-corresp with the exception (below 0.6 pct) housed in justreas primarily.
see colnam.comment under RREPDERSEM for the critical centrally maintained list of standard determinants.
2. It second, with the rrepder derivaiton SQLs as a springboard, it aims at derivation sqls for grel and acfpair an report-differentiation decision trees for reports within grel with rrepder.prg and grelder.prg
3. Finally, with the report differentiation grel decision trees as specs, the goal is grel2rep automation to jump from mere "derivation" (=validation) to actually facilitate period coding and completion by interactive report autopopulation from grel input. When coders like Randy Leedy participate, the input will be grel rather than report because report is merely technical (although vital to grammatical rules, constructions and policy) and too obscure to learn.
At this time 8Sep19, the rrepder part1 is 2/3 done; the decision tree part2 is 1/4 done; the grel2rep part3 is barely started (not even inducted)
each report/grel/acfpair derivation SQL is accompanied by an enumerated condidions list.

Parts of the rrepder-to-grel2rep system
Part1
rrepder.prg (unscheduled validation utility against report.rrepder)
report.rrepder/rrepdersql/rrepdersem/rrepderex
rrepderx.dbf (documentation support table for part1)
sql for part1 project progress tracking
SELECT dfunc,acfpair,COUNT(*),SUM(IIF(EMPTY(rrepdersql),0,1)) as done FROM report GROUP BY dfunc,acfpair INTO CURSOR repder_proj_progress
BROWSE LAST FOR done<cnt

Part2
grelder.prg (unscheduled validatino utility against both grel and acfpair)
grel.grelsql, grel.comment2 (the decision tree for differentiating report within the grel)
acfpair.acfpairder, acfpair.comment2 (decision tree for differentiating grel within acfpair)
Part3
grel2rep.prg/dbf (temp) more coming



6Dec18 
modular report derivation system (it is called modular because it is broken into one rrepdersql per over 400 reports 
	where the rules can be readily located and viewed individually by report
	instead of conglommerated into massive programs that were harder to search before.
	(25Mar19 To be frank, I know that many of the program report derivations were conclomerated in a variety of complex manners in the programs
	(but I do not see why some effort could not be made to mine those programs and transfer the report SQLs to report.rrepdersql.
	(Likewise, I do not know why rrepder needs to supplant repderiv/2/3.prg instead of merely supplementing them. 
	(Why are they obsolete? I suppose too many report/grel/acfpair changes have been made and they don''t even come close to running any more.
	(Clearly the modularity idea extends primarily to the rrepder.prg run, to eliminate the extreme fragility due to intertwining complexity
	(not just searchability, so that the specific places where the rrepder program fails due to changes, water under the bridge, can be pinpointed.
	(So modularity is clearly a better focus of the new report derivation system than inheritability of grammatical tags by the GNT occurrences,
	(because report.repdersql is not actually even an inherited attribute anyway, because it is a derivation procedure and not even an attribute).
(see projnum=31 for the previous now abandoned report derivation systems.

1. PAST HISTORY
Report derivation is a vaste job, one that I have spent years on at least twice before and abandoned.
I actually completed it twice (repderiv.prg and repderiv.dbf) and finally abandoned both efforts because the attributes were not grammatical tags of GNT (not inheritible by ancestry).
Then I started the report derivation project again a third time with repderiv3.prg two years ago but found it hard and let it trail off.
There are also numerous report decision tree parts of it in report_decision_tree, codpol, syntxsql, various comments for grel, report, acfpair.
This is the beginning of the new, modularized repderiv system (3b), that has so many massive but now junked predesessors.
A difference between this report derivation system and the previous ones, besides the modularity located at the gnt occurrence inheritable report level, 
	is the flexibility of assumptions (given input for the derivation) (in lieu of the previous system of supplied exceptions).
Like past abandoned uninished repderiv3, the licencing relies on hlemrepsem as a non-exceptional determinant.

2. COLUMNs and PRGs of the modular report derivation system
The modular report derivation system (rrepder) consists of rrepder.prg, report.rrepder (M), report.rrepdersem=T/F, report.rrepdersql (M) and lexemev.disclem=T/F

3. The main givens/assumptions/inputs/determinants are lexico-syntactical and licensing
	a. class, lxcat, dfunc, lemma, (lexeme, lexemev and their attributes like verbtype, etc) and morphological attributes like parsing, case, truepass
	b. hdptr, hclass, hlxcat (which together with dfunc largely determines fpair, which helps determine acfpair),h.dfunc h.lemma, and morphological attributes like parsing, truepass
	c hlemrepsem where the head lexically licenses the report.
	d lemrepsem where the lemma lexically licenses the report (for all closed classes and more)
	
The rrepdersql are divided into those that are lexico-syntactically derived (report.rrepdersem=.F.) and those that need semantic help (report.rrepdersem=.T.).
This more flexible system (which aims at reducing the of semantic derivations and the extent of the semantic inputs)
	differs from the previous systems based on a list of coder-determined decisions/interventions (i.e.semantic) exceptions 
	which I strove to minimize.
Notice that the modular report derivation provides a necessary and sufficient test method for each report
	a sort of focused syntxsql.dbf, an  inherited constraint, not an inherited attribute,
	and is technically and conceptually not that different from the previous report definitions.
The main difference is that each test constraint is isolated and associated with a report.

4. scope, the scope of rrepder.prg is probably hdptr>0 for dependents. It is not limited to periodcmpl=P, although dependent reports it may implicitly be limited to hdptr>0.
	It may include optinal periodcmpl=P limits such as hierpair.

[this defect is remedied in rrepder.prg]
5. 25Mar19 This report derivation system is lacking any kind of statistical success rate evaluation system (a counterpart for the previous exception rate),
	beyond the crude all-or-nothing rrepdersem logical operator on the report,
	to evaluate the complete rate. 
	Task create the sql memo report.rrepderex statistical and exceptional determinant documentation system
	and incorporate it in repder.prg as a statistical output.
	
	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (121, N'Dec 2018 pleonastic, redundant, duplicated, resumptive constructions                                                    ', N'30Dec18
*not done coordinate paired report=SUBJP (report.repdersql), phras2=RESUM, semfunc=REP (for report=APP), report=PPEND/OPEND
resumptive, redundant, pleonastic, repetition of appositive, OPEND (for NPEND of pronoun)
Also compare report=''BKAQN, OPN'' EIS KAQ EIS.
What are the necessary and sufficient conditions for RESUM?
Why is RESUM on the APP in RM 3:22 along with semfunc=REP? Are the two dual coded?
Look at the comment in sqlnum=1736 and develop it (the sql is inadequate)
  SELECT a.word,b.word FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report$''OPEND,PPEND''
SELECT a.dfunc,l.verbtype,b.case,isnull(ll.lemma),b.art,l.disclem,lx.prontyp,b.* FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND a.case=b.case AND b.class$''OoJ'' AND b.case$''NAD'';
	INNER JOIN lexemev l ON l.lemma=a.lemma and l.lexart=a.lexart;
	INNER JOIN lexeme lx ON lx.lemma=b.lemma;
	LEFT OUTER JOIN lemrepsem ll ON b.lemma=ll.lemma and ll.report=''SUBJP'';
	WHERE a.class=''p'' AND a.dfunc=''B'' AND b.report=''SUBJP'' INTO CURSOR temp1
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (122, N'Apr 2019 difference between AUTOS and AUTOU                                                                             ', N'3April19 There is a lot of complex documentation and syntxsql constraints on the difference between AUTOS (class=o,lxcat=J) and AUTOU (class=O,lxcat=S) for the purpose of being able to divide pronouns along functional lines the way nomina were divided in the 18th century into adjective and noun. However, the differentiating criteria are very simple. The class defaults to O unless exceptionally one of three syntactical/parsing conditions occur:
AUTOS all adjectival or nominative or articular (dfunc=J or case=N or artp=A) 380 (all but 10 with dfunc) 7%
AUTOU all others, 5221, (2038 with dfunc=blank) 93%.
3April19 AUTOS with class=o has one of 3 conditions: case=N, dfunc=J, artp=A, otherwise it is AUTOU with class=O.
*The complete discriminating SQL between AUTOS and AUTOU would be:
SELECT * FROM gnt WHERE lemma=''AUTOS '' and NOT (case=''N'' OR dfunc=''J'' OR artp=''A'') OR lemma=''AUTOU '' AND (case=''N'' OR dfunc=''J'' OR artp=''A'')
see sqlnum=892

The project is virtually completed and there is essentially no way for any of the uncoded AUTOU to become articular or adjectival, although this could conceivably happen. ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (124, N'Aug 2019 rifts                                                                                                          ', N'SELECT a.word,a.gntnum,a.mvlev,b.word,b.gntnum,b.mvlev,c.mvlev,c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.hdptr AND a.lxcat=''V'';
	LEFT OUTER JOIN gnt b ON b.lxcat=''V'' AND b.is=a.is AND a.senrn<b.senrn AND b.senrn<c.senrn AND a.mvlev=b.mvlev;
	WHERE c.periodcmpl=''P'' AND c.lxcat=''V'' AND NOT ISNULL(b.gntnum) INTO CURSOR fullrifts
I eliminated the rift in HB 2: 9 by converting the OPWS clause to be headed by PAQJMA instead of the participle.
I eliminated the rift in LK 22:37 by changing DOSUN to SUBJ to put the subjct in control.

The rift in 1Q 1: 5 is caused by a vocative that has a participial attributive.
The trouble is that it must have a finite head, and this causes a rift
	because the participle is at level 2, same as the previous unit
	but the unit after the participle is a dependent of the previous unit.
The meaning is unambiguous and the rift is only technical, but it is real in the syntax constraint.
There are a number of vocatives with verbal attributives,
	but all except this one come at the beginning of the independent clause and are not subject to such a rift.
The only solution to the rift that I can think of just now is to relax the finite head restriction on the vocative
	to allow it to come closer to its head.
It is intuitively unreasonable, but I don''t think it would cause any harm or confusion (my only excuse).

	
SELECT a.word,a.gntnum,a.mvlev,b.word,b.gntnum,b.mvlev,c.mvlev,c.* FROM gnt c INNER JOIN gnt a ON a.gntnum=c.hdptr AND a.lxcat=''V'';
	LEFT OUTER JOIN gnt b ON b.lxcat=''V'' AND b.is=a.is AND a.senrn>b.senrn AND b.senrn>c.senrn AND a.mvlev=b.mvlev;
	WHERE c.periodcmpl=''P'' AND c.lxcat=''V'' AND NOT ISNULL(b.gntnum) INTO CURSOR fullrift2
*fortunately there are no reverse rifts
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (125, N'Sep 2019 projects to extend report.artic                                                                                ', N'The project to extend the values of report.sartic [conclusion: don''t extend. leave only Y/N/mixed]
dfunc %of total, % articular
S		39%		35%	but the majority of reports are mixed and only 12% are exclusively articular
J		22%		4%		attributive reports are unmixed, the majority anarthrous 
B		19%		2%		the majority of reports must be anarthrous
C		13%		0%		all anarthrous
i		7%			0%		--

15% of words are articular but only 1.5% are in reports that MUST be articular.
report.artic is a useful but minor determinant.
In contrast, report.sartic is a major determinant for acfpair=Js/Zs (29% of words)
(75% of attributives or substantival modifiers have articular heads and virtually all are required by sartic: excelent correlation)

After examining the miniscule percent of artic=1/S, I have decided to remove these 2 statuses as being pedagogically more trouble to learn than useful.

SELECT a.dfunc,a.art$''aA2'' as art,a.report,r.artic,CHRTRAN(r.artic,''1S'',''  '') as artic2, FROM gnt a,report r WHERE a.report=r.report AND a.periodcmpl=''P'' AND a.class>'' '' INTO CURSOR temp1
*44723

SELECT dfunc,COUNT(*),ROUND(COUNT(*)/447.23,0) as pct,SUM(IIF(art,1,0)) as artcnt FROM temp1 GROUP BY dfunc INTO CURSOR temp2
SELECT *,ROUND(artcnt*100/cnt,0) as  pctart FROM temp2 INTO CURSOR temp3

SELECT dfunc,CHRTRAN(artic,''1S'',''  '') as artic2 FROM report INTO CURSOR temp4
SELECT dfunc,COUNT(*),ROUND(COUNT(*)/4.12,0) as pct,ROUND(SUM(IIF(artic2=''Y'',1,0))*100/COUNT(*),0) as pcty FROM temp4 GROUP BY dfunc INTO CURSOR temp5

SELECT dfunc,artic,COUNT(*),SUM(cnt) FROM report GROUP BY dfunc,artic
The majority of adverbial and all conjunctive are anarthrous, but about a quarter of adverbial are mixed.
All attributive are unmixed, and about 25% must be articular.
Two thirds of stubstantival are mixed and only 10% must be articular. ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (126, N'Nov 2019 MEN construction. mensigned system                                                                             ', N'The MEN constructions are not documented in projects or syntxovervw or codpol yet, but are well designed and fairly easy to understand.
The basic idea is that the gntnum of MEN is mengrp and then we have the sign and the signed.
Start by seeing which of the 8 kinds of construction is being added and see howmany slots are needed. The sqlnum constraints may detect these.
Then add the MEN number to mengrp and add the mensigned rows along with the mencnst and then brow for mencnst=x to see the row pattern for that construction.
SELECT m.mencnst,m.mensign,m.mensigned=a.hdptr,a.* FROM gnt a left OUTER JOIN mensigned m ON a.gntnum=m.mengrp AND a.gntnum=m.mensign WHERE a.report=''MEN''
Four of the 8 MEN constructions are MEN contrastant lists.
Operationally the first sign in the MEN contrastant list is grel=MEN and lemma=MEN
	and the MEN hdptr points to the first contrastant in the list, often a substantivized article;
	i.e., the MEN conjunction (lexeme) floats with no other conflicting syntax or head.
In contrast, the subsequent or other contrastant markers (often DE) do NOT use hdptr to report to the contrastants but have regular syntactical functions like MCONJ or K.
The sign-signed contrastant relation of all the members of all the MEN constructions (the mensigned syntax) 
	lies in mensigned.mensigned-mensign, not in GNT.dbf or its attributes.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (127, N'Aug 2020 modrul                                                                                                         ', N'The modrul system is a modular rule system that organizes syntxsql.dbf rules under modruloutlin.dbf for the GCUI scr system for user interfact interaction to view the GNT instances of the rules and their exceptions and the corresponding statistics.

modruloutlin.dbf is a halfin extract basis for the GC tables rul.dbf, rulnumsql.dbf and modrul

modrul.prg validates modruloutlin.dbf

10Feb22 comparison of the rule systems 
1 ACCRUL, ACCRUL0, ACCRUL0D, ACCRUL2, ACCRUL2, ACCRULED, QDACCRUL (accent rule tables)
2 GCRUL (extension of  syntxsql.sqlnum, UK=sqlnum only 15 rows) apparently better labels from the rule perspective than syntxsql.into
3 MODRULMOD (halfin MODRULOUTLIN UK=modrulmod), RULNUMSQL (m-m xref between rulnum and sqlnum. almost sqlnum=UK)
	RUL (currently only used or agrement) UK=rulnum, modrulmod-modrul
	GCRUL and RUL/MODRUL should be combined and made an extension of syntxsql?)
4 NEGMORUL (part of cnst system for negatives) essential but limited, but the sqlnum in the 4 negmorul is incomplete and useless, not an xref
	negrul.negmorul is incomplete and not a programmatic link between sqlnum and cnstnum as it appears
	Instead the link between negmorul and cnst is cnstpast.nemorul.
5 JUSTREAS JUSTREAS_XREF detail of gntnum but sometimes used in syntxsql as a substitute for exapproved.sqlnum-gntnum
6 CODPOL UK=codpolnum (outline)
	CODPOLSQLNUM UK=codpolnum+sqlnum (m-m xref between codpolnum and sqlnum)
EXRUL (master for exapproved.exrul) underdeveloped system. exapproved should be replaced by justreas.
RULES UK=rulenum (background info, only 4 rows, parallel to syntxovervw)
CNSTRULES (very very obscure cnst table with UK=cnstrule vvtype=U)
The modrul and codpol systems are both decodes of syntxsql
	but modrul focuses on the syntax rule generally stated
	whereas codpol focuses on the coding policies/requirements for the table and column normalization,
		which I think is better for negmo.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (128, N'Sep 2020 prepositional prefixes                                                                                         ', N'gnt.PREPPRFX  identifies the 5 prepositional prefix constructions
SELECT g.PREPPRFX,COUNT(*),c.descr100 FROM gnt g,codes c WHERE c.code=g.PREPPRFX AND c.colnam=''PREPPRFX'' GROUP BY g.PREPPRFX,descr100
*the 5 preositional prefix constructions

*This view viewid=180 gives the chain of joins for the 4 prepositional prefix tables/columns: lexeme, lxprefix,slxprefix, sprep/sprep1 if the head is verbal.
Note that the original morpheme parsedinfl.prefix is not involved because the prefix variables are lexicalized and standardized.

SELECT a.ntword,s.sprep,s.sprep1,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND a.lxclass=''V'' AND b.class=''P'' ;
	INNER JOIN lexeme l ON l.lemma=a.lemma and l.lexart=a.lexart INNER JOIN lxprefix x on x.lxprefix=l.lxprefix;
	INNER JOIN slxprefix s ON x.slxprefix=s.slxprefix
*1056 prepositions dependent on preositional prefix verbs
SELECT a.ntword,s.sprep,s.sprep1,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND a.lxclass=''V'' AND b.class=''P'' ;
	INNER JOIN lexeme l ON l.lemma=a.lemma and l.lexart=a.lexart INNER JOIN lxprefix x on x.lxprefix=l.lxprefix;
	INNER JOIN slxprefix s ON x.slxprefix=s.slxprefix AND (b.lemma=s.sprep OR b.lemma=s.sprep1);
	ORDER BY s.sprep,s.sprep1,a.lemma,a.gntnum2 INTO CURSOR pp_match_prepositional_prefix
*176 out of 1056 (17%)
SELECT a.ntword,s.sprep,s.sprep1,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.class=''P'' ;
	INNER JOIN lexeme l ON l.lemma=a.lemma and l.lexart=a.lexart INNER JOIN lxprefix x on x.lxprefix=l.lxprefix;
	INNER JOIN slxprefix s ON x.slxprefix=s.slxprefix AND (b.lemma=s.sprep OR b.lemma=s.sprep1);
	ORDER BY s.sprep,s.sprep1,a.lemma,a.gntnum2 INTO CURSOR pp_match_prepositional_prefix
185
*Note that prepositional duplications are rare in other classes
SELECT a.ntword,s.sprep,s.sprep1,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND a.lxclass=''V'' AND b.class=''P'' ;
	INNER JOIN lexeme l ON l.lemma=a.lemma and l.lexart=a.lexart INNER JOIN lxprefix x on x.lxprefix=l.lxprefix;
	INNER JOIN slxprefix s ON x.slxprefix=s.slxprefix AND (b.lemma=s.sprep OR b.lemma=s.sprep1 OR b.lemma=''AP'' AND s.sprep=''EK'');
	ORDER BY s.sprep,s.sprep1,a.lemma,a.gntnum2 INTO CURSOR pp_match_prepositional_prefix
*187
*Note that the APO=EK equivalence picks up an extra 13 matches.


SELECT f.filnam,f.vvtype,u.ukcols,u.cdxtag,c.* FROM fcolnam f INNER JOIN colnam c ON f.colnam=c.colnam AND systcol=''PREFIX'' ;
	LEFT OUTER JOIN uk u ON u.filnam=f.filnam AND f.colnam$u.ukcols INTO CURSOR prefixsyst
SELECT distinct colnam,filnam FROM fcolnam WHERE colnam in (SELECT colnam FROM colnam WHERE systcol=''PREFIX'')
The prepositional prefix system is a subset of the prefix which is a part of the trunk morpheme system used in simplexes, conjugations and declensions.
The morphological columns (in tables) of the systems are
1 prefix		prefix		parsedinfl,		ptcmlexeme 
2 lxprefix	lxprefix		parsedinfl		lexeme (redundant for SQL efficiency)
3 slxprefix	slxprefix	prefix,lxprefix
4 preftyp	(slxprefix)
5 prefinit	(slxprefix)
6 sprep	(slxprefix)					lexeme (redundantforsQL efficiency) sprex, the morphological linchpin of the system, is a conditional subset UK of slxprefix.
7 sprep1	(slxprefix)					alias of sprep but happens not to be used in the prepprfx system by the Greeks, oddly.
The one syntactical column giving the 5 head-dependent prepositional prefix selfjoin constructions:
1 prepprfx	(gnt) decoded in code.dbf

sprep, the linchpin of the morphological prepositional preposition system, is tricky
1. sprep is a virtual alias of lemma for lxclass=P, and so used in the 5 prepprfx constructions and their autogeneration and maintenence in syntxsql, but is not coded as such because it is not a literal alias.
2. sprep is an actual alias of slxprefix where preftyp=P but is also not coded as such in vvtype/acoltype because such info confuses the fact that it is also a subset UK with vvtype=T
	and the alias info is obvious at a glance and does not need validation in the alias valid value system. (gntnum2 is the typical vvtype=T but it has no acoltype, either parent or child)
	




There are 5 prepositional prefix constructions gnt.prepprfx, coded on the dependent.
Their autopopulation routines are in codes.comment and the maintenance sqlnum are given there too.
All 5 are head-dependent selfjoins with hdptr as the FK, but with the head verb/noun having an actual or virtual prepositional prefix identified by lexeme.sprep (standardized prefix preposition).
The critical attribute is lexeme.sprep, which subselects the head dependent relations, which is actually redundant in lexeme since it is inherited from the grandfather slxprefix.dbf.
	but put in lexeme for SQL execution efficiency since the gnt.prepprfx=D sqlnum=2145 is very slow.

1. Prepositional Prefix origin table: parsedinfl.dbf
	From morphological origen all 3 of the perpositional prefix tables are extracted. So they are all technically valid value parents of parsedinfl.dbf.
2. Prepositional Prefix specific tables:
LXPREFIX		lexical prefix (UK=LXPREFIX)  relation between the lexical prefix (338) and SLXPREFIX standard lexical prefix (229)


PREFIX		prefix  (UK=PREFIX)     relation between the inflection prefix (341) and SLXPREFIX the standard lexical prefix (269)
SLXPREFIX	standardized lexical prefixes (SLXPREFIX), prepinit, sprep, sprep1,preftyp
Both prefix.dbf and lxprefix.dbf have the foreign key slxprefix into the parent slxprefix.dbf where the critical attribute sprep resides
	both as a conditional subset UK (ukwhere is preftyp=''P'') of sprefix and as an alias of sprefix.
All three of these 
	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (129, N'grave or accute oxytone                                                                                                 ', N'How is the grave or acute status of a word known once the contextual accent rule is known?
Look at accrul2.dbf and particularly acctyps.

7 of the 31 rules are unaccented:
	proclitic 1 (iacctyp=P),
	unaccented elided 4 (iacctyp=U) , 
	Hebrew 14 (iacctyp=H),
	enclitic 28,29,30,31 (iacctyp=E).

3 of the 31 rules are nonoxytone: 5,13,15
3 of the 31 rules are unenclitic 6,16,22,23


8 of the 31 rules are acute: accrul2=2,8,9,0,11,12,25,27
accrul2=7 is grave
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (130, N'Nov 2020 accents (new system)                                                                                           ', N'1. Tables

Absolute Accent tables (11 filnam +)
quant ord	acc typ ord		infl			contextual		morph 1		morph 2
accrul0	accrul0d		infl			accrul2		cls				diacrit6			
accrule	accruled		parsedinfl	acchain		fgacc			glet
accrul		(accruld)		[qdaccrul]	carap			utf8omega2	isubpos
[ddattrib]	[ddacctyp3]				iacctyp			utf8			
[accsylshft]							iacctypduo		utf8index
										iacctypdu		utf8m
										clitic			utf8p
										caraptyp7s
										accsect
[scope=derived declensionals (dd) only] (accruld is a secend UK for accrul, same entity, different order)
ddattrib,accsylshft,ddacctyp3 all compare the actual accent to the lemma accent, but qdaccrul is not a comparison



******************************************************************** Old below
1. noncontextual accents (accent type cacctyp for nonclitics normalized per )
ACCINFLTYP (codes)			
	ACCRUL1.dbf
		ACCRUL.dbf  (master, parent )	infl.dbf (parent of parsedinfl.dbf via mword. parsedinfl inherits infl.cacctyp)
			parsedinfl.dbf (child via  FK=parsedinfl.accrul))
attribute masters of accrul ACCSYLSHFT, ACCTYPS, ACCINFLTYP          
*distribution in view.dbf
SELECT a1.accinfltyp,ai.descr as accent_inflection_type,a.accrul1,a1.descr as accent_rule,p.accrul,;
	a.descr as accent_rule_detail,i.cacctyp,COUNT(*),c.descr100 as accent_type ;
	FROM parsedinfl p,accrul a,infl i,codes c,accrul1 a1,accinfltyp ai;
	WHERE ai.accinfltyp=a1.accinfltyp AND a1.accrul1=a.accrul1 AND c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND a.accrul=p.accrul AND i.mword=p.mword ;
	GROUP BY a.accrul1,a1.descr,p.accrul,a.descr,i.cacctyp,c.descr100,a1.accinfltyp,ai.descr INTO CURSOR accent_type_per_absolute_accent_rules

2. contextual accents (oxytone grave/acute, second accents, and clitic accents)
2a. CLITICS.dbf	ACCSECT (codes)	2d IACCTYPDUO.dbf		IPACCTYPDU.dbf		
2b. ACCHAIN.dbf		2c ACCRUL2.dbf		IACCTYP.dbf				IPACCTYP	(codes)		GNT.dbf
		ACCLINK.dbf (UK=FK=gntnum) parent FK: acchain, accrul2, iacctypduo

accsect (codes)
	accrul2.dbf (inherited by gnt from acclink via gntnum), iacctypduo.dbf, acchain.dbf
		acclink.dbf
			gnt.dbf
SELECT a2.accsect,c.descr100 as accent_section,a.accrul2,a2.descr as contextual_accent_rules,COUNT(*) FROM gnt g,acclink a,accrul2 a2,codes c WHERE c.colnam=''ACCSECT '' AND c.code=a2.accsect AND a.accrul2=a2.accrul2 AND a.gntnum=g.gntnum GROUP BY a.accrul2,a2.descr,a2.accsect,c.descr100 INTO CURSOR contextual_accent_rules
*31 contextual accent rules (gnt-acclink-accrul2-accsect)



attribute codes 
	clitics.acctype
	iacctyp.ipacctyp
	ipacctypdu.ipacctyp2
	iacctyp.clitictype
	accrul2.linkbreak
	accrul2.accrul2typ
	iacctypduo.linkgrav
	acclink.acclinktyp

	
SELECT f.filnam,c.* FROM filnam f,colnam c,fcolnam x ;
	WHERE f.systcol=''ACCENT'' AND f.filnam=x.filnam AND x.colnam=c.colnam AND c.vvtype=''C''

accrul2 (contextual accent rules, 25) determine
	1	the link status of all words (whether linkbreak=L/B (for determination method see colnam.comment under colnam=LINKBREAK and sqlnum=2138
			although the system method to determine it is complex, there is only one linkbreak answer per accrul2 and iacctypduo and grave status known to the speaker.
			linkbreak is indicated by acclink.dbf, not  by accrul2.dbf.
	2	the accent type (cacctyp) of all clitics (cacctyp=AOP or blank for iacctyp=PpIeE)
	3	the acute or grave accent of all oxytone words (accent=A/O for cacctyp=O and iacctyp=Nep)
	4	the second accent (accrul2=19)
Resolution: These 3 goals are resolved for the user by temp370.prg and described in the MAC writeup on contextual accents.
In a trade-off, the number of rules could contextual accent rules (accrul2) could have been multiplied to specify the answer to each of these requirement
	for each rule, but the gain in operational simplicity would have been more that lost in the complexity of the 25 rules.
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (131, N'scope                                                                                                                   ', N'The gntscope per gnt.COLNAM (colnam.gntscope) is a code in codes (colnam=GNTSCOPE)
	that triggers an individual scope validation in vvscope.prg
	that validates that all rows of the gnt.colnam whith that gntscope 
		with the stated condition (e.g. periodcmpl=P) are non empty
	and validates that all rows of the gnt.colnam with that gntscope
		with the stated empty condition (e.g. periodcmpl=blank) are empty.
colnam.gntscope are only valid for fcolnam.emptyval=E (not emptyval=N) because their scope is already known as ALL.
*30% of the 142 qualifying columns in GNT have no scope constraints
*	because they are populated manually by considerations that lack independent objection identification methods
*	or because the population routines are too complex and indirect.
A serious defect/limitation of the program is that it does not identify and constrain the scope for the other tables than gnt.dbf.
vvscope.prg constructs the 2 validation SQLs per gntscope on the fly and executes them and stores the errcnt and SQL.
Error Hits stop the program for fixes (often fixed with maintuk1.sql) 
Normally the iff and only-if cond', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (132, N'RDB 2                                                                                                                   ', N'Note that topfcnum=6 organizes the GC RDB system filnam,colnam,sqlnum,viewid resources in  fcorganizoutlin.dbf (viewoutlin, syntxsqloutlin).
(run temp61.prg for GC system validation)

*1. 355 basic vv source UK colnam for the 377 filnam (these 355 basic vv source UK are the common hinge between filnam entities and vv colnam "entities".)
*	A. 335 basic source UK non-alias (core) colnam ACCRUL.ACCRUL
		319 of these basic source 335 UK have a 1-1 relation with 319 core filnam
		but 16 of these UK have a relation to a core filnam and one or more same-name extension filnam (22 samename extensions)
	WAIT WINDOW 319+16+20=355 vv source basic UK
	WAIT WINDOW 319+16+20+22=377 filnam (335 core tables/entities and 42 extensions with 355 distinct UK)

*	B. 20 basic source UK alias extension colnam 1-1 with filnam ACCHAIN.ACCHAIN alias of GNTNUM
*iI 110 nonbasic (extra) different vv source colnam that are extra UK of the 377 tables.(the 465 vvUKs all have vvtype=PSU1 and none of the non-UKs have vvtype=PSU1
*III 760 valid value (CS wide) non-UK columns (no unconditional UKs). Every vv nonUK could be made into an entity by making its virtual file a real one.
*IV 36 reusable colnam (1 third UK, 2 thirds not). These 36 colnam have no CS system-wide valid value source table.

WAIT WINDOW 355+110+760+36=

SELECT u.uksourc,u.basicuk,f.vvtype,f.acoltype,COUNT(*),MIN(f.colnam+f.filnam),MAX(f.colnam+f.filnam) FROM ukcolnam u INNER JOIN uk ON uk.filnam=u.filnam AND uk.uknum=u.uknum AND u.compord=0 AND EMPTY(uk.ukwhere);
*465 VVUK colnam
*	377 basic UK for the 377 entities (335 source and 23+19 extension)
*	other 122 non basic VV UK
SELECT * FROM colnam WHERE vvtype$''PUS1''
*464 colnam with vvtype=PUS1 out of 1257
*1 SUBORDMOOD.LEMMA=UK of an alias extension with vvtype=q
*350-250-65-47-43-2=757 with vvtye=OCQLNT VV-nonUK
*36 reusable with vvtype=R

SELECT u.uksourc,u.basicuk,f.vvtype,f.acoltype,COUNT(*),MIN(f.colnam+f.filnam),MAX(f.colnam+f.filnam) FROM ukcolnam u INNER JOIN uk ON uk.filnam=u.filnam AND uk.uknum=u.uknum AND u.compord=0 AND EMPTY(uk.ukwhere);
	INNER JOIN fcolnam f ON f.filnam=u.filnam AND f.colnam=u.colnam AND f.filuk$''UP'' AND f.vvtype<>''R'' GROUP BY u.uksourc,u.basicuk,f.vvtype,f.acoltype
377 tables with 501 1-col UKs
*I basic (basic UK identified with table (partition of the 377 tables=colnam)
*A	335 source basic tables  BK.BOOK
*B	extension
*1		23 non-source basic UK of samename extension tables DDATTRIB.ACCRUL
*2		19 source basic alias extension tables UNIT.HUGNTNUM
*II nonbasic (colnam identifies filnam but the filnam has a different basic UK. partition of colnam-not filnam)
*A	110 source non-basic UK (both samename and alias) ABBREV.ABBRDESCR
*B	12 extension filnam-colnam non-source non-basic (both same-name and alias) FKEY1COL.FCOLNUM
 

1. A TABLE/FILE is a rectangular grid of rows and columns (the cells contain values of each row and column). 
	Each row has one value per column, although some cells may be empty (=space or 0, fcolnam.emptyval=E, i.e. GC is not 3rd degree normalized).
	If the column is a UK, empty is a valid value. Otherwise empty means that the row lacks this particular attribute for this UK (this UK is not in the scope of this colnam).
	Tables and columns have names (filnam, colnam), but rows are identified by UK or the row number in physical order down from the top (row 1).
	(Althouh often rows also have unique labels consisting of a combination of columns and their values or the inherited values, see the row label system in colnam.dbf)
	Tables are either valid value UK source tables or extensions with the valid value of a valid value source table (or both).
	The collumn names are arrayed from left to right accross the top in the FoxProw browse window.
	A. Tables and their names and attributes are stored in FILNAM.DBF
	B. Columns and their names and attributes are stored in COLNAM.DBF
	C. The cross reference (grid) of file names and column names is stored in FCOLNAM.DBF.
2. UNIQUE KEYS (UKs) of tables.
	A. Any column (1-COL UK) or set of columns (MULTI-COL UK) in a table is a UK if each row contains unique values for each set different from every other row.
		The subset of fcolnam that serves as UNIQUE KEYS is stored in UK.DBF and its detail UKCOLNAM.DBF.
		sgl-col UK have ukcolnam.compord=0. Multicol UK have ukcolnam.compord=1,2,3 (more than one row) for the colnams.
		dualuk.dbf restates the relation between the basic 1-col UK and the multi-col UK of a table (in a different format from ukcolnam.dbf)
		Since all tables have a 1-col UK, all multi-col UK relate to eachother through dualuk.dbf.
	B. UKs are ordinarily UNCONDITIONAL (700 uk.ukwhere is empty) but sometimes conditional (74), logically defining a subset of the rows as a conceptual table.
	C. Every table has exactly 1 sgl-col unconditional BASIC UK (ukclonam.basicuk=B/b, which could be normalized to fcolnam or colnam).
	D. Every table has exactly 1 sgl-col unconditional FILE ORDER UK (filnam.filordcol). filordcol may or may not be the table basic order UK.
		If roword,roword3,roword7 are in the table, they are the order keys. Otherwise the order key is some 1-col unconditional basic or valid value UK.
	E. 	The PRIMARY UK per table has uknum=1 and the others are secondary. The primary UK may be sgl-col or multi-col.
		Primary UKs, basic UKs, valid value UKs and UKs with vvtype=PSUs are always unconditional. UKs with vvtype=OQTt are always conditional
		UKs with Rp are sometimes unconditional and sometimes unconditional.
		Columns with vvtype=NLCq are never UK.
	F.	All tables have a FoxPro INDEX for every unconditional UK except the reusable ones like roword or descr.
		And even reusable colnam (vvtype=R) DESCR, ORDFACTOR,SUBGNTNUM are used as explicit UK in uk.dbf and the FoxPro index
			(if there is no other candidate).
		Conditional UKs do not have FoxPro indexes, even though they are actually separate tables.


*Note that fcolnam.fckeytyp has a more accurate refined categorization of the 12 fcolnam row types focusing on their UK/FK/parent status. 25Jan22
23Mar description of an entity
SELECT * FROM ukcolnam WHERE uksourc=''U''
*459
Entities are (conditional or unconditional) explicit or implicit tables and their one-column UKs contain all valid values of that UK.
SELECT distinct filnam FROM ukcolnam WHERE uksourc=''U''
*354
SELECT * FROM filnam
*379

Classification of colnam, filnam-filnam relations, fcolnam 25Jan22

1 REUSABLS column (exists in more than one table but having no valid value table to define values)* [1]
	All columns/attributes except reusable are valid value columns with one set of valid values per column. Some columns have both FK and alias valid value sources/parents.
	A. reusable UK (not an entity) vvtype=R (descr, roword)
	B. reusable non UK*r (vvtype=R)
2 DEFINED column (=systemwide VALID VALUE columns)
	A ONE TABLE (not a child, not a parent, no FK) [2]
		a. one-table UK (entity), vvtype=U
		b. one table non-UK, vvtype=O
			one table non-U 1-row vvtype=1
	B LOGICAL (may exist in one or more tables, not an entity) vvtype=L/N [3]
	C. Valid Value FK Implicit or explicit foreign key relation with parent and child tables (entity even if not a table) FK in a particular table are parent or child:    vvtype=Pp,Ss,Tt,Qq,C and acoltype=aA
	: 	a. IMPLICIT FK relation child and parent columns are implicit FK and implicit PUK (parent UK) because the parent column is implicit, not explicit UK [4]
				1. same name implicit valid value column *Q these are part of the partition of columns (vvtype=Q,fktyp=q)
				2 implicit valid value alias A (not separate partition, every implicit alias is a same name implicit alias (acoltype=Q,ftyp=i)
		b. EXPLICIT FK foreign key relation column (parent is UK) entity
				1. VALID VALUE FK (a subset of VV columns)
					A codes*C CODES are a second kind of implicit tables per each colnam. Code is implicit UK within each colnam, implicit entity. [5] (fktyp=c)
						All code columns could become basic same name entities.
					B BASIC (one-col foreign key in child table matches 1-col UK in valid value parent
						a. same name*S/T [6] (fktyp=p,t)
						b. alias*a [7] (fktyp=a)
				2. selfjoin (every parent and child is a foreign key valid values column, but selfjoin have child table=parent table, all distinct relations) [8]
					A. same table selfjoin (the FK is alias of the UK) gnt.hptr is same table selfjoin FK and valid values alias FK to gntnum (fktyp=s)
					B. INTERMEDIATED by an intermediation table with same name UK plus alias of the UK) corresp.subgntnum is intermediate selfjoin and alias valid value FK
					C. distinct MEMBER (first second etc) within head attribute 
				3. EXTENSION FK (every parent and child is a foreign key valid values column, but the parent table is not the valid value table, all distinct relations) [9] 9fktyp=e,f)
				
			
3. All columns are either 1.) valid value FK (669) or 2.) loical (86) or 3.) one-table unrelated colnam (429) or 4.) multitable unrelated (27 reusable in more than one table with no relation)
	A. All valid value columns are 1.) basic with 1 column FK (407) and parent UK or 2.) code with a 2-column FK (240) and are in a valid value relation or 3.) unkeyed valid value columns (31). 
		All valid value columns are in a foreign key relation, as children or parents. All vv columns have exactly  vv table.
		(SELECT * FROM colnam WHERE (acoltype>'' '' OR vvtype$''PST'' 408)
		(SELECT * FROM colnam WHERE NOT EMPTY(vvsourcfil+vvpafilnam) AND (acoltype>'' '' OR vvtype$''PST'') 403)
		(SELECT * FROM colnam WHERE vvsourcfil>'' '' AND (acoltype>'' '' OR vvtype$''PST'')) 404 why is this number missing 4 columns?
		It is because 5 same name reusable columns (vvtype=R acoltype=a PCOLNAM,PFILNAM,SUBGNTNUM,SUBGNTNUM2 ) (I fixed DSRC to vvtype=Q see colnam)
			have valid value aliase parents but no same-name valid value parents) 
		All alias parents are same name basic parents, and all basic columns have basic parents, but most but not all basic valid value columns have same name parents) 
	B. Basic  columns are divided into 1) UK vv parents (257 both parents and children) 2a.) unkeyed parents, 2b.) children with unkeyed basic parents
		(SELECT * FROM colnam WHERE vvtype$''PST'' 257)
		(SELECT distinct f.colnam FROM ukcolnam u,fcolnam f WHERE f.colnam=u.colnam AND f.filnam=u.filnam AND u.uksourc=''U'' AND f.vvacoltype<>''U''  259)
		(SELECT f.* FROM ukcolnam u,fcolnam f WHERE f.colnam=u.colnam AND f.filnam=u.filnam AND u.uksourc=''U'' AND f.vvacoltype<>''U '' 270)
		(SELECT * FROM colnam WHERE vvtype$''OQRU'' AND acoltype=''a'' 148)
C. Each of the 4 basic types may be either same name or alias (need the 8 counts)
	D. Each of the keyed alias basic columns may be in selfjoins. Selfjoins are the most important vv relation in GC.
		There are also membership and intermediated selfjoins.
	E. Extension valid value relations may exist between basic keyed columns where the parent is not the valid value table

REPLACE coltyp3 WITH ''2'' FOR vvtype$''LN'' (86) logical
REPLACE coltyp3 WITH ''3'' FOR vvtype$''OU'' AND acoltype$'' A'' (429) 1-table
REPLACE coltyp3 WITH ''4'' FOR vvtype=''R'' AND EMPTY(acoltype) (27) reusable
REPLACE coltyp3 WITH ''C'' FOR vvtype=''C'' (240) code
REPLACE coltyp3 WITH ''U'' FOR vvtype$''Qq'' AND empty(acoltype) (31) unkeyed
REPLACE coltyp3 WITH ''S'' FOR vvtype$''PST'' (259) same name basic
REPLACE coltyp3 WITH ''s'' FOR vvtype$''pst''
REPLACE coltyp3 WITH ''a''  FOR vvtype$''OQRUq'' AND acoltype=''a'' (148) alias basic
SELECT distinct colnam FROM colnam WHERE vvsourcfil>'' '' 862
SELECT distinct vvsourcfil FROM colnam WHERE vvsourcfil>'' ''
*365
SELECT v.vvacoltype,f.coltyp3,v.vvacoltyp2,COUNT(*),MIN(colnam),MAX(colnam) FROM fcolnam f,vvacoltype v WHERE f.vvacoltype=v.vvacoltype GROUP BY v.vvacoltype,f.coltyp3,v.vvacoltyp2
*Here is a comparison of the two systems coltyp3 and vvacoltyp2. Frankly I prefer the vvacoltyp2 system.

3. All columns are either REUSABLE or VALID VALUES.
	Every column has coltopic within FoxPro coltyp. specifying characteristics like uniqueness and density and empty values
	A. Reusable coluns (32,729, colnam.vvtype=R) occur in more than one table and are uncoordinated. There is no single valid values source for them.
		When 2 counts are given as (x,y), the first is distinct frequency (e.g., in colnam) and the second is total occurrences, e.g. in fcolnam)
	B.VALID VALUE COLUMS (1193,2225, vvtype<>R) each have a valid VALID VALUES SOURCE TABLE (colnam.vvsourcfil, 463) 
		or at least a way to decode its meaning.
		Note that while reusable colums are definded as part of the table entity, valid value colums are their own entity by definition independent of table.
		Every valid-value column (1193) belongs to a small set (106) of systcol-coltopic-coltypic1
	C. CODE values (vvtype=C,239,352) store their valid values in codes.dbf ,their valid values source table, 
		and vvtype=L/N are LOGICAL columns ( 87,112) whose value is self evident and have no source table.
	D. The remaining regular vv (867,1761) columns have valid values in the 463 valid value source tables.
		The regular valid value is a relation between a child table and a valid value source table.
		Each regular vv column has exactly 1 individual valid value source table.
	D1. If a column only occurs in one table, then it is a valid value table for that column, whether it is a UK (vvtype=U) or not (vvtype=O).
		An exception occurs with term.term, which is a vv source alias of term.synonym in a selfjoin.
		These valid value colums have a source (their table) but no parent. They are not children. 
	D2. Some valid value source columns (vvtype=Q, 60,109) occur in valid value source tables but not as UK. They are not parent tables
		Their children occur in child tables (fcolnam.vvtype=q). 
		The common vv colnam in the child table is not ia foreign key because it may match more than one vv source row (with the same value)
			and those rows may have different values for the same colum, which is therefore not inherited as an inherited attribute of the child table.
	D3. A valid value UK is a UK with vvtype=PSTU with ukcolnam.uksourc=U. vv uk are subset of valid value source that are UK (D4 plus D1 vvtype=U).
		Normally all vvtype=P/S/U/T are valid value sources, 
			but  8 of them are not valid value source tables and UK, even though they qualify, 
			because the column has some other equivalent valid value source.
	D4. A vv PARENT column is a valid value source that is 1-col unconditional UK of the parent table 
		(a valid value source table with the vv source UK) to a child table with that colum name. 
		Each child row in each child table with non empty vv child column (see fcolnam.emptyval) has exactly 1 parent row. 
		The vv child column is the FOREIGN KEY (FK)
		There may be more or less rows with non-empty values in the child table, but there are at least as many distinct valid values in the parent table.
		This relation between parent pfilnam and child filnam via FK (which is in both but UK of the parent) defines a parent-child relation,
			which is also called an FK relation.
		There are (262) parent columns and table with vvtype=PST. 
		These parents have 789 child columns (not distinct0 in child tables (vvtype=pst,670,104,15)
		Although basic UKs and valid values are both 1-col unconditional UKs, they may be the same or different in any particular table;
			valid values UK (ukcolnam.uksours 463) is a GC system phenomenon while every filnam has 1 ukcolnam.basicuk (383).
		354 parent UK are both basic and valid values, but some valid values columns are not UK and some colnam are basicuk on more than 1 table.
		264 of the 384 tables are involved an FK relation either as parent or child (often both).
		There are 249 distinct parent tables and 269 child tables in fkey1col.dbf. 159 tables are intermediate, both parent and child.
	D5. A special kind of parent-child relation occurs where the child FK is an ALIAS of the parent vv UK (pfilnam.puk) 
		and their values are the same but the names of the parent and child column is different.
		These are indicated by colnam.acoltype and colnam,vvpalias and colnam.vvpafilnam
		The parent-child relation is given in fkey1col involving child filnam and FK and parent pfilnam and UK, puk, 
			which may have a different name from fk.
		Normally the parent tables have vv parent UK with vvtype=PST, 
			but alias parent term.term has vvtype=U because it has a child child alias term.synonym.
		dualfkey.dbf and dualfkeym.dbf give the multi-col FK relations between parent and child corresponding to the fkey1col.dbf sgl-col FK relaion.
4.. FCOLNAM is a cross reference of every colnam in every filnam.
	The vvtype and acoltyp are the same as in colnam, but they are lower case if they are child tables pstq.
	Every filnam.column is either a UK with fcolnam.FILUK=P/S/U or not with filuk=N
	Every filnam.column is either required or may be EMPTY emptyval=E. GNT columns with emptyval=E must have colnam.gntscope
	(this is not 3rd degree normalized)
	Autopopula and validatprg are supplied for some filnam.colnam.
5. INHERITANCE is the process whereby a child table inherits a valid value column from the parent table other than the UK counterpart of the FK.
	This parent column is virtually an attribute of the rows in the child table with a non-empty FK. inheritcol.dbf stores these.
	Remember that parent tables have puk values for every non-empty child fk.
	There is a similar process called ANNEXING where the child table with a foreign key gets an attribute from an annex table,
		which is not a parent table or even a valid value source, by matchin its UK, but usually only on a subset of the nonempty FK, not on all of them.
	So some rows of the inheritence child table may lack the inherited column if the FK is empty.
	However some rows of the annex child table may also lack the annex columns if the FK lacks a corresponding UK.
	These are the 2 differences between inheritance and annexing: parent vs non-parent and matches on all or some of the nonempty FK.
6. ANCESTRY refers to chains of parent-child tables via FKs from the first ancestor to the final descendant. See anclin.dbf and anclins.dbf.
	Although these ancestry tables are conceptual, they are not practical due to the sql run time and the (frequent) autogeneration time.
	

***************************
Overview of the 10 Column type fields (all attributes or inherited or extended attributes of colnam
The valid value terminology is somewhat tricky
vvtype=

1. valid value and parent child column types (essentially a fcolnam attribute and only a valid value table attribute for colnam)
fcolnam.vvtype		Valid values column type 14 in fcolnam including the 4 valid value child types but only 10 in colnam.
					vvtype is in colnam and fcolnam, not redundant, with slightly different meanings explained below.
					Reusable vvtype=R and special vvtype=CLN lack individual valid value sources.
					1-table vvtype=OU are self defining and the valid value table is the column table itself.
					Only colnam.vvtype=PSTQ valid value tables/UK have same-name FKs in child tables.
					These colums also occur in fcolnam under their valid value filnam, but also as vvtype=pstq in the. child tables.
					Note that vvtype is confined to same-name FK if it is a FK.
					Vvtype says nothing about alias parent child relations, which even reusable may have.
					It would be a better system if vvtype and acoltype were simply eliminated, including their reusable/valid value split.
colnam.acoltype	alias parent or child type (fcolnam.acoltype is inherited redundantly from c.colnam) values=A,aB
fcolnam.vvacoltype*  vvacoltype(28)=vvtype(14)+acolnam (4)., a composit xref table licensing only 28 of the potential 52 combinations
					Like vvtype, vvacoltype is in both colnam and fcolnam with slightly different values.
					It would probably be better to remove it from colnam.
vvacoltype.vvacoltyp2  Grouping of vvacoltype (28 into 11) . Attribute of fcolnam and not at all of colnam.
This is the first time I have ever figured out the big column type picture.
Extreme radical proposal: get rid of vvacoltype,acoltype,vvtype and only keep vvacoltyp2 and change its name to vvcoltype.
This would ruin 42 sqlnum. I refuse to do that.
SELECT * FROM syntxsql WHERE ''vvacol''$wholesql OR ''vvtype''$wholesql
*42
SELECT vvacoltyp2 FROM vvacoltype GROUP BY vvacoltyp2 HAVING COUNT(distinct vvtype)>1
this proves that vvtype can not be normalized into an attribute of vvacoltyp2.
Try to develop some attributes of vvacoltyp2
7 vvsourc group the 11 vvacoltyp2, if that is worth expending a group attribute on.
It follows the outline:
R
	S
	O,
	Qq
	Pp
No there is no grouping attribute. Getting rid of Tta is too scrunched and eliminates to much meaning,
	and redusing 11 to 9 is past the point of diminishing returns.
So what is the method for elevating 
vvtype->vvsncoltyp
vvacoltyp2->vvcoltype*
vvacoltype->vvcoltype2

coltyp->same
coltype->coltyp2*

coltype2->coltopic1
coltopic>coltopic*

get rid of vvcoltyp
	

2. FoxPro column type
colnam.coltyp		Foxpro type like numeric or character or logical or memo 
					(colnam.coltyp is inherited redundantly from coltyp2.dbf), values =CDLMN
colnam.coltyp2*	Breakdown of the 5 FoxPro coltyp into 11 subtypes

3. Column type by kind/topic/subject/meaning
coltopic.coltopic1	topic grouping of the 11 coltyp into 7
colnam.coltopic	column type by typic (11 values) parent of systcol
colnam.systcol*	All 1220 columns are grouped into 106 systcol by topic (alias of 106 colnam)
					Note that the scope of typic column types is for valid value (not reusable) and is independent of filnam.
					
4. vvcoltyp			composit vvcoltype (20)=vvtype (10)+coltyp (5) gives the 20 licensed xref same-name valid values and FoxPro types
					out of the potential 50 possibilities. A rather useless cross-type constraint attribute ommitting typic and alias.', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (133, N'GNT word address                                                                                                        ', N'There are 3 main partitions (plus period) of GNT or completed GNT words and 3 obscure partitions that together with their relative numbers make 6 absolute addresses
PERIOD (no relative #) (primarily used for developing and coding sentences)
	1 SENP=SEN (senrn) (bk is also parent to senp=sen)
		2 IS (for periodcmpl=P) (isrn)
			4a ISCOMPON (for all periodcmpl=P and class>'' '') (isrn) (used but not much)
			3 verbal UNIT (for all periodcmpl=P) (unitrn) (units and iscompon overlap and have a m-to-m relation. They are partitions of IS, not mere subsets)
				Note that although IS is a structure (phrase), unit is only the top of a phrase except for the bottom units 
				and iscompon may be top or bottom of a structure but not both
				and is-hdptr is not generally a structure 
			4b is-HDPTR group (immediate depenents) (sibrn) although it is within IS, it is not a partition because some words are dependents of the IS head
				but lack uniquid ID for their group. They do have hdptr=0 but so to immediate dependent of all IS heads.
				(is-hdptr is a real partition of IS but elusively hard to even describe and a theoretical address, not used. 
		4c COLONSEG (senrn) (used but not much)
strurn is for structures (phrases) is an overlaping nonpartition of the GNT but gives the relative numbers within the Structure 		
An address is a unique identifier of a word (and sometimes punctuation) occurrence in the GNT
gntnum,gntnum2,gntnum3,rn are also absolute addresses for the GNT or it''s words.
seq is also an absolute occurrence address of the original NU27 words and punctuation
bkchapvers-word-bcverswdrn is also address UK on original GNT words (gntnum<200000 and class>'' '')
A partition of the GNT is a column that is not empty in the GNT (or completed GNT or completed GNT words) and is consecutive in gnt word order (gntnum3)
	althouh it may not be dense.
Generally the address consists of a partition number and a relative number within partitions
BK
	BKCHAP
		BKCHAPVERS
is also a partition of GNT and each senp has a unique BK and usually a uniqu BKCHAP,
although there are 3 sentences that run across chapters:
SELECT g.senp,MIN(b.bkchap),MAX(b.bkchap) FROM gnt g,bkchapvers b WHERE b.bkchapvers=g.bkchapvers GROUP BY g.senp HAVING COUNT(distinct b.bkchap)>1
and it is called addressing because it is the triditional location system, but it is a general vacinity address, not specific location of each word

SELECT * FROM period
*5802 periods (period is a partition of GNT that has no relative #)
SELECT * FROM period WHERE periodcmpl=''P''
*1654
SELECT * FROM senp
*6752 sentences (equivalent to gnt.sen) senp is a partition of GNT within period with relative=senrn

SELECT * FROM is
*3359 independent structures (clauses or independent fragments) is a partition of completed GNT within senp with relative # is isrn

SELECT * FROM unit
*9040

SELECT * FROM iscompon
*14494 independent structure components (dependents at rank=1 or their heads)
SELECT hdptr FROM gnt WHERE hdptr>0 GROUP BY hdptr
SELECT iscompon FROM gnt WHERE rank=1 OR rank=0 AND (periodcmpl=''P'' AND class>'' '')
*14494

*hdptr is a partition of the nonterminal structures
SELECT distinct hdptr FROM gnt WHERE hdptr>0
*43504 non-terminal structures coded. relative is sibrn
SELECT distinct hdptr FROM gnt WHERE hdptr>0 AND periodcmpl=''P''
*21362 non-terminal structures (phrases) coded in the completed part.


Absolute means for every row in the GNT
The absolute period is divided into absolute senp
senp-senrn or sen-senrn is an absolute address for (scope) words and punctuation in GNT
SELECT senp,senrn FROM gnt GROUP BY senp,senrn HAVING COUNT(*)>1
SELECT sen,senrn FROM gnt GROUP BY sen,senrn HAVING COUNT(*)>1

The words and punctuation in sentences are partitioned into absolute independent sections, but only the words in the independent structure get relative isrn>0
is-isrn is an absolute adress for scope=words (class>'' '') in GNT
SELECT is,isrn,COUNT(*) FROM gnt WHERE class>'' '' GROUP BY is,isrn HAVING COUNT(*)>1

unit-unitrn is an absolute address for scope=completed words (periodcmpl=P and class>'' '')
SELECT unit,unitrn,COUNT(*) FROM gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY unit,unitrn HAVING COUNT(*)>1

iscompon-isrn is an absolute address for scope=completed words (periodcmpl=P and class>'' '')
SELECT iscompon,isrn FROM gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY iscompon,isrn HAVING COUNT(*)>1

hdptr-sibrn is an absolute address for scope=completed  dependent words
SELECT hdptr,sibrn FROM gnt WHERE hdptr>0 AND periodcmpl=''P'' AND class>'' '' GROUP BY hdptr,sibrn HAVING COUNT(*)>1


SELECT colonseg,senrn,COUNT(*),MIN(class) FROM gnt WHERE class>'' '' group BY colonseg,senrn HAVING COUNT(*)>1
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (134, N'Mar 2023 lxprefix system without standard slxprefix                                                                     ', N'The Mar2023 lxprefix project
standardized lxrefix slxprefix.dbf was eliminated and colnam slxprefix was eliminated from GC and especially from lxprefix
	because lxprefix-DI and AN had m-to-m relations with slxprefix and the previous lxprefix-slxprefix child-parent relation was erroneous.
the gnt.prefprfx autopopulation routine in syntxsql1.prg was rewritten.
sprep/sprep1 were transferred from slxprefix.dbf to lexeme.dbf.
(see studies.dbf under lxprefix for the project log in progress)








*old prefprfx autopopulate routine
*[[215 autopopulate prepprfx
replace prepprfx WITH '' '' FOR prepprfx>'' ''
SELECT a.lemma,b.* from gnt a,parsedinfl p,prefixes x,slxprefix y,gnt b ;
	WHERE a.gntnum=b.hdptr AND b.class=''P'' AND b.acfpair=''BV'' and a.ntword=p.mword ;
	AND a.pars7=p.pars7 AND a.sslemma=p.sslemma AND a.lxclass=''V'' AND p.prefix=x.prefix ;
	AND p.lxprefix=x.lxprefix AND x.slxprefix=y.slxprefix AND b.lemma=y.sprep INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE prepprfx WITH ''P'' FOR temp1.gntnum>0

sele b.prepprfx,b.class,b.gntnum,y.sprep,a.lemma,b.acfpair,b.caseder,b.word,b.report,l.lemma ;
	from gnt a inner join gnt b on a.gntnum=b.hdptr and b.caseder$''DG'' and b.acfpair=''OV'' ;
	INNER  JOIN parsedinfl p ON a.lxclass=''V'' and a.ntword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma ;
	INNER JOIN prefixes x ON  p.prefix=x.prefix and p.lxprefix=x.lxprefix INNER JOIN slxprefix y ON x.slxprefix=y.slxprefix ;
	INNER JOIN lemgov_opcase l ON y.sprep=l.lemma and l.caseder=b.caseder and not l.caseder+l.lemma=''DPROS '' into cursor temp2
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp2
REPLACE prepprfx WITH ''C'' FOR temp2.gntnum>0

sele b.prepprfx,b.acfpair,b.class,b.gntnum,y.sprep,a.lemma,b.acfpair,b.caseder,b.class,b.word,b.report,l.lemma ;
	from gnt a inner join gnt b on a.gntnum=b.hdptr and b.caseder$''DG'' and b.report$''ABLAT,GCMPV'' ;
	INNER  JOIN parsedinfl p ON a.lxclass=''V'' and a.ntword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma ;
	INNER JOIN prefixes x ON  p.prefix=x.prefix and p.lxprefix=x.lxprefix INNER JOIN slxprefix y ON x.slxprefix=y.slxprefix ;
	INNER JOIN lemgov_opcase l ON y.sprep=l.lemma and l.caseder=b.caseder and not l.caseder+l.lemma=''DPROS '' ;
	where b.class<>''P'' into cursor temp3
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp3
REPLACE prepprfx WITH ''c'' FOR temp3.gntnum>0

sele b.prepprfx,a.lemma,b.report,b.lemma,b.gntnum,m.lemma from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.class=''P'' and a.lxclass=''V''  and b.acfpair=''BV'' ;
	INNER JOIN lexeme l ON a.lemma=l.lemma and EMPTY(l.lxprefix) ;
	left outer JOIN lexeme m ON a.sslemma=m.sslemma and b.lemma=m.lxprefix ;
	where not ISNULL(m.lemma) into cursor temp4
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp4
REPLACE prepprfx WITH ''p'' FOR temp4.gntnum>0
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (135, N'Nov 2023 new accrul-accclass                                                                                            ', N'The new (2023) simplified morphological determinant accclass.dbf-accrul.dbf  system, inducted into GC 1Jan24
Features of the new system.
1. the accsqlmin SQLs to produce accclass/accrul per parsedinfl inflection (see tempdbf1) are from the 37 morphological determinants (see accclasdet)
2. each accrul has a unique cacctyp except accrul=1 and accrul=65 and clitics
	SELECT * FROM accrul WHERE NOT cacctypr$'' 3CAOP''
3. each accclass has unique cacctyp and unique combo of the 10 determinants in ddattrib
4. the oblique lemmas are shifted into the dd section 5 as derived declensionals (dd=derived declensionals. declensional means the inflection has case but is not the lemma.
5. the question between lemma/mlemma is defined for the dd section 5 along with the 27 oblique
6. the new accclass.prg autogenerates parsedinfl.accclass from accclass.sql, accrul from accrul.sql, acccsect, acccat from acccat.sql to confirm.

*****temporary programs and tables during development
The input tempdbf1.dbf to temp408.prg has UK parsedinfl.uk1pi (same cardinality) and is produced by accrul.prg.f
accrul.prg pupulates tempdbf1 with the old accrul. The tempdbf1 autopopulation could be moved from old accrul.prg to temp408.prg
	(before temp408 becomes the new accrul.prg)
Tables and program
ACCRULN.dbf (replacement of old accrul and will become the new accrul.dbf) and ACCCLASS.dbf are marked systm=TEMP in files..dbf 
	and so is TEMP408.prg (which will become accclass.prg)
parsedinfl.accrul will be replaced by parsedinfl.accclass because the new accrul is a parent attribute in accclass.dbf.
The only other table in the new accclass-accrul system, accclasdet.dbf ,is autogenerated by temp409.prg
A point of extreme treachery in this new system is that temp408.prg does not even use tempdbf1.dbf.
Instead it uses halfin accrultempdbf1.dbf

************non nominative declensional lemmas (section 4 and the choice between lemma and mlemma as head
1*With participles, it is sometimes necessary to take ptcmlemmas as the lemma because the same lemma and participial domain
	sometimes has 2 different nominative lemmas with different syllable patterns as ANASTJSAS and ANASTAS.
2*With other declensionals (class=NJOoA) it is also sometimes necessary to take mlemmas because the same lemma
	sometimes has 2 different (like for supletives) as in MIA and EIS. Anyway the mlemma has the consistent declension but the lemma does not always.
3*22 of the 27 oblique mlemmas have nominative lemmas that can be substituted for the oblique mlemmas
	(This seems inconsistent, I know. But is not because those are the actual lemmas they come from.
	(Even if they don''t fit exactly, their ls morphology works well whereas the mlemma is impossible. The lemmas can be considered the true mlemma patterns.
	TOUTOU and OTOU are mlemma but not lemma and use their lemma regularly for the 22
	ALLJLWN and TADE recessive are the only oblique lemma that actually keep the obique lemma and are left in lmlemma as oblique 
		but could get imaginary lemma ALLJLON, TONDE/ ALLJLOS,TOSDE
4*5 of the 27 oblique mlemmas have oblique lemmas like EMAUTOU. These need to have  artificial lemmas like EMAUTOS supplied with their morphological attributes.
	TOU,AUTOU,EAUTOU,SEAUTOU,EMAUTOU oxytone oblique lemma, do not use mlemma or lemma; they get new invented imaginary lemma in TON (could be TOS)

SELECT b.mword,a.ptcdomain,a.* FROM tempdbf1 a,tempdbf1 b WHERE a.ptclemml=''L'' AND b.ptclemml=''L'' AND a.lemma=b.lemma AND a.lexart=b.lexart ;
	AND a.ptcdomain=b.ptcdomain AND a.lemma=a.mlemma AND b.lemma<>b.mlemma
*28
SELECT iacctyp,lemml,lemma,class,case,subdecl,* FROM tempdbf1 WHERE mlemml=''L'' AND case<>''N'' AND case>'' ''
*29 oblique mlemmas but 2 (ME, SE) are enclitic in section 8. 
*6 of the 27 are also oblique lemmas. 5 end in gen  OU. (the other 21 have nominative lemmas to replace) TADE has the same morphology as OSTIS
The reason for this mess is that after accrul was "completed"
	a decision was made to simplify the accrul by moving the non-nominative lemmas from section 4 to section 5 for accrul purpose.
	It is far far more intuitive. Accordingly the values of those rows had to be doctored variously.
	This short cut spoils the programatic progression of values from parsedinfl to tempdbf1.dbf.


	When I fixed parsedinfl to fix APODIDOUN and added 3 mword, it took a long time to refix accrultempdbf1.dbf
One trickiness of accrul is that there are 2 complete sets of determinant sqls for accclass: accclassql and accsqlmin.
They are both run in scan loops of temp408 and their final output is tested (triangulated) for identity.
Their methods and SQLs are slightly different . accsqlmin is considered slightly more eligant.
The three outputs are tempdbf2bb and tempdbf3bb for accclass, and tempdbf4bb for accrul.
Why are there scan loops to produce tables for both output variables even though accrul is determined parent of accclass?
The first reason is that we must make sure that there really is a determinant based rule for accrul.
Conceptually accrul is still more important than accclass (the new  factor in the new accrul system) and less numerous.
(Sometimes accrul is simpler to grasp and state and sometimes accclass are easier.)
Why do we need the subaccrul, accclass at all if it is less important than accrul?
The main reason is so that section 5 (the majority) would each have a unique value per accclass for 
	isosyl, isomorphic,lcacctyp, accrote, syncopat, prmitv2,edcomp and of course cacctyp
SELECT c.accsect,a.accclass FROM tempdbf3bb a,tempdbf1sect5 b,accclass c WHERE a.accclass=c.accclass AND a.uk1pi=b.uk1pi AND c.accsect=5 GROUP BY c.accsect,a.accclass;
	HAVING COUNT(distinct isosyl+IIF(isomorphic,''T'',''F'')+IIF(accrote,''T'',''F'')+lcacctyp+IIF(accrote,''T'',''F'')+IIF(syncopat,''T'',''F'')+prmitv2+IIF(edcomp,''T'',''F'')+b.cacctyp)>1
*0
There are 54 classes and 46 groups of the 8 attributes in section 5
SELECT isosyl, isomorphic,lcacctyp, accrote, syncopat, prmitv2,edcomp,a.cacctyp,COUNT(distinct c.accclass),MIN(c.accclass),MAX(c.accclass) ;
	FROM tempdbf3bb a,tempdbf1sect5 b,accclass c WHERE a.accclass=c.accclass AND a.uk1pi=b.uk1pi AND c.accsect=5;
	GROUP BY isosyl, isomorphic,lcacctyp, accrote, syncopat, prmitv2,edcomp,a.cacctyp
*46 attribute groups within the 54 classes in section 5
Why does the accrul system need no permanent output tables for tempdbf2bb, tempdbf3bb, tempdbf4bb?
Because accclass in stored in parsedinfl.dbf
Clean up the fact that accsect.dbf should be acc2sect.dbf in filnam sand accsect should be acc2sect in colnam.

**Resume the accclass project 18Jan24 by writing accclass.prg by canibaling accrul10.prg and temp408.prg
I added some acccat.acccatsql to test the accuracy of the acccat.descr but ran into trouble over the squirrily accrultempdbf1 (input to temp408 as substitute for tempdbf1 from accrul10. The trouble was that all the quantderiv and qdcacctyp were wrong for the 29 non-nominative mlemmas from lemma section 4 to dd section 5.
The attributes/determinants for the dd section 5 of accccat cannot be deduced from a composit of the ddattrib attributes (even though that would be intuitive) and can apparently only come from those 2 variables in tempdbf1, which are hoplessly out of date and invalid in accclasstempdbf1 and in the original tempdbf1 from accrul10.prg.
Thuse the accclass calculation procedure for parsedinfl.accclass is now so badly botched and cobbled that it is time to start a new accclass.prg to replace the old accrul10.prg, temp408.prg and temp411.prg by making the full set of 29 non-nominative lemma switches to section 5 as the first step in the new accclass.prg (there never was an operational old accclass.prg).
 ', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (136, N'conjunctive system                                                                                                      ', N'The GC conjunctive system integrates both functional and lexical attributes (conjfunc, conjtyp)
	because the both functional attributes (gnt.dfunc=C,gnt.conjfunc,gnt.grel,gnt.semfunc) 
	and lexical (lexeme.conjtyp) codetermine the conjunctive (functional) subtype gnt.conjfunc.
Even though the functional (syntactical) side, conjfunc, seems more important, 
	the analysis of the morphological building blocks is also important, powerful and instructive.

gnt.CONJFUNC (codes), conjtyp.CONJFUNCS, lexeme.CONJTYP, conjtyp.CONJTYP1 (codes). fcnum=73
GNT 	DFUNC=C
		CONJFUNC
		LEMMA	lexeme.CONJTYP>'' ''		conjtyp.CONJTYP1
The lexical licensing of functional gnt.cnstfunc for gnt.CONJFUNC is found in conjtyp.CONJFUNCS (max 2 subfunctions per lexical conjtyp)

	
The conjunctive dependent function (gnt.dfunc=C) is subdivided into 6 conjunctive functions (conjfunc).
SELECT conjfunc,COUNT(*),c.descr100 FROM gnt g,codes c ;
	WHERE c.colnam=''CONJFUNC'' AND c.code=g.conjfunc AND dfunc=''C'' GROUP BY conjfunc,c.descr100

Every word in GNT with gnt.dfunc=C also has gnt.cfunc,
	which is autopopulated by syntxsql every run based on 3 determinants grel,semfunc and lexeme.conjtyp, both grel, semfunc and lexical conjtyp
	(note that the scope of lexeme conjtyp includes all lxclass=''C'' but also all other lexme that ever take dfunc=C in gnt.dbf.)
	(grel is the major determinant but conjtyp and semfunc are also minor determinants sometimes)
	(Although conjunction type (conjtyp>'' '') usually serve conjunctively, sometimes they do not. 
	This initial presentation with the 54 combos of 3 determinants is confined only to dfunc=C (and conjtyp>'' '' necessaruly), excluding conjtyp>0 but dfunc<>C.
	SELECT g.grel,l.conjtyp,g.semfunc,COUNT(*),MIN(g.ntword),MAX(g.ntword) ;
	FROM gnt g,lexeme l WHERE l.lemma=g.lemma AND g.dfunc=''C'' GROUP BY g.grel,l.conjtyp,g.semfunc HAVING COUNT(distinct conjfunc)=1
	*54 combos of these 3 attributes of conjunctive gnt rows
	SELECT g.grel,l.conjtyp,g.semfunc,COUNT(*),MIN(g.ntword),MAX(g.ntword) ;
	FROM gnt g,lexeme l WHERE l.lemma=g.lemma AND g.dfunc=''C'' GROUP BY g.grel,l.conjtyp,g.semfunc HAVING COUNT(distinct conjfunc)>1
	*This shows that each of the 54 combos of the 3 conjunctive attributes determines exactly 1 of the 6 
Conjunction types (lexeme.conjtyp) are all the lexemes that are ever used conjunctively (with gnt.dfunc=C)
see conjtyp.dbf (cnt=11) which is grouped into 7 conjtyp1
The 56 conjunctions in lexeme all have conjtyp and they have all 11 conjtyp.
There are 11 conjtyp divided according to how they may potentially  function (see conjfunc above).
However, 3 of the 56 lexemes, which are definitely conjunctions morphologically and could potentially function conjunctively,
	are nevertheless never actually occur in gnt conjunctively.
These 3 conjunctions hav conjtyp=B. Their licensing conjfuncs is empty because these 3 conjunctions never license any conjunctive function in GNT.
Because of this one conjtyp (3 conjunctions) fcolnam.emptyval=E  for colnam=''CONJFUNCS''
The conjfuncs licensing list only applies if the lemma happens to be conjunctive in GNT. It does not apply/constrain/license otherwise if dfunc<>C.

There are also 12 other non conjunction lexemes that primarily have other functions in GNT but sometimes have conjunctive function (dfunc=C conjfunc>'' '').
Each of the 68 (56+12) lexemes has exclusively one of the 11 cacctyp.
Note that the 65 conjunctive lexemes (that may take dfunc=C), excluding the 3 with conjtyp=B, are divided into 6 conjtyp2
	which precisely correspond by code to the 6 conjfunc.

The following SQL brings together cnstfunc (functional) and cnsttyp (lexical) for every GNT word with dfunc>'' '' that has either attribute in scope.
SELECT dfunc,conjfunc,COUNT(*),c.descr100,cc.conjtyp1,l.conjtyp,cc.descr,MIN(gntnum),MAX(gntnum),MIN(grel),MAX(grel) FROM gnt g INNER JOIN lexeme l ;
	ON l.lemma=g.lemma INNER JOIN conjtyp cc ON cc.conjtyp=l.conjtyp LEFT OUTER JOIN codes c ON c.colnam=''CONJFUNC'' AND c.code=g.conjfunc;
	WHERE (dfunc=''C'' OR l.conjtyp>'' '' AND dfunc>'' '');
	GROUP BY dfunc,conjfunc,c.descr100,cc.conjtyp1,l.conjtyp,cc.descr into cursor conjfunc_conjtyp_correl
*25

sqlnum=2149 is a constraint to validate that the gnt.conjfunc autopopulation routine in syntxsql1.prg has selected a conjfunc 
	whose lexeme.conjtyp licences in conjtyp.conjfuncs.
Note that this constraint is limited to dfunc=C and ignores the other conjtyp>'' '' with dfunc<>C.

	', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (137, N'agreement derivation and exception colnam+tables                                                                        ', N'fcnum=18				vvtype	autopopula syntxsql cnt
gnt.CASE				P					many		5
gnt.CASEDER			C		syntxsql1	25			5		coded on dependent mainly from report.rcase
gnt.CASEDERNUM	P		syntxsql1	4			15		"
gnt.CASEXCEP		P					18			11
case.case
casexcep.casexcep
casedernum.casedernum
report.rcase, rcase.dbf
report.refadvsw
For overview of the caseder (functional case) system, see colnam.comment under colnam=RCASE 
	and view under rcase_by_casedernum_casexcep and comment2
', NULL);

INSERT INTO [syntxovervw] ([OVERNUM], [TOPIC], [COMMENT], [CC]) VALUES (138, N'kaigr coordinate construction rules                                                                                     ', N'30Aug24
Coordinate constructions are one of the most important constructions in GNT.
1 if 2 or more dependents of some hdptr with dfunc=BJS have the same report.kairep 
	and  one of the siblings has a dependent conjunction with dfunc=C and GREL=K/BOTH
	then that head and all its kairep siblings are conjuncts of the same coordinate construction,
	all with kaigrp=the gntnum of the first sequential conjunct
	and all their coordinating conjunction dependents (with GREL=K/BOTH) must also  have the same kaigrp as a group identifier.
SELECT * FROM gnt WHERE  grel$''K    ,BOTH ''
*3118 coordinating conjunctions in GNT.
SELECT c.dfunc,c.* FROM gnt c WHERE c.grel$''K    ,BOTH '' AND (c.kaigrp=0 OR NOT exist (SELECT h.* FROM gnt h WHERE h.gntnum=c.hdptr AND h.kaigrp=c.kaigrp))
*0 This is an absolute rule on a huge sample size.
*constraint 1: evey K/BOTH needs a kaigrp>0 and the same kaigrp must be on its head.
*the difference between conjunct and coordinating conjunction is dfunc=C or not.
*(There is an  elliptical workaround for the one place where conjunctives are conjuncts in the original to enforce this simple rule on kaigrp)
2. every coordinating construction needs 2 or more conjuncts with the same kaigrp, hdptr, kairep and dfunc<>C.
Note that some conjuncts besides the  initial on may be asyndeton (without dep coordinating conjunction)
There are 6 kinds  of conjunct.asyndeton.
Besides all the explicit coordinate constructions in kaigrp.dbf and construct.dbf,
	there a many asyndeton coordinate constructions (pkaigrp potential) with more than one conjunct with the same hdptr and kairep but kairp=0
	with no coordinating conjunction (grel=K/BOTH) on any of the potential conjuncts(they are real conjuncts but in asyndeton coordinating constructins)
For many years I used to fuss over which asyndeton conjuncts and kaigrp required explicit kaigrp>0,
	but finally i eliminated all kaigrp>0 form all potential kaigrp that lacked any coordinating conjuction
	and withheld the coordinating conjunction status and kaigrp from all non-conjuntions
3. the reports of the conjuncts must share the same dependent func (dfunc=S/J/B)
	except that predicate nominative or object commplement kaigrp may mix adjectival and substantival (this distiction was not even made in Thrax)
SELECT g.kaigrp,g.case,COUNT(*),MIN(g.dfunc),MAX(g.dfunc),r.kairep,MIN(g.grel),MAX(g.grel) FROM gnt g INNER JOIN report r ON r.report=g.report WHERE g.kaigrp>0 AND g.dfunc<>''C'' GROUP BY g.kaigrp,r.kairep,g.case HAVING COUNT(distinct g.dfunc)>1
', NULL);

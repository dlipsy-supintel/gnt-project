INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'W (exclamation)                                                                 ', N'Exclamation.
"O the depths of the riches" means: "The depths of the riches is profound (O)"
It is basically a NOMINATIVE sentance (no verb)
  with the "O" giving an emotive description of the subject.
So it is not considered a sentence fragment.
', 1);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'DEUTE (adverb as adjective)                                                     ', N'DEUTE = Here.  Understood to mean "Come here"
DEUTE implies the imperative "ELQETE", which is SUPPLIED as al ELLIPSIS (=4) -- FINITE CLAUSE

However, if the sentence already has a 2nd person plural imperative synonym of "ELQETE",
  Then the DEUTE may report to that imperative, and the ELQATE does not need to be supplied.
  ', 2);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'ALJLOUIA (particle as verb)                                                     ', N'ALJLOUIA is Hebrew for "Praise Yah."
Alter the gramclas and gmorphtag and all the parsing to mak it into a 2nd person imperative FINITE CLAUSE.
', 3);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'CIRA/PAJ (when) with EIMI LK13:16                                               ', N'it is necessary to release her (who/since she) is a daughter of Abraham)
is anarthrous OUSA  CIRCA to the passive verb LUQJNAI, or JP (or even EPEXO) to anarthrous SUBJA her?
I default to CIRA over J/EPEX if governing verb is not EIMI.
', 4);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'accusative superior (DO2,PAJ,PAJP,PAS,PASP,CIRA,SUBJA,IDP,JP                    ', N'
There are three models
	RCLAU/DCLAU/QCLAU(phras)			fin verb(transitive)			(maybe report=DD/ID)
		SCONJJ/QCONJ(report) 	 	oti
		SUBJ(report)	
		DO(report)								accus (maybe phras2=RP/QP)
		DO2 									accus

DO2 head verbs
AITEW  2,ERWTAW  (actually DO2=prepositional infin)


phras2=QP/RP
	lemma	report		gmorphtag
RP	OS						RR				150
RP	OIOS/OSOS			CR				13
RP	OSTIS					IR				17
QP	POIS/POTAPOS		AG				4
QP	TIS 1b		J			AG				3
QP	TIS 1b		not J		IG				26
', 5);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'prefer nonlink verb over substantiv for head of clau                            ', NULL, 6);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'DO over SUBJA                                                                   ', N'When a clause (with a head verb) has an infinitive and an accusative, the normal models are
	FIN-VERB - DO - INFIN
	FIN-VERB - SUBJA - INFIN

There is a preference for DO over SUBJA because OUDENA inherits OU from the FIN-VERB. Mk 5:7)
This shows that the accusative is immediately controled by the finite verb, not the infintive.
(Nov 07)

In the contest between making the accusative SUBJO or DOSUN, prefer DOSUN. (Aug 08)
', 7);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'shared SCONJ does not cross colon (similar to period)                           ', NULL, 8);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'dependents of periphrastic verbs report to the infinite verb                    ', N'The policy for PERIF and PERFN (verb pairs consisting of samesubject helping verb and infinite content verbid) is that all dependents of the pairs modify the content verb except the subject, conjunctions, negatives and interjections (class=CIT), which modify the helping verb, which is usually finite.  NOI   and PARTC tend to fall in this pattern, but are not as strict. 
CIRE is also a samesubject verb pair but contrasts from the content verb policy by requiring its own separate predicate.
However, these are mere conventions, for the sake of consistency in coding so that users may know what to expect, and be able to construct search and distribution queries with understanding.  In concept, the subject and predicate dependents are all part of the same verbal unit headed by the control pair consisting of the helping verb and content verbid.

see codpolnum=14,51
', 9);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'independent nominative participles IPART                                        ', N'Generally, I am opposed to the category of independent anarthrous nominative participles.
We sometimes see this apparently rapid technique,for example in 2C 5: 6.
However, participles are morphologically declensional.
No matter how much they may be classified as adverbial, etc, they are still declensional.
And that makes them have an irreducible adjectival dimension.
As such, they fall into the same category with other "independent" adjectives.
They are generally simply nominal sentences with an elliptical EIMI head verb.
So I object to placing them in a separate category from adjectives,
	as if participial nominal sentences were taboo to grammarians.
', 10);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'is it OK to mix DD and ID in same senp and quot1? Yes.                          ', N' yes
 SELECT senp,quot1,MIN(report),MAX(report) FROM gnt WHERE senp*quot1>0 AND (report=''DD'' OR report=''ID'') GROUP BY senp,quot1 HAVING count(distinct report)>1

SELECT senp,quot1,MIN(report),MAX(report) FROM gnt WHERE senp*quot1>0 AND (report=''DD'' OR report=''ID'') GROUP BY senp,quot1 HAVING count(distinct qtypdi1)>1
see MK 2:17 for a proof example.
', 11);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'rule of transitivity (prefer dependent to nearer head)                          ', NULL, 12);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'hierarchy is set so no word has two different cases imposed                     ', N'The policy against having two different cases imposed on the word rules against the hierarchy OP-over-preposition, the policy that OTO adopted. OTO''s hierarchy violates the policy because when the PP (headed by the OP in OTO) assumes a declensional (substantive/adjectival) role, the function/role imposes one case while the preposition may impose a different case.

In a similar way, the TON TOU ZEBEDAIOU cannot make TOU ZEBEDEOU (=Zebedee''s) the head of TON (even though this would be possible and consistent) because then ZEBEDAIOS would have two case roles: genitive and accusative, and would become overworked and unable to perform both duties. By the same token, TON APO GALILEAS can make the preposition APO the head of TON because APO, unlike GALILEAS, does not have a case conflict.  The preposition imposes a case on its object, but never has one.', 13);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'OTO makes TI the DO in MT12:7 (see LOGOSOT RM 3:1)                              ', NULL, 14);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'attributive-appositive scale                                                    ', N'See codpol.codpolnum=166 for recent info.

The attributive pecking order (where dependent.fpair=Js and class=A)
	(attributive in the broad sense including articular)

*I. Article and Particle
An article may not modify a head that already has an article or relative pronoun.

The following relations may not exist: AA, AO, OO where O is relative.

if there is an attributive relation between A and f	
	if f.unit=MCLAU/SCLAU/QCLAU
		then A is attributive
		b.class=A (b.dfunc=A),a.class=f, b.report=AC, a.dfunc=S (only 18 instances)
		(the relative clause can never be articular: a.unit<>RCLAU)
		(a.fpair+a.report+a.unit=1(DD+MCLAU/SCLAU,DO+QCLAU,ID+QCLAU,PNS/SUBJ/SUBJD+MCLAU,
		2(OP+MCLAU)+3(EPEX+MCLAU/QCLAU))
			SELECT a.fpair,a.report,a.unit,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr;
				AND b.dfunc=''A'' AND a.class=''f'' GROUP BY a.fpair,a.report,a.unit
	if f.unit=RCLAU [there is only attributive relation where the article is head]
		then f must be attributive because it already is semi-articular (=the rel pronoun)
			BROWSE LAST FOR class=''A'' AND gcvers6.fpair$''Js'' AND gcvers6.class=''f''
			
if there is an attributive relation between A and O
	then A is attributive and O is ALLOS,EKEINOS,TOIOUTOS,AUTOS
	(But there is one TOUS PANTAS JMEIS 2C5:10).
	(The principle here is that the content word, with person, is always the head,
	 and the quantifier, pronadj=n, is always the modifier)
	 
if there is an attributive relation between A/T and fnp,NOJPMBT
	then A/T is attributive.
	SELECT * from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class=''A'' AND b.fpair$''Js'' and b.class=''A''
	SELECT a.class,count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''A'' AND b.fpair$''Js'' and b.class=''A'' GROUP BY a.class

*II. Noun
if there is an attributive relation between N or a personal pronoun and anything of any class,
	then N or the personal pronoun is not the attributive
	SELECT a.class,count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''N'' AND b.fpair$''Js'' and b.class=''A'' GROUP BY a.class

*III Infinitive, Interjection
There is no attributive function with class=n/I as head or attributive.
If f is attributive to f, it is JRF and the attrib is RCLAU

*IV adverb
if an adverb is involved in the attrib relation then:
	1. B=head with class=O: OUTOS (TRITON TOUTON) 
	2. B=attrib with class=NJ (TO PARAUTIKA ELAFRON, spelled out by the first position J1)
	3. B=attrib with personal pronoun.(spelled out with the second position UMIN TOIS MAKRAN,since UMIN not JPPOS)
	SELECT a.lemma,a.unit,a.dfunc,a.report,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class$''B'' AND b.fpair$''Js'' INTO CURSOR temp1
	SELECT a.lemma,a.unit,a.dfunc,a.report,a.class,a.word,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''B'' AND b.fpair$''Js'' AND a.class<>''N'' INTO CURSOR temp1
********
*V finite verbs always involve RCLAU
	The RCLAU is always the attributive unless the partner is PAS or OU
	(There are 5 instances of OUTOS head, that could theoretically be attrib jppos,
	(but they are all significantly separated from their head.)
	RCLAU JR+ can have dnclass=A,J,O,P,f,p

if there is an attributive relation between anything (other than the article and noun) 
	and the finite verb, in which the verb is the head:
	then the other wird is one of these three
	1. J		PAS 	JF (7) heads are all relative clauses RCLAU and PAS plays the JPPOS.
	2. T	OU 	JNREL (1) head is RCLAU
	3. f				JRF (3) attribs are RCLAU
	SELECT b.class,b.lemma,b.report,count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class$''fn'' AND b.fpair$''Js'' GROUP BY b.class,b.lemma,b.report

f is only attributive as unit=RCLAU, report=JR/JRF,JRO,JRPRP
	SELECT report,unit,count(*) FROM gnt WHERE fpair=''Js'' AND class=''f'' GROUP BY report,unit
	SELECT a.class,a.lemma,a.art,count(*),MAX(a.gntnum) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class$''f'' AND NOT a.class=''N'' GROUP BY a.class,a.lemma,a.art
	SELECT a.class,count(*),MAX(a.gntnum) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.dfunc=''Js'' AND b.class$''f'' AND NOT a.class=''N'' GROUP BY a.class

*********
*VI. pronouns
	pronoun is attributive OUTOS,ALLOS,ETEROS,OS,TIS,EKEINOS,AUTOS
	
	hdwd								attrib
	B	 	2	TRITON AUTON			B	1	UMEIS TOIS MAKRAN
	J		14								J	36
	O		14								O	14	
											f	22
	P		1				
	p		5								p	27

The O/O order: personal/OS/		OUTOS/ ALLOS  	TIS/AUTOS/

******
pJOPM (neither nI, under AT, over N, both Bf)
	SELECT a.lemma,a.unit,a.dfunc,a.report,a.class,a.word,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class$''O'' AND b.fpair$''Js'' AND NOT a.class$''ONJ'' INTO CURSOR temp1
head p with attrib OUTOS/TIS/EKEINOS
head B with attrib OUTOS
head P with attrib OUTOS', 15);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'circum or attributive participle of anarthrous headw: ambigu                    ', N'
circumstantial participles of anarthrous subject
SELECT a.* from gnt a,gnt b WHERE not a.class$''AO'' AND a.hdptr>0 AND b.report=''CIR '' AND a.report=''SUBJ '' AND a.art='' '' AND a.hdptr=b.hdptr
40

attributive participles of anarthrous nominative subject head
SELECT b.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.report=''JP '' AND b.case=''N'' AND a.report=''SUBJ''
11

Essentially the difference is semantic: 
	if the participle is a definitional (restrictive) part of the subject to make the predicate true
		then it is attributive, otherwise circumstantial (when).
But technically they all could be circumstantial because circumstantial could be conditional.
Because a conditinal circumstance is inherently restrictive anyway.

For an example of 2 nom participles to the anarthrous subject, see Heb 9:9-10, where Jerome and others translate the first as attributive and the second as circumstantial.
', 16);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'division of pronoun into adjective and substantive: class=oO                    ', N'1. Each lexeme (lemma+lexdif or lemma+lexdif) should have only one of 14 lexeme classes (Trask=lexical category) 
	NJOoAp fn PMBIT C (declensional, conjugational,  unparsed prep-adv) conjunction (conjunctive web).
2. Each lexeme class has only one of 7 default functions (standard S:NO. J:Jo. A:A. B:BIT) (organizer V:fnp. P:PM) conjunctive C:C.
	(It is not possible for different lexemes of the same lexeme class to have different default functions.
	(Default function is a property of the lexeme class, not the individual lexemes.)
3. The majority of the occurrances of each lexeme has occurance function equal to the default function of the lexeme class.
	(However class=o does not follow this rule. It is overridden by rule 4.)
	(This follows the classic norm of the nomen career advancement where generic nomen may become substantival, but nouns and substantive pronouns may not become adjectival. Clearly class=o was invented, split off from class=O, to fill the requirement of rule 4.)
(For standard words and conjunctions, upcat is the occurrance function to compare with the lexeme class default function, 
	but for organizer words dncat is the occurrance function).
Occasionally words of all lexeme classes may serve in a standard function other than its default function.
4. However, occurrances of a substantival lexeme class (SO) may not have any adjectival occurrances.
Generally substantival lexeme classes (NO) have one gender, and generally lexeme classes have one lemma, one declension, one case (upper/lower).
However there are a few exceptions to these patterns.

Three very similar concepts:
lemma 	the bare lemma in Bauer (groups 9 lemma) (without the full entry format, genitive-article or gender)
lemma	the bare lemma for Gramcord
parshdwd	the head of the paradigm (declension/conjugation)

The Bauer lexeme (lemma+lexdif) is actually a lexicon entry.
The Gramcord lexeme (lemma+lexdif) should be considered the primary lexeme.
[even though a number of the classes have been altered to Bauer class to assure one lexeme class per lexeme]
The fact that a few lexemes have more than one declension (parshdwd) does not prevent them from being one lexicon

Also lexeme2 is identified by lemma-lexdif since lemma=lemma without case.

													words with two lexdif
													1		2		3			4		5			6		7		8	9	10			11			13
5422 lemma										AUTOS,DOULOS.	BATOS,JCOS,PLUTOS,ZJLOS,FOINIX,GAZA,JLI,SNURNA,STACUS,STEPHANOS
5434 lemma-lexdif (B lexeme)
5431 lemma (one lemma per lemma)		AUTOS,DOULOS.	BATOS,JCOS,PLUTOS,ZJLOS
5437 lemma-lexdif (G lexeme)
5438 parshdwd
5444 parshdwd-lexdif 							AUTOS,DOULOS.	BATOS,JCOS,PLUTOS,ZJLOS
		(one lemma-lemma per parshdwd)

The only lemma, lemma or parshdwd that have two different lexeme classes are DOULOS and AUTOS.
There are 5 reasons for breaking lemma/lemma into two lexemes:
****************
lexdif codes (5 sets, kinds of distinction within the lemma):
																	lexeme
				meaning	parshdwd	declension	gender		class	upper/lower case
MFN	48		X*			same		same			X			N		same		BATOS
MFN	48		X*			same		X*				X			N		same		JCOS,PLOUTOS,ZJLOS
LU		43		X*			same		same			N			same	X*			FOINIX,GAXA,JLI,SMURNA,STACUS,STAFANOS
JS		128	same		same		same			X			X*		same		DOULOS
JS				X*			same		same			same		X*		same		AUTOS

AUTOS and DOULOS differ in lexeme class. BATOS differs in gender and meaning. JCOS,PLOUTOS,ZELOS differ in second and third declension.
FOINIX,GAXA,JLI,SMURNA,STACUS,STAFANOS,CRISTOS,SATANAS, NEA (POLIS) differ in G lexeme in upper case and meaning, but not in B lexeme.
Substantive AUTOS (lexeme class=O) is oblique personal/reflexive with gmorphtag=P3/X3.
Generic nomen AUTOS (lexeme class=o) is identity/intensification with gmorphtag=AI/PI.


SELECT class,upcat,count(*) FROM gnt WHERE class>'' '' AND ellips='' '' GROUP BY upcat,class,upcat INTO CURSOR temp1
SELECT class,upcat,count(*),sum(iif(upcat=dfunc,1,0)) as defalt FROM gnt WHERE class$''ABITCJoNO'' AND ellips='' '' and dfunc$''ABCJS'' ;
	GROUP BY upcat,class,upcat;
	union SELECT dnclass,dncat,count(*),sum(iif(dncat=hfunc,1,0)) as defalt FROM gnt ;
	WHERE dnclass$''PMfnp'' AND ellips='' '' and hfunc$''ABCJSVP'' GROUP BY dncat,dnclass INTO CURSOR temp2
SELECT *,ROUND(defalt*100/cnt,0) as pct FROM temp2 INTO CURSOR pct_default_func WHERE .t.

SELECT class,upcat,count(*),sum(iif(dfunc=''S'',1,0)) as subst FROM gnt WHERE class$''ABITCJoNO'' AND ellips='' '' and dfunc$''ABCJS'' ;
	GROUP BY upcat,class,upcat;
	union SELECT dnclass,dncat,count(*),sum(iif(hfunc=''S'',1,0)) as subst FROM gnt ;
	WHERE dnclass$''PMfnp'' AND ellips='' '' and hfunc$''ABCJSVP'' GROUP BY dncat,dnclass INTO CURSOR temp3
SELECT *,ROUND(subst*100/cnt,0) as pct FROM temp3 INTO CURSOR pct_subst_func WHERE .t.

The conclusion here is that although all kinds of funcitonal replacements are possible theoretically,
	most of the replacements are substantivizations of the adjectival classes J,o,p. (34%,77%,41%)
The generic nomen career path is mainly what differentiates the modern occurrance class system (e.g. Louwe and Nida) from a classical lexeme class system for nouns and adjectives.

***What justifies the drastic move.
Splitting pronouns up into substantival and adjectival is a drastic move, not done by the ancients or moderns. Splitting up one lemma AUTOS, is even more drastic. There is only one other case like it (DOULOS) in Bauer and Gramcord. But it is divided on gender. The noun SLAVE is always masculine. The two occurances of the neuter substantival DOULA are both neuter. Both classes of AUTOS have all three genders and both have substantival.
sele class,dfunc,gend,count(*) from gnt where lemma=''AUTOS '' and dfunc>'' '' group by class,dfunc,gend

I want each lexeme to belong to a lexeme class (with a single default function) in such a way that the substantival classes (NO)  have no adjectival occurrances.  So the all-substantival lemma must have class=O, and any lemma with any adjectival occurances must have class=o (default lexeme function=J). The fact is that even the generic pronouns are predominantly substantival. AUTOS is the biggest pronoun, and it is mostly personal (one third of all pronouns).  It is disturbing to put personal AUTOS in the generic camp when it contains a third of all pronouns and never is adjectival.  Gramcord has already divided the two gmorphtag=P3/X3+>O and gmorphtag=AI/PI=>o.

', 17);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'OPOU and the exclusion of coordinating adverbial as subordinators for relative c', N'see report.report=JOPOU
10Jun10', 18);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'kairep should be as ungeneralized as possible to accommodate real coordination  ', NULL, 19);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'morover, report=MOROV, OU MONON DE                                              ', N'For years I kept an elliptical adverbial conjunction MOROVER, OU MONON DE (occurring 5 times in the NT in Romans and Corenthians.
Later I settled on making MONON the head of the phrase. 
I discovred that DE is primarily a clause coordinator, not a general adversative coordinator.
So then  MONON needed to be an independent fragment with phras2=''IFRAG''
In Jun 2010 I began to constrain the coordinates with disparate fpair, and MONON had fpair/dfunc=B (while its conjunct sib had fpair='' '' independent).
I could make fpair='' '' for report=MOROV, just as I do with TITLE, because it is necessarily always independent.

', 20);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'minimize the asyndeton ratio (sepecially artificial kaigrp)                     ', NULL, 21);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'nom anarthrous predicate position participles not attributive of articular headw', N'JPA - anarthrous predicate position participle attributive to an articular head is normally oblique, bordering on CIROB

The only exception where nominative anarthrous predicate position participle may be attributive of an articular head (JPA) is
	if the gender agrees with the predicate nominative and not the subject.
There is only one case 2C 3:2
This is the objection I have to Leedy/OTO coding of Jude 12.  They violate predicate position attributive where they do not need to.
The common denominator for all JPA is that they may not modify the subject.

see sqlnum=346
', 22);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'constructions (cnstpart5) may be for uncompleted words (hdptr=0 and report='' '') ', NULL, 23);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'incorporation (4 options)                                                       ', N'The 4 options for incorporation (full concordance) are (10May20 FXPN and EPXN are no longer with us):
FXPN (preferred if the appositive to the RC is natural) (excluded if case does not match caseder of RC)
JOPR (default)
EPXIN (appositive to the RP, avoid if possible,
JRIN (proleptic, this theoretical construction is almost necessary and I have eliminated it from DR syntx except for LK 1: 4 where there is no alternative, otherwise preserved only in alternative tgntnum>0 in RM 9:17]

*****gapping
Although gapping of the substantival structure by the RC verb is interesting, it is not a factor in the decision.

[30Nov2010]
This sql shows that there are 5 interrupted JORP-NP, 3 of them significantly (MK 6:16, JN11: 6, RM 6:17 have the RP and hdwd regions interrupted by a full gap.
sele a.verse,x.sctr,x.region,y.* from gnt a,gnt b,strucbloc x,strucbloc y where a.gntnum=b.hdptr;
	and b.report=''JORP '' and a.gntnum=y.gntnum and b.gntnum=y.subgntnum and a.gntnum=x.gntnum and a.gntnum=x.subgntnum
This shows conclusively that gapping and proximity have been abandoned as criteria for JOPR. The notes for MK 6:16 with the 4 incorporation options are closely argued and convincing.
*********end of gapping

How do FEPXN and EPXIN avoid the deprecated proleptic reference? The RC is substantival and so indefinite and so there is no reference because reference of RP is only for definite RC.

*Why are these constructions called incorporation.
Incorporation is a misnomer, based on the mistaken idea that the antecedent of the RP is incorporated in the RC (a few are but most are not). Which in turn is based on a confusion between the head and the antecedent of the RP, and on the mistaken idea that Greek RP in general must have antecedents the way they usually do in English.  Indefinite RC do not have antecedents usually. attributive RP never have antecedents. Attributive RP have heads, but a head is not an antecedent. The antecedent and head of the RP, if it has both, are never the same. The head of the RP and the RC are also never the same. So, since the majority of incorporations involve attributive RP, which cannot have antecedents, the nonextistent antecedents of those RP cannot be incorporated in the RC, and incorporation is a misnomer. Incorporation also cannot mean that the head that the RP modifies is incorporated in the RC, because all (immediate) heads of all RP without distinction are incorporated in their RC. The unfortunate term incorporation is retained merely to relate to a phenomenon that is familiar in the Greek syntax community, not because it is a good term. If incorporation is to be given an accurate definition it is that the appositive of the RP or RC or the head of the attributive RP is incorporated in the RC.
A second, fairly severe confusion needs to be addressed concerning actual incorporations. The lesser incorporations (after attrutive RP) are (epexegetical) appositives to the RC and appositives to the RP. In these instances, the RP is the head, and the incorporated appositive is the dependent. Normally a head cannot refer to its appositive as its reference source (antecedent) because it is a circular nonreciprocal relation. However, epexegetical appositives to pronominal heads are peculiar. The appositive (a noun or substantival articular adjective) is the content word, while the head (a pronoun) is merely the form word without specific content. So in a circular fashion, the appositive actually defines what the pronominal head refers to, and in that sense serves as its antecedent (the thing it refers to). Note that even in this somewhat confusing circular construction, the head is never the same as the antecedent.

A minor variant (report=EPXOR) should be contrasted with incorporation to show the boundaries. EPXOR is a pronominal appositive to the relative pronoun. It is incorporated in the RC, but it is not the antecedent, because the RP has a different definite anaphoric antecedent.  So although it is an incorporated antecedent to the RP, like EPXIN, nevertheless it is not called an incorporation, because the antecedent is not incorporated, even though the majority of incorporations do not have antecedents.

Why were attributive RP ever conceived of as having incorporation?
First they were conceived of as substantival, not adjectivel, with following antecedent (i.e. the RP was considered proleptic). Then in order to classify incorporation, the boundaries of the RP had to be fuzzy in the mind of the classifyer. They had to include the antecedent (even though the regular anaphoric antecedent was not included in the RP). It involved a kind of gerymandering.

What other confusions surround incorporation in the NT Greek community?  First and formost is the syntax of the RC. Quite frequently the RP is considered the head of the RC. Since the RC verb is also the head of the RP, governing its case, this circular confusion of the heads leads to numerous classification pathologies.  There are a number of reasons for the desire to make the RP the head of the RC. First it comes first in the RC (except possibly for the preposition). Second, it is the concord element with the antecedent. This is compounded by the case attraction. Third, the RC is often substantival and hense seems to require a substantival class like pronoun to head it rather than a verbal class. Elaborate theories, modern and ancient, about movement or placeholders, have been developed and are current, especially in English, which has fallen into inflectional confusion but has gained in theoretical prestege due to the number of books and professors.


', 24);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'change of gramcord lemprofil for class=NOoJ                                     ', N'For nouns, the lemma must match the word if the word is nominative singular.
For class=Jo, the lemma must match the word if the word is nominative singular masculine.
This constraint does not cover many lemma changes from gramcord,
	but it is one constraint when the MSN does exist.
More than anything it is a constraint on the conversion of the Gramcord positive lemma to the DR Syntax comparative lemma.
This is not a trivial policy. It is the essence of the criterion for deciding where there are one or 2 lexemes when the MSN has a variant.
There are two approaches:
1. make two lexemes
2. declare one to be a nonstandard variant (if its occurrence is rare and the standard forms are common). iptr>0 and iptr<>gntnum
', 25);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'combining 2 declhdwd (each unique mlxdecl) into one dproto/lxproto with two elde', N'If 2 words have two different mlxdecl, they cannot be combined into one declhdwd (morphological declensional lexeme)
If 2 words have two different simplex lemma inflections in the NT they cannot be combined into one ssmpl.
However, If two words of the same stem, (or supletives like EGW EME),  and have the same meaning 
	but  two different mlxdecl but only one explicit lemma between them,
	then they may be combined into the same simplex (ssmpl).', 26);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'upper case and accents in the ASCII inflections and lemmas of lexemes & simplex ', N'Obsolete. The morphological interface was completely redone 2011.
Wednesday, December 29, 2010


ASCII signals for word inflections and lemmas of lexemes and simplexes
		upper case		accent type and position
inflections (2)
  contextual	upper and orig		wprofil
  standard	upper and iaccu		iaccu (and Iword)	
morphemes (5)				accent
  lemma	upper and built in	built in
  slemma	upper and built in	built in
  declhdwd	upper			declacc
  dproto*	upper			dacc*
  ssmpl*	upper			lxacc*
simplexes (2)
  dproto		dupper			dacc	
  ssmpl		lxupper			lxacc

*Note that the lexeme lemma may be upper and the simplex may be lower (ARISTARCOS,ARCOS). Note that upper has no meaning in the conjugational words, even in participles which are also declensional. It also has virtually no meaning in the unparsed (5 invariant adverbs). It is strictly declensional class=''NOoAJ''. Note that the upper is identical for all 7 inflections and morphemes, showing no variation. Note that the simplexes dproto and ssmpl serve for both a simplex and a lexeme (in lxprefix-dproto-lxsuffix and lxprefix-ssmpl-lxsuffix). And in these two simplelxes the upper and dupper/lxupper may be different (ARISTARCOS,ARCOS). And in these two simplexes the accents, dacc/lxacc, is merely the simplex accent, token for the lexeme, not necessarily the actual lexeme lemma accent. The lexeme lemma for these two lexemes exists, but is not explicit.

This answers the accusation of inconsistency on the question about whether upper should be bundled with accent in one column daccu, lxaccu, (like bundled iaccu and the built-in upper-accent of the lemma-slemma) or normalized into two columns. At one point dacc goes with with upper and at another point it goes with dupper. They are analytic and need to be normalized, not bundled. Eventually denormalizing is usually not clever though it seems simpler at the moment. If you want to be intelligent (which you are not currently) you will eliminate iaccu (because the u is always redundant with upper anyway) and reduce it to iacc.

tasks now:
change iaccu to iacc
new fields
declacc,dacc,lxacc,dupper,lxupper
It is bizarre that all these new ASCII fields are now being introduced (normalized and regularized) at this late date, hopefully, in the ASCII forms just when transitioning to utf8. Why am I obsessing over the moribund ASCII columns? It is to facilitate the transition. The shape of utf8 in my system is virtually unknown to me at this point. I am preparing the groundwordk for the first transition steps. I have already generated utf8 wordu, iwordu and am starting on protou.

', 27);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'each lexical lexeme has only one canonical form of lemma in the NT              ', N'[29Jan11 each morphological lexeme and each morphological simplex has only one mlemma/mslemma. However semantic lexemes and simplexes may have, in addition to the primary morphological lexeme where lemma=mlemma or sslemma=mslemma, one or more alternate mlexeme/msmpl with different mlemma/mslemma. Approximately 2 percent of ssmpl/lexeme have alternates.


[29Jan11 I have made meaning primary and allowed two occurring canonical forms of the lemma in one lexeme or simplex (ssmpl) with different morphological lexemes/simplexes [mlexeme/msmpl].
Meaning is the predominant criterion for grouping inflections under one lexical lexeme or simplex (lemma, ssmpl). A secondary consideration is the occurrence of the connonical lemma (a singular nominative form for the declensional word, mascline if the lexeme is 3-gender). Normally if two cononical inflections of a declensional lexeme exist in the NT, they refer to two different meanings and have two different lexical lexemes. (Often one lexical lexeme/simplex contains more than one declensional lexeme/simplex: declhdwd/dproto. These may have two different declensional lemmas like DESMOS and DESMON even with 2 genders, though at most one actually occurs as a connonical form in the NT. Likewise third declension forms like SABASIN may be combined with first/second declension SABATON) However, two words with the same meaning that both have cononical forms occurring in the NT (candidates for the lemma) cannot be combined into one lexical lemma unless they also have the same stem. There are only 2 lexemes that have two connonical forms, EKATONTARCJS and LEUI. And if they are nouns with different cononical forms occurring, the lemma must have the same gender (ONOS with one form may have two genders, and AITIA could be combined under AITIOS as an adjective, but AITIA cannot be included under a noun AITIOS since 2 forms and genders of the cannonical form occur).
[this seems illogical/inconsistent at first. DESMOS/DESMON have 2 connonical forms and two genders! So do SABATON, but remember we are talking about potential lexemes that have both canonical forms. The canonical forms EKATONTARCJS and EKATONTARCJS and LEUIS and LEUI occur, but  DESMON, SUGGENEUS and ALS do not occur]
At first glance, SUGGEUSIN appears to belong to SUGGENJS the way SABBASIN belongs to SABBATON. Gramcord folded the adjectival form SUGGENJS          1G    in together with the noun form SUGGENEUS           1G. The one cannot be a noun by declension. The other cannot be an adjective by form. So in the DR grammar they cannot belong to the same lexeme, even though SUGGENJS is always masculine substantive and has a suppletive relation with SUGGENEUSIN. But morphologically, they cannot possibly be part of the same lexeme because their inflectional classes are different, and class is built on both inflection (form) and function.

Words like ALS/ALAS  are more difficult because they have two different stems and trunks and two different genders and two different lemmas, even though the same root and meaning. Bauer splits them, but Gramcord combines them. Somehow combining different trunks AL/ALA seems harder than the same trunk (SABBASIN/SABBATON, CARIN, CARITOS), particularly since it is not a niche variant, but in principle they should join in one lexical lexeme.
ALAS and DESMOS are the only 2 lemma that have two declhdwd and two genders.

Words like ALABASTROS and STADION were considered nouns with two genders and two heads. I accommodated these variations in one lexeme by making them adjectival (generic nomen), which could be done with DOULOS and AITIOS, but not with SABASIN, EKATONTARCOS and CARIN.

While every effort is made to combine words with like meanings into the same lexical lexemes if the morphology allows, likewise every effort is made to separate similar words with two different meanings into two lexical lexemes if the morphology provides some opportunity.



1. I split the lemma EKATONTARCJS into two lexemes EKATONTARCJS and EKATONTARCOS, even though they have the same meaning and root and stem, because two different conanical forms (MSN) occur in the NT.  In contrast, the noun ALABASTROS has two theoretical lemmas (ALABASTRON and ALABASTROS) but only one occurs in the NT. So I made them adjectival (generic nomen) to bring them under one lexeme. In contrast with those two solutions, I make the noun NOUS one lexical lexeme and two declensional lexemes/simplexes because, while there are two theoretical lemmas, only one actual cononical form occurs in the NT.
', 28);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'division of prefix-trunk for compound verbs is augment, unlike for declensionals', N'Compound lexemes have more than two stems/roots.
1. DECLENSIONALS (class=NOoAJ)
In dividing compound declensionals into prefix and trunk, the final stem with its termin (plus postcomp if any) is the simplex (trunk) and the initial stems are the prefix.
2. VERBS
However, verbs (including participles) are more complex. The prefix is normally only prepositional. They are divided where the augment goes, because the augment is where the trunk (which does not vary except for the augment) starts. The usual procedure is for prepositional prefixes to behave like declensionals. Trunk starts where the prepositional prefix(es) end. However if the compound verb does not start with a prepositional prefix, there is usually no break, i.e. no prefix, because the augment usually goes on the first stem in the compound if the compound does not start with a prefix. However the position of the actual augment rules the break between prefix and trunk regardless of the character of the compound.
3. UNPARSED (class=PMBITC)
The unparsed classes are not divided into prefix and trunk (prefix is empty, and if there is a prefix it goes in trunk).
These classes are closed (with few lexemes) and there is no advantage in analyzing their infrequent simplexes ad exhaustion.

Consider SUN-EZWOPOIJSA. The prefix is SUN, not SUNEZWO, even though the final stem and ending is POIJSA.
Similarly KAT-EKLJRONOMJSA.
PRO-EUJGGELISAMJN is divided after PRO because EU is sometimes augmented and sometimes not, so it is not considered a verbal prefix.
Consider DOULAGWGEW, SULAGWGEW, CALINAGWGEW, CEIRAGWGEW, which appears to be a simplex family. But they are not because they are not augmented in the NT/LXX and if they were it would probably not be at AGWGEW as the trunk in accordance with the custom of placing the augment where the compound is not prepositional.
', 29);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'each lexeme with 2 morphological lexemes has same meaning, same root in ppat1   ', NULL, 30);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'suppletive lexemes combine 2 roots, but  only 1 root per principal par or NGC   ', N'Suppletive in GNTGC means root-suppletive, having more than one root per ssmpl/msmpl/lexeme/mlexeme.
There are two kinds of suppletives (having multiple roots): semantic and morphological.
ssmpl-ssart is sslexeme-suppletive if it has more tha one root per ssmpl (the 7 verbs and the 5 nonverbs)
msmpl-mart is a mslexeme-suppletive if it has more than one root per msmpl (there are the 7 suppletive verbs)
All 7 morphological simplex lexemes suppletives are verb and primary and a subset of the 12 semantic simplex suppletives.
Stated otherwise, neither alternative mslexemes nor nonverb mslexemes are suppletives.
The lexeme and mlexeme suppletives follow the sslexeme and mslexeme suppletives.
Theoretically there could be ppvstem-suppletives, but they are common and just called mixed-ppvstem verbs, not suppletives.
There is no ptrunk-suppletive (although they might derive from different roots or ppvstems)

All lexeme suppletives belong to the 12 simplex lexeme suppletives,
	and all mlexeme suppletives belong to the 7 mslexeme suppletives.

The 12 semantic simplex suppletives
SELECT sslxclass,sslemma,ssart FROM parsedinfl GROUP BY sslxclass,sslemma,ssart HAVING count(distinct root)>1
There are the 7 verb suppletives (AIREW, ERCOMAI, ESQIW, FERW, LEGW, ORAW, TRECW), the article, EIS, EGW, OS and OUTOS
sslemma=PLOUS also has different roots, but is two different simplexes with two little-related meanings.

The only morphological simplexe suppletives are the 7 verb suppletives
SELECT lxclass,mslemma,mart FROM parsedinfl GROUP BY lxclass,mslemma,mart HAVING count(distinct root)>1

The only morphological lexemes suppletives are from the 7 verb simplex suppletives
SELECT lxclass,mlemma,mart,msvstemiw FROM parsedinfl WHERE mlemma>'' ''GROUP BY lxclass,mlemma,mart,msvstemiw HAVING count(distinct root)>1

The only semantic lexeme suppletives are from the 12 semantic simplex suppletives.
SELECT lxclass,sslemma,lemma,lexart,msvstemiw FROM parsedinfl GROUP BY lxclass,sslemma,lemma,lexart,msvstemiw HAVING count(distinct root)>1 INTO CURSOR temp1


Notice that the article, the number one, EGW, OS (with OTOU) and OUTOS (all 5 require referencing source if substantival) and the finite verbs are broadly pronominal in character, which is the common thread of suppletives, although of course the 7 participles and infinitives are suppletives without being pronominal.
But this brings up the obvious question: why are there any morphological suppletives at all?? Why not make mssmpl morphological all the way? Why stop at eliminating alternative suppletives? Theoretically all mslemma could have been 1-root, non-suppletive. 
The basic idea of morphological mslexeme (morphological simplex lexemes) is that it has one trunk, one decl, one cjug, one cjug per ppart.
However, verbs are essentially 6-ppart assemblages of subgroups (with 5 variants for augment) i.e., there may be 6 or up to 11 morphologically distinct subgroups, each with its own trunk  (e.g. BALLW)
SELECT ppart,aug,count(*),trunk FROM parsedinfl WHERE mslemma=''BALLW '' GROUP BY ppart,aug,trunk
Non-verb mslexeme only have one trunk.
But verbs may have up to 6 ptrunk each (actual max is 6), and 6 ppvstem (actual max is 3) and 6 roots (actual max is 3).
These could be called ptrunk-suppletives and ppvstem-suppletives, but they are not.
The basic rule for verb trunk is that each mslexeme-ppart-aug must have one and only one trunk (given in sqlnum=576).
Verbs have only one ptrunk per mslexeme-ppart.
For nonverbs the basic rule is one trunk, one root per mslexeme. Nonverbs do not have ppvstems or ppart or ptrunk.
For verbs the basic rule is one ptrunk, one ppvstem, one root per mslexeme-ppart.

PPVSTEM is the principal part verb stem. It is not the ppstem (principal part stem). It is the stem, not the root, from which the ppstem is derived

Derivation chain (6 derivation steps)
root1->root (+root2 possibly)->ppvstem(+ ppstem suffix)->(ppstem per ppart, not kept)->ptrunk (+aug)->trunk(prefix+back+termin)->mword
For non-verbs: root1->root->trunk
Usually the ppvstem starts with the root
SELECT * from parsedinfl WHERE ppvstem>'' ''
*2464
SELECT * from parsedinfl WHERE ppvstem=ALLTRIM(root)
*2453
', 31);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'the lemma is normally in the canonical form, but sometimes cannot be            ', N'lexemes are usually in the canonical form (e.g. SMN for the adjective), but not always.
For exampe the semantic lexeme TO OUS has two morphological lexemes (because trunk has to incorporate back because there is no pure trunk). The nominative lemma of TO OUS is in canonical form for the first morphological lexeme.
However for the second morphological lexeme TOU WTOS (of the lexeme TO OUS), the gender of the lemma (lemmainfl=1) is genitive, i.e. not canonical.

lexeme							lemma			trunk
semantic lexeme					TO OUS		ou-
	morphological lexeme 1		TO OUS		ou-
	morphological lexeme 2		TOU WTOS	WT-
Each morphological lexeme has only one trunk but the semantic lexeme has 2.
	
SELECT lexart,mart,count(*),count(distinct mlemma),MIN(mlemma),MAX(mlemma) FROM parsedinfl WHERE lexart<>mart GROUP BY lexart,mart


The policy below was eliminated. 1May11
Also the pars7 of the unparsed morphological lemma may be any case.
For example, the nominative of BJQSAiDA does not occur in the NT, but the accusative does and is of the same form, so it serves as the lemma. Besides, BJQSAiDA also has an inflected form (the second morphological lexeme), which has the same mlemma and needes the lemma form added to parsedinfl under stdm=s. So if the canonical form of the uninflected BJQSAiDA were added (so that it could be nominitive), there would be two BJQSAiDA in parsedinfl.dbf with the same sslemma and ssart, and hense the UK of parsedinfl.dbf would be violated.

', 32);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'Which contextual inflection needs to be standardized                            ', N'Some inflections do not conform to their inflectional or declensional paradigm, or retain the trunk or prefix of their paradigmatic lemma. 
1. Some of these variants (CONTEXTUAL INFLECTIONS) would have a more regular infection, which is the STANDARD INFLECITON (the STWORD and the CWORD are associated in gnt.dbf and nstword.dbf) if they were listed in isolation in a lexicon or paradigm.  The type of variant from the standard is given in nstword.nstreas1/nstreas2.
	1a. most of these variants are contextual accent variants of the grave or under enclitic influence, not inflectional variants.
		Also included in the predictable contextual variants are phonetic variants like the crasis and elision.
		Also included in the predictable contextual variants is the upper case of the paragraph or quotes.
	1b. some of these have optional variant forms, like the lack of moveable NU, that are less infrequent and not contextual, but are not incorrect.
		Even if these variants have become the most frequent forms (e.g. MEIZW), the student benefits from seeing what the standard uncontracted
		form would be.
	1c. some of these are so irregular as to appear to verge on the ungrammatical.
		The line between 1b, 1c and 3 is grey. 
		The line between these and 2 may even be gray sometimes (favor 2), but not when the trunk and the termin are merged somehow.
	
	
	
2. Other inflectional deviations from the main paradigmatic lemma are considered standardized themselves, but belonging to a second morphological lemma (declensional) or to a second trunk or conjugation or augmentation within the verb.  They have no separate CWORD or STWORD (cword=stword).
The choice to put the inflection in this category 2 is perferred when the prefix and trunk are regular but the termin belongs to a different conjugation or declension of the same pars7.
	SECAUG,SECPTRUNK,SECJUG
3. Other inflectional deviations are considered to have become the substitute default and taken the place of the theoretically regular form. These variants also do not have any separate CWORD or STWORD (cword=stword), although they do have exception indicators like nstreas or trunkexcep/termexcep/augexcep/backexcep/prefixexcep.
	SECMLEM


', 33);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'form class                                                                      ', N'Many Gramcord adverbs were changed to adjectives in DR grammar because they had the form of a neuter adjective.
These "adverbs" not only ceased to have the class, adverb, but they ceased to be separate lexemes.
Instead, they were just occurrences of the adjective with adverbial (syntactical) use.
Form class means that the class of the lexeme is determined by its form (it is in the pattern of a particular class) rather than by its syntactical use.
Since KAI only has one form but two syntactical roles (conjunction and adjective), DR grammar changed all the Gramcord KAI with class=B to class=C.
In this way, the class of KAI is lexical, i.e. the lexeme KAI has lxclass=C as a constant property that does not fluxuate from occurrence to occurrence, although the use (dfunc) may be either C or B.
Gramcord tended to follow Bauer in the lemmas and in the class. However when Bauer identified the lexeme as a substantive while still giving the OS,J,ON form, Gramcord made the class=N even though Bauer meant that the form class=J and the usage was consistently substantival (as a noun).
Sometimes Gramcord had a lemma as class=N in some instances and class=J in others. In all these, DR syntax made the class=J in accordance with Bauer''s implicit form class signal (Bauer does not explicitly identify the class of lexemes).

However, in some cases the exact principle of "what is like a noun or adjective pattern" may have a subjective element, or may depend on the classifier''s observations or criteria. Normally, when a prefix is added to a simple adjective, the form class is still an adjective (e.g. DOKIMOS, ADOKIMOS; AGAQOS, FILAGAQOS, KLJTOS, PARAKLJTOS).  However, Bauer makes APELEUQEROS (freedman) a noun, even though we could easily imagine it as being used as a feminine adjective in some case (e.g. J APELEUQEROS IOUDAIA, the Jewish freedwoman).



', 34);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'why the 8 lemmas bundled with standard and contextual occurrences in parsedinfl ', N'19May11
Why are the 8 lemmas bundled with standard and contextual occurrences in parsedinfl.dbf, since their format is sometimes different? 
The occurrences need to show all morphological columns/attributes along with all the lexeme chain together in one row. The lemma-only rows also need most of these same details in their rows. Many rows are both occurrence and lemmatic simultaneously and even multi-lemmatic.

POLICY: Every lemma in parsedinfl.dbf must have a NT occurrence. Many lemmas are hypothetical in the sense of not occurring in the lemmatic form. But the lexeme for even such a lemma, as a representative, may not be empty of NT occurrences.  The lexeme ZEUS contains occurrences DIA and DIOS in the morphological mlemma DIOS. But it contains no occurrences of a morphological lemma ZEUS in the NT. Because of the POLICY that the trunk must match the lemma, ZEUS cannot be the mlemma of DIOS.  So there is no morphological lemma ZEUS because it would be without occurrences because there is no NT occurrence of ZEUS starting with Z.  Of course there are many Greek occurrences starting with Z, namely ZEUS, outside the NT. But the morphological and lexeme base, parsedinfl.dbf, as a matter of DR SYNTAX policy, only contains NT occurrences, not LXX occurrences or Greek occurrences. While such an extension of scope is theoretically possible, it us not particularly useful because not having ZEUS as a mlexeme in parsedinfl.dbf does not actually damage anything in the syntax system. 
The very definition of a lemma and lexeme virtually demands that it not be empty. A lemma is the representative of a set of NT occurrences of inflections particularly for conjugation and declension and meaning.  The key question concerning occurrences is, "occurrence in what corpus?" The lemma may naturally be theoretical. But occurrences occur in the NT by definition.  A morphological interface of the NT or some larger electronic corpus is feasible. But the morphological interface of the Greek Language is not possible (as implemented in DR Grammar) because nobody knows all the Greek inflections that were ever used or could be understood by Greek speakers. Even the KOINE morphological interface is a monumental project left to another endeavor. DR Syntax is not handicapped without it.  This does not mean that a morphological interface is not essential to DR Syntax. On the contrary, DR syntax, as conceived as a tension between the lexical and the syntactical, could not exist without its morphological basis because the lexeme depends on morphology and syntax depends on the lexeme. In short, a NT morphology is needed, but a KOINE or GREEK morphology is not a necessary scope.





MLEMMA is the morphological lemma for mlexeme.
Each mlexeme has only one parent lexeme, but a lexeme (lemma=lemma) may have more than one child mlexeme.
lexeme tries to group all the mlexeme together that have the same meaning.
It may group children with more than one trunk, even nonverbs, but not with more than one lxprefix


Why is parsedinfl.mlemma sometimes empty on the lemma-only rows? (It is never empty for occurrence rows).
Because of the POLICY: none of the 8 lemmas in the lexeme chain is without occurrence.
This is not an inevitable choice. Theoretical lemmas could be included that had no occurrences, just for the sake of completing all the columns.
This was rejected as a policy because, although having theoretical lemmas would normalize parsedinfl.dbf, the existence of non-existent lemmas mixed in with the actual lemmas of actual occurrences is deemed to add too much connfusion.  Let the system user assume safely that only real lemmas ever occur in the system.

Lexemes with only one mlemma cannot have empty mwords.
Normally even lexemes with two or more mlemmas do not have empty mlemma because the mlemma=lemma has occurrences.
The lemma row parsedinfl.mword=MJDEIS (with 3 mlexeme MJDEIS, MJDEN, MJDEMIA) does not have empty mlemma because it has occurrences.
But the lemma row parsedinfl.mword=MJQEIS has blank MLEMMA because MJQEIS is not a morphological lemma, mlemma, because there are no occurrences.
The only occurrences of the lexeme MJQEIS fall under the MJQEN mlemma.
MJQEIS theoretically would be nonempty in a parsedinfl.dbf of the whole Greek language, not just the NT.
However In the case of mslemma BAINW the mlemma and lemma are both empty because the simplex does not occur. It is only used for compounds.

If these lemma-only rows are of a different kind, does normalization not require that they go in a different table?
Although as a normalizar I am often tempted to reorganize the morphological interface that way, it is not a good idea. It would greatly complicate the system to have 8 different lemma tables in addition to the occurrence inflection when many of the lemmas are occurrences and many of the inflections are the same for several of the lemma levels in the chain. And the added complexity is not because of the number of tables. Normalizers are not usually familiar with linguistic selfjoin files at many levels (where the parent is also the sibling of its own child). Sometimes they are simply wrong in their insistence that there are no valid reasons not to follow their particular ideas of normalization. The reason that separating these out into the various layers of lemmas is bad is that the many, many constraints are being performed on all the lexeme and occurrences levels at once. All the lexemes, not just the ones that occur, need to be treated as occurrences also. These constraints have to do with conjugation, declension, class, parsing, exceptions and seconds of variious kinds, simplexes, standard forms of prefixes and their relation to prepositions, etc., etc. The SQL''s must view the lexeme as a whole, with all their members at once in a single group in a single table, whether the members are occurrences or just lemmas. Not only does each of the individual lemmas need to be subject to all of the individual constraints (does the would-be normalizar want me to redundantly perform all the many constraints 9 times on 9 difffernt files), but even if that complicated waste (9 files) were implemented, it would not address the relation between the member (individual) and the lexeme (group). The lexeme AGALLIAW has an aorist occurrence JGALLIASEN but no present active occurrence. AGALLIAW is not an occurrence.  Yet in the selfjoin world AGALLIAW is a member of itself, and we must prove that each parsing factor has only one member. The only practical way with an SQL constraint is to put them in one file. Even if we had 9 different normalized files, we would then additionally need to join all their rows and all their morphological and lemmatic columns into one super file anyway. This would need to be done many times, once for each run of  each of the many constraints constraint. Alternatively, both the 9 separate files and the one permanent joint file could be maintained and coordinated redundantly with all their redundant rows. But given the choice between everything and everything plus duplicates, the logical part to ax from the system is the useless plus-duplicates, not the useful everything, as the normalizers would have it.
', 35);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'pronoun is subject of link verb. nominative non-pronoun is predicate nominative ', N'Tuesday, June 14, 2011
In the TCLEFT (this cleft), Leedy swaps the SUBJ and PN, making the pronoun the PN, in violation of the general convention that the pronoun is the subject in a link construction, but for the good reason here that the TCLFT-SUBJ-pronoun is subordinate by gender agreement to the subject. For example in the proleptic "AUTJ ESTIN J AGAPJ, J PISTIS UMWN", AUTJ conforms to the gender of AGAPJ just as in the predicate position AUTJ J AGAPJ.
I have already raised this issue in 2010 and 2009. But I did not supply any arguments spelling out the difficulties involved in implementing the swap.
Arguments for subject=pronoun.
	That is the usual pattern, as given in Wallace.
Arguments for pronoun=PN
	The pronouns take the PN gender. That looks wrong.
	The TIS construction makes TIS the PN.
	Generally in a PN-link construction, the subject is articular
		and the PN is anarthrous.

TIS ESTIN (occurring 50+ times) requires TIS to be PN because ESTIN is link, not existence, requiring the PN, but there is no other candidate for PN. The subject is a previous reference. TIS ESTIN (in relative interrogative or main interrogative) is not asserting that someone exists. It is asking to know the identity of someone previously referenced. With the TIS construction, there is no choice but to violate the pronoun-subject general rule.
However, it is not clear that the cogency of the TIS construction carries over to the this-cleft.
However, it is quite relevent to mention that even with the regular (nonTCLFT) prouns like TAUTJ that agrees with the "PN" gender, the practice is to make the pronoun subject! SO THIS PROBLEM/REFORM IS NOT CONFINED TO TCLFT.
Consider MT22:37 which gives the great commandment and then says:
AUTJ ESTJN J MAGALJ ...ENTOLJ.
Clearly the pronoun subject is the normal anaphoric subject, not proleptic. So clearly the articular ENTOLJ is PN and the gender-submissive AUTJ is the subject (becuse it refers to the prior entity that is being predicated.)  This is the evidence that the simple criterion of gender dominance can not settle the subject-PN question by itself!! This is the reason for caution in ramming through a major swap project to follow Leedy''s intuitive and meritorious but still questionable lead.  Of course the subject gender SHOULD dominate the PNJ gender, but this is cold evidence that it did not necessarily always do so in natural Koine.
', 36);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'why is the relative clause modifier of a substantival head adjectival, not subst', N'Theoretically, FG syntax could adopt a policy to make the RC modifier of the substantival head either attributive (like the adjective) or substantival (like the genitive or appositive). In fact, FG Syntax has no absolute policy. 99% of such modifier RC are attributive (report=''JR), but three of them are substantival (report=EPEX) because they are CONSIDERED primarily indefinite. 
See syntxprojlog.rtf 9Feb2012 for the proposal to make all modifier RCLAU Js and all modifier SCLAU/MCLAU/QCLAU Zs.

Virtually all participles may be replaced by a relative clause, but many relative clauses could not be replaced by participles. The relative clause is often equivalent to a participle, which is either attributive or substantival when modifying a substantival head. Genitive participles do not serve as a model for relative clauses because RC are almost never genitive. Appositive participles also do not serve as a model for relative clauses because participles are almost never appositive. Anarthrous concordant participles are always attributive. Articular concordant participles are likewise always second position attributives. The conclusion is that participles do not serve as a model for substantival RC. Instead, the example of the participles suggests that the common definite relative clause as modifier of the substantival head should definitely be attributive.

The epexegetical clause (either main or subordinator) is an example of an appositive-like substantival clause modifying a substantival head. It could be the model of a relative clause as an appositive-like substantival modifier. Most grammars are not FG, and the grammarian/modeler feels under no compulsion to address or decide the question of whether the definite modifier RC is attributive or substantival.

9Feb12 not really finished. see policy sqlnum=1078 and comment.
substantival heads with SCLAU/MCLAU modifiers do not usually have RCLAU modifiers also.
When they do, (e.g. JN18: 9) the RCLAU comes first.
This is the justification for taking the RCLAU as Js (analagous to the semi-substantival participial J2) and taking the SCLAU as substantival (like EPEX/APP).

', 37);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'outline numbering for TOC                                                       ', N'For 2-levels:
1 a
For multiple levels
I A 1 a (1)', 38);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'constructions show all members (not minimalist)                                 ', NULL, 39);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'negative constructions contain all negatives                                    ', NULL, 40);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'negative constructions try not to overlap negatives                             ', NULL, 41);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'verb simplexes only allow prepositional prefixes, unlike other classes          ', N'
SELECT lxprefix,prefix FROM parsedinfl WHERE lxclass=''V'' GROUP BY lxprefix,prefix
For example, APOREW and EUPOREW are different simplexes in GNTGC even though they obviously belong to the same simplex.
The first reason for this is that the augment of nonprepositional compounds goes on the prefix while the augment of the prepositional prefix goes on the simplex. This difference affects all the trunks and ptrunks and hence the classifications of the lexemes and simplexes. Such general simplexes over all prefixes would not fit in augtrunk. While this might not suit some people, the extra cost of integrating the few exceptions is not worth the trouble for me. I frankly suspect that even if it could be done, the added complexity would be a greater burden for the learner than the added benefit.


However, declensional lexemes allow other prefixes.
', 42);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'FGEGNT did not change Gramcord deponents to active or vice versa                ', N'The deponent has lemma ending in MAI while the active has lemma ending in W or MI (or possibly perfect or aorist like EIDON or OIDA). All lexemes with any active occurrences are active. The active determination of lexemes with no active forms in the NT is complex and may involve some subjectivity and intuition. I was satisfied with Gramcord''s decisions (and probably Bauer''s) and GNTGC did not change any deponents to active or viceversa (except for part of KREMANNUMI to KREMAMAI since the lexeme only had NT occurrences in the second form. This adherence to Gramcord active/depenent decisions contrasts with GNTGC''s departure from Gramcord passive/middle deponent decisions.

', 43);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'a deponent with some middle occurrence other than future must be a middle depone', NULL, 44);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'substantival siblings of same-grel are coordinated(conjuncts)even if asyndeton  ', N'substantival siblings of same-grel are coordinated with kaigrp>0 into conjuncts in coordinate constructions (kaigrp) even if asyndeton,  except grel=DD,GEN,EPEX.
see also syntxovervw.dbf and sqlnum=1344 and colnam.colnam=ASYND and policy.dbf
Note that a same-grel substantival sibling with kaigrp=0 is normally asyndeton, but not if grel=DD/GEN/EPEX
	because they do not require kaigrp>0', 45);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'avoiding head function component conversion                                     ', N'It is GNTGC report coding policy to avoid head component function conversions (hlxcat<>ehdfunc) (however 13% are converted)
It is preferable to apply the dependent directly to the head in its own default function.
See the list of licensed head funciont conversions in nondefault_ihus.dbf as enforced by sqlnum=1247
Note that most of them 
See list of five licensed head component function conversion policies (restrictions) in colnam.comment under colnam=''CONVRSION''
', 46);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'reverse attraction is denied                                                    ', NULL, 47);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'PNS policy for choosing whether a candidate is predicate complement or subject  ', N'Classifying attribute for why a word is coded as predicate complement of a link verb rather than subject.
gnt.pnsjust (with master lookup pnsjust.dbf)

Scope of gnt.pnsjust
The substantival predicate complements to which this policy apply are the 7 reports with report.reqpnsjust=R, namely PNS,PNSA,PNSM,PNSP,PNSPA,PAS,PNIS. (SELECT * from report where reqpnsjust=''R'') (SELECT * from report where grel=''PCS'' AND slinkv=''E'' AND rcase$''AN''). These include all predicate complements of a link verb whose default case is nominative or accusative. They exclude predicate genitives (report.rcase=G. report=PG,PGP) and participial predicate complements (report.rcase=''=''. report=''PCSP,PCSPP). PAS and PNIS are headed by infinitives and the other five are headed by finite verbs (hclass=f).
This sql shows the conditions (hclass, slinkv, caseder,artic

SELECT a.hclass,a.acfpair,a.grel,a.report,r.descr,r.slinkv,l.verbtype,a.caseder,r.rcase,r.artic,r.reqpnsjust,count(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,report r,gnt v,lexemev l  WHERE v.gntnum=a.hdptr AND v.lemma=l.lemma AND v.lexart=l.lexart AND a.pnsjust>'' '' AND a.report=r.report AND a.hdptr>0 GROUP BY a.hclass,a.acfpair,a.grel,a.report,r.descr,r.slinkv,a.caseder,r.rcase,l.verbtype,r.artic,r.reqpnsjust INTO CURSOR reports_requiring_predicate_complement_justification

Note specifically that this policy does not apply to object complements, adjectival predicate complements, predicate complements of non-link verbs, predicate genitives.

[This was the basis for the tocoutlin.dbf organization of colnam=PNSJUST]
1. classes with no pns. A personal pronoun, preposition, conjunction, interjection can can never be a predicate complement.
SELECT class FROM class WHERE NOT class in (SELECT class FROM gnt WHERE pnsjust>'' '' GROUP BY class)

2.1. pronominal pns of link verbs.  [pnsjust=i/4/o/t
In grammar books like Wallace it is stated that generic pronouns of a link verbs are subjects rather than predicate complements. However, in GNTGC (and in Leedy) only two thirds of the 13 generic pronouns with link verbs are subject while a third are substantival predicate complements. Pronominal PNS with link participles do not occur, and they are uncommon with link infinitives.

SELECT grel,count(*),ROUND(count(*)/2.35,0) as pct FROM gnt WHERE class=''o'' AND (pnsjust>'' '' OR report=''SUBJ'') AND hdptr in (sele a.gntnum FROM gnt a,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''e'') GROUP BY grel

2.1.1. Ten of the 23 generic pronouns (ALLJLWN, OPOIOS,  PJLIKOS, POIS, POSOS, POTAPOS, TADE, TJLIKOUTOS, TOIOSDE, TOSOUTOS) are not used as either subject or substantival predicate complement of a link verb (although they may be adjectival predicate complements, which cannot be confused with a subject). 
2.1.2. Five of the 23 generic pronouns (ALLOS, EKASTOS, ETEROS, OSOS, OSTIS)  are only used as subjects and one (O AUTOS) is only used as predicate commplement (pnsjust=O)
SELECT lemma,grel,count(*),ROUND(count(*)/2.35,0) as pct FROM gnt WHERE class=''o'' AND (pnsjust>'' '' OR report=''SUBJ'') AND hdptr in (sele a.gntnum FROM gnt a,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''e'') GROUP BY lemma,grel

2.1.3.1. Of the 7 generic pronouns that may be used either way, the most common predicate complement of a link verb (19%) is interrogative TIS, which defaults to predicate complement (pnsjust=i) except for three special exceptions where it must be subject (tisjust=T/E/S):
	2.1.3.1.1. TIS is subject if it has an adjectival predicate complement (tisjust=T)
	2.1.3.1.2. TIS is subject in very short clause where there is no other candidate to be subject of ESTIN (tisjust=E).
	2.1.3.1.3. TIS is subject if in the expression TI ESTIN EMOI KAI SOI (special case of the above) (tisjust=S)
2.1.3.2. The next most common generic pronoun PNS are demonstratives OUTOS/EKEINOS when they take a this-cleft (pnsjust=4).
	(Otherwise they default to subject.)
2.1.3.2. OIOS and TOIOUTOS are PNS if corelative with eachother (pnsjust=a) and subject if not.
2.1.3.3. OS and indefinite TIS also default to subject unless they are neuter with a first or second person subject  0% (pnsjust=o/t).

[This was the basis for the tocoutlin.dbf organization of colnam=PNSJUST]
3. non-pronominal pns (noun, adjective, article, verb, adverb, particle) can be used either way. (about two thirds subject and one third predicate complement)
SELECT class,grel,pnsjust,count(*),ROUND(count(*)/13.22,0) as pct FROM gnt WHERE class$''ABJNTfnp'' AND (pnsjust>'' '' OR report=''SUBJ'') AND hdptr in (sele a.gntnum FROM gnt a,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''e'') GROUP BY class,grel,pnsjust
SELECT grel,pnsjust,count(*),ROUND(count(*)/13.22,0) as pct FROM gnt WHERE class$''ABJNTfnp'' AND (pnsjust>'' '' OR report=''SUBJ'') AND hdptr in (sele a.gntnum FROM gnt a,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''e'') GROUP BY grel,pnsjust
SELECT grel,count(*),ROUND(count(*)/13.22,0) as pct FROM gnt WHERE class$''ABJNTfnp'' AND (pnsjust>'' '' OR report=''SUBJ'') AND hdptr in (sele a.gntnum FROM gnt a,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''e'') group BY grel

3.1 The most common factor that discriminates between subject and predicate complement here is the article.
45% of the anarthrous candidates are predicate complements, while only about 15% of the articular candidates are predicate complement.
SELECT grel,count(*),artp,ROUND(count(*)/13.22,0) as pct FROM gnt WHERE class$''ABJNTfnp'' AND (pnsjust>'' '' OR report=''SUBJ'') AND hdptr in (sele a.gntnum FROM gnt a,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=''e'') group BY grel,artp

3.2 (pns is not pronominal)
SELECT pnsjust,count(*),ROUND(count(*)/3.98,0) as pct FROM gnt WHERE pnsjust>'' '' AND class$''ABJNTfnp'' GROUP BY pnsjust

3.2.1. subject is articular and predicate nominative is anarthrous and not pronominal   21% (pnsjust=A)
		exception:
		3.2.1.1. positive conjunct of an interrogative PNS TIS in an EI-MJ coordinate construction  1% (pnsjust=C)
3.2.2. subject and PNS are both articular but subject comes first 4% (pnsjust=B)
3.2.3. subject is implicit 
		3.2.3.1	 finite and infinitive 22% (pnsjust=S)
		3.2.3.2. participial 7% (pnsjust=p)
3.2.4. subject is pronominal
		3.2.4.1. personal pronoun subjects (with first or second person link verbs) 12% (pnsjust=1/2)
		3.2.4.2. subject is generic pronoun. pns predicates (whether articular or not) 22% (pnsjust=R)
			3.2.4.2.1. additionally pronominal subject AUTOS is head of nominative pendent 3% (pnsjust=N)
3.2.5. subject is arthrous, not pronominal
		3.2.5.1. pns is anarthrous noun. subject is of class=f/n 1% (pnsjust=V)
		3.2.5.2. Both candidates are anarthrous. The first is subject and the second is predicate complement.  1% (pnsjust=g/=)
			exceptions
			3.2.5.2.1. subject is a named reference 0% (pnsjust=5)

		3.2.1.2. subject is anarthrous named individual and PNS may be articular  3% (pnsjust=I)
		3.2.1.3. subject anarthrous pronominal adjective like PAS (pronadj=q) 1% (pnsjust=J)


', 48);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'ax pedantic tables,columns without a clear interest and not used by FGEGNT      ', NULL, 49);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'order of partners and their function                                            ', N'
1. The general picture governing order of partners is dependent-independent for functional or category pairs :

,b.lxcat, b.dfunc, b.hfunc, a.lxcat.
This order governs the functional pairs: fpair,acfpair,grel,report.

2. When lexical and functional categories mix, as with use, the lexical category precedes.
(However dus and ihus are organized by their types, with lxcat first.)
Lxcat-first, then dfunc-hfunc is generally the method of organizing the more complex attributes such as
uspair, lxstructyp, threecat, fivecat.

3. parent child tables are organized in the opposite direction, e.g. pcfpair

4. In outlining (for example TOC), the more important precedes the less important.

5. In sectioning or tree diagrams, the order of words is reading-order.', 50);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'book notes: DEFINITIONS**                                                       ', N'fNote June 2005  I have revised my definitions:
phrase: any set of words in a sentence (period) organized on any principle.
term: a word or a unit marker (e.g. ellipse, title, fragment)
rank: number of terms above a term in the hierarchy
regent: any verb (finite, infinitive or participle) or unit marker
unit:  a regent and all its subordinate terms
level: number of units above a term (the unit''s level is its regent''s level)

section:  the terms of a unit not in any subunit.  A section is unilevel.  (clusion)
The sections partition the sentence/period. Every term is in one and only one section.
leader of a phrase: highest ranking term in a phrase (there can be more than one)
every section has one regent. every unit has one leading regent
head term (of a term, unit, section): immediate superior. note that the head of the unit/section is not in the unit/section

region: section led by a finite verb or an implicit to-be unit marker  (for nominal clause)
segment: section headed by participle or infinitive. 
fragment: section headed by a unit marker other than the implicit to-be.
every section is a region, a segment or a fragment.

clause: a region and its immediate subsegments.
A clause is led by a finite verb or a to-be marker and contains all its subordinate terms non contained in a subclause.
The term "clause" is ambiguous in the grammatical literature, and this ambiguity is seldom acknowledged.

division: a the maximum continuous (uninterrupted, undivided) string of words in a section.
(the division is bounded by level changes)
detatchment: a division not containing a regent.
Each section contains one or more divisions: one regent division and zero or more detachments.
Divisions, like sections but unlike units, form a partition of the sentence (period), with one and only one division per term.
A division may be a whole (undivided) section, but a divided section is multi-division, that is, it has proper divisions.

***********too hard
Frames, unlike sections, overlap and do not form a partition of the period.
master: a word other than a regent
region: a domain led by a regent. each period/sentence is a region
dependent/independent: having/not-having a superior (head)

master domain/frame: domain/frame led by a master
**************

subsection of a unit: a section in the unit with a lower level than the unit regent. The subsection is in the unit.
subsection of a section. a subsection in the unit formed by the section.  
The subsection is NOT in (part of) the section.  This is a potential for confusion.
subdivision: do not use this word because it would be confusing.

interruption (of a divided section):  a division of a subsection of the section 
	lying between the first and last word of the section.
The majority of subsections are not interruptions, but rather appended to the supersection, adjacent to it.
An interruption may be a divided subsection or a proper division.
The interruption is not IN the section, even though it is physically inside its boundaries.
The interrupted (super)section is divided into its regent division and its detachments.
Interruptions do not interrupt units because the interruption is still in the unit. It is a division of a section of the unit.
Interruption is a very common syntactical phenomenon and in itself does not constitute a rearrangement/disorder.

disruption (of a divided section): a division of the imediate superior section 
	lying between the first and last word of the section.
Disruptions that are detachments are coded in bold italics. that indicates one level above the indentation level.
Since each division can have only one superior section, the bold italics division belongs to that superior section.
A disrupted (divided) section has detachments. The disruption also disrupts the unit because the superior terms are physically inside the unit but not part of it.  If section A disrupts section B, section B interrupts section A.  Disruption is a very common syntactical phenomenon. Independent conjunctions and independent subjects are especially common disruptions.  Although the subunit is disrupted, the superior unit is merely interrupted, not disrupted.

Normally one line has one section and one section has one line, because undivided sections are the norm.
Indentation indicates the level and the hierarachical relation between two sections.
The superior section is the one with one less indentation level.
If a section lies between two sections with one superior level, the < > arrows point to the actual superior.
The great majority of subsections are not interruptions, but append to the beginning or end of the superior section.
In those cases, the unit is multiline and multilevel, but each section is unilevel with its own unilevel line.

However, intnerruptions and disruptions are common. They are signaled with brackets and bold-italic.
Thus, indentation, bracketing and bold-italics form the three normal methods of signaling subordination and level.
Normally, undivided interruptions are put in simple brackets, within the supersection.  Such a line is bilevel.
Brackets enclose whole interruptions(=divisions). The level of the bracketed division is one less than the line indentation.
If an interruption itself is a proper division of a disrupted seciton, each of its divisions are individually bracketed,
	and + signs are used to signal the resumptions of the subsection.
	aaa(bb+)cc(+ddd)    bb and ddd are divisions of the disrupted subsection.  cc is the disruption.
	aaa and cc are divisions of the interrupted supersection.  bb is the interruption.
	If bb had not existed, ddd would simply be an appended subsection, indented on another line with no brackets needed.
	aaacc
		ddd


The bracketing method is normally used when the interruptions are divisions of  unilevel units.

If interruptions are divisions of multilevel units, the interruptions are normally given indented lines, not bracketed.
Bold italics are only for detachments, not  for regent divisions,
In most of those cases, the interrupted supersection can have its own line for its regent division
	and the detachments of the supersection can be bold-italic disruptions of the subsection line.
		aaBBBccc
	ddd
	
	(aa+)bbb(+ccc)ddd
	
	There are two alternate options to represent interruptions and disruptions, 
		using lines, indentation, bold-italics, brackets and + continuation signs.
	aa,ccc are the proper divisions of the interrupted supersection.
	bbb,ddd are the proper divisions of the disrupted subsection. 
	ccc is the interruption. bbb is the disruption.
	(aa+)
	bbb(+ccc)ddd is an uncommon method for displaying the same relationship.


Split: the continuous set of terms that cause a section division.  The divided section alternates between proper divisions and splits. A split may contain more than one interruption or disruption.
The third kind of division that a split may contain is a break.  
Break: a foreign division, lying between two proper divisions of a section, which is not an interruption or disruption.
The break may be a peer of the divided section, or it may have some other relation.  
But it is not a subordinate or immediate superior of the secton''s unit.
I am unclear about a break.  It is a drastic rearrangement.


A region is defined by its regents and head
A unit is defined by its regent
A section is defined by its regent and level
A division is defined by its regent, level and maximized continuity

With respect to other divisions of a section:
All divisions are either MONOSOMIC (undivided section) or PROPER (a division of a divided section).


The most intense divisional relation is between the divisions of the section and the subsection.

All subsection SUBDIVISIONS fall into one of 3 categories with respect to its head SECTION
a. appendage  outside the supersection boundaries but adjacent
b. interruption  inside the supersection boundaries
c. outlyer (remote)  outside the supersection boundaries and not adjacent
These are exclusive categories because each subdivision has only one head section.
Note that these do not describe relations from subsections or to divisions.

All section DIVISOINS fall into one of 3 categories with respect to one of its SUBSECTIONS.
a. annex: outside the  subsection boundaries but adjacent
b. disruption, inside the subsection boundaries (probably must be adjacent)
c. outpost: outside the subsection boundaries but not adjacent
These are exclusive categories relative to one subsection.
However one division may play all three roles, just to different subsections.
Note that these do not describe relations from the subsection  or to or to superior divisions.
None of these 6 terms describes a relation between two divisions or two sections.
All 6 terms describe divisions. None of them describe sections.
However they do indirectly describe undivided sections.

The word detachment and master both mean non-regent. Nonverbal means nonregent or token.
Detachment is a master division.
Shouldn''t we free up the good word detachment for another use and just use the term master.

A term is a word or a token.  A word is always a term but a term is not always a word. There are three kinds of terms.
regent (verbal) word (finite or infinite)
regent (token) term
master word.

With respect to the line, the division may be
a. line level=indent level
b. superline level= one level higher than indent level (level # = indent level # - 1)
c. bracket level = one lower than indent level
d. double bracket level = two lower than indent level

postpositive interrupter is a significant division type.  It does not disrupt subsections, but it separates a subsection from its subsection so the UNIT is split

The (subsection) unit is divided even though all the sections of the unit are undivided.
However, even though postpositive interrupter is an important division type, it is a division-unit relation, not a division-subsection relation.
From the perspective of any subsection, the postpositive interrupter is just an annex.

A unit can be disrupted or broken even when its sections remain undivided.
This happens when a subordinate unit is separated from its immediate superior by a higher superior division or a foreign division.


Mingling occurs when the divided section is interrupted by a divided subsection and the interrupted 

Mingling occurs when a divided subsection interrupts a divided section and the section disrupts the subsection.  Both have proper divisions.
Mingling usually accompanies disruptions. (Note that  annex/outposts are not disruptions, and only involve interruption)
It is common for monosomic interruptions to occur without mingling.
It is even quite possible for a divided section and divided subsection to have no disruptions and hence no mingling.
It is less common for unmingled disruptions (monosomic disruptions) to occur, e.g. AUTON DEI GENESQAI
An annex/outpost/disruption may be monosomic or (interior or exterior) master or regent. there are 15 possibilities.

There are two kinds of appendages:  proximal and distal
proximal appendages are adjacent their superior annexes.
distal appendages are separated from their superior annexes only by subunits.
In other words, a continuous chain of  immediate subunits extends from the head section to the distal subsection.


Interruptions and disruptions are splits. A third kind of split is a 


There are four kinds of detachments (disruption/not, same/different line):
1. disruptions (both kinds may or may not involve mingling, the subsection is disrupted and the section is interrupted)
	a.	unmarked divisions of the section, on the same line with its regent division, that disrupt the subsegment
	b.	bold italic divisions of the section, on a different line from its regent division, that disrupt the subsegment
2. non-disrupting detachments (outposts)
	a.   unmarked divisions of the section, on the same line with its regent division, that does not disrupt its subsegments
	b.	bold italic divisions of the section, on a different line from its division, that does not disrupt the subsegment
	Why are non-disrupting bold italic detachments used?  
	a.	the section with its unilevel interruption would be too long for one line anyway
	b.	the interruption is multilevel
	
******

Kinds of subdivisions (divisions of subsections with respect to the head section)
(Note that all of these three words apply to divisions, not sections, although they may be undivided sections.)
1. monosomic, unilevel interruption.  ( ) usually (but possibly outposts)
2. monosomic, multilevel interruption. outposts usually
3. proper, unilevel interruption.  xx(  +)xx  (+  )xx
4. proper, multilevel interruption xxx(  +)x(( ))xx  (+  )xxx
5. monosomicappendages/annex/appendix.  new line.  the division of subsection lies outside the outside divisions of the section, but adjacent to one end
6. monosomic outlyers: xxx ( foreign)(+  ) the division of subsection lies outside the outside divisions of the section, and separated from either end
7. proper appendages/annex/appendix.  xx(  +)xx (+  )  the division of subsection lies outside the outside divisions of the section, but adjacent to one end
8. proper outlyers: xx(  +)xx (foreign)(+  ) the division of subsection lies outside the outside divisions of the section, and separated from either end
The foreign division in these pictures is most likely to be a superior disruption of the section (one level above the section, not a disrupting division of the section)


monosomic division = undivided section
proper division = part of a divided section
interruptions, appendages, outlyers are always divisions (proper or monosomic, not sections)
do not use the terms monosomic/proper, detachments, disruptions,  interruptions/appendages/outlyers for sections.
do not use the terms divided/undivided for divisions/interruptions/appendages/outlyers

note that just as not all superior detachments are disruptions,
so not all disruptions are detachments. in the phrase AUTON DEI GENESQAI, DEI is a monosomic disruption

outlyer: remote subdivision
The terms divided/undivided appendages/outlyers are totally illogical because sections, not divisions are divided
We could further specify that divided appendage is a division while undivided appendage is a section.
Divided outlyer is a division while undivided outlyer is a section.
This is OK for the section, but it is still totally illogical to call a division divided.
We could say appendage (undivided section) and appendage piece (division).  This is the most logical so far. But not good enough.
It still fails to address the undivided/divided interruption

An undivided section is a 
A division/interruption/appendage/outlyer of an undivided section is a complete division/interruption/appendage/outlyer
a division/interruption/appendage/outlyer of a divided section is an incomplete division/interruption/appendage/outlyer
An complete division is an undivided section.
A piece of a divided section is an incomplete division.
The main objection to this terminology is that it implies that the division itself is not complete (i.e. there is more to the division), which is untrue.
Maximized, absolute/relative
unified/ununified division
A unified division is the same as an undivided section
An PROPER division is the same as a piece of a divided section.
An IMPROPER/MAXIMUM/UNITARY/MONOSOMIC division is the same as an undivided section.


OR 
section (divided or not)
division (always undivided, proper or improper)
proper division (part of a divided section)
undivided section (= improper division)
a division is either a proper division or an undivided segment
This blurs the subset language which distinguishes between a set and an improper subset, which although equal to the set, is still a subset, not the set itself.
This enables the undivided division terminology
What about proper and unified/maximum divisions


division could mean proper subset of a section
segment could mean an undivided section
section could mean a segment or a set of divisions
region could mean a division or a segment.

REMOTE


A subsection is not part of a section.  A subdivision is not part of a division.  A subdivisoin is part of a subsection.

1. unmarked parts of the line (on the same line with its regent division)
2. disruptions: bold italic detachments that
Superior detatchments may either be disruptions or not.
The disruption divides (disrupts) the subsection.
However, detachments 


There are only three relations between sections and subsections:
(maybe we should be describing the relationship between sections and divisions of their immediate subsection



	undivided unmingled interruption
	divided unmingled interruption

	interruptions: one division of the section precedes the subsection and anoter division of the section follows the subsection
					mingling is a special case of interruption where the section also disrupts the subsection
					disruption does not cause mingling if the subsection is not disrupted (i.e. divided)
					unmingled disruption is a unilevel interruption whose line would be too long, or a multilevel disruption.
	appendage/annex/appendix: the secion and subsection are adjacent but not mingled
	
	outlyers/branches 

	attach should be the word for a distal appendage (one separated from its head section by a continuous chain of peer units)
	adjoin, extension,amplification,aggregation,expansion,amplification
*****************************
Old definitions before May 2005. now obsolete and incorrect


Constituent groups (clauses and phrases).
DEFINITION: Any PHRASE consists of a word and all its immediate and intermediate subordinates.
DEFINITION: The CLAUSE is any finite verb and all its subordinates. (it is a special type of phrase)
(Note: the finite verb may be the dummy verb supplied to organize the nominative clause).
Some grammarians accept this definition of a clause, some do not.  Most usually work in a verb eventually.
Some include phrases headed by non-finite verbs as clauses; some have other definitions.
The dictionary of grammatical terms (Trask) has a definition that is so obscure that a layman could understand it without special training.
The clause is fully contained in one sentence (one period). But its properties are more well defined than a those of a sentence, which may roll on for some time in Greek.  It is the best intermediate unit to identify.  

Each clause has only one head finite verb (the others are all at a lower level)
A conjunction of clauses is a clause-conjunciton. It is not a clause.
No other words in the clause have the head verb''s level. All are below it and subordinate to it.
Two finite verbs may be conjoined in a clause, but only at a lower level, not at the head level.
A dependent clause has a dependent conjunction reporting directly to its head verb.
A relative or interrogative clause has a relative or interrogative pronoun or adverb.
All other clauses besides dependent, relative and interrogative are independent.
It is possible for an independent clause, for example a direct discourse clause, to report to a higher clause.
Such a clause is independent, but still subordinate, not main.
', 51);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'what is hyperbation/prolepsis                                                   ', N'Hyperbation in syntax means a disruption in the normal order.

Cumberland College Bible Language Glossary
gives Acts 13 32-33 as its only example of prolepsis.
As I see it, this is not a very special construction.

A clear case of prolepsis is John 13:29.
', 52);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'syntax                                                                          ', N'Syntax describes 
1. normal word order
2. rearrangement of normal word order
3. the grammatical relations between words based on morphology and word order
4. the grouping of words into kinds of phrases based on grammatical relations
5. the grammatical relation between phrases and clauses based on grammatical signal markers
6. the study of word economy,  especially ellipsis, brachiology and conjunction

', 53);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'proximity principle (newer)                                                     ', N'Proximity Principle for guiding word grammar hierarchy:

In the primary syntactical hierarchical reporting system of the word grammar,
	on which the construction-frame-cut (unit and section and division) syntax groupings are based,
in case a word might either be made to report immediately to a  physically distal superior
	or to a proximal superior and thus intermediately to the distal superior
		because the the proximal superior reports to the distal superior, directly or indirectly,
then the word will be made to report to the proximal superior immediately
because either choice is legitimate
	and either superior is adequately reached either immediately or intermediately
	and the proximal choice simplifies the syntactical partitioning into group membership.
	
The key word here is simplification.  The sympler construction is better, all other things being equal.

SYNTAX has two main SIDES: the basic word HIERARCHY (word grammar) and the derivative GROUP (i.e. set/phrase/structure) membership in phrases with grammatical roles.
The principle is named proximity because it chooses the closer superior when it has a choice
because either is equally valid from the HIERARCHY SIDE of syntax
and proximity is SIMPLER ergo BETTER from the GROUP side of syntax.

The proximity principle is the deciding factor in many periods that determines the shape and reporting composition of the sections.
The proximity principle is often the one that decides the bilevel sharing dilemma.
However, I have one unresolved ambiguous practice problem: the subject of the circumstantial participle.
Often it appears that the subject of the main verb occurs first in the initial circumstantial participle,
and is more closely associated with the participle than its finite verb.
Nevertheless, I make the subject go with the main verb, often causing disruption and mingling,
on principle that nominative participles cannot have subjects.
This principle runs counter to the proximity principle and even to the grain of the syntax.
As usual, making distal superior the immediate superior exacts a big price in section mingling.


One effect of the proximity principle on the indentation format is to regularize the diagonal stairsteps and deepen the number of section levels.
', 54);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'WP section-indent principles                                                    ', N'Format principles on the WP document (wordpad is best) for sectioning, lining, indenting, bracketing, underlining, bolding, arrowing, plusing:  

The ideal is one-line per section and one section per line, with indents indicating the level and the immediate superior.
The test of the formatting adjusts to cases where the ideal cannot be met.

1. Put all the divisions, especially bracketed divisions, of a section on one line,  except possibly for bold-italic disruptions.
2. Make one line consist of one section, except for bold-italic disruptions and interruptions of unilevel sections.
3. The proximity principle
4. Make the head of a single-bracketed section be a line-level word on the same line as the bracket section
5. Make the head of a double-bracketed section be in the nearest single-bracketed section on the same line.
6. Put the superior of the line-level regent of an indented line (the one underlined word not in brackets) either
		as line-level (unbracketed, unbolded) word in a nearby line with one less indent level
		or as a bold-italic word in the same line.


Any word in any line falls into one of four level classes.
	a. line-level. the default. not in brackets. not bold-italic. may be underlined. word level = indent level
	b. disrupt/supersection level. bold-italic. not bracketed. belongs to a detachment of the immediate superior section. word level = indendent minus one.
	c. interrupt/subsection level. single brackets. inside the line-section unit.  word level = indent level plus one.
	d. bilevel innterrupt level. rare. double brackets. inside the line-section unit. word level = indent level plus two.
	
Three types of single bracketed (interrupt) divisions
	a. (no plus, underline)  a undivided interruption
	b. (plus, underline) a regent interruption of a divided subsection. has a matching detachment.
	c. (plus, no underline) a detaced interruption (detachment) of a divided subsection.
	The side of the brackets where the plus(es) occur tells the direction to expect additional divisions of the subsection.
	
	
Each section reports up exactly one level.
The section level equals the indent count plus the bracket count, if any, minus the bold-italic, if any.
The >< arrows represent the backward/forward direction of the superior in case of ambiguity.

The rift.
Indent levels are like hills. The lower the indent level number, the higher the level.
You can see a big hill behind a little hill, but not vice versa.
Normally the superior section should be "visible" to the line of sight.
This leaves a maximum of three places to search for the superior: up, down and to a bold-italic within the line.
In case of up-down ambiguity (not using punctuation) the < > arrows decide.
In the case of a rift, the line of sight is lost.  The section reports to an immediate superior 
	that is on the other side of a more important mutual superior.
A rift will be apparent because there is no other one-level-up candidate in sight.

Parentheses.
The parenthesis sign is the square bracket [ ].
The parenthesis is used on a clause which breaks the normal hierarchical or paratactic connection between two sections.
A parenthesis is an independent rift.




', 55);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'mingling                                                                        ', N'Mingling. a detachment of the superior section, the disruption, lies physically between two divisions of its inferior section,
AND a division of the subordinate section, the interruption, lies physically between two divisions of the superior section.

This is like a definition.
A standard CS grammar term is tangling.
What is its relation to gapping and interruption?
', 56);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'1st pers parenthesis discourse                                                  ', N'There is something different about discourse in which a person quotes himself in the present tense.

Is "I say unto you" a discourse controling verb or a parenthesis.
One objective piece of evidence is UBS capitalization.
UBS does normally capitalizes the forst word of the quote.
However, UBS never capitalizes the first word after "I say to you"
', 57);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'proximity exception                                                             ', N'Proximity exception: principle for deciding word grammar primary hierarchy
(this is an exception to the more general proximity principle)

In the case of the initial circumstantial participle (preceding the main verb)
where, as frequently occurs, the nominative subject  construction of the finite verb precedes the end of the circumstantial section,
	the subject construction is made to report directly  to the verb, and is never made part of the circumstantial participle,
	even though it is closer to the circumstantial particple and agrees with it in number, gender and case.
And furthermore, other frames that are adjacent to the subject, such as prepositional phrases, 
	that could be considered part of the finite or participial section,
	may also be included in the finite section, rather than the participial section,
	even though they are before to the participial section.

In the case of ambiguous frames lying between the circumstantial section and its immediate superior finite section,
	the first preference will go toward reducing the number of divisions,
	and the second preference will go in favor of the higher level finite section, if no issue of reducing the count of divisions occurs.
	In this case, we see an influence of the derivative GROUP aspect of syntax influencing the primary HIERARCHY aspect.
	
If the direct object or indirect object (arguments) apply ambiguously to the initial circumstantial participle and its finite verb,
	the preference will be given to the finite verb, as in the case of the subject, 
	overriding the proximity principle and the goal of reducing the number of divisions.
	
	', 58);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'prox excep RECONSIDERED major                                                   ', N'
The large majority of multisection sentences start with the independent section and append or extend monosomic subsections.
The next most common intersection syntax is interruption.
The third most common intersection syntax is disruption of the opening subsection by the independent conjunction or subject in the circumstantial section.
The disruption is harsher than the interruption because it divides the unit, not just the section.
I could relax the requirement that circumstantial participles not have subjects.
What representations options do I have to reduce the harshneshness of the disruption?
At this point it is just a wish, but no other idea except the circumstantial subject.
Well here is another: the sentence conjunction can report to the initial subordinate regent because it always reports to regent number 1.
Immediately I have my doubts because independent conjunctions are almost identical to coordinating conjunctions of independent units.
This starts to breach a whold realm of coordinating rules and ideas, primarily the equal class of the coordinated members.
Clearly here we are fuzzing word hierarchy between the initial subordinate regent and the independent regent. 
The initial regent is obviously subordinate.
But the independent conjunction applies to the period as a whole.
But the independent conjunciton reports to the FIRST regent, AS A KIND OF REPRESENTATIVE OF THE WHOLE PERIOD.
So now we have TWO FIRST REGENTS in the period: the independent regent and the initial regent, both performing a leader function.
I do not like it a bit.  It represents a major confusion.
The independent unit needs one clearcut lead regent. And anything that represents the whole unit needs to report to THAT regent.
Can we engage in a kind of verbal obfuscation with two kinds of reporting hierarchy or a group reporting:
	the independent conjunction/subject reports to the independent regent hierarchically,
	but phrasally and medially it reports to the initial regent.
The idea I am angling at here is: can we build some kind of buffer/filter 
	between the original word hierarchy and the derivative word grouping, the two main sides of syntax?
So far I have made the derivation mechanically immediate.  Word hierarchy determines section membership absolutely and immediately.
Frankly, this is a more promising line of thinking than tampering with the word hierarchy to achieve some desirable effect on sectioning, which is revolting.
The disconnect I am contemplating is that, yes, hierarchically the independent conjunction reports to the independent regent,
	and in that sense it is an alien within the confines of the initial subsection, 
	BUT IT IS STILL A MEMBER OF THAT INITIAL SUBSECTION ANYWAY: 
	HIERARCHY DOES NOT IMMEDIATELY EQUATE TO SECTION MEMBERSHIP. (proposal only, not adopted principle)
	
This proposal itself is very messy and would entail additional "clarifying" symbolic structure.
Right now the whole system has an elegant simplicity, which simplifies the representation.
The regent of each section is underlined.  Generally there is a one-to-one relation between lines and appended or expanded monosomic sections.
The most common garden-variety complexity is the bracketed interruption.
 In all these sections, the regent leads and reports hierarchically to some word in the superior section, which is explicitly identified.
 In otherwords, the implicit word hierarchy is easy to deduce from the explicit section representation.
 
 I am angling toward a different use of the bold-italic: that its section membership differs from its hierarchical reporting.
 Of course this still must pertain only to master divisions, not regent divisions.
 The brackets (along with the line-end carriage returns) could become more absolute as section boundaries.
Bold-italics could be used inside brackets.
Bold italics could signal SECTION TRANSFER (belonging to a subsection while reporting to a supersection)
The next obvious question is, how much besides independent conjunctions and should be included in the transfers,
or how should the master annexes that are non-transfer be symbolically differentiated from the transfers?


The pattern of putting the independent conjunction and the finite subjuct inside the initial subordinate section, either dependent or circumstantial,
is ubiquitous.  This extends to the direct object or other elements.  I call it disruption.

Throughout my entire practice of word hierarchy', 59);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'representing mingling cases AC                                                  ', N'It may be true that mingling cannot be represented without + or bold-italic
It seems that it must have + or bold-italic (transfer)

1:2 is represented as two continued interlocking sections (four + lines). It is master mingling.
but complicated by the fact that the interrupted section also has its own bilevel interruption besides the disruption

In 1:10, the bold-italic level is not mingled. But levels 1 and 2 on line 1 are mingled (master) 
They are represented by + and by two sets of brackets. Both sections are short.
The master mingling could be represented with 4 lines and 4+.


1:17 is a regent mingling.  Both the disruption and the interruption are regents.
This one is so short that it is easy to put it on one line with 2+, rather than on 4 lines with 4 +.

1:22-23  mingling. the interruption is regent, but the disruption is master.  
the same section is interrupted twice and the second one is tri-level.
Unlike the first three, this one can be represented with bold-italic and NO +.
The reason is that the disrupted subsection reports to a remote regent division of its head section.
This permits the two divisions of the disrupted subsection to be represented at line-level, rather than at bracket level.
Although the mingling can be represented with 4 lines and 4 +
	the 4 divisions are all short, and it looks simpler to represent them on one line with no brackets and no +
	
The main issue here is that the master annexes are neither subject nor independent conjunction.
Therefore they are not LOGICAL candidates for transfer from the head sectoin to the subsection.

If we want to institute transfers,
	this leaves us with a representational dilemma:
	how do we distinguish between master annexes that are transfers and ones that are not (e.g. in this case)

2: 5 the very simplest type of mingling.  both disruption and interruption are master.
Since the disruption is the short independent conjunciton, it can be represented with bold-italics and no plus, 2 lines.
It could be on one line with two pairs of perentheses and 2+, two lines and 1 symbol is better than 4 symbols.


2:9 is a mingling, represented most simply with the bold-italic master disruption.
	It could alternatively be represented with 4 brackets and 2+ or even 3 lines and 4+.
	
2:22 although complicated, this period has no mingling.  It has a topic-substitution and 3 interruptions in the section, and the first one is trilevel.
It is further complicated by a question of bilevel sharing of the focal D.O TOUTON.
In this case, making TOUTON D.O. of the finite clause simplifies the structure by one line.

2:30 is the simple transfer type of mingling, best represented with no extra brackets, lines or +.
2:33 same as 2:30
2:44 same as 2:30
2:46 same as 2:30
3:4 same as 2:30
3:11 same as 2:30
3:26 same as 2:30 but also containing a non-transfer annex
4:1 same as 2:30
4:13 same as 2:30
4:32 is rather different because besides having a disruption and an interruption, the interruption is itself interrupted.
5:5 same as 2:30
7:21 same as 2:30
7:27 same as 2:30
7:32 same as 2:30
7:60 same as 2:30
8:4 same as 2:30
8:7 same as 2:30
8:16 split periphrastic section
8:20 split infinitive discourse
9:8 same as 2:30 twice



COMPREHENSIVE CONCLUSION
Counting the symbols and extra lines as interventions, I prefer the representation with the least interventions in every case.

COMPREHENSIVE CONCLUSION 2
Since the transfer and non-transfer mingling are generally identical except for the disrupt type and both must be represented,
	the gain from making a symbolic distinction between the two is definitely not valuable enough
	to make a complex filter between the two main syntax branches of hierarchy and its derivative phrase membership.
', 60);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'implied EINAI                                                                   ', N'
Sentences with two accusatives can often function with the same meaning with or without EINAI.
The object complement construction is virtually interchangeable with the EINAI construction and predicate accusative.



James 2:5 Listen, my beloved brethren: did not God CHOOSE the poor of this world (to be) rich in faith and heirs of the kingdom which He promised to those who love Him?
(NASB inserts TO BE, but KJ does not)

Ephesians 1:4 just as He CHOSE us in Him before the foundation of the world, that we would be holy and blameless before In love.

In James 2:5, "poor," "rich" and "heirs" could be D.O. of "choose" or object complement.  The conjunction 2 and 3, but not 1.
So "poor" is D.O. and "rich and heirs" is object complement.  If they had two conjunctions, they would all be D.O.
Inserting EINAI would not change the meaning at all.  "rich" and "heirs" would just change grammatical labels to predicate accusative,
	(analogous to predicate nominative for ESTIN), but for infinitive EINAI.
Ephesians 1:4 also has three accusatives with "Chose:"  "us," "holy" and "blameless."  The last two are predicate accusatives because they are separated from the "accusative subject" by EINAI.
If EINAI were removed, the sentence would mean the same thing and its structure would be like James 2:5.


', 61);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'the 3 egeneto''s                                                                 ', N'Most EGENETO (KAI/DE) are 

*ordinary 139
*infinitive 14	mostly Acts
*finite no kai	29  mostly Luke
*finite kai		13  mostly Luke (this syntax is non-English)
The finite EGENETO predominantly use EN, often with its own infinitive.


a. first section of the period 
b. immediately control a temporal phrase, most commonly EN
	which may govern an OP or an infinitive.
c. taking the main object:
	1.  infinitive without KAI  LK 17:11
	2. finite clause LK 17:14
	3. infinitive with KAI LK 17:11
	
	meaning simply happened LK 17:26, 17
	(but these are instructive as they look a lot like 2 above.
	
	', 62);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'D.O. is gray, deponent/pas/mid                                                  ', N'Both transitivity and deponency are fluid and approximate classificaitons.

The majority of deponents are middle (fut/aor), whether transitive or intransitive.
The majority of deponents are intransitive, whether middle or passive.
Almost all passive deponents are intransitive and almost all transitive deponents are middle (converse).



APOKRINOMAI is middle AND passive.
CAIRW is passive deponent in aorist but active in present. (only one of this kind)
ERCOMAI and GINOMAI (deponents?) have active forms, but not present.



FOBEOMAI (most common), ENTREPOMAI, ZJMIOOMAI are the only 3 passive transitive verbs I have found.
ZJMIOOMAI and ENTREPOMAI are not a real depenent bacause they occur in active form (so does FOBEOMAI in Greek)


PROSTIQJMI is intransitive in the active and transitive in the middle and also has a passive!


The line between transitive and intransitive is VERY gray.
(essentially?) intransitive verbs often take the accusative of specification(general reference) and thus look like transitive verbs.
(essentailly?) transitive verbs frequently omit the D.O. (by ellipsis) and thus look like intransitive verbs.
Since there is a sliding scale, rather than two neat classes,
	some verbs like ZJMIOOMAI hover exactly between transitive and intransitive and could be classed either way.
If we wanted to, for consistency sake, we could say that all accusatives of passive forms are merely accusatives of specification, not D.O.


(Oct 2007)
I wanted to classify deponents (pass/mid) in ptrunk. I do not accept gramcord''s classification, but I do not have an objective test for differentiation myself. (unfinished)
The words for put on/dress ENDUW/EKDUW/PERIBALLW/PERIZWNUMI/AMFIENNUMI/AMFIEZW/AMFIBALLW have a special confusion in GRAMCORD.
First, there are no passive aorist/fut forms (DUQ, ZWQ, BLJ), although the pres/imperf/perf M/P forms are ambiguous.
GRAMCORD IS INCONSISTENT WITH ENDUSASQAI in the ambiguous tenses. 
Sometimes they make it M and sometimes P. I changed them all to M.


 
 Also double-accusative verbs of dressing retain one accusative object in the passive form.
 Thus they look like a passive transitive deponent.
 
 Thus we see that neither voice nor accusative object (or lack thereof) is a reliable guide to the transitivity of a verb
   in a particular occurance.  Transitivity comes from an examination of all the occurances.
   

SELECT * from gnt WHERE report=''DO '' INTO CURSOR temp1
SELECT * from gnt WHERE gntnum in (sele hdptr FROM temp1) INTO CURSOR temp2
BROWSE LAST FOR voic=''P''

SELECT lemma,count(*),count(distinct voic) as v,MIN(voic),MAX(voic) FROM gnt WHERE gramclas=''V'' GROUP BY lemma HAVING MIN(voic)<MAX(voic) INTO CURSOR temp11
', 63);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'deponent                                                                        ', N'lemma
some active	1393	25305		91		1169	749  (525) of these are ginomai and arcw)
no active		467	2800		158	658	579
col 1=count of lemmas
col 2=count of occurances
col 3=count of lemmaes with middle fut/aor
col 3=count of occurrances with middle fut/aor
because fut/aor are the only true distinguishers between middle and passive.

removing ginomai and arcw we have:
225/(225+579)=72% of  middle aorist come from potential deponents which have 25% of the verbs and 10% of the occurrances.
Really only 2203 of the 2800 potential are even considered deponent.
The middle is erroneously considered midway between active and passive voice,
	and even closer to passive than active because the passive and active are identical in 4 of the 6 tenses.
Deponenents are erroneously considered as middle/passive forms with active meanings.
Actually "middle" should be called self-referential active as opposed to regular active.
And deponents are not using voice in a different way from non-deponents.

Deponents
1. Transitive	middle is active and passive is true passive  (we do not have passive deponents used in an active way)
2. Intransitive
	a. middle
	b. passive (formally intransitive in English, but formally passive in Greek)
	
', 64);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'clausal - rhematic section                                                      ', N'clausal
adj : of or relating to or functioning as a clause; "clausal structure"

Clausula/ clausule
', 65);

INSERT INTO [policy] ([DESCR], [COMMENT], [PRK1POL]) VALUES (N'verb over conj justification                                                    ', N'KAI must be subordinate, not superior.
Coordinate Conjunctions must be subordinate to the lead member of the coordinate construction.
Otherwise you get a non-hierarchical relation beweeen conjunction members and shared subordinates,
	if the shared subordinate reports to the conjunction as the representative of the group.
That kind of relationship between the adjective and its heads would be parallel, which is rediculous.
KAI is a binary operator, not a group operator.

The dependent conjunction must be subordinate because the independent conjunction is.
Since independent conjunctions must be subordinate to verbs, it is consistent for dependent conjunctions to be subordinate to their verbs.
Since the dependent conjunction must belong to the superior section if it is not subordinate to its verb, it would be separated from its natural home (the line people expect to see it in)
A crushing argument against making subordinate conjunctions the superiors of verbs is that both GAR and OTI are sometimes interchangeable as subordinate/coordinate conjunctions.

The Preposition must be superior to the OP.
The grammatical role (report) of the verb toward its superior is always the same as that of the phrase it heads.
This is different from OP whose grammatical role is OP.
The case etc of the OP would conflict with the grammatical role (report) of the PP, which is coded with the preposition, which heads the PP.
This conflict is awkward for prepositional infinitives which are both section heads and OP,
	because there the OP acts like a subordinating conjunction.
However, there is no problem making a participle an OP. So making the infinitive OP is consistent.
The preposition could be subordinated to the OP to make the subordination parallel to the verb-subordinating-conjunciton relationship.
However that would be very awkward. The PP has many functions that do not belong to the OP by itself.
For example a PP may play the subject, yet the OP is genitive. A genitiive subject of a finite verb is confusing.
The PP role can be codified better with the preposition. 
This is true in spite of the fact that the preposition is sometimes optional (e.g. EN with the instrumental OP).
Frequently the PP functions as an embedded adjective. The dative OP by itself is not adjectival.
The PP function label goes better with the preposition than with the OP.

As a compromise to make the line look natural and keep the preposition with the PP, the infinitival preposition can be put down in the infinitive line as a superior (bold ital) detatchment.', 66);

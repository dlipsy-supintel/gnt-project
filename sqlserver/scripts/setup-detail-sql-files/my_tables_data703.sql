INSERT INTO [rep_decision_tree] ([DESCR], [COMMENT], [RDTID]) VALUES (N'the syntactical/lexical discriminators between acfpair=RV and Js                ', N'acfpair
	RV						Js
	a.class=p				a.class=any class but C
	b.class=poJ			b.class=any class but nNOC
	b is anarthrous		b may be  articular
SELECT b.acfpair,a.class,b.class,COUNT(*),b.art FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.dfunc=''J'' AND a.lxcat=''V'' AND b.class$''poJ'' GROUP BY b.acfpair,a.class,b.class,b.art INTO CURSOR temp2

class=poJ class=R: class<>poj r
class=fnp class=V: class<>fnp class=v																								decided		ambiguities not limited to combos:
1. all acfpair=Js/RV are Js if a.lxclass<>V because RV are verbal head (repdfunc=V for acfpair=RV)								a<>V->Js		f/n/pX	
2. all acfpair=Js/RV are Js if b.class<>poJ because RV only have poJ dependents (sqlnum=1864)								b<>poJ->Js	f/n/p-p/o/J
3. all acfpair=Js/RV are Js if b is articular because RV are anarthrous	(artic=N for acfpair=RV)									articular->Js	anarthrous f/n/p-p/o/J
4. all acfpair=Js/RV are RV if b.class=p and b is anarthrous because anarthrous participles are only attrib to noun/adjectives	f/n/p-p->RV	anarthrous f/n/p-o/J
5. all acfpair=Js/RV are RV if a.class=f/n and b.class$''poJ'' because class=f/n only permit article and OU as attributives		f/n-poJ->RV	anarthrous po,pJ


6. all acfpair=Js/RV with po are  Js if verbtype is non link and RV if verbtype is link. (sqlnum=1862)								po->RV if predtype=e, ->Js if predtype<>e
7. all acfpair=Js/RV with pJ are  Js if pronadj=quantitiative or numeric but RV if not. (also Js mostly predpos, RV never)			pJ->RV if pronadj<>pn, ->Js if pronadj=pn

1. all class=f/n heads of all poJ dependents are participial, not finite or infinitive. Therefore restrict view to pp,po,pJ combos
2. all pp combos are articular when attributive and anarthrous when predicate. Therefore restrict view to anarthrous po,pJ
 
SELECT b.acfpair,a.class,b.class,COUNT(*),b.art FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair$''Js,RV'' AND a.lxcat=''V'' AND b.class$''poJ'' GROUP BY b.acfpair,a.class,b.class,b.art INTO CURSOR temp1
1. most attributive and all po have nonlink participles, and most pred and all po have link participles. Therefore restrict to pJ.

 	
	SELECT b.acfpair,b.class,COUNT(*),b.art FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair$''Js,RV'' AND a.lxcat=''V'' AND b.class$''poJ'' GROUP BY b.acfpair,b.class,b.art
All attributive participial heads have articular dependents, not predicate, but all predicate dependents are anarthrous.
All participial attributives are articular and all participial predicate adjectives are anarthrous. Therefore RV/JS are defined for participial  by the article.

	SELECT b.acfpair,b.class,COUNT(*),b.art FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair$''Js,RV'' AND a.lxcat=''V'' AND b.class$''oJ'' GROUP BY b.acfpair,b.class,b.art

All verb heads of attributive class=Jop are participles. Therefore class=f/n to not have participial heads.

	SELECT b.acfpair,b.class,COUNT(*),b.art FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair$''Js,RV'' AND a.class=''p'' AND b.class$''oJ'' GROUP BY b.acfpair,b.class,b.art
', 1);

INSERT INTO [rep_decision_tree] ([DESCR], [COMMENT], [RDTID]) VALUES (N'OCIR,CIROB,JPA oblique participles, concordant with proximal or secondary head  ', N'(15Mar12 while this decision tree seems definitive, it is of no actual use between CIROB and OCIR because all of both have octhanptr=sib)
CIROB circumstantial participle, obliq, octhanptr<>sib 
OCIR circumstantial participle, obliq, octhanptr<>sib                                   JPA anarthrous attrib participl to artic hdw (asmpos=8)       
sqlnum=1047 use_JPA_not_OCIR_for_passive_with_articular_head 

			acfpair	rcase sartic	hclass
CIROB		BV		C				fp
OCIR		BV		C				fpn
JPA		Js		*		Y		NJ


The accordance head is either proximal (JPA) or secondary (CIROB/OCIR)

class of accordance head
N-articular->JPA
O/o-anarthrous->OCIR/CIROB
J-articular and passive participle->JPA
J-active/middle->OCIR



SELECT b.class,b.lemma,a.report,b.art,b.artp,b.case,b.gend,a.voic,a.class,a.case,b.gntnum,b.bkchapvers from gnt a,gnt b where (a.report=''OCIR'' OR a.report=''CIROB'') AND a.octhanptr=b.gntnum;
	union SELECT b.class,b.lemma,a.report,b.art,b.artp,b.case,b.gend,a.voic,a.class,a.case,b.gntnum,b.bkchapvers from gnt a,gnt b where a.report=''JPA'' AND a.hdptr=b.gntnum;
	 INTO CURSOR ocirhead

Generally the criterion for decision between JPA and OCIR/CIROB is the articular head.
articular N/J->JPA
anarthrous pronoun->CIROB/OCIR.
The only exception is where the articular head has the predicate position pronoun (MK 16:14)
The criterion for OCIR over CIROB is octhanptr=sib.
This is just like the regular OC.

The reason for sqlnum=1047 is to distinguish between JPA and OCIR for the adjective head in MK 16:14.
However the decision to use passive as the criterion is flawed. The criterion should be that the articular head should default to JPA unless it has the JPPR sib.

The real sqlnum=1047 should be:
SELECT a.* from gnt a,gnt b WHERE a.hdptr=b.hdptr AND a.report=''JPA'' AND b.report=''JPPR''
', 2);

INSERT INTO [rep_decision_tree] ([DESCR], [COMMENT], [RDTID]) VALUES (N'EVER AN/EAN                                                                     ', N'
AN/EAN generalizing dependent
1. report=EVERO (Bj) if head.class=o, regardless of head.dfunc (dfunc=B/J/S)
2. report=EVERK (Bc) if head.dfunc=C, regardless of head class (class=B/C/M)
3. report=EVERB (Bb) if head.dfunc=B, regardless of head class (class=B/C)

Mostly AN/EAN modifier relative pronouns or subordinators, but also adverbial WS or KAI occasionally.


SELECT b.report,a.class,a.acfpair,a.lemma,b.lemma,count(*),MIN(b.gntnum) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''EVER'' GROUP BY b.report,a.class,a.acfpair,a.lemma,b.lemma

Note that although most relative pronouns are used substantivally, some are adjectival or adverbial, and the default function is adjectival. So it is consistent to make acfpair=Bj for all AN/EAN modifying the pronouns.
', 3);

INSERT INTO [rep_decision_tree] ([DESCR], [COMMENT], [RDTID]) VALUES (N'difference between infinitival grel=ID/NC                                       ', N'DOCEW is the only head lemma (discourse control lemma) that is shared between infinitival indirect discourse and infinitival objects (grel=ID/NOBJ).
Otherwise the two infinitival object grammatical relations (discourse and non)
	are distinguished/determined/licensed by their head verbs in hlemrepsem.dbf.
DOCEW has two different constructions based on the two meaningso of DOKEW: seem and think,
	and the two constructions are syntactically the same.
1. NOBJ: he seems to be
2. IDN: he thinks he is

SELECT a.lemma,COUNT(*),MIN(b.grel+b.report),MAX(b.grel+b.report) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''n'' AND b.grel$''NC   ,ID   '' GROUP BY a.lemma HAVING COUNT(distinct b.grel)>1



SELECT a.lemma,COUNT(*),MIN(b.grel+b.report),MAX(b.grel+b.report) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''n'' AND b.grel$''NC   ,ID   '' GROUP BY a.lemma HAVING COUNT(distinct b.report)>1 into cursor verbs_taking_2_ID_NC_reports
', 4);

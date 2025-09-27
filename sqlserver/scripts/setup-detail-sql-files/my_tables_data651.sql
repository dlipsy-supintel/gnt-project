INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'CLASA', N'substantive article in somegrp but not in mengrp                                ', N'A           ', N'NPfp        ', N' ', N' ', N'*    ', NULL, 235, 29);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'CLASO', N'rel pronoun => demonstrative before DE in somegrp not mengrp                    ', N'o           ', N'f           ', N'S', N' ', N'*    ', NULL, 1, 0);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'CNTRI', N'substantive article, nx wd=de indefinite de=conj nx=K                           ', N'BN          ', N'Pf          ', N' ', N' ', N'*    ', NULL, 1, 0);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'CNTRA', N'substantive article before gen not agreeing, =thing(s) autos                    ', N'A           ', N'f           ', N'S', N' ', N'*    ', N'The meaning is "the one" or "the things" or "he/she", not "some"
phras=SOME4 is 
	1. a substantive article 
	2. followed by a genitive (article or noun)
	3. that does not agree in case-numb-gend
	4. they have the same somegrp and are adjacent

sqlnum=129

If the article is gen, the following word must differ in numb or gend.
If the article is not gen, the following genitive word may agree in numb and gend.

Note that the somegrp pair is not related in any necessary way by hdptr hierarchy.
The relation is text order adjacency, not hierarchy

The phras name SOME4 merely follows the somegrp conventions. Otherwise it is a misnomer.


*********************************************************************************
phras=SOME2 is used for an isolated (non-contrasted) O DE or OS DE (no MEN), meaning indefinite SOME
1. substantive article
2. somegrp>0 and mengrp=0
3. plural
4. physical next word (gntnum2+1)
	a. word=DE
	b. has same somegrp
	b. gramclas=T (distinguishes it from SOME3)
	c. report=K (distinguishes it from SOME3)

********************
old
report=SOME2 is used for an isolated (non-contrasted) O DE or OS DE (no MEN), meaning SOME.
It is usually plural.

isolated (noncontrasted) O DE or OS DE may also mean definite HE (phras=SOME3)
The difference is determined by context.

SOME1 may also be used in a MEN contrast.

Rules for report=SOME2
1. word=''DE ''
2. somegrp>0

3. the preceding record has (this is not the superior word):
	a. the same somegrp
	c. phras=SOME1
	(the fact that SOME1 has lemma=OS or gramclas=A is verified elsewhere)

sqlnum=125

somegrp gntnum2	Word  lemma gramclas	report	phras
10			500		OI		-			A		SUBJ		SOME1
10			501		DE		DE			T		SOME2	-

********************************************************************
The meaning is definite "the one" or "the things" or "he/she", not "some", indefinite.
It is a PRONOUN function.

phras=SOME3
	1. gramclas=''A'' (substantive)
	2. report=SUBJ
	3. the sequential following adjacent row (gntnum2+1)
		a. has same somegrp
		b. word=DE
		c. gramclas=C (distinguishes it formally from SOME2)
		c. report=ICONJ (distinguishes it from SOME2)

sqlnum=128

Note that the somegrp pair is not related in any  way by hdptr hierarchy.
The relation is text order adjacency, not hierarchy

The phras name SOME3 merely follows the somegrp conventions. Otherwise it is a misnomer.

Special care is taken to distinguish the isolated INDEFINITE SOME1-SOME2 from the DEFINITE SOME3
they are both uncontrasted substantive article followed by word=DE.
The difference is semantic (THEY/SOME) not structural.

If the article is singular, it must be SOME1 (definite).
However, the difference in the plural number might be semantic contextual.
Even if the plural "pronoun" appears to refer to all of the antecedent, the antecedent may be indefinite enough
	that it would not change the meaning if it only referred to some of them.
Although it could be translated so, that would be overboard.




', 12, 1);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'CNTRO', N'substantive article/who, nxt wd=de/men indefinite "som nx=men                   ', N'o           ', N'fp          ', N'S', N' ', N'*    ', N'phras=SOME1
	1. gramclas=A or lemma=OS
	2. somegrp>0 and mengrp>0
	3. the next text word (gntnum2+1)
		a. report=MEN
		b. word=MEN/DE
		c. same mengrp,somegrp

(interestingly, so far (13 cases) all the plurals are articular and all the singular are pronomial)
(1 exception)
', 17, 2);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'CNTRX', N'substantive (non-article) contrastant in somegrp in mengrp                      ', N'JNOPfpoM    ', N'NPfpn       ', N' ', N' ', N'*    ', NULL, 67, 8);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'DEM  ', N'rel pronoun => demonstrative to make the clause independent                     ', N'o           ', N'JPNf        ', N' ', N'T', N'*    ', N'phras2=DEM turns a relative pronoun into a demonstrative (EKEINOS) if the editor has put the period immediately before the RP
	so that it cannot function as an RP because the natural matrix verb of the RP must be independent
	instead of serving as the usual RCLAU 
	because there is no natural head (matrix clause) to be above that RP matrix verb.
	
SELECT isrn,* FROM gnt WHERE phras2=''DEM''
SELECT a.phras2,COUNT(*),SUM(IIF(rptr>0,1,0)) as rptrcnt,a.marker,a.periodcmpl,MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp=''R'' GROUP BY a.phras2,a.marker,a.periodcmpl


phras2=DEM is used in sqlnum=165 to substitute for the requirement that lemma=OS have phras2=RP.
	essentially, it converts the relative pronoun into a demonstrative,
	and the clause in which the relative pronoun occurs from RCLAU to ICLAU or DCLAU
	and hence increments the the clause grade and unit level by one.

DEM is a controversial syntax device that converts hypotaxis into parataxis, a strong preference for modern translators who wish to shorten clauses and make them less complex and more transparent when the relative clause is supplemental (see relintim) . DEM cannot be used for restrictive relative clauses.  Generally the use of DEM follows the punctuation.  If the NU period would make the highest clause a relative, thus making the sentence incomplete, then the DEM is applied to the relative pronoun to make the sentence complete. NU colons are more apt to be ignored (see notes.dbf MT 3:12). Punctuation is not inspired. The TR punctuation often preserves the more complex hypotaxis (subordination) where the NU imposes parataxis (compound sentences).  I am equally satisfied with both alternatives.  They are semantically equivalent, and according to Robertson and others the relative was originally a demonstrative anyway.  Hypotaxis is slightly better for the original idea. But parataxis is not a mere editorial device.  I reject the literalism that asserts that Greek relative pronouns work the same way that English ones do in rigidly differentiating relative from demonstrative.  Greek relative pronouns are more fluid in crossing the line than English.  

**********obsolete
Originally I used DEM aslo to shift clause level in the case of UBS/NA using normally dependent conjunctions as independent.
However, now that bypass function is performed by excode=v

2 phras2=DEM is used to allow lemma=OTI to funciton GAR with report=ICONJ.
	This use is similar to the one above in shifting the clause level up one,
	and preventing the marker (OS/OTI) from creating clausal dependency.
	The requirement is created by NU period punctuation when the editors wanted to break up the sentences 
	and take OTI as independent instead of stringing the later clause on as a continuation of the previous sentence.
	
sqlnum=192 class$rclass
	phrasrep=2 (DEM)   	class=C, rclass=O
	phrasrep=r (ICONJ)	class=C, rclass=CT

How does ICONJ pass sqlnum=193 (sub.sclass=sup.class)? 
It is normal. constraints like 193 operate at the report level, not the lemma level.
It does not recognize that OTI is not a normal ICONJ.
OTI with report=ICONJ still reports to finite verb.
sub.sclass = f  for (r) and PNf for (2)
sup.class=f for (f) and f for (r)
(ICONJ is already allowed to report to sclass=PNf
', 30, 3);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'MEN  ', N'men-de paired contrast & isolated.somegrp marker: word=MEN/D                    ', N'CT          ', N'fpnJ AOoNPM ', N' ', N'T', N'*    ', N'11Mar10 MEN has been replaced by cnstnum=111,112,113
(cnstnum=113 has the gntnum in rel2=3).
MENG has been replaced by cnstnum=110


There are three MEN fields in gnt.dbf: word=MEN, report=MEN, mengrp>0 
word=MEN serves two possibilities:
1. coordinated contrast (Report=MEN) multiple
2. isolated INDEED (Report=T) isolated
MEN may occur with the SOME idea, but is independent,
contrasted MEN may occur without SOME, and SOME may occur without MEN.

The Report=MEN goes with the contrasted MEN and DE and with nothing else.
The isolated word MEN has report=T
Report MEN always has mengrp>0, but mengrp spills onto some adjacent words that are coordinated.
mengrp is the factor that coordinates the MEN and DE''s, like kaigrp.
The mengrp is in a kaigrp sometimes. However it works very differently.
The mengrp members do not have the same superior, and sometimes they do not have the same superior report.
And the mengrp superiors are always substantive.  
very often the MEN/DE word with report=MEN has a mengrp that coordinates SUBJ while its kaigrp coordinates ICLAU.
This points to the fact that the subject is often thought of as the chief focus of the sentence,
	whereas in Greek syntax, the verb is the chief organizing principle of the sentence.

There are three validations for the set: word=MEN, report=MEN and mengrp>0								sqlnum
1. report=MEN 					(contrasted pairs)			then (word=MEN/DE and mengrp>0)					120
2. mengrp>0						(contrasted pairs)			then (first 1 wd=MEN, next 1+ wd=DE )				121
3. wd=MEN & rep<>men & mengrp=0  	(indeed)			then (report=T and kaigrp=0 and somegrp=0)		122

coordinated contrastive words=MEN/DE both usually have a dual connective purpose, besides assisting the "some" meaning.
a. They are conjunctions to coordinate/contrast the clause verbs in the kaigrp. (thru hdptr. here they are explicitly hierarchical)
b. They also coordinate/contrast the substantives in the mengrp. (this is a non-pointer secondary hierarchy, signaled by adjancency)
	Thus the report=MEN does describe a normal relation between sub and sup. But it has an secondary implicit hierarchical meaning.
	(i.e. it is outside the proximal hierarchy)
*******************************
The latest system
mengrp always has 1 MEN and 1 or more DE
somegrp always has 1 SOME, which may be with a MEN or a DE
usually mengrp and somegrp go together but may each go separately.
If the somegrp is separate, it only has DE, not MEN.
MEN may also occur outside the mengrp.=indeed, but never with SOME.
1	mengrp	somegrp		SOME MEN MEN		SOME DE MEN		contrast 	some
2	mengrp					MEN MEN				DE MEN				contrast
3				somegrp		SOME1 SOME2											some
4								MEN  T											indeed

***************************
mengrp>0		somegrp=0	then	count=1	word=MEN	REPORT=T	0 kaigrp		5
mengrp>0		somegrp>0	then	count(MEN)=1, count(DE)>=1	MEN<DE	1 kaigrp	18

*case 1, MEN=INDEED (not coordinated)
word=MEN, REPORT=T, somegrp=0, the only ones with 1 in mengrp: these merely mean Indeed (no real contrast)
SELECT * from gnt WHERE word=''MEN '' AND report>'' '' AND NOT report=''MEN ''
SELECT MENGRP,MAX(report),count(distinct kaigrp),max(kaigrp) FROM gnt GROUP BY mengrp HAVING count(*)=1
5 cases report=T

*case 2, MEN coordinated with DE
word=MEN, REPORT=MEN  somegrp>0 and mengrp>0
SELECT * from gnt WHERE word=''MEN '' AND report>'' '' AND report=''MEN ''
SELECT mengrp,sum(IIF(word=''MEN '',1,0)) as mencnt,;
	MIN(IIF(word=''MEN '',gntnum,999999)) as menrec,;
	sum(IIF(word=''DE '',1,0)) as decnt,;
	MIN(IIF(word=''DE '',gntnum,999999)) as derec,count(distinct kaigrp) ;
	FROM gnt WHERE mengrp>0 AND somegrp>0 GROUP BY mengrp
	
In every case there is 1 MEN followed by 1 or more DE, with 1 kaigrp
18 cases

SELECT mengrp,sum(IIF(word=''MEN '',1,0)) as mencnt,;
	MIN(IIF(word=''MEN '',gntnum,999999)) as menrec,;
	sum(IIF(word=''DE '',1,0)) as decnt,;
	MIN(IIF(word=''DE '',gntnum,999999)) as derec,count(distinct kaigrp),MAX(somegrp), ;
	sum(IIF(phras2=''SOME'',1,0)) as somcnt;
	FROM gnt WHERE mengrp>0 GROUP BY mengrp
*23

WORD=DE, REPORT=MEN
SELECT * from gnt WHERE word<>''MEN '' AND report>'' '' AND report=''MEN ''
28 all DE and with kaigrp

phras=SOME
SELECT * from gnt WHERE report>'' '' AND phras=''SOME ''
word= article or gramclas=O and word=OS,TIS,ETEROS,ALLOS

*
BROWSE FIELDS bk,bkchapvers,mengrp,somegrp,word,gntnum,gramclas,kaigrp,kaityp,distlhd,report,phras,hdptr,distldep,period,period2,subcl


valid patterns

Pattern 1: (18 times) [some have phras=SOME/SOME and a few don''t]  	MEN (some?) DE (some?)	men-Some, 	de-Some
mengrp>0  somegrp>0  word=MEN 	kaigrp>0 report=MEN		1 row in mengrp							men			de
mengrp>0  somegrp>0  word=DE 	kaigrp>0 report=MEN		1 or more in mengrp

Pattern 2: (5 times)															MEN (no some)				men
mengrp>0 somegrp=0 word=MEN	kaigrp=0	report=T		mengrp has exactly 1 row

Pattern 3 																				DE some1, 							de-Some
mengrp=0 somegrp>0 word=DE		kaigrp=0	report=MEN??	mengrp has exactly 1 row

Pattern 4


', 267, 33);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'MENG ', N'genitive somegrp marker for CNTRA/CNTRO                                         ', N'ANOo        ', N'ABJNpo      ', N' ', N' ', N'*    ', N'11Mar10 MEN has been replaced by cnstnum=111,112,113
(cnstnum=113 has the gntnum in rel2=3).
MENG has been replaced by cnstnum=110
', 80, 10);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'MENX ', N'somegrp marker for word other than MEN/DE                                       ', N'CT          ', N'f           ', N' ', N'T', N'*    ', NULL, NULL, NULL);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'RCOOR', N'independent coordinate continuation of relative clause                          ', N'f           ', N'AIJMNOPfnp  ', N' ', N' ', N'*    ', NULL, 1, 0);

INSERT INTO [phras2] ([PHRAS2], [DESCR], [RCLASS], [SCLASS], [DFUNC], [INF], [SCLAUSTYP], [COMMENT], [CNT], [PCT]) VALUES (N'RESUM', N'resumptive (syntactically redundant/pleonastic)                                 ', N'JNPfnp      ', N'CJNOPfnop   ', N' ', N' ', N'*    ', N'SELECT b.gntnum,a.dfunc,a.acfpair,a.grel,a.report,a.* FROM gnt a LEFT OUTER JOIN gnt b ON a.hdptr=b.hdptr AND b.lemma=a.lemma AND a.gntnum<>b.gntnum WHERE b.phras2=''RESUM''
needs to be made into an syntxsql validation constraint

Broader example of RESUM (sibling repetion)

SELECT hdptr,lemma,COUNT(*),MAX(bkchapvers),MIN(dfunc+report),MAX(dfunc+report),MAX(kaigrp),MIN(kaigrp),MAX(phras2) FROM gnt WHERE hdptr>0 GROUP BY hdptr,lemma HAVING COUNT(*)>1

somewhat like appositive duplication (see semfunc=REP) (dependent repetition)
both in the area of resumptions,pleonastic
SELECT hdptr,lemma,COUNT(*),MAX(bkchapvers),MIN(dfunc+report+semfunc),MAX(dfunc+report+semfunc),MAX(kaigrp),MIN(kaigrp),MAX(phras2) FROM gnt WHERE hdptr>0 GROUP BY hdptr,lemma HAVING COUNT(*)>1
BROWSE LAST FOR max_exp_6=''SAP''
', 9, 2);

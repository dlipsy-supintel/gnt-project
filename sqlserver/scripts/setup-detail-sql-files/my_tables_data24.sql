INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ABBREV              ', N'ABBREV    ', N'ABBRDESCR ', N'1', N'SELECT ABBREV, ABBRDESCR from ABBREV ORDER BY ABBREV     into cursor ABBREV_ABBREVlabel', N'Abbreviations used throughout the documentation.
e.g. NT = New Testament, DO=direct object.

', 1);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCRUL              ', N'ACCRUL    ', N'DESCR     ', N'1', N'SELECT ACCRUL, DESCR from ACCRUL ORDER BY ACCRUL     into cursor ACCRUL_ACCRULlabel', N'populated 22Mar13 by accrul.prg', 2);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACDFUNC             ', N'ACDFUNC   ', N'DESCR     ', N'1', N'SELECT ACDFUNC, DESCR from ACDFUNC ORDER BY ACDFUNC    into cursor ACDFUNC_ACDFUNClabel', N'ACDFUNC adjunct complement dependent function (formerly known as acdfunc) was given this name and filename 13Nov2011.
It was expanded by two values (rows r/z) so that each of the 9 functions could have a unique hfunc parent, and the adjunct complement classification system could be subordinated to the dependent function classification instead of overlapping with it and competing with it as an alternate system.
Acdfunc is a combination/conflation of the two dependent functional systems, standard and adjunct-complement.

see es_hierarchy_of_grammatical_relations
', 10);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACFPAIR             ', N'ACFPAIR   ', N'DESCR     ', N'1', N'SELECT ACFPAIR, DESCR from ACFPAIR ORDER BY ACFPAIR    into cursor ACFPAIR_ACFPAIRlabel', N'ACFPAIR adjunct-complement head-dependent function pair is the main classification outline for report (the operational grammatical relation in GNTGC).
This column and table acfpair were recreated 13Nov2011 when grel was introduced.
see es_hierarchy_of_grammatical_relations
Acfpair is the best and most important classification system of grammatical relations prior to looking at the specific relation.
Afpair is fpair enhanced by the adjunct-complement system.
See filnam=ACFPAIR for a comparison of the 9 functional attribute tables.
Acfpair is autopopulated by syntxsql1.prg from report.dbf.

*obsolete below
4 values were changed
SZ->Zs
SR->RV
JZ->Js
JR->JV
**********************formerly greport2
13Oct2011
acfpair is in acfpair.dbf master. It is also stored redundantly in report.dbf and gnt.dbf because of its frequent use.
It does not change, but needs to be added to gnt and report for new rows.

acfpair is the highest most important summary of grammatical relations (from the dependent perspective).
The 365 reports are grouped into 50 greport2, which are grouped into 18 grerport1.
acfpair takes the former central place that fpair had. 
They are neraly the same except that fpair=SV is broken into four parts: subject, vocative, object, predicate complement.
acfpair includes both the functional relations and the adjunct-complement systems of classifying grammatical functions.
Greport could have been a 3-byte code=fpair+acdfunc, but is shortened to two for easier recognition.
The two bytes of acfpair are either fpair or one byte from each:

B/b=adverbial
C/c=conjunctive
I=independent
J/j=adjectival
O=object
P=prepositional
R=predicate complement
S=substantival OR subject (SV)
s=substantival
V=verbal (second position) OR Vocative (VV,first position)
x=unspecified, head-unspecified
Z=substantivizer (attributive or substantival)

Note that modifiers have BZ and complements have OR.', 11);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ADJCOMP             ', N'ADJCOMP   ', N'DESCR     ', N'1', N'SELECT ADJCOMP, DESCR from ADJCOMP ORDER BY ADJCOMP    into cursor ADJCOMP_ADJCOMPlabel', N'ADJCOMP and AC are both lists of adjunct-complements.
AC is the general list.
ADJCOMP is a modified list taylored to the classification/outline/TOC of predicate type.
', 12);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ADJTYP              ', N'ADJTYP    ', N'DESCR     ', N'1', N'SELECT ADJTYP, DESCR from ADJTYP ORDER BY ADJTYP     into cursor ADJTYP_ADJTYPlabel', N'5Feb14 grel1-grel were reorganized to simplify the tocoutlin and together they supersede adjtyp for dfunc=J. see tocoutlin and notes in syntprojlog for 5Feb14.


report.ADJTYP is a 7-part classification of all dfunc=J (adjectival function) (not confined to class=J or lxclass=J) with master lookup adjtyp.dbf
It is essentially an extension of attributive report.aphmtyppos (AJoP) to include predicate adjectival and anarthrous adjectival reports (epN). (29Aug12)
It is coded for all dfunc=J (report scope). 
SELECT adjtyp,ASMTYPPOS,count(*) FROM report WHERE NOT adjtyp$'' N'' AND NOT EMPTY(aphmtyppos) GROUP BY adjtyp,ASMTYPPOS

SELECT r.adjtyp,j.descr,a.acfpair,r.aphmtyppos,MIN(a.gntnum),count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt h,gnt a,report r,adjtyp j WHERE r.adjtyp=j.adjtyp AND h.gntnum=a.hdptr AND a.report=r.report AND a.periodcmpl=1 AND r.adjtyp>'' '' GROUP BY j.roword,r.adjtyp,j.descr,a.acfpair,r.aphmtyppos


SELECT r.adjtyp,j.descr,a.acfpair,r.aphmtyppos,MIN(a.gntnum),count(*),MIN(a.report),MAX(a.report),count(distinct a.report) ;
	FROM gnt h INNER JOIN gnt a ON h.gntnum=a.hdptr AND a.periodcmpl=1INNER JOIN report r ON a.report=r.report ;
	INNER JOIN adjtyp j ON  r.adjtyp=j.adjtyp;
	LEFT OUTER JOIN aphmtyppos p ON a.aphmtyppos=p.aphmtyppos GROUP BY j.roword,r.adjtyp,j.descr,a.acfpair,r.aphmtyppos



adjtyp.dbf is a static table that probably needs no maintenance.
report.adjtyp must be added with any new report.dbf row.



*************obsolete below
1=first attributive position (report=J1, whether the headord.art=A/2
2=second attributive position (report=J2, whether the head.art=2/3
4=predicate position attributive, whether the head.art=A/2
5=anarthrous attributive, whether the head.art=blank/3
6=predicate adjective (fpair=JV)

May09 adjtyp is in the process of being generalized to rchansub (q.v.)

Adjtyp is a property of reports with dfunc=J.

SELECT r.adjtyp,a.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND r.adjtyp>0 GROUP BY r.adjtyp,a.report INTO CURSOR adjtyp_distrib

This attribute of report is not currently used in syntxsql.dbf.
However it is the only good outline/overview of  attributive dfunc=J.

See studies.dbf under "attributive framework:proof of unique report per class-seq of phrase with attrib"
See syntxovervw.dbf under "five adjectival (dfunc=J) positions"


SELECT round(count(*)/41.01,0) as pct,count(*),attrscale,MIN(lemma),MAX(lemma),count(distinct lemma),MIN(class),MAX(class),MIN(prontyp),MAX(prontyp)  FROM gnt WHERE dfunc$''JAa'' AND hfunc=''S'' AND senp in (sele senp FROM chapsenp) GROUP BY attrscale INTO CURSOR temp1
SELECT round(count(*)/41.01,0) as pct,count(*),attrscale,MIN(a.lemma),MAX(a.lemma),count(distinct a.lemma),MIN(class),MAX(class),MIN(prontyp),MAX(prontyp)  FROM gnt a,lexeme b WHERE a.lemma=b.lemma and a.lexart=b.lexart and dfunc$''JAa'' AND hfunc=''S'' AND periodcmpl=1 GROUP BY attrscale INTO CURSOR temp1
', 13);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ADVTYPE             ', N'ADVTYPE   ', N'DESCR     ', N'1', N'SELECT ADVTYPE, DESCR from ADVTYPE ORDER BY ADVTYPE    into cursor ADVTYPE_ADVTYPElabel', NULL, 14);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'APHTYP              ', N'APHTYP    ', N'DESCR     ', N'1', N'SELECT ASTYP, DESCR from ASTYP ORDER BY ASTYP      into cursor ASTYP_ASTYPlabel', NULL, 17);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ARTIC               ', N'ARTIC     ', N'ADESCR    ', N'1', N'SELECT ARTIC, ADESCR from ARTIC ORDER BY ARTIC      into cursor ARTIC_ARTIClabel', N'report.ARTIC=Y means report goes on gnt row with art=A/2.
WARNING about third position.
	for art=3, articular includes third position
	for report.artic=N/Y, articular excludes third position article

a constraint on gnt.report
Y= the row must be articular (i.e. have an article as a subordinate)
N=the row must be anarthrous (i.e. not have an article as a subordinate)
S=the row must be articular or it must have an adjectival modifier (with report.dfunc=J)
B=the row may not be articular unless the article has subadv=B (an adverbial article) [not currently used]
1=the row must be articular if its class=NJp (virtually equivalent to Y)

What exactly does articular mean for a gnt.word row?
The row has a subordinate (b.hdptr=a.gntnum) with report (b.report=r.report) typ=A.
Note that an anarthrous word may have a subordinate with class=A whose typ=S.
(Essentially this is a special case of third position.)

note the difference between report.artic and gnt.art.
ARTIC=Y means any word with this report MUST be articular.
ARTIC=N means any word with this report MUST be anarthrous
ART=A/N means that this particular word, regardless of report, is articular/anarthrous.
possibilities are YA, NN, blank/S-Y, blank/S-N.
***********************************

SELECT report,MIN(art),MAX(art),MAX(typ) as typ,count(*),sum(IIF(art=''A'',1,0)) as art,sum(IIF(art=''A'',0,1)) as anarth FROM rpt5 WHERE phrasrep=''r'' GROUP BY report INTO CURSOR arth
INDEX ON report TAG report
SELECT report
SET RELATION TO report INTO arth
*SELECT * from arth INTO CURSOR arth2

*should all have artic=''N''
BROWSE LAST FOR phrasrep=''r'' AND inf<>''N'' AND rclass<>''f '' AND arth.art=0

*should all have artic=''Y''
BROWSE LAST FOR phrasrep=''r'' AND inf<>''N'' AND rclass<>''f '' AND arth.anarth=0 AND arth.art>0
', 18);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ATTRLABEL           ', N'PRK1ALABEL', N'          ', N'l', N'SELECT prk1alabel,filnam,colnam,lcolnam FROM attrlabel INTO CURSOR ATTRLABEL_PRK1ALABELlabel', NULL, 20);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ATTRSCALE           ', N'ATTRSCALE ', N'ATSDESCR  ', N'1', N'SELECT ATTRSCALE, ATSDESCR from ATTRSCALE ORDER BY ATTRSCALE  into cursor ATTRSCALE_ATTRSCALElabel', N'The purpose of gnt.attrscale is to pave the way for attributive ATTRSJUST, the justification for chosing which partner is dependent or head. So gnt.attrsjust is coded for all words regardless of completedness except conjunctions. The scope of attrscale is for all classes except conjunctions. Attrscale for class=J/o are autopopulated from lexeme.attrscale. Attrscale for the other classes is autopopulated from class.attrscale.  In this way, class and lexeme are the immediate parents of gnt.attrscale for different rows. These two parent attrscale were created 4Jul13 and supersede the original population routine. The attribute does not need maintence unless the scale values need changing.

SELECT attrscale,lxclass,pronadj,prontyp,count(*),MIN(lemma),MAX(lemma) FROM lexeme WHERE lxclass$''Jo'' OR attrscale>0 GROUP BY attrscale,lxclass,pronadj,prontyp
SELECT attrscale,class,count(*),MIN(lemma),MAX(lemma),count(distinct lemma) from gnt WHERE attrscale>0 GROUP BY attrscale,class


ATTRSCALE (attributive scale) is the scale of weight that determines which partner in the attributive relation will play the attributive: the partner with the lower attibutive scale.  Attributive scale is overridden by attributive position (with respect to the articles: J1,J2,JPPOS correspond to adjtyp=1,2,4part). Therefore attrscale is most influential in the anarthrous attributive relation (adjtype=o).

Attributive scale is a misnomer (part for whole). It should be called the concordant modifier scale, because it is both an appositional scale first and an attributive scale second. The scale (an importance ranking like fthruord or intimlev) serves both appositives (just.justtyp1=1, acfpair=sS) and attributives (justtyp1=2, acfpair=Js) but not genitives (acfpair=sS), which are not concordant unless the head is coincidentally genitive.

Attrscale is based first on the declensionals (Class=NOoAJp), with the noun and personal pronouns (lxcat=S, substantive) on top (the substantival end of the scale) and the article on the bottom (the attributive end of the scale) and the adjectives, participles and pronouns somewhere between.

When two words form an attributive relation, J1,J2,JPPOS,JPAUT and JR are considered first, 
	then the attributive scale decides which role.
(The appositional scale has already been applied).
Aside from these 5 positional attributives (connected with the article or the relative pronoun),
	and aside from noun heads and article attributives,
	there are 97 other attributive relations with 8 



	class
2	A		article
4	MPTn	nondeclensional
6	J		PAS (APAS,MONOS)			
10	J		OUTOS		8	f
16	J		APAS-B-q		14	B
			MJDEIS-n
			MONOS-B
			OLOS-P
			OUDEIS-n
			OUQEIS-n
	O		AUTOS-B
			EKEINOS-P
			ODE-P
			POIOS-X
			TIS-X
18	J		n/q				70 OS
28	p						22 	O	prontyp=J	ALLOS,ETEROS,TJLIKOUTOS,TOISDE,TOUTOS,TOSOUTOS
									prontyp=X	EKASTON,OIOS,OPOIOS,OSOS,PJLIKOS,POSOS,POTAPOS
30 J

SELECT a.attrscale,a.lemma,a.class,l.pronadj,count(*) ;
	FROM gnt a,lexeme l WHERE a.attrscale>0 AND a.lemma=l.lemma AND a.lexart=l.lexart;
	GROUP BY a.attrscale,a.lemma,a.class,l.pronadj;
	INTO CURSOR attrlem
BROWSE LAST FOR NOT INLIST(attrscale,4) AND attrscale<28


						
SELECT attrscale,min(lemma),max(lemma),count(distinct lemma),class,prontyp,pronadj,count(*) ;
	FROM gnt WHERE attrscale>0 GROUP BY attrscale,class,prontyp,pronadj;
	INTO CURSOR attrlem2
	
SELECT r.fpair,r.adjtyp,a.attrscale,b.attrscale,b.justtyp,b.just,b.report,b.gntnum,a.class,b.class;
	FROM gnt a,gnt b,report r;
	WHERE a.gntnum=b.hdptr AND b.report=r.report AND a.attrscale>0 INTO CURSOR temp111

*SELECT attrscale_a,attrscale_b,justtyp,just,count(*),min(gntnum),max(gntnum) FROM temp111 ;
	where class_a<>''N'' and report<>''J1'' and report<>''J2'' and report<>''JPPOS'' AND attrscale_a<>99 and report<>''JR'' and attrscale_b>0;
	GROUP BY attrscale_a,attrscale_b,justtyp,just INTO CURSOR temp5

SELECT fpair,attrscale_a,attrscale_b,justtyp,just,count(*),min(gntnum),max(gntnum) FROM temp111 ;
	where report<>''J1'' and report<>''J2'' and report<>''JPPOS'' AND report<>''JR'' and report<>''JPAUT'' ;
	GROUP BY fpair,attrscale_a,attrscale_b,justtyp,just INTO CURSOR temp6
brow last for attrscale_a<>99 and attrscale_b<>2

*****************************
*attributive declensional-declensional extract
SELECT r.adjtyp,a.attrscale,b.attrscale,b.justtyp,b.just,b.report,b.gntnum,a.class,b.class,a.prontyp,b.prontyp;
	FROM gnt a,gnt b,report r;
	WHERE a.gntnum=b.hdptr AND b.report=r.report AND r.rchan=''J'' AND a.case>'' '' AND b.case>'' '' INTO CURSOR temp11
*2476
SELECT adjtyp,count(*),ROUND(count(*)/24.71,0)as pct FROM temp11 GROUP BY adjtyp into cursor temp12
adjtyp
1	25%
2	22%
4	11%
5	41%
SELECT adjtyp,justtyp,just,report,count(*),ROUND(count(*)/24.71,0)as pct,min(gntnum),max(gntnum) ;
	FROM temp11 WHERE attrscale_a<attrscale_b ;
	GROUP BY adjtyp ,justtyp,just,report into cursor temp13



********not important
Distribution of declensional-declensional attributive relations by adjtyp
SELECT r.adjtyp,a.attrscale,b.attrscale,b.justtyp,b.just,count(*) FROM gnt a,gnt b,report r;
	WHERE a.gntnum=b.hdptr AND b.report=r.report AND r.rchan=''J'' AND a.case>'' '' AND b.case>'' '';
	GROUP BY r.adjtyp,a.attrscale,b.attrscale,b.justtyp,b.just INTO CURSOR temp1
SELECT adjtyp,sum(cnt),ROUND(sum(cnt)/24.71,0)as pct FROM temp1 GROUP BY adjtyp into cursor temp2

SELECT adjtyp,justtyp,just,sum(cnt),ROUND(sum(cnt)/24.71,0)as pct FROM temp1 WHERE attrscale_a<attrscale_b GROUP BY adjtyp ,justtyp,just into cursor temp3


********the attrscale is actually only for 60 words (3% of the rchan=J) (and it is only , 85% determinative there)
	because most have head.class=N  or head.prontyp=S or report=J1,J2,PPOS.
Out of 2471 attributive relations (not counting rchan=A), only 60 do not fall into the 4 set relations above.
Of the 60, 52 actually follow the attributive scale and 8 do not.
4 of the 8 are participial attributives of AUTOS (technically oblique circumstantial participles, as Leedy diagrams them)
4 of the 8 are adjectives of DAIMONIZOMENOS or participial modifiers of quantitative adjectives.



SELECT attrscale,lemma,class,prontyp,pronadj,count(*) ;
	FROM gnt WHERE attrscale>0 GROUP BY attrscale,lemma,class,prontyp,pronadj ;
	INTO CURSOR attrlem

*SELECT attrscale_a,attrscale_b,count(*) FROM temp11 GROUP BY attrscale_a,attrscale_b INTO CURSOR temp3
*SELECT attrscale_a,attrscale_b,count(*) FROM temp11 where  just<>''M'' GROUP BY attrscale_a,attrscale_b INTO CURSOR temp4

SELECT attrscale_a,attrscale_b,justtyp,just,count(*),min(gntnum),max(gntnum) FROM temp11 ;
	where class_a<>''N'' and report<>''J1'' and report<>''J2'' and report<>''JPPOS'' AND attrscale_a<>99;
	GROUP BY attrscale_a,attrscale_b,justtyp,just INTO CURSOR temp5

SELECT attrscale_a,attrscale_b,justtyp,just,count(*),min(gntnum),max(gntnum) FROM temp111 ;
	where class_a<>''N'' and report<>''J1'' and report<>''J2'' and report<>''JPPOS'' AND attrscale_a<>99 and attrscale_b>0;
	GROUP BY attrscale_a,attrscale_b,justtyp,just INTO CURSOR temp5

SELECT * from temp11 where class_a<>''N'' and report<>''J1'' and report<>''J2'' and report<>''JPPOS'' AND attrscale_a<>99;
	INTO CURSOR temp14
INDEX ON gntnum TAG gntnum
sele gnt
set rela to gntnum into temp14
BROWSE LAST for temp14.gntnum>0 AND temp14.attrscale_a<temp14.attrscale_b

SELECT attrscale,prontyp,pronadj,count(*) FROM gnt WHERE attrscale>0 GROUP BY attrscale,prontyp,pronadj INTO CURSOR attrscale1

***************3Jan10 the autopopulate routine (one time, no maintenance scheduled)
SELECT lexeme
SET ORDER TO lexeme
SELECT gnt
SET RELATION TO lemma+lexart INTO lexeme
REPLACE ALL attrscale WITH 0

replace attrscale WITH 2 FOR class$''A''
replace attrscale WITH 4 FOR class$''PMTIfn'' [add C?}
replace attrscale WITH 6 FOR LEFT(lemma,6)$'',PAS   ,APAS   ,MONOS ,'' && class=J and prontyp=B
replace attrscale WITH 70 FOR LEFT(lemma,7)$''OS     ,OSTIS  ,ALLJLWN''
replace attrscale WITH 16 FOR EMPTY(attrscale) AND LEFT(lemma,7)$'',MJDEIS ,OUDEIS ,OUQEIS ,TIS    ,POIOS  ,''
replace attrscale WITH 16 FOR EMPTY(attrscale) AND lexeme.pronTYP$''BP''
replace attrscale WITH 18 FOR EMPTY(attrscale) AND lexeme.pronadj$''qn''
replace attrscale WITH 22 FOR EMPTY(attrscale) AND class$''o''
replace attrscale WITH 28 FOR EMPTY(attrscale) AND class$''p''
replace attrscale WITH 30 FOR EMPTY(attrscale) AND class$''BJ''
replace attrscale WITH 99 FOR EMPTY(attrscale) AND class$''ON''
replace attrscale WITH 99 FOR attrscale=30  and jsubst=''S''

This corresponded pretty well with the old set,
except that AUTOS with class=O was moved way up the scale.
24Jul2010 since then EAN with class=C and report=EVERO has been made attributive to the RP and has attrscale=0
This still places it at the bottom of the attributive scale (least substantival) where it belongs.

validation of valid values in gnt.attrscale (does not need to be performed repeatedly since it will never change unless class changes)
SELECT a.* from gnt a,lexeme b WHERE a.lxclass$''oJ'' AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.attrscale<>b.attrscale
SELECT a.* from gnt a,class b WHERE a.class=b.class AND NOT a.class$''oJC'' AND a.attrscale<>b.attrscale
', 21);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ATTRSJUST           ', N'ATTRSJUST ', N'DESCR     ', N'1', N'SELECT ATTRSJUST, DESCR from ATTRSJUST ORDER BY ATTRSJUST  into cursor ATTRSJUST_ATTRSJUSTlabel', N'attrsjust.dbf is the master lookup decode table for gnt.attrsjust. attrsjust1 is the main grouping of attrsjust.
this constraint is enforced by sqlnum=394.
syntxsql1.prg autopopulates the gnt.attrsjust as a first stage from report.attrsjust1) on the dependent partner
	then syntxsql1.prg autopopulates gnt.attrsjust based on individual update routines (search "replace attrsjust" in syntxsql1.prg)
	', 22);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BKCHAP              ', N'BKCHAP    ', N'          ', N'L', N'SELECT b.bkchap,a.book,right(b.bkchap,2) as chap from book a,bkchap b WHERE a.bk=b.bk INTO CURSOR bkchap_pkchap_label', NULL, 23);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BKCHAPVERS          ', N'BKCHAPVERS', N'          ', N'L', N'SELECT c.bkchapvers,a.book,RIGHT(c.bkchapvers,5) as chapvers from BKCHAPVERS c,bkchap b,book a WHERE b.bkchap=c.bkchap AND b.bk=a.bk INTO CURSOR bkchapvers_bkchapvers_label', NULL, 24);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BOOK                ', N'BK        ', N'BKNAME    ', N'2', N'SELECT BK, BKNAME from BOOK ORDER BY BK         into cursor BOOK_BKlabel', N'BK
NT book number 1-27 from gcvers2.dbf

For an overview of the The 7 ancestral lines and the 10 containment sets of the GNT word address, see syntxoverview 20Mar14. Although the traditional 3-part and GNTGC 5-part word addressing systems are simple, there are coding segments and a complex interaction between the two systems.

', 25);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BOOK                ', N'BK        ', N'BOOK      ', N'1', N'SELECT BK, BOOK from BOOK ORDER BY BK         into cursor BOOK_BKlabel', N'BK
NT book number 1-27 from gcvers2.dbf

For an overview of the The 7 ancestral lines and the 10 containment sets of the GNT word address, see syntxoverview 20Mar14. Although the traditional 3-part and GNTGC 5-part word addressing systems are simple, there are coding segments and a complex interaction between the two systems.

', 26);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BOOK                ', N'BKABBREV1 ', N'BKNAME    ', N'2', N'SELECT BKABBREV1, BKNAME from BOOK ORDER BY BKABBREV1  into cursor BOOK_BKABBREV1label', NULL, 27);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BOOK                ', N'BKABBREV1 ', N'BOOK      ', N'1', N'SELECT BKABBREV1, BOOK from BOOK ORDER BY BKABBREV1  into cursor BOOK_BKABBREV1label', NULL, 28);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BOOK                ', N'BKABBREV2 ', N'BKNAME    ', N'2', N'SELECT BKABBREV2, BKNAME from BOOK ORDER BY BKABBREV2  into cursor BOOK_BKABBREV2label', NULL, 29);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BOOK                ', N'BKABBREV2 ', N'BOOK      ', N'1', N'SELECT BKABBREV2, BOOK from BOOK ORDER BY BKABBREV2  into cursor BOOK_BKABBREV2label', NULL, 30);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CASE                ', N'CASE      ', N'CASENAME  ', N'1', N'SELECT CASE, CASENAME from CASE ORDER BY CASE       into cursor CASE_CASElabel', N'Grammatical Case of the declensional word

mostly this field comes from gmorphtag.
However, when it was obvious that GRAMCORD was wrong, I changed it.
example RV 1:20 (See notes on this verse) MUSTJRION is BACC, not nominative.
', 33);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CASEDERNUM          ', N'CASEDERNUM', N'CASEDESCR ', N'1', N'SELECT CASEDERNUM, CASEDESCR from CASEDERNUM ORDER BY CASEDERNUM into cursor CASEDERNUM_CASEDERNUMlabel', NULL, 34);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CASEXCEP            ', N'CASEXCEP  ', N'DESCR     ', N'1', N'SELECT CASEXCEP, DESCR from CASEXCEP ORDER BY CASEXCEP   into cursor CASEXCEP_CASEXCEPlabel', N'This attribute is manually posted in GNT at the time of syntax coding of verses for case exceptions like attraction.
Even though casexcep sounds morphological, it is a syntactical exception (in agreement or function), unlike the actual morphological exceptions, augexcep,backexcep,termexcep,trunkexcep, and prefexcep, in the inflection itself. ', 35);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CCFCC               ', N'CC        ', N'DESCR     ', N'1', N'SELECT CC, DESCR from CCFCC ORDER BY CC         into cursor CCFCC_CClabel', N'CC=utf8-HTML-carbon copy of some particular filnam.colnam memo field, as stored in an ODT outside FoxPro dbf.

fcolnam.ccf,xxx.cc (where xxx=fcolnam.filnam, the name of the file and colunn, and xxx.cc, xxx.cc1,xxx.cc2,xxx.cc3 forms the row number of the comment within the file and column) forms the 2-part key for the comment for this row and column of file xxx stored in c:dkkenaga\DRhtmlbook\FpppRqqq.odt (where fcolnam.ccf=ppp and xxx.

see also ccnext.dbf, fcolnam.ccf, fclonam.colnam=''CC'' and fxxxrx.odt in c:\Documents and Settings\DRhtmlbook
	where fxxx is the filnam.colnam of the comment and rx is the absolute sequence of 

Operational requirements for initial coding
1. When new comments for a dbf are first entered into DRhtmlbook, add the cc/cc1/cc2/cc3 column in the file xxx.
	and make sure that the file name has a unique ccf number for the filnam and colnam in fcolnam.dbf. (all of them do so far 10Apr11).
2. Then find the next available row number for that filnam-colnam (with the max function), and enter that number in xxx.cc.
	This is an arbitrary sequential number, having no sequence function with the file other than chronological, and no relation to the actual xxx row number.
3. When the user interface is written, presumably the individual OpenOffice files will beloaded into the right place in the HTML book.
At that time, the trail will need to be constructed to relate the right odt-file with the right filnam-colnam-rownumber. The relation between filnam-colnam in the file and in fcolnam.dbf will lead directly to the ccf part of the file name (FccfRccc.odt). If there is only one comment file used in the file, then ccc (row number) will be retrieved from the xxx.ccc column for the needed row. The trick part will come when file xxx contains more than one comment column. (If there are more than one, but only one is commented in an odt-file, then just simplify it to xxx.ccc and ignore the unused columns). But a correspondence table will be able to be reconstructed (or already built) to correspond the particular column in file xxx to column ccc or cc1 or cc2 or cc3. It is nonnormalized slot construction, but the alternative is creating a detached child file that relates filnam-colnam-rownum. It is more error-prone than poking the correspondence ccc number directly into the row that the odf-file pertains to, because the relate keys for the filenam-colnam in the separate column would be a maintenance burdon that would depend on accurate error-free poking of the filnam-colnam. And even then, how would the separate file row number ever relate to the right row in the commented file xxx? I just do not know. Something has to start in the file itself, and if there are three columns, then 3 cc colums are needed for reference because there could be three OpenOffice comment files for the same row in a file.  At this point it is being constructed on speculation as to how it will be used in the interface, but the concern is to build a reliable trail.



Note that each file (xxx) has a max of three potential comment (memo) fields that will be replicated as separate OpenOffice files. If there is only one comment column in the file, its row number will be in column xxx.cc. If there are two comment columns in the file, their row number references will be cc1,cc2, in alphabetic order of the column names.
This system of relating particular files-column-row in normalized FoxPro dbfs of normalized GNTGC to the individually stored OpenOffice utf8 files of  c:dkkenaga\DRhtmlbook\FpppRqqq was recommended by Lyle Brouwer Dec 10 so that when the user interface (html book) is constructed, the links for the texts may be created. 
The question is, how can the connections, the trail from a particular file, comment column and row in a dbf be made to a particular OpenOffice odt file? The current column numbers and row numbers are totally unreliable in the dbf because they will change with deletes and insertions and new columns. ', 36);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CCNEXT              ', N'CC        ', N'          ', N'L', N'SELECT cc,descr FROM ccfcc WHERE cc in (sele cc FROM ccnext) INTO CURSOR ccnext_cc_label', NULL, 37);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CCONSTP             ', N'CCONSTP   ', N'PARTDESCR ', N'1', N'SELECT CCONSTP, PARTDESCR from CCONSTP ORDER BY CCONSTP    into cursor CCONSTP_CCONSTPlabel', NULL, 38);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CJUG                ', N'CJUG      ', N'CJUGDESCR ', N'1', N'SELECT CJUG, CJUGDESCR from CJUG ORDER BY CJUG       into cursor CJUG_CJUGlabel', N'CJUG
Conjugation code
It is stored in dbf conjppmlemma.dbf

See sqlnum=568 (each cjug has uniq termin-back per tens-voic-mood-pers-numb-gend-case (7 parsing dimensions)
CJUG is rigorously and objectively constrained to TERMIN 
There must be only one TERMIN per CJUG,tens,voic,mood,pers,gend,numb,case, regardless of the verb.

each ssmpl-ppart (approximately ppproto) has uniq primary cjug [sqlnum=577]

cjug is proper data for PPPROTO (uk=PPPROTO-PPART) and on down: ppmlemma,AUGTRUNK,INSTANC,GNT
mscjug and msvstemiw are proper data for ssmpl/MLEXEME up above the ppart level.


SELECT ppproto,ppart FROM gnt GROUP BY ppproto,ppart HAVING count(distinct cjug)>1

*comparison the scope of cjug/mscjug
CJUG is unique per mslexeme-ppart 
	SELECT mslemma,ppart FROM parsedinfl WHERE lxclass=''V'' GROUP BY mslemma,ppart HAVING count(distinct cjug)>1
	SELECT mslemma,ppart FROM parsedinfl GROUP BY mslemma,ppart HAVING count(distinct mscjug)>1
MSCJUG is the cjug for the first 3 principal parts. 
	SELECT * from parsedinfl WHERE lxclass=''V'' AND ;
	(ppart=''1'' AND mscjug<>cjug OR ppart=''2'' AND SUBSTR(mscjug,2,1)<>cjug OR ppart=''3'' AND SUBSTR(mscjug,3,1)<>cjug)
MSCJUG is unique per mslexeme (basically the concatination of cjug for the first three principal parts)
	SELECT mslemma FROM parsedinfl WHERE lxclass=''V'' GROUP BY mslemma HAVING count(distinct mscjug)>1
	SELECT mslemma FROM parsedinfl GROUP BY mslemma HAVING count(distinct mscjug)>1
CJUG and MSCJUG have a many-to-many relation with eachother. They are not parent and child. MSCJUG does not fit in cjug.dbf.
	SELECT cjug FROM parsedinfl WHERE lxclass=''V'' GROUP BY cjug HAVING count(distinct mscjug)>1
	9
	SELECT mscjug FROM parsedinfl WHERE lxclass=''V'' GROUP BY mscjug HAVING count(distinct cjug)>1
	23
', 39);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CJUG_TERMIN         ', N'UK1CJUGT  ', N'          ', N'L', N'SELECT c.cjug,p.pars7,p.pars7clasm,p.pars7tv,p.pars7gnpc,p.pars7pn,p.pars7gc FROM cjug_termin c,pars7 p where c.pars7=p.pars7 ORDER BY p.parsord INTO CURSOR cjug_termin_uk1cjugt_label', NULL, 40);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CLASS               ', N'CLASS     ', N'CLASSNAME ', N'2', N'SELECT CLASS, CLASSNAME from CLASS ORDER BY CLASS      into cursor CLASS_CLASSlabel', N'class.class/gnt.class=pragmatic class (lxclass with the breakdown of lxclass=V into class=f/n/p)
an important administrative/programmatic class of little theoretical importance.
class.class is the master lookup class for gnt.class.
It is not a lexeme class in the sense that each lexeme has only one class because verbs may have 3 classes, although each class has only one lxclass and only one nomclass.
Still, even though class is not lexical, like the original Thrax class it is probably more specifically taylored to syntax than lxclass. Participles, infinitives and personal verbs are central to syntax even if they do not differentiate functionally. The entire set of report relations are built on class-class, not lxclass-lxclass.


Most of the comments below are about nomclass or lxclass, not about class itself.
see dbfcols.filnam+colnam=GNT.lxclass and class.dbf for a comprehensive overview of class (&category)

Lexeme class (Trask calls it lexical category, word class, part of speach) is the class of the whole lexeme, as in the classical system and Bauer, usually, not just the "class" of the occurrance as in the modern grammar or Louw and Nida.
In the GNTGC, occurrance class is not used at all, but is essentially supplanted by occurrance function. (Gramcord mixes the two systems, usually using lexeme class but sometimes using occurrance class, as in the 40 lemma that have both gramclas=J and N).


Lexeme class is bound up with the lexeme (either lemma+lexdif or lemma+lexdif). Each lexeme should have only one lexeme class. Since there is no occurrance class in GNTGC, lexeme class may also be called by the standard name of lexical class or lexical category.

nomclass is the UK of nomclass.dbf, the master lookup for gnt.class. It corresponds to the implicit class of the lexeme in Bauer.

Since nomclass is a property of the lexeme, if the system were fully normalized, class would go in the lexeme table, not the occurrance table gnt.dbf. This was done Oct09.

The attribute gnt.upcat is actually a property of the class, not just the lexeme or the occurrance (gnt row). So in a fully normalized table, class would not occur as a column in gnt.dbf. It would only occur in lexeme table and its parent the nomclass table. It is just in gnt for convenience.

********MOOD.CLASS
Three of the pragmatic classes (gnt.class), f/n/p, are derived strictly from mood.
It may be somewhat surprising that the main lookup table for those three classes in gnt.class is mood.dbf
see dbfcols.filnam+colnam=GNT.lxclass and class.dbf for a comprehensive overview of class (&category)

', 42);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CLAUREP             ', N'CLAUREP   ', N'DESCR     ', N'1', N'SELECT CLAUREP, DESCR from CLAUREP ORDER BY CLAUREP    into cursor CLAUREP_CLAUREPlabel', NULL, 43);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CLAUSTYP            ', N'CLAUSTYP  ', N'DESCR     ', N'1', N'SELECT CLAUSTYP, DESCR from CLAUSTYP ORDER BY CLAUSTYP   into cursor CLAUSTYP_CLAUSTYPlabel', N'CLAUSE - any structure headed by a finite verb (class=f)
The clause is lexical, not functional/syntactical. It is based on the head class exclusively.
GNTGC does not call participial VP clauses as many modern NT grammars now unfortunately do.

The kinds of clauses are main,subordinator,relative,relative interrogative (unit=MCLAU/SCLAU/RCLAU/QCLAU) and are determined syntactically by the presence or absence of specific starters.


SCLAU	subordinator clause			RC finite verb has dependent with b.report=SCONJ
RCLAU	relative clause					RC finite verb has subordinate with lexeme.lextyp=R
QCLAU	relative interrogative clause	RC finite verb has subordinate with lexeme.exctyp=Q
											or occasionally with b.report=QCONJ
MCLAU	main clause					lacks any of these four starters.

The RCLAU and QCLAU and RP and QP all have rptr>0 but are distinguished lexically. RP and QP have class=o and RCLAU and QCLAU have class=f.

Independent and main clauses overlap but are different.
The three subordinate clauses are dependent unless they are fragments. Non-main independent clauses are fragments, usually answers (not complete independent clauses). Main clauses are usually independent, but all direct discourse clauses are dependent, and there are other kinds of main dependent clauses. Although main clause and independent clause are used interchangeable (confusingly) in the grammar literature, they are never so used in GNTGC.


Any of these clause types may be independent (hdptr=0) or dependent (hdptr>0)
	although usually independint=main and dependent=SCLAU/RCLAU/QCLAU.
The most common exception is direct discourse (which is often main-dependent) 
	and incomplete sentences, but there are other exceptions.
', 44);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTIDEA            ', N'PRK1CNSTI ', N'DESCR     ', N'1', N'SELECT PRK1CNSTI, DESCR from CNSTIDEA ORDER BY PRK1CNSTI  into cursor CNSTIDEA_PRK1CNSTIlabel', NULL, 45);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTLEM             ', N'PRK1CNSTL ', N'          ', N'L', N'SELECT l.prk1cnstl,b.uk1cnstp,b.cnstnum,a.descr,b.cnstpart,l.lemma FROM cnstmast a,cnstpmast b,cnstlem l WHERE a.cnstnum=b.cnstnum AND b.cnstnum=l.cnstnum AND b.cnstpart=l.cnstpart ORDER BY l.prk1cnstl,b.cnstord INTO cursor cnstlem_prk1cnstl_label', NULL, 46);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTMAST            ', N'CNSTNUM   ', N'DESCR     ', N'1', N'SELECT CNSTNUM, DESCR from CNSTMAST ORDER BY CNSTNUM    into cursor CNSTMAST_CNSTNUMlabel', N'constnum (construction number) is the UK for constmast.dbf
This is a type of construction (see cnstmast.descr).
Each row in cnstmast may be the master for many instances of the construction in gnt.dbf.
The instances in gnt will have both the construction number (cnstnum) and the instance number (cnstgrp) on each row if the instance, along with the pare (cnstpart) of each member word of the instance.

CNSTNUM is the number of the construction type, not the instance (cnstgrp).

CNSTNUM	cnstmast	cnstpmast		gnt
CNSTPART				cnstpmast		gnt
CNSTGRP									gnt

cnstnum+cnstpart+cnstgrp is the UK of a particular word of a particular instance of a particular construction.
Theoretically each word participates in at most one construction,
	or at least the structure is currently (3Sep09) only set up to accommodate one construction per word.


gnt.CNSTNUM = construction number
gnt.CNSTGRP = construction group
gnt.CNSTPART = construction part within the number/group.

The construction system is a minor, extrahierarchical system of sets (word groups) that identifies patterns and has constraints in syntxsql.dbf
Each construction has an instance of two or more words.
The words of the construction group instance are identified by gnt.cnstgrp.
cnstgrp is identified by the gntnum of the characteristic member of construction group.
The construction (group) is also typed by cnstnum, which is identified by a row in cnstmast.dbf under the construction number.
Each construction has a fixed set of parts that the words play in the construction.
The part master cnstpmast.dbf is a detail master between the instance in gnt.dbf and the construction master cnstmast.dbf.

For example in construction 1 (cnstnum=1)
KAI with report=KBG plays part one (cnstprt=1)
	and GAR with report=MCONJ plays part two (cnstprt=2).
sqlnum=473,474,475,476,477 validate cnstgrp, cnstnum,cnstpart
	', 47);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTPMAST           ', N'UK1CNSTP  ', N'          ', N'L', N'SELECT b.uk1cnstp,b.cnstnum,a.descr,b.cnstpart FROM cnstmast a,cnstpmast b WHERE a.cnstnum=b.cnstnum ORDER BY b.cnstnum,b.cnstord INTO cursor cnstpmast_uk1cnstp_label', NULL, 48);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTRULES           ', N'CNSTNUM   ', N'          ', N'L', N'SELECT cnstnum,descr FROM cnstmast WHERE cnstnum in (sele cnstnum FROM cnstrules) INTO CURSOR cnstrules_cnstnum_label', NULL, 50);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTTRIGGR          ', N'CNSTTRIGGR', N'DESCR     ', N'1', N'SELECT CNSTTRIGGR, DESCR from CNSTTRIGGR ORDER BY CNSTTRIGGR into cursor CNSTTRIGGR_CNSTTRIGGRlabel', N'19Jul2011
gnt.construction trigger immediately identifies the construction number as an input signal to the construction programs that cnstpart5.prg executes to autogenerate cnstpart5.dbf. Normally the triggers are more subtle/indirect like report, class, hdptr, octhanptr, negptr, somegrp, rptr, kaigrp, etc. From these triggers in gnt or in ancillary files like report.dbf, the generating construction sql/prg for the cnstgrp run by cnstpart5.prg autogenerate the cnstnum (based on cnstmast/cnstpmast) in cnstpart5.dbf. But here the trigger is more direct. 
The CNSTTRIGGR.dbf is also used prior to programming the cnstnum, to document the intent for the new development of such programming for such constructions. It is a development tool. The new frontier of the entire GNTGC development will be largely in syntax constructions, and I contemplate hundreds of new ones, as well as subsuming hundreds of more simple report constructions into the ebook, especially ones that assume other parts (or catylists) like octhanptr or DOSUN, or the coordinating adverbials or the alternate hierarchies.


The file CNSTTRIGGR.DBF (master table for gnt.cnsttriggr) has four purposes:
1. cnsttriggr.cnsttrigger and its discr and comment is used to by the system designer initiate constructions at the idea stage prior to implementing them in cnstmast, and to store plans, purposes and justifications in the comment field.
This stage is more advanced than cnstidea.dbf. (A cnstnum=cnsttriggr has actually been assigned.) but not necessarily to the cnstmast stage yet.
2. cnsttriggr serves as the master table for gnt.cnsttriggr
	SELECT cnsttriggr FROM gnt WHERE cnsttriggr>0 AND NOT cnsttriggr in (sele cnsttriggr FROM cnsttriggr)
	Note also that cnsttriggr is ONLY used to initiate cnstnum if they are initiated from gnt.cnsttriggr:
	SELECT cnsttriggr FROM cnsttriggr WHERE NOT cnsttriggr in (sele cnsttriggr FROM gnt)
3. gnt.cnsttriggr is used by syntxsql.prg (by syntxsql1.prg/syntxsql2/prg) for any validation purpose, including validating consistency of other triggers.
4. gnt.cnsttriggr is used by cnstpart5.prg to trigger the generation of some construction groups in cnstpart5.dbf
	(cnsttrigger should mature into cnstmast. However, some cnsttrigger=cnstnum may be at the cradle stage and not yet matured into cnstmast)
	Note that gnt.cnsttriggr is an immature column (not fully normalized) because one row cannot have two cnsttriggr.
	Eventually gnt.cnsttriggr will need to become a cnsttriggr5 file, an initiator crossrefference between gntnum and cnsttriggr.', 51);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CODES               ', N'PRK1CODES ', N'          ', N'n', N'SELECT prk1codes,colnam,code,descr100 from codes ORDER BY prk1codes INTO CURSOR codes_prk1codes_label', NULL, 52);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'COLTYP2             ', N'COLTYP2   ', N'DESCR     ', N'1', N'SELECT COLTYPE, DESCR from COLTYPE ORDER BY COLTYPE    into cursor COLTYPE_COLTYPElabel', NULL, 55);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CONJTYP             ', N'CONJTYP   ', N'DESCR     ', N'1', N'SELECT CONJTYP, DESCR from CONJTYP ORDER BY CONJTYP    into cursor CONJTYP_CONJTYPlabel', N'Conjtyp is both a conjunctive lexeme type and a conjunctive function (lemma, dfunc=C) 
	but not exclusively a conjunction type since it includes non-conjunctions (class=MBT).
	However it is also an exhaustive conjunction type in the sense that all conjunctions have conjtyp>'' ''.
	Of the 9 conjunctive types 7 are entirely conjunctions, but conjtyp=SQ also include class=MBT.
All conjunctive functions/grammatical relations are identified by one of the conjunctive lexemes.
The scope of lexeme.conjtyp is all lexemes that are ever used conjunctively (dfunc=C) in the NT.
Every such word has lexeme.conjtyp>'' '' and every other lexeme has lexeme.conjtyp='' ''.
The scope includes all conjunctios (54) plus 15 lexemes with lxclass=B/T/M.
There are 
coord
SELECT a.lemma,a.report,l.conjtyp,count(*)from gnt a,lexeme l WHERE a.lemma=l.lemma AND a.dfunc=''C'' AND NOT grel$''K    ,BOTH ''GROUP BY a.lemma,a.report,l.conjtyp ;
	union SELECT a.lemma,''COORD'' as report,l.conjtyp,count(*)from gnt a,lexeme l WHERE a.lemma=l.lemma AND grel$''K    ,BOTH ''GROUP BY a.lemma,l.conjtyp INTO CURSOR temp1
SELECT lemma,MIN(report),MAX(report),MIN(conjtyp),MAX(conjtyp) FROM temp1 WHERE report<>''MCONJ'' GROUP BY lemma HAVING count(*)>1

conjunctive lexeme types											conjtyp
	coordinating COORD (grel=K/BOTH) may also be main 	C 
	subordinating
		subordinator SCONJ (may also be main)				S
		relative subordinator QCONJ								Q
	adverbial (neither coordinating nor subordinating)
		main MCONJ												I/i inferential
		infinitival NCONJ	(may also be main/subordinator)		N
		prepositional PCONJ	(may also be main)				P
Mixed
	coordinating-subordinating EITE								X
	subordinating-relative-subordinating	 EI						s
	subordinator-infinitival PRIN,WSTE							N

If lexeme.conjtyp=C/X, then grel=BOTH/K (coordinator)

SELECT * from lexeme l LEFT OUTER JOIN gnt a ON a.lemma=l.lemma AND a.grel$''BOTH K    '' WHERE l.conjtyp$''CX'' AND ISNULL(a.gntnum)
SELECT a.* from gnt a LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.conjtyp$''CX'' WHERE a.grel$''BOTH K    '' AND ISNULL(l.lemma)

SELECT * from lexeme l LEFT OUTER JOIN gnt a ON a.lemma=l.lemma AND a.grel$''SCONJ'' WHERE l.conjtyp$''SQX'' AND ISNULL(a.gntnum)
SELECT a.* from gnt a LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.conjtyp$''SQX'' WHERE a.grel$''SCONJ'' AND ISNULL(l.lemma)
SELECT a.* from gnt a LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.conjtyp$''SX'' WHERE a.report$''SCONJ,NCONJ'' AND ISNULL(l.lemma)

SELECT a.* from gnt a LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.conjtyp$''SW'' WHERE a.report=''WS'' AND ISNULL(l.lemma)

SELECT a.* from gnt a,lexeme l WHERE a.lemma=l.lemma AND a.report=''MCONJ'' AND NOT l.conjtyp$''CScs''


*SELECT * from gnt WHERE report=''SCONJ'' AND NOT lemma in (sele lemma FROM lexeme WHERE conjtyp$''SX'')

(All conjunctions have lxclass=C and are main, coordinating or subordinating in function.)
Conjtyp is a lexical attribute (conjunction type), not a functional attribute (conjunctive type), but it coordinates (intermediates between) the conjunctive functions of conjunctinos.
All conjunction lexemes (54) have conjtyp but 15 adverbs, particles and improper prepositions also have conjtyp because they are used conjunctively sometimes. Every lexeme that is ever used conjunctively is in the conjtyp list (conjtyp>'' '')

Coordinating lexemes (lexeme.conjtyp=C) [grel=K/BOTH]
Only one (compound) lexeme, EITE, is both coordinating (TE) and subordinating (EI). (conjtyp=X)
All coordinating lexemes have conjtyp=C/X and all coordinating functions have lexeme with conjtyp=C/X.
SELECT * FROM LEXEME WHERE conjtyp$''CX'' AND NOT lemma in (sele lemma FROM gnt WHERE grel$''BOTH ,K    '')
SELECT * from lexeme l LEFT OUTER JOIN gnt a ON a.lemma=l.lemma AND a.grel$''BOTH K    '' WHERE l.conjtyp$''CX'' AND ISNULL(a.gntnum)
SELECT * from gnt WHERE grel$''K    ,BOTH '' AND NOT lemma in (sele lemma FROM lexeme WHERE conjtyp$''CX'')
Coordinating functions and lexemes are either cumulative, disjunctive or adverse.
In addition to their coordinating function, lexemes that are coordinating adverbs may function adverbially or have grel=MCONJ, but not grel=SCONJ.

Subordinating lexemes (lexeme.conjtyp=S] report=SCONJ/PCONJ/NCONJ but not QCONJ.
All subordinating lexemes have conjtyp=S/X and all subordinating functions have lexeme with conjtyp=S/X.
SELECT * FROM LEXEME WHERE conjtyp$''SX'' AND NOT lemma in (sele lemma FROM gnt WHERE report$''SCONJ,PCONJ,NCONJ'')
sele lemma FROM gnt WHERE report$''SCONJ,PCONJ,NCONJ'' and dfunc=''C'' and not lemma in (sele lemma from lexeme where conjtyp$''SX'')

SELECT lxclass,conjtyp,count(*) FROM lexeme WHERE lxclass=''C'' OR conjtyp>'' '' GROUP by lxclass,conjtyp
SELECT b.conjtyp,count(*) FROM gnt a,lexeme b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.dfunc=''C'' GROUP BY b.conjtyp
SELECT b.lxclass,b.conjtyp,count(*),MIN(b.lemma),MAX(b.lemma),count(distinct b.lemma) FROM gnt a,lexeme b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND b.conjtyp>'' '' GROUP BY b.lxclass,b.conjtyp


*semiconjunctive WS and MEN
I. there are 7 WS lemmas with 18 WS reports, and these  7 lemmas are always used as SCONJ or as one of the 18 WS reports.
When report=WS but not WST, the WS report takes a transitive WS complement, and has a semi-prepositional function, connecting the two comparanda, which some people think of as conjunctive. However, this is not a coordinator or a subordinator, and is not a verbal conjunctive like MCONJ,NCONJ,PCONJ. So it is considered unoffically to be semiconjunctive, not conjunctive by GNTGC.
SELECT acfpair,grel,report,count(*) FROM gnt WHERE report=''WS'' GROUP BY acfpair,grel,report INTO CURSOR wsreport
*18
SELECT l.lemma,l.conjtyp,count(*) FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND a.report=''WS'' GROUP BY l.lemma,l.conjtyp INTO CURSOR wslem
*7
SELECT g.* from wslem w,gnt g WHERE g.report>'' '' AND w.lemma=g.lemma AND g.report<>''SCONJ'' AND NOT g.report in (sele report FROM wsreport)

******* all conjunctive functions are licensed by a lexeme with conjtyp>'' '' and all lexemes with conjtyp>'' '' are used conjuntively.
SELECT l.lemma,l.conjtyp,count(*) FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.dfunc=''C'' GROUP BY l.lemma,l.conjtyp
SELECT * from lexeme WHERE conjtyp>'' '' AND NOT lemma in (sele lemma FROM gnt WHERE dfunc=''C'')
', 56);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CONST               ', N'CONST     ', N'DESCR     ', N'1', N'SELECT CONST, DESCR from CONST ORDER BY CONST      into cursor CONST_CONSTlabel', NULL, 57);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CONSTTYP            ', N'CONSTTYP  ', N'DESCR     ', N'1', N'SELECT CONSTTYP, DESCR from CONSTTYP ORDER BY CONSTTYP   into cursor CONSTTYP_CONSTTYPlabel', N'consttyp+relconst are the two original permanent intermediary columns used by conspgntnum.prg derive const.const.
consttyp specifies the construction parts and the initial derivation for the construction type.
Then relconst describes the relative constructions with consttyp as distinguished by gramtag (colnam).
Each construction type contains as many constructions as its corresponding gramtag colnam has values.
Basically the intermediate relconst within the construction is the roword of the master that corresponds to the different values.
With this two-stap development of const, adding new values to the gramtag creates new relconst (and hence new const)
In a way that automatically adjusts all subsequent const numbers without needing to change any intermediate consttyp.
And it allows constpgntnum.prg to autogenerate cconstp.dbf, the final part description and licenser within const.




', 58);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CONSTTYPP           ', N'CONSTTYPP ', N'PARTDESCR ', N'1', N'SELECT CONSTTYPP, PARTDESCR from CONSTTYPP ORDER BY CONSTTYPP  into cursor CONSTTYPP_CONSTTYPPlabel', NULL, 59);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CORELEV             ', N'CORELEV   ', N'DESCR     ', N'1', N'SELECT CORELEV, DESCR from CORELEV ORDER BY CORELEV    into cursor CORELEV_CORELEVlabel', NULL, 60);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CURMODE             ', N'CURMODE   ', N'DESCR     ', N'1', N'SELECT CURMODE, DESCR from CURMODE ORDER BY CURMODE    into cursor CURMODE_CURMODElabel', N'TOC Current Mode (tocstat.curmode) is set by the various f-keys to allow the TOC navigation and display system to keep track of the current window.
See master curmode.dbf
', 61);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DECL                ', N'DECL      ', N'DDESCR    ', N'1', N'SELECT DECL, DDESCR from DECL ORDER BY DECL       into cursor DECL_DECLlabel', N'DECL=Declension for number-case
(only coded for class=NOJoAp)
see master lookup table: decl.dbf
Declension is merely a family grouping for the operational declension (subdecl), which has one termin per numb-case.
Note that declension (decl) or subdeclension (subdecl) per se are not lexical attributes. lexemes are sementic do not always have unique declensions because they may have more than one morphological lexeme (mslxdecl-mslxdecl2). Morphological lexemes do have a declensional attribute (mslxdecl) which strictly determines all the regular termin (termexcep is empty) per gend-numb-case. Each mlxdecl-gend has only one subdecl.





*obsolete below prior to 18Oct12 when subdecl was made a unique two-byte code.

decl+subdecl always go together to define declension for lxprefix-dproto-gend. (the declensional lexeme for one gender).(sqlnum=597)
see sqlnum=595 for the main constraint.
The main purpose of decl-subdecl is to group lexemes into declensions and to predict termin from declension and parsing (gender-number-case), or parsing from termin.


see filnam.filnam=MLXDECL for much more information on how decl-subdecl integrates with mlxdecl.dbf
SELECT decl,subdecl,numb,case,termin,count(*) FROM gnt WHERE class$''NOoAJp'' GROUP BY decl,subdecl,numb,case,termin INTO CURSOR decl_termin && sqlnum=595


', 64);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DFUNC               ', N'DFUNC     ', N'DFUNCNAM  ', N'1', N'SELECT DFUNC, DFUNCNAM from DFUNC ORDER BY DFUNC      into cursor DFUNC_DFUNClabel', N'gnt.DFUNC = the general dependent function in the grammatical relation  Nov 2007
see dfunc.dbf with UK=dfunc, the master lookup table for report.dfunc, which is transferred(autopopulated) from there to gnt.dfunc by syntxsql1.prg.
see es_hierarchy_of_grammatical_relations
Dependent function is the most general classification of grammatical relations.



DFUNC
Standard
	B adverb
	J adjective
	S substantive

i independent (no superior) to have any up relation.
C conjunctions (do not figure in proximal hierarchical relations directly)



*********info below is historic and dated



Catetories+Functions=uses
Unit		Master (up only)
Service	Servant (up or down)

Here are the actual 19 up uses (including VI for independent, excluding dfunc=KW):
SELECT upcat,dfunc,count(*) FROM gnt WHERE dfunc>'' '' AND NOT dfunc$''KW'' GROUP BY upcat,dfunc

Up uses (cat-funct):				
VS	PS	SS	JS	BS	AS	
VJ	PJ	JJ		BJ	SJ	
VB	PB	BB	JB			
		AA
(SJ for class=O)

(odd ones: CB,CJ

*****************original population of gnt.dfunc from report.dbf (only temporary, need constant maintenance)

sele gnt
use report in 0 order report
SET RELATION TO report INTO report
REPLACE dfunc WITH report.typ FOR report.typ>'' ''

********CLAUSTYP.DBF
the dfunc of the predicate verb
which is usually the only verb, but is (one of) the infinite verbs if the verb is periphrastic.
Warning: this may be either the finite or the infinite verb.
The method of selecting the perticular infinite verb depends on the fall-through order ftord.
', 65);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DFUNC               ', N'DFUNC     ', N'DSTRUCNAME', N'2', N'SELECT DFUNC, DSTRUCNAME from DFUNC ORDER BY DFUNC      into cursor DFUNC_DFUNClabel', N'gnt.DFUNC = the general dependent function in the grammatical relation  Nov 2007
see dfunc.dbf with UK=dfunc, the master lookup table for report.dfunc, which is transferred(autopopulated) from there to gnt.dfunc by syntxsql1.prg.
see es_hierarchy_of_grammatical_relations
Dependent function is the most general classification of grammatical relations.



DFUNC
Standard
	B adverb
	J adjective
	S substantive

i independent (no superior) to have any up relation.
C conjunctions (do not figure in proximal hierarchical relations directly)



*********info below is historic and dated



Catetories+Functions=uses
Unit		Master (up only)
Service	Servant (up or down)

Here are the actual 19 up uses (including VI for independent, excluding dfunc=KW):
SELECT upcat,dfunc,count(*) FROM gnt WHERE dfunc>'' '' AND NOT dfunc$''KW'' GROUP BY upcat,dfunc

Up uses (cat-funct):				
VS	PS	SS	JS	BS	AS	
VJ	PJ	JJ		BJ	SJ	
VB	PB	BB	JB			
		AA
(SJ for class=O)

(odd ones: CB,CJ

*****************original population of gnt.dfunc from report.dbf (only temporary, need constant maintenance)

sele gnt
use report in 0 order report
SET RELATION TO report INTO report
REPLACE dfunc WITH report.typ FOR report.typ>'' ''

********CLAUSTYP.DBF
the dfunc of the predicate verb
which is usually the only verb, but is (one of) the infinite verbs if the verb is periphrastic.
Warning: this may be either the finite or the infinite verb.
The method of selecting the perticular infinite verb depends on the fall-through order ftord.
', 66);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DFUNC               ', N'DSTRUCODE ', N'DFUNCNAM  ', N'1', N'SELECT DSTRUCODE, DFUNCNAM from DFUNC ORDER BY DSTRUCODE  into cursor DFUNC_DSTRUCODElabel', NULL, 67);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DFUNC               ', N'DSTRUCODE ', N'DSTRUCNAME', N'2', N'SELECT DSTRUCODE, DSTRUCNAME from DFUNC ORDER BY DSTRUCODE  into cursor DFUNC_DSTRUCODElabel', NULL, 68);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DHCFUNC             ', N'DHCFUNC   ', N'DESCR     ', N'1', N'SELECT DHCFUNC, DESCR from DHCFUNC ORDER BY DHCFUNC    into cursor DHCFUNC_DHCFUNClabel', N'Default internal head component function

Head and dependent function.
Every head-dependent pair in the tree (the proximal hierarchy of syntactical diagram) has a grammatical relation (grel and specificly report) between the partners. For example the  PP "in Christ" has the grammatical relation "object of preposition" between the head "in" and the dependent "Christ". The pair and the grammatical relation is characterized by two functions, the head component function and the dependent function. This PP has two components, the dependent component "Christ" and the head component "in". If the two-component PP had three words, as in "to the Lord", "the Lord" is the dependent component, the OP.  There are only 6 functions: verbal, prepositinal, substantival, adjectival, adverbial and conjunctive. They correspond to the six lexical categories, verb, preposition, substantive, adjective, adverb, conjunction.

In the PP "in Christ" the head component function is "prepositional" and the dependent function is "substantival". The grammatical relation OP is considered a specific dependent function whereas "substantival" is the general dependent function of "Christ". The grammatical relation OP is uniquely associated with the dependent "Christ" but only loosely associated with the head "in" since the head may have other grammatical relations with other dependents. The head component function is the function that the head has in its structure as the one-word head component. The dependent function is the function that the dependent component has within the structure of the head, i.e. its matrix structure. In summary, dependent and head component functions are associated with the components of a structure, and with the partners of a head-dependent pair and its grammatical relation. The grammatical relation is the specific function of the dependent component in the matrix and the dependent funciton is the general function of the dependent component.

External and internal head component function.
In the clause "we are in Christ", "are" is the head component (with verbal) head component function) and "we" and "in Christ" are dependent components with specific functions (grammatical relations) "subject" and "adverbial to a verb". The general dependent functions are "substantival" and "adverbial". The preposition "in" is a medial word (dependent and head). It has a prepositional head component function toward its dependent "Christ". Its internal head component function within its own structure is prepositional. However as head of the PP "in" has a grammatical relation "adverbial to a verb" in the clause toward its head verb "are". The grammatical relation "adverbial to a verb" has an adverbial dependent function and a verbal head component function. "Verbal" is the external head component function of "in" because it belongs to the grammatical relation "adverbial to a verb", which is uniquely associated with "in". In summary, every medial word has a unique external head component function and one or more distinct internal head component functions. The external head component function of the medial word is the internal head component function of its head. External and internal are relative terms from the perspective of the word, so the qualifiers "external" and "internal" may seem unnecessary. However, the distinction is important since they are often different and both belong to the same medial word. At first glance it might seem that the external head component function is not really a head component function of the dependent word. However, the external head component function is a property of grammatical relation, which is a property of the dependent word. Ironically, the external head component function is more characteristic of a medial word than the internal head component function. This is true because the medial word is always charicterized by a unique external head component function, but it may have more than one different internal head component function in its structure. Independent words have no external head component function and terminal words have no internal head component function.

Default and nondefault internal head component function.
The default head component function of a head is the function that corresponds to its lexical category. The word with the default internal head component function is used as predicted by its fixed lexical category. The nondefault head component function is a head component function of a head that does not correspond to its lexical category. The word has been converted to a use different from its lexical category. EX is the head of the articular PP OI EX UMWN (those of you). The preposition EX has a prepositional head component function toward its OP UMWN. It has a substantival head component function toward its article. The one head component EX has two different head component functions within its own little structure, prepositional and substantival. The article OI has an articular grammatical relation to its head EX. All articular grammatical relations are attributive and have an adjectival dependent function and a substantival external head component function. Some grammar students may prefer to think of OI as the head and EX UMWN as the modefier. However,  inconsistently, inconsistently, they will want LEGONTOI to be head of the phrase OI LEGONTOI UMIN (those speaking to you). The policy is to make the content word the head and the article the modifier in each case.

64% of words (and their structures) are terminal (no internal head component function). 32% of words are heads with only the default head component function. 3% of all words have nondefault head component functions only. And 2% of all words have both a default and nondefault head component function. Only 4 words in the NT (so far in a quarter of the coded NT) have two different nondefault head component functions. Most nondefault functions are substantival, either substantivized by an article or by the substantival function of the word in its matrix. Any lexical category except conjunctions may have a substantival head component function. Adjectives and adverbs have prepositional nondefault head component functions when they take objects. Rarely conjunctions take adverbial head funcitons if they are modified by AN/EAN (ever). There are no nondefault verbal, adjectival or conjunctive head component functions. Substantives have no nondefault head component functions.
 
Autopopulation and scope of dhcfunc/hhcfunc/hcfuncset/dus,hcus/lxstructyp.
gnt.dhcfunc, nhcfunc, hcfuncset, dus, hcus, lxstructyp are autopopulated by syntxsql1.prg. hhcfunc/dhcfunc are mostly transfered from report.hfunc to gnt.hfunc and then from the dependent word hfunc to the head dhcfunc/nhcfunc. The two columns are combined into hcfuncset. The scope of nhcfunc is report. The scope of dhcfunc is every word with a nondefault head component function (in dependent gnt.hfunc).  The scope of hcfuncset is every word with a coded report except fragments (words with hfunc=F). The only words with hfunc=F are words with head lxcat<>V but with reports whose hfunc=V. The siblings of such words also have hfunc=F. All words with hfunc have heads with phras2=IFRAG/FRAG. But not all dependents of fragments havd hfunc=F. There are two kinds of fragments, the internally well behaved fragments with a single natural head, and the messy elliptical fragments with elliptical dependents. Either all dependents of a fragment have hfunc=F or none of them do (if the fragment is well behaved). The scope of lxstructyp is all medial heads except fragments with fragmentary dependents. Terminal words have dhcfunc=T, but empty lxstructyp. The scope of gnt.dus is for all reports (same as dfunc). The scope of hcus is nonterminal report except for fragments with hfunc=F (same as lxstructyp), since there is no point cataloguing all the lexical variants of terminal structures.

', 69);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DISCTYP2            ', N'DISCTYP2  ', N'DESCR     ', N'1', N'SELECT DISCTYP2, DESCR from DISCTYP2 ORDER BY DISCTYP2   into cursor DISCTYP2_DISCTYP2label', N'disctyp2 is the discourse subtype of discourse structures (a breakdown disctyp) added 23Nov15.
It is autopopulated in syntxsql2.prg every run with the following routine.
Its purpose is to help the user identify and classify the different subtypes of discourse structures.
Note that discourse structures are headed by discstruhd and grouped into discourse expressions headed by discexpres.
Sometimes a discourse expression has two different discourse types (and discourse subtypes), but never three.


sele discstruhd

REPLACE ALL disctyp2 WITH disctyp
SELECT a.gntnum,a.class,a.grel,a.report,b.disctyp FROM gnt a,discstruhd b WHERE a.gntnum=b.discstruhd INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT discstruhd
SET RELATION TO discstruhd INTO temp1
REPLACE disctyp2 WITH ''n'' FOR ''IDN''$temp1.report
REPLACE disctyp2 WITH ''s'' FOR temp1.report=''SUBJD''
REPLACE disctyp2 WITH ''a'' FOR temp1.report=''APPD''
REPLACE disctyp2 WITH ''g'' FOR temp1.report=''IDAG''
REPLACE disctyp2 WITH IIF(disctyp=''i'',''c'',''C'') FOR ''CAL''$temp1.report
SELECT * from gnt WHERE gntnum in (sele gntnum FROM corresp WHERE report=''AQ '' ) INTO CURSOR temp3
INDEX ON gntnum TAG gntnum
SELECT discstruhd
SET RELATION TO discstruhd INTO temp3 addi
REPLACE disctyp2 WITH ''q'' fOR temp3.report>'' ''
REPLACE disctyp2 with ''x'' for temp1.grel$''EPEX ,TCLF '' and disctyp=''i''
REPLACE disctyp2 with ''X'' for temp1.grel$''EPEX ,TCLF '' and disctyp=''d''


*SELECT disctyp,disctyp2,count(*) FROM discstruhd GROUP BY disctyp,disctyp2
SELECT a.disctyp,a.disctyp2,b.grel,b.report,count(*) FROM discstruhd a,gnt b WHERE b.gntnum=a.discstruhd group by a.disctyp,a.disctyp2,b.grel,b.report INTO CURSOR temp2
', 71);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DREL                ', N'DREL      ', N'DESCR     ', N'1', N'SELECT DREL, DESCR from DREL ORDER BY DREL       into cursor DREL_DRELlabel', N'DREL
Original source differentiation is primarily for homonyms or generic sources
	(sources that are ambiguous and need more info to become specific and be distinguished from each other).
gnt.DREL an autopopulated column from refnam.dbf.
Every word participating in the referencing system is an original source or repetition.
(Intermediate sources are still only repetitions, not original sources.)
gnt.drel is the relation between 
	1. the original source of a repetition (osrc) or original source (lemma) and 
	2. the original source''s differentiator (dsrc).
(drel is NOT the relation between the repetition lemma and the differentiator!
(the confusion comes in where some rows are originals and some are repetitions,
and so the dsrc relates to the lemma, if osrc is empty, or to the osrc respectively)
This field is manually posted in refnam.dbf, not in gnt.dbf.
If a generic original needs differentiation, the the row must be added to refnam.dbf, and the gnt.refrel=GORIG.
Only a subset of refnam originals need differentiation (including all homonyms).

original source word -	its differentiator

hd g	w is headowrd of q (possessive genitive)
s of  	w son of q
hd j	w is headowrd of adjective q
hd a	w is headowrd of appositive q (either may be synonym)
h of	w husband of q
gn		w is the given name of surname w
var		w has variant q.
m of	w mother of q
t of		w sister of q
f of 		w father of q
w of	w wife of q
r of		w friend of q
sn		w is the surname or second name of q
v of 	w servant of q
syn		w a different personal name of q

Note that the qualifier is not necessarily a relation to a particular individual, just the name.
The drel is transferred from refnam.dbf to gnt by autoosrcptr.prg 
	based on gnt.srcptro=refrel.refid and gnt.osrc=refrel.lemma.

I am struggling with the direction of the relation.
dptr must be from source to differentiator, not vice versa (no wiggle room),
	because several sources may point to the same differentiator (maybe it sould be the distinction/contrast pointer).
But should drel be from the differentiator to source or from source to differentiator.

refrel is the relation of the repetition UP to the source.
report (which I finally see should be grel=grammatical relation) is from dependent UP=BACK to head.
so qrel (qualification) should also be the same direction?

pointer/relation
hdptr/report(=grel): dependent->head
srcptr/refrel: repetition->immediate source
osrcptr/osrc (no explicit relation except anaclass-osrcclass): repetition->original source
qptr/qrel(qlemid)/lemmaq source->differentiator
Note that the difference relation and grammatical relation are necessarily in opposite directions.
The adjective depends on the head (grel)	with hdptr dep-adj->head
The adjective differentiates the source=headowrd (drel)   with dptr source(head)->adj/diffentiator (dependent).
This reversal of direction is mandated by the 1-M (one to many relations involved in hierarchy).
There may be many dependents for one head.
There may be many sources that take the same differentiator.


Original source (srcptr=gntnum or srcptr=0) in refrel is like the independent word (hdptr=0) in grel.
Repetition (srcptr>0 and srcptr<>gntnum) in refrel is like dependent word (hdptr>0) in grel.
Both are hierarchical relations, but source-repetition is not exhaustive (primarily substantive sources)

refrel is divided into three parts: identity substitution, partitive, basic elliptical.
(refrel-partitive has the same form as qrel-gen, but different meaning.)
(Even if qrel=gen turns out to be partitive, the the refrel-repetition is an indefinite pronoun
(whereas the qrel-source is generic)

qrel	describes the qualifier''s relation to the reference source:

gen	(usually possessive) genitive qualifier
j		adjectival qualifier
app	appositional qualifier
fath	father
son	son
frnd	friend
hus	husband
wife	wife
moth	mother
syn		synonym
var		variant
gn		given name
sn		surname or second name
hwap	head of appositive/epithet/synonym

hd g	w is headowrd of q (possessive genitive)
s of  	w son of q
hd j	w is headowrd of adjective q
hd a	w is headowrd of appositive q (either may be synonym)
h of	w husband of q
gn		w is the given name of surname w
var		w has variant q.
m of	w mother of q
t of		w sister of q
f of 		w father of q
w of	w wife of q
r of		w friend of q
sn		w is the surname or second name of q
v of 	w servant of q
syn		w a different personal name of q

20Oct08
refnam.drel is the relation between a specific named individual and its qualifier/extension/discriminator
drel(refid-N-lemma: dptr-N-dsrc)
refnam.drel and refnam.dsrc will be transferred to gnt.drel and gnt.dsrc.
But it refers to the original referencing relation (gntnum-osrcptr), not the immediate relation (gntnum-srcptr).

Note that gnt.drel is a little different from refnam.drel
	in that it also includes the generic and pronomial original extensions.
That is, the original gnt.erel  is also transferred into gnt.drel.
There is never any conflict because any source with an extension is always osrcclass=N,G,O.
If the original source is N, its gnt.drel extension comes from refnam.drel.
If the original source is G/O, its gnt.drel extension comes from gnt.erel.


*************', 72);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DRGOALS             ', N'GOALNUM   ', N'GOAL      ', N'1', N'SELECT GOALNUM, GOAL from DRGOALS ORDER BY GOALNUM    into cursor DRGOALS_GOALNUMlabel', NULL, 73);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DUALFKEY            ', N'UK1DUALFK ', N'          ', N'n', N'SELECT uk1dualfk,filnam,fk,ukcols FROM dualfkey ORDER BY uk1dualfk INTO CURSOR dualfkey_uk1dualfk_label', NULL, 74);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DUALFKEYM           ', N'PRK12FK   ', N'          ', N'n', N'SELECT prk12fk,filnam,fk,ukcols,pcolnam FROM dualfkeym ORDER BY prk12fk INTO CURSOR dualfkeym_prk12fk_label', NULL, 75);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DUALUK              ', N'UK1DUALUK ', N'          ', N'n', N'SELECT uk1dualuk,filnam,colnam,ukcols FROM dualuk ORDER BY uk1dualuk INTO CURSOR dualuk_uk1dualuk_label', NULL, 76);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DUSC                ', N'DUSC      ', N'DESCR     ', N'1', N'SELECT DUSC, DESCR from DUSC ORDER BY DUSC       into cursor DUSC_DUSClabel', N'In GNTGC, each NT word occurrence has a dfunc (and hfunc if it is a head) and a lexical category. One of the pillars (main purposes) of GNTGC is to compare the lexical and functions to see if they are default or changed. HUS and DUS give the limits of non-default functions.
', 77);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'EBOOKIDEA           ', N'PRK1EBOOK ', N'DESCR     ', N'1', N'SELECT PRK1EBOOK, DESCR from EBOOKIDEA ORDER BY PRK1EBOOK  into cursor EBOOKIDEA_PRK1EBOOKlabel', NULL, 78);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ELJUST              ', N'ELJUST    ', N'DESCRIP   ', N'1', N'SELECT ELJUST, DESCRIP from ELJUST ORDER BY ELJUST     into cursor ELJUST_ELJUSTlabel', N'ELJUST
Each elliptically supplied word needs a justification.
see sqlnum=335,336.
Most justification are standard.
Their codes are contained in ELJUST.dbf, q.v.
', 79);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'EREL                ', N'EREL      ', N'DESCRIP   ', N'1', N'SELECT EREL, DESCRIP from EREL ORDER BY EREL       into cursor EREL_ERELlabel', N'erel is the extension relation from refrel.dbf that applies to the relation from the word to its extension (eptr).
Extension relations are stage 6-9. They refer to a word, but not to the individual represented by that word (whose social security number is its gntnum). They differ from the identity stages 1-5, which refer to a specific individual source.
erel is an alternative to refrel? (see sqlnum=318)

erel belongs in the extension referencing relation for generic and pronomial anaphors.
relation (anaphor					:qualifier "source" but not specific source)
erel(gntnum-anaclass-lemma: eptr-eclass-esrc)
The extension relation is a secondary relation involving word qualification rather than specific individual source.
It is the relation between a word (which may be an anaphor or a source or neither) and its qualifier word, which is NOT a specific source.', 81);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'EXAMPLE             ', N'PRK1EXMPL ', N'EXAMPLE   ', N'1', N'SELECT PRK1EXMPL, EXAMPLE from EXAMPLE ORDER BY PRK1EXMPL  into cursor EXAMPLE_PRK1EXMPLlabel', NULL, 82);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FCOLNAM             ', N'FCOLNUM   ', N'          ', N'n', N'SELECT fcolnum,filnam,colnam FROM fcolnam ORDER BY fcolnum INTO cursor fcolnam_fcolnum_label', NULL, 84);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FGACC               ', N'FGACC     ', N'DESCR     ', N'1', N'SELECT FGACC, DESCR from FGACC ORDER BY FGACC      into cursor FGACC_FGACClabel', N'
FGACC (functional grammar ebook of the Greek New Testament word accent with breather) is the first byte of diacrit6, the 6 byte diacritical part of the 20-6 inflectional format for converting FoxPro and Gramcord Roman characters into UTF8 Greek words.

It is an adaptation of original gramcord''s gcacc=0 made by changing some 0 (no accent, smooth or no breather) to fgacc=9 (no breather) so that the diacrit6 can be used by the mwordu.prg routine to convert the Foxpro Roman (ASCII) word to the utf8 Greek word with the breather that matches the NU text.  To do this necessary step, GNTGC had to add info that Gramcord gcacc lacks. By default a (Hebrew transliteration) word with no accent and a vowel opening has the rough or smooth breather. This is the simple rule for the TR and the Patriarchal text. But NU is trickier and sometimes writes such words with no breather and at other times with a breather. There may be an editorial justification, but I do not know what it is. The criteria appear obscure and arbitrary. For example in the phrase TALIQA KOUM, TALIQA is accented but KOUM is not. The Byzantine accents both, and uses KOUMI. In one place NU accents RABBOUNI and in another not, both vocative. Likewise GOLGOQA is accented twice and not once. In both cases (RABBOUNI and GOLGOQA), the unaccented inflection is in John preceded by the words EN EBRAiSTI. So it might seem that NU has a convention of not accenting the transliteration when it is a quote. However that is not the case because sometimes they accent the Hebrew word after that phrase. In MATHEW JLI JLI LEMA SABACQANI, unaccented JLI has the smooth breather, whereas in the same clause in MARK, unaccented ELWI lacks the breather. If there is a justification for such apparent diacritical discripancies, it is so obscure that almost nobody would intuit it. And this breather information is not obtainable from the Gramcord gcacc=0 because of its nonnormalized packing of accent and breather info, which runs out of 1-digit numeric codes to distinguish between 3 different breather states. The NU decision to omit the accent from JLI is independent from its decision to keep the smooth breather. If these decisions are guided by policies, the policies are quite obscure. GNTGC is faced with the necessity of amending the unpredictability of NU editorial policies and the denormalized Gramcord code system that fails to represent these obscure editorial decisions in order to overcome the FoxPro hostility against UTF8.  Modern enlightment man enjoys obscurity and arbitrariness as an expression of his own creativity. This contrasts unfavorably with the older objective ideal of simplicity and clarity as expressed in the Byzantine Christian heritage, where every word is accented excepts enclitics, and every vowel opening has a breather.

Review of the syzygy of challenges obstructing GNTGC''s power to reproduce NU breather:
1. The unfortunate decision by the Greeks ever to invent such an unnecessary trinary gliph as the smooth breather (the bain of old eyes)
2. The decision of all NT editors to retain any breathers even though Greek readers of the Koine do not pronounce them. (Erasmian readers use the H.)
3. NU obscure and arbitrary breather policies (Patriarchal text does not have this problem).
4. Gramcord''s nonnormalized and inadequate breather code to represent those arbitrary NU policies
5. Microsoft hostility to allowing FoxPro to implement UTF8 so that these ASCII-UTF8 conversion problems could be eliminated.
Elimination of any one of these irritations could have cleared away the problem and the need for fgacc.

This sql shows how the fgacc packs the full breather and accent info into one byte to keep the Gramcord style but improve its content to a level of adequacy.
SELECT fgacc,accent,breather,count(*) FROM diacrit6 a,infl b,gnt n WHERE n.ntword=b.mword AND RIGHT(b.mword,6)=a.diacrit6 GROUP BY fgacc,accent,breather INTO CURSOR temp1
SELECT * from temp1 ORDER cnt desc
', 86);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FGCLASS             ', N'FGCLASS   ', N'FGCLASSNAM', N'1', N'SELECT FGCLASS, FGCLASSNAM from FGCLASS ORDER BY FGCLASS    into cursor FGCLASS_FGCLASSlabel', N'Functional Grammar class is the conceptually ideal class for GNTGC, although not used much in practice. It is ideal in the sense that it presereves the 6 default functions, the four inflectional differences (conjugation, declension, both, neither) and the distinction between nomen and pronoun from.
Class is a breakdown (child, detail) of fgclass.
The 9-class fgclass is a child of  (xref between) lexical category (6 default functional categories) and nominal class (6 classes) and m4class (4 classes)

SELECT a.fgclass,i.fgclassnam,b.lxcat,g.lxcatname,j.m4class,j.descr as h4classname,d.nomclass,f.nomclasnam,g.osc,u.oscname,sum(a.cnt),sum(a.pct) FROM class a,lxclass b,gramclas c,tclass d,nomclass f,lxcat g, thraxclass h, osc u,fgclass i,m4class j WHERE h.m4class=j.m4class AND a.fgclass=i.fgclass AND c.tclass=d.tclass and d.nomclass=f.nomclass AND h.thraxclass=a.thraxclass AND u.osc=g.osc AND b.lxcat=g.lxcat AND a.lxclass=b.lxclass and b.gramclas=c.gramclas GROUP BY i.roword,a.fgclass,i.fgclassnam,b.lxcat,g.lxcatname,j.m4class,j.descr,d.nomclass,f.nomclasnam,g.osc,u.oscname,h.m4class INTO CURSOR fgclass_distrib


A systematic defect of all prior class systems before GNTGC is that they lacked the default function (lxcat) as a class attribute. The default function (lxcat) of the lexeme allows GNTGC to make direct use comparisons between the default function (lxcat) and the actual function (dfunc, hfunc).
 
Lexical class, created by and for GNTGC, is quite close to the ideal FG class, but it has the useless interjection and is lexical, lacking the verb-participle distinction by declension. These compromises were made to accommodate the way the lexicon is constructed (putting participles under verbs).
Tradictional class is close to the ideal FG class, but it has the useless interjection and is lexical, lacking the verb-participle distinction by declension,
	and it lacks the functional distinction between substantival pronouns and adjectival pronouns.
Thrax class is close to the ideal FG class but has the non-morphological distinction between article and pronoun,
	and it lacks the functional distinction between nouns and adjectives and between substantival and adjectival pronouns.
Gramclass is close to the ideal FG class but  it has the useless interjection and extra particle and is lexical, 
	lacking the verb-participle distinction by declension,
	and it has the non-morphological distinction between article and generic pronoun, but lacks the functional distinction between the two pronouns.
Latin class is close to the ideal FG class but it has the useless interjection and lacks the functional distinction between the two pronouns.

The advantage of this conceptual class system (fgclass) is that it presents the three main distinctions that the author of GNTGC considers most important for classificaiton of lexemes: the 6 default functions, 4 logical morphological combinations of declensional and conjugational (cjug, decl, both, neither), and the distinction between the brachiological pronoun and the nomen reference source. The reason that it is not actually imposed on the GNTGC system is practical. It would require a reorganization of the lexicon and the lexeme itself, which is of somewhat dubious value. Each GNTGC lexeme has one invariant class. To accommodate the fgclass per lexeme, a separate class entry would need to be given in the lexicon to participles besides the verb entry. Some verbs would have one and not the other and some would have two entries. Such a lexicon could easily be constructed from the normalized tables and would not actually be any more difficult to use since the lookup principle is alphabetical, not be class, although it would add 20% to the size of the lexicon. Most students would probably fail to appreciate any advantage from this prepositional entry organizaiton and consider the extra entries pedantic. Since I am afraid they have a right to this opinion, I refrain from implementing this class system and lexicon just to satisfy my own ideal organizaiton. But it is a somewhat close run thing. The participle distinction was a solid part of Thrax''s original 8 classes, preserved in the nomen class. And this distinction persisted inclassical grammar long after it was abandoned in English. And I know a number of NT Greek readers who still do not think of participles as verbs (for them there are only 4 moods, not 6), even though, inconsistently, they fully expect to find participles in the lexicon under the finite verb lemma. Yet tellingly even they would probably not welcome an extra 20% of participle entries in the lexicon, minimal a disruption as it is.


  
	', 87);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FILNAM              ', N'FILNAM    ', N'DESCR     ', N'L', N'SELECT filnam,descr FROM filnam ORDER BY filnam INTO CURSOR filnam_filnamlabel', NULL, 88);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FINDINDX            ', N'PRK1FNDX  ', N'FINDINDX  ', N'1', N'SELECT PRK1FNDX, FINDINDX from FINDINDX ORDER BY PRK1FNDX   into cursor FINDINDX_PRK1FNDXlabel', NULL, 90);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FKEY1COL            ', N'FCOLNUM   ', N'          ', N'n', N'SELECT fcolnum,filnam,fk FROM fkey1col ORDER BY fcolnum INTO CURSOR fkey1col_fcolnum_label', NULL, 91);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FKEY1COL            ', N'FKEY1COL  ', N'          ', N'n', N'SELECT fkey1col,filnam,fk FROM fkey1col ORDER BY fkey1col INTO CURSOR fkey1col_fkey1col_label', NULL, 92);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FPAIR               ', N'FPAIR     ', N'RDESCR    ', N'1', N'SELECT FPAIR, RDESCR from FPAIR ORDER BY FPAIR      into cursor FPAIR_FPAIRlabel', N'fpair functional relation = dfunc-hfunc in a relation
see es_hierarchy_of_grammatical_relations
fpair is largely superseded by acfpair, which contains everything in fpair but includes the adjunct-complement dimention (dfunc and ac are complements combined into acdfunc which is a parent of acfpair).

Scope of gnt.fpair is the same as the scope of hfunc. 9Nov2011
gnt hfunc>'' '' for words in completed sentences or with hdptr>0
It is usually completed for report>'' '' even if hdptr=0 except where report.hfuncr=x (unspecified) because the lack of hdptr prevents the actual hfunc from being resolved.

*****************
*central place of functional relation in the overall system
(grammatical) role is a generic term for functional relation, general report (greport) or grammatical relation/report.
But the specific focus of role is on the relation/use of the structure within its matrix (every grammatical relation determines a structure and matrix). The occurrance-based relational dimenstion (function-fpair-relation) is contransted with the absolute lexeme-based class-category dimension. Function is always directional (up/down, never absolute like category), but it is only proto-relational. It is generic in that it leaves the partner, the head component function or dependency function, unspecified.


The six levels of relational abstraction: 
1.	standard hierarchical grammatical relation between two specific words (gntnum,hdptr): the occurrance level.
2.	the grammatical relation in general (report), 			abstracted from the occurrance
3.	the generic relation (greport)								general grammatical relation, group of reports
4.	the functional relation (fpair=dfunc+hfunc)				abstracted from specifics of class, etc
5.	the dependency or head component function (dfunc or hfunc) 	abstracted from the relatinal partner
6.	category (cat, dncat)										abstracted from the relational direction
Each of these levels is contained under the other, but the 6th level is of a different kind.


the three standard dependency functions S,J,B are subdivided into 11 functional relations by adding the head component function.

Organizer hfunc								fpair	dependency function	head component function
	substantival complement of a verb		SV**	substantive			verbal
	object of preposition						SP**	substantival			prepositional
	predicate adjective						JV*		predicate adjectival	verbal
	adverbial modifier of a verb				BV**	adverbial				verbal
Standard hfunc															
	substantival modifier of a substanival	SS**	substantive			substantive
	substantival object of an adjectival		SJ		substantive			adjectival
	substantival object of an adverbial		SB		substantive			adverbial
	attributive modifier of a substantival		JS**	attributive				substantive
	adverbial modifier of a substantival		BS		adverbial				substantival (largely coordinating adverbials)
	adverbial modifier of an adjectival		BJ		adjectival				adjectival
	adverbial modifier of an adverbial		BB		adverbial				adverbial

**********correlate fpair with acdfunc
SELECT r.acdfunc,r.fpair,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.fpair>'' '' AND acdfunc$''BMOR'' GROUP BY r.acdfunc,r.fpair INTO CURSOR fpair_acdfunc


for the order, see definition.dbf under term=order of listing class,category,function
****************************obsolete below prior to 1Jun10
******************************************************************************************************
******************************************************************************************************
******prior to 1Jul10, fpair was called fpair, since 2004 the start of syntax coding probably.
report.fpair -- reporting channels

A channel is a generalization/grouping of report/relation.
Every relation bundled into one of the 11 channels based on its dependency and head component function.
(The particular relation includes the 2 word identifiers=gntnum, but the report is the name of a kind of relation.)
The channel is named after the up-function and down-fucntion of the relation, ignoring the categories.
Every relation (other than conjunctions) falls into one of the 12 channels (**=the 6 major channels).
There are two levels of channels (4 organizer and 9 standard).
			channel			dep up-function  ->	head down-function
Organizer		->													(the down function = down category)
	verbal object	1	SV**	substantive			verbal
	adverbial		B	BV**	adverbial				verbal
	predicate adj	R	JV*		predicate adjectival	verbal
	prepositional	2	SP**	substantival			prepositional
standard															(the down function = down 
	2nd substantv	3	SS**	substantive			substantive
					4	SB		substantive			adverbial
					5	SJ		substantive			adjectival
	attributive		J	JS**	attributive				substantive
	2nd adverbial	X	BB		adverbial				adverbial
					Y	BJ		adjectival				adjectival
					Z	BS		adverbial				substantival (verbal noun) controversial (see restptr)
(note 8Sep12 but ALSO is the most common Bs and does NOT apply to a verbal noun)

(the C-"channel", the "13th channel", is different. it contains all dfunc=C but its hfunc is not fixed). 
dfunc A/C are terminal.					
SELECT dfunc,hfunc,fpair,count(*) FROM gnt WHERE periodcmpl=1 AND NOT ''M''$dfunc+hfunc AND NOT '' ''$dfunc+hfunc GROUP BY dfunc,hfunc,fpair



***************************************
Seven Primary reporting channels
	To a verb
		1	substantive (subj,do,pn etc) reports to verb (rclass=fnp)
		B	adverb
		R	predicate adjective
	To a substantive
		3.	substantive (gen,app) reports to substantive
		J	attributive adjective or article
	To a preposition
		2.	substantive is object of prep/pseudo-prep
	To an adjective or adverb
		X.
Conjunctions
		K. 	coordinating conjunction (any superior)
		D	subordinating conjunction (verbal superior)
Non reporting channel (no superior=independent)
		I.  independent

Distribution (Nov 07) of gnt words in complete sentences by report channel.
SELECT r.fpair,count(*) FROM tempdbf3 a,report r WHERE a.report=r.report GROUP BY r.fpair INTO CURSOR fpair

1	4007	S-V
2	1386	S-S
3	1415	S-Prep
B	2550	B-V
J	3813	J-S
R	250	J-V
X	124	X-JBIT

K	1868
D	419

I	1268

Dynamic (recycling) word grammar model
The 3 verbal report channels flow from the 6 adv/adj/subst regent structures to verbs.  The perpositional channel flows from substantives to the proper or improper preposition.  These 4 channels constitute the 4 phrasal channels. The 4 phrasal structures, if they do not terminate as independent, are recycled back into the 6 subordinat structures, which in turn again report to one of the 4 phrase leaders thru the 4 phrasal channels and become one of the 4 phrasal structures which are again recycled into the 6 regent structure if they do not terminate in independent. Note that each phrasal structure is only recycled once, and regent structures are never recycled. When regent structure passes thru the reporting channel it becomes a substructure of a new phrasal structure.

4 Phrasal leaders by class:		finite verb(clause)		participle		infinitive			preposition
4 Phrasal structures:  phras=		ICLAU/R/Q/DCLAU	PART			INF					P/P2			(may be independent or regent=recycled)

4 Phrasal channels				subst->verb,pred-adj->verb,adverb->verb		subst->prep
2 Substantive channels			subst->subst, adj->subst

6 regent structures			subst->verb, subst->subst, subst->prep,  attrib-adj->subst, pred-adj->subst, adverb (may be original or transformed)

All 4x6 recycling of phrasal structures into regent structures are recycling transformations.  In addition, there is a substantive transformation when articles, adjectives, adverbs, interjections, particles function as substantives. Pronouns are not transformed.  Channeling and transformation are mutually exclusive. Channeling goes from the 6 regent to the 4 phrasal structures. Transformation goes from the 4 phrasal structures to the 6 regent structures. Original regant structures are the ones that have not undergone transformation. There are only three kinds of regent structures, subst,adj,adv, but the addition of the reporting channels breaks them down into six.

lead words of phrasal structures by class
f,p,n,P,M
Initial contentents of regent structures by class:
B	B,I T
J	J,A,O
R	J,O
1	N,O
2	N,O
3	N,O
Note that C is excluded and O is originally distributed the regent subst/adj/adv structures without being transformed.

master=independent or recycled
regent=transformed or original

sele r.fpair,count(*) from report r,tempdbf3 b ;
	where not r.typ$''K'' and b.report=r.report and (b.hdptr>0 or b.report=''ICLA '');
	group by r.fpair into cursor fpair2

regent		orig			recycled  subst transf
1	3997	2860	72%	828	299
2	1414	1243	88%	70		101
3	1386	1147	83%	111	39
B	2544	706	28%	1828	(the majority of  recycled structures are adverbial)
J	3813	2776	73%	315
R	250	157	63%	93

X	124
M	1254

**********
', 93);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FRCLAUSTYP          ', N'FRCLAUSTYP', N'DESCR     ', N'1', N'SELECT FRCLAUSTYP, DESCR from FRCLAUSTYP ORDER BY FRCLAUSTYP into cursor FRCLAUSTYP_FRCLAUSTYPlabel', N'report.frunit -- finite unit allowed in gnt for this report (does not apply to superior)
--constrains the gnt.unit for all rows with this report and class=f. (contains up to 4 values)
constrains gnt.unit against report.frunit for gnt.class=f and gnt.report=report.report
see sqlnum=382
M=MCLAU
Q=QCLAU
R=RCLAU
S=SCLAU


most finite reports (rclass=f) are restricted to less than all four units.
Note that report only need to be constrained against its own unit for finite verbs,
	because unit only occurs for class=fnp and class np always have unique units INF/PART.
All rclass=f must have report.frunit=M/Q/R/S for the clause type.
SELECT * from report where ''f''$rclass AND phrasrep=''r'' AND EMPTY(frunit) INTO CURSOR complete_frunit
see sqlnum= 382

**********validation weeding
SELECT DISTINCT report+LEFT(unit,1) as rpt6 FROM gnt WHERE class=''f'' AND report>'' '' AND unit>'' '' INTO CURSOR gcrpt6
SELECT report+SUBSTR(frunit,1,1) as rpt6,frunit FROM report WHERE SUBSTR(frunit,1,1)>'' '';
	UNION SELECT report+SUBSTR(frunit,2,1) as rpt6,frunit FROM report WHERE SUBSTR(frunit,2,1)>'' '';
	UNION SELECT report+SUBSTR(frunit,3,1) as rpt6,frunit FROM report WHERE SUBSTR(frunit,3,1)>'' '';
	UNION SELECT report+SUBSTR(frunit,4,1) as rpt6,frunit FROM report WHERE SUBSTR(frunit,4,1)>'' '';
	INTO CURSOR rptunit
SELECT * from rptunit WHERE NOT rpt6 in (sele rpt6 FROM gcrpt6)
', 94);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GCLET               ', N'GCLET     ', N'LETTERNAM ', N'1', N'SELECT GCLET, LETTERNAM from GCLET ORDER BY GCLET      into cursor GCLET_GCLETlabel', NULL, 95);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GEND                ', N'GEND      ', N'GNAME     ', N'1', N'SELECT GEND, GNAME from GEND ORDER BY GEND       into cursor GEND_GENDlabel', N'Gender (masculine, feminine, neuter) is normally a lexical property of nouns (all occurrances of the lexeme have the same gender). So lexeme.gend is always given for lxclass=N. But occasionally nouns have a second gender (lexeme.gend2n>'' '').  lexeme.gend=blank for lxclass<>N. Other declensionals (class=oJAp) have occurrance gender (the lexeme may have gend=MFN depending on the occurrance). These genders appear in the inflection (inflection.gend/gend2/gend3) . Substantival pronouns (class=O) also have occurance gender except for first and second person person pronoun (class=O, pers=2,3, semfunc<>REFLEX) These occurrance genders are stored on the inflection.gend/gend2/gend3) so the 




', 97);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GNT                 ', N'GNTNUM    ', N'          ', N'X', N'SELECT gntnum,bkchapvers,word,isrn FROM gnt ORDER BY gntnum3 INTO CURSOR gnt_gntnum_partlabel', NULL, 99);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GNT                 ', N'GNTNUM3   ', N'          ', N'X', N'SELECT gntnum3,bkchapvers,word,isrn FROM gnt ORDER BY gntnum3 INTO CURSOR gnt_gntnum3_partlabel', NULL, 100);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GNT                 ', N'RN        ', N'          ', N'X', N'SELECT rn,bkchapvers,word,isrn FROM gnt ORDER BY rn INTO CURSOR gnt_rn_partlabel', NULL, 101);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GNTSTRU             ', N'COLORD    ', N'COLNAM    ', N'1', N'SELECT COLORD, COLNAM from GNTSTRU ORDER BY COLORD   into cursor GNTSTRU_COLORDlabel', NULL, 102);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GRAMCLAS            ', N'GRAMCLAS  ', N'GCLASSNAME', N'1', N'SELECT GRAMCLAS, GCLASSNAME from GRAMCLAS ORDER BY GRAMCLAS   into cursor GRAMCLAS_GRAMCLASlabel', N'The relation between lxclass and GRAMCLAS is
	GRAMCLAS=UPPER(lxclass)
because gramclas=O is split into 
	lxclass=O with cat=S
	lxclass=o with cat=J
Thus allowing lxclass to have a default function (lexical category) and classtyp (standard, organizer, conjunction)
	neither of which gramclas has.

It should also be noted that gramclass is merely the original 11-class GRAMCLASS SYSTEM,
	not the original Gramclass values, which are preserved in gnt.gramclas1.', 103);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GRAMSOURC_CRITIQ    ', N'PRK1ISSU  ', N'ISSUE     ', N'1', N'SELECT PRK1ISSU, ISSUE from GRAMSOURC_CRITIQ ORDER BY PRK1ISSU   into cursor GRAMSOURC_CRITIQ_PRK1ISSUlabel', NULL, 104);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GRAMSOURC_DEF       ', N'PRK1GSDEF ', N'GTERM     ', N'1', N'SELECT PRK1GSDEF, GTERM from GRAMSOURC_DEF ORDER BY PRK1GSDEF  into cursor GRAMSOURC_DEF_PRK1GSDEFlabel', NULL, 105);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GREL                ', N'GREL      ', N'DESCR     ', N'1', N'SELECT GREL, DESCR from GREL ORDER BY GREL       into cursor GREL_GRELlabel', N'GREL, general grammatical relation, the chief of 10 representations of function, which itself is one of the two or three most imptant concepts in GNTGC (along with lexical category).
GREL fits into the following 6-level parent-child genealogies of grammatical functions for each word in gnt:
ac, acdfunc, grel1,GREL,hgrel ,report.
dfunc, acdfunc, grel1,GREL,hgrel ,report
HGREL also fits into the following 6-level hierarchy
hfunc,fpair,acfpair,HGREL,report.

Grel is the most important level of grammatical relations above the operational level. Grel is sumarized by its grandparent acdfunc. gnt.grel is transferred (autopopulated) from report.dbf to gnt by syntxsql1.prg. In half of the reports, the grel could be posted to gnt alone without the report and the syntxsql1.prg could autocalculate/resolve the report. 

 Of the 10 grammatical relations/functions, the 4 important ones are acdfunc and grel at the operational level for identification and acfpair and report for patterns, examples and constraints.

see es_hierarchy_of_grammatical_relations for the 10 representations of function.

What is the relation between the 61 grel (the fundamental concept of grammatical relation) and the 103 hgrel (the technical implementation with one hfunc/acfpair per hgrel)?
There are 61 grammatical relations. Each grel has one acdfunc. 47 of grel have one hgrel and one acfpair and one hfunc. All grel with substantival or adjectival hfunc have a 1-1 relation with hgrel. Some adverbial or conjunctive grel also have only one hgrel. But 14 grel with adverbial or conjunctive hfunc have more than one hgrel and acfpair and hfunc. These are natural because the concept in these grammatical relations is independent from the head component function. The 61 grel represent the human conceptual level. The 103 hgrel represent the more detailed technical level with one acfpair for each hgrel.
', 106);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GREL1               ', N'GREL1     ', N'DESCR     ', N'1', N'SELECT GREL1, DESCR from GREL1 ORDER BY GREL1      into cursor GREL1_GREL1label', N'GREL1 general grammatical relations is a generalization of grel (the main and most important level of grammatical relations above the operational level) for those who want to group the grammatical relations or see only 28 relations as opposed to 51. It is the highest level of grammatical relation below the strictly functional level. It is helpful in the hierarchy of grammatical relations and the table of contents, but in itself it is not a very important level. Of the 10 grammatical relations/functions, the 4 important ones are acdfunc and grel at the operational level for identification and acfpair and report for patterns, examples and constraints.


see es_hierarchy_of_grammatical_relations
', 107);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'HCFUNCSET           ', N'HCFUNCSET ', N'DESCR     ', N'1', N'SELECT HCFUNCSET, DESCR from HCFUNCSET ORDER BY HCFUNCSET  into cursor HCFUNCSET_HCFUNCSETlabel', NULL, 108);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'HCUSC               ', N'HCUSC     ', N'DESCR     ', N'1', N'SELECT HCUSC, DESCR from HCUSC ORDER BY HCUSC      into cursor HCUSC_HCUSClabel', N'In GNTGC, each NT word occurrence has a dfunc (and hfunc if it is a head) and a lexical category. One of the pillars (main purposes) of GNTGC is to compare the lexical and functions to see if they are default or changed. HUS and DUS give the limits of non-default functions.
', 109);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'HGREL               ', N'HGREL     ', N'DESCR     ', N'1', N'SELECT HGREL, DESCR from HGREL ORDER BY HGREL      into cursor HGREL_HGRELlabel', N'HGREL is a level of grammatical relation between grel and report. It is not a particularly public level. It is a technicality where each grel-acfpair is represented only once. It is not used (much?)  in the constraints.
see es_hierarchy_of_grammatical_relations
', 110);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'HLEMREPSEM          ', N'UK1HLRS   ', N'          ', N'n', N'SELECT uk1hlrs,lemma,report,semfunc FROM hlemrepsem ORDER BY uk1hlrs INTO CURSOR hlemrepsem_uk1hlrs_label', NULL, 111);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'HUSC                ', N'HUSC      ', N'DESCR     ', N'1', N'SELECT HUSC, DESCR from HUSC ORDER BY HUSC       into cursor HUSC_HUSClabel', N'REPLACE husc WITH  hlxcat+hfunc for (hdptr>0 OR class>'' '' AND periodcmpl=1) 
', 112);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ILLUSTRATIONS       ', N'PRK1ILLUS ', N'ILLUSTRAT ', N'1', N'SELECT PRK1ILLUS, ILLUSTRAT from ILLUSTRATIONS ORDER BY PRK1ILLUS  into cursor ILLUSTRATIONS_PRK1ILLUSlabel', NULL, 114);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'INHERITCOL          ', N'PRK1INHER ', N'          ', N'n', N'SELECT prk1inher,filnam,fk,pcolnam FROM inheritcol ORDER BY prk1inher INTO CURSOR inheritcol_prk1inher_label', NULL, 116);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'INTERFACE           ', N'PRK1IFACE ', N'INTERFACE ', N'1', N'SELECT PRK1IFACE, INTERFACE from INTERFACE ORDER BY PRK1IFACE  into cursor INTERFACE_PRK1IFACElabel', NULL, 117);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'INTERNETDEFINITIONS ', N'PRK1IDEF  ', N'DESCR     ', N'1', N'SELECT PRK1IDEF, DESCR from INTERNETDEFINITIONS ORDER BY PRK1IDEF   into cursor INTERNETDEFINITIONS_PRK1IDEFlabel', NULL, 118);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'INTIMLEV            ', N'INTIMLEV  ', N'DESCR     ', N'1', N'SELECT INTIMLEV, DESCR from INTIMLEV ORDER BY INTIMLEV   into cursor INTIMLEV_INTIMLEVlabel', N'13Oct18 system review (see filnam=INTIMLEV and projects.
Intimlev is a system of stratifying the intimacy level of modifiers (adjuncts) with their heads in the 6 adjunct-complements (iSVLMC), but mainly according to report-semfunc in repsemfunc.dbf.
Intimlev=ac except that it is a breakdown of ac=M. Its breakdown of ac=M is different from the acdfunc breakdown of ac=M in that it is more directly focused on the level of closeness than the function. They are both useful and the following xref sql takes them both into account.

SELECT i.roword,i.intimlev,d.roword,r.acdfunc,d.ac,count(*),MIN(a.gntnum),MIN(a.report),MAX(a.gntnum),MAX(a.report) from gnt a ,repsemfunc rr,report r,intimlev i,acdfunc d WHERE r.acdfunc=d.acdfunc AND a.report=rr.report AND a.semfunc=rr.semfunc AND rr.intimlev=i.intimlev AND a.report=r.report AND a.class>'' '' AND a.periodcmpl=''P'' GROUP BY i.roword,d.roword,r.acdfunc,d.ac,i.intimlev into cursor acdfunc_intimlev
', 119);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ISUBPOS             ', N'ISUBPOS   ', N'NPOS      ', N'1', N'SELECT ISUBPOS, NPOS from ISUBPOS ORDER BY ISUBPOS    into cursor ISUBPOS_ISUBPOSlabel', NULL, 120);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'JUSTREAS            ', N'JUSTREAS  ', N'DESCR     ', N'1', N'SELECT JUSTREAS, DESCR from JUSTREAS ORDER BY JUSTREAS   into cursor JUSTREAS_JUSTREASlabel', NULL, 121);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'JUSTTYP             ', N'JUSTTYP   ', N'DESCR     ', N'1', N'SELECT JUSTTYP, DESCR from JUSTTYP ORDER BY JUSTTYP    into cursor JUSTTYP_JUSTTYPlabel', NULL, 122);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LATCLASS            ', N'LATCLASS  ', N'LATINNAME ', N'1', N'SELECT LATCLASS, LATINNAME from LATCLASS ORDER BY LATCLASS   into cursor LATCLASS_LATCLASSlabel', N'LATCLASS (Latin class)
This 8-class set  dominated Europe for at least 1500 years. It was adapted from the Greek Thrax class. It demonstrates the truth that not all Indo-european class sets can be the same. Latin does not have a definite article (it got one later), so it had to drop the Thrax Class. But it preserved the participle, which the English system abhores as a class. It did so for the same obvious reason that the Greek system identified it in the first place. Greek and Latin are highly inflected languages. And so Declensions and Conjugations naturally divide all words into one of four classes. And Participles are one of the four.  As obvious as this point is, it is still more or less incomprehensible to modern English grammarians.  They know that the participle does not have a special entry in the lexicon. So for them it cannot be a lexical class.


', 123);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEMGOV_OPCASE       ', N'UK1LGOVOP ', N'          ', N'n', N'SELECT uk1lgovop,lemma,lexart,caseder FROM lemgov_opcase ORDER BY uk1lgovop INTO CURSOR lemgov_opcase_uk1lgovop_label', NULL, 124);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEMMA_ALIAS         ', N'PRK1LEMAL ', N'          ', N'n', N'SELECT prk1lemal,lemma2,lemma FROM lemma_alias ORDER BY prk1lemal INTO CURSOR lemma_alias_prk1lemal', NULL, 125);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEMREPSEM           ', N'UK1LRS    ', N'          ', N'n', N'SELECT uk1lrs,lemma,report,semfunc FROM lemrepsem ORDER BY uk1lrs INTO CURSOR lemrepsem_uk1lrs_label', NULL, 126);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEXART              ', N'LEXART    ', N'LADESCR   ', N'1', N'SELECT LEXART, LADESCR from LEXART ORDER BY LEXART     into cursor LEXART_LEXARTlabel', N'LEXART lexical article
lemma-LEXART is the UK for the lexeme. The purpose of lexart is to create a unique key for the lexeme.
(lemma alone without LEXART is UK for lexeme for all lexemes except 7: SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1)

The valid values of lexart are the nom-sgl articles (MFN) or blank
All nouns have lexart=MFN.
AUTOS (generic pronoun, class=o) also has the article in accordance with the lexical practice for O AUTOS "the same".
Normally in the GNTGC system, lemma is unique for the lexeme.
But there are 5 lemmaes, including AUTOS, that serve two lexemes (and so two different lexdif each).
SELECT * from lexeme WHERE lemma in (SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1) ORDER BY lemma,lexart INTO CURSOR lemma_with_2_lexart

TRICKY: lexart=O does not mean that the article is always masculine.
The lexart for ONOS is O, even though ONOS may take a femine article.
LEGIWN and BATOS have two different lexart for feminie and masculine because they refer to different things.

*************
Why are mart=lexart=ssart=2 used with three verbal ssmpl.sslemma and their mslexeme.mslemma,lexeme.lemma,mlexeme.mlemma when verbs do not have articles?
See lexart.comment under lexart=2.
SELECT ppmlemma,MIN(sslemma+mart),MAX(sslemma+mart),MIN(ppart),MAX(ppart) FROM parsedinfl WHERE lxclass=''V'' GROUP BY ppmlemma HAVING count(distinct sslemma)>1
The principal parts APEIMI, JLWSA, JRGJSA, SUNEIMI have two different mlemma/mslemma EIMI 1D, EIMI 3B, ALISKW, JLOW,  ARGEW, ERGEW .
mart=lexart=ssart=2 permits ppsmpl to have uk ppmlemma+mart and it allows lexemev to have uk lemma+lexart
ssmpl,msmpl,lexeme,mlexeme to have UK sslemma-ssart, mslemma-mart, lemma-lexart, mlemma-mart
************



*LEXART is also used to distinguish the ssmpl in ssmpl and MLEXEME.
This is more tricky than the in the LEXEME.
SELECT ssmpl FROM mlexeme GROUP BY ssmpl HAVING count(distinct lexart)>1

SELECT * from ssmpl WHERE ssmpl in (SELECT ssmpl FROM ssmpl WHERE lexart>'' '' GROUP BY ssmpl HAVING count(*)>1) ORDER BY ssmpl,lexart INTO CURSOR lemma_with_2_lexart

[24Jan11 LEXART now has the value 2 for two verb lemma (APEIMI, SUNEIMI with the root to go) to distinguish them from the morphologically identical compounds of EIMI to be] note that the simplexes have different accents.

*obsolete (lexart was previously called lexdif and did not apply to all the nouns.
LEXDIFis part of the key with lemma or lemma for LEXEME. (see nomen.dbf, the lexeme master for nomina words in gnt.dbf).

', 127);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEXART              ', N'LEXART    ', N'MWORD     ', N'2', N'SELECT LEXART, MWORD from LEXART ORDER BY LEXART     into cursor LEXART_LEXARTlabel', N'LEXART lexical article
lemma-LEXART is the UK for the lexeme. The purpose of lexart is to create a unique key for the lexeme.
(lemma alone without LEXART is UK for lexeme for all lexemes except 7: SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1)

The valid values of lexart are the nom-sgl articles (MFN) or blank
All nouns have lexart=MFN.
AUTOS (generic pronoun, class=o) also has the article in accordance with the lexical practice for O AUTOS "the same".
Normally in the GNTGC system, lemma is unique for the lexeme.
But there are 5 lemmaes, including AUTOS, that serve two lexemes (and so two different lexdif each).
SELECT * from lexeme WHERE lemma in (SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1) ORDER BY lemma,lexart INTO CURSOR lemma_with_2_lexart

TRICKY: lexart=O does not mean that the article is always masculine.
The lexart for ONOS is O, even though ONOS may take a femine article.
LEGIWN and BATOS have two different lexart for feminie and masculine because they refer to different things.

*************
Why are mart=lexart=ssart=2 used with three verbal ssmpl.sslemma and their mslexeme.mslemma,lexeme.lemma,mlexeme.mlemma when verbs do not have articles?
See lexart.comment under lexart=2.
SELECT ppmlemma,MIN(sslemma+mart),MAX(sslemma+mart),MIN(ppart),MAX(ppart) FROM parsedinfl WHERE lxclass=''V'' GROUP BY ppmlemma HAVING count(distinct sslemma)>1
The principal parts APEIMI, JLWSA, JRGJSA, SUNEIMI have two different mlemma/mslemma EIMI 1D, EIMI 3B, ALISKW, JLOW,  ARGEW, ERGEW .
mart=lexart=ssart=2 permits ppsmpl to have uk ppmlemma+mart and it allows lexemev to have uk lemma+lexart
ssmpl,msmpl,lexeme,mlexeme to have UK sslemma-ssart, mslemma-mart, lemma-lexart, mlemma-mart
************



*LEXART is also used to distinguish the ssmpl in ssmpl and MLEXEME.
This is more tricky than the in the LEXEME.
SELECT ssmpl FROM mlexeme GROUP BY ssmpl HAVING count(distinct lexart)>1

SELECT * from ssmpl WHERE ssmpl in (SELECT ssmpl FROM ssmpl WHERE lexart>'' '' GROUP BY ssmpl HAVING count(*)>1) ORDER BY ssmpl,lexart INTO CURSOR lemma_with_2_lexart

[24Jan11 LEXART now has the value 2 for two verb lemma (APEIMI, SUNEIMI with the root to go) to distinguish them from the morphologically identical compounds of EIMI to be] note that the simplexes have different accents.

*obsolete (lexart was previously called lexdif and did not apply to all the nouns.
LEXDIFis part of the key with lemma or lemma for LEXEME. (see nomen.dbf, the lexeme master for nomina words in gnt.dbf).

', 128);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEXEME              ', N'UK1LEX    ', N'          ', N'n', N'SELECT uk1lex,lemma,lexart FROM lexeme ORDER BY uk1lex INTO CURSOR lexeme_uk1lex_label', NULL, 129);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LEXEMEV             ', N'UK1LEXV   ', N'          ', N'n', N'SELECT uk1lexv,lemma,lexart FROM lexemev ORDER BY uk1lexv INTO CURSOR lexemev_uk1lexv_label', NULL, 130);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LOGOSOT             ', N'PRK1LOGOST', N'DESCRIP   ', N'1', N'SELECT PRK1LOGOST, DESCRIP from LOGOSOT ORDER BY PRK1LOGOST into cursor LOGOSOT_PRK1LOGOSTlabel', NULL, 131);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LOTYP               ', N'LOTYP     ', N'DESCR     ', N'1', N'SELECT LOTYP, DESCR from LOTYP ORDER BY LOTYP      into cursor LOTYP_LOTYPlabel', N'typ field is an attempt to sort out the observations
mod=		some kind of model equivalency between OTO and GNTGC.
mod<>		lack of equivalency
neg		I do not like the way something shows or works, but it is not an error
hierr		hierarchy error
', 132);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LXCAT               ', N'CATSTRUC  ', N'CATSTRUNAM', N'1', N'SELECT CATSTRUC, CATSTRUNAM from LXCAT ORDER BY CATSTRUC   into cursor LXCAT_CATSTRUClabel', NULL, 133);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LXCAT               ', N'CATSTRUC  ', N'LXCATNAME ', N'2', N'SELECT CATSTRUC, LXCATNAME from LXCAT ORDER BY CATSTRUC   into cursor LXCAT_CATSTRUClabel', NULL, 134);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LXCAT               ', N'LXCAT     ', N'CATSTRUNAM', N'2', N'SELECT LXCAT, CATSTRUNAM from LXCAT ORDER BY LXCAT      into cursor LXCAT_LXCATlabel', N'LXCAT  the lexical category of the word''s lxclass.
4Nov09
Class is a mere morphological subdivision of lexical class, which is a subdivision of lexical category.
Lexical Category is named after the default  function of the class, a generalization of class and the way to compare lexical and functions. Lexical category is the pivot point where function meets and dominates class. Lexical category is the embodyment of the counter-culture truth that syntactical function determines morphological class, and syntax is not built on the basis of class or morphology, i.e. that class is primarily a syntactical tag (at the lexical level not the occurrance level), only secondarily a morphological tag.
There are 2 kinds of functions, syntactical and lexical, variable for occurrence and invariant for default. (Use is the comparison between them.)
There are 2 kinds of functions, dependent and head
There are 3 kinds of functions, organizer, standard and conjunctive.

Although function has relational direction (dependent, head) and category does not,
	the category of organizer words/lexemes/classes is named after their default head component function
	the category of standard and conjunctive words/lexemes/classes  is named after their default standard or conjunctive function
	


Definition updated 11Aug09
Category is the default function of the word''s class.
Default function is the statistically predominant function of the class except that some pronouns are have an adjectival default function even though substantival is the statustically predominant function of pronouns.
These pronominal exceptions establish the proviso that no lexeme (lemma-lexdif) with an substantival default may ever have any instance of an adjectival function. In this way, pronouns with substantival default become like nouns. If substantival-default pronouns modify substantives in a case-concordant way (rare), they must be appositive (substantival) not attributive (adjectival).
Category is a property of class (all instances of the class have the same category) except that class=O has both category=S and J.
And in fact, one pronoun AUTOS, has both default functions depending on gmorphtag,
(gmorphtag=P3/X3 have cat=S while gmorphtag=AI/PI have cat=J).
(AUTOS is considered two different lexemes, a personal and impersonal one, both with gramclass=O,pronoun).
pronouns with the substantival category (default function) are personal and ALLJLWN and OSTIS.
The other pronouns have the adjectival default function.


Category is a generalization of the class. To some extent class and category and parts of speach are interchangeable terms in grammatical literature.
The the word category (the default function of the class) is primarily distinguished from the word function, which applies to the specific occurrance in context. Category however is proto-function.
Field created Nov 2007
lxcat is identical with category.

*original autopopulate routine.
REPLACE ALL cat WITH chrtran(a.class,''fpnMNOTI'',''VVVPSSBB'') FOR gramclas>'' ''
10Aug09 autopopulate refinement:
REPLACE cat WITH ''J'' for class=''O'' AND NOT LEFT(gmorphtag,2)$''X1,X2,X3,P1,P2,P3'' AND not lemma=''OSTIS'' AND not lemma=''ALLJLWN ''
(However, note that there is a provision for altering gramclas rarely, see gramcord_change.dbf. But these are mostly conjunctions.)



The (proximal) relation between superior and subordinate (head and dependent) consists of an ordered pair of roles:
The role consists of a pair: the default Gramcord category (from class), and the grammatical function, which may be default or altered.
The up role of the subordinate and the down role of the superior. Both roles are stored in the subordinate.
Each subordinate has only one uprole. Each superior has one or more down roles (stored on its individual subordinates).
Every word is independent (no superior) 7%, medial (both superior and subordinate) 40%, or terminal (no subordinate) 53%.
Medial words have both an up role and down role(s).


The lxcat are:
Organizer
	V verbal class=fpn
	P preposition class=PM
Standard
	B adverb	class=BIT
	J adjective
	S substantive class=NO
Conjunctive C
	
For more discussion, see syntprojlog 11Aug09.
	', 135);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LXCAT               ', N'LXCAT     ', N'LXCATNAME ', N'1', N'SELECT LXCAT, LXCATNAME from LXCAT ORDER BY LXCAT      into cursor LXCAT_LXCATlabel', N'LXCAT  the lexical category of the word''s lxclass.
4Nov09
Class is a mere morphological subdivision of lexical class, which is a subdivision of lexical category.
Lexical Category is named after the default  function of the class, a generalization of class and the way to compare lexical and functions. Lexical category is the pivot point where function meets and dominates class. Lexical category is the embodyment of the counter-culture truth that syntactical function determines morphological class, and syntax is not built on the basis of class or morphology, i.e. that class is primarily a syntactical tag (at the lexical level not the occurrance level), only secondarily a morphological tag.
There are 2 kinds of functions, syntactical and lexical, variable for occurrence and invariant for default. (Use is the comparison between them.)
There are 2 kinds of functions, dependent and head
There are 3 kinds of functions, organizer, standard and conjunctive.

Although function has relational direction (dependent, head) and category does not,
	the category of organizer words/lexemes/classes is named after their default head component function
	the category of standard and conjunctive words/lexemes/classes  is named after their default standard or conjunctive function
	


Definition updated 11Aug09
Category is the default function of the word''s class.
Default function is the statistically predominant function of the class except that some pronouns are have an adjectival default function even though substantival is the statustically predominant function of pronouns.
These pronominal exceptions establish the proviso that no lexeme (lemma-lexdif) with an substantival default may ever have any instance of an adjectival function. In this way, pronouns with substantival default become like nouns. If substantival-default pronouns modify substantives in a case-concordant way (rare), they must be appositive (substantival) not attributive (adjectival).
Category is a property of class (all instances of the class have the same category) except that class=O has both category=S and J.
And in fact, one pronoun AUTOS, has both default functions depending on gmorphtag,
(gmorphtag=P3/X3 have cat=S while gmorphtag=AI/PI have cat=J).
(AUTOS is considered two different lexemes, a personal and impersonal one, both with gramclass=O,pronoun).
pronouns with the substantival category (default function) are personal and ALLJLWN and OSTIS.
The other pronouns have the adjectival default function.


Category is a generalization of the class. To some extent class and category and parts of speach are interchangeable terms in grammatical literature.
The the word category (the default function of the class) is primarily distinguished from the word function, which applies to the specific occurrance in context. Category however is proto-function.
Field created Nov 2007
lxcat is identical with category.

*original autopopulate routine.
REPLACE ALL cat WITH chrtran(a.class,''fpnMNOTI'',''VVVPSSBB'') FOR gramclas>'' ''
10Aug09 autopopulate refinement:
REPLACE cat WITH ''J'' for class=''O'' AND NOT LEFT(gmorphtag,2)$''X1,X2,X3,P1,P2,P3'' AND not lemma=''OSTIS'' AND not lemma=''ALLJLWN ''
(However, note that there is a provision for altering gramclas rarely, see gramcord_change.dbf. But these are mostly conjunctions.)



The (proximal) relation between superior and subordinate (head and dependent) consists of an ordered pair of roles:
The role consists of a pair: the default Gramcord category (from class), and the grammatical function, which may be default or altered.
The up role of the subordinate and the down role of the superior. Both roles are stored in the subordinate.
Each subordinate has only one uprole. Each superior has one or more down roles (stored on its individual subordinates).
Every word is independent (no superior) 7%, medial (both superior and subordinate) 40%, or terminal (no subordinate) 53%.
Medial words have both an up role and down role(s).


The lxcat are:
Organizer
	V verbal class=fpn
	P preposition class=PM
Standard
	B adverb	class=BIT
	J adjective
	S substantive class=NO
Conjunctive C
	
For more discussion, see syntprojlog 11Aug09.
	', 136);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LXCLASS             ', N'LXCLASS   ', N'LXCLASSNAM', N'1', N'SELECT LXCLASS, LXCLASSNAM from LXCLASS ORDER BY LXCLASS    into cursor LXCLASS_LXCLASSlabel', N'lxclass (lexical class) the primary conceptual class in GNTGC.
gramclas=upper(lxclass),  they only differ in class=Oo.
(Note that the original gramclas is gramclas1, not gramclass.)
see class.dbf (in roword order) for an outline of the 14 parsing classes and their default functions and their English definitions in relation to the 12 lexical classes.

Parsing class is a subdivision of lexical class (lxclass), which is a subdivision of default function.
Category identifies the class/lxclass default function (not the occurrance function), the default function of the class. Default function is  a generalization of class/lxclass and the way to subordinate class to function. Use comparison is the pivot point where function meets and dominates class. Default function is the embodyment of the counter-culture truth that syntactical function controls morphological class, and syntax is not built on the basis of class or morphology, i.e. that class is primarily a syntactical tag (at the lexical level not the occurrance level), only secondarily a morphological tag.


1. Each lxclass has only one default function (cat), more specifically one default head component function (cathfunc) and one default dependency function (catdfunc).
2. Each lexeme (lemma+lexdif) has only one lxclass.

According to Trask, class is now properly form class. The generic term class has been abandoned by good gramerians because it is inconsistently based on function and morphology and not consistently defined between various grammar systems. He is right.
In GNTGC, both parsing class and lxclass are form classes.
lxclass is divided several ways:
inflected NJOoAV,	unparsed PMBITC
standard NJOoABIT, organizer VP, conjunctive C
syntactical-function NJVPBC, morphological-lexical OoAMIT
open NJBV, semiclosed IMT, closed OoAPC (according to the lexeme count)
frequent NJOAVPC (8-28,000), medium BTo (3-5000), infrequent IM (under 1000) (according to occurrance count)

There are 6 main definitions of class in the GNTGC system (besides reference classes), but lxclass is the real class, conceptually.
6	basic lexical nomen-based class (1 nomclass per lexeme), not functional
		(similar to classical parts of speach except combine participle with verb as verb) (NOVPBC)
8	classical part of speach (NOApVPBC) also called thraxclass, neither functional nor lexical (clasclass and latclass are variants)
	these systems that make participles a class are all morphology-based, pre-lexical, prior to the widespread existence of lexicons.
11	revised Gramcord class (NJOAVPMBITC) [revised gnt.gramclas is only the 11-type. gramclas1 is the actual original, with different values.] not functional, not form classes [gramclass is a variant of traditional class, tclass]
12	lexical-functional class (lxclass: 1 functional class per lexeme, one default function=cat per functional class
							like gramcord class except breakdown of pronoun=O/o) (NJOoAVPMBITC)
14	pragmatic (parsing) class (like lxclass except verb lexsclass=V is broken out into sublexical=f/n/p (NJOoAfnpPMBITC) my pragmatic programmatic working gnt.class used in syntxsql and report, not lexical, based on the 7 parsing parameters.
	pragmatic class is a mere administrative and programatic convenience having secondary theoretical significance.
(11	the original Gramcord class (gramclas1), not functional, not form cass, not lexical)
(note that the original Gramcord 11 class system is potentially lexical, but not actually. 
(The revised Gramcord system in GNTGC is the same original 11-class system but with reassigned values to make it lexical)
6 default functions are a kind of class, a functional generalization of lxclass. They are lexical, but not form classes. (cat=NJVPBC)

The progression below shows the derivation by splitting from the simplest (nomclass) to the most differentiated (parsing class) of the first 5. Original Gramcord class is not included. Functions are not in the sequence because they are a generalization, not a division in the sequence.

6 8 111214 	6 
N N N N N		S
O O O O O		S
N N J* J  J		J
O O O o* o		J
O A* A A  A		J
V  p*V*V  p*	V
V  V  V V  f*		V
V  V  V V  n*	V
P  P P P  P	 	P
B  B M*M M 	P
B  B B B  B 	B
B  B I*  I    I 	B
B  B T*T T  	B
C C C C C 	C
* shows the change from the previous column

Each lxclass,thrasclass,gramclass has a unique nomclass.
Each class (pragmatic class) has a unique lxclass,thraxclass,gramclass.

The hierarchical relations between the 5 classes (gramcord1 is only related thru gramcord_change)
			nomclass
lxclass	thraxclass	gramclass
			class
			
Purposes of the 6 classes:
nomclass: the umbrella. all classes belong to a unique nomclass and all lexemes have a unique nomclass.
			nomclass is a more logical variant of the thraxclass (not used in the system)
lxclass:	the principal conceptual class in GNTGC. each lexeme has a unique lxclass. each lxclass has a unique default function (category). It is a form class, unlike all its predecessors. It is a functional class, unlike all its predecessors.
thraxclass:	 the original historical classical 8 parts of speach. (not lexical, not used in the system)
gramclass: inhereted from Gramcord. altered per occurrance but not in the 11 class system outline.
				(not used in the system because not functional)
original gramclass: the classes exactly as they were inherited from Gramcord (not used in the system because neither functional nor lexical).
pragmatic parsing class: used in most of the constraints: report.rclass,report.sclass and syntxsql.dbf 
				(the primary class in use in the GNTGC programmatic consistency validations)
				Like thraxclass and gramclass, class is not a lexical class. It is sublexical in the verb.

The 6 default functions are a functional (syntactical) non-morphological generalization of class. 
Function is syntactical. Use comparison links class and function. Function is per occurrance. But when function is considered per lexeme and per class it is called lexical category.

From most general to most specific:
category, class, lexeme, occurrance.

Trask considers category more well-defined than class, which is true in English but not in Greek. Modern constituent structure grammar typically considers category more objective than class, but inconsistently their category is mere occurrance class, not even lexeme class, let alone default lexeme function.
				
Motivations for developing the different classes.
    Generally Thrax (the original classical 8 parts of speach) is a mixture of form class ideas and default functions. The most important thing to recognize when criticizing Thrax class is that it was not intended to be lexical because there was no lexicon or lexemes then. Greeks never even separated their words when writing. The term LOGOS in MEROI LOGOU does NOT refer to a vocabulary word. LOGOS NEVER means (isolated) vocabulary word in Greek (that is LEXIS). The only occurrence of LEXIS in the Bible is in derision (after he had finished his disconnected words)
    
 Thrax tried to separate function out of class (the class nomen was divided functionally into substantiva and adjective, which were not lexeme classes.)  Even though Thrax knew that the participle would be included with the verb under the same lexical entry (lemma) if lexicons existed, he considered the participle so complex and significantly different that he broke it out from verbs as a separate morphological class for pragmatic reasons, violating the lexeme class idea. gramclas/lxclass just put the participles back with their verbal lemma to form lexeme classes. Virtually all conceptual class systems since Thrax do that.  The post-Thrax classical system and all class systems after Thrax also recognized that there is something lexically and morphologically different about the adjectiva and substantiva in the nomen in addition to their functional differences. Most class systems since, even from ancient times, have tried to separate the noun and adjective classes, even though inconsistently they failed to do the same thing for the pronomina, which have the same problem. Likewise, most class systems have failed to sort out the morphological and functional dimensions of the substantiva-adjectiva divide within the pronomina, and confusion generally still reigns in this area throughout the europeanized world (not just in English) after 2000 years.
     There are generally two class systems in existence, lexeme class and occurrance class. Uninflected English generally does not have true lexemes because there is such a high rate of class crossover within the same word form (noun words can be used as adjectives or verbs etc. etc). So English lexicons are virtually trapped into listing occurrance classes (classes dependent on the context) which are not lexical properties even though they are in lexicons. They are reduced to listing the primary classes, making class a syntactical attribute rather than a lexical one. Most modern grammar worldwide is very heavily influenced by Chompsky and English grammar. Most modern grammar mistakenly has wished to start with objective morphological class and derive syntactical function second on a morphological basis. In reality, class was always inescapably partly syntactical. In contrast to the English occurrance classes, inflected languages like Greek generally have true lexemes where the lemma has only one primary class. In Greek, the lemma for the verb love is different from the noun love. So lexeme classes have always been a goal of classical grammar after Thrax. Bauer largely sticks to lexeme classes.  Unlike Gramcord, Bauer also largly sticks to form class. In this system, even if an adjective is used as a noun in a particular context, it still retains its adjective class. Inconsistently, if an adjective or conjunction is used as an adverb, the general system is to reclassify it. Gramcord was heavily influenced by both the classical lexeme class system and the modern occurrance class system. Some adjectives like IOUDAIOS retain their adjective class (the lexeme class) when used as nouns. But others like EFESIOS use the occurrance class system and become nouns when used as nouns.
   Bauer generally tried to follow the post-Thrax classical system, although not completely consistently. Gramcord usually followed Bauer, but sometimes used the modern occurrence class system.  In contrast to the primarily morphological and lexical systems, the GNTGC operates in a more favorable environment to develop a comprehensive rational system, namely the syntactical environment. It is more favorable because classes were always partly syntactical, and the morphology-syntax division was always doomed.  Classes are essentially a grouping of syntactical relations with some morphological elements thrown in. The big problem has always been the cross-class use of lexemes. The GNTGC in its syntactical environment is in a position to address the cross-class use wholistically by the mechanism of separating out the default function (lexical category) of classes from the occurrance function of the lexemes.  Class is a morphologically charged default syntax function for the lexeme. Function is the context related class of the occurrance.
     So what did GNTGC lxclass do to gramclass? First, it made it a lexical class. Each lexeme now has only one class. This is the progress from the original gramclass1 to the gramclass in GNTGC.  This goes back in direction of the classical Bauer classes (lexeme classes) and totally eliminates the modern occurrance classes. It also follows the Bauer direction in basing class more on morphology than mere usage (form class).  GNTGC lxclass is more morpholigical and more lexical than either Bauer or Gramcord, carying through those classical directions more consistently.  In GNTGC the Gramcord classes were changed on 180 lemmas (2840 occurrances). Second, GNTGC split the pronoun into the substantival class and the adjectival class, consistently, just as the nomen was split into noun and adjective, in order to make lxclass fully functional for the first time rather than just partially funcional. Gramclass has 11 classes, but lxclass has one more, class=o. The conceptional reason for splitting the pronouns into two classes is identical to the post-Thrax classical reason for splitting the nomen into substantiva and adjectiva, so that each class may have one default function (lexical category).  Even though a word with one class can be used as another functional class in some occurrance, a particular feature of all class systems is that substantival classes (noun and personal pronoun) may never be used adjectivally, and if any occurrence of the lexeme is ever used adjectivally, the whole lexeme cannot be substantival. Since pronouns are frequently adjectival but 95% substantival, and the personal pronouns are entirely substantival, pronouns as a whole cannot be in a substantival category of pronouns, but it is also a misrepresentation of them to characterize them as adjectival. Almost all grammars keep silent about this glaring inconsistency between their treatment of the nomina and the pronomina.
     Finally, the pragmatic parsing classes that break the verb into three classes based on mood where developed by the GNTGC for identically the same pragmatic reasons that Thrax separated the participles out from the verbs even though he knew that they belonged to the same lemma and thus violated the lexeme class idea of each lexeme having one class.  The differences syntactically between participles and finite verbs are so great that they are of the magnitude of the difference between adverbs and prepositions.
     It is possible to group classes and subclasses in different ways without materially affecting the grammar system. Many grammarians separate out subordinators as a different class from coordinating conjunctions. Many, like classical grammar, include interjections and particles with adverbs. Some like Thrax put improper prepositions with adverbs while others like OTO put them with prepositions, while other like Gramcord or Bauer separate them out.  From the GNTGC perspective, the six functions are lines that should not be crossed in any class regroupings: substantival, adjectival, adverbial, verbal, prepositional, conjunctival (here articular is included under adjectival).  Most class systems violate this grouping in the pronoun class, for some pecular reason for which I find no explanation.  Why has the functional division of the nomen into substantiva and adjectiva been a 2000 year-long battle royal and the identical division of the pronomen been virtually ignored in most grammatical systems?  I think it is due to the tenacious but mistaken idea that classes are morphological and objective and that syntax is built up on that morphological foundation. My thinking is that class has an inescapably syntactical dimension and that, to a large extent, occurrance class is a generalization of syntactical grammatical relations, and that lexeme class is a generalization of occurrance class. This is why it was the GNTGC program in reforming the classes to bring the functions over top of the classes and force the classes to conform to the default functions by creating the new adjectival pronoun class. It is also why the 7 lexical classes, while forming a conceptual umbrella over all the classes, are not actually used because they do not have unique default functions. (written 4Nov09)


*****lxclass IN CLASS
lxclass functional class is a breakdown of lexeme class, almost identical to Gramclass.
see dbfcols.filnam+colnam=GNT.lxclass and class.dbf for a comprehensive overview of class (&category)

Of the 6 classes lxclass is the most important one conceptually.
	2. lxclass, 3. class8=thraxclass, 4. gramclass are 3 different breakdowns of 1. nomclass (one class per lexeme)
	5. class (pragmatic class used in constraints) is a breakdown of all three mid-level classes.
	6. gramclas1 is the original gramclass (gramclass is merely the 11 class system. see gramcord_change.dbf)
lxclass is the only one of the 6 that has one default function (lexical category) per class.
Functional is like Gramclass except that pronouns are divided into the substantival pronouns (CLASS=O) and adjectival pronouns (class=o).

gramclas=upper(lxclass), the primary class in GNTGC. they only differ in class=Oo.






', 138);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'M4CLASS             ', N'M4CLASS   ', N'DESCR     ', N'1', N'SELECT M4CLASS, DESCR from M4CLASS ORDER BY M4CLASS    into cursor M4CLASS_M4CLASSlabel', N'M4CLASS the four basic distinct morphological classes (unparsed, strictly conjugational, strictly declensional, both conjugational and declensional),
	a generalizatin of class (not of lxclass).
	
M4class (the four major morphological classes) is an important concept, not merely theoretical or accademic. It is the reason that class is actually more promary than lxclass and not a mere technical breakdown of lxclass-mood. The ancestry of class runs back through thrax class to m4class (to inflected).
Simultaneously, another alcestral line runs back through lxclass to lxcat (providing the core ability of GNTGC to compare default function with the fixed class of the lxclass or class.
	
As for class, The four natural divisions of morphological class are first parsed and unparsed. Then the inflected are broken into conjugational or declensional or both (participles),
The six unparsed classes are morphologically indistinct. Proper prepositions are the most distinct. Five of the six monosyllabic prepositions are morphologically distinct from any other unparsed word, but ony one of the eleven disyllabic prepositions is morphologically distinct, even though the prepositions have an internal consistence among themselves. The WS termination indicates the adverb, but only a minority of them have it. However, overall the class of the unparsed (which many just call particles) is often ambiguous and syntactically variable. KAI can be a conjunction or an adverb. EWS, MECRI, ACRI can be prepositions or subordinating conjunctions. The prepositions are regularly used with infinitives as subordinators in a subordinate adverbial clause. So there is basically only one distinct unparsed class which falls into six lexical unparsed classes. However, since lexemes are also morphological by their stem morpheme, not merely inflected terminal morphemes, the six six classes can still correctly be said to be morphological. GNTGC still calls them morphological. It only groups the 14 morphological classes (class.class) into four distinct morphological classes (class.m4class)

The crossover between adjectives and nouns is so frequent that Thrax just made one class, the nomen. And the crossover between adjectives and pronouns is often arbitrary and different people classify some lexemes differently. Articles are just pronouns and there is no morphological difference between personal and generic pronouns. So, like unparsed, declensional is all one morphological class. Participles differ from verbs in that they have declensional endings, although they are still conjugational in tense and voice. But infinitives are morphologically with finite verbs basically, even though they lack number and person, which is where Thrax put them. So there are only four distinct morphological classes, unparsed, conjugational, declensional and both. However, the choices of class beyond that point are more subjective and subject to the classifier. Thrax was conservative and only took eight classes. His criteria were definitely not based on the lexicon lexeme since he did not put participles with verbs. And they were definitely not strictly functional since he put improper prepositinos with adverbs and adjectives together with nouns in the nomen. And they were definitely not strictly morphological since he separated out the definite article as a class from the pronouns where they definitely belong, as witnessed by the indefinite article TIS. Starting a long trend that has lasted full force until the present, except with GNTGC, Thrax started class (parts of speach) as a subjective and somewhat arbitrary and confused mixture of morphology and syntactical function.  Even GNTGC does not entirely break this tradition. GNTGC merely assigns each each lexeme-mood a fixed, invariant class (consistent with a default function) and then allows the function of the individual occurrences to vary with the context.


m4class was added 25Aug15 as a subdivision of inflected and a generalization index level between unparsed and class, although both the concept and terminology have been firmly in place since the very beginning when lexical classes were distinguished from Thrax classes.
', 139);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MART                ', N'MART      ', N'DESCR     ', N'1', N'SELECT MART, DESCR from MART ORDER BY MART       into cursor MART_MARTlabel', N'MART normally follows the gender for nouns. If nouns have different gender and declension, they have different MART. (O ZJLOS, TO ZJLOS)
However a few nouns with 2 genders have only one MART/LEXART if they have the same declension and meaning (O QURWROS)


**********
Why are mart=lexart=ssart=2 used with three verbal ssmpl.sslemma and their mslexeme.mslemma,lexeme.lemma,mlexeme.mlemma when verbs do not have articles?
See lexart.comment under lexart=2.
SELECT ppmlemma,MIN(sslemma+mart),MAX(sslemma+mart),MIN(ppart),MAX(ppart) FROM parsedinfl WHERE lxclass=''V'' GROUP BY ppmlemma HAVING count(distinct sslemma)>1
The principal parts APEIMI, JLWSA, JRGJSA, SUNEIMI have two different mlemma/mslemma EIMI 1D, EIMI 3B, ALISKW, JLOW,  ARGEW, ERGEW .
mart=lexart=ssart=2 permits ppsmpl to have uk ppmlemma+mart and it allows lexemev to have uk lemma+lexart
ssmpl,msmpl,lexeme,mlexeme to have UK sslemma-ssart, mslemma-mart, lemma-lexart, mlemma-mart
', 141);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MJSTRUCTYP          ', N'MJSTRUCTYP', N'DESCR     ', N'1', N'SELECT MJLXSTRUCTYP, DESCR from MJLXSTRUCTYP ORDER BY MJLXSTRUCTYP into cursor MJLXSTRUCTYP_MJLXSTRUCTYPlabel', N'SELECT b.mjlxstructyp,b.import,b.descr,a.depcnt,a.* from gnt a,mjlxstructyp b WHERE senp=5188 AND a.mjlxstructyp=b.mjlxstructyp ORDER BY b.roword,a.rn
', 143);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MLEXEME             ', N'UK1MLEX   ', N'          ', N'n', N'SELECT uk1mlex,mlemma,mart FROM mlexeme ORDER BY uk1mlex INTO CURSOR mlexeme_uk1mlex_label', NULL, 144);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MOOD                ', N'MOOD      ', N'MDESC     ', N'1', N'SELECT MOOD, MDESC from MOOD ORDER BY MOOD       into cursor MOOD_MOODlabel', N'Mood is from gramcord: IMSOPN

*******************this system below was abandoned Oct 2007.
The P/P/N were incorporated in gnt.class

mood was originally the same as in gcvers2.gmorphtag.
However, that is transferred (stored ) to mood1=original full value

mood has been reduced to:
blank - (gramclas<>''V'')
F - finite (gramclas=V and mood$''ISOM''
P - participle (mood=P)
N - infinitive (mood=N)
', 147);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MOODJUST            ', N'MOODJUST  ', N'DESCR     ', N'1', N'SELECT MOODJUST, DESCR from MOODJUST ORDER BY MOODJUST   into cursor MOODJUST_MOODJUSTlabel', NULL, 148);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MSCJUG              ', N'MSCJUG    ', N'DESCR     ', N'1', N'SELECT MSCJUG, DESCR from MSCJUG ORDER BY MSCJUG     into cursor MSCJUG_MSCJUGlabel', N'MSCJUG one of two 3-byte simplex conjugation codes (proper data of ssmpl.dbf) 9Feb10
They are both valid from the highest level ssmpl down to mlexeme,ppproto,ppmlemma,augtrunk,instanc,gnt.dbf.
There are 25 codes.
It consists of the composit primary conjugation (cjug) for ppart=1,2,3.
(the conjugation codes for the last 3 principal parts are unique within the first three, and are not needed for the unique lexical code for conjugation)
How do the two codes (mscjug/msvstemiw) differ?
mscjug is based on the actual (programmatically validated) cjug codes for the first 3 principal parts.
In contrast, msvstemiw is a very good quality, intuitively comprehensible conjunction code based partly on the stem analysis.
(It was developed programmatically, somehow now hard to recover, for ptrunk.dbf).
It is worth examining the msvstemiw table and the distribution sql associated with the table.

However it is clear that the formation of mscjug only applies to primary conjugations, not to second conjugations (secjug=2).
So MSCJUG does not mean that every inflection follows the mscjug paradigm in mscjug_termin, only 98.5%. 1.5% are secjug=2.
SELECT secjug,* FROM gnt WHERE lxclass=''V'' AND LEFT(mscjug,1)<>cjug AND ppart=''1''
SELECT secjug,* FROM gnt WHERE lxclass=''V'' AND substr(mscjug,2,1)<>cjug AND ppart=''2''
SELECT secjug,* FROM gnt WHERE lxclass=''V'' AND substr(mscjug,3,1)<>cjug AND ppart=''3''

sele * from gnt where lxclass=''V'' and empty(secjug) and (LEFT(mscjug,1)<>cjug AND ppart=''1'' OR substr(mscjug,2,1)<>cjug AND ppart=''2'' OR substr(mscjug,3,1)<>cjug AND ppart=''3'')
see sqlnum=618

30Sep12
How do MSCJUG and MSVSTEMIW compare. They are independent methods that both go all the way up to the morphological simplex but do not correlate well.
SELECT msvstemiw,mscjug,sum(cnt) FROM parsedinfl WHERE lxclass=''V'' AND stdm=''S'' GROUP BY msvstemiw,mscjug

My opinion is that the first method is cruder and the second one is more precise, but the first method can be reduced to an exact relation with  termin in all six ppart (see mscjug_termin.dbf), while the second cannot.

For a discussion of the options between cjug and cjug6, see multisubcoldef.dbf

*comparison of cjug/mscjug
CJUG is unique per mslexeme-ppart
MSCJUG is the cjug for the first 3 principal parts. 
MSCJUG is unique per mslexeme (basically the concatination of cjug for the first three principal parts)
CJUG and MSCJUG have a many-to-many relation with eachother. They are not parent and child. MSCJUG does not fit in cjug.dbf.

SELECT mslemma,ppart FROM parsedinfl GROUP BY mslemma,ppart HAVING count(distinct mscjug)>1
SELECT mslemma FROM parsedinfl GROUP BY mslemma HAVING count(distinct mscjug)>1
', 149);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MSVSTEMIW           ', N'MSVSTEMIW ', N'DESCR     ', N'1', N'SELECT MSVSTEMIW, DESCR from MSVSTEMIW ORDER BY MSVSTEMIW    into cursor MSVSTEMIW_MSVSTEMIWlabel', N'msvstemiw.msvstemiw  the second system of verbal simplex conjugation 
(see also mscjug)

This verbal simplex conjugation is of a very broad character based on roots and stems and the W/MI dichotomy.

Each verbal ssmpl (lxclass=''V'') has a unique msvstemiw. (see ssmpl.dbf)

This conjugational attribute is extracted up the chain from parsedinfl to augtrunk, ppmlexeme,mlexeme,msmpl,msvstemiw.
The appearances in the lower tables of the chain are redundant since it is all theoretically inherited from msmpl, although it is acutally extracted up the other way by morphchain.prg.

[this system was actually developed in instanc.dbf and ptrunk.typ13lx prior to ever starting the syntax project in 2005]


30Sep12
How do MSCJUG and MSVSTEMIW compare. They are independent methods that both go all the way up to the morphological simplex but do not correlate well.
SELECT msvstemiw,mscjug,sum(cnt) FROM parsedinfl WHERE lxclass=''V'' AND stdm=''S'' GROUP BY msvstemiw,mscjug

Both systems are extensively developed and non-trivial and complement eachother. Only the msvstemiw system is more root-stem oriented and the mscjug system is more integrated with the back-termin and all the constraints.
', 150);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MSVSTEMTYP          ', N'MSVSTEMTYP', N'DESCR     ', N'1', N'SELECT MSVSTEMTYP, DESCR from MSVSTEMTYP ORDER BY MSVSTEMTYP   into cursor MSVSTEMTYP_MSVSTEMTYPlabel', N'msvstemtyp is an morphological simplex (mssmpl) attribute taken over the ppstemtyp. It is part of the stem coding system (msvstemtyp,ppstem,ppstemtyp,vssuffix)
Unlike the mscjug (which is for the first three principal parts) and msvstemiw (which is not well validated), the stem system is only for ppart=1,3,6 (tens=P/A).
SELECT mslemma,mart,MIN(msvstemtyp),MAX(msvstemtyp) FROM parsedinfl WHERE NOT EMPTY(msvstemtyp) GROUP BY mslemma,mart HAVING count(distinct msvstemtyp)>1

Coding scope in parsedinfl:
A large number of parsedinfl attributes are non-normalized, feeding into the morphchain extractions. Unlike most non-normalized parsedinfl attributes which are common to the mlexeme or mslexeme, the four stem attributes are only coded on pplemml=L and tens$''AP''
', 151);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MSVTYP              ', N'MSVTYP    ', N'DESCR     ', N'1', N'SELECT MSVTYP, DESCR from MSVTYP ORDER BY MSVTYP     into cursor MSVTYP_MSVTYPlabel', NULL, 152);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MULTISUBCOLDEF      ', N'PRK1MSCD  ', N'DESCR     ', N'1', N'SELECT PRK1MSCD, DESCR from MULTISUBCOLDEF ORDER BY PRK1MSCD   into cursor MULTISUBCOLDEF_PRK1MSCDlabel', NULL, 153);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'NEGMORUL            ', N'NEGMORUL  ', N'DESCR     ', N'1', N'SELECT NEGMORUL, DESCR from NEGMORUL ORDER BY NEGMORUL   into cursor NEGMORUL_NEGMORULlabel', N'NEGMORUL (the rule for determining the negative mood (OU/MJ) of the negative as either invariant to the part or dependent on the negative mood cue verb (usually the matrix verb of the negative if the head of the negative is not a verb).
The 5 values (12MOF) are constrained syntxsql and described by the master lookup NEGMORUL.dbf.
(see negmorul.comment under negmorul.negmorul=1 for a distribution of the 5 negmorul as they apply to the negative words
(70% for negmorul1, about 10% for negmorul=MOF)

Every negative is in some construction part, possibly more than one. Every negative in gnt is in some construction part (cnstpart5,cnstpmast) that is subject to a negmorul.
[SELECT * from gnt WHERE negptr>0 AND NOT gntnum in (sele a.gntnum FROM cnstpart5 a,cnstpmast b WHERE a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart AND b.negmorul>'' '')]

The relation between negmorul>'' '' and negallsom=A/P/N (all/part/none), where a part usually strictly negative or strictly non-negative, but a few parts allow both positive and negative:
Most negatives (all except a few OUDE/MJDE) are in a strictly negative part (cnstpmst.negallsom=''A''):
[SELECT * from gnt WHERE negptr>0 AND NOT gntnum in (sele a.gntnum FROM cnstpart5 a,cnstpmast b WHERE a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart AND b.negmorul>'' '' AND negallsom=''A'')]
Most cnstmast.negmorul>'' '' have negallsom=A, but a few have negallsom=S.
All construction parts that are purely negative have negmorul>'' ''. Most negallsom=S do not have negmorul>'' ''.
It might seem that all optionally negative construction parts should have a negmorul or none should have one, to be consistent. Similarly, it might seem good to occasionally add negmorul to some of the construction parts with negallsom=S. However that would not be a good idea. First, it would add extra confusion and unnecessary exceptions to the rules in syntxsql without accomplishing any good purpose (it would be impossible to give them all negmorul). In general, except for a few stray OUDE/MEDE, each negative is in some strictly negative part (subject to a certain negmorul) and that part and its negmorul takes priority over the other, more diluted parts that are only sometimes negative. Giving the partially negative parts a negmorul would conflict with the primary negmorul of the negative because generally the various negatives from some partially negative part are in various purely negative parts also, with various negmoruls. So those partially negative parts should be left ungoverned by negmorul. But a few partially negative parts (like 100) need negmorul anyway to cover the few stray OUDE/MEDE that are not in any purely negative part. 

Actually the LACK of negmorul for most of the partially negative parts is essential to the proper maintenence of the whole negative system. Most constructions are not manually coded in the construction system itself but entirely autogenerated by the regenprg/regensql in the construction by cnstpart5.prg frequently from triggers outside the construction system (triggers like report, negptr, fpair, lemma, juxtaposition, sequence). The cnstpart5 fallthrough logic first does all negatives with fixed negmorul (=O/M). Then it does the rest, but sometimes excluding the ones with fixed negmorul from the regeneration conditions.

It would seem possible that allowing a particular negative occurrance to be part of several negative constructions simultaneously (with potentially conflicting negmorul''s) would expose the negative system to frequent conflicts (entries in exapproved.dbf). But this is usually not the case because most negatives are either only in one construction or their typical dual construction patterns cooperate rather than conflict.
(Later: Note that the above drivvle is not correct because ALL negallsom=A/S have negmorul>'' ''.) The part about the FIXED negmorul coming first in the fallthrough logic is correct and important. For example, the negatives in a part subject to negmorul=1 (take the negmood from the mood cue verb) is excepted in the instances where that particular negative is ALSO in another construction whose part is subject to a fixed negmorul, which trumps the general negmorul=1.

*parts per negative
SELECT a.gntnum,count(*) FROM gnt a,cnstpart5 b,cnstpmast c ;
	WHERE a.negptr>0 AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND c.cnstpart=b.cnstpart;
	GROUP BY a.gntnum INTO CURSOR temp1
*1.26 avg. 5 max.	SELECT avg(cnt),MAX(cnt) FROM temp1

*ruled parts per negative (all negatives) (1034)
SELECT a.gntnum,count(*) FROM gnt a,cnstpart5 b,cnstpmast c ;
	WHERE a.negptr>0 AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND c.cnstpart=b.cnstpart and negmorul>'' '';
	GROUP BY a.gntnum INTO CURSOR temp1
*1.26 avg. 5 max

*fixed parts per negative (212=20%)
SELECT a.gntnum,count(*) FROM gnt a,cnstpart5 b,cnstpmast c ;
	WHERE a.negptr>0 AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND c.cnstpart=b.cnstpart and negmorul$''MO'';
	GROUP BY a.gntnum INTO CURSOR temp1
*1.00 avg. 2max (only 1 negative is in 2 different fixed rule parts


', 154);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'NOMCLASS            ', N'NOMCLASS  ', N'NOMCLASNAM', N'1', N'SELECT NOMCLASS, NOMCLASNAM from NOMCLASS ORDER BY NOMCLASS   into cursor NOMCLASS_NOMCLASSlabel', N'nomclass - Nomen-based Class 
nomen, pronoun,verb,preposition,adverb,conjunction
They are partly functional and partly morphological.
They are the same as the classical parts of speach, except that participles and verbs are combined,
	as in Gramcord and lexicons,
	because it is desirable to have one lexical class per lexeme,
	and the artical is really a pronoun.
see dbfcols.filnam+colnam=GNT.lxclass and class.dbf for a comprehensive overview of class (&category)

nomclass is never used in the system. it is the umbrella class for lxclass,gramclass,class8.

See morphclass under files for an overview of the 6 kinds of classes (but class1 cannot go in morphclass.dbf).

Nomen class is essentially LXCAT but  S and J are subdivided into nominal and PRONOMINAL, so that there are four combinations
	lxcat	nomenclass	class
	S		N				N
	S		O				O
	J		N				o
	J		O				J

	V		V
	P		P
	B		B
	C		C
', 156);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'NSTREAS             ', N'NSTREAS   ', N'DESCR     ', N'1', N'SELECT NSTREAS, DESCR from NSTREAS ORDER BY NSTREAS    into cursor NSTREAS_NSTREASlabel', N'Each occurence in gnt has both standard word (stword) and NT word (ntword), which may be the same as eachother or different.
A word here is an inflection, not a lemma or an occurrence.
The standard form of any NT inflection is seen immediately in each row of gnt.dbf by comparing gnt.ntword with gnt.stword.

The nonstandard (nstword) word is the ntword that does NOT equal the standard word.
The correspondence between the nstword and the stword is summarized in nstword.dbf, which is created with this sql:
SELECT DISTINCT ntword as nstword,stword FROM gnt WHERE class>'' '' AND ntword<>stword

There are 20 different reasons for NT words to be non-standard. They are given in nstword.nstreas1/2.

Note that NSTREAS occurs in three different files and not all 20 occur in any one of the files. So the weeding process does not work perfectly.
And some cnt for NSTREAS are zero.

SELECT * FROM NSTREAS WHERE NOT NSTREAS IN (SELECT NSTREAS1 FROM NSTWORD) AND NOT NSTREAS IN (SELECT NSTREAS FROM cjug_termin) INTO CURSOR TEMP2
This weeding test does work.

2Oct12 Note that pirowtyp=N/C for stdm=N in accordance with nstreas.contextual=Y/N/M, as programmed by pirowtyp.
SELECT c.pirowtyp,d.contextual,count(*) from gnt a,nstword b,parsedinfl c,nstreas d WHERE a.ntword=b.nstword AND a.stword=b.stword AND a.ntword=c.mword AND a.pars7=c.pars7 AND a.sslemma=c.sslemma AND c.stdm=''N'' AND b.nstreas1=d.nstreas GROUP BY c.pirowtyp,d.contextual

Theoretically this sql could be a constraint in syntxsql.dbf, but it is unnecessary since it was originally programmed that way by pirowtyp.prg and the morphology system is intricate and in stasis and is seldom tempered with to get out of sync.

', 157);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'NUACIRREG           ', N'NUACIRREG ', N'DESCR     ', N'1', N'SELECT NUACIRREG, DESCR from NUACIRREG ORDER BY NUACIRREG  into cursor NUACIRREG_NUACIRREGlabel', NULL, 158);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'OSC                 ', N'OSC       ', N'OSCNAME   ', N'1', N'SELECT OSC, OSCNAME from OSC ORDER BY OSC        into cursor OSC_OSClabel', NULL, 161);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PARS7               ', N'PARS7     ', N'          ', N'n', N'SELECT pars7,pars7clasm,pars7tv,pars7gnpc,pars7pn,pars7gc FROM pars7 ORDER BY parsord INTO CURSOR pars7_pars7_label', NULL, 162);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PARS7               ', N'PARSORD   ', N'          ', N'n', N'SELECT parsord,pars7clasm,pars7tv,pars7gnpc,pars7pn,pars7gc FROM pars7 ORDER BY parsord INTO CURSOR pars7_parsord_label', NULL, 163);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PARSEDINFL          ', N'UK1PI     ', N'          ', N'n', N'SELECT uk1pi mword,pars7,lemma,lexart FROM parsedinfl ORDER BY uk1pi INTO CURSOR parsedinfl_uk1pi_label', NULL, 164);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PARTTYP             ', N'PARTTYP   ', N'DESCR     ', N'1', N'SELECT PARTTYP, DESCR from PARTTYP ORDER BY PARTTYP    into cursor PARTTYP_PARTTYPlabel', NULL, 166);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PNSJUST             ', N'PNSJUST   ', N'DESCR     ', N'1', N'SELECT PNSJUST, DESCR from PNSJUST ORDER BY PNSJUST    into cursor PNSJUST_PNSJUSTlabel', N'gnt.PNSJUST (justification for this substantival predicate complement being predicate and not subject)
is a coding policy indicator.  The master is pnsjust.pns. Gnt.pnsjust is "derived" after coding the report for SUBJ and PNS by running pnsjustderiv.prg.
Pnsjust was introduced 29Oct13 and updated 16Jan14. Pnsjust is outlined both in policy.dbf and in the tocoutlin-outdescr.dbf used by outline.prg.


The scope is for substantival predicate complements of link verbs (except predicate genitives) (report.reqpnsjust=R) 
	the 9 reports with report.reqpnsjust=R.
SELECT a.*,b.* from reportcc a,report b WHERE a.report=b.report AND b.reqpnsjust=''R''
SELECT * from report where grel=''PCS'' AND slinkv=''E'' AND rcase$''AN=''
SELECT * from report where grel=''PCS'' AND slinkv=''E'' AND rcase<>''G''

Pnsjust is populated by the following method:
1. Code report=SUBJ & PNS with hdptr, preferably the whole period with refcmpl.
2. Run syntxsql1 (at least to fill dfunc/acfpair etc)
3. run pnsjustderiv.prg to see what it chooses for pnsjust2.
4. transfer tempdbf1.pnsjust2 to the new, empty gnt.pnsjust


See also related:
pnsjustderiv.prg
colnam.comment under colnam=PNSJUST
pnsjust.dbf
outline.prg, tocoutlin.dbf/outdescr.dbf
policy.dbf
gnt.tisjust
many syntxsql.wholesql where ''pnsjust''$wholesql', 169);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'POLICY              ', N'PRK1POL   ', N'DESCR     ', N'1', N'SELECT PRK1POL, DESCR from POLICY ORDER BY PRK1POL    into cursor POLICY_PRK1POLlabel', NULL, 170);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'POLICYIDEA          ', N'PRK1POLID ', N'DESCR     ', N'1', N'SELECT PRK1POLID, DESCR from POLICYIDEA ORDER BY PRK1POLID  into cursor POLICYIDEA_PRK1POLIDlabel', NULL, 171);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PPSMPL              ', N'UK1PPSMPL ', N'          ', N'n', N'SELECT uk1ppsmpl,ppmslemma,mslemma FROM ppsmpl ORDER BY uk1ppsmpl INTO CURSOR ppsmpl_uk1ppsmpl_label', NULL, 172);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PPSTEMTYP           ', N'PPSTEMTYP ', N'DESCR     ', N'1', N'SELECT PPSTEMTYP, DESCR from PPSTEMTYP ORDER BY PPSTEMTYP  into cursor PPSTEMTYP_PPSTEMTYPlabel', NULL, 173);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PPT                 ', N'PPT       ', N'DESCR     ', N'1', N'SELECT PPT, DESCR from PPT ORDER BY PPT        into cursor PPT_PPTlabel', N'refnam.ppt (person place thing) is a set of codes for the type of nomen (generally nouns)
ppt=H is used in syntxsql constraints sqlnum=468,469


Most of these were inherited from refnam.ppt
I. Individual Person
	d=divine name (may be Satan or an idol)
	N=name of a person
	P=human role like BAPTIST or Stoic.
	H=geographic person name like Egyptian, Jerusalemite.
	T=title of a human (like h)
II. Place 
	p=place
III. thing
	i=immaterial substantive or group of humans like EKKLJSIA
	o=material object or plant or animal
	t=upper natinoal thing
	
Every noun needs ppt>'' '' (but the development in lexeme.dbf is yet incomplete 23Nov13). First and second personal pronouns have ppt>'' ''.
SELECT b.dfunc,a.ppt,a.lxclass,count(distinct a.lemma),count(*),MIN(a.lemma+a.jsubst),MAX(a.lemma+a.jsubst) FROM lexeme a,gnt b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.ppt>'' '' AND (a.lxclass$''ON'' OR a.lxclass=''J'' AND not b.dfunc$''JB'')   GROUP BY b.dfunc,a.ppt,a.lxclass INTO CURSOR temp1


15Apr16 
the ppt=G value was introduced for a group of persons
the lexemev.persubj=P new attribute was introduced to APOKRINOMAI for verbs requiring a personal subject
the gnt.pptoex was introduced for  sqlnum=

*Autopopulation of substantival plural masculine -femine adjectives/participles
SELECT gnt
REPLACE ppto WITH ''G'' for class$''Jp'' AND dfunc=''S'' AND numb=''P'' AND gend$''MF'' AND hdptr>0 AND EMPTY(ppto)


*****************historic info
23Nov13 ppt=V was removed and repset=VNOUN  was created to offload ppt=V because "verbal noun" was nonnormalized with person/place (e.g. IUTDAIA the place, IOUDAIOS the person) for adjectives.

8Sep12 ppt=V (verbal noun) was added to the values (essentially noun heads of genitive objects or subjects):
*programmatic population routine for ppt=V:
SELECT a.lemma,count(*),MAX(b.gntnum) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''GEN'' AND a.class=''N'' AND (b.semfunc=''SUBJ'' OR b.semfunc=''OBJ'') GROUP BY a.lemma INTO CURSOR temp1
INDEX ON lemma TAG lemma
SELECT lexeme
SET RELATION TO lemma INTO temp1
REPLACE ppt WITH ''V'' FOR temp1.lemma>'' ''

', 174);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PREDPOS_LEM_ADJTYP  ', N'UK1PPLA   ', N'          ', N'L', N'SELECT b.uk1ppla,b.lemma,b.adjtyp,a.descr FROM predpos_lem_adjtyp b,adjtyp a WHERE a.adjtyp=b.adjtyp ORDER BY b.uk1ppla INTO CURSOR uk1pppla_PREDPOS_LEM_ADJTYP_label', NULL, 175);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PREDTYP             ', N'FTHRUORD  ', N'PREDDESCR ', N'1', N'SELECT FTHRUORD, PREDDESCR from PREDTYP ORDER BY FTHRUORD   into cursor PREDTYP_FTHRUORDlabel', N'gnt.predtyp and predtyp.predtyp (for the verb occurrance) is autopopulated by predtyp.prg. It  checks sequentially for the most significant complement type down through the least down to no complementation/adjunct at all.
The predtyp in predtyp.dbf are ordered by the fallthrough order predtyp.fthruord.
predtyp and fthruord are both UK on predtyp.
the 25 predtyp and their fthruord are generalized into 6 fthruord1

', 176);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PREDTYP             ', N'PREDTYP   ', N'PREDDESCR ', N'1', N'SELECT PREDTYP, PREDDESCR from PREDTYP ORDER BY PREDTYP    into cursor PREDTYP_PREDTYPlabel', N'As of 9Feb13, predtyp.predtyp can only be understood in the context/matrix of predtyp2.dbf and predtyp1.dbf. Predtyp by itself has lost its independent meaning.

gnt.predtyp>'' '' predicate type, is autocoded for each verb of gnt in a completed period.
Gcvers5.predtyp and chiefpd are autopopulated by unscheduled chiefpd.prg by fall-through logic using report.predtyp and predtyp.predtyp and predtyp.fthruord (where predtyp.dbf is the lookup master for predtyp, q.v.). Also see distrib.dbf where predtyp/chiefpd is involved.
Predtype scope is limited to periodcmpl=1 because uncompleted sentences might have totally invalid predtype if the chief predicate dependent remains uncoded.
report.predtyp is actually the predicate dependent component type of a component of a VP. Then the most important/imtimate component predtyp (according to predtyp.fthruord is promoted to become the predtyp of the verb itself.

predtyp is originally coded as an attribute of the dependent report (b.report=r.report), and then the report.predtyp of all the dependents of a verb (a.gntnum=b..hdptr) compete in chiefpd.prg via their ranking in predtyp.fthruord for the honor of serving as chief predicate dependent and its type (gnt.predtyp) for the verb (of their hdptr).

*prior to 13Jul2010 (before that gnt.predtyp was autopopulated by predtyp.dbf)
Predicate type (Aug 08)
see predtyp.prg in development.

This is a thought related to mclauftyp (which is  only for main clauses)
Many infinitives or subordinate clauses might be essentially imperative.
Clearly this is a manual decision. See JN 13:29

SELECT a.fthruord1,n.vn1descr,a.fthruord,a.predtyp1,a.predtyp,a.preddescr,count(*),ROUND(count(*)*100/8002,0) as pct;
	 FROM predtyp a,gnt b,colvaln1 n WHERE a.predtyp=b.predtyp AND n.colnam=''FTHRUORD1 '' AND a.fthruord1=n.valn1;
	 GROUP BY a.fthruord1,n.vn1descr,a.fthruord,a.predtyp1,a.predtyp,a.preddescr INTO CURSOR predtyp_distrib2

Probably report.predtyp should be called predctyp (predicate component type) because gnt.predtyp is from the predtyp of its chief predicate dependent report.

Here is a correlation between the fthruord of predctyp and intimlev
SELECT a.intimlev,p.fthruord,p.predtyp,count(*) FROM gnt a,repsemfunc r,predtyp p WHERE a.intimlev>'' '' AND a.hlxcat=''V'' AND p.predtyp=r.predtyp AND r.predtyp>'' '' AND a.report=r.report and a.semfunc=r.semfunc GROUP BY a.intimlev,p.fthruord,p.predtyp INTO CURSOR temp1
', 177);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PREDTYP2            ', N'PREDTYP2  ', N'DESCR     ', N'1', N'SELECT PREDTYP2, DESCR from PREDTYP2 ORDER BY PREDTYP2   into cursor PREDTYP2_PREDTYP2label', N'gnt.predtyp2 is autopopulated by chiefpd.prg (see distrib.dbf under predtyp2 for decode table). Note that predtyp2 is partly determined by distal as well as proximal dependents in the fallthrough order logic. Therefore it is possible to have a terminal verb 
', 178);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PRESAORDIF          ', N'PRESAORDIF', N'DESCR     ', N'1', N'SELECT PRESAORDIF, DESCR from PRESAORDIF ORDER BY PRESAORDIF into cursor PRESAORDIF_PRESAORDIFlabel', N'First PPart
c construct
C first part stem cap
M Mi verb (first ppart)
U Numi verb (first ppart)
W W verb created from a Mi verb
i iota reduplication
L short L stem with the doubled L:	ALL, ELL, ILL, ULL
N short N stem, first ppart			(EN), IN, UN
n lengthened N stem, first ppart		AIN, EIN
R short R stem, first ppart			(ER), UR
r lengthened R stem, first ppart		AIR,EIR
4 no pres, no aorist
0 no pres

Third PPart
s third part sigmatic cap
D third ppart is a direct aorist (first aorist but not sigmatic and not liquid)
2 second aorist (thematic) third ppart
3 third aorist (athematic) third ppart
M third aorist (athematic) third ppart
m GJMA direct aorist
L liquid aorist short L stem third ppart			AL,IL,UL
l liquid aorist with L with lengthened vowel 		EIL
N liquid aorist short N stem third ppart			AN, IN, UN
n liquid aorist lengthened N stem, third ppart	AIN,EIN
R liquid aorist short R stem, third ppart			AR,UR
r liquid aorist lengthened R stem, third ppart	EIR

Both parts compared
S suppletive msmpl (first ppart root <> third ppart root)
x  msmpl has first vstem<>third vstem
', 179);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PROC                ', N'PRK1PROC  ', N'PROCNAME  ', N'1', N'SELECT PRK1PROC, PROCNAME from PROC ORDER BY PRK1PROC   into cursor PROC_PRK1PROClabel', NULL, 181);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PROJECTS            ', N'PROJNUM   ', N'PROJECT   ', N'1', N'SELECT PROJNUM, PROJECT from PROJECTS ORDER BY PROJNUM    into cursor PROJECTS_PROJNUMlabel', NULL, 182);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PTCDOMAIN           ', N'PTCDOMAIN ', N'DESCR     ', N'1', N'SELECT PTCDOMAIN, DESCR from PTCDOMAIN ORDER BY PTCDOMAIN  into cursor PTCDOMAIN_PTCDOMAINlabel', N'PTCDOMAIN (pardicipial domain) is a specific name for nonindicative domain since most of the interest focuses on participles.
What does it mean? A domain is a subdivision/partition of some parsing factor. It is definitional, not syntactical. First consider 18 indicative tense-voice as seen in tvppart.dbf. Morphologically they are collapsed into 14 indicative domains because middle-passive have the same inflections for present, imperfect, perfect, pluperfect. Nonindicatives do not have imperfect or plusperfect so their 12 tense-voice sets tens=PFAR, voic=AMP) are collapsed into the 10 non-indicative domains since the middle and passive use the same inflections for present and perfect. (See ptcdomain.dbf).


replace ptcdomain WITH IIF(mood$''SOMNP'' AND tens$''PFAR'',ppart+tens+IIF(ppart$''15'' AND voic=''P'',''M'',voic),'''')



TVPPART columns

Verb DOMAINS
TENS-VOIC	there are indicative 18 tense-voice (see ppart.dbf)
IPARADIGM	there are 14 tense-voice indicative paradigms
					because middle-passive are the same for present,imperfect,perfect,pluperfect
PTCDOMAIN	there are 10 tense-voice nonindicative paradigms
					because the imperfect and pluperfect tenses do not have non-indicative
PPART			there are 6 principle parts
AUG			9 tense-moods (the historic tenses) have augments in the indicative.
					so there are 21 tens-voic-aug domains

While it is well known that there are 6 tenses and 3 voices for 18 tense-voice domains, it is less well known that there are only 14 indicative paradigms, and that there are only 10 nonindicative paradigms.


23Oct12 the ptcdomain scope in parsedinfl was restricted to mood$SOMNP and tens$PFAR
Actually ptcdomain is really nonindicative domain (for all nonindicative with tense=PFAR, not imperfect or plupefect.

SELECT mood,count(distinct ptcdomain) FROM parsedinfl WHERE ptcdomain>'' '' GROUP BY mood
Only participles have all 10 domains.

mood, number of domains
S	6
O	5
M	7
N	8
P	10

The following autopopulate routine was added to infl.prg for parsedinfl.ptcdomain on 23Oct12
replace ptcdomain WITH IIF(mood$''SOMNP'' AND tens$''PFAR'',ppart+tens+IIF(ppart$''15'' AND voic=''P'',''M'',voic),'''')
', 183);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PUNCTSTR            ', N'PUNCTSTR  ', N'DESCR     ', N'1', N'SELECT PUNCTSTR, DESCR from PUNCTSTR ORDER BY PUNCTSTR   into cursor PUNCTSTR_PUNCTSTRlabel', N'gnt.punctstr represents punctuation marks (from 0 to 3) following the word.
It is redundant with the following punctuation rows.
Why do the attribute and master table exist? They are a compromise between normalization and working usefulness. If the punctuation rows were removed from gnt.dbf, the table would not miss any information and would be more normalized, but much harder to read and work with while coding. The compromise is that gnt is a working table, and that the extract minus the punctuation rows is the more normalized form (that I might distribute, removing gntnum3).


SELECT a.gntnum,b.word FROM gnt a,gnt b WHERE b.class='' '' AND a.gntnum3+1=b.gntnum3 INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE punct2 WITH temp1.word FOR temp1.word=''.'' OR temp1.word=''-''
REPLACE punct1 WITH temp1.word FOR temp1.gntnum>0 AND NOT (temp1.word=''.'' OR temp1.word=''-'')
SELECT a.word,b.word,c.* from gnt a,gnt b, gnt c WHERE a.gntnum3+1=b.gntnum3 AND b.gntnum3+1=c.gntnum3 AND a.class='' '' AND b.class='' ''
SELECT a.* from gnt a,gnt b, gnt c WHERE a.gntnum3+1=b.gntnum3 AND b.gntnum3+1=c.gntnum3 AND a.class='' '' AND b.class='' '' INTO CURSOR temp2
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp2
LOCATE FOR temp2.gntnum>0
BROWSE last
CONTINUE
LOCATE FOR NOT EMPTY(punct1) AND class='' ''
BROWSE last
LOCATE FOR NOT EMPTY(punct1) AND class='' ''
SELECT punct1,count(*) FROM gnt GROUP BY punct1
SELECT punct2,count(*) FROM gnt GROUP BY punct2
SELECT punct3,count(*) FROM gnt GROUP BY punct3
LOCATE FOR punct2='')''
SELECT 1
LOCATE FOR punct2='')''
SELECT punct1,punct2,punct3,count(*) FROM gcvers5 GROUP BY punct1,punct2,punct3
SELECT punct1,punct2,punct3,count(*) FROM gnt GROUP BY punct1,punct2,punct3
SELECT 1
BROWSE LAST
REPLACE ALL punctstr WITH punct1+punct2+punct3
SELECT punctstr,count(*) FROM gnt GROUP BY punctstr
REPLACE ALL punctstr WITH ALLTRIM(punct1+punct2+punct3)
SELECT 1
REPLACE ALL punctstr WITH ALLTRIM(punct1+punct2+punct3)
SELECT punctstr,count(*) FROM gnt GROUP BY punctstr
', 184);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'QSTRUCTYP           ', N'QSTRUCTYP ', N'DESCR     ', N'1', N'SELECT QLXSTRUCTYP, DESCR from QLXSTRUCTYP ORDER BY QLXSTRUCTYP  into cursor QLXSTRUCTYP_QLXSTRUCTYPlabel', NULL, 186);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'RCASE               ', N'RCASE     ', N'RCASEDESCR', N'1', N'SELECT RCASE, RCASEDESCR from RCASE ORDER BY RCASE      into cursor RCASE_RCASElabel', N'RCASE
see rcase.dbf for table of values
report.rcase gives the rules for the case of the gnt.word with this report if it has a case.
(to see if the word needs a case, see reportcc for class=NOoAJp)
Typically dfunc=SB have fixed rcase=NGDAV (except appositives APP/EP=)
	and dfunc=J are fully concordant (rcase=*) and OP follows gmorphtag.
a constraint on the gnt.report.

Scope of rcase: all reports that are substantivals (dfunc=J/S) and declionals (dfunc=B and decladv>'' '')
	and every report that has even one instance of class=NOoAJp in gnt/reportcc,
	and some dfunc=B reports that have no declensional class, but no dfunc=C.
So there are many reports that have non-declensional occurrances.
rcase is used in the autopopulation of gnt.caseder by syntxsql1.prg.
All rows in gnt whith rcase>'' '', whether declensional or not, have caseder>'' ''.
SELECT case,caseder,count(*) FROM gnt WHERE case<>caseder AND caseder>'' '' GROUP BY case,caseder
SELECT case,caseder,count(*) FROM gnt WHERE caseder>'' '' GROUP BY case,caseder
Most of the deviations are relative pronoun attraction.




the gnt row case must match the report.rcase for gnt.report=report.report
(case agreement)

values
N nom
G gen
D dat
A accus
= case must match superior case (case agreement) CASE-CONCORDANT
* case,gender,number must match superior case, gender, number FULLY CONCORDANT
C fully concordant with its secondary (octhanptr) head (e.g. OCIR).
Essentially, almost all attributive (fpair=Js) are fully concordant,
and most appositives are case concordant.
GEN/POPRO/SUBJG/GENABS are G. OC/DO/SUBJA are A.  IO and various adverbial nouns are D
SUBJ,CIR,PN are N.



', 187);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REDEFINES           ', N'PRK1DEDEF ', N'          ', N'n', N'SELECT prk1dedef,colnam1,colnam FROM redefines ORDER BY prk1dedef INTO CURSOR redefines_prk1dedef_label', NULL, 188);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REFNAM              ', N'LEMID     ', N'          ', N'n', N'SELECT lemid,lemma,dphrase FROM refnam ORDER BY lemma,dphrase INTO CURSOR refnam_lemid_label', NULL, 189);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REFREL              ', N'REFREL    ', N'DESCRIP   ', N'1', N'SELECT REFREL, DESCRIP from REFREL ORDER BY REFREL     into cursor REFREL_REFRELlabel', N'this field tells the kind of reference made by srcptr
Its master is refrel.refrel in refrel.dbf
Its use is for referencing constraints enforced by syntxsql.dbf

I. No reference (indefinite)
II. identity reference (to propagate an individual or group source to this repetition)
III. ellipsis (to make the implicit usage explicit, pointing to the word but not the individual)

**********The 1K (prime key) of refrel.dbf.

I. reference
1. Substantial (substantive)
	a. named (N) [refnam.dbf, refid]
		A. multi-occurence (M)
			a. original (O)
			b. copy (C)
			c. synonym (S)
		B. single-occurrence (1)
	b. generic (G)
2. pronomial (substantive)
	a. anaphoric (P)
	b. indefinite (I)
3.	verbal (finite, infinitive)
	a. anaphoric (V)
	b. indefinite (T=they)
II. basic ellipsis
', 190);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REPORT              ', N'REPORT    ', N'DESCR     ', N'1', N'SELECT REPORT, DESCR from REPORT ORDER BY REPORT     into cursor REPORT_REPORTlabel', N'REPORT
The report is a type of grammatical relation between the dependent and its head,
	described from the perspective of the dependent.
Since the relation is hierarchical, the analogy derives from the way a military person reports to his superior.
The report is generic, (not a specific grammatical relation between two individual words with gntnum''s).

Every report has one specific fpair and dfunc (and hfunc of its headowrd).
These are properties of reports.
fpair (functional relation) and dependency function (dfunc) are generalizations of report (grammatical relation)
	just as report is a generalization of a specific word-word relation.

validated against REPORT.REPORT for phrasrep = r or b

This REPORT describes the grammatical role of the phrase or unit which this word heads.
It looks up at its superior word and how the phrase as a whole functions in its unit.
This is opposed to PHRAS, which is the inherent type of the phrase.

Many characteristics are associated with REPORT in report.dbf.
They feature prominantly in validations.

**********REPORT.dbf
REPORT
report is the unique key of report.dbf

report describes the grammatical role that a phrase plays in its containing unit (clause or verbal phrase)

This field is for report and phras both
it stands for report if phrasrep=r,b
it stands for phras if phrasrep=f,b
(there are only 2 rows with phrasrep=b: ICLAU,GENABS)

Report.dbf is the most important inherited attribute file for gnt.dbf.
report.REPORT is the main field of report.dbf and gnt.report is the main syntax field of gnt.dbf
(see filnam=GNT and colnam=REPORT in this file dbfcols.dbf)

****************

gntnum is the head gntnum of a transverse relation
subgntnum is the dependent gntnum of a transverse relation

TRANSV.REPORT is the report name that is created in corresp.report by syntxsql1.prg.
corresp.report is for constraints that wish to examine both proximal and distal hierarchical relations
instead of merely the complete proximial relations indicated by gcvres5.gntnum-gnt.hdptr.

*******************R2REPORT
r2report.report+r2report.r2report is the unique key (UK) for r2report.dbf (secondary relation report)
	which is the master lookup for gnt.report+gnt.r2report
	which is used in constraints sqlnum=457,458,459,460
	
*********************CNSTMAST/CNSTPMAST
the report of the predicate verb
which is usually the only verb, but is (one of) the infinite verbs if the verb is periphrastic.
Warning: this may be either the finite or the infinite verb report.
The method of selecting the perticular infinite verb depends on the fall-through order ftord.

cnstpmast.report.
If cnstpmast.report>'' '', then this part for this construction only allows one report.
However, right away I am considering expanding this to a report list, where several different reports may fill the part requirement.


**********CLAUSTYP
the report of the predicate verb
which is usually the only verb, but is (one of) the infinite verbs if the verb is periphrastic.
Warning: this may be either the finite or the infinite verb report.
The method of selecting the perticular infinite verb depends on the fall-through order ftord.




*********CORRESP.REPORT
is not quite exactly the gcvres5.report of the dependent partner in the grammatical relation (a.gntnum=b.hdptr)
It is modified by transv.dbf where relnum=1, because the word occurance has both a distal and a proximal head and its grammatical relation with the two heads are not the same (rare)


************ Where does report fit in the parent-child genealogy of grammatical relations/functions? 1Dec11
see es_hierarchy_of_grammatical_relations

6 Levels of 10 grammatical relation/function					purpose 	level	table		parents,not	prime key				count/count including fragments & independent
( semantic function*																semfunc					semfunc					102)
0 use comparison type														0	usctyp						usctyp						
1 dependent function											Dependent	1	dfunc 						dfunc						4/5
2 general adjunct-complement dependent function			Dependent	1	ac	(no table)				ac							5/6
3 head component function												Pattern			1	hfunc 						hfunc						6/8
	4 adjunct-complement dependent function**			Dependent	2	acdfunc 	1,2, 	3		acdfunc(UK=ac+dfunc)	9/10			
	5 functional pair											Pattern			2	fpair 		1,3,	2		dfunc+hfunc 				15/20	
		6 adjunct-complement functional pair**				Pattern			3	acfpair 	4,5				acdfunc+hfunc 			19/20
		7 general grammatical relation						Dependent	3	grel1 		4,		3,5,6	grel1 (FK=acdfunc) 		28
			8 grammatical relation**							Dependent	4	grel 		7,		3,5,6	grel (FK=grel1) 			56
				9 head-specified grammatical relation		Pattern			5	hgrel 		8,6				hgrel (UK=grel+acfpair) 	91
					10 operational grammatical relation**	Pattern			6	report 		9				report (FK=hgrel) 			388
1K=prime key. FK=foreign key. SK=single key. (Any FK or concatinated prime key or UK is a parent in the hierarchy.)
*semantic functions do not fit under the hierarchy of the 9 grammatical functions/relations. 
The many-to-many cross-reference between semantic functions and operational grammatical relations is repsemfunc.dbf
Each child entity/table in the hierarchy inherits all the attribute property/columns from all its ancestors.
The parents,not columns show which functions/relations are parents, and which are not parents/ancestors (not all higher levels are parents of all lower levels).
Dfunc is the most general, being the parent of all but 1 and 3.

There are two purposes for grammatical relations/functions, first, identification and classification of DEPENDENT grammatical relations, and second, searching by PATTERN for other examples of this grammatical relation or structure type. Each purpose has a grammatical relation that is classified by a function or functional pair.

For the first purpose, i.e., identifying the dependent function, the main grammatical relation is 8**. Its head component function is usually specified but sometimes unspecified. Function 4**, combining the two dependent function systems 1 and 2, is the way to classify 8. (Grammatical relation 7 is just a generalization/grouping of 8. ) 

After identification (8), the user drills deeper into the operational grammatical relation 10** to access the NT verse examples of the specific patterns. Relation 10 (reports) inherits all properties of the 9 previous functions/relations. Unlike grammatical relation 8, these have fully specified head component functions (3). They also have permitted head and dependent class sets and attribute profiles used by the synatactical constraints. AC functional pair 6**, combining the previous functions and pairs 1, 2, 3, 4, 5, is the way to classify 10.  (Head-specified gramatical relation 9 is a technical level between 8 and 10 in which all head component functions are resolved and each grel-acfpair only appears once. Functional pair 5 is implied by 6 but is not a technicality because the dependent function 1 often needs to be identified specifically.)

In summary, each of the two purposes has a grammatical relation that is classified by a function or functional pair. GNTGC is built on a drill-down concept using concept levels of generalization. The user can start at the higher levels and drill down to the lower levels to find more details or pattern examples. Or starting from some level, the higher level of generalization or grouping can be identified to see how the lower level fits in the bigger picture, including statistical counts and percents.

', 192);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REPORTCC            ', N'UK1REPCC  ', N'          ', N'L', N'SELECT r.uk1repcc,r.report,r.class,c.classname,r.hclass,h.classname as hclassname from reportcc r,class c,class h WHERE r.class=c.class AND r.hclass=h.class ORDER BY r.uk1repcc INTO CURSOR reportcc_uk1repcc_label', NULL, 193);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REP_DECISION_TREE   ', N'RDTID     ', N'DESCR     ', N'1', N'SELECT RDTID, DESCR from REP_DECISION_TREE ORDER BY RDTID      into cursor REP_DECISION_TREE_RDTIDlabel', NULL, 194);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'RULES               ', N'RULENUM   ', N'DESCR     ', N'1', N'SELECT RULENUM, DESCR from RULES ORDER BY RULENUM    into cursor RULES_RULENUMlabel', NULL, 198);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SCLAUSTYP           ', N'SCLAUSTYP ', N'DESCR     ', N'1', N'SELECT SCLAUSTYP, DESCR from SCLAUSTYP ORDER BY SCLAUSTYP  into cursor SCLAUSTYP_SCLAUSTYPlabel', N'report.SCLAUSTYP  claustype of the superior(=head) (or phras2.SCLAUSTYP=S ) 
	is the claustyp required on the head of  this word (with this report or phras2).
	
added Oct 2007
SCLAUSTYP works with syntxsql constraint sqlnum=179.
Some gnt.reports always require one specfic superior phras.
a report''s sphras is the phras of the superior that the report requires (if it is exclusive)
SCLAUSTYP contains blank, * or a report.report where phrasrep=fb.
it is for some report.dbf rows with phrasrep=r
If a word (row a) in gnt.dbf has a gnt.report and its report.sphras is positive,
	then the superior row (row b, given by b.gntnum=a.hdptr) must have b.phras=r.sphras (where a.report=r.report)
sphras=''*'' is negative. That means that the report may have more than one superior phras.
sphras=blank is positive. It means that all of the superior.phras must be blank.
(this is different from SCLAS,STYP which must match only if the inferior and superior are nonblank)

The only exception to the requirement is if superior.phras=FRAG.
Virtually any report may have superior.phras=FRAG.

Some very important reports with strict superior.phras constraints are:
MCONJ,SCONJ,QCONJ,NCONJ,PCONJ since these are the markers that help define MCLAU SCLAU,CLAU,QCLAU objectively.
Other big ones are OP,ARTI. J2P and POPRO never report to standard phrases.

***********************
***method of originally populating SPHRAS
SELECT a.report,count(distinct b.phras) sreport,MIN(b.phras),MAX(b.phras),count(*) FROM gnt a,gnt b WHERE b.phras<>''FRAG'' AND a.hdptr=b.gntnum AND a.report>'' ''  GROUP BY a.report INTO CURSOR temp1

Where sreport=1, there is only one SPHRAS per report.
This is also a good sql to see if some more reports have nearly 1 sphras.
', 199);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SEMFUNC             ', N'SEMFUNC   ', N'SEMDESCR  ', N'1', N'SELECT SEMFUNC, SEMDESCR from SEMFUNC ORDER BY SEMFUNC    into cursor SEMFUNC_SEMFUNClabel', N'semfunc (semantic function) is an optional breakdown of gnt.report, below the tracking level of report.dbf.
It branches out from the strictly syntactical and morphological to the semantic area of interest.

For example it may tell if the adverbial report=B is final,causal etc
gnt.semfunc is is validated against the master lookup semfunc.dbf  and repsemfunc.dbf. by sql''s from syntxsql and by refrel.prg
See filnam.comment under filnam=SEMFUNC for a more detailed explanation of semfunc.

Trigger for report requiring/restricting values of gnt.semfunc
report.reqsemfunc=R causes sqlnum=424 to require report+semfunc to be in semfunc.dbf
(i.e. to have all semfunc properly filled out for this report)

About 40% of the words (other than the article and coordinating conjunctions) have semantic functions.
And normally the other 60% only lack them because they are invariant within the report and obvious, not because they are neglected.
SELECT * from gnt WHERE class>'' '' AND periodcmpl=1 AND grel<>''K '' AND grel<>''A ''
SELECT * from gnt WHERE class>'' '' AND periodcmpl=1 AND grel<>''K '' AND grel<>''A '' AND semfunc>'' ''
WAIT WINDOW 1395000/33325
', 202);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SENP                ', N'SENP      ', N'BKVERS    ', N'1', N'SELECT SENP, BKVERS from SENP ORDER BY SENP       into cursor SENP_SENPlabel', N'For an overview of the The 7 ancestral lines and the 10 containment sets of the GNT word address, see syntxoverview 20Mar14. Although the traditional 3-part and GNTGC 5-part word addressing systems are simple, there are coding segments and a complex interaction between the two systems.

senp (permanent sentence) is already entered for all sentences, completed or not, and will never need to change for most of them when completed.
Senp started its life as equivalent to senpq, and for all period with no internal question mark (89%) senp will stay as senpq permanently because periods without question marks only have one senpq=senp.
Sentence (senpq) includes all the words between one NU period or question mark and the next, including the ending punctuation but not the starting one.
The first senpq within a period will always have senpq=senp. But later senp within the period will be manually overridden by the coder with the first or some earlier senpq, so that there are fewer but longer sentences (senp) in the period. The general policy for including later senpq within the earlier senp are that the senp breaks between the interrogative (mclauftyp=q but not rhetorical mclauftyp=r) and non-interrogative main clauses (claustyp=M), but not the other order. (e.g. the four senpq of the period, mclauftyp=dqqd, must be broken into two senp dqq, d, and the two middle will have senpq 1 override their senpq, but the last and first senpq will keep their original senp).
Normally the senpq are retained as original in senp (i.e. most question marks end the sentence). Only 18 of the 173 completed multi-senpq periods have concatenated senpq into longer senp.

It was created 7Sep2011 with the following routine
(The  routine actually populated senpq and senp both equally)
SELECT gnt
SET ORDER TO RN   && RN
ksen=1
SCAN
	replace sentence WITH ksen
	IF word='';'' OR word=''.''
		ksen=ksen+1
	ENDIF
ENDSCAN

Period and senpq are permanent.
Senp is permanent and never needs changing (except rarely overriding senp with an earlier senpq while initially coding,
	and adding rows for ellipsis or for transformation rows.
	
The previous hierarchy was bk-period-senp-isn-sect-div.
The new hierarchy is bk-sen-is-unit-sect (technically bk-period-sen-is-unit-sect).
Only units are interrupted. The other 4/5 partitions are continuous and uninterrupted.
(sen is the dense temporary equivalent of nondense permanent senp).
', 203);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SETTING_OPTION_IDEAS', N'PRK1SOI   ', N'DESCR     ', N'1', N'SELECT PRK1SOI, DESCR from SETTING_OPTION_IDEAS ORDER BY PRK1SOI    into cursor SETTING_OPTION_IDEAS_PRK1SOIlabel', NULL, 204);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SGAPJUST            ', N'SGAPJUST  ', N'SGAPTYP   ', N'1', N'SELECT SGAPJUST, SGAPTYP from SGAPJUST ORDER BY SGAPJUST   into cursor SGAPJUST_SGAPJUSTlabel', N'Sgapjust (structure gap justification) and (segment gap justification, under the name of sgapjust1)
The general structure gnt.Sgapjust is derived from the detailed sgapjust1 of the segments by priority.
Of course the segment is not gapped. But different segments of a structure may have different reasons that contribute to the structure gapping.


This is a complicated master lookup table for
	gnt.sgapjust
	hierpair.sgapjust1 (where sgapjust.interrupto=''detachment''
	strucgap.sgapjust1 (where sgapjust.interrupto=''interrupter''
Even though both coluns have the same lookup decode table and use the same codes,
	I hate to give them the same name (sgapjust) 
	because sgapjust1 is documenting the indivisual reason for the segment (detachment) or individual interrupter
	whereas sgapjust is documenting the generalized structure reason for the most significant gap.
So even though the codes are the same and the topic is the same, the segment reason is more varied than the structure reason and it seems important not to suggest that they are referring to the same thing.





*******obsolete meaning and definition of sgapjust
gnt.SGAPJUST indicates a finite set of codes that categorize the type of clause subject gap.
08Jul09
identifies various reasons for discontinuities (gaps, interruptions) in the structure.
The master list of codes is contained in SGAPJUST.DBF (qv)
The column is autopopulated by syntxsql2.prg.
See sgapjust.dbf for a complete set of info on the gap justifications.
Note particularly that the autogenerate procedure involves distilling the sgapjust (structure) from the seggap of individual rows of gaps and detachments.


The column is only coded for clause subjects, and all gapped clause subjects require them.
The master table is sgapjust.dbf. They are validated in sqlnum=453,454. They are also validated in syntxconstr=1,2,3,4,5 in syntxprg1.prg.
There is a study of them that originated the subject in studies.dbf (gntnum=74).
The validation of gaps led to the initiation of the programmatic constraint system (parallel the syntxsql.dbf) given in syntxprgs.dbf and syntxconstr.dbf,
	as executed by syntxsql1.prg and syntxsql2.prg.

The study of clause subject gaps revealed the striking result that, other than postpartive conjuncitons, each gapped finite subject only has a maximum of one gap. (this is not true for other structures like DO, see RM 1:11). 
Another interesting result is that most of the gaps are of a regular, predictable type. They are predictable in the sense that many attributive relative clauses are detached (although many are in the home segment).

This field is manually populated.
It was originally manually populated using the historical study_subj_cap.dbf that I created as I reviewed all the major clause subject gaps, as I tried to group and classify them.

*********SGAPJUST.DBF
SGAPJUST (justification for the gap in the clause subject) is the unique key for the code table sgapjust.dbf,
	which is the master file for the colnum gnt.gapjust.
Justification is a generic concept used in a number of places to indicate that the decision has been reviewed and categorized.
To see the various codes, look in the file.
gapjust is valided in programmatic constraints constrnum=1-5 in syntxprg1.prg (q.v.), listed in syntxconstr.dbf (q.v.).
For more info about gapjust, see files.dbf under filename=GAPJUST.DBF.

', 205);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SOURCE              ', N'SOURCE    ', N'SOURCE_DEF', N'1', N'SELECT SOURCE, SOURCE_DEF from SOURCE ORDER BY SOURCE     into cursor SOURCE_SOURCElabel', NULL, 206);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SRCCLASS            ', N'SRCCLASS  ', N'DESCR     ', N'1', N'SELECT SRCCLASS, DESCR from SRCCLASS ORDER BY SRCCLASS   into cursor SRCCLASS_SRCCLASSlabel', N'srcclass is the refclass of the immediate source of this word.
(it is based on the reference relation srcptr).
see refrel.srcclass.
It is validated against refrel.srcclass for gnt.refrel=refrel.refrel.
This column is autopopulated by refclass.prg.
That program transfers the source anaclass to the repition srcclass.
Note that the srcclass may differ from the osrcclass (original source class).
The values of srcclass are
N specific named source
I   indefinite source
G generic source
O pronomial source
V verbal source

*************REFREL.DBF
SRCCLASS=source class.
It is a classification of the immediate source (srcptr) of each word/repetition.
G generic substantive source
I indefinite substantive source
N specific individual named substantive source
O pronomial (anaphoric) substantive source
V verbal source.
x ineligible to be a referencing source.
blank possibly eligible but not coded with srcptr.

The srcclass that goes with each refrel in refrel.dbf is the one that must characterize the row in gnt based on gnt.refrel.  It is a requirement that helps assure that the wrong refrel is not coded on the word for its srcptr. Each refrel strictly only allows one of the 5 refclass-srcclass characteristics of the repetition-source pair.

***************
Coding requirement Justification of redundancy.
clearly, theoretically all the classes (anaclass, srcclass, eclass) are non-key inherited parent data on the refrel/erel tables and hence REDUNDANT on gnt.
But this purist normalized theoretical perspective ignores the CODING process, which is pragmatic, platform-dependent and methodological. In the current coding process, the anaclass must be autopopulated FIRST before the rerel/erel are posted manually SECOND.  There could be a gate-keeper form-coding process in an interface program for refrel/erel that escapes this sequence. But I do not have that available in my present platform. Life is tough for purist theoretical normalizers of unfunded projects, but you will just have to swallow it.
', 208);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SSMPL               ', N'UK1SSMPL  ', N'          ', N'n', N'SELECT uk1ssmpl,sslemma,ssart FROM ssmpl ORDER BY uk1ssmpl INTO CURSOR ssmpl_uk1ssmpl_label', NULL, 210);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'STDL                ', N'STDL      ', N'DESCR     ', N'1', N'SELECT STDL, DESCR from STDL ORDER BY STDL       into cursor STDL_STDLlabel', N'Every lemma-lexart-pars7 has one and only one standard lexical inflection (mword with parsedinfl.stdl=S)
see sqlnum=1304 and 1488.
Note specifically that the standards lexical inflections do not necessarily all belong to the same mlexeme per ppart.

2% of lexemes draw some standard inflections from a morphological alternate
SELECT lemma,lexart FROM parsedinfl WHERE stdl=''S'' GROUP BY lemma,lexart HAVING count(distinct mlemma+mart)>1
*127
SELECT lemma,lexart FROM parsedinfl WHERE stdl=''S'' GROUP BY lemma,lexart
*6162

semantic standard codes are
	REGULAR
		S	semantic standard (one per lemma-lexart-pars7)
		M	morphological standard (one per mlemma-mart-pars7)
		R	regular contract inflection occurrence but not standard       
		2	regular second inflection occurrence but not standard for lexeme/mlexeme    
	NOT REGULAR
		C	contextual variant (see the 12 types of nstreas.nstreas for contextual variants.)
		I	irregular variant (see the 14 types of nstreas.nstreas for irregular inflections.)
		', 211);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'STDM                ', N'STDM      ', N'DESCR     ', N'1', N'SELECT STDM, DESCR from STDM ORDER BY STDM       into cursor STDM_STDMlabel', N'REPLACE stdm WITH stdm FOR stdm$''R2CIx''
REPLACE stdm WITH ''S'' FOR EMPTY(stdm)

Note that stdm is actually a redundant column with stdl (q.v.)
stdm=chrtran(stdl,''M'',''S'')
It is merely included for dramatic emphasis to separate the concept of semantic standard clearly from morphological standard.
My personal experience is that the redundancy is helpful since the ideas are easy to confuse.

', 212);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'STUDIES             ', N'STUDYNUM  ', N'STUDY     ', N'1', N'SELECT STUDYNUM, STUDY from STUDIES ORDER BY STUDYNUM   into cursor STUDIES_STUDYNUMlabel', NULL, 215);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'STUDIES2            ', N'PRK1STUD2 ', N'STUDY2    ', N'1', N'SELECT PRK1STUD2, STUDY2 from STUDIES2 ORDER BY PRK1STUD2  into cursor STUDIES2_PRK1STUD2label', NULL, 216);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL             ', N'SUBDECL   ', N'DESCR     ', N'1', N'SELECT SUBDECL, DESCR from SUBDECL ORDER BY SUBDECL    into cursor SUBDECL_SUBDECLlabel', N'SUBDECL is the main 2-byte code that (with numb and case) determines back-termin for declensional inflections (class=NOoJAp) (see subdecl.dbf for more info.

Declension (decl) was reduced to a mere parent/generalizer of subdecl Oct12.

Subdecl=mlxdecl is a lexical property for nouns. For the other 4 declensional classes, subdecl is generalized with gender to form mlxdecl.
There are 45 subdecl and 45 mlxdecl and 37 of them are overlapping (same).
For participles, there is one mlxdecl per participial domain per mlexeme, except that 4RA has a second one for ISTJMI with 15% of the domain.

SELECT ptcdomain,mlxdecl,count(*) FROM parsedinfl WHERE class=''p'' GROUP BY ptcdomain,mlxdecl
', 217);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL3G           ', N'SUBDECL3G ', N'DESCR     ', N'1', N'SELECT SUBDECL3G, DESCR from SUBDECL3G ORDER BY SUBDECL3G  into cursor SUBDECL3G_SUBDECL3G_label', N'sele SUBDECL3GN    
replace all subdecl3gn with subdecl3g+gend
SET ORDER TO ID   && SUBDECL3G+GEND

', 218);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL3GN          ', N'SUBDECL3GN', N'          ', N'L', N'SELECT b.subdecl3gn,a.descr,g.gname from subdecl3gn b INNER JOIN subdecl3g a ON a.subdecl3g=b.subdecl3g LEFT OUTER JOIN gend g ON b.gend=g.gend ORDER BY b.roword INTO CURSOR subdecl3gn_subdecl3gn_label', NULL, 219);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL3GP          ', N'SUBDECL3GP', N'DESCR     ', N'1', N'SELECT SUBDECL3GP, DESCR from SUBDECL3GP ORDER BY SUBDECL3GP into cursor SUBDECL3GP_SUBDECL3GPlabel', N'SELECT MSLXDECL_MLXDECL
BROWSE LAST FOR mlxdecl=''2J'' 
mslxdecl and mlxdecl contain the same 47 values, which are aliases of the same 47 values of subdecl3gp, 
	the parent alias,which contains the labels.
All three columns occur in parsedinfl.dbf, but some values of each differ from the other two in some rows.
So they are mslxdecl and mlxdecl are subset tables of the xref, mslxdecl_mlxdecl
	 and there is no need for individual mslxdecl and mlxdecl master tables 
	 (since they are just aliases anyway. see colnam=ambig2).
Mlxdecl is only for morphological classes, including class=p but not class=f/n.
But mslexical is for all lexical classes so that each mslexeme-mart has exactly one mslxdecl



*10May15 spread mlxdecl to mslxdecl (in infl.prg)
SELECT * from parsedinfl WHERE mslemml=''L'' INTO CURSOR temp1
INDEX ON mslemma+mart TAG id
SELECT parsedinfl
SET RELATION TO mslemma+mart INTO temp1
REPLACE ALL mslxdecl WITH temp1.mlxdecl

sele SUBDECL3G_PTCDOMAIN
replace all SUBDECL3GP with SUBDECL3G+PTCDOMAIN
SET ORDER TO ID   && SUBDECL3GP+PTCDOMAIN
', 221);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL3G_CLASSGEND ', N'SUBDECLCG ', N'          ', N'L', N'SELECT b.subdeclcg,a.descr,g.gname,c.classname from subdecl3g_classgend b INNER JOIN subdecl3g a ON a.subdecl3g=b.subdecl3g INNER JOIN class c ON b.class=c.class LEFT OUTER JOIN gend g ON b.gend=g.gend ORDER BY b.roword3 INTO CURSOR subdecl3g_classgend_subdeclcg_label', NULL, 222);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL3G_TERMIN    ', N'SUBDECL3GT', N'          ', N'L', N'SELECT b.subdecl3gt,b.subdecl3g,a.descr,g.gname,c.casename,LEFT(c3.descr100,10) as numb,b.termin from subdecl3g_termin b INNER JOIN subdecl3g a ON a.subdecl3g=b.subdecl3g INNER JOIN case c ON b.case=c.case INNER JOIN codes c3 ON b.numb=c3.code AND c3.colnam=''NUMB ''  LEFT OUTER JOIN gend g ON b.gend=g.gend ORDER BY b.roword3 INTO CURSOR subdecl3g_termin_subdecl3gt_label', NULL, 223);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SVCORD              ', N'SVCORD    ', N'DESCR     ', N'1', N'SELECT SVCORD, DESCR from SVCORD ORDER BY SVCORD     into cursor SVCORD_SVCORDlabel', N'gcverst.SVCORD subject-verb-complement order of verb structure major components  (created 13Feb12)
gnt.acford is autogenerated by syntxsql1.prg every run. Its scope is all finite verbs in completed sentences.
There are 23 patterns/orders/valid values, but they need no master-lookup-decode table because their meanings are obvious, and they need no validation because wrong entries cannot be entered.

This simplified pigeonholling categorization of the verb is a complement to predtyp in grouping like verb structures. (SELECT predtyp,svcord,count(*) FROM gnt WHERE periodcmpl=1 AND class=''f'' GROUP BY predtyp,svcord). SVCORD summarizes the order of subject-verb-complement components of every verb structure. It is somewhat like aphmtyp, only for verbs, not articular phrases, and more abstracted. SVM ignores conjunctive and adjunct(adverbial) dependents and object complements and adjectival complements and dependents like articles whose head component function is not verbal. It is limited to examing the order of the head verb component, the subject component and any substantival complement components (primarily direct object, indirect object, discourse object, substantival predicate nominative) with acfpair=OV or LV except object complements. Specifically it ignores adjectival complements with acfpair=RV. The ordered components that are tracked are either the verb, the subject or the complement (SVC).  When more than one such compenent occurs in a row, they are contracted. So SVC may represent 3 complements, whether coordinated or of the same type or not. Normally this resulting svcord is only 1, 2, 3 symbols in the svcord attribute. However, occasionally a component strattles another component, e.g. CVC. However, even such strattling results in a maximum of a 4-symbol sequence, hence the four bytes. If object complements were added, some 5-symbol sequences would occur. While the complex sequences are possibly interesting in some studies, they are too detailed to help provide an overall human-sized picture of the main component sequences for verb structures for most purposes. Therefore they are not deemed worthy of investment and development and categorization (too much complexity can be a hinderence to understanding). The main benefit of ACFPAIR is the big picture.

Although there are actually 23 such svcord sequences, only the top six (89%) are typical and worthy of studying:
SELECT svcord,count(*),ROUND(count(*)/82.33,0) as pct FROM gnt where svcord>'' '' GROUP BY svcord into cursor temp5
SELECT * from temp5 INTO CURSOR svcord_distrib ORDER BY cnt desc
BROWSE LAST FOR pct>3

In theory, the normal full order of verb structure major components is SVC, and departures are nonstandard. 82% of all verb structures are not full, having only 1 or two component types (lacking either subject or complement). Complex orders with split components account for less than 2% of all verb structures (most of these are CVC). Full orders (having all three components, 1459 of the 8233=18%)  (BROWSE LAST for ''S''$svcord AND ''C''$svcord) are 45% standard SVC English order. The full standard orders are 8% of total; the full nonstandard orders SCV,VSC,VCS,CVS,CSV) are 10% of the total. Generally the nonstandard fronting or lasting serve for emphasis. Even in the majority of the nonstandard orders, the subject still precedes the complement. A test shows that 51% of the full relative clauses have the standard order. Why would the percentage be a ittle higher than average? Because the RC may not start with the verb. So the percentage of complement starts among full relative clauses is also much higher than normal.  There are no suprise correlations here.

However, it is true that the percentage of standard order for full class=n/p is only a fraction of the full clauses.

SELECT svcord,class,count(*) FROM gnt WHERE ''S''$svcord AND ''C''$svcord GROUP BY svcord,class INTO CURSOR temp2
SELECT sum(cnt),sum(IIF(svcord=''SVC'',cnt,0)),class FROM temp2 GROUP BY class


******62% of verb structures with subject or complement have standard order
SELECT count(*) as pct FROM gnt where svcord>'' '' AND svcord<>''V '' INTO CURSOR temp1
*5911
SELECT count(*),ROUND(count(*)/59.11,0) as ptc FROM gnt WHERE svcord$''SVC ,SV  ,VC  ''
*62%

******59% of verb structures with subject have standard order
SELECT count(*) as pct FROM gnt where ''S''$svcord AND class=''f'' INTO CURSOR temp1
*2714
SELECT count(*),ROUND(count(*)/27.14,0) as ptc FROM gnt where svcord$''SVC ,SV  ''
', 226);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SYNTXARTICLES       ', N'PRK1STXA  ', N'TITLE     ', N'1', N'SELECT PRK1STXA, TITLE from SYNTXARTICLES ORDER BY PRK1STXA   into cursor SYNTXARTICLES_PRK1STXAlabel', NULL, 227);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SYNTXOVERVW         ', N'OVERNUM   ', N'TOPIC     ', N'1', N'SELECT OVERNUM, TOPIC from SYNTXOVERVW ORDER BY OVERNUM    into cursor SYNTXOVERVW_OVERNUMlabel', N'overnum
this underused field ties back to syntxovervw.overnum documentation', 228);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SYNTXSQL            ', N'SQLNUM    ', N'INTO      ', N'1', N'SELECT SQLNUM, INTO from SYNTXSQL ORDER BY SQLNUM     into cursor SYNTXSQL_SQLNUMlabel', N'SQLNUM
arbitrary unique file key -- independent of callset
assigned sequentially as SQL added
Normally the sequence within callset does not matter.
However, with errnum=blank, it does matter.
errnum1=blank signals a temporary stage cursor that is input to a later sql
maybe there should be a more formal system


*********SYNTXRUL
syntxrul.sqlnum relates syntxrul.rulnum directly to syntxsql.sqlnum.
This is a very valuable relation for tracing existing validations when they need to be modified or questions or they overlap.

This file gives a 1-1 relation between sqlnum and rulnum.
However an extended many-to-one relation is given in syntxval.dbf

********FKEY
SQLNUM
Occasionally the foreign key validation is replicating one of the sqlnum from syntxsql.dbf

********FCOLNAM
sometimes the filnam.colnam is validated in SYNTXSQL.dbf rather than in FKEY.DBF.
FKEY.PRG detects this when it is confirming valid values constraints for each column.', 229);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TCLASS              ', N'TCLASS    ', N'TCLASSNAME', N'1', N'SELECT TCLASS, TCLASSNAME from TCLASS ORDER BY TCLASS     into cursor TCLASS_TCLASSlabel', N'TCLASS
This is the traditional 8 classes found in standard dictionaries in English. It is commonly used for Greek also.
NOJVPBIC
These were developed in the 18th century for English.
Gramcord essentially follows the traditional 8 classes but
A (article) is broken off from O (in recognition of the tradtional importance of the article in Greek)
M (improper preposition) is broken off from P (actually from B). This distinction is important but usually ignored, and strictly Greek.
T (particle) is a Greek class, broken off from B.
', 230);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TENS                ', N'TENS      ', N'          ', N'3', N'SELECT t.tens,LEFT(c.descr100,20) as aspect,t.primhist FROM tens t,codes c WHERE c.colnam=''ASPECT '' AND c.code=t.aspect ORDER BY t.roword into cursor TENS_TENSlabel
', N'SELECT t.tens,LEFT(c.descr100,20) as aspect,t.primhist FROM tens t,codes c WHERE c.colnam=''ASPECT '' AND c.code=t.aspect ORDER BY t.roword
', 231);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TENS                ', N'TENS      ', N'INDICDESC2', N'2', N'SELECT TENS, INDICDESC2 from TENS ORDER BY TENS       into cursor TENS_TENSlabel', N'See gnt.dbf.', 232);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TENS                ', N'TENS      ', N'INDICDESCR', N'1', N'SELECT TENS, INDICDESCR from TENS ORDER BY TENS       into cursor TENS_TENSlabel', N'See gnt.dbf.', 233);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TENSMOOD            ', N'TENSMOOD  ', N'DESCR     ', N'1', N'SELECT TENSMOOD, DESCR from TENSMOOD ORDER BY TENSMOOD   into cursor TENSMOOD_TENSMOODlabel', NULL, 235);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TERM_COMPARISON     ', N'PRK1TRMC  ', N'TERMS     ', N'1', N'SELECT PRK1TRMC, TERMS from TERM_COMPARISON ORDER BY PRK1TRMC   into cursor TERM_COMPARISON_PRK1TRMClabel', NULL, 239);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'THRAXCLASS          ', N'THRAXCLASS', N'THCLASSNAM', N'1', N'SELECT THRAXCLASS, THCLASSNAM from THRAXCLASS ORDER BY THRAXCLASS into cursor THRAXCLASS_THRAXCLASSlabel', N'CLASS8 the eight classical parts of speach as listed by Dionysius Thrax
nomen, pronoun,article,participle,verb,preposition,adverb,conjunction
They were partly functional and partly morphological, mostly lexical except for participles.
see dbfcols.filnam+colnam=GNT.FCLASS and class.dbf for a comprehensive overview of class (&category)

SELECT a.class8,a.cat,count(*),ROUND(count(*)/1381.78,0) as pct FROM morphclass a,gnt b WHERE a.morphclass=b.class AND ellips='' '' GROUP BY a.cat, a.class8


Thrax reclassifications 
SELECT a.lemma,MIN(b.class8),MAX(b.class8),count(*) FROM gnt a,nomclass b WHERE a.class=b.nomclass AND a.lemma>'' '' AND NOT a.class$''fnp'' GROUP BY a.lemma HAVING count(distinct b.class8)>1

See class.dbf under files for an overview of the 6 kinds of classes (but class1 cannot go in morphclass.dbf).
', 240);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCDIM1             ', N'TOCDIM1   ', N'DESCR     ', N'1', N'SELECT TOCDIM1, DESCR from TOCDIM1 ORDER BY TOCDIM1    into cursor TOCDIM1_TOCDIM1label', N'A dimension is one or more levels (usually more) in the table of contents.', 242);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCFCOLGRAMTAG      ', N'PRK1TOCGT ', N'          ', N'n', N'SELECT prk1tocgt,colnam,val1 FROM tocfcolgramtag ORDER BY prk1tocgt INTO CURSOR prk1tocgt_tocfcolgramtag_label', NULL, 243);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCIDEA             ', N'PRK1TOCI  ', N'DESCR     ', N'1', N'SELECT PRK1TOCI, DESCR from TOCIDEA ORDER BY PRK1TOCI   into cursor TOCIDEA_PRK1TOCIlabel', NULL, 245);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCOUTLIN           ', N'ORDER1    ', N'OUTDESCR  ', N'1', N'SELECT ORDER1, OUTDESCR from TOCOUTLIN ORDER BY ORDER1     into cursor TOCOUTLIN_ORDER1label', NULL, 246);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCOUTLIN           ', N'ORDER2    ', N'OUTDESCR  ', N'1', N'SELECT ORDER2, OUTDESCR from TOCOUTLIN ORDER BY ORDER2     into cursor TOCOUTLIN_ORDER2label', NULL, 247);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCPRGS             ', N'PRK1TOCP  ', N'DESCR     ', N'1', N'SELECT PRK1TOCP, DESCR from TOCPRGS ORDER BY PRK1TOCP   into cursor TOCPRGS_PRK1TOCPlabel', NULL, 248);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TYP                 ', N'TYP       ', N'DESCR     ', N'1', N'SELECT TYP, DESCR from TYP ORDER BY TYP        into cursor TYP_TYPlabel', N'gnt.TYP
direct from GRAMCORD gcvers2

*******DBFCOLIGNOR.DBF (this is nonnormalized and needs to be fixed
Typ gives the reason why this file is ignored.
BAK is the typical reason (i.e. it was a simple backup at a point in time)

*******JSTUDY this is nonnormalized and needs to be addressed, removed?
SELECT typ,count(*) FROM jstudy GROUP BY typ
This is the key classification indicator for the comparative particle THAN.
', 251);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UK                  ', N'UK1UK     ', N'          ', N'n', N'SELECT uk1uk,filnam,ukcols,ukwhere FROM uk ORDER BY uk1uk INTO CURSOR uk_uk1uk_label', NULL, 252);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UKCOLNAM            ', N'UK1UKCOLN ', N'          ', N'L', N'SELECT b.uk1ukcoln,b.filnam,b.colnam,b.uknum,a.ukcols,a.ukwhere FROM ukcolnam b,uk a WHERE a.filnam=b.filnam AND a.uknum=b.uknum ORDER BY b.filnam,b.uknum INTO CURSOR ukcolnam_uk1ukcoln_label', NULL, 253);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'USCPAIR             ', N'USCPAIR   ', N'          ', N'L', N'SELECT a.uscpair,b.lxcatname,d.dfuncnam,h.hfuncnam,l.lxcatname as hlxcatname FROM uscpair a,lxcat b,dfunc d,hfunc h,lxcat l WHERE a.lxcat=b.lxcat AND a.dfunc=d.dfunc AND a.hfunc=h.hfunc AND a.hlxcat=l.lxcat ORDER BY a.roword3 INTO CURSOR uscpair_uscpair_label', NULL, 254);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'USCTYP              ', N'USCTYP    ', N'DESCR     ', N'1', N'SELECT USCTYP, DESCR from USCTYP ORDER BY USCTYP     into cursor USCTYP_USCTYPlabel', NULL, 255);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8                ', N'UNICODE   ', N'LETTERNAM ', N'1', N'SELECT UNICODE, LETTERNAM from UTF8 ORDER BY UNICODE    into cursor UTF8_UNICODElabel', N'This column is included in the utf8 tables as an equivalent for comparison and completeness of information about the unicode.
Of course there is a 1-1 relation between the standard consortium unicode and the utf8 (there are 7 implementations of unicode, according to Wikipedia. The point to note is that when searching the web for unicode tables, one will almost always find the standard consortium table values, and almost never the polytonic Greek utf8.

Note that unicode is always 16 bits, while utf8 is 1 or 2 bytes (I think that should be 2 or 3 bytes) (mono or polytonic subseries of Greek unicode). However UNICODE is the UK for all the letters/characters in BOTH tables. There is no other 1-column UK in utf8 for the whole Greek unicode character set because some keys are 2 and some are 2 bytes.


utf8=cr1+cr2+cr3
cr1=char(cd1)
unicode=HEX( cd1*256*256+cd2*256+cd3) symbolic
unicode=HEX(x1*16**5+x2*16**4+hx3*16**3+hx4*16**2+hx5*16+hx6)  symbolic
BROWSE LAST FOR cd1<>(ASC(CHRTRAN(hx1,''0123456789abcdef'',''ABCDEFGHIJKLMNOP''))-65)*16+ASC(CHRTRAN(hx2,''0123456789abcdef'',''ABCDEFGHIJKLMNOP''))-65


	replace ALL cr1 WITH LEFT(utf8,1)
	replace ALL cr2 WITH substr(utf8,2,1)
	replace ALL cr3 WITH RIGHT(utf8,1)
replace ALL hx1 WITH SUBSTR(''0123456789abcdef'',INT(cd1/16)+1,1)
replace ALL hx2 WITH SUBSTR(''0123456789abcdef'',MOD(cd1,16)+1,1)
replace ALL hx3 WITH SUBSTR(''0123456789abcdef'',INT(cd2/16)+1,1)
replace ALL hx4 WITH SUBSTR(''0123456789abcdef'',MOD(cd2,16)+1,1)
replace ALL hx5 WITH SUBSTR(''0123456789abcdef'',INT(cd3/16)+1,1)
replace ALL hx6 WITH SUBSTR(''0123456789abcdef'',MOD(cd3,16)+1,1)
', 256);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8                ', N'UTF8      ', N'LETTERNAM ', N'1', N'SELECT UTF8, LETTERNAM from UTF8 ORDER BY UTF8       into cursor UTF8_UTF8label', NULL, 257);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8M               ', N'UNICODE   ', N'          ', N'n', N'SELECT b.UNICODE,a.letternam from UTF8M b,utf8 a WHERE a.unicode=b.unicode ORDER BY b.UNICODE    into cursor UTF8M_UNICODElabel', N'This column is included in the utf8 tables as an equivalent for comparison and completeness of information about the unicode.
Of course there is a 1-1 relation between the standard consortium unicode and the utf8 (there are 7 implementations of unicode, according to Wikipedia. The point to note is that when searching the web for unicode tables, one will almost always find the standard consortium table values, and almost never the polytonic Greek utf8.

Note that unicode is always 16 bits, while utf8 is 1 or 2 bytes (I think that should be 2 or 3 bytes) (mono or polytonic subseries of Greek unicode). However UNICODE is the UK for all the letters/characters in BOTH tables. There is no other 1-column UK in utf8 for the whole Greek unicode character set because some keys are 2 and some are 2 bytes.


utf8=cr1+cr2+cr3
cr1=char(cd1)
unicode=HEX( cd1*256*256+cd2*256+cd3) symbolic
unicode=HEX(x1*16**5+x2*16**4+hx3*16**3+hx4*16**2+hx5*16+hx6)  symbolic
BROWSE LAST FOR cd1<>(ASC(CHRTRAN(hx1,''0123456789abcdef'',''ABCDEFGHIJKLMNOP''))-65)*16+ASC(CHRTRAN(hx2,''0123456789abcdef'',''ABCDEFGHIJKLMNOP''))-65


	replace ALL cr1 WITH LEFT(utf8,1)
	replace ALL cr2 WITH substr(utf8,2,1)
	replace ALL cr3 WITH RIGHT(utf8,1)
replace ALL hx1 WITH SUBSTR(''0123456789abcdef'',INT(cd1/16)+1,1)
replace ALL hx2 WITH SUBSTR(''0123456789abcdef'',MOD(cd1,16)+1,1)
replace ALL hx3 WITH SUBSTR(''0123456789abcdef'',INT(cd2/16)+1,1)
replace ALL hx4 WITH SUBSTR(''0123456789abcdef'',MOD(cd2,16)+1,1)
replace ALL hx5 WITH SUBSTR(''0123456789abcdef'',INT(cd3/16)+1,1)
replace ALL hx6 WITH SUBSTR(''0123456789abcdef'',MOD(cd3,16)+1,1)
', 258);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8M               ', N'UTF8M     ', N'          ', N'n', N'SELECT b.UTF8M,a.letternam from UTF8M b,utf8 a WHERE a.unicode=b.unicode ORDER BY b.UNICODE    into cursor UTF8M_UTF8Mlabel', NULL, 259);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8M               ', N'UTF8MHEX  ', N'          ', N'n', N'SELECT b.UTF8MHEX,a.letternam from UTF8M b,utf8 a WHERE a.unicode=b.unicode ORDER BY b.UTF8MHEX   into cursor UTF8M_UTF8MHEXlabel', NULL, 260);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8P               ', N'UNICODE   ', N'          ', N'n', N'SELECT b.UNICODE,a.letternam from UTF8P b,utf8 a WHERE a.unicode=b.unicode ORDER BY b.UNICODE    into cursor UTF8P_UNICODElabel', N'This column is included in the utf8 tables as an equivalent for comparison and completeness of information about the unicode.
Of course there is a 1-1 relation between the standard consortium unicode and the utf8 (there are 7 implementations of unicode, according to Wikipedia. The point to note is that when searching the web for unicode tables, one will almost always find the standard consortium table values, and almost never the polytonic Greek utf8.

Note that unicode is always 16 bits, while utf8 is 1 or 2 bytes (I think that should be 2 or 3 bytes) (mono or polytonic subseries of Greek unicode). However UNICODE is the UK for all the letters/characters in BOTH tables. There is no other 1-column UK in utf8 for the whole Greek unicode character set because some keys are 2 and some are 2 bytes.


utf8=cr1+cr2+cr3
cr1=char(cd1)
unicode=HEX( cd1*256*256+cd2*256+cd3) symbolic
unicode=HEX(x1*16**5+x2*16**4+hx3*16**3+hx4*16**2+hx5*16+hx6)  symbolic
BROWSE LAST FOR cd1<>(ASC(CHRTRAN(hx1,''0123456789abcdef'',''ABCDEFGHIJKLMNOP''))-65)*16+ASC(CHRTRAN(hx2,''0123456789abcdef'',''ABCDEFGHIJKLMNOP''))-65


	replace ALL cr1 WITH LEFT(utf8,1)
	replace ALL cr2 WITH substr(utf8,2,1)
	replace ALL cr3 WITH RIGHT(utf8,1)
replace ALL hx1 WITH SUBSTR(''0123456789abcdef'',INT(cd1/16)+1,1)
replace ALL hx2 WITH SUBSTR(''0123456789abcdef'',MOD(cd1,16)+1,1)
replace ALL hx3 WITH SUBSTR(''0123456789abcdef'',INT(cd2/16)+1,1)
replace ALL hx4 WITH SUBSTR(''0123456789abcdef'',MOD(cd2,16)+1,1)
replace ALL hx5 WITH SUBSTR(''0123456789abcdef'',INT(cd3/16)+1,1)
replace ALL hx6 WITH SUBSTR(''0123456789abcdef'',MOD(cd3,16)+1,1)
', 262);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8P               ', N'UTF8P     ', N'          ', N'n', N'SELECT b.UTF8P,a.letternam from UTF8P b,utf8 a WHERE a.unicode=b.unicode ORDER BY b.UTF8P into cursor UTF8P_UTF8Plabel', NULL, 263);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8P               ', N'UTF8PHEX  ', N'          ', N'n', N'SELECT b.UTF8PHEX,a.letternam from UTF8P b,utf8 a WHERE a.unicode=b.unicode ORDER BY b.UTF8PHEX into cursor UTF8P_UTF8PHEXlabel', NULL, 264);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'VERBTYPE            ', N'VERBTYPE  ', N'DESCR     ', N'1', N'SELECT VERBTYPE, DESCR from VERBTYPE ORDER BY VERBTYPE   into cursor VERBTYPE_VERBTYPElabel', N'verbtype=verb type (a property of the verb in lexemev.dbf) similar to arguments in functional grammar

14Dec12 (see syntxprojlog)
I established a set of objective validations for obj1,objd,objg which are the objective basis for verbtype.


The idea of verbtype is circular. It is taken from statistics of obja,objd,objg generated from coding, much of it manually selected to complete the verbtyp. Then in turn the statistically generated verbtype is used to characterize the capacity of the verbal lexeme to take objects (arguments).

OBJA=A means verbal lexeme may take accusative object  (report=DO**/RETOB)
	excluding discourse, verbid complements, PARTVG
1Jun10 this is the start of a replacement system for verbtyp/compltyp in lexemev.dbf
new elements: obja,objd,objg,verbtype
purpose of the new system:
1. have a simple, clean test on the obja,objd,objg (see sqlnum=673)
2. have a simple, clean verbtype in one column: verbtype
	(the old system was too complex, requiring several fields and memory,familiarity)
simple distribution
SELECT l.verbtype,l.obja,l.objd,l.objg,count(*),count(distinct l.lemma),round(count(*)/288.69,0) as pct,MAX(c.descr) as descr FROM lexemev l,CODES c,gnt a WHERE a.lemma=l.lemma AND l.verbtype=c.code AND c.colnam=''VERBTYPE'' GROUP BY l.verbtype,l.obja,l.objd,l.objg INTO CURSOR verbtype1

distribution of verbtype showing licenced object patterns
there is to be only one verbtype per obja-objd-objo pattern
SELECT l.verbtype,l.obja,l.objd,l.objg,count(*),count(distinct l.lemma),round(count(*)/288.69,0) as pct FROM gnt a,lexemev l WHERE a.lemma=l.lemma GROUP BY l.verbtype,l.obja,l.objd,l.objg into cursor verbtype2
(note that 641 out of  1861 lemma remain uncoded in lexemev)
(but they are only 1030 occurrances out of 28869)

*initial population routines 1Jun10
REPLACE verbtype WITH LOWER(verbtyp) FOR verbtyp$''3Tcem''
REPLACE verbtype WITH ''t'' FOR verbtyp=''i'' AND verbtyp2>'' ''
REPLACE verbtype WITH ''i'' FOR verbtyp=''i'' AND verbtyp2='' ''
REPLACE verbtype WITH verbtyp2 FOR compltyp=''dat''
REPLACE verbtype WITH ''g'' FOR compltyp=''go''
REPLACE verbtype WITH verbtyp2 FOR compltyp=''do'' AND verbtyp2>'' ''
REPLACE verbtype WITH ''t'' FOR compltyp=''do'' AND verbtyp2='' ''
*
*now that I have done all this careful work with actual observations, I am going to wreck it for transitive
replace obja with ''A'', objd with ''D'' for verbtype=''t''
REPLACE objd WITH ''D'' FOR verbtyp=''i'' AND objd='' ''


SELECT verbtype,obja,objd,objg,count(*) FROM lexemev GROUP BY verbtype,obja,objd,objg
so here we see that each verbtyp only has one obja-objd-objg licenced pattern.
except
1. 3 verbtyp=g also allow obja=A
2. 3 verbtyp=i allow obja=A because they become transitive as causatives
3. 3 verbtyp=m allow obj=A because the verb has two modes: transitive or motion
4. transitive has blanks in the objects because they are not observed (yet?)
	(however, D is always allowed if A is observed)

(vpop has been replaced by prepprfx)
Mixed dative verbtypes (report=IO, semfunc=VPOP)
SELECT a.bkchapvers,a.lemma,b.gntnum FROM gnt a,gnt b, lexemev l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr;
	AND b.report=''IO'' AND b.semfunc=''VPOP''

PARASTJNAI          
EGKENTRISQJSONTAI 
SULLAMBANW          1H 
QEMELIOW            1G 
EPOIKODOMEW         1J 


report=IO has verbtype=i/t
report=DATOB has verbtype=o
report=DATPX has verbtype=p
Although they are all dative objects they have different verb types.
Generally these reports are cleanly separated by lexeme (see lexeme.verbtype)
However occasionally the same lexeme has two kinds.
semfunc=IO/VPOP is used to correct this
report+semfunc=IO+VPOP means that this verb generally takes IO, but takes VPOP instead in some occurrnces.

sele gcvers6
BROWSE last FOR report=''DAT'' AND semfunc=''IO'' OR report=''IO'' AND semfunc=''VPOP''
', 265);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'VOIC                ', N'VOIC      ', N'VDESCR    ', N'1', N'SELECT VOIC, VDESCR from VOIC ORDER BY VOIC       into cursor VOIC_VOIClabel', N'VOIC the morphological voice of the verb.
mostly from gramcord but rarely changed (see gramcord_change)


******CLAUSTYP.DBF
the voic of the predicate verb
which is usually the only verb, but is (one of) the infinite verbs if the verb is periphrastic.
Warning: this may be either the finite or the infinite verb voic.
The method of selecting the perticular infinite verb depends on the fall-through order ftord.
', 267);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'VVTYPE              ', N'VVTYPE    ', N'DESCR     ', N'1', N'SELECT VVTYPE, DESCR from VVTYPE ORDER BY VVTYPE     into cursor VVTYPE_VVTYPElabel', N'VVTYPE (valid value type) is a row type for fcolnam (column-attribute within its table) that focuses on differentiating between valid value sources and children (see master vvtype.dbf). It is maintained by vvtype_deriv.prg, which derives an equivalent vvtype but does not actually  populate fcolnam.vvtype. Fcolnam.vvtype works closely with acoltype for the aliases. vvtype_deriv.prg also derives vvalias and compares the actual to the derived. Three basic vv typing attributes work together:
	colnam.coltype
	fcolnam.vvtype
	fcolnam.acoltype
Even though colnam.dbf is a parent of fcolnam and vvtype-acoltype are attributes of fcolnam,
	nevertheless, the subset fcolnam where c.vvsourcfil=f.filnam is a 1-1 extension of a subset of colnam,
	and the subset of vvtype where vvchild<>V is also a parent table of colnam, i.e., a typing attribute of colnam in addition to fcolnam.
	colnam.vvacoltype is the fourth valid value typing attribute. It indicates how vvtype and acoltype are parents (inhereted types) of colnam.

Classification of the 7 valid value column types vvtype=PSTQUON.
(Codes is also an 8th valid value source but code/ncode are not 1-col keys.)
5 single column names identify 5 of the 6 children by vvtype=pstqC. 
All parent alieses are also same-name parents. Vvacoltype shows which vvtype may be child or parent aliases.
I.	The 8 valid value sources: (however only 8 of are 1-col since codes is 2-col)
	A.	Sources with children
		a. 	same-name source (vvparsourc=P)
			1. 	vvtype=P		prime: unconditional primary 1-col parent key in the valid values source file (vvsourcfil)
			2. 	vvtype=S		single (secondary)  unconditional secondary 1-col parent UK in the valid values source file (vvsourcfil)
			3. 	vvtype=T		subset (secondary) conditional secondary 1-col parent UK of a subset of file which is the valid values source file (vvsourcfil)
		b. 	unkeyed sources (vvsourcfil)
			4. vvtype=Q
		c.	code tables  		codes, valid value code sources of fcolnam child rows with vvtype=C
	B.	Sources without children
		a.	colnam occurs in only 1 table
			6.	vvtype=U		keyed 1-table source
			7.	vvtype=O		unkeyed 1-table source
		b. 	valid value	source is the first letter of the column name
			8.	vvtype=N
II.	The 5 children:
	A. children of a keyed source
		a. same-name children
			1.	vvtype=p			child (copy) of a prime key in a different table
			2.	vvtype=s			child (copy) of a single key in a nonsource table
			3	vvtype=t			child (copy) of a subset parent key in a nonsource table
		b.	children of unkeyed sources
			4.	vvtype=q			child (copy) of an unkeyed source
		c.	children of code tables
			5.	vvtype=C			valid values are in code tables differentiated by codes.colnam
III	vvtype=R				unsourced, reusable column name occuring in more than one table with uncoordinated values.
', 270);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'WSTAT               ', N'WSTATNUM  ', N'WSTAT     ', N'1', N'SELECT WSTATNUM, WSTAT from WSTAT ORDER BY WSTATNUM   into cursor WSTAT_WSTATNUMlabel', NULL, 271);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'XHFUNC              ', N'XHFUNC    ', N'XHFUNCNAM ', N'1', N'SELECT XHFUNC, XHFUNCNAM from XHFUNC ORDER BY XHFUNC     into cursor XHFUNC_XHFUNClabel', N'see filnam.comment for filnam=XHFUNC

The reason that xhfunc is in acdfunc and child file grel1 is that in each table some rows are single-hfunc and others are mixed.
Some rows of grel1 may be unmixed even though the parent acdfunc is mixed.
Therefore if acdfunc is unmixed (<>x) then hfunc will carry down to grel1.
But if acdfunc is mixed (=x) then some rows of grel1 may have xhfunc=x, but other rows may have xhfunc<>x, so they do not match the parent.
This is natural once it is understood. The columns are not actually redundant of acdfunc.xhfunc=x. For acdfunc.xhfunc<>x, grel1.xexfunc is redundant.
Note that grel.dbf lacks xhfunc, although it could have one like grel1.dbf.
Note that only adverbials and conjunctives are mixed, not substantival or adjectival.
Why does the indicator exist at all? It is desirable to know as much of the character of the GREL1 as possible to categorize it quickly and see its place.
If the GREL1 has a unique hfunc, it is desirable to identify it, not ignore it merely because it is not available for some adverbial/conjunctive general grammatical relations.', 272);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCRUL0             ', N'ACCRUL0   ', N'DESCR     ', N'1', NULL, NULL, 3);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCRUL0D            ', N'ACCRUL0D  ', N'DESCR     ', N'1', NULL, NULL, 4);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCRUL2             ', N'ACCRUL2   ', N'DESCR     ', N'1', NULL, NULL, 5);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCRULE             ', N'ACCRULE   ', N'DESCR     ', N'1', NULL, NULL, 6);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCRULED            ', N'ACCRULED  ', N'DESCR     ', N'1', NULL, NULL, 7);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCSECT             ', N'ACCSECT   ', N'DESCR     ', N'1', NULL, NULL, 8);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ACCSYLSHFT          ', N'ACCSYLSHFT', N'DESCR     ', N'1', NULL, NULL, 9);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'APHMTYP             ', N'APHMTYP   ', N'DESCR     ', N'1', NULL, NULL, 15);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'APHMTYPPOS          ', N'APHMTYPPOS', N'DESCR     ', N'1', NULL, N'gnt.aphmtyppos is posted directly to gnt from report as overshoot regardless of whether the head is articular (a.art>'' '')
	although if report.sartic=N, then report.aphmtyppos=blank and the corresponding modifier gnt.aphmtyppos will be empty.', 16);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ARTICULAR           ', N'ARTICULAR ', N'DESCR     ', N'1', NULL, NULL, 19);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'BTYPE               ', N'BTYPE     ', N'DESCR     ', N'1', NULL, NULL, 31);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CARAPTYP7S          ', N'CARAPTYP7S', N'DESCR     ', N'1', NULL, NULL, 32);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CLASS               ', N'CLASS     ', N'CLASPHRNAM', N'1', NULL, NULL, 41);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CNSTROWS            ', N'CNSTROW   ', N'DESCR     ', N'1', NULL, NULL, 49);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'CODPOL              ', N'CODPOLNUM ', N'POLDESCR  ', N'1', NULL, NULL, 53);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'COLNAM              ', N'COLNAM    ', N'LONGNAME  ', N'1', NULL, NULL, 54);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DDCACCTYP3          ', N'DDCACCTYP3', N'DESCR     ', N'1', NULL, NULL, 63);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'DHCFUNC             ', N'DHCFUNC   ', N'SYNTAGNAM ', N'2', NULL, NULL, 70);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'ENCLINKTYP          ', N'ENCLINKTYP', N'DESCR     ', N'1', NULL, NULL, 80);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'EXRUL               ', N'EXRUL     ', N'EXRULNAM  ', N'1', NULL, NULL, 83);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FCORGANIZ           ', N'FCNUM     ', N'DESCR     ', N'1', NULL, NULL, 85);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'FILORDTYP           ', N'FILORDTYP ', N'DESCR     ', N'1', NULL, NULL, 89);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GCRUL               ', N'SQLNUM    ', N'GCRUL80   ', N'1', NULL, NULL, 96);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'GENDEXCEP           ', N'GENDEXCEP ', N'DESCR     ', N'1', NULL, NULL, 98);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'IACCTYP             ', N'IACCTYP   ', N'DESCR     ', N'1', NULL, NULL, 113);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'INFL                ', N'MWORD     ', N'MWORDU    ', N'1', NULL, NULL, 115);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'LXCLASS             ', N'LXCLASS   ', N'LXCLASPRNM', N'2', NULL, NULL, 137);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MARKER              ', N'MARKER    ', N'DESCR     ', N'1', NULL, NULL, 140);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MENCNST             ', N'MENCNST   ', N'DESCR     ', N'1', NULL, NULL, 142);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MODRULMOD           ', N'MODRULMOD ', N'DESCR     ', N'1', NULL, NULL, 145);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'MODRULMOD           ', N'MODRULMOD ', N'MODPRG    ', N'2', NULL, NULL, 146);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'NEGRELTYP           ', N'NEGRELTYP ', N'DESCR     ', N'1', NULL, NULL, 155);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'OOPATH              ', N'OOPATHNUM ', N'OOPATH    ', N'1', NULL, NULL, 159);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'OPENOFFICE_FILES    ', N'OOFILNUM  ', N'OOFILNAM  ', N'1', NULL, NULL, 160);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PARSTYP             ', N'PARSTYP   ', N'DESCR     ', N'1', NULL, NULL, 165);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PHRASENAME          ', N'PHRASECODE', N'DESCR     ', N'1', NULL, NULL, 167);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PHRASENAME          ', N'PHRASECODE', N'PHRASENAME', N'2', NULL, NULL, 168);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'PRG                 ', N'PRG       ', N'DESCR     ', N'1', NULL, NULL, 180);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'QDACCRUL            ', N'QDACCRUL  ', N'DESCRIP   ', N'1', NULL, NULL, 185);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'REPHFUNC            ', N'REPHFUNC  ', N'REPHFUNCNM', N'1', NULL, NULL, 191);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'RTREE               ', N'RTREENUM  ', N'RTREDESCR ', N'1', NULL, NULL, 195);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'RTREEOUTLIN         ', N'RTREENUM  ', N'RTREEDESCR', N'1', NULL, NULL, 196);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'RUL                 ', N'RULNUM    ', N'MODRULDESC', N'1', NULL, NULL, 197);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SCR                 ', N'SCRNUM    ', N'DESCR     ', N'1', NULL, NULL, 200);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SCR                 ', N'SCRNUM    ', N'PROCNAM   ', N'2', NULL, NULL, 201);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SQLNUMEX            ', N'SQLNUMEX  ', N'DESCR     ', N'1', NULL, NULL, 207);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SREL                ', N'SREL      ', N'SRELDESCR ', N'1', NULL, NULL, 209);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'STRUCSTATS          ', N'GNTNUM    ', N'HIER      ', N'1', NULL, NULL, 213);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'STRUCTYP            ', N'STRUCTYP  ', N'STRUCTYPNM', N'1', NULL, NULL, 214);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBDECL3GP          ', N'SUBDECL3GP', N'DECLLISTP ', N'2', NULL, NULL, 220);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBFILNUM           ', N'SUBFILNUM ', N'SDESCR    ', N'1', NULL, NULL, 224);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TENSES              ', N'TENSES    ', N'DESCR     ', N'1', NULL, NULL, 234);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TENSMOODS           ', N'TENSMOODS ', N'DESCR     ', N'1', NULL, NULL, 236);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TERM                ', N'TID       ', N'TERM      ', N'1', NULL, NULL, 237);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TERMEXCEP           ', N'TERMEXCEP ', N'DESCR     ', N'1', NULL, NULL, 238);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TMPFILNAM           ', N'TMPFILNAM ', N'DESCR     ', N'1', NULL, NULL, 241);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOCFCOLSQL          ', N'COLNAM    ', N'DESCR     ', N'1', NULL, NULL, 244);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TOPFCNUM            ', N'TOPFCNUM  ', N'DESCR     ', N'1', NULL, NULL, 249);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'TVPPART             ', N'TV        ', N'DESCR     ', N'1', NULL, NULL, 250);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'UTF8OMEGA2          ', N'GCLET     ', N'DESCR     ', N'1', NULL, NULL, 261);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'VIEW                ', N'VIEWID    ', N'VIEW      ', N'1', NULL, NULL, 266);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'VPFCORD             ', N'VPFCORD   ', N'DESCR     ', N'1', NULL, NULL, 268);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'VPFCS               ', N'VPFCS     ', N'DESCR     ', N'1', NULL, NULL, 269);

INSERT INTO [attrlabel] ([FILNAM], [COLNAM], [LCOLNAM], [LABELTYP], [SQL], [COMMENT], [PRK1ALABEL]) VALUES (N'SUBORDMOOD          ', N'UK1LEX    ', N'LEMMA     ', N'1', NULL, NULL, 225);

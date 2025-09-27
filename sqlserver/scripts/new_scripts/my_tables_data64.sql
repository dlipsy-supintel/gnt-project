INSERT INTO [dfunc] ([DFUNC], [DFUNCNAM], [OSC], [FUNCSYSTEM], [ROWORD], [COMMENT], [CNT], [PCT], [DSTRUCODE], [DSTRUCNAME]) VALUES (N'i', N'independent  ', N'S', N'H', 1, N'"Independent" is not actually a real dfunc. It is just a negative placeholder in the dfunc or fpair columns etc for independent words (mostly finite verbs) that have no dfunc because thay are the head of an independent structure, the main unit of syntax. Dfunc=i means that the word is independent and thus has no dependent function.

', 3358, 7, N'IndP   ', N'independent structure ');

INSERT INTO [dfunc] ([DFUNC], [DFUNCNAM], [OSC], [FUNCSYSTEM], [ROWORD], [COMMENT], [CNT], [PCT], [DSTRUCODE], [DSTRUCNAME]) VALUES (N'S', N'substantival ', N'S', N'H', 2, N'The substantival concept is best explained by the 24 noun-like grel that it encompases
SELECT a.acdfunc,b.* FROM grel1 a,grel b,acdfunc c WHERE a.acdfunc=c.acdfunc AND a.grel1 =b.grel1 and c.dfunc=''S'' INTO CURSOR substantival_grel


percentage of the 21 substantival grel that are articular

OP		GCM		normal (32-42)
		GENOB	a little high (50%)
		OP			normal
OV		DATOB	normal
		DD			very low (under 5)
		DO			normal
		GO			normal
		ID			very low
		IO			normal
		NC			very low
PV		OCS		very low
		PCS		low (under 19)
SV		SUBJ		normal
Tb		WC		low
VV		VOC		low
Zs		APP		a little low
		EPEX		low
		GEN		normal
		NPEND	normal
		SSMOD	low
		TCLF		low
SELECT acfpair,grel,COUNT(*) FROM gnt WHERE dfunc=''S'' AND periodcmpl=''P'' GROUP BY acfpair,grel INTO CURSOR temp1
SELECT acfpair,grel,art,COUNT(*) FROM gnt WHERE dfunc=''S'' AND periodcmpl=''P'' GROUP BY acfpair,grel,art INTO CURSOR temp2

SELECT b.*,a.cnt as tot,ROUND(b.cnt*100/a.cnt,0) as pct FROM temp2 b,temp1 a WHERE a.grel=b.grel AND b.art=''A''
', 17702, 39, N'SbstvlP', N'substantival phrase   ');

INSERT INTO [dfunc] ([DFUNC], [DFUNCNAM], [OSC], [FUNCSYSTEM], [ROWORD], [COMMENT], [CNT], [PCT], [DSTRUCODE], [DSTRUCNAME]) VALUES (N'J', N'adjectival   ', N'S', N'H', 3, N'
Since adjectivals (dfunc=J) are divided into attributive and predicatie (acfpair=Js,RV),
	the task is to differentiate between acfpair=Js/RV for dfunc=J without referring to the acfpair/grel/report/semfunc.

***interlude: Although verbtype is a determinant of the grel within acfpair=RV, nevertheless, 
	adding it to the acfpair determinants from dfunc=J is useless 
	because it fails to permet one of the actual complex 5 determinants below to be removed, i.e. it adds nothing.
sele l.pronadj,v.verbtype,a.dfunc as dfunca,b.* from gnt b inner join gnt a on a.gntnum=b.hdptr and a.report>'' '' ;
	inner join lexeme l on b.lemma=l.lemma;
	left outer join lexemev v on v.lemma=a.lemma and v.lexart=a.lexart;
	where b.dfunc=''J'' into cursor temp1
***end of interlude

*14990
	
sele v.verbtype,l.pronadj,b.* from gnt a,gnt b,lexeme l,lexemev v where a.dfunc>'' '' and a.gntnum=b.hdptr and b.dfunc=''J'' and b.lemma=l.lemma and a.lemma=v.lemma and a.lexart=v.lexart into cursor temp2

5 determinants of acfpair=RV/Js within dfunc=J: class,hclass,hdfunc,artp,l.pronadj
sele a.artp as artpa,l.pronadj,b.* from gnt a,gnt b,lexeme l where a.dfunc>'' '' and a.gntnum=b.hdptr and b.dfunc=''J'' and b.lemma=l.lemma into cursor temp1
*14990
sele b.class+a.class$''Jf,Jn,of,pf,pn'' OR b.class+a.class+a.dfunc=''opB'' ;
	OR b.class+a.class+b.artp=''pp '' or b.class+a.class+b.artp=''Jp '' AND NOT l.pronadj$''qn'' as rv,a.dfunc as dfunca,l.pronadj,;
	a.case as casa,a.case>'' '' and b.case>'' '' and a.case<>b.case as cased,b.* ;
	from gnt a,gnt b,lexeme l where a.dfunc>'' '' and a.gntnum=b.hdptr and b.dfunc=''J'' and b.lemma=l.lemma into cursor temp2
*14990
SELECT rv,acfpair,COUNT(*) FROM temp2 GROUP BY rv,acfpair
*Js=14287 (53 reports), RV=703 (23 reports)

*the reason that an acfpair selector/predictor/determining function (temp2.rv) can be constructed using the 5 determinants (class,hclass,hdfunc,artp,l.pronadj) is because each combo of these 5 determinants selects exactly one acfpair with dfunc=J.

SELECT class,hclass,artp,pronadj,dfunca FROM temp2 GROUP BY class,hclass,artp,pronadj,dfunca HAVING COUNT(distinct acfpair)>1
*0

dfunc=J acfpair Decision Tree to differentiate between acfpair=RV and Js
so the RF selector formula is
1.	class+hclass=Jf,Jn,of,pf,pn
2.   or class+hclass+dfunc=opB
3.	or class+hclass+artp=pp-blank=anarthrous
4.	or class+hclass+artp=Jp-blank=anarthrous and not ajdective =numeric/quantitative (those are attributive, not predicate)

class+hclass$''Jf,Jn,of,pf,pn'' OR class+hclass+dfunc=''opB'' OR class+hclass+artp=''pp '' or class+hclass+artp=''Jp '' AND NOT pronadj$''qn''

Although the selector formula to differentiate acfpair=RV from Js is complex and unmemorizable,
	it is nevertheless remarkable that such a differentiator could be constructed at all.
In general acfpair=RV are unsuited in some way as Js.

*********
SELECT b.class,b.hclass,a.dfunc,b.artp,b.art,l.pronadj,COUNT(*) FROM gnt a,gnt b,lexeme l  WHERE b.lemma=l.lemma AND a.gntnum=b.hdptr AND b.acfpair=''RV'' AND a.dfunc>'' '' GROUP BY b.class,b.hclass,a.dfunc,b.artp,b.art,l.pronadj INTO CURSOR temprv
SELECT b.class,b.hclass,a.dfunc,b.artp,b.art,l.pronadj,COUNT(*) FROM gnt a,gnt b,lexeme l  WHERE b.lemma=l.lemma AND a.gntnum=b.hdptr AND b.acfpair=''Js'' AND a.dfunc>'' '' GROUP BY b.class,b.hclass,a.dfunc,b.artp,b.art,l.pronadj INTO CURSOR tempjs
SELECT *,''RV'' as acfpair FROM temprv UNION sele *,''Js'' as acfpair FROM tempjs INTO CURSOR temp14

BROWSE LAST FOR (class+hclass$''Jf,Jn,of,pf,pn'' OR class+hclass+dfunc=''opB'' OR class+hclass+artp=''pp '' or class+hclass+artp=''Jp '' AND NOT pronadj$''qn'') AND acfpair=''Js''
************
Although case was not used to differentiate acfpair=RV from Js, it could easily have helped simplify the differentiation.
SELECT b.case,b.hclass,a.case,COUNT(*),a.casexcep,MIN(b.report),MAX(b.report) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.hclass>'' '' AND b.acfpair=''RV'' GROUP BY b.hclass,b.case,a.case,a.casexcep

But no. case accord does not seem to be indicative of,correlated with acfpair.
SELECT cased,class,hclass,acfpair,COUNT(*) FROM temp2 GROUP BY cased,class,hclass,acfpair
', 10012, 22, N'AdjlP  ', N'adjectival phrase     ');

INSERT INTO [dfunc] ([DFUNC], [DFUNCNAM], [OSC], [FUNCSYSTEM], [ROWORD], [COMMENT], [CNT], [PCT], [DSTRUCODE], [DSTRUCNAME]) VALUES (N'B', N'adverbial    ', N'S', N'H', 4, N'There are 23 adverbial grel broken into 55 sets by the six types of adverbials (acfpair=BV,BV,Bs,Bj,Bb,Bc)
SELECT grel,acfpair,count(*) FROM gnt WHERE dfunc=''B'' GROUP BY acfpair,grel,acfpair into cursor bdistrib
*55
SELECT acfpair,count(*) FROM gnt WHERE dfunc=''B'' GROUP BY acfpair
*6
SELECT grel,acfpair,count(*) FROM gnt WHERE dfunc=''B'' AND class=''p'' GROUP BY acfpair,grel,acfpair

11 of the 23 have more than one head component function/acfpair/fpair
SELECT grel,count(*) FROM gnt WHERE dfunc=''B'' GROUP BY grel HAVING count(distinct acfpair)>1




ALSEV	DE,KAI,TE (class=C)
APPB	EK/EN (class=P)

EVER   AN/EAN
SELECT dfunc,acfpair,grel,report,count(*),MIN(lemma),MIN(gntnum),MAX(gntnum) FROM gnt WHERE LEFT(lemma,4)$''AN  ,EAN  '' GROUP BY dfunc,acfpair,grel,report into cursor anean


MEN	MEN/MENTOI

*******grel decision tree
SELECT grel,count(*),count(distinct lemma),MIN(lemma),MAX(lemma),MIN(lxclass),MAX(lxclass) FROM gnt WHERE dfunc=''B'' GROUP BY grel into cursor bgrel

SELECT grel,case,count(*),MIN(gntnum) FROM gnt WHERE dfunc=''B'' AND class=''p'' AND NOT report$''FILLP,CIROG'' GROUP BY grel,case
I. adverbial participle is GNABS if case=G 
	and CIR if case=NDA.
	Exceptions are: 
	a. report=FILLP has grel=BSUBS
	b. report=CIROG has case=G and grel=CIR.
	No other adverbial grel/report has class=p.
II. adverbial infinitive has grel=NB
SELECT grel,count(*),count(distinct lemma),MIN(lemma),MAX(lemma),MIN(lxclass),MAX(lxclass) FROM gnt WHERE dfunc=''B'' AND class=''n'' GROUP BY grel into cursor n1
SELECT DISTINCT class FROM gnt WHERE grel=''NB ''

III. KAI,DE,TE always grel=ALSEV.	ALSEV has no other lemma.
SELECT grel,count(*),count(distinct lemma),MIN(lemma),MAX(lemma),MIN(lxclass),MAX(lxclass),MIN(report) FROM gnt WHERE dfunc=''B'' AND LEFT(lemma,4)$''KAI ,DE  TE'' GROUP BY grel into cursor alsev

IV lexeme.wstyp=W have grel=WSC,WST if dfunc=B; SCONJ if dfunc=C.
WSC takes WC WS complement but WST does not.
SELECT dfunc,grel,count(*) FROM gnt WHERE lemma in (sele lemma FROM lexeme WHERE wstyp=''W'') GROUP BY dfunc,grel
SELECT DISTINCT lemma FROM gnt WHERE grel=''WS''

V. negmo=MO then grel=NEG/NECB
SELECT grel,count(*),count(distinct lemma),MIN(lemma),MAX(lemma),MIN(lxclass),MAX(lxclass) FROM gnt WHERE dfunc=''B'' AND negmo$''MO'' GROUP BY grel into CURSOR negmo
BROWSE last
SELECT DISTINCT negmo FROM gnt WHERE grel$''NEG  NECB ''

VI EI/EAN/MONOS with negative sibling grel=BCC
SELECT dfunc,grel,lemma,count(*),MIN(gntnum),MAX(gntnum) FROM gnt WHERE hdptr>0 AND LEFT(lemma,5)$''EI   ,EAN  ,MONOS'' AND hdptr in (sele hdptr FROM gnt WHERE grel$''NECB NEG '')  GROUP BY dfunc,grel,lemma

V class=NOoA then grel=BSUBS
SELECT grel,count(*),count(distinct lemma),MIN(lemma),MAX(lemma),MIN(lxclass),MAX(lxclass) FROM gnt WHERE dfunc=''B'' AND (class$''NOAo'' OR class=''J'' AND NOT grel$''NEG  ,BCC  '') AND hfunc=''V'' GROUP BY grel into cursor bsubs

SELECT grel,count(*),count(distinct lemma),MIN(lemma),MAX(lemma),MIN(lxclass),MAX(lxclass) FROM gnt WHERE dfunc=''B'' AND class$''NOAo'' AND hfunc=''V'' GROUP BY grel into cursor f1
', 8457, 19, N'AdvlP  ', N'adverbial phrase      ');

INSERT INTO [dfunc] ([DFUNC], [DFUNCNAM], [OSC], [FUNCSYSTEM], [ROWORD], [COMMENT], [CNT], [PCT], [DSTRUCODE], [DSTRUCNAME]) VALUES (N'C', N'conjunctive  ', N'C', N'W', 5, N' a', 5665, 12, N'ConjvP ', N'conjunctive phrase    ');

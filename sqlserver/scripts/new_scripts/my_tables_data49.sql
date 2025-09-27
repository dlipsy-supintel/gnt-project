INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 200, 1, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1422, 2, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1423, 3, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1424, 4, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1425, 5, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1426, 6, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1427, 7, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1428, 8, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1429, 9, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1430, 10, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1433, 11, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1434, 12, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1436, 13, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1437, 14, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1438, 15, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1439, 16, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1440, 17, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1441, 18, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1442, 19, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1443, 20, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1444, 21, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1446, 22, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1477, 23, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1478, 24, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (5, 1479, 25, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (10, 2036, 26, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (13, 339, 27, N'The trailing articular participle/ajective dependent defaults to second position attributive instead of appositive
	unless one of 5 special exceptions occurs as indicated by gnt.attrsjust.
This error indicates that the trailing articular participle/adjective dependent is coded as grel=APP
	without having one of the five justifying conditions.
Note that this constraint does not prove which partner should be the head.
It merely detects an error if the app relation is coded without justification.


*former SQLnum=339 prior to 28Nov18 was too gangly and gerpy to understand

sele a.bkchapvers,a.word,a.class,b.word,b.class,b.hclass,b.report,b.gntnum from gnt a,gnt b where a.gntnum=b.hdptr AND b.report=''APP'' AND b.upper<>''U'' and b.class$''Jp'' AND b.art=''A'' AND a.numb+a.gend+a.case=b.numb+b.gend+b.case AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND class$''fN'') AND NOT b.gntnum in (sele hdptr FROM gnt WHERE report=''GEN'' OR report=''POPRO'' OR fpair=''Js'') AND b.attrsjust<>''V'' into cursor (into1)

Normally a trailing articular adjective or participle that agrees with its head in case-gender-number 
	is considered adjectival with report report=J2/J2P, instead of substantive with report=APP.
(But if both are participial it has report=APPPP).
The GNTGC preference for the adjectival class for such adnominal modifiers over substantival (appositives) is based on 
	the operational observation that the Greek NT does not generally allow
	any adnominals to modify 2nd position adjectives or participles (other than the second position article of course),
	whereas in general, as a head, substantivized adjectives or participles often have adnominal modifiers (fpair=Ss/Js).



There are four approved exceptions, where substantival APP must be used for adnominal class=J/p instead of adjectival J2.
1.	if the adnominal is a conjunct coordinated with a noun (which must be substantive and therefore APP)
	(in a similar way, it may be coordinated with a finite verb, O JN KAI O WN).
2.	if the adnominal has its own adnominal modifier (fpair=Ss/Js) which makes it adnominal)
3.	if the trailing adjective is proper
4.	if the head is an uppercase person in refnam.dbf and the appositive is class=J (typically some kind of race or person)

This sql does not need an excode override because the word will either be APP or J2.


sele a.bkchapvers,a.word,a.class,b.word,b.class,b.dnclass,b.report,b.gntnum from gnt a,gnt b where ;
	a.gntnum=b.hdptr AND b.report=''APP'' AND b.orig<>''U'' and b.class$''Jp'' AND b.art=''A'' ; 	&& lower case appositive of classJ/p, articular
	AND a.numb+a.gend+a.case=b.numb+b.gend+b.case; 									&& fully concordant
	AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND class$''fN'') ;		&& not coordinated with substantive or infinitive.
	AND NOT b.gntnum in (sele hdptr FROM gnt WHERE report=''GEN'' OR report=''POPRO'' OR fpair=''Js''); && having no regular modifier
	AND NOT b.class=''J'' AND str(a.osrcptr,6)+a.lemma in (SELECT str(refid,6)+lemma from refnam where upper=''U'' AND UPPER(ppt)=''H'');
	into cursor temp1


**24Aug an exception is an upper case personal name that may take an adjective as an APP
SELECT a.word,b.* from gnt a,gnt b,refnam r WHERE a.gntnum=b.hdptr AND b.class=''J'' AND b.report=''APP'' AND a.osrcptr=r.refid AND a.lemma=r.lemma AND r.upper=''U'' AND UPPER(r.ppt)=''H''


**27May13 prior sql before the ppt was removed
sele a.bkchapvers,a.word,a.class,b.word,b.class,b.hclass,b.report,b.gntnum from gnt a,gnt b where a.gntnum=b.hdptr AND b.report=''APP'' AND b.orig<>''U'' and b.class$''Jp'' AND b.art=''A'' AND a.numb+a.gend+a.case=b.numb+b.gend+b.case AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND class$''fN'') AND NOT b.gntnum in (sele hdptr FROM gnt WHERE report=''GEN'' OR report=''POPRO'' OR fpair=''Js'') AND NOT b.class=''J'' AND str(a.osrcptr,6)+a.lemma in (SELECT str(refid,6)+lemma from refnam where upper=''U'' AND UPPER(ppt)=''H'') into cursor temp1

sele a.bkchapvers,a.word,a.class,b.word,b.class,b.hclass,b.report,b.gntnum from gnt a,gnt b where a.gntnum=b.hdptr AND b.report=''APP'' AND b.orig<>''U'' and b.class$''Jp'' AND b.art=''A'' AND a.numb+a.gend+a.case=b.numb+b.gend+b.case AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND class$''fN'') AND NOT b.gntnum in (sele hdptr FROM gnt WHERE report=''GEN'' OR report=''POPRO'' OR fpair=''Js'') AND b.attrsjust<>''V''', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (13, 398, 28, N'Licensing test for scope of gnt.attrsjust=report.attrsjust1 (sqlnum=1389,1399)
This error indicates that the report meets the scope requirement for requiring attrsjust
	r.rcase$''=*'' AND (b.acfpair=''Js'' AND b.grel<>''A '' AND b.report<>''JGEN'' OR b.grel=''APP'')
	but either the gnt.attrsjust (autopopulated by syntxsql1.prg) is empty (because the condition is unexpected)
	or the gnt.attrsjust plus the corresponding r.attrsjust1 do not match one of the required combinations in master attrsjust.dbf.
Generally, this constraint both assures that for the scope rows in gnt.dbf gnt.attrsjust matches a licencing value in report-attrsjust.dbf
	and that report has all the right attrsjust1 that match attrsjust.attrsjust1.

Attributives and appositives have equal case for head and dependent.
Attributives are checked to see that the right partner is head. This is obvious for appositives. It is the first partner.
But appositives are included with attributives because It is essential to know whether the trailing modifier is an attributive or an appositive, if it is not a substantive.

*former sqlnum=398 before 30Jan16 when report.attrsjust1>'' '' was put on a simple scope 
	r.rcase$''=*'' AND (b.acfpair=''Js'' AND b.grel<>''A '' AND b.report<>''JGEN'' OR b.grel=''APP'')
sele b.* from gnt a,gnt b,lexeme l where a.lemma=l.lemma and a.lexart=l.lexart and a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class<>''A'' AND b.hfunc=''s'' AND l.pronadj$''nq'' AND NOT b.class$''PMf'' AND NOT b.report$''JPPO1,JPPO2,J2P  ,J2   ,J2PE ,J2PN ,J3P  '' AND NOT b.lemma=''TIS'' and b.attrsjust<>''M'' into cursor temp1

28Nov12 I suspect this sql of being fried
In the attributive-appositive scale, normally the quantifier (prontyp=qn) goes on the bottom  as most attributive (only TIS is lower). However
	rclause overrides in the race to the bottom(class=f most attributive)
	JPPOS,J2P override the attributive-substantival scale because they are determined by the position of the article(s)
	(they are able to shove the quantifier up to the substantival position).
just=''M'' is an exception to the attributive-appositive scale where the more descriptive participial candidate DIAMONIZOMENOI in MT 8:28 should head the syntagma and the more incidental adjective candidate CALEPOI should become attributive.

sele b.* from gnt a, gnt b where a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.hfunc=''S'' AND a.pronadj$''nq'' 
	AND NOT b.class$''PMf'' 
	AND NOT b.report$''JPPOS,J2P  '' 
	AND NOT b.lemma=''TIS'' into cursor temp1
	
*previous sql prior to 22Apr13 when just was changed to attrsjust and gnt.justtyp was eliminated.
sele b.* from gnt a,gnt b,lexeme l where a.lemma=l.lemma and a.lexart=l.lexart and a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class<>''A'' AND b.hfunc=''s'' AND l.pronadj$''nq'' AND NOT b.class$''PMf'' AND NOT b.report$''JPPO1,JPPO2,J2P  ,J2   ,J2PE ,J2PN ,J3P  '' AND NOT b.lemma=''TIS'' and not (b.justtyp=2 and b.just=''M'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (17, 511, 29, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 98, 30, N'This error indicates that a gnt word is not articular (a.art=A/2/a) but is required to be articular by report.artic=Y.


**Nov09 apparently there used to be exceptions, but now I find none, so I removed the exception: old sql
sele * from gnt where NOT art$''A2a'' AND NOT ''A''$excode AND report in (sele report FROM report WHERE artic=''Y'') into cursor temp1

Old sql before gnt.art
sele * from rpt3 where artic=''Y'' AND NOT gntnum in (sele hdptr2 FROM rpt4 WHERE class=''A'') and not ''A''$excode into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1056, 31, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1057, 32, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1058, 33, N'sqlnum=1058,1897,1899 seem to be the same constraint, redundant
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1059, 34, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1062, 35, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1063, 36, N'It is a policy that acfpair=Js reports  need sarticp=Y/N and report.aphmtyppos is restricted to acfpair=js,Zs,Bs

Asmtyppos is posted on 77 reports
	they are all exclusively with articular or anarthrous heads except 18 of the 77
	which have the odd aphmtyppos=s/R/b/B and are mixed sarticp=blank.
	
sele aphmtyppos,* from report where aphmtyppos>'' '' AND empty(sarticp) into cursor temp1

This error indicates that some report with aphmtyppos>'' '' other than the mixed 4 above has sarticp=blank', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1483, 37, N'Which reports should have what aphmtyppos or blank?
SELECT sartic,aphmtyppos,count(*) FROM report GROUP BY sartic,aphmtyppos
This error means one of three things:
1. report with sartic=Y has lacks aphmtyppos (error. all 12 aphmtyppos should be represented, even sarticp=N)
2. report with sartic=N has aphmtyppos>'' '' (error. report with sartic=N may not have any aphmtyppos)
3. report with sartic=blank (either) has aphmtyppos>'' '' (error. only allowed for aphmtyppos=B or s in outer positions 1 and 9)

5Mar19 this sqlnum=1483 is apparently redundant with sqlnum=1063
6Feb14 original sqlnum=1067 was broken into three: 1067, 1483,1484

Note the pecularity that really aphmtyppos only applies to report.sarticp=Y for gnt.artp=A
	(a subset of sartic=Y where the article is proximal or distal for gnt.artp=A/2/a) where the article is priximal.
However the aphmtyppos is entered for all articular heads, whether actual (proximal) or elliptical (distal).
Note that there are actually 7 slightly different definitions of articular depending on the combinations of gnt.art+gnt.artp.
SELECT art,artp,count(*) FROM gnt WHERE periodcmpl=1 AND class>'' '' AND NOT EMPTY(art+artp) GROUP BY art,artp
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1484, 38, N'Which reports should have what aphmtyppos or blank?
SELECT sartic,aphmtyppos,count(*) FROM report GROUP BY sartic,aphmtyppos
This error means one of three things:
1. report with sartic=Y has lacks aphmtyppos (error. all 12 aphmtyppos should be represented, even sarticp=N)
2. report with sartic=N has aphmtyppos>'' '' (error. report with sartic=N may not have any aphmtyppos)
3. report with sartic=blank (either) has aphmtyppos>'' '' (error. only allowed for aphmtyppos=B or s in outer positions 1 and 9)

6Feb14 original sqlnum=1067 was broken into three: 1067, 1483,1484

Note the pecularity that really aphmtyppos only applies to report.sarticp=Y for gnt.artp=A
	(a subset of sartic=Y where the article is proximal or distal for gnt.artp=A/2/a) where the article is priximal.
However the aphmtyppos is entered for all articular heads, whether actual (proximal) or elliptical (distal).
Note that there are actually 7 slightly different definitions of articular depending on the combinations of gnt.art+gnt.artp.
SELECT art,artp,count(*) FROM gnt WHERE periodcmpl=1 AND class>'' '' AND NOT EMPTY(art+artp) GROUP BY art,artp
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1897, 39, N'This error indicates the report.reqhart requires a proximally articular head (a.artp=A) but an anarthrous head occurs.
10Jan18
report.reqhart is a licensing factor of the report.
sqlnum=1058,1897,1899 seem to be the same constraint, redundant

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1899, 40, N'sqlnum=1058,1897,1899 seem to be the same constraint, redundant
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1902, 41, N'17Jan18
This error on report.artic indicates that it is ambiguous (=blank) but grel.reqartic requires all report.artic to be unambiguous for this grel.
The fix is probably to add a value Y/N to this (new?) report.
Note that grel.reqartic does not require all artic in the grel to have the same value, just to be unambiguous.
grel.reqartic is a ligical binary operator, but report.artic is a trinary operator.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1903, 42, N'17Jan18
This error on report.articp indicates that it is ambiguous (=blank) but grel.reqarticp requires all report.articp to be unambiguous for this grel.
The fix is probably to add a value Y/N to this (new?) report.
Note that grel.reqarticp does not require all articp in the grel to have the same value, just to be unambiguous.
grel.reqarticp is a ligical binary operator, but report.articp is a trinary operator.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1904, 43, N'17Jan18
This error on report.sartic indicates that it is ambiguous (=blank) but grel.reqsartic requires all report.sartic to be unambiguous for this grel.
The fix is probably to add a value Y/N to this (new?) report.
Note that grel.reqsartic does not require all sartic in the grel to have the same value, just to be unambiguous.
grel.reqsartic is a ligical binary operator, but report.sartic is a trinary operator.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (18, 1905, 44, N'17Jan18
This error on report.sarticp indicates that it is ambiguous (=blank) but grel.reqsarticp requires all report.sarticp to be unambiguous for this grel.
The fix is probably to add a value Y/N to this (new?) report.
Note that grel.reqsarticp does not require all sarticp in the grel to have the same value, just to be unambiguous.
grel.reqsarticp is a ligical binary operator, but report.sarticp is a trinary operator.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (21, 1522, 45, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (21, 1845, 46, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (23, 508, 47, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (23, 1077, 48, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (24, 752, 49, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 186, 50, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 1330, 51, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 1332, 52, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 1336, 53, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 1337, 54, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 1870, 55, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 1882, 56, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 2007, 57, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (29, 2008, 58, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (34, 456, 59, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (34, 1595, 60, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (34, 1596, 61, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (35, 802, 62, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (35, 1086, 63, N'sqlnum=1085/1086 complement eachother.
imperative present or aorist positive (mclauftyp=m) is made with mood=M
imperative aorist negative is made with mood=S
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (35, 1597, 64, N'This error indicates that the main clause type has mistakenly been coded as imperative on an indicative that is not second person future.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (35, 1598, 65, N'This error indicates that the mood is imperative and the main clause type is coded but it is not imperative and not the interjection AGE.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (35, 1608, 66, N'This error indicates that a second person imperative has a vocative but they have different original sources, contrary to referencing policy.
Frequently the vocative and its source are made by srcptr to reference impersonal addressee srcptr=6, "you faithful".', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (35, 1626, 67, N'This error indicates that an imperative main clause type has been mixed in the same coordinate construction with an interrogative or exclamatory clause type contrary to absolute coding policy.

GNTGC policy with respect to mixing main clause or fragment type in the same coordinate construction

The following type of mixing never allowed
1. imperative with interrogative or exclamatory (mx, mq). But md, mr are permitted occasionally.
2. two different types of interrogative (simple interrogative, rhetorical, exclamatory) (qr, qx, rx)
The following type of mixing is irregular (exceptional) and noted in exapprovedex.
3. declarative seldom mixes with interrogative types (dx,dr,dq) 

', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 231, 68, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 456, 69, N'
Policy concerning mixing main clause types in the same coordinate construction:
1. imperrative main clauses may be mixed with other types



Former sql prior to 30Oct15 when the policy was refined.
This error indicates that either two types of interrogative main clauses are mixed (mfclauftyp=q,x,r) 


Former sql prior to 30Oct15
sele * from gnt where kaigrp>0 AND class$''fnp'' and mclauftyp<>''q'' AND kaigrp in (SELECT kaigrp from gnt WHERE mclauftyp=''q'' AND kaigrp>0) into cursor temp1
former into lable prior to 30pOct15
mclauftyp_q_maynot_be_coordinated_with_non_q      

Normally, interrogative and non-interrogative clauses may not be coordinated.
However, a rhetorical interrogative (mclauftyp=r) clause may be coordinated with a non-interrogative clause.

If the non-rhetorical and other type independent clauses or main clauses appear to need to be coordinated,
	consider making the conjunction MCONJ and not coording them with the kaigrp system.
MCONJ are also coordinating but at a level beyond sysntax, which is the i.s..
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 483, 70, N'This error means that the word is marked interrogative (gnt.interrog=I) but does not fall in an interrogative clause 
	(i.e. is not a subordinate of a finite verb with QCLAU or MCLAU with mclauftyp=qrx).
report=QCONJ like lemma=POU, PWS, POTE are interrogative (gnt.interrog=I)

interrogative constraints are sqlnum=483,801,1121,1351. 483 and 1121 are converse and 1351 is lexical licensing for interrogative words.



Interrogative pronoun TIS is interrogative (interrog=I)
Otherwise interrogative words like MJ, OU, ARA should cause the sen to be interrogative (mclauftyp=q)
It may alternatively cause the mclauftyp to be x (exclamatory) or r (rhetorical).
It should be noted that this constraint partly depends on identification of interrog=I by lemma (POTE POU PWS TIS),
	and partly by gramcord where class=T and gmorphtag=G
So the second type of interrogatives is a lemma occurrance (row) attribute, not a lemma property.	

sele distinct lemma FROM gnt WHERE interrog=''I'' into cursor temp1
SELECT lemma,interrog,count(*) FROM gnt WHERE lemma in (sele lemma FROM temp1) GROUP BY lemma,interrog

former sql prior to 3May12 (It was improved from being somewhere in the independent structure to being more precicely some direct superior in the chain of command.)
sele bk,sen,lemma,gntnum,bkchapvers,report,phras2 from gnt where periodcmpl=1 AND interrog=''I'' AND report<>''QCONJ'' AND phras2<>''QP'' AND NOT is*100 in (sele is*100 FROM gnt WHERE mclauftyp$''qxr'') into cursor temp1

former sql prior to 18Aug12 when RP was removed from phras2
sele is,lemma,gntnum,bkchapvers,report,phras2 from gnt where interrog=''I'' AND periodcmpl=1  AND phras2<>''QP'' AND report<>''QCONJ'' AND NOT gntnum in (sele h.subgntnum FROM gnt a,hierpair h WHERE a.gntnum=h.gntnum AND a.mclauftyp$''qxr'') into cursor temp1

former sql prior to 14Mar13 when it was broken up into sqlnum=483 and 1351, because it was too complex, hard to follow and inadequate for licensing.
(in this date I also made lexeme.interrogat=I for POQEN and interrogative TIS
sele is,lemma,gntnum,bkchapvers,report,phras2 from gnt where interrog=''I'' AND periodcmpl=1  AND not (rptr>0 and class=''o'' and left(lemma,1)$''PT'') AND report<>''QCONJ'' AND NOT gntnum in (sele h.subgntnum FROM gnt a,hierpair h WHERE a.gntnum=h.gntnum AND a.mclauftyp$''qxr'') into cursor temp1

sele is,lemma,gntnum,bkchapvers,report,phras2 from gnt where interrog=''I'' AND periodcmpl=1  AND not (rptr>0 and class=''o'' and left(lemma,1)$''PT'') into cursor temp1

Theoretically the interrogative could be checked with the matrix clause pointer
sele mcptr,is,lemma,gntnum,bkchapvers,report,phras2 from gnt where interrog=''I'' AND periodcmpl=1  AND NOT mcptr in (sele gntnum from gnt where  mclauftyp$''qxr'' or claustyp=''Q'')
But in fragments there is no matrix pointer, and in one case it is the matrix clause of the matrix clause that is exclamatory.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 498, 71, N'based on this coordination between report=QCLAU and phras2=QP for TIS, I changed TIS in JN 5:19 from indefinite to interrogative, contra NU and Gramcord.


former sql prior to 18Aug12 when RP was removed from phras2
sele a.claustyp,b.* from gnt a,gnt b where a.rptr=b.gntnum AND a.claustyp=''QCLAU'' AND b.phras2=''QP'' AND b.lemma=''TIS               2B   '' into cursor temp1

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 801, 72, N'interrogative constraints are sqlnum=483,801,1121,1351. 483 and 1121 are converse and 1351 is lexical licensing for interrogative words.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1121, 73, N'This error means the QCLAU or mflcautyp=qxr lack a subordinate with interrog=I.
Look for gnt.interrog or ";" in:
	hierpair (1 or many ranks down)
	next word punctuation
	distil corresp (one ranks down)
	MJ GENOITO
	IFRAG (no trace)
sqlnum=1121 is the converse of sqlnum=483
interrogative constraints are sqlnum=483,801,1121,1351. 483 and 1121 are converse and 1351 is lexical licensing for interrogative words.


sele is,lemma,gntnum,bkchapvers,report,phras2,claustyp,mclauftyp from gnt where periodcmpl=1 and word<>''GENOITO'' and phras2<>''IFRAG'' and (mclauftyp$''qxr'' or claustyp=''Q'') and not gntnum in (sele h.gntnum FROM gnt b,hierpair h WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') and not senp in (sele senp from gnt where word='';'')  and not gntnum in (sele c.gntnum from gnt d,corresp c where d.gntnum=c.subgntnum and d.interrog=''I'')




14Mar13 this old sql was retired
sele * from gnt where mclauftyp$''qrx'' AND periodcmpl=1  AND NOT ''FRAG''$phras2 AND word<>''GENOITO '' and word<>''AGE '' and interrog<>''Q'' AND NOT gntnum in (sele h.gntnum FROM gnt b,hierpair h WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') AND NOT gntnum in (sele h.gntnum FROM gnt b,corresp h WHERE b.gntnum=h.subgntnum AND b.interrog$''Ii'') AND NOT is in (sele is FROM gnt WHERE word='';'' AND interrog=''q'') into cursor temp1

This constraint is a work in progress 3Apr12', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1351, 74, N'This error means that the gnt.interrog is not lexically licensed by lexeme.interrogat=I/i
created 14Mar13 while tidying up the interrogative system. (see sqlnum=483)
interrogative constraints are sqlnum=483,801,1121,1351. 483 and 1121 are converse and 1351 is lexical licensing for interrogative words.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1421, 75, N'
*3Aug15 former SQL using hierpair, now replaced more precisely by mcptr
sele * from gnt where claustyp=''Q'' AND NOT gntnum in (sele h.gntnum FROM hierpair h,gnt b WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') AND NOT gntnum in (sele c.gntnum FROM corresp c,gnt d WHERE d.gntnum=c.subgntnum AND d.interrog=''I'') into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1468, 76, N'This error means that the occurrence is marked as an interrogative word (gnt.interrogat=''I'') but it is not licenced by
	lexeme.interrogat=I/i
	or report=QNEG.
	
gnt.interrog>'' '' is the determinants of  mclauftyp=q/r/x. (see sqlnum=483)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1470, 77, N'This error indicates that the manual interrog=q (coded on the clausal verb of independent clauses with mclauftyp=q but with no interrogative words)
	has mistakenly been coded on an independent clause that already contains an interrogative word (gnt.interrog=I)
	and hense the q needs to be weeded because q is only used when the question mark occurs with no interrogative word to license it,
	i.e. the licensing is only the NU punctuation itself.
The fix is to remove the q from interrog on the clause because the clause already has a  an interrogative word with interrog=I.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1595, 78, N'This error indicates that even though the verb is OU MJ subjunctive, it''s main clause type is not coded as declarative or interrogative.

alternate form
sele a.* from gnt a left outer join gnt b on a.gntnum=b.hdptr and b.negmo=''O'' left outer join gnt c on a.gntnum=c.hdptr and c.negmo=''M'' where not ISNULL(a.gntnum) and not ISNULL(c.gntnum) and  a.claustyp=''M'' AND a.mood=''S'' AND  not a.mclauftyp$''dq'' into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1599, 79, N'This error indicates that an indicative main clause has been coded mistakenly as exclamatory even though it lacks the interrogative pronoun or adverb or WS marker
see sql', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1600, 80, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1604, 81, N'3Jul15
This error indicates that a RCLAU or SCLAU containes an interrogative word contrary to the definition.
Only QCLAU or MCLAU with mclauftyp=m contain interrogative markers.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1625, 82, N'This error indicates that two or more types of interrogative main clause types were mixed, contrary to policy which strictly forbids such coding.
This sql was split off from sqlnum=456 30Oct15.
That sql now says that declarative main clauses seldom mix with interrogative types.
However, imperative main clause types may mix with other ', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1651, 83, N'This error indicates that one of the 6 interrogative adverbs (POU,POQEN,PWS,INATI,POSAKIS,POTE) with QB has report other than QB or QCONJ.
The only exception is EWS POTE (until when?)
11Dec15

The six interrogative adverbs occur in a wider context of interrogative adverbials:
SELECT b.grel,b.report,b.interrog,b.semfunc,a.claustyp,b.class,a.lxclass,l.conjtyp,count(*),count(distinct b.class+b.lemma),MIN(b.class+b.lemma),MAX(b.class+b.lemma),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND b.lexart=l.lexart AND a.gntnum=b.hdptr and b.dfunc=''B'' AND b.interrog=''I'' GROUP BY b.grel,b.report,b.interrog,b.semfunc,a.claustyp,b.class,a.lxclass,l.conjtyp

In a wider sense OUPW, OUDEPOTE, WS are also interrogative adverbs, but they occur in the (large) negative or comparative spheres.
SELECT lexeme
BROWSE LAST FOR interrogat>'' '' AND lxclass=''B''
SELECT lemma,report,count(*) FROM gnt WHERE report>'' '' AND lemma in (sele lemma FROM lexeme WHERE  interrogat>'' '' AND lxclass=''B'') GROUP BY lemma,report
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1767, 84, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (36, 1844, 85, N'Every completed interrogative main clause (mclauftyp=q/r/x) needs a row in qmarkimarker.dbf.
If not run qmarkimarker.prg.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 165, 86, N'Sqlnum=165 redone 18Jun19 after creating mensigned.dbf

Syntax rule: relative or correlative pronouns (prontyp=R/C) are used in relative clauses unless they are demonstrativized by occurring early in the sentence in such a way that the matrix clause is independent. There are 1684 such pronouns in the GNT

This error indicates that some relative or correlative pronoun  not used as a relative pronoun in a completed sentence is also not in the set of demonstratized constructions (aox=R/O) in mensigned.dbf

The fix is to add a row to mensigned.dbf if the pronoun is not relative or make rptr>0 if it is.


SELECT a.* FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.periodcmpl=''P'' AND l.prontyp$''RC'' AND a.rptr>0
*573
SELECT a.* FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.periodcmpl=''P'' AND l.prontyp$''RC'' AND a.rptr=0 AND a.gntnum in ;
	(SELECT mensigned FROM mensigned WHERE aox$''OR'')
*45
*618

SELECT a.* FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.periodcmpl=''P'' AND l.prontyp$''RC''
*There are 1682 such pronouns in the GNT, and their function is binary: relative or demonstrative. (over a third of them are in the coded sample).

sele * from gnt where rp
****sqlnum=165 before 18Jun19 when phras2 was replaced by mensigned.
SELECT a.periodcmpl, a.rptr,a.* FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp=''R'' AND a.periodcmpl=''P''  AND  (a.rptr=0 AND NOT a.phras2$''CNTRO,CLASO ,DEM  '' OR a.rptr>0 AND NOT EMPTY(a.phras2)) into cursor (into1)

*******Documentation before 18Jun19 when the phras2 was replaced by mensigned.
into1=RP_has_rptr_or_phras2_claso_cntro_dem  

Every relative pronoun (lexeme.prontyp=R) requires one of 3  categories:
	1. it functions as a relative pronoun with lexical phrase marker=M and rptr>0
	2. phras2=CLASO,CNTRO converted to demonstrative by following DE.
	3. phras2=DEM, converted to demonstrative by early position in independent structure (stranded from subordination by editor''s period).
	
SELECT a.periodcmpl, a.rptr,a.* FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp=''R'' AND a.periodcmpl=''P'' ;
	AND  (a.rptr=0 AND NOT a.phras2$''CNTRO,CLASO ,DEM  '' OR a.rptr>0 AND NOT EMPTY(a.phras2))

SELECT a.phras2,COUNT(*),SUM(IIF(rptr>0,1,0)) as rptrcnt,a.marker,a.periodcmpl FROM gnt a,lexeme l ;
	WHERE l.lemma=a.lemma AND l.prontyp=''R'' GROUP BY a.phras2,a.marker,a.periodcmpl into cursor distribution_of_RPs

former sql prior to 27Mar19 
sele * from gnt where periodcmpl=''P'' and lemma in (sele lemma from lexeme where lextyp=''R'') and not phras2$''CLASO,CNTRO,DEM  '' and rptr=0 into cursor (into1)
former sql prior to 18Aug12 when RP was removed from phras2
sele * from gnt where periodcmpl=1 AND lemma=''OS '' and not phras2$''CLASO,CNTRO,DEM  '' and phras2<>''RP'' into cursor temp1

see apparent duplicate sqlnum=1779

However, by extension, when prontyp=C, we see the possibility of mixing the two types
	where relative pronouns in Jude 9 stay relative but also have the MEN/DE contrastant constructions.
SELECT a.phras2,COUNT(*),SUM(IIF(rptr>0,1,0)) as rptrcnt,a.marker,a.periodcmpl,MIN(a.gntnum),MAX(a.gntnum) ;
	FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp$''RC'' GROUP BY a.phras2,a.marker,a.periodcmpl
Therefore we see that CLASO/CNTRO do not ALWAYS convert the RP to demonstrative.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 175, 87, N'Every relative or interrogative clause needs a relative or interrogative pronoun.

former sql prior to 18Aug12 when RP was removed from phras2
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

*prior to 14Sep11 when senp was removed.
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1


*prior to 12Aug10 when bk was removed and period was absolutized.
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

sele * from gnt where phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

original before period was changed to senp
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

original before RCONJ was removed:
phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras=''QCLAU'') or report=''RCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.phras=''RCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.phras=''QCLAU'')
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 176, 88, N'
relative or interrogative relative clausetyp is either
1. RCLAU with rptr (or tackon coordinated clause)
2. RCLAU as coordinated tack-on relative clause (without its own RP)
2. QCLAU with rptr
3. QCLAU with QCONJ
all in the same sentence

**previous sqlnum=176 before 19Jun19 when phras2=RCOOR was rplaced by justreas=68 for coordinated tackon RCLAU.
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE rptr>0 and lemma=''O'' and class=''o'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE rptr>0 and LEFT(lemma,1)$''TP'' and class=''o'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor (into1)

sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in ;
	(sele gntnum*100000+period FROM gnt WHERE rptr>0 and lemma=''O'' and class=''o'') and phras2<>''RCOOR'' ;
	or claustyp=''QCLAU'' AND NOT rptr*100000+period in ;
	(sele gntnum*100000+period FROM gnt WHERE rptr>0 and LEFT(lemma,1)$''TP'' and class=''o'') ;
	and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor (into1)
	
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in ;
	(sele gntnum*100000+period FROM gnt WHERE rptr>0 and lemma=''O'' and class=''o'') ;
	AND NOT gntnum in (SELECT gntnum FROM justreas_xref WHERE justreas=68);
	or claustyp=''QCLAU'' AND NOT rptr*100000+period in ;
	(sele gntnum*100000+period FROM gnt WHERE rptr>0 and LEFT(lemma,1)$''TP'' and class=''o'') ;
	and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor (into1)

phras=RCLAU is defined thru rptr to phras2=RPx or thru hdptr to report=RCONJ

former sql prior to 18Aug12 when RP was removed from phras2
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE phras2=''RP'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor temp1
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE rptr=0 and class=''o'' and lemma=''O'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor temp1

*prior to 12Aug10 when bk was removed and period was absolutized
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''RP'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor temp1

sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+bk+period*100 in ;
	(sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''RP'')
	and not phras2=''RCOOR'' 
	
	or claustyp=''QCLAU'' AND NOT rptr*100000+bk+period*100 in ;
	(sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''QP'') ;
	and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'');
	
	into cursor temp1

**************
*original before removing RCONJ
phras=''RCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''RP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''RCONJ'') or phras=''QCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'')', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 177, 89, N'Substantive relative/interrogative clauses generally have one of the following conditions on the relative pronoun:
1. the relative pronoun is indefinite (the usual condition) (98)
2. the relative pronoun is adjectival (29)
3. the relative pronoun is the subject of a 1st or 2nd person verb (5)
4. the relative pronoun is self-explained by an epexegetical clause. (3)
5. the relative pronoun refers to a clause (oscclass=V) so the RP is does not match the clause subject (1)
The one "exception" (excode=z) is not actually an exception (AC10:39).
Syntactactally the RP is indefinite, but since Jesus is the subject of the NT, we know the identity by a non-syntactical means.

sqlnum=445 overlaps somewhat with the more limited 177

***1Oct08 parse the monster:
a=substantival RCLAU/QCLAU finite verb. 	b=substantival relative pronoun
sele a.verse,a.lemma,a.report,a.gntnum,a.fpair,b.lemma,b.report,b.gntnum from gnt a,gnt b where ;
	a.claustyp$''RCLAU,QCLAU'' and a.dfunc=''S'' and b.rptr=a.gntnum [a=R/QCLAU. b=the rel/q pronoun]
	and not b.dfunc$''J'' and b.osrcptr<>9 [ignore indefinite or adjectival RP''s] 1&2.
	and not ''z''$b.excode [excode=z is the override exception]
	and not (a.gntnum=b.hdptr and a.pers$''12'') [ignore 1st and 2nd person verbs ] 3.
	and not b.hdptr in (sele gntnum from gnt where (report=''EP'' or report=''TCLF'') [ignore epex] 4.
	and not b.srcclass=''V'' [ignore instances where the RP refers to a whole verbal claustyp source]5.

sele a.bkchapvers,a.lemma,a.report,a.gntnum,a.fpair,b.lemma,b.report,b.gntnum from gnt a,gnt b ;
	where a.claustyp$''RCLAU,QCLAU'' and a.dfunc=''S'' and b.rptr=a.gntnum ;
	and not b.dfunc$''J'' and not INLIST(b.osrcptr,6,9) and not (a.gntnum=b.hdptr and a.pers$''12'') ;
	and not b.hdptr in (sele gntnum from gnt where (report=''EP'' or report=''TCLF'')) ;
	and not b.srcclass=''V'' into cursor (into1)
	
**********
substantival relative clause is indefinite (its relative pronoun has no antecedent, antpt=9/6).
if a.report.dfunc=S/B for the row with a.phras=RCLAU/QCLAU
	then, using a.rptr=b.gntnum to trace to the relative pronouon,
	b.antpt=9 (the signal for indefinite antecedent) and b.gntnum=b.antptl
exceptions (a.report=EPXO,b.report=J)

****Note 28 Apr 08. something really bad happened to this SQL (when I modified antptl??)because the current SQL does not remotely resemble the description.
***I simply have no insight into what the current SQL is doing.
***I simply rewrote the sql 177 according to the original description above.
here is the bad current sql:
sele * from gnt where antptl<>gntnum and report<>''J'' AND gntnum in(sele b.rptr from report a,gnt b WHERE b.claustyp$''RCLAU,QCLAU'' AND NOT b.report$''EPXO ,TCLFT'' AND a.report=b.report AND a.dfunc=''S'') into cursor temp1

here is some attempt to discover what it was aiming at (unsuccessful)
sele * from gnt where antptl<>gntnum and report<>''J''  --- a. is non-attributive anaphor head
	AND gntnum in(sele b.rptr from report a,gnt b WHERE b.claustyp$''RCLAU,QCLAU'' AND NOT b.report$''EPXO ,TCLFT'''' AND a.report=b.report AND a.dfunc=''S'') into cursor temp1
.dfunc=''S'' and b.rptr=a.gntnum and b.report<>''J'' and not (b.antpt=9 and b.gntnum=b.antptl)


*******new sql
sele a.bkchapvers,a.lemma,a.report,a.gntnum,a.fpair,b.lemma,b.report,b.gntnum,b.antpt,b.antptl,b.fpair from gnt a,gnt b where a.claustyp$''RCLAU,QCLAU'' and a.dfunc=''S'' ;
	and b.rptr=a.gntnum and not b.dfunc$''J'' and not (b.antpt=9 and b.gntnum=b.antptl) and not ''z''$b.excode;
	into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 178, 90, N'Substantival and adverbial relative clauses are often indefinite (srcptr=6/9 of RP)
But attributive relative clauses (JR) are definite (having antecedent=head of the RC).
Occasionally, the adjectival relative clause will have an adjectival relative pronoun, which points instead to an internal noun.


This error indicates that the srcptr of the non-attributive relative pronoun does not equal the hdptr of the head verb of the attributive matrix relative clause (report=JR), as it should do.


a.antpt=b.hdptr for a.relative/interrogative pronoun where b.row=RCLAU (related via a.rptr=b.gntnum)
		(the antptr of the relative pronoun points to the antecedent word that the hdptr of the relative clause verb points to)



sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and b.report=c.report AND c.dfunc=''J'' and a.antpt<>b.hdptr;
	into cursor temp1
	
sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and b.report=c.report AND c.dfunc<>''J'' and a.antpt<>b.hdptr;
	into cursor temp1

sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and a.report=c.report AND c.dfunc=''J'' and a.antpt<>b.hdptr;
	into cursor temp1
sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and a.report=c.report AND c.dfunc=''J'' and a.antpt<>a.hdptr;
	into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 197, 91, N'former sql prior to 18Aug12 when RP was removed from phras2
sele b.* from gnt a,gnt b where LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''J''  AND b.srcptr=a.gntnum AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend into cursor temp1
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 198, 92, N'It is not  necessary for the relative pronoun to agree if the relative clause is indefinite (substantive),
	although it usually does anyway.
54263 is an example of a rel clau=GEN (substantive) which does not agree.
code excode=n on the relative pronoun if the number disagreement is original

former sql prior to 18Aug12 when RP was removed from phras2
sele b.* from gnt a,gnt b where LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''J'' AND b.srcptr<>b.gntnum AND b.srcptr>9 AND b.srcptr=a.gntnum AND a.numb>'' '' AND b.numb>'' '' AND a.numb<>b.numb and not (a.kaigrp>0 and b.numb=''P'')  and not a.class=''f'' into cursor temp1
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 231, 93, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 243, 94, N'The only three constructions that allow a proleptic modifier of the OP/OP2/OPI to precede the preposition (class=P/M, organizer of the PP) are:
1. a prepositional genitive (MOU/OU) of the OP [only 2 out of 765 and those two are unambiguous--no adjacent  previous substantive head candidate]
2. a nominative pendent (report=NPEND/APEND) of a prepositional OP
3. the modifier is a PP containing an RP, because RP are starters for the RCLAU.

Exception: it is possible for KAI=BOTH to precede the preposition as if referring to the coordinated OP because a second instance of the preposition is understood elliptically.


This rule could be refined: the proleptic genitive never occurs when ambiguous.
Consider OTO''s claim in MT 9:16 that AUTOU before APO modifies the OP.
The problem with this wild conjecture is that AUTOU is adjacent to PLJRWMA.
The chances of the pronomial genitive modifier of the OP occurring before the preposition are 0.3% (2 out of 765).
The chances of it occurring in an ambiguous position is nil (the 2 occurrances are absolutly not ambiguous).
There are thousands of occurrances of pronomial genitives and 95% of them are postpositive, and almost all adjacent.
It is abundantly clear that AUTOU attaches to the prior PLJRWMA.

former sql prior to 18Aug12 when RP was removed from phras2
sele a.word,a.gntnum,a.report,a.class,b.word,c.word,c.class from gnt a, gnt b, gnt c where b.gntnum=c.hdptr AND c.report=''OP'' AND a.hdptr=c.gntnum AND a.gntnum2<b.gntnum2 AND NOT (a.class$''Oo'' AND a.case=''G'' OR a.report$''NPEND,RPEND,NPNDO,'' AND c.class$''Oo'') and a.grel<>''BOTH'' AND not (a.class=''P'' and a.gntnum in (sele h.gntnum from hierpair h,gnt x where x.gntnum=h.subgntnum and x.phras2=''RP'')) into cursor temp1

***********
How many OP have pronomial genitive modifiers?
SELECT * from gnt WHERE report=''OP'' AND gntnum in (sele hdptr FROM gnt WHERE (report=''GEN'' OR report=''POPRO'') AND class=''O'')
*765.

Syntactical question: 


SELECT a.bkchapvers,a.word,b.word,b.gntnum,b.report from gnt a,gnt b;
	WHERE a.gntnum=b.hdptr AND a.class=''N'' AND b.class=''O'' AND b.case=''G'' AND (b.report=''POPRO'' OR b.report=''GEN'')
*2938 pronomial genitives of a noun head.
SELECT a.bkchapvers,a.word,b.word,b.gntnum,b.report,a.gntnum2,b.gntnum2 from gnt a,gnt b;
	WHERE a.gntnum=b.hdptr AND a.class=''N'' AND b.class=''O'' AND b.case=''G'' AND (b.report=''POPRO'' OR b.report=''GEN'') AND a.gntnum2<b.gntnum2
*2786  95% of pronomial genitives follow the head.

*only 11 of the preceder pronouns are separated from their noun head
SELECT a.bkchapvers,a.word,b.word,b.gntnum,b.report from gnt a,gnt b;
	WHERE a.gntnum=b.hdptr AND a.class=''N'' AND b.class=''O'' AND b.case=''G'' AND (b.report=''POPRO'' OR b.report=''GEN'') AND b.kaigrp=0 AND a.gntnum2<b.gntnum2-1


************ former before I eliminated APEND (Apr09)
sele a.word,a.gntnum,a.report,a.class,b.word,c.word,c.class from gnt a, gnt b, gnt c where b.gntnum=c.hdptr AND c.report=''OP'' AND a.hdptr=c.gntnum AND a.gntnum2<b.gntnum2 AND NOT (a.class=''O'' AND a.case=''G'' OR a.report$''NPEND,APEND'' AND c.class=''O'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 259, 95, N'definite rel_pronoun_not_rpj_has_srcptr_before_gntnum  

The antecedent of the definite RP should precede the relative pronoun(anaphor).
Note that this sql does not enforce that the srcptr>0.
Note that many RP are in indefinite RC and have no personal antecedent. Other RP are attributive and have no antecedent.
Note that the only proleptic RP (the exception) is JRIN, which is theoretical only, and confined to the alternate transformations (tgntnum>0)

(note that this order requirement is even more true of the immediate antecedent/source (srcptr) of the RP than of the original source (osrcptr)

former sql prior to 18Aug12 when RP was removed from phras2
sele v.report,b.* from gnt a,gnt b,gnt v where v.gntnum=b.rptr and a.gntnum=b.srcptr AND b.srcptr>9 AND b.phras2=''RP'' AND NOT b.phras2$''RPJ  ,RPY  '' AND a.gntnum2>b.gntnum2 and v.report<>''JRIN '' into cursor temp1

************old sql before antpt was eliminated for relative pronouns in favor of srcptr.
sele a.gntnum,a.word,a.report,a.phras2,a.antpts,b.word,b.report from gnt a,gnt b where a.phras2=''RP'' AND NOT a.phras2$''RPJ  ,RPY  '' AND a.antpts<>a.gntnum AND a.antpts=b.gntnum AND a.gntnum2<=b.gntnum2 into cursor temp1

sele a.gntnum,a.word,a.report,a.phras2,a.antpts,b.word,b.report from gnt a,gnt b where a.phras2=''RP'' AND NOT a.phras2$''RPJ  ,RPY  '' AND a.antpts<>a.gntnum AND a.antpts=b.gntnum AND a.gntnum2<=b.gntnum2 into cursor temp1

Eliminate the incorporation model (the antecedent follows the relative pronoun).
Each of the instances of phras2=RPJ could be coded as incorporation.
Incorporation is the usual explanation that I have seen in the grammars for the phenomenon.
I have systematically replaced the incorporation model with the relative adjective model: "on which day".
Under this model, the relative adjective always points forward ,(proleptically) to its head,
	but all other definite relative pronouns point anaphorically back to their antecedent.
(Note that indefinite, i.e. substantive relative clause do not have antecedents.antpt=1.)
This constraint (sqlnum=259) enforces the phras2=RP other than adjectival.
I have not considered it necessary to write a constraint for RPJ because I would never code an anaphoric relative adjective because the relative pronoun always comes as early as possible in the relative clause (except for the preposition) Note that there are two models for the initial preposition:
1. OUTER The whole relative clause is the object of the preposition because the preposition modifies something outside the relative clause.
2. INNER The preposition modifies something (usually the verb) in the relative clause.
Pre-starter ("proleptic") elements (before the relative pronoun) of the relative clause, other than the initial preposition, are rare.

Note on my model of relative clauses and antecedents.  In my model, the relative pronoun only plays one role: its internal role within the relative clause. For example it may relate to its preposition or to the relative clause verb as an object.  The relative pronoun does not relate directly to the antecedent. It points to its antecedent via its antpt. It relates remotely to its antecedent thru the relative clause verb. The relative pronoun may even be separated from its clausal verb by more than one rank.  The relative clause as a whole relates directly to the antecedent via its representative, the clausal organizer, the clausal verb.  Needless to say, the finite verb always relates to its head as the representative of its unit, not as an individual word, the way it usually relates to its own modifiers.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 333, 96, N'Normally the relative pronoun initiates the relative or interrogative clause except for prepositions and conjunctions.
An exception is the quote article TO (report=AC) that substantivizes the relative clause.
Proleptic words or phrases are exceptional (3 to date Oct 08).

Since this sql needs 5 tables, it is rather slow.

a. is antecedent, 
p. is proleptic word, 
r. is RP, 
v. is the rclaus/qclause head verb, 
h. is hierpair to discover p remote dependent of v.

sele p.bkchapvers,v.claustyp,p.gntnum,p.word,p.report,p.excode,r.gntnum,r.word ;
	from gnt r,gnt a, gnt v,gnt p,hierpair h;
	where a.gntnum=r.srcptr and left(r.phras2,2)$''RP,QP'' and ;
	not r.phras2$''RPJ  ,RPY  ,QPJ  QPY  '' and v.gntnum=r.rptr;
	and v.gntnum=h.gntnum and p.gntnum=h.subgntnum ;
	and not p.class$''MP'' and not p.dfunc=''C'' and not p.report=''AC '';
	and p.gntnum2<r.gntnum2 and not ''1''$r.excode

Excode=1 means that this instance has been reviewied and classed as a legitimate proleptic dependent of the RC.
WARNING WARNING:
Put the excode=1 on the relative pronoun, NOT on the proleptic elements.
Why is that?
The excode organizes the the exceptions by instance (one per), not by the word count in each exception.
While this is convenient for counting proleptic instances,
	it is inconvenient for directly identifying proleptic words.

former sql prior to 18Aug12 when RP was removed from phras2
sele p.bkchapvers,v.claustyp,p.gntnum,p.word,p.report,r.gntnum,r.word from gnt r,gnt a,gnt v,gnt p,hierpair h where a.gntnum=r.srcptr and left(r.phras2,2)$''RP,QP'' and not r.phras2$''RPJ  ,RPY  ,QPJ  QPY  '' and v.gntnum=r.rptr and v.gntnum=h.gntnum and p.gntnum=h.subgntnum and not p.class$''MP'' and not p.dfunc=''C'' and not p.report$''AC   ,JF   ,NECB ,BCC  ,'' and p.gntnum2<r.gntnum2 into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 344, 97, N'The relative pronoun is not usually burried in a subclause of a relative clause.
Excode=H means that this instance of a burried relative pronoun has been examined and is legitimate.
It is just a rule of thumb (a caution to double check).
At this point (Nov08 with 25% NT coded) there are 96 RC with subclauses and 2 of them have burried relative pronouns (excode=H).
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 360, 98, N'sqlnum=381 is a variant of sqlnum=231
It requires all adjectival relative clauses to have the antecedent (hdptr, from the perspective of the head verb, not the relative pronoun),
	to follow hdptr.
(231 focuses on the rel pronoun and its srcptr.)
381 could possibly be redundant if the rclau.hdptr=relpro.srcptr (not impersonal) for all adjectival RCLAU.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 435, 99, N'This sql shows that the attracted relative pronoun always changes to G/D in accordance with the REPORT rcase of the clausal verb (showing the function of the relative clause as a whole in its matrix)

26Oct11 see also gnt.attrac
sele a.gntnum,r.rcase,a.case,a.caseder,v.caseder as clausal_caseder,v.report from gnt v,gnt a,report r where left(a.phras2,2)$''RP/QP'' and a.report=r.report AND rcase$''NGADV'' AND a.case>'' '' AND rcase<>a.case AND a.phras2<>''FRAG'' and v.gntnum=a.rptr into cursor temp1

SELECT * from gnt a,exapproved b WHERE a.gntnum=b.gntnum AND INLIST(b.sqlnum,90,435) AND a.phras2=''RP'' INTO CURSOR attraction

former sql prior to 18Aug12 when RP was removed from phras2
sele a.gntnum,r.rcase,a.case,a.caseder,v.caseder as clausal_caseder,v.report from gnt v,gnt a,report r where left(a.phras2,2)$''RP/QP'' and a.report=r.report AND rcase$''NGADV'' AND a.case>'' '' AND rcase<>a.case AND a.phras2<>''FRAG'' and v.gntnum=a.rptr and v.caseder<>a.case into cursor temp1

***************the former sql that was made obsolete when excode was removed
sele a.caseder,b.* from gnt a, gnt b where a.unit$''RCLAU,QCLAU'' AND a.rptr=b.gntnum AND LEFT(b.phras2,2)$''RP,QP'' AND ''{''$b.excode AND a.caseder<>b.case into cursor temp1

*this sql is now "obsolete" 20Nov09. It apparently was never a real constraint in itself because attraction is not just a single phenomenon)
*The idea was to sort out which case accord problems were caused by attraction.
*But the problems are already identified elsewhere (in sql 90 and 434 and possibly others)

*Jan10 second thoughts. I think this sql should be revived to show the correspondence between the actual RP case and the caseder of the RC head verb. see sqlnum=90 for the proposed sql.
The flaw in making this sql obsolete is that, just because we can identify the attraction instances does not mean that we have constrained the attraction case.


*If the intent is to discover the instances of attraction, this is the sql to do it:
SELECT * from gnt WHERE (phras2=''RP'' OR phras2=''QP'') AND gntnum in (sele gntnum FROM exapproved where INLIST(sqlnum,90,434))
(note that exapproved lists other approved exceptions for those two sql''s that are not attraction.)
(there are 24 instances 20Nov09)

*
the rclau caseder is derived independently (see syntxsql1.prg and gnt.caseder in colnam.dbf)
(the case of the antecedent is passed to the caseder of adjectival RC head verb for definite RC,
(and the case of RC function in the matrix is passed to casedir for indefinite RC) [this is tricky if you do not get it]
(the natural idea of checking the case of the anticedent does not work for indefinite RC,
(and the attraction technique was also used for indefinite RC.)
The case of the attracted relative pronoun (phras2=RP) does not agree with its role in the RC
But it agrees with the report (relation/function) of the RC as a whole.

There are 2 other attractions that occur on noun heads of the adjectival RP. (nov09 what are they?)
All ''a''$excode must have the case and the caseder.
The system is comprehensive for all attraction.
The system operates for definite and indefinite RC (adjectival and substantival).

SELECT a.caseder,a.report,a.fpair,a.dfunc,b.* FROM gnt a,gnt b WHERE a.unit$''RCLAU,QCLAU'' AND a.rptr=b.gntnum AND left(b.phras2,2)$''RP,QP'' AND ''a''$b.excode AND a.caseder=b.case


******25Oct 2011** the sql constraint could be simplified to:
sele a.* from gnt a,gnt b where LEFT(b.phras2,2)$''RP,QP'' AND b.case+b.caseder$''GA,DA,GD'' and a.gntnum=b.rptr and a.caseder<>b.case into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 445, 100, N'Normally substantival RCLAU/QCLAU have indefinite RP/QP with srcptr=9
	and adjectival RCLAU/QCLAU have difinite RP/QP with srcptr>9.
However, the substantivized adjective PAS can be modified attributively by an RC with indefinite AN/EAN=EVER.
And sometimes the reader knows independently who the substantival RC refers to even though it should technically be indefinite. (excode=U)
report=EPXRF is exempt.

sqlnum=445 overlaps somewhat with the more limited 177

former sql prior to 18Aug12 when RP was removed from phras2
sele b.srcptr,a.dfunc,a.report,b.gntnum,b.report,b.srcptr from gnt v,gnt a,gnt b where a.gntnum=b.rptr AND LEFT(b.phras2,2)$''RP,QP'' AND (a.dfunc$''J'' AND b.srcptr=9 AND v.lemma<>''PAS '' OR a.dfunc=''S'' AND b.srcptr>9) AND v.gntnum=a.hdptr into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 627, 101, N'Relative pronouns (class=o and lexeme.lextyp=R) are used :
1. in relative clauses (rel5.subgntnum-gntnum relates the relative pronoun to its unit=RCLAU for rel2=4)
2. demonstrative (rel5.subgntnum-gntnum relates the demonstrative "relative" pronoun to its unit=MCLAU for rel2=2)
3. MEN/DE converts the relative to a demonstrative pronoun in partitive-contrastant construction cnstnum=113) mengrp
4. OS is once used as article converted to demonstrative pronoun is somegrp (cnstnum=112)
	(although this should perhaps just be made a special case of rel2=2).

10Mar10
phras2=MEN/MENG,CLASO,CNTRO and DEM and rptr systems where paralleled by
the integrated relations systems (rel2,cnstmast-cnstpmast, wstat ---rel5,cnstpart5,wstat5)
The original systems were considered more efficient for constraints (especially for the kaigrp!)
while the integrated systems are better for queries and comprehension.
So an added burdon occurred to maintain two parallel systems and keep them in sync.
This sql helps synchronize 4 of those subsystems for relative pronouns.
It is OK to eliminate the old systems if it can be done simply.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 628, 102, N'any rptr for class=f must be matched by a corresponding relation in rel5 with rel2=4,5.
However, there are additional relations in rel5 because that relation is many-to-many
	whereas rptr is merly many to one.

rptr-QP/RP is a parallel relative clause tracking system to rel2=4,5.
The older one is more efficient for constraint sql''s.
The newer one is part of the integrated relations for queries.
	
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 629, 103, N'any rptr for class=o must be matched by a corresponding relation in rel5 with rel2=4,5.
However, there are additional relations in rel5 because that relation is many-to-many
	whereas rptr is merly many to one.

rptr-QP/RP is a parallel relative clause tracking system to rel2=4,5.
The older one is more efficient for constraint sql''s.
The newer one is part of the integrated relations for queries.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 658, 104, N'former sql prior to 18Aug12 when RP was removed from phras2
sele v.report,v.dfunc,a.word,a.gntnum2,b.gntnum2,b.* from gnt a,gnt b,gnt v where a.periodcmpl=1 AND LEFT(b.phras2,2)$''RP,QP'' AND b.srcptr=a.gntnum AND a.gntnum2>b.gntnum2 AND b.rptr=v.gntnum AND v.dfunc=''J'' and v.report<>''JRIN '' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 661, 105, N'New policy 4Jul10: reduced to only a general rule. exceptionally substantival structure with adjectival RP can be gapped by verb:  RPJ-RCV-head.
For the test case, see RM 6:17

If this error is encountered,
	try to change the RC construction to FEXPN.
If that does not match due to case of the RC,
	try EXPON with the noun case matching the RP.

p=RelPronoun
h=head of the RP
v=RelClause verb

*Note that this constraint is redundant with report.report=JR (where ord=1 always, except JRIN)
because all (unit=RCLAU and fpair=JV) have report=JR**
SELECT report,count(*) FROM gnt WHERE unit=''RCLAU'' AND dfunc=''J'' GROUP BY report


former sql prior to 18Aug12 when RP was removed from phras2
sele p.* from gnt p,gnt v,gnt h where h.gntnum=p.hdptr AND p.phras2=''RPJ'' AND p.rptr=v.gntnum AND v.gntnum2<h.gntnum2 into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 731, 106, N'RPJ is the adjectival relative pronoun, e.g. ON TROPON or j JMERa.
*this is a more sophisticated variant of sqlnum=661,
	which might be obsolete now, but I am dithering.

******sql prior to 3Aug13 when reqtyp was eliminated.
****note that this is evidence that probably something in the report=JORP condition has become lax.
****but it might have something to do with the sgapjust autopopulate routine rewrite in syntxsql2.prg that I just did (review the RC type heads)
****because although the new sql works, it detects 2 errors that appear to violate the into-name on sqlnum=731
sele a.word,b.gntnum,c.* from gnt a,gnt b,gnt c,strucbloc s where a.gntnum=b.hdptr AND b.rptr>0 and b.class=''o'' and b.acfpair=''Js,RV'' and b.lemma=''O'' AND a.gntnum=s.gntnum AND s.subgntnum=c.gntnum AND s.regtyp=''g'' into cursor temp1
	
Note that this is distribution evidence that AN=EVER reporting structure (hierarchy) is wrong and needs to be corrected so that fpair<>BV
****prior to 11Jul10	
sele a.word,b.gntnum,c.* from gnt a,gnt b,gnt c,strucbloc s,lexeme l where a.gntnum=b.hdptr AND b.phras2=''RPJ'' AND a.gntnum=s.gntnum AND s.subgntnum=c.gntnum AND s.regtyp<>''u'' AND c.lemma=l.lemma AND l.postpos<>''P'' and c.report<>''EVER'' into cursor temp1	

former sql prior to 18Aug12 when RP was removed from phras2
sele a.word,b.gntnum,c.* from gnt a,gnt b,gnt c,strucbloc s where a.gntnum=b.hdptr AND b.phras2=''RPJ'' AND a.gntnum=s.gntnum AND s.subgntnum=c.gntnum AND s.regtyp=''g'' and c.report<>''EVER'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 732, 107, N'This is a trivial constraint.
former sql prior to 18Aug12 when RP was removed from phras2
sele e.sqlnum,a.* from gnt a,gnt b,exapproved e where a.gntnum=b.hdptr AND b.phras2=''RPJ'' AND e.gntnum=a.gntnum AND e.sqlnum=90 into cursor temp1

sele a.casexcep,a.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.rptr>0 and b.class=''o'' and b.acfpair=''Js,RV'' and b.lemma=''O''  and a.casexcep$''GDg'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 733, 108, N'Reverse attraction is a popular theory of relative clauses that claims that the case of the antecedent is altered to match the case of the relative pronoun, which is deternined by its function inside the RC. The theory of reverse attraction is superfluous and systemically inelegant. Occam''s rasor would remove it and GNTGC rejects it The alleged instances of reverse attraction are generally with accusative antecedents. For such accusatives, there are common alternate explanations for their case other than reverse attraction. The most common explanation of the "attracted" antecedent in accusative is the "accusative pendant" a simple form of the common accusative of general reference, meaning "concerning".
The hit that this sql would find if nominative were not excluded is RV 2:13, ANTIPAS, OS. The case is nominative, which is absolutely not an attraction case. It is highly doubtful that this is an instance of reverse attraction. It is set in Revelations among solecisms, and  ANTIPAS is normally considered one of the deliberate absolute solecisms.

former sql prior to 18Aug12 when RP was removed from phras2 and attraction was removed from sqlnum=90
sele a.word,b.* from gnt a,gnt b,exapproved e where b.phras2=''RP'' AND a.gntnum=b.srcptr AND a.gntnum=e.gntnum and sqlnum=90 AND a.case=b.case and a.case<>''N'' into cursor temp1

18Aug12 sqlnum=90 no longer represents attraction or case alteration. gcverst.casexcep now fills that function. All case exceptions are catalogued. There are no reverse attraction instances.
It is very hard to prove a negative. 

*here is an sql showing that there are no antecedents that match the RP case but yet have case exceptions themselves (i.e. that violate the report.rcase and become potential reverse attraction)
SELECT r.rcase,a.caseder,a.case,a.casexcep,o.case,o.casexcep,o.report,a.* from gnt a,gnt o,gnt c,report r WHERE o.rptr>0 AND o.gntnum=c.rptr AND c.report=''JR'';
	AND o.class=''o'' AND a.gntnum=c.hdptr AND a.case=o.case AND NOT o.casexcep$''DGg'' AND a.report=r.report AND a.caseder<>a.case and not a.casexcep$'' S''

SELECT r.rcase,a.caseder,a.case,a.casexcep,o.case,o.casexcep,o.report,a.* from gnt a,gnt o,gnt c,report r WHERE o.rptr>0 AND o.gntnum=c.rptr AND c.report=''JR'' AND o.class=''o'' AND a.gntnum=c.hdptr AND a.case=o.case AND NOT o.casexcep$''DGg'' AND a.report=r.report AND a.caseder<>a.case and not a.casexcep$'' S''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1029, 109, N'This error indicates that attrac is not coded properly (=G/D/g)

The accusative of the relative (or interrogative relative) pronoun function may be attracted into the genitive or dative,
or rarely the dative may be attracted into the genitive.
(See colnam.comment for gnt.attric)

former sql prior to 18Aug12 when RP was removed from phras2
sele case,caseder,casexcep,* from gnt where LEFT(phras2,2)$''RP,QP'' AND case>'' '' AND caseder>'' '' AND caseder<>case AND not case+caseder+casexcep$''GAG,DAD,GDg'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1030, 110, N'former sql prior to 18Aug12 when RP was removed from phras2
sele case,caseder,casexcep,* from gnt where casexcep$''GDg'' and not (LEFT(phras2,2)$''RP,QP'' AND case>'' '' AND caseder>'' '' AND caseder<>case AND case+caseder+casexcep$''GAG,DAD,GDg'') into cursor temp1

sele case,caseder,casexcep,* from gnt where casexcep$''GDg'' and not (rptr>0 and class=''o'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1078, 111, N'It is a FG Syntax policy that the only relative clauses that may serve as substantival modifiers of substantival heads (acfpair=Zs, like report=EPEX) are
1. genitives
2. this-clefts
3. relative pendant
In particular, the appositive/epexegical grammatical functions are off limits for relative clauses (such RC should be attributive).
Attributive and substantival modifiers (acfpair=Js/Zs) are very close to eachother when clausal.
The rule for Zs clauses is: main/subordinator/interrogative are EPEX/TCLFT and relative are attributive, not substantival.
However, inconsistently there are JEPEX  main and subordinator clauses, and JOPOU subordinator clauses (not affecting this RC constraint).

EXCEPTION (see sqlnum=1319)
An exception to the attributive rule for EPEX RC can be made if the relative pronoun is neuter and its antecedent is not neuter. The author of such a non-agreeing construction clearly intended to generalize the modifier RC beyond the normal attributive level.

27Dec14 This is really a weak, toothless, virtually worthles, derivative "policy" 
	since the only main gramatical relation it excludes from acfpair=Zs for relative clauses is grel=APP,
	but RC cannot be appositives by definition anyway since by definition verbal appositive is reclassified to epexegetical (grel=EPEX), which is not excluded.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1319, 112, N'sqlnum=1319 is an exception supplement to sqlnum=1078

It is a FG Syntax policy that the only relative clauses that may serve as substantival modifiers of substantival heads (acfpair=Zs, like report=EPEX) are
1. genitives
2. this-clefts
3. relative pendant
In particular, the appositive/epexegical grammatical functions are off limits for relative clauses (such RC should be attributive).
Attributive and substantival modifiers (acfpair=Js/Zs) are very close to eachother when clausal.
The rule for Zs clauses is that main/subordinator/interrogative are EPEX/TCLFT and relative clauses are attributive, not substantival.
However, inconsistently there are JEPEX  main and subordinator clauses, and JOPOU subordinator clauses (not affecting this RC constraint).

EXCEPTION for EPEXR licensed in this sqlnum=1319
An exception to the attributive rule for EPEX RC can be made if the relative pronoun is neuter and its antecedent is not neuter. The author of such a non-agreeing construction clearly intended to generalize the modifier RC beyond the normal attributive level.

SELECT * from gnt WHERE claustyp=''R'' AND report=''EPEX'' AND (not rptr in (sele gntnum FROM gnt WHERE gend=''N'') OR hdptr in (sele gntnum FROM gnt WHERE gend<>''N'')) into cursor approved_exception


', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1322, 113, N'This error means that a RP/QP (rptr>0 and class=o) immediately follows a fully agreeing candidate for antecedent source, but that immediate predecessor is not the source (b.srcptr<>a.gntnum).

The discovered syntax policy is that if a RP/QP immediately follows a fully agreeing candidate for antecedent source, the predecessor must be the antecedent source.
The candidate qualifications are that it must have report and hdptr and rptr (at least partially completed), and it must not be adjectival (i.e. a.dfunc=S/B), and that the candidate must be a substantival syntagma.


Although this policy constraint (discovered syntax rule) looks like a special proximity variant of the general rule/policy that the definite RP has the closest agreeing candidate in the independent clause as its antecedent source, this is not true. That general rule refers only to gender and number, not case. Attraction mitigates the case discord but hardly eliminates it because over half of antecedents have case discord. This constraint takes case concord as a precondition and then goes from there and juxtaposition to conclude that the relation is both definite and antecedent.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1323, 114, N'This is the jumpover list.
These are the exceptions to the general rule that the definite anaphoric RP/QP usually selects the nearest preceding candidate.
See exapproved.comment under sqlnum=1323 to see justification for each jumpover.

see exapproved.comment under sqlnum=1323 for a justification of each exception.
However if the inbetween candidate is a genitive or appositive of the selected antecedent source, then the rule is still in force and that substantival modifier is not an exception.
21Feb16. This is a relaxing of the rule for appositives.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1587, 115, N'19Jul15 
This error indicates that an attracted relative pronoun (OS and case<>rcase) of a definite relative (srcptr<>9) clause is not attracted into the case of its source (srcptr)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1589, 116, N'This error indicates that the RP is attracted (OS with case<>caseder) in an indefinite RC (srcptr=9) but the RP case does not even equal the derived case of the function of the RC.


(Noth that the derived case of the indefinite clause always equals the case of the RC''s function because that caseder is populated every run of syntxsql1.prg.)
SELECT r.rcase,a.report,a.dfunc,b.* from gnt a,gnt b,report r WHERE a.gntnum=b.rptr AND b.lemma=''OS '' AND a.report=r.report;
	AND b.srcptr=9 AND r.rcase$''NGDA'' AND r.rcase<>a.caseder
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1591, 117, N'This error indicates that the RP is attracted (case not equal to the case of its function) and that it is in an OP RC,
	but the case of the RP is not the case of governed by the preposition either.
20Jul15

A negative result of this sql (no hits) shows that every attracted RP in an (indefinite) RC that functions as an OP of a preposition (outer prepositional RC),
	must take the case of the function of the RC.
	
This sql could possibly have been more streamlined by comparing the RP case with the RC caseder.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1829, 118, N'This error, connected to sqlnum=1828 and 1830, q.v., indicates that a claustyp=RC could be indirect discourse (report=ID) but is not so coded.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1852, 119, N'This error indicates that the RP is not in the RC according to hierpair.
I found an old one like that in 2C11:12,  that even had a note "justifying it."', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1892, 120, N'This error indicates that a marker is
	1 interrogative
	2 or relative
	3 or a subordinator
and has a proleptic verb forerunner, namely the matrix verb,
	contrary to language pattern usage.
	
It is possible for these markers to have verbal proleptic matrix members
	if they are part of a nominative pendant
	or if the marker is interrogative main
	(which could possibly be a different sqlnum constraint)
	but those forerunners may not be the clause matrix verb
(Note that for these markers mvptr=mcptr).
(These markers would have report.ord=2 if they were reports.)
Note that a subordinator may have a forerunner verb that is part of a nominative pendant, but that finite forerunner is not the matrix verb.
Here is an example of a forerunner nominative pendent containing a verb
SELECT s.report,n.isrn,s.isrn,n.* FROM gnt n INNER JOIN hierpair h ON n.gntnum=h.gntnum ;
	INNER JOIN gnt d ON d.gntnum=h.subgntnum AND d.class=''f''  ;
	INNER JOIN gnt b ON b.gntnum=n.hdptr;
	INNER JOIN gnt a ON a.gntnum=b.mcptr AND a.claustyp=''S'';
	INNER JOIN gnt s ON a.gntnum=s.mcptr AND s.report=''SCONJ'';
	WHERE n.grel=''NPEND''
Likewise relative pronouns have no other finite forerunner than the nominative/relative pendant.
SELECT b.word,b.gntnum,f.gntnum,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND (b.marker$''R'' OR b.marker=''C'' AND b.report=''SCONJ'');
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
And relative interrogative pronouns in relative interrogative clause have no finite forerunners at all 
SELECT b.word,b.gntnum,f.gntnum,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND b.marker$''I'' AND b.claustyp=''Q'';
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
In contrast, main interrogative clauses often have their interrogative marker embedded deep within, following an initial subordinator clause.
SELECT b.word,b.gntnum,f.gntnum,f.report,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND b.marker$''I'';
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr

*this sqlnum=1892
SELECT b.gntnum,b.mcptr,b.hdptr,b.rptr,a.fragment,a.* FROM gnt a,gnt b,lexeme l ;
	WHERE b.lemma=l.lemma AND a.gntnum=b.mcptr AND (b.marker$''IR'' OR b.marker=''C'' AND b.report=''SCONJ'');
	AND a.gntnum2<b.gntnum2 AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1964, 121, N'20Jun19
A tack-on relative clause is a clause without subordinater that has no RP of its own (rptr=0) but has an indefinite pronoun like TI that acts like the RP.
The tack-on relative clause is coordinated with a real relative clause that does have its own RP. It has justreas=68, justtyp=12
There is only on such construction, the OP in 2C12: 6
justreas=68 tackon construction replaces the former phras2=RCOOR which was removed.

This error indicates that some claustyp=R has rptr=0 but the conjunct sibling claustyp=R with rptr>0.
At first glanse it might appear that the second RC is actually a QC and that TI is its QP. Conceptually it is easy to conceive that OP RC and QC might be coordinated.
However, the second clause is not a QC because TI is not a QP marker because it follows its verb. (sqlnum=2101)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 1965, 122, N'20Jun19
A tack-on relative clause is a clause without subordinater that has no RP of its own (rptr=0) but has an indefinite pronoun like TI that acts like the RP.
The tack-on relative clause is coordinated with a real relative clause that does. It has justreas=68, justtyp=12
There is only on such construction, the OP in 2C12: 6
justreas=68 tackon construction replaces the former phras2=RCOOR which was removed.

This error indicates that some claustyp=R has rptr=0 but lacks justreas=68
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2099, 123, N'sqlnum=2099
8May20

Attributive relative clauses are definite.
The definite relative clause modifies (is dependent of) the antecedent of the substantival/adverbial relative pronoun.
(There are two adjectival definite clauses who relative pronouns are also relative 
SELECT a.* FROM gnt h,gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND a.acfpair=''Js'' AND h.gntnum=a.hdptr AND h.gntnum<>b.osrcptr AND h.osrcptr<>b.osrcptr AND b.dfunc<>''J'' into cursor (into1)

This error indicates that an attributive relative clause (whose RP is not adjectivel) has some RP osrcptr other than the osrcptr of the head of the RC, i.e. is not definite.

SELECT p.srcptr,r.* FROM gnt r,gnt p WHERE r.claustyp=''R'' AND r.rptr=p.gntnum  AND p.srcptr=r.hdptr AND r.acfpair=''Js'' AND p.dfunc<>''Js''
sqlnum=2099,2100 give the big overview of relative clauses

Study of RC-RP
A How many RC and RP and the relation
SELECT * FROM gnt WHERE claustyp=''R''
642 RC 
SELECT * FROM gnt WHERE claustyp=''R'' AND rptr=0
Each RC has a unique RP except for 2C12: 6, which is a tackon RC

SELECT * FROM gnt WHERE claustyp='' '' AND rptr>0
638 RP Each RP has an RC, which is its matrix clause, but since a few RP are shared dependents of conjunct RC, some RC have a distal RP.

B. RP is Marker that comes very early and always before the verb RC verb (claustyp=RCLAU)

C. Distribution of relative clauses by function and definite/indefinite
SELECT dfunc,COUNT(*),ROUND(COUNT(*)/6.42,0) as pct FROM gnt WHERE claustyp=''R'' GROUP BY dfunc
SELECT dfunc,acfpair,COUNT(*) FROM gnt WHERE claustyp=''R'' GROUP BY dfunc,acfpair
SELECT dfunc,COUNT(*) FROM gnt WHERE claustyp=''R'' GROUP BY dfunc
*B	16 2%
*J	414 64% 2/3 of relative clauses are attributive. They are all definite
S	212 33% they are mostly indefinite and all indefinite conceptually.

C. 1. Only 2 of the 414 definite (attributive) relative clauses have  PR that lack reference sources (because the RP is also attributive. All attributive RP have report=JORP.)
SELECT p.srcptr,p.report,SELECT a.acfpair,b.acfpair,b.osrcptr,b.report,b.casexcep FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND b.dfunc=''J''
p.hdptr,r.hdptr,r.* FROM gnt r,gnt p WHERE r.claustyp=''R'' AND r.rptr=p.gntnum  AND r.acfpair=''Js'' AND p.dfunc=''Js''
AC 26:7 EPIDI PERI JS ELPIDOS the hope concerning which hope
HB 7:14 IOUDA EIS JN FULJN Judah in which tribe

C. 2. Most attributive RP have substantival RC. Attributive RP are never attracted.
SELECT a.acfpair,b.acfpair,b.osrcptr,b.report,b.casexcep FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND b.dfunc=''J''

C. 3 prepositional RC OP
C. 3A. Outer Prepositional RC
SELECT * FROM gnt WHERE claustyp=''R'' AND grel=''OP''
43 substantival 212 substantival RC are OP. These are called outer prepositional relative clauses.
SELECT * FROM gnt WHERE claustyp=''R'' AND grel=''OP''
C. 3B. Inner Prepositional RC
SELECT a.acfpair,b.acfpair,b.osrcptr,b.report,b.casexcep FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND b.grel=''OP''
*77 of the 642 RC, mostly attriutive, are in inner prepositional RC. No RC is both inner and outer.

SELECT r.rcase,q.caseder,s.rcase,p.caseder,p.case,p.casexcep,p.marker,q.* ;
	FROM gnt q,gnt p,report r,report s WHERE q.claustyp$''RCLAU,QCLAU''  AND q.rptr=p.gntnum ;
	AND p.casexcep>'' '' AND q.report=r.report AND p.report=s.report 
SELECT casexcep,caseder,case,COUNT(*),MIN(gntnum) FROM gnt WHERE casexcep>'' '' AND rptr>0 GROUP BY caseder,case,casexcep
SELECT q.dfunc,q.caseder+p.case,r.rcase,q.caseder,s.rcase,p.caseder,p.case,p.casexcep,p.marker,q.* ;
	FROM gnt q,gnt p,report r,report s WHERE q.claustyp$''RCLAU,QCLAU''  AND q.rptr=p.gntnum ;
	AND q.report=r.report AND p.report=s.report  AND q.caseder=p.case AND NOT q.caseder$''NA'' AND NOT p.case$''NG''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2100, 124, N'sqlnum=2090

SELECT p.srcptr,p.report,p.hdptr,r.hdptr,r.* FROM gnt r,gnt p WHERE r.claustyp=''R'' AND r.rptr=p.gntnum  AND r.acfpair<>''Js'' AND p.srcptr>0 AND p.srcptr>9
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2101, 125, N'SELECT p.marker,q.* FROM gnt q,gnt p WHERE q.claustyp$''RCLAU,QCLAU''  AND q.rptr=p.gntnum AND q.senrn<p.senrn
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2105, 126, N'sqlnum=2105
10May20
RP attraction rule 1:
Adverbial RC may not have attraction on the RP. (There are currengly only 16 adverbial RC: sample size for the rule).
The reason is that nondeclensional adverbials lack default case and there is nothing to attract to.
The RP has case=A,N,D.

This error indicates that some adverbial RC mistakenly has attraction (casexcep>'' '' on the RP).

*************new study of attraction (RP)
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum INTO CURSOR temp0
*641 relative clauses with RP (38 of them elliptical)
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.rptr AND a.claustyp=''R''
SELECT a.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.mcptr AND l.lemma=b.lemma AND l.prontyp$''RC'' AND b.periodcmpl=''P'' AND b.rptr>0
*576 relative pronouns RP
SELECT distinct b.gntnum,b.distldep FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND b.distldep>'' ''INTO CURSOR temp0
*48 shared dependent RP
SELECT a.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.mcptr AND l.lemma=b.lemma AND l.prontyp$''RC'' AND b.periodcmpl=''P'' AND b.rptr=0
*45 demonstrativized RP
SELECT m.*,c.descr100 FROM mensigned m,codes c WHERE m.aox$''RO'' AND m.aox=c.code AND c.colnam=''AOX''
*45 there are two reasons for demonstrativized RP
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

No Attraction Rule 1: if the RP grel rcase=RC grel rcase, then no attraction needs to or may occur.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.caseder=b.caseder INTO CURSOR temp1
*314  49%

No Attraction Rule 2: if RC grel rcase=N/N, no attraction may occur.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.caseder$''NA'' INTO CURSOR temp2
*430 67%

No Attraction Rule 3: if RP grel rcase=N/G, no attraction occurs.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND b.caseder$''NG'' INTO CURSOR temp3
*298 46%

No Attraction Rule 4 inner OP (RP OP) is not attracted.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND b.report=''OP'' INTO CURSOR temp6
*77 12%


No Attraction Rule 5 if RP dfunc=J, no attraction may occur because it would violate full concord.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND b.dfunc=''J'' INTO CURSOR temp5
*32 5%
 
No Attraction Rule 6 if RC dfunc=B, no attraction can occur because there is no case to attract to.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.dfunc=''B'' INTO CURSOR temp4
*16 2.5%

Attraction candidates
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.caseder<>b.caseder AND NOT a.caseder$''NA'' AND NOT b.caseder$''NG'' AND b.report<>''OP'' AND a.dfunc<>''B'' AND b.dfunc<>''J'' INTO CURSOR temp7
*52 8%

Attraction Rule 1: RC OP (outer prepositional RC) or adverbial RP must be attracted if they are candidates.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.caseder<>b.caseder AND NOT a.caseder$''NA'' ;
	AND NOT b.caseder$''NG'' AND b.report<>''OP'' AND a.dfunc<>''B'' AND b.dfunc<>''J'' AND (a.report=''OP'' OR b.dfunc=''B'') INTO CURSOR temp9
*9 of the 52 (1.4%) attraction candidates must be attracted. These 9 include all the D-G attractions. The other 3 D-G candidates are not attracted.
conditions for candidates
	1. RC report=OP or RP dfunc=B
	2. RP-RC caseder=AG,AD,GD
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND (a.report=''OP'' OR b.dfunc=''B'');
	AND b.caseder+a.caseder$''AG,AD,DG''
*9	

Attraction Rule 2: otherwise if all 6 conditions
	1. RP-RC caseder=AG,AD
	3. RP report<>OP
	4. RP dfunc=S
	5. RC dfunc=S/J
	then the RC may or may not be attracted from case=A to case=G/D
The other 40 (6%) with b.caseder=A and b.dfunc=S are optional and may or may not be attracted (writer''s choice)
*23 of these 40 optional are attracted from A to G/D (including most plural G), and 17 are left in the unattracted RP accusative. 
************
SELECT a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND a.dfunc=''B'' AND b.casexcep>'' ''

The RP of substantival or adjectival RC are always attracted into the case of the RC grel if that case is DG
	and the grel case of the RP is A/D.
Attraction does not occur from case=NG. Attractoin does not occur to case=NA.

SELECT q.dfunc,q.caseder+p.case,r.rcase,q.caseder,s.rcase,p.caseder,p.case,p.casexcep,p.marker,q.* ;
	FROM gnt q,gnt p,report r,report s WHERE q.claustyp$''RCLAU,QCLAU''  AND q.rptr=p.gntnum ;
	AND q.report=r.report AND p.report=s.report  AND q.caseder=p.case AND NOT p.case$''NA'' AND NOT p.caseder$''NG'' INTO CURSOR temp1
59 candidates RC but 27 are already DD, so only 32 real candidates.

SELECT dfunc_a,casexcep_a,exp_2,COUNT(*) FROM temp1 GROUP BY casexcep_a,exp_2,dfunc_a
This shows that all 32 potential attractions were actually attracted from A->D, A->G, D->G.
Notice that these attractions advance up the declension wheel counterclockwise from South=A to D to G but never to the apex=N.

However, this logic is proven wrong because here are 35 that violate the "rule''
SELECT b.gend,a.dfunc,a.caseder,b.case,b.caseder,b.casexcep,b.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' and a.dfunc<>''B'' AND b.casexcep='' '';
	AND a.caseder$''GD'' AND b.caseder$''AD'' AND a.caseder<>b.case into cursor temp1
*35 I verified that the first one is an unattracted potential attraction.


SELECT b.gend,a.dfunc,a.caseder,b.case,b.caseder,b.casexcep,b.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' and a.dfunc<>''B'';
	AND a.caseder<>b.caseder AND a.caseder$''GD'' AND b.caseder$''AD'' AND b.case<>b.caseder INTO CURSOR temp2
*32 but this shows that all 32 candidates are attracted.

SELECT * FROM gnt WHERE claustyp=''R''
*642
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.dfunc=''B'' INTO CURSOR temp1
*16 rule 1 adverbial nothing to attract to

RP attraction rule 2: If attraction occurs, the RP is attracted to the grel rcase of the RC.
	if the RC grel rcase = RP grel rcase, no attraction occurs  
SELECT a.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND NOT a.caseder$''NA'' AND a.dfunc<>''B'' AND NOT b.dfunc$''JB'' AND NOT b.caseder$''NG'' AND a.caseder=b.caseder into cursor temp2
*11 same rcase and don''t need to be attracted

RP attraction rule 3: Attraction does not occur if the RC grel rcase =N/A
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.dfunc<>''B'' AND a.caseder$''NA'' INTO CURSOR temp3
*426 RC grel rcase =N/A does not allow attraction


RP attraction rule 4: attraction does not occur if the RP is adjectival or adverbial or if the RP rcase is N/G.
SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.dfunc<>''B'' AND NOT a.caseder$''NA'' AND b.caseder$''NG'' AND a.caseder<>b.caseder INTO CURSOR temp4
*66 RP grel rcase=N/G does not license attraction


SELECT b.* FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.rptr=b.gntnum AND a.dfunc<>''B'' AND NOT a.caseder$''NA'' AND NOT b.caseder$''NG'' AND a.caseder<>b.caseder INTO CURSOR temp5
*67 out of the 642 RC are candidates for attraction. 32 of them are actually attracted.

RP attraction rule 5 for inner and outer prepositional RC
The 13 inner prepositional RC are not attracted
but the 4 outer prepositional RC are attracted.

RP attraction rule 6 for attributive/adverbial RP
The 4 adverbial candidate RP are attracted. No attributive RP is attracted.(2)

SELECT not EMPTY(casexcep_a) as attrac,* FROM temp5 WHERE report_a<>''OP'' AND report_b<>''OP'' AND dfunc_b=''S''  INTO CURSOR temp8
*43 These do not fall under any attraction rule and attraction is optional

So the obvious challenge is to find the differentiator/discriminator that determines which 32 potential attractions are actually attracted and which 35 are not.
SELECT b.gend,b.numb,a.dfunc,a.caseder,b.case,b.caseder,b.casexcep,b.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' and a.dfunc<>''B'';
	AND a.caseder<>b.caseder AND a.caseder$''GD'' AND b.caseder$''AD'' AND b.case<>b.caseder INTO CURSOR temp2
SELECT b.gend,a.dfunc,a.caseder,b.case,b.caseder,b.casexcep,b.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' and a.dfunc<>''B'' AND b.casexcep='' '';
	AND a.caseder$''GD'' AND b.caseder$''AD'' AND a.caseder<>b.case into cursor temp1
*35', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2106, 127, N'15May20
sqlnum=2106

RP attraction rule 1
	outter OP or adverbial RP are always attracted A-G, A-D, D->G from the RP default case (b.caseder) to the RC default case (a.caseder) 
This is a sufficient condition for RP attraction.

This error indicates that (an outer OP or an adverbial RP) with a.caseder+b.caseder= AG,AD,DG is not attracted. (at this point there are 9 of them.
 	
SELECT b.casexcep,b.caseder,a.caseder,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.report<>''OP'' AND b.dfunc<>''J'' INTO CURSOR temp1
*50 Total pool

The four sufficient conditions for casexcep>'' ''  for 22 of the 32 attractions
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' OR a.dfunc=''S'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.report<>''OP'' and b.dfunc<>''J'' AND NOT b.casexcep$''GDg''
*0
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' OR a.dfunc=''S'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.report<>''OP'' and b.dfunc<>''J'' AND b.casexcep$''GDg''
*22

SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND not (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' OR a.dfunc=''S'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.report<>''OP'' and b.dfunc<>''J'' into cursor temp1
*28 Pool 2 for the 10 out of 28 (with the 22 sufficient conditions removed )

BROWSE LAST FOR  report_a<>''OP'' AND dfunc_b=''S'' AND dfunc_b<>''J''
BROWSE LAST FOR  report_a<>''OP'' AND dfunc_b=''S'' AND dfunc_a<>''J''

	
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.report<>''OP and b.dfunc<>''J'' AND NOT b.casexcep$''GDg''
*0
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' OR b.gend=''F'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND NOT b.casexcep$''GDg''
*4
*********
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.casexcep$''GDg''
*20 hits=sample size of the absolute rule
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' OR b.gend=''F'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.casexcep$''GDg''
*24 hits
*********
There are 32 RP case attractions

SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' AND (a.report=''OP'' OR b.dfunc=''B'');
	AND b.caseder+a.caseder$''AG,AD,DG'' AND NOT b.casexcep$''GDg''
SELECT b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt a,gnt b WHERE a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND b.caseder+a.caseder$''AG,AD,DG'' AND b.casexcep$''GDg''
SELECT h.class,h.lemma,h.case,h.lxcat,a.tens,a.mood,a.senrn-h.senrn,a.caseder,b.casexcep,b.word,b.report,b.dfunc,a.dfunc,b.gend,b.numb,a.* ;
	FROM gnt h,gnt a,gnt b WHERE h.gntnum=a.hdptr AND a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND NOT (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' or b.gend=''F'');
	AND b.caseder+a.caseder$''AG,AD'' AND b.dfunc=''S'' AND a.senrn-h.senrn<4 ORDER BY a.caseder,a.dfunc,b.gend,b.numb
*16

********
SELECT a.senrn-h.senrn,a.caseder,b.casexcep,b.word,b.report,b.dfunc,a.dfunc,a.* FROM gnt h,gnt a,gnt b WHERE h.gntnum=a.hdptr AND a.rptr=b.gntnum AND a.claustyp=''R'' ;
	AND NOT (a.report=''OP'' OR b.dfunc=''B'' OR b.gend+b.numb=''NP'' or b.gend=''F'');
	AND b.caseder+a.caseder$''AG,AD'' AND b.dfunc=''S'' ORDER BY a.caseder,b.dfunc,a.dfunc
*37 candidates for Rule 2 (which has 12 hits)
but the 11 more than 3 away are not attracted so this narrows the hits to 12 out of 25', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2108, 128, N'25May20
SQLNUM=2108
Main dependent interrogative clauses are discourse (report=DD or DPRN)
This error indicates that some dependent (hdptr>0) clause (verbtype=f) is interrogative main (clauftyp=qrx) but lacks the discourse report=DD/DPRN.

The critical syntactical issue here is that there are 8 P-interrogative subordinators plus TIS that act to interrogative markers for either clausetype=MCLAU or QCLAU.
All clauses with an intrinsic interrogative word or a question mark are interrogative. But how are the two clause types differentiated syntactically?
1. All independent interrogative clauses are main.
2. All dependent interrogative clauss are main if report=DD or DPRN but otherwise claustyp=Q.
The direct discourse clauses are licensed by discourse verbs.

SELECT * FROM gnt WHERE mclauftyp$''qrx'' AND hdptr>0 AND report<>''DD'' AND report<>''DPRN''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2109, 129, N'*26May20
sqlnum=2109
connected RP before case concordant noun/adjective is APPIN if the trailing word is (articular or has a 3rd position attributive) and intervening verb, but JORP if not.
The four incorporated RC are JRIN 8, JORP 29, APPIN 5, APPF 7.

This error indicates that a connected case concordant noun/adjective follows a relative pronoun but the report is not JORP/APPIN
(technically it is also possible for anarthrous attributive dependent adjective PANDA to follow OS as report=JOREL''
SELECT a.lemma,b.acfpair,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''JOREL''
*7
SELECT a.* FROM gnt h,gnt a WHERE h.gntnum=a.hdptr AND a.claustyp=''R'' AND a.senrn<h.senrn AND a.acfpair=''Js''
*7

*o=RP and l is its lexeme
*d=any case-concordant trailing anarthrous dependent
*h=any case-concordant trailing articular head
SELECT o.gntnum,d.gntnum,v.gntnum,o.report,o.word,h.gntnum,d.* FROM gnt o ;
	INNER JOIN lexeme l ON o.lemma=l.lemma AND l.prontyp$''RC'';
	LEFT OUTER JOIN gnt d ON o.gntnum=d.hdptr AND d.class$''JN'' AND o.case=d.case AND o.senrn<d.senrn AND d.art>'' '';
	LEFT OUTER JOIN gnt h ON h.gntnum=o.hdptr AND h.class$''JN''and o.case=h.case AND o.senrn<h.senrn AND h.art='' '';
	LEFT OUTER JOIN gnt v ON v.is=o.is AND v.class=''f'' and v.is=a.is and o.senrn<v.senrn and v.senrn<h.senrn;
	WHERE NOT ISNULL(d.gntnum) AND NOT ISNULL(v.gntnum) AND d.report<>''APPIN'' OR NOT ISNULL(h.gntnum) AND ISNULL(v.gntnum) AND o.report<>''JORP''
*0

*alternate
SELECT b.art,b.class,b.word,a.* FROM gnt a ;
	INNER JOIN gnt b ON a.senp=b.senp AND b.class$''JN'' AND a.case=b.case AND a.senrn<b.senrn ;
	INNER JOIN lexeme l ON a.lemma=l.lemma AND l.prontyp$''RC'';
	WHERE b.gntnum=a.hdptr AND b.art='' '' AND a.gend=b.gend AND b.numb=a.numb AND a.report<>''JORP'';
	OR a.gntnum=b.hdptr AND b.art>'' '' AND b.report<>''APPIN''
*0

SELECT a.rptr,b.report as reportb,b.art,b.class,b.word,a.* FROM gnt a ;
	INNER JOIN gnt b ON a.senp=b.senp AND b.class$''JN'' AND a.case=b.case AND a.senrn<b.senrn ;
	INNER JOIN lexeme l ON a.lemma=l.lemma AND l.prontyp$''RC'';
	WHERE b.gntnum=a.hdptr AND b.art='' '' AND a.gend=b.gend AND b.numb=a.numb ;
	OR a.gntnum=b.hdptr AND b.art>'' ''
*33

SELECT o.rptr,o.gntnum,d.gntnum,v.gntnum,o.report,o.word,h.gntnum,d.* FROM gnt o ;
	INNER JOIN lexeme l ON o.lemma=l.lemma AND l.prontyp$''RC'';
	LEFT OUTER JOIN gnt d ON o.gntnum=d.hdptr AND d.class$''JN'' AND o.case=d.case AND o.senrn<d.senrn AND d.art>'' '';
	LEFT OUTER JOIN gnt h ON h.gntnum=o.hdptr AND h.class$''JN''and o.case=h.case AND o.senrn<h.senrn AND h.art='' '';
	LEFT OUTER JOIN gnt v ON v.is=o.is AND v.class=''f'' and v.is=a.is and o.senrn<v.senrn and v.senrn<h.senrn;
	WHERE NOT ISNULL(d.gntnum) AND NOT ISNULL(v.gntnum) OR NOT ISNULL(h.gntnum) AND ISNULL(v.gntnum)
*33
Note that JORP, although lexically a relative pronoun, is sometimes demonstrativized and does not always function as RP with rptr>0.

A critical question is: is RP always attributive JORP if possible?
Apparently not because of the 44 candidates, 31 are JORP but 13 are not
SELECT a.casexcep,b.acfpair,b.class,b.hclass,b.word,b.report,a.* FROM gnt a INNER JOIN gnt b ;
	ON b.art='' '' AND b.class$''JN'' AND b.periodcmpl=''P'';
	AND a.is=b.is AND a.case=b.case AND a.numb=b.numb AND a.gend=b.gend AND a.senrn<b.senrn AND b.senrn-a.senrn<4;
	INNER JOIN lexeme l ON a.lemma=l.lemma AND l.prontyp$''RC'' WHERE b.report<>''PN'' AND b.acfpair<>''Js'' 
*44
BROWSE LAST FOR report_b<>''JORP''

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2110, 130, N'26May20
sqlnum=2110
The outer double prtepositional RC with adverbial RP is the OP of the head preposition in which the RP is adverbial (report=TMPGO,TMPDO,LOCO,MEANS,BEOP).
The case of the adverbial RP is the same as the case governed by the outer preposition
and it immediately precedes the RP and this looks like an inner prepositional OP,
	but by syntax rules the prepositon may not be headed by the RC verb and its outer head both,
	and the choice has been made for the external nead,
	so that the adverbial RP is functionally an inner OP
	and the RP case matches the the casegov of the preposition,
	and the RP has refadv pointing to the outer preposition (unless its report=MEANS).
This error indicates that the report of the RC=OP and dfunc=B for the RP
	but the casegov of the prepositional head of the RC<>case of the RP
	or the RP has report=TMPGO,TMPDO,LOCO and its refadv<>p.gntnum as expected by report.refadvsw=''!''.

SELECT p.gntnum=b.refadv,p.lemma,b.refadv,p.casegov,b.case,b.casexcep,b.* FROM gnt a ;
	INNER JOIN gnt b ON b.dfunc=''B'' AND a.rptr=b.gntnum AND a.report=''OP''  AND a.claustyp=''R'';
	LEFT OUTER JOIN gnt p ON p.gntnum=a.hdptr;
	WHERE p.casegov<>b.case OR b.report$''TMPGO,TMPDO,LOCO ,BEOP '' AND p.gntnum<>b.refadv
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2111, 131, N'sqlnum=2111
26May20
All RP are attributive with report=JORP (even if demonstrativized) if a qualifying candidate for head occurs in the next 1 to 3 words.
The 5 Necessary and Sufficient conditions:
1. Noun/Adjective 1-3 words after the RP
2. fully concordant on case, gender, number
3. anarthrous (excludes 2)  (and completed)
4. report<>PN, OC (excludes 7)
5. no intervening finite verb (excludes 20)
Actually no intervening word occurs except pospositives like DE/GAR or the semi-postpositive AN.
*in 26 of the 23, no word intervenes. The other 3 only have DE, GAR, AN intervening (class=C/T, postpositive conjunction or particle)

This error indicates that some RP occurs with the candidate head occurs with the 5 conditions but lacks the required attributive report=JORP.


SELECT v.gntnum,a.casexcep,b.acfpair,b.class,b.hclass,b.word,b.report,a.* FROM gnt a INNER JOIN gnt b ;
	ON b.art='' '' AND b.class$''JN'' AND b.periodcmpl=''P'' AND b.report<>''PN'' AND b.report<>''OC'';
	AND a.is=b.is AND a.case=b.case AND a.numb=b.numb AND a.gend=b.gend AND a.senrn<b.senrn AND b.senrn-a.senrn<4;
	INNER JOIN lexeme l ON a.lemma=l.lemma AND l.prontyp$''RC'' ;
	LEFT OUTER JOIN gnt v ON NOT LEFT(v.lemma,4)$''DE  ,GAR ,AN  '' and v.is=a.is and a.senrn<v.senrn and v.senrn<b.senrn;
	WHERE  ISNULL(v.gntnum) AND a.report<>''JORP'' OR NOT ISNULL(v.gntnum) AND a.report=''JORP''

Here are 13 uncompleted attributive 
SELECT a.* FROM gnt a,gnt b,lexeme l where a.lemma=l.lemma AND l.prontyp$''CR'' AND a.gntnum+1=b.gntnum AND b.class$''JN'' AND b.art='' '' AND b.report<>''PN'' AND b.report<>''OC'' AND a.case=b.case AND a.numb=b.numb AND a.gend=b.gend


However all 29 JORP have no intervening verb and all non-JORP candidates do.
Notice that this sql omits the head-dependent connection, (does not assume the connection circularly) but provides only the conditions for attributive RP to net all candidates)
Since all candates are netted, these conditions become sufficient,
and finally we have identified a sufficient condition for attributive RP that does not depend circularly on hdptr coding.
This then becomes a solit anchor rule for coding the four kinds of incorporation. We can start by determing precisely whether the RP is attributive or not.
a RP in a completed sentence
l is the RP lexeme
b head candidate, fully concordant noun/adjective 1,2,3 words after the RP in the same independent structure
	not PN, not OC, not attrutive 
f finite verb intervening between the RP and the head candidate 	
SELECT v.gntnum,a.casexcep,b.acfpair,b.class,b.hclass,b.word,b.report,a.* FROM gnt a INNER JOIN gnt b ;
	ON b.art='' '' AND b.class$''JN'' AND b.periodcmpl=''P'';
	AND a.is=b.is AND a.case=b.case AND a.numb=b.numb AND a.gend=b.gend AND a.senrn<b.senrn AND b.senrn-a.senrn<4;
	INNER JOIN lexeme l ON a.lemma=l.lemma AND l.prontyp$''RC'' ;
	LEFT OUTER JOIN gnt v ON v.class=''f'' and v.is=a.is and a.senrn<v.senrn and v.senrn<b.senrn;
	WHERE b.report<>''PN'' AND b.report<>''OC'' AND ISNULL(v.gntnum)
*29
	
So if non-intervening-verb could be added to the candidate condition for JORP, that would make the construction cleaner
	because the conditions would be sufficient and all candidates would need to be attributive.
If this report=JORP adjustment were made, the other 2 could be converted to JRIN?

SELECT c.report,v.gntnum,a.casexcep,b.acfpair,b.class,b.hclass,b.word,b.report,a.rptr,a.* FROM gnt a INNER JOIN gnt b ;
	ON b.art='' '' AND b.class$''JN'' AND b.periodcmpl=''P'';
	AND a.is=b.is AND a.case=b.case AND a.numb=b.numb AND a.gend=b.gend AND a.senrn<b.senrn AND b.senrn-a.senrn<4;
	INNER JOIN lexeme l ON a.lemma=l.lemma AND l.prontyp$''RC'' ;
	INNER JOIN gnt c ON c.gntnum=a.rptr;
	LEFT OUTER JOIN gnt v ON v.class=''f'' and v.is=a.is and a.senrn<v.senrn and v.senrn<b.senrn;
	WHERE b.report<>''PN'' AND b.acfpair<>''Js'' AND b.report<>''OC'' AND NOT ISNULL(v.gntnum)
Note that 4 of the 7 APPF and 6 of the 7 JRIN are already in this intervening-v candidate pool of 16.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2114, 132, N'sqlnum=2114
27May20

outer double prepositional RC with attributive RP 
a. is the head of the attributive RP with report=JORP
b is the attributive RP with report=JORP
c is the outer OP RC for the RP b
d is the prepositional head of the outer OP for 
SELECT d.gntnum,c.report,a.refadv,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND b.report=''JORP'';
	INNER JOIN gnt c ON c.gntnum=b.rptr AND c.report=''OP'';
	INNER JOIN gnt d ON d.gntnum=c.hdptr;
	WHERE  a.refadv<>d.gntnum or d.casegov<>a.case into cursor (into1)

SELECT a.senrn-b.senrn,d.gntnum,c.report,a.refadv,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND b.report=''JORP'' ;
	INNER JOIN gnt c ON c.gntnum=b.rptr AND c.report=''OP'';
	INNER JOIN gnt d ON d.gntnum=c.hdptr;
	WHERE  a.refadv=d.gntnum and d.casegov=b.case AND d.gntnum+1=b.gntnum AND a.senrn-b.senrn<3 into cursor (into1)
13 of the 30 attributive RP are in outer double prepositional RC

All outer prepositional RC with attributive or adverbial RP are (elliptical) outer double prepositional RC with d.case=b.case and refadv=d.gntnum,
	but outer prepositional RC with substantival RP and inner prepositional RC are not double prepositional RC.


SELECT b.dfunc,COUNT(*) FROM gnt a,gnt b WHERE a.claustyp=''R'' AND a.report=''OP'' AND a.rptr=b.gntnum GROUP BY b.dfunc
B 19
J 15
S 7
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (38, 2115, 133, N'sqlnum=2115
27May20 overview of the three subtypes (by RP dfunc) of outer prepositional RC

There are 2 kinds of prepositional RC, inner and outer, and they look the same with the preposition right before the RP
	(except for OU EINEKEN LK 4:18 and OU CWRIS HB12:14 where the RP marker is more aggressive marker than the improper pronoun).
The outer prepositional RC (RC verb has report=OP 41) has the RP right after the RP case matching case excpected by the outer preposition 
	as iff the RP were the OP (but it is not).
The inner prepositional RC in contrast has RP report=OP (75). No inner propositional RC is a double prepositional RC.
The majority of outer prepositional RC are elliptical outer double prepositional reports.
The elliptical  outer double prepositional RC has the RC as the OP but semantically the RP is also the OP.
(If the RP is substantival, it may be attracted to the case of the RC which is the case that the preposition takes.
(If the RP is adverbial the RC is a outer double prepositional RC and the adverbial RP has refadv=preposition.
(If the RP is attributive, the RC is an outer double prepositional RC and the head of the RP has refadv=preposition.
All outer double prepositional RC (report=OP) have adverbial or attributive RP with no attraction.
The difference between the inner and outer prepositional RC is which verb governs the preposition
	but for the outer double prepositional RC, both verbs govern the preposition semantically but the outer verb governs the preposition syntactically.
Double prepositional RC are elliptical constructions and could generally be rewritten with a supplied preposition
	(the RC never was inner and outer.)
The reason that the preposition cannot be made a dependent of the RC (and the RP the OP of the preposition) in these outer prepositional RC
	is because it would leave the elliptical RC verb stranded with no function in the matrix.
	
	
This error indicates that some outer prepositional RC has a RP that is not next or next next,
	or that the RP is not the case expected by the outer preposition,
	so that it looks like a normal PP, even though it is not.

a is the outer RC with report=OP
b is the RP of the outer RC (dfunc=S,J,B)
c is the outer preposition taking the RC but just before the RC as if it took the RC as its OP.
SELECT b.casexcep,b.dfunc,b.gntnum,b.senrn-c.senrn,c.casegov,b.case,b.dfunc,b.word,b.report,a.* FROM gnt a,gnt b,gnt c ; 
	WHERE c.gntnum=a.hdptr AND a.claustyp=''R'' AND a.report=''OP'' AND a.rptr=b.gntnum ;
	AND NOT ((c.casegov=b.case or b.gend+c.casegov+b.case=''NAN'') AND b.senrn-c.senrn<3)
*0

*all outer prepositional RC
SELECT b.casexcep,b.dfunc,b.gntnum,b.senrn-c.senrn,c.casegov,b.case,b.dfunc,b.word,b.report,a.* FROM gnt a,gnt b,gnt c WHERE c.gntnum=a.hdptr AND a.claustyp=''R'' AND a.report=''OP'' AND a.rptr=b.gntnum AND (c.casegov=b.case or b.gend+c.casegov+b.case=''NAN'') AND b.senrn-c.senrn<3
*41
SELECT b.casexcep,b.dfunc,b.gntnum,b.refadv,d.refadv,b.senrn-c.senrn,c.casegov,b.case,b.dfunc,b.word,b.report,a.* ;
	FROM gnt a,gnt b,gnt c,gnt d WHERE d.gntnum=b.hdptr AND c.gntnum=a.hdptr AND a.claustyp=''R'' ;
	AND a.report=''OP'' AND a.rptr=b.gntnum AND (c.casegov=b.case or b.gend+c.casegov+b.case=''NAN'') AND b.senrn-c.senrn<3
*41



SELECT b.dfunc,COUNT(*) FROM gnt a,gnt b,gnt c WHERE c.gntnum=a.hdptr AND a.claustyp=''R'' AND a.report=''OP'' AND a.rptr=b.gntnum AND (c.casegov=b.case or b.gend+c.casegov+b.case=''NAN'') AND b.senrn-c.senrn<3 GROUP BY b.dfunc
dfunc of the RP of the outer prepositional RC
S 7 (DO,IO,OC,SUBJ,SUBJA)
J 15 (JORP)
B 19 (TMPDO,TMPGO,MEANS,LOCO)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (45, 1340, 134, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (45, 1342, 135, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (46, 346, 136, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (47, 1100, 137, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (48, 1099, 138, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (49, 1101, 139, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (51, 1240, 140, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (51, 1241, 141, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (53, 1661, 142, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (53, 1734, 143, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (53, 1735, 144, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (53, 1756, 145, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (54, 1239, 146, N'This error means that a participle has a genitive exceptionally.
Other than the participles ARCWN and UPARCONTA, substantivized participles (or even second posiiton attributive participles) do not generally take genitives, in spite of the fact that participles are verbal adjectives and substantivized adjectives regularly take genitives.

However participles ARCWN (ruler), UPARCONTA (property) and JGEOUMENOS (governor) were treated like nouns that could take possessives.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (54, 1996, 147, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (54, 2003, 148, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 166, 149, N'equitive verbs need some subordinate other than the subject 
(general rule, not absolute rule. the meaning of exist is link with no dependents, but that is rare.)

*old sql prior to 27Aug12 when linkv was removed in favor of lexical lexemev.verbtype=e
sele * from gnt where periodcmpl=1 and linkv$''e'' AND ellips='' ''AND NOT report=''NAML'' AND NOT gntnum in(sele hdptr FROM gnt WHERE report<>''SUBJ'') into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 202, 150, N'
sql prior to 27Aug12 when gnt.vt/linkv=e/v was removed from gnt in favor of the lexical lexemev.verbtype=e
sele r.slinkv,l.verbtype,a.lemma,b.* from gnt a,gnt b,report r,lexemev l where a.gntnum=b.hdptr AND a.lemma=l.lemma and b.report=r.report AND (r.slinkv=''E'' AND l.verbtype<>''e'' OR r.slinkv=''N'' AND l.verbtype=''e'') into cursor temp1

sele a.vtoverrid,r.slinkv,a.linkv,a.word,b.* from gnt a,gnt b,report r where a.gntnum=b.hdptr AND b.report=r.report AND (r.slinkv=''E'' AND a.linkv='' '' OR r.slinkv=''N'' AND a.linkv$''ev'' AND a.vtoverrid<>''C'') into cursor temp1


This sql was made obsolete 26Aug12 when vt->linkv and linkv was made objective for GINOMAI with linkv=e for passive and linkv=v for active-middle
Cannot be obsolete. Critical. needs to be redone

*sql prior to 1Aug2011, when I added vt=v and vtoverrid=C
sele a.* from gnt a,report r1 where a.hdptr>0 and a.report=r1.report AND (r1.svt=''Y'' AND NOT hdptr in(sele gntnum FROM gnt WHERE vt=''e'') or r1.svt=''N'' AND hdptr in(sele gntnum FROM gnt WHERE vt=''e'')) into cursor temp1


sele a.* from gnt a,report r1 where 
	a.hdptr>0 &&	the dependent word
	and a.report=r1.report AND (
		r1.svt=''Y'' && This report only goes with link verb
		 AND NOT hdptr in(sele gntnum FROM gnt WHERE vt=''e'') && but the word is not a link verb
	or 	r1.svt=''N'' && this report is for non=link verbs
		AND hdptr in(sele gntnum FROM gnt WHERE vt=''e'')) &&but this word is a link verb
		
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 649, 151, N'This sqlnum=694 is based 1Jun10 on the new verbtype system.
The constraint is against report based on verbtype.
It is an older version of the gvdcc licensing and quite parallel but somewhat different.
This error indicates that the report is no licensed by the verbtype.	
	
17May19 this sqlnum=649 should be review in the light of sqlnum=1947 licensed by gvdcc.dbf

This sql constrains all (substantival) predicate (non-subj) complements (fpair=SV) except for 
	1. predicate complements of link verbs
	2. discourse objects
	3. infinitival objects
BROWSE LAST FOR acdfunc=''O'' AND fpair=''SV'' AND report<>''COMP'' AND report<>''DD'' AND report<>''ID''
DATOB/OP/PX, DO**,GO,IO*,RETOB
It excludes PRTVG because its case does indicate with its function in the matrix.

*1Jun10 former sql
sele a.lemma,c.compltyp,c.verbtyp,b.gntnum from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND (b.report=''DO'' AND c.compltyp<>''do'' AND c.compltyp2<>''do'' and c.verbtype<>''O'' OR b.report=''GO'' AND c.compltyp<>''go'' or b.report=''DATOB'' AND c.compltyp<>''dat''or b.report=''IO'' AND c.compltyp<>''do'' AND NOT  c.verbtyp$''ecT3'') into cursor temp1

Note that the whole system was shifted from the old verbtyp to the new verbtype
The old initial system was overly complex and soon will be incomprehensible.


sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	(b.report=''DO'' and not c.verbtype$''tGM'' ;
	OR b.report=''GO'' AND not c.verbtype$''gG'' ;
	or b.report=''DATOB'' and not c.verbtype$''d''; 
	or b.report=''IO''  AND NOT  c.verbtype$''eT3itGf'' ;
	or b.report=''RETOB'' and c.verbtype<>''t'' ;
	or b.report=''DATOP'' and not c.verbtype$''d'' ;
	or b.report=''MDEST'' and c.verbtype<>''m''); 
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	b.report=''DO'' and not c.verbtype$''tGM'' ;
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	b.report=''GO'' AND not c.verbtype$''gG'' ;
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	b.report=''DATOB'' and not c.verbtype$''d''; 
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	b.report=''IO''  AND NOT  c.verbtype$''eT3itGf'' ;
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	or b.report=''RETOB'' and c.verbtype<>''t'' ;
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	or b.report=''DATOP'' and not c.verbtype$''d'' ;
	into cursor temp1
sele a.lemma,b.report,b.gntnum,c.verbtype from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND ;
	or b.report=''MDEST'' and c.verbtype<>''m''); 
	into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 698, 152, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 699, 153, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 724, 154, N'AND NOT l.verbtype$''ec3'' 
AND NOT a.voic+LEFT(a.lemma,7)$''ADEW    ,PDIDWMI ,ADOKEW  ,PEPITREP''

Here is the set of head verbs for anarthrous infinitival subject:
SELECT a.lemma,a.vt,l.verbtype,a.voic,count(*),MIN(b.gntnum) from gnt a,gnt b,lexemev l where a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.class=''n'' AND b.art='' ''  GROUP BY b.art,a.lemma,a.vt,l.verbtype,a.voic


SELECT b.art,a.lemma,count(*),MIN(b.gntnum) from gnt a,gnt b where a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.class=''n'' GROUP BY b.art,a.lemma into cursor infinsubj


infinitival subjects fall into one of 5 types
1	link: EIMI/GINOMAI
2	active DEW/DOKEW
3	articular
4	EXESTIN/PREPW
5	passive DIDWMI/EPITREPW
SELECT b.art,a.lemma,a.vt,l.verbtype,a.voic,count(*),MIN(b.gntnum) from gnt a,gnt b,lexemev l where a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.class=''n'' GROUP BY b.art,a.lemma,a.vt,l.verbtype,a.voic

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 842, 155, N'This error indicates that NBVM needs to be changed to NBVP or vice versa.

These 2 infinitival purpose reports are correlated in lexemev.report7 with lexemev.verbtype.

report=NBVM goes with verbtype=m
report=NBVP goes with verbtype<>m
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 844, 156, N'This error (after 12Feb13) means that a predtyp=go has occurred with a head verb that is not licensed by verbtype=gG.

predtyp=go must come from verbtype G/g (except the report=PRTVG override)
predtyp=cj/cs/cg (predicate complement)  must not come from active transitive except ISTJMI,DIALEIPW,TELEW.




verbtype=g/G licenses report=GO
SELECT l.verbtype,a.* from gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart AND b.report=''GO '' AND NOT l.verbtype$''gG''

report=GO triggers predtyp=go.
SELECT a.* from gnt a,predtyp2 t WHERE a.predtyp2=t.predtyp2 AND predtyp=''go'' AND NOT gntnum in (sele hdptr FROM gnt WHERE report=''GO'')

By transitivity the conclusion is that verbtype=g/G licenses predtyp=''go''
SELECT a.* from gnt a,predtyp2 t,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart and a.predtyp2=t.predtyp2 AND predtyp=''go'' AND not l.verbtype$''Gg''

*previous sql prior to 12Feb13
sele a.verbtype,b.predtyp,b.* from lexemev a,gnt b where a.lemma=b.lemma AND( b.predtyp=''go'' AND not a.verbtype$''Gg''  and b.report<>''PRTVG'' OR b.voic=''A'' AND b.predtyp$''cj,cs,cg'' AND a.verbtype$''tT'' AND NOT LEFT(b.lemma,8)$''DIALEIPW,ISTJMI  ,TELEW   '') into cursor temp1
comment:
report=PRTVG is genitive all right, but has grel=DO and predtyp=do, not go, so it seems irrelevant.


*attempt to update the old sqlnum=844
sele a.verbtype,b.predtyp2,b.* from lexemev a,gnt b,predtyp2 t where a.lemma=b.lemma AND  b.predtyp2=t.predtyp2 and ( t.predtyp=''go'' AND not a.verbtype$''Gg''  and b.report<>''PRTVG'' OR b.voic=''A'' AND t.predtyp$''cj,cs,cg'' AND a.verbtype$''tT'' AND NOT LEFT(b.lemma,8)$''DIALEIPW,ISTJMI  ,TELEW   '') into cursor temp1

It appears that this sql is so ambitious (beyond the into-title) in the second member (after the OR) that I can hardly follow it any more. I have simplified it to match the advertizement, although it is now probably trivial.




', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 845, 157, N'Theoretically, relations between lemma and report are supposed to be in lemrepsem.dbf, but that system is difficult to maintain, dependent on report and lexeme, and cannot handle complexities like gmorphtag=''A''

*old sql prior to 27Aug12 when linkv was removed in favor of lexical lexemev.verbtype=e
sele * from gnt where class=''P'' AND left(lemma,5)$''EIS  ,PROS ,EPI  ''  AND gmorphtag=''A'' AND fpair=''BV'' AND NOT report$''BPIO ,BP2IO,DATOP,OCB  ,BA   '' and not (report=''B'' and hdptr in (sele gntnum from gnt where linkv$''ev'')) into cursor temp1

sele * from gnt where class=''P'' AND left(lemma,5)$''EIS  ,PROS ,EPI  ''  AND gmorphtag=''A'' AND fpair=''BV'' AND NOT report$''BPIO ,BP2IO,DATOP,OCB  ,BA   '' and not (report=''B'' and hdptr in (sele a.gntnum from gnt a,lexemev l where a.lemma=l.lemma and l.verbtype=''e'')) into cursor temp1

*former sql prior to 21Jul2011 when report=B was allowed for link verbs (allowed, not required)
sele * from gnt where class=''P'' AND left(lemma,5)$''EIS  ,PROS ,EPI  ''  AND gmorphtag=''A'' AND fpair=''BV'' AND NOT report$''BPIO ,BP2IO,DATOP,OCB  ,BA   '' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1254, 158, N'This error indicates that the singular number of the link verb (probably EIMI) has been coded for referencing completion (refcmpl=1) but has the impersonal subject srcptr=9 (indefinite subject). This is the operational definition of an it cleft in GNTGC.
Note that osrcptr=9 does not work because the subject TIS will be translated back to osrcptr=9.
The plural is not the it cleft either because Greek sometimes uses the impersonal they, just like coloquial English.
Note that the completed 
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1311, 159, N'SELECT a.truepass,l.deponent,l.verbtype,a.lemma,b.case,b.art,b.* FROM gnt a,gnt b,lexemev l where a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart;
	AND b.report$''RETOB,DOP  '' ORDER BY a.lemma,b.gntnum2 into cursor all_RETOB_DOP
	
REDOB and DOP have gnt.truepass=P and lexemev.verbtype=t and gnt.case or art.case=A
There are 10/2 lexemes that license them.
DOP has lexemev.deponent=P but RETOB has deponent=blank', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1312, 160, N'*report=RETOBJ is only for verb occurrences that meet all three requirements:
1. passive voice (gnt.voic=P)
2. transitive verbs (lexemev.verbtype=t) This could possibly be weakened/generalized to verbtype1=t.
3. active lexemes (lexemev.lemvoic=A

report=DOP is a related idea for direct objects of transitive deponents


SELECT l.* from lexemev l,gnt a,gnt b WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.report=''RETOB'' AND NOT (a.voic=''P'' AND l.verbtype=''t'' AND lemvoic=''A'') into cursor retob_error

sele l.lemvoic,l.verbtype,a.voic,a.lemma,b.* from gnt a,gnt b,lexemev l where a.voic=''P'' and a.gntnum=b.hdptr AND b.case=''A'' AND a.lemma=l.lemma AND a.lexart=l.lexart and b.dfunc=''S'' and b.report<>''CAL'' and b.report<>''SUBJ'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1333, 161, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1409, 162, N'sqlnum=1409 is a partial converse of sqlnum=701
report=AGNTD is for adverbial dative agents of a true passive verb.
semfunc=AGNTP is used for a PP acting as agent of a true passive verb.
sqlnum=701 requires those two report/semfunc to be used only for true passive
However true passives have many other datives (and especially for report=B)
So sqlnum=701 lists the reports that are licensed to go on a dative of a passive verb, including AGNTP.
But there is no converse for semfunc=AGNTP.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1657, 163, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1662, 164, N'This error means that a dative verb (verbtype=d) takes a declensional dative dependent other than DATOB,
	that is not one of the four authorized exceptions adverbial
	1 CIROB
	2 MEANS
	3 MANNR
	4 CGDAT (a variant of means)
	5 AGNTD
	contrary to general report coding policy with specific exceptions.
Most specifically the dative verb may not take IO/MDEST or other dative adverbials.
3Jan16

SELECT b.acfpair,b.grel,b.report,b.class,l.verbtype,count(*),MIN(b.gntnum) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.case=''D'' AND b.acfpair$''BV,OV'' AND NOT ''FRAG''$b.phras2 GROUP BY b.acfpair,b.grel,b.report,b.class,l.verbtype INTO CURSOR dative_verbtype_correlation

This distribution shows that MDEST is for verbtype=m and DATOB is for verbtype=d and IO is for verbtype<>d
It also shows that verbtype=d does not ever use the common dative temporal or agent or local adverbial BSUBS 
These category differences in syntax help establish verbtype=d as a distinct verb type.
Obviously the dative verb may not have an attracted dative (relative pronoun) since attraction is only for transitive verbs.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1863, 165, N'Adjectival pronouns (class=o) may modify participles adjectivally if
	the the participle is link
Adjectival pronouns (class=o) may be predicate adjectives of a participle if
	the participle is non-link
Link participles do not take predicate adjectival pronouns.
Nonlink participles do not take attributive pronouns.
This sql=1863 means that the wrong conditions are associated with the b.acfpair of the generic dependent of the participle.

SELECT b.acfpair,l.verbtype,COUNT(*) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr AND a.class$''p'' AND b.dfunc=''J'' AND b.class=''o'' GROUP BY b.acfpair,l.verbtype
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1889, 166, N'24Apr19 This error indicates that some lexeme with verbtype=d lacks declensional dependent DATOB. 

1889 is a stricter form of sqlnum=1894
note that is is possible for a dative lexeme (verbtype=t) to lack any actual instance of a declensional accusative object becaues the only DO is finite:

SELECT cnt,l.* FROM lexemev l WHERE verbtype=''d'' AND cnt>0 AND NOT lemma in ;
	(SELECT a.lemma FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''DATOB'' AND b.case=''D'') AND NOT lemma  in ;
	(SELECT a.lemma FROM  gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND b.report=''DATOB'' AND b.case=''D'') ;
	AND NOT lemma in (SELECT a.lemma FROM gnt a,gnt b,gnt r WHERE a.gntnum=b.hdptr AND b.report=''DATOB'' AND b.gntnum=r.hdptr AND r.grel=''A '' AND r.case=''D'');
	INTO CURSOR (into1)
It is probably not now possible for any dative verb to be found that lacks any declensional dative dependent.


former INTO: DATOB_with_ID_or_NOBJ_musthave_verbtype_D 
*Sqlnum=1889 before 24Apr19 back when verbtype was based on a terrible nagging confusion as to whether accusative case transitive included DD and ID and even NC (all of which have rcase=A even though most of the instances lack case).
sele c.grel,a.lemma,l.verbtype,b.* from gnt a,gnt b,lexemev l,gnt c where a.gntnum=b.hdptr and a.gntnum=c.hdptr AND a.lemma=l.lemma AND a.lexart=l.lexart AND not l.verbtype$''D'' AND b.report=''DATOB'' and c.grel$''ID   ,NC   ''into cursor (into1)

The fact is that the DATOB verbs never take DO (although the GO verbs  do) and most transitive verbtypes take ID or NOGJ (not discriminating).
Therefore the verbtype=D was eliminated and those verbs (which sometimes take DATOB and sometimes take ID and NOBJ) were all combined into one verbtype=d.

13Dec18
This error indicates that some  verb takes both grel=DATOB and grel=ID/NOBJ but is not coded properly as lexemev.verbtype=D.
Fix it by changing verbtype to D.
The reason that a special verbtype=D is required above and beyond verbtype=d
	is that the verb must also license ID/NOBJ dependents as well as DATOB dependents.
	
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1939, 167, N'This error indicates that some transitive verb (verbtype=t) lacks any instance of dependent with grel=DO.

SELECT disctyp1,* FROM lexemev WHERE verbtype=''t'' AND cnt>0 AND NOT lemma+lexart in ;
	(SELECT a.lemma+a.lexart FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND b.grel=''DO'');
	AND NOT lemma+lexart in ;
	(SELECT a.lemma+a.lexart FROM gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND b.grel=''DO'');
	AND NOT lemma+lexart in ;
	(SELECT a.lemma+a.lexart FROM gnt a,gnt b,otherels c WHERE c.othereltyp=''E'' AND a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND b.grel=''DO'')
locate FOR lemma=''DIASEIW             1F    ''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1946, 168, N'17May18 during a verbtype review project.

This error indicates that a noncase transitive verb (verbtype=fnh) takes an adverbial infinitive (grel=NB)
	contrary to the requirements of those verb types.
Discourse control verbs also reject adverbial infinitives.
Note that exceptionmally ISCUW with verbtype=H (noncase transitive unitary helping verb with adverbial infinitive)
has two constructions, transitive unitary taking PERFN only infinitives (default) and 2.) intransitive meaning "is good for" MT 5:13.
Many transitive verbs are used without explicit objects, but ISCUW is the only one that has both transitive and intransitive constructions.
It is the only crossover verb with verbtype=H.
Normally verb type is defined primarily by the type of object that the verb takes (including class, case and discourse status).
However in this case, the rejection of adverbial infinitives is also part of the definition.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (55, 1948, 169, N'17May19
This error indicates that a non case transitive verb (verbtype=tTgGd) takes a case object (acfpair=OV and case>'' '')
Part of the verbtype project with gvd.dbf
(see verbtype which classifies head verbs according to the types of objects they may take/govern)
5 of the 14 verbtypes are case transitive.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (56, 191, 170, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (56, 1314, 171, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (56, 1317, 172, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (56, 1878, 173, N'20Nov11 (introducing lexemev.bitranslem)
This error indicates that some verb has two non-coordinated transitive objects (acfpair=OV and grel<>IO), 
	thereby meeting the definition of a bitransitive verb,
	but the verb is not licenced by lexemev.bitranslem=.T. as one of the 32 bitransitive verbs.
A transitive object is acfpair=''OV'' and grel<>IO.
Normally all transitive objects are coordinated, and  it is possible for the conjuncts to have different transitive object reports (see mixed report.kairep).
Most transitive verbs are monotransitive. They only take one transitive object or coordinated set of transitive objects.
However, there are 32 bitransitive verbs with lexemev.bitrans=.T.
They are all in hlemrepsem.
SELECT * FROM lexemev WHERE bitranslem AND NOT lemma in (SELECT lemma FROM hlemrepsem where report$''ID   ,IDN  ,DO1  ,DOSUN,GO   ,DATOB'')
(However this is not too meaningful since the 32 are burried in more than 200 head verbs)
These bitransitive verbs may take more than one uncoordinated transitive object (with more than one report).
7 of the 32 bitransitive verbs are simple, listed under hlemrepsem.report=DO1.
Most of the rest are some combo of infinitive and DO like DOSID, DOAID, DOSUN, DATOB.

SELECT a.report,b.report as btreport,COUNT(*) FROM gnt a,gnt b,report r ;
	WHERE a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<>b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY r.roword3,a.report,b.report INTO CURSOR bitrans_reports
*26

SELECT v.lemma,a.report,b.report as btreport,COUNT(*) FROM gnt v,gnt a,gnt b,report r ;
	WHERE v.gntnum=a.hdptr and ;
	a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY v.lemma,r.roword3,a.report,b.report;
	INTO CURSOR bitrans_lem

SELECT v.lemma,a.report,b.report as btreport,COUNT(*) FROM gnt v,gnt a,gnt b,report r ;
	WHERE v.gntnum=a.hdptr and ;
	a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<>b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY r.roword3,a.report,b.report ;
	GROUP BY v.lemma,a.report,b.report INTO CURSOR bitrans_lem
	





SELECT l.bitranslem,a.lemma,b.report,c.report,b.gntnum,c.gntnum,b.hdptr,c.hdptr,b.kaigrp,c.kaigrp FROM gnt a ;
	inner join lexemev l on a.lemma=l.lemma;
	inner join gnt b on a.gntnum=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' ;
	inner join gnt c on  a.gntnum=c.hdptr AND c.acfpair=''OV'' AND c.grel<>''IO'' AND b.report<>c.report AND (b.kaigrp=0 OR b.kaigrp<>c.kaigrp) ;
	left outer join bitrans t on t.report=b.report and t.btreport=c.report;
	where not isnul(t.report)
	
SELECT a.lemma,b.report,c.report,b.gntnum,c.gntnum,b.hdptr,c.hdptr,b.kaigrp,c.kaigrp FROM gnt a ;
	inner join lexemev l on a.lemma=l.lemma;
	inner join gnt b on a.gntnum=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' ;
	inner join gnt c on  a.gntnum=c.hdptr AND c.acfpair=''OV'' AND c.grel<>''IO'' AND b.report<>c.report AND (b.kaigrp=0 OR b.kaigrp<>c.kaigrp) ;
	left outer join bitrans t on t.report=b.report and t.btreport=c.report;
	where not isnul(t.report)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (56, 1881, 174, N'1Aug19
This error indicates that two distinct transitive objects of the same head verb are not licensed by bitrans_reports.
verbs have a maximum of 2 different transitive object reports.



*former sqlnum=1881 before it was widened to include coordinated objects
SELECT b.report,a.* FROM gnt  a  INNER JOIN gnt b ON a.hdptr=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' AND (b.kaigrp=0 OR b.kaigrp<>a.kaigrp) LEFT OUTER JOIN bitrans_reports r ON a.report=r.report AND b.report=r.btreport WHERE a.hdptr>0 AND a.acfpair=''OV'' AND  a.grel<>''IO'' AND a.report<>b.report AND ISNULL(r.report) into cursor (into1)



This error indicates that some verb has a new pair of uncoordinated transitive objects that is not licensed by bitrans_reports.dbf
21Nov18


SELECT b.report,a.* FROM gnt  a  INNER JOIN gnt b ON a.hdptr=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' AND (b.kaigrp=0 OR b.kaigrp<>a.kaigrp) ;
	LEFT OUTER JOIN bitrans_reports r ON a.report=r.report AND b.report=r.btreport;
	WHERE a.hdptr>0 AND a.acfpair=''OV'' AND  a.grel<>''IO'' AND a.report<>b.report AND ISNULL(r.report)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (56, 1985, 175, N'Transitive objects are acfpair=OV and grel<>IO.
The rule is that each verb permits a maximum of 2 distinct dependent transitive object reports, whether coordinated or not.
Bitransitive verbs (bitrans_reports.dbf) include grel=IO, even though it is not transitive, but not plain report=DO.

This error indicates that some verb takes 3 or more transitive object reports.
The purpose of this sqlnum=1985 is to simplify the complexity transitive object reports to 2
	and thus simplify bigrans_reports.dbf.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (61, 1593, 176, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (62, 685, 177, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (63, 1531, 178, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (63, 2004, 179, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (66, 465, 180, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (66, 1929, 181, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (66, 1930, 182, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (66, 1931, 183, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 4, 184, N'this error indicates that two conjuncts of the same coordinate construction (according to kaigrp and dfunc) are not siblings with the same head.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 6, 185, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 12, 186, N'This error indicates that the coordinate (kaigrp<0) lacks its own coordinating conjunction but also lacks the mark for asyndeton.

15Dec09 this constraint is now of marginal value since asynd is autopopulated by syntxsql1.prg
*every non-initial coordinate constructions member should be asyndeton or have an inferior conjunction
(this only checks for kaityp<>asyndeton with no subordinate conjunction)
the other possibility is unlikely
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 13, 187, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 16, 188, N'subordinate of kaigrp member must report to proximal member 
This is true even if the subordinate is not shared.
(It cannot cross)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 147, 189, N'
Conditions:
1. two regular members of the same kaigrp (a,c) with another regular kaigroup member between them (b)
a.kaigrp>0 AND b.kaigrp>0 AND a.kaityp$''a '' AND b.kaityp$''a '' AND c.kaityp$''a ''  AND a.kaigrp=c.kaigrp AND a.period2=b.period2 AND a.gntnum2<b.gntnum2 AND b.gntnum2<c.gntnum2  AND a.kaigrp<>b.kaigrp

Prohibited result:
2. the report and gramclas of the 2 kaigrp are the same
 AND a.report=b.report  AND a.gramclas=b.gramclas 
 
 former sql (Aug 08)
 sele a.gntnum from gnt a, gnt b, gnt c where a.kaigrp>0 AND b.kaigrp>0 AND a.kaityp$''a '' AND b.kaityp$''a '' AND c.kaityp$''a ''  AND a.kaigrp=c.kaigrp AND a.period=b.period AND a.report=b.report  AND a.class=b.class AND a.gntnum2<b.gntnum2 AND b.gntnum2<c.gntnum2  AND a.kaigrp<>b.kaigrp and not ''m''$b.excode into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 182, 190, N'This error indicates that conjuncts have different cases, even though conjunct function should be uniform and case reflects function.
There are four exceptions
	report=VOC/VOCN (vocative)
	report=PNS/PGP (predicate substantival)
	report=GNABS/CIR (adverbial participle)
(grel=BOTH/K are conjunctions, not conjuncts)
Also adjustment is made for caseder<>case because that is a different error which is already classified elsewhere)


12Nov09 this sqlnum was restructured in the recalibration project to remove the group and to put excode in the return row.


***sqlnum=182 prior to 22Sep15 when the deviations were classified and removed from exapproved.
sele b.bkchapvers,a.kaigrp,a.gntnum,b.gntnum from gnt a,gnt b where a.kaigrp>0 AND a.kaigrp=b.kaigrp AND not a.grel$''K    ,BOTH ,'' and not b.grel$''K    ,BOTH ,'' AND a.case>'' '' AND b.case>'' '' AND a.case<>b.case into cursor temp1
******old sql
sele kaigrp from gnt where kaigrp>0 and report>'' '' AND kaityp$''a '' and case>'' '' and not ''c''$excode group by kaigrp having count(distinct case)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 205, 191, N'The constraint depends on keeping gnt.senp up to date by running discrptr.prg after adding new sentences.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 305, 192, N'The head (=conjunct) of a coordinating conjunction needs the same coordinating construction (group) number as the conjunction.

Start with a coordinating conjunction (b): b.kaityp=k (and b.kaigrp>0).
Look at its conjunct (a):  a.gntnum=b.hdptr
Then they need the same coordinate construction number: a.kaigrp=b.kaigrp
 
 11Sep08
 It is kind of incredible that at this late date there are still elementry problems to detect and fix in the simple basic kaigrp.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 431, 193, N'This error indicates that some conjunction in the coordinate construction with grel=K precedes the initial conjunct.
Normally this is a special case of the requirement that all conjunctions with grel=K follow their head except enclitics TE and DE.
SELECT b.word,a.* from gnt a,gnt b WHERE a.gntnum<>a.kaigrp AND a.gntnum=b.hdptr AND b.grel=''K '' AND NOT LEFT(b.lemma,3)$''TE ,DE '' AND a.gntnum2<b.gntnum2
But this specific constraint is unnecessary since it is subsumed under report.ord.

If the word/row has kaityp=b, then its gntnum2 precedes the gntnum2 of the kaigrp row (first conjunct).
But if kaityp=k, then the gntnum2 follows the gntnum2 of the kaigrp row
	even though it precedes its own conjunct
	because it is between the first conjunct and its own conjunct.
(22Sep09 no exceptions) The exceptions are the negative elliptical conjunctions,
	which need an opening part.
But the first conjunction of the OUTE-OUTE, TE-TE, EITE-EITE, KAI-KAI precedes the first conjunct (and therefore the kaigrp)
22Sep09
I removed NONLY, OPPOS, MEN
former sql
sele b.kaityp,a.* from gnt a, gnt b where a.report2<>''NONLY'' AND a.phras2<>''MEN'' AND a.kaityp=''k'' AND NOT a.report$''OPPOS,EIMJ '' AND a.kaigrp>0 AND a.gntnum2<b.gntnum2 AND a.kaigrp=b.gntnum into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 432, 194, N'OUTE,MJTE,J,MJTE,EITE,KAI are the normal BOTH conjunctions (head=first conjunct) (kaityp=b)
Normally first conjuncts of a kaigrp have no conjunctive dependent.
They are repeated/paired by the same lemma later in the conjunction (kaityp=k) function as a real connector.
WS-KAI, TE-KAI, JTOI-J are exceptional non-similar pairs

Although OUTE-OUTE and MJTE-MJTE occur,
OUDE-OUDE and MJDE-MJDE do not (OU-OUDE, MJ-MEDE occur instead, but the OU and MJ are typically not part of the kaigrp because they are main)
DE-DE does not occur, although KAI-KAI occassionally does.

SELECT a.grel,b.grel,a.lemma,b.lemma,count(*) FROM gnt a,gnt b WHERE a.report=''BOTH'' AND a.kaigrp=b.kaigrp AND b.report<>''BOTH'' AND a.kaigrp>0 AND b.dfunc=''C'' GROUP BY a.grel,b.grel,a.lemma,b.lemma

The most common both-and pair is TE-KAI followed by KAI-KAI, OUTE-OUTE, EITE-EITE.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 433, 195, N'report=BOTH points to head = first conjunct in the kaigrp
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 470, 196, N'26Aug09 the kaityp=''r'' was removed and replace with the THANJ/B/F system (see report.dbf)
This sqlnum was formerly part of sqlnum=431
31Aug09 kaityp=n was added for the negative word that facilitates EIMI but whose dfunc<>''C''

sele * from gnt where hdptr=kaigrp AND kaigrp>0 AND NOT kaityp=''r'' AND NOT report$''OPPOS,EIMJ ,BOTH '' AND NOT phras2=''MEN '' AND NOT report2=''NONLY'' into cursor temp1

22Sep09 NONLY was removed from the exceptions and eliminated from the whole system, replaced by NECB construction.
sele * from gnt where hdptr=kaigrp AND kaigrp>0 AND NOT report$''OPPOS,EIMJ ,BOTH '' AND NOT phras2=''MEN '' AND NOT report2=''NONLY'' and not kaityp=''n'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 497, 197, N'This error indicates that coordinates lack the same dfunc=S/J/B 
	and the exception is not acfpair=PV/RV  (substantival and adjectival predicate complements mixing together)
	(technically the exceptions are confined to kairep$''OC   ,PAJ  ,PCJP ,PNJ  '' ; see sqlnum=706) see codpolnum=80
	
Jun11 allowable for predicate accusatives of all types to mix, They have a kind of nomen funciton, a mixture of substantival and adjectival.
Apr10 It is allowable for predicate nominatives of all types (fpair=SV/JV) to mix.
Sep09 this sqlnum=497 was split off from sqlnum=5 for easier error detection.
sqlnum=497 and sqlnum=706 are mostly overlapping but 497 is the human policy level while 706 is the better technical sql enforced upstream at the report level.

sql prior to 26Feb13
sele a.acfpair,b.acfpair,a.dfunc,b.dfunc,b.* from gnt a,gnt b where a.kaigrp>0 AND a.kaigrp=b.kaigrp AND a.dfunc<>''C'' AND b.dfunc<>''C'' AND NOT LEFT(b.report,3)$''PNJ,PAJ''AND a.gntnum<>b.gntnum AND a.dfunc>b.dfunc into cursor temp1

sele a.acfpair,b.acfpair,a.dfunc,b.dfunc,b.* from gnt a,gnt b where a.kaigrp>0 AND a.kaigrp=b.kaigrp AND a.dfunc<>''C'' AND b.dfunc<>''C'' AND  a.gntnum<>b.gntnum AND a.dfunc>b.dfunc into cursor temp1

*11Nov11 this was the previous sql: (it was replaced when report=K was broken by hfunc and unspecified hfunc=x was eliminated.
sele a.bkchapvers,a.gntnum,b.gntnum,r.fpair,s.fpair from gnt a,gnt b,report r,report s where a.kaigrp>0 AND a.kaigrp=b.kaigrp AND a.report=r.report AND b.report=s.report AND a.period=b.period AND NOT ''IFRAG''$a.phras2+b.phras2 AND not a.report$''K    ,BOTH ,'' AND not b.report$''K    ,BOTH ,'' AND r.fpair<s.fpair and r.fpair+s.fpair+s.report<>''JVSVPN'' AND r.fpair<s.fpair and r.fpair+s.fpair+s.report<>''JVSVPA'' into cursor temp1


12Nov09 this sqlnum=497 was completely restructured in the exception recalibration project to make it return the actual exception row.

*sql prior to 12Aug10 when bk was removed and period was absolutized
sele a.bkchapvers,a.gntnum,b.gntnum,r.fpair,s.fpair from gnt a,gnt b,report r,report s where a.kaigrp>0 AND a.kaigrp=b.kaigrp AND a.report=r.report AND b.report=s.report AND a.bk=b.bk AND a.period=b.period AND NOT ''IFRAG''$a.phras2+b.phras2 AND not a.report$''K    ,BOTH ,'' AND not b.report$''K    ,BOTH ,'' AND r.fpair<s.fpair and r.fpair+s.fpair+s.report<>''JVSVPN'' into cursor temp1


1Jul10 previous sql
sele a.bkchapvers,a.gntnum,b.gntnum,r.fpair,s.fpair from gnt a,gnt b,report r,report s where a.kaigrp>0 AND a.kaigrp=b.kaigrp AND a.report=r.report AND b.report=s.report AND a.bk=b.bk AND a.period=b.period AND NOT ''IFRAG''$a.phras2+b.phras2 AND not a.report$''K    ,BOTH ,'' AND not b.report$''K    ,BOTH ,'' AND r.fpair<s.fpair and r.fpair+s.fpair+s.report<>''1RPN'' into cursor temp1

21Apr10 the exception is that fpair=JV+SV (predicate nominative) can mix.
******old sql
sele kaigrp from gnt a,report b where a.kaigrp>0 and a.report=b.report and INLIST(kaityp,'' '',''a'') AND NOT ''K''$excode and phras2<>''IFRAG'' group by kaigrp having count(distinct b.fpair)>1 into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 837, 198, N'If kaigrpreq=K is coded for a single member of a construction,  then the full set of cnstnum=100 conjuncts and conjunctions must be in every cnstgrp of that construction. It is all or nothing.

*test for sqlnum=837
SELECT b.kaigrpreq,d.gntnum,c.* from cnstmast a ;
	INNER JOIN cnstpmast b ON a.cnstnum<>100 AND a.kaigrpfull=''K'' AND b.kaigrpreq=''K'' AND b.cnstnum=a.cnstnum ;
	INNER JOIN cnstpart5 c ON  a.cnstnum=c.cnstnum  AND b.cnstpart=c.cnstpart;
	INNER JOIN cnstpart5 d ON d.cnstnum=100 AND c.gntnum=d.gntnum;
	INNER JOIN cnstpart5 e ON e.cnstnum=100 AND d.cnstgrp=e.cnstgrp AND c.gntnum<>e.gntnum;
	LEFT OUTER JOIN cnstpart5 f ON f.gntnum=e.gntnum AND c.cnstnum=f.cnstnum and f.cnstgrp=c.cnstgrp;
	where ISNULL(f.gntnum)
	
RETURN

c=the original b.kaigrpreq=K gntnum 
d=100 with the same gntnum as c
e=100 a different conjunct/coununction in same 100 kaigrp as d
e=a second member/gntnum of the c cnstnum/cnstgrp whose gntnum is the same as the second member of the 100 kaigrp
(Note that the cnstgrp=kaigrp for 100, but may not for the kaigrpfull=K construction.)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 981, 199, N'*prior sql before 29Sep13
sele a.gntnum,x.mnrec2,x.mxrec2,y.mnrec2,y.mxrec2 from cnstpart5 a,cnstpart5 b,gnt u,gnt v,strucstats x,strucstats y where a.cnstnum=100 AND b.cnstnum=100 AND a.cnstgrp=b.cnstgrp AND a.cnstpart2+1=b.cnstpart2 AND a.cnstpart<>''K'' AND b.cnstpart<>''K'' AND a.gntnum=u.gntnum AND u.gntnum2=x.gntnum2 AND b.gntnum=v.gntnum AND v.gntnum2=y.gntnum2 AND x.mxrec2>y.mnrec2 into cursor temp1
Technically there is nothing wrong with it, but the constructions are one step removed from the hierpair in derivation. Hierpair is closer to the original syntxsql2.prg.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 1347, 200, N'This error means that the same kaigrp has been coded on a complement and an adjunct.
Report.kairep is supposed to prevent this cross-over from happening, but kairep could have errors, so this constraint is supposed to be moot. (see sqllnum=1345 for the newly written law of kairep.) But an error in kairep from the beginning of kairep until 21Feb13 did actually allow this very error to happen in AC26:20 and a few other places.  So this law of separation between complements and adjuncts (sqlnum=1347) bypasses the law of kairep and goes straight to the definition of adjunct conjunct (acdfunc.ac).

The law of absolute separation between complements and adjuncts (sqlnum=1347)
Sqlnum=1347 is the basic distribution evidence from coordination statistics that the Greek NT writers strictly differentiated between complements and adjuncts functionally (syntactically), and that this distinction is not a mere figment of the modern grammarian''s imagination.

The basic issue at stake is that distribution evidence from coordination prohibits adjuncts and complements from being coordinated, even where the adjunct and complement IO are semantically equivalent. This shows that the greeks treated these functions differently, even when the classes were the same (the adverbial noun cannot be coordinated with the substantival noun). This absolute statistical rule over vast numbers of coordinate constructions helps establish the evidentiary basis for the grammatical classification of adjuncts as functionally different from complements.
A test case for this law is Acts 26:20 wich appears to violate the law in the Alexandrian NU text where locative CWRAN appears to be coordinated with the IO EQNESIN. Instead of accepting that as evidence for a crossover, GNTGC has decided to accept the overwhelming evidence prohibiting the coordination of complements and adjuncts as evidence against the originality of the rare exceptional texts that omit EIS.

There are currently 2159 coordinate constructions, and not a one of them mixes adjuncts with complements.
SELECT DISTINCT kaigrp FROM gnt WHERE kaigrp>0
Statistics are inductive rather than absolute and it is not strictly illogical to claim that the crossover happens in AC26:20 exceptionally, but it is unreasonable. The fact that the alleged crossover is only supported by a few Egyptian manuscripts of copyists who were known shortners and rejected by all Byzantine manuscripts suggests that textual corruption is a more probable explanation. Those texts were so unfaithful to their original that NU only accepts an average of less than 20 words in a row as original from any of them. If there is one exception in 2156 samples and the one has a suspicious probable alternative explanation (textual error), then the natural objective response is to attribute the result to error rather than to exception. It is like the books where the author reports coming back from actually seeing hell. Either Jesus was wrong when he described the great gulf in the parable of Lazarus or this is only someone''s vision. Some will still believe that the seeing was actual, but not the wise ones.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 1625, 201, N'This error indicates that two or more types of interrogative main clause types were mixed, contrary to policy which strictly forbids such coding.
This sql was split off from sqlnum=456 30Oct15.
That sql now says that declarative main clauses seldom mix with interrogative types.
However, imperative main clause types may mix with other ', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 1626, 202, N'This error indicates that an imperative main clause type has been mixed in the same coordinate construction with an interrogative or exclamatory clause type contrary to absolute coding policy.

GNTGC policy with respect to mixing main clause or fragment type in the same coordinate construction

The following type of mixing never allowed
1. imperative with interrogative or exclamatory (mx, mq). But md, mr are permitted occasionally.
2. two different types of interrogative (simple interrogative, rhetorical, exclamatory) (qr, qx, rx)
The following type of mixing is irregular (exceptional) and noted in exapprovedex.
3. declarative seldom mixes with interrogative types (dx,dr,dq) 

', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 1761, 203, N'This error indicates that some lexeme has been made a syndeton member (conjunct) of a coordinate construction (i.e. it has a proximal or distal coordinating conjunction) but the coordinating conjunction lexeme is not licensed by lexeme.conjtyp to serve that function.
Either the conjunct  with asynd=S is not a conjunct or does not have a coordinating conjunction (grel=K or BOTH) or the coordinating conjunction it has is not properly licensed.
 ', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (68, 2009, 204, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 704, 205, N'report.kairep=blank is the signal that this report is not licenced to serve conjuncts
Note that to some extent this is a real licensing (guarding the door preventing such reports from serving as conjuncts)
	and to some extent it is only fortuitous
		where blank just means that this report does not happen to apply to any conjunct in the NT corpus.

sqlnum=704,705 are converse,
	making report.kairep and gnt.kaigrp depend on eachother.
*5Nov18 former sqlnum=704 was retarded
sele * from report where kairep>'' '' AND (dfunc=''C'' or NOT report in (sele report FROM gnt WHERE kaigrp>0)) into cursor (into1)
14Jun10 report.kaigrp was made into a weeded licencing condition of kaigrp in gnt.dbf
	in addition to its profound main original function of enforcing uniformity of types on conjuncts.
	Why do I use the hyperboly profound? Uniformity of conjuncts is one of the most important rules in syntax.
	Coordination is a MAJOR disruptor of hierarchy, which underlies all inflectional syntax.
	And so coordination needs to be constrained MOST rigorously.

	', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 705, 206, N'This error in report.dbf means that the report exists on some conjunct in gnt but the report.report row itself lacks kairep.
The usual fix it to replicate the report in report.kairep because the kairep should be as narrow as necessary.

kaigrp is for 
	coordinating conjunctions (report=K/BOTH) (dfunc=C)
	conjuncts (report.kairep>'' '') licenced reports (dfunc<>C)


Old into name prior to 21Feb13:
only_conjuncts_with_both_kairep_and_k_have_kaigrp 
new name: nonconjunct_report_with_kaigrp_needs_kairep
alternate form
sele * from report where kairep='' '' and dfunc<>''C'' AND report in (sele report FROM gnt WHERE kaigrp>0) into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 706, 207, N'*updated 8Jan16
This error indicates that acfpair (equivalent to dfunc) are mixed, not all the same for coordinates other than the four licensed exceptions.
Note that these four kairep (sets of reports licensed to be coordinated) belong to two acfpair RV/PV, 
	but those acfpair actually contain 14 kairep and the other 10 kairep are never actually mixed in practice 
	(although I do not know if that is a rule or an accident  except that PERIF should not be mixed and probably not CALL).
Note that sqlnum=497 and sqlnum=706 are very similar except:
	1. sqlnum=706 enforces the policy (codpolnum=80) at the report level, whereas sqlnum=497 enforces it at the human level at coordinates in gnt.
	2. sqlnum=706 enforces the policy for a more restricted set of exceptions that is better (makes the enforcement broader), but less humanly comprehensible.
Consequently, the human policy (codpolnum=80) is stated in general human terms, but the technical policy is more targeted but harder to express.
Therefore, it is reasonable to keep both sqlnum even though they overlap mostly, since each has its strength.
The 14 kairep in the two acfpair, 10 of which are not actually involved in the mixed-dfunc exception.
	SELECT kairep,count(*) FROM report WHERE acfpair$''RV,PV'' GROUP BY kairep
The reports in the exempted kairep
	SELECT kairep,acfpair,* from report WHERE kairep$''OC   ,PAJ  ,PCJP ,PNJ  '' ORDER BY kairep,acfpair




*former sql before 8Jan16 which enforsed same acfpair instead of same dfunc, which seemed more specific and targeted; very small modification for understanding, not logic
	but was not because head component function must be the same anyway because hdptr of coordinates all point to the same head.
	The change made sqlnum=706 more compatible with sqlnum=497.
sele kairep,count(*),min(fpair),max(fpair) from report where not kairep$''     ,OC   ,PAJ  ,PCJP ,PNJ  '' group by kairep having count(distinct acfpair)>1 into cursor temp1

kairep=PA or PN may have either fpair=SV,JV   (PAJ/PAS, PNJ/PJS may mix in same kaigrp)
But no other kairpe may have two different fpair/dfunc



*former sql prior to 26Feb13
sele kairep,count(*),min(fpair),max(fpair) from report where not LEFT(kairep,2 )$''PA,PN,  ,OC '' group by kairep having count(distinct acfpair)>1 into cursor temp1

*former sql prior to 21Feb13
sele kairep,count(*),min(fpair),max(fpair) from report where not LEFT(kairep,3 )$''PA ,PN ,   ,OC   ,PNS  '' group by kairep having count(distinct fpair)>1 into cursor temp1

This sql enforces kairep itself. There is some confusion over what constraint is hereby relaxed. There is no relaxing of the basic law of kairep (sqlnum=1345). But this sqlnum=706 is one relaxation of the 1-acfpair-rule for the CONSTRUCTION of kairep itself in report, the rules for creating it. 
If possible, kairep does not cross report boundaries. Next, if possible, kairep does not often cross grel boundaries. Finally, kairep does not cross acfpair boundaries at all except for the predicate complments (grel=PN,PA,OC). Predicate complements are more primative functions than the regular 6 functions. They do not differentiate between substantival and adjectival, just as the ancient Thrax classes did not distinguish between these two classes of the nomen. In practice, this means that adjectival and substantival predicate complements can be mixed indiscriminately in coordinate constructions, whereas no other kairep crosses acfpair (see sqlnum=706). We may say "a black and white house" but we may not say "John''s and black house, even though both are substantivizing modifiers of the noun. They do not coordinate. But we may say "the house is both black and John''s" or "he was  rebellious and a complainer", because they coordinate, although we might avoid such a construction.

', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 707, 208, N'If report.kairep>'' '' and report.kairep<>report.report, then there must be some multireport kaigroup in which that report occurs, (which also contains a kai sib with a different report, i.e. multireport kaigrp)

Otherwise, if all kaigrp containing this report are mono-report kaigrp, then kairep must equal report.
Note that multireport kaigrp may also contain report with kairep=report. But those are the lead report in the multireport kaigrp.
kairep=report does not mean monoreport, e.g. report=B. it is a superset of monoreport.
monoreport is an attribute of the report, not the kaigrp.
the monoreport report must have every kaigrp as monoreport.
It is possible to have a particular monoreport kaigrp that is still not monoreport as a report.

This sql helps enforce the policy of maximizing occurrances of the kairep=report  and minimizing the use of kairep<>report.

to find the monoreport report:
sele * from report where kairep>'' '' AND report=kairep AND not report in (sele a.report FROM gnt a,gnt b WHERE a.kaigrp>0 AND a.kaigrp=b.kaigrp AND b.dfunc<>''C'' and a.dfunc<>''C'' AND a.report<>b.report) into cursor temp1

to find the multireport report with kairep=report
sele * from report where kairep>'' '' AND report=kairep AND report in (sele a.report FROM gnt a,gnt b WHERE a.kaigrp>0 AND a.kaigrp=b.kaigrp AND b.dfunc<>''C'' and a.dfunc<>''C'' AND a.report<>b.report) into cursor temp1

*search for the different report from a kai sib:
SELECT a.report FROM gnt a,gnt b WHERE a.kaigrp>0 AND b.kaigrp=a.kaigrp AND b.report=''NBVM '' AND a.report<>''NBVM '' AND NOT a.report$''K    ,BOTH ''
*if this search is empty, the kairep can be set to report', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 710, 209, N'KAIREP should never be combined (GREPORT should be combined)
Maximize the numbr of different KAIREP. Minimize the number of GREPORT.
Minimized the scope of each KAIREP. Maximize the scope of each GREPORT.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 1345, 210, N'

On 21Feb13 the fundamental law of kairep was formulated as a simple sql for the first time (or it had been erased) in syntxsql.dbf after all these years, and yielded five errors. Both the fact that it did not then exist (and had been assumed all along because that was its purpose) and the fact that its hit list was so tiny are just too wierd as Tarpley would say. Colnam.comment for colnam.colnam=''KAIREP'' states plainly that "each real member of a coordinate constructions (same kaigrp) must have the same KAIREP". Was the constraint long in force and then destroyed from syntxsql.dbf relatively recently? Was it working on the intuitive honor system? Was there a mysterious inner working of the existing sql''s that almost enforced it?



kaigrp	kairep
61706 PG-PNS
92523 B-IO
111699 B-PG
124760 B-CIRE
130420 PAJ-PAS this one is a mixed PAJ-PAS whopper that seems to have escaped the PNJ-PNS merger.

The sqlnum with kairep all have empty(exgntnum1) and hence are absolute rules.
640,704,705,706,707,710,1345


', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (69, 1891, 211, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 151, 212, N'ordinairily, kaigrp members must have the same report.
in this case, they need the same phras

rule: code the 8 on the higher clause MCLAU<QCLAU<RCLAU<SCLAU

*this group sql was replaced 10Nov09 in the exception recalibration project
sele kaigrp from gnt where kaigrp>0 AND  kaityp$''a '' AND ''CLAU''$claustyp and not ''8''$excode group by kaigrp having count(distinct claustyp)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 178, 213, N'Substantival and adverbial relative clauses are indefinite
But adjectival relative clauses (JR/EPEX) are definite (having antecedents).
Occasionally, the adjectival relative clause will have an adjectival relative pronoun, which points instead to an internal noun.


This error indicates that the srcptr of the relative pronoun does not equal the hdptr of the head verb of the attributive matrix relative clause (report=JR), as it should do.


a.antpt=b.hdptr for a.relative/interrogative pronoun where b.row=RCLAU (related via a.rptr=b.gntnum)
		(the antptr of the relative pronoun points to the antecedent word that the hdptr of the relative clause verb points to)



sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and b.report=c.report AND c.dfunc=''J'' and a.antpt<>b.hdptr;
	into cursor temp1
	
sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and b.report=c.report AND c.dfunc<>''J'' and a.antpt<>b.hdptr;
	into cursor temp1

sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and a.report=c.report AND c.dfunc=''J'' and a.antpt<>b.hdptr;
	into cursor temp1
sele a.gntnum,a.report,a.claustyp,a.phras2,a.kaigrp,b.report,b.claustyp,b.phras2 from gnt a,gnt b,report c ;
	where a.gntnum=b.rptr and b.claustyp$''RCLAU,QCLAU'' and a.report=c.report AND c.dfunc=''J'' and a.antpt<>a.hdptr;
	into cursor temp1
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 250, 214, N'Ordinarily anarthrous participles may not serve as PNS.
However, if they are in a coordinate construction with other obvious PNS, they may be PNS-Q exceptionally.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 270, 215, N'Each headowrd has at most one pronomial modifier.

*former sql (10Nov09 I changed it to allow ETEROS without exception, and to regularize it for the recalibration.
sele a.gntnum from gnt a,gnt b where a.gntnum=b.hdptr AND b.dfunc=''J'' AND (b.kaigrp=0 OR b.kaigrp=b.gntnum) AND b.class=''o'' and not ''Z''$b.excode group by a.gntnum having count(*)>1 into cursor temp1

*here is another version.
SELECT a.gntnum,a.lemma,b.gntnum,b.lemma FROM gnt a,gnt b WHERE a.hdptr>0 AND a.hdptr=b.hdptr AND a.gntnum<b.gntnum AND a.report=''J'' AND b.report=''J'' AND a.class=''o'' AND b.class=''o'' AND (b.kaigrp=0 OR b.kaigrp=b.gntnum) AND b.lemma<>''ETEROS ''


The two exceptions are:
AUTO TOUTO
TIS ETERA
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 366, 216, N'gender concord of predicate nominative adjectives and circumstantial/periphrastic participles with their (often coordinated mixed gender) sibling hedwords (subjects)
This sqlnum=366 complements sqlnum=55 (mixed_gender) where the subjects all have the same gender.

I only found one 3-gender subject with predicate nominatives or circumstantial participles.
Old rule: If the mixed-gender subject has F-N, the gender of the the predicate participle is N. Otherwise, it is M
New rule: if any nominative subject conjunct is masculine, all circumstantial/periphrastic participles and predicate adjectives must be masculine.

**********9May09 I reviewed the dominance rules: M over NF is solid. N over F is not. So I changed the sql to validate only masculine.
***14Aug09 I found an exception LK23:29 where the masculine breast has a natural feminine gender in this context

SELECT b.bkchapvers,a.word,b.word,a.report,b.report,b.gntnum,a.gend,b.gend,a.excode,b.excode,b.distldep,a.kaigrp FROM gnt a,gnt b,corresp c,corresp d ;
	WHERE a.gntnum=c.subgntnum AND b.gntnum=d.subgntnum AND c.gntnum=d.gntnum;
	AND a.report=''SUBJ'' and a.case=''N'' AND b.case=''N'' and b.gend>'' '' and b.report<>''SUBJ'';
	AND a.gend=''M'' and b.gend$''FN'' AND (b.class=''p'' or b.dfunc=''J'') INTO CURSOR mixtgendprednom

**********here is the damning evidence against the N-over-F "rule"
*pred nom of secondary head subjects kaigrp with neut+fem:
SELECT * from gnt WHERE case=''N'' AND report<>''SUBJ'' AND gend$''NF'' AND hdptr in ;
	(SELECT d.gntnum FROM gnt c,corresp d WHERE d.subgntnum=c.gntnum ;
	AND c.report=''SUBJ'' AND c.case=''N'' AND c.case>'' '' ;
	GROUP BY d.gntnum HAVING count(distinct c.gend)=2 AND MIN(c.gend)=''F'' AND MAX(c.gend)=''N'') INTO CURSOR nf
there are only two cases, and one is N and one is F.  They are not predicted by the fixed-order gender dominance rule.
They are however, predicted by the NEAREST-GENDER rule.
(The nearest gender rule does not extend to masculine in with the predicate nominatives, but does with attributives. see below.)

**********9May09 old sql:
sele a.* from agre a,twosubj b where a.hdptr=b.gntnum AND a.report<>''SUBJ'' AND (b.min_gend+b.max_gend=''FN'' AND a.gend<>''N'' OR b.min_gend+b.max_gend<>''FN'' AND a.gend<>''M'') into cursor temp1



***********9May09 independent backup study of the practice of gender concord with mixed gender heads a different setting: 
	shared distal/proximal attributives (with coordinated declensional heads).
	conclusion: the N over F rule does not hold up here either (the M over F rule does not even hold up. The NEAREST GENDER rule is a better predictor).
In the 20% of the completed NT, there are only 3 instances outside Rev
MK 3:28 N->FN	follows the nearest rule and the N-over-F rule.
2C7:11 F->FFFMFMF (nearest rule F over M:follows a rule that for a premodifier, several fem start nouns override a later masc!
PP2:1 EI TIS SPLAGCNA KAI OIKTIRMOI (follows the rule M over N, not nearest, although the number accord is wonderfully complex)
RV 5: 9 (nearest rule F over M)
RV 6:14 (nearest rule and N over F)
RV 13:7 (nearest rule F over F,M,F,N)
RV 18:7 (nearest rule and M over N)
There are only 7 instances. All but 2C7:11 follow the NEAREST RULE (all 7 are premodifiers).
And that one has a previous TIS, so the TIS pattern carries over.
So frankly, the validity of the entire mixed gender dominance rules that you read in grammar books is doubious for the NT: M over F/N and N over F.

SELECT b.bkchapvers,a.word,b.word,b.report,b.gntnum,a.gend,b.gend,b.excode,b.distldep FROM gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.report=''J'' AND a.gend>'' '' AND b.gend>'' '' AND a.kaigrp>0 AND a.gend<>b.gend INTO CURSOR mixtgendattrib
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 411, 217, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 456, 218, N'
Policy concerning mixing main clause types in the same coordinate construction:
1. imperrative main clauses may be mixed with other types



Former sql prior to 30Oct15 when the policy was refined.
This error indicates that either two types of interrogative main clauses are mixed (mfclauftyp=q,x,r) 


Former sql prior to 30Oct15
sele * from gnt where kaigrp>0 AND class$''fnp'' and mclauftyp<>''q'' AND kaigrp in (SELECT kaigrp from gnt WHERE mclauftyp=''q'' AND kaigrp>0) into cursor temp1
former into lable prior to 30pOct15
mclauftyp_q_maynot_be_coordinated_with_non_q      

Normally, interrogative and non-interrogative clauses may not be coordinated.
However, a rhetorical interrogative (mclauftyp=r) clause may be coordinated with a non-interrogative clause.

If the non-rhetorical and other type independent clauses or main clauses appear to need to be coordinated,
	consider making the conjunction MCONJ and not coording them with the kaigrp system.
MCONJ are also coordinating but at a level beyond sysntax, which is the i.s..
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 468, 219, N'In many senses there is no difference between the bare predicate nominative adjectival and substantival PNJ/PNS.
So, in some respectes, although this distinction between PNS and PNJ is elaborately developed, it is not very important syntactically.
So it is general policy not to substantivize a bare adjective in that position. It is only substantivized if it has dependents requiring it (e.g. article, attributives, genitive, appositive or other modifiers).
If a word of class=J is a predicate nominative, it should be a predicate nominative adjective unless it has a substantivizer (article/attribute/appositive/genitive)
	to require it to be substantival internally.

*these "exceptions" are just additional syntactical or lexical conditions that licence the anarthrous adjective to be substantival anyway
Exception 1: the adjectival nationals (e.g. IOUDAIOS) are nounlike and may serve as PNS. (nomen.ppt=H)
Exception 2: the predicate nominate is not concordant with the subject.
Exceptoin 3: the PNS is a geographic person name like Egyptian (usually but not always considered substantival by Greeks, the way English speakers consider class)
Exception 4: the person of the finiti verb is 1/2 and the gender of the PNS is neuter (e.g. EGENOMJN PANDA, 1C 9:22)--variant of exception 2

*SQL broken down and commented with the reasons
sele b.* from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.periodcmpl=1 and a.gntnum=b.hdptr 

	&& population to test: anarthrous 
	and b.art='' ''  && PNS is anarthrous PNS non-numeric adjective 
	and l.pronadj<>''n''  && PNS is not a numeric pronoun
	AND b.report=''PNS''    && PNS
	AND b.class$''J''  && and class=''J''  &&is not an adjective
	
	&&exceptional conditions  for adj
	AND NOT b.gntnum in (sele hdptr FROM gnt WHERE dfunc=''J'' OR fpair=''Ss'')  && exception 1 the PNS does not take a substantivizer
	AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND dfunc=''S'')  && exception 2 the PNS  is not coordinated with a substantival word
	and l.ppt<>''H''  && exception 3
	and not (a.pers$''12'' and b.gend=''N'') && exceptin 4 person of the finite verb does not agree with the gender of the PNS
	into cursor temp1


*executable SQL
sele b.* from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.periodcmpl=1 and a.gntnum=b.hdptr ;
	and b.art='' '' ;
	and l.pronadj<>''n'' ;
	AND b.report=''PNS'' AND b.class$''J'' ;
	AND NOT b.gntnum in (sele hdptr FROM gnt WHERE dfunc=''J'' OR fpair=''Ss'') ;
	AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND dfunc=''S'') ;
	and l.ppt<>''H'' ;
	and not (a.pers$''12'' and b.gend=''N'');
	into cursor temp1



*test the nonexceptional population (12 instances 14Aug11) that need the special excpetions
sele b.* from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.periodcmpl=1 and a.gntnum=b.hdptr ;
	and b.art='' '' ; 
	and l.pronadj<>''n'';
	AND b.report=''PNS'' AND b.class$''J''

*hits

sele b.* from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.periodcmpl=1 and a.gntnum=b.hdptr ;
	and b.art='' '' AND b.report=''PNS'';
	and (l.pronadj=''n'';
	 AND b.class$''J'' ;
	AND NOT b.gntnum in (sele hdptr FROM gnt WHERE dfunc=''J'' OR fpair=''Ss'')  ;
	AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND dfunc=''S'');
	and l.ppt<>''H'' into cursor temp1


*****previous SQL improved 24Aug09
sele b.* from gnt a,gnt b where a.gntnum=b.hdptr and b.art='' '' AND b.report=''PNS'' AND b.class$''J'' AND b.gend$'' ''+a.gend AND NOT b.gntnum in (sele hdptr FROM gnt WHERE dfunc=''J'' OR fpair=''Ss'') AND NOT b.kaigrp in (sele kaigrp FROM gnt WHERE kaigrp>0 AND dfunc=''S'') and not b.lemma in (sele lemma from nomen where ppt=''H'') into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 494, 220, N'The NEC (negative elliptical conjunction) construction is a superset of the coordinate construction (kaigrp)
The kaigrp contains the conjunctions and conjuncts, but the construction may contain other elements
	such as negatives, adjectives or adverbs required by the construction (cnstpmast.optreq=R/A).
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 499, 221, N'Some of the negative elliptical conjunct constructions 6789_11 are just like ones that report to main clause. But the main clause forms are not elliptical.  The elliptical occurrances would be expanded in the full, nonelliptical expansion. The MCLAU occurrances cannot be expanded.  So the NECB constructions are not appropriate for MCLAU, even though their form appears the same. They are not elliptical.

In contrast, negative ellilptical adverbial constructions (NEB) MOROV and HWEVR constructions must report to MCLAU.

Normally all the members of the NECB report to one of the conjuncts. However occasionally with adverbs, the member is merely a condition of the construction and not actually a dependent of one of the conjuncts.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 500, 222, N'

********sql prior to 21Feb10 when cnstpart5 was normalized off from gnt
sele b.* from gnt a,gnt b,cnstpmast c where a.gntnum=b.hdptr  AND INLIST(b.cnstnum,6,7,8,9,11) AND a.cnstnum<>b.cnstnum and b.kaigrp=0 and b.report<>''NEGB'' and b.report+b.lemma<>''J    MONOS'' and b.cnstnum=c.cnstnum and b.cnstpart=c.cnstpart and not c.parttyp$''CV'' into cursor temp1


normally the head of a negative or conjunctive element of a NECB construction (not the conjunct or the coordinating conjunctions, including BOTH) would be a conjunct. But exceptionally, the some roles are merely CATALYSTS rather than reagents and do not belong to one of the conjunct structures.

The construction elements whose heads are not in the construction group are:
1. the conjunct
2. report NECB (MJKETI, OUKETI)?
3. The MONON or J (than?) catylists for the construction
4. the cue verb for the negative mood for the construction.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 506, 223, N'grel=NECB, BCC, BC are the only adverbial grel that require conjunct head, i.e. are in coordinate construction components (like grel=K/BOTH)

SELECT g.* from grel g WHERE NOT exist (sele b.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.kaigrp=0 AND b.grel=g.grel)


', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 509, 224, N'


The specific constraint in the constraint name is that KAI may not modify a head with an adjectival dfunc unless the head is verbal or a conjunct.
However, the actual constraint is broader. It demonstrates that no class=C except J=than and the exceptional report=ALSJ can modify a head with an adjectival dfunc unless the head is verbal or a conjunct.

**the specific KAI sql
sele b.report,a.* from gnt a,gnt b where a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.lemma=''KAI '' AND a.kaigrp=0 AND NOT a.class$''fnp'' into cursor temp1

sele b.report,a.* from gnt a,gnt b where a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.class=''C'' AND a.kaigrp=0 AND NOT a.class$''fnp'' and b.report<>''THANJ'' and a.report<>''JOREL,'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 524, 225, N'Although the conjunction DE is very frequent with verbs, it is seldom used to coordinate nonverbal conjuncts.
When it is used for nonverbal conjuncts, it is used in an elliptical expression.
Usually it introduces a detached conjunct.
It is the second word in a phrase set apart by a comma by the NU editors, to indicate that it is contrasted with the prior conjunct.
It also may be part of elliptical constructions 6,11,12.
Unlike KAI, DE is seldom used as an adverb.

Unlike DE, KAI is both a verbal and a nonverbal conjunction.
 
 (see related superset sqlnum=784, which may be logically superceded by this more precise sqlnum=524)
 
DE may have nonverbal conjuncts if it is preceded by the comma or is part of the elliptical constructions 6,11,12 or if its conjunct has adverbial modifiers.



*former sql prior to 6Dec2010:
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) into cursor temp1

*former sql 6Dec2010
*Then I discovered that all the cnstnum 6,11,12 had the second exception also and so the construction condition was logically superfluous and I removed it
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) and NOT b.kaigrp in (select x.kaigrp from gnt x,gnt y where x.kaigrp>0 and x.gntnum=y.hdptr and y.dfunc=''B'') into cursor temp1

* Here is the NOT IN sql, but it is too inefficient (converting to inner join is not feasible because it is a NOT exist problem)
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) and not (b.kaigrp>0 and b.kaigrp in (select x.kaigrp from gnt x,gnt y where x.gntnum=y.hdptr and y.dfunc=''B'')) into cursor temp1

sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) and NOT b.kaigrp in (select x.kaigrp from gnt x,gnt y where x.kaigrp>0 and x.gntnum=y.hdptr and y.dfunc=''B'')) into cursor temp1

*the outer join is not equivalent to not exist
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a INNER JOIN gnt b ;
	ON a.gntnum=b.hdptr and b.lemma=''DE '' and a.lxclass<>''V'' and not ''FRAG''$a.phras2;
	INNER JOIN gnt c ON c.gntnum3+2=b.gntnum3 AND NOT c.word='','';
	LEFT OUTER JOIN cnstpart5 d ON b.gntnum=d.gntnum and  INLIST(cnstnum,6,11,12);
	LEFT OUTER JOIN gnt x ON b.kaigrp>0 and b.kaigrp=x.kaigrp ;
	LEFT OUTER JOIN gnt y ON x.gntnum=y.hdptr and y.dfunc=''B'';
	WHERE ISNULL(d.gntnum) and (b.kaigrp=0 or b.kaigrp>0 and ISNULL(y.dfunc));
	INTO CURSOR TEMP1
	

*the not exist variant takes the same time as the not in variant
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT EXIST (sele d.gntnum from cnstpart5 d where b.gntnum=d.gntnum and INLIST(d.cnstnum,6,11,12))  and NOT EXIST (sele x.gntnum from gnt x,gnt y WHERE x.kaigrp>0 and b.kaigrp=x.kaigrp and x.gntnum=y.hdptr and y.dfunc=''B'')', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 535, 226, N'
report.sconjunct=Y means that this report must always report to a conjunct head
report.sconjunct=N means that this report must  never report to a conjunct head

SELECT a.kaigrp,b.report,r.sconjunct,a.* from gnt a,gnt b,report r WHERE b.report=r.report AND a.gntnum=b.hdptr AND b.lemma=''MALISTA ''

*distribution of the hits
SELECT b.dfunc,b.report,r.sconjunct,a.word,a.report,a.kaigrp,count(*) ;
	from gnt a,gnt b,report r ;
	WHERE NOT b.report$''K    ,BOTH '' AND r.sconjunct>'' '' AND a.gntnum=b.hdptr AND b.report=r.report ;
	AND not (r.sconjunct=''Y'' AND a.kaigrp=0 OR r.sconjunct=''N'' AND a.kaigrp>0 ) ;
	GROUP BY b.dfunc,b.report,r.sconjunct,a.word,a.report,a.kaigrp ;
	INTO CURSOR sconjunct

28Jul2010:  the project to destroy the failed expirament report.sconjunct=Y
It is painful to note. I made a clear definition of sconjunct. I made a diligent effort to create differentiated new reports so that the reports could be
	sconjunc=Y/N and not just blank. I correlated the reports with particular constructions.
The whole SCONJUNCT project was started by Oct09.
Probably I did all this on speculation, intuitively hoping that the orderly development would bear fruit of some kind. 
Usually my intuition is borne out.
BUT I NEVER EVEN WROTE A TENTATIVE REASON WHY ALL THIS, other than the correlation with constructions,
	which, however strong, is a very poor reason by itself (the overlapping doublecheck) for a system that has no other reason d''etre.
AND WORSE, AFTER NEARLY A YEAR I REMAIN UNAWARE OF ANY FRUIT.
What is it for?
It appears to be an expirament that failed.
It is time for Occam''s razor to cut the loses.

Now I am tired of the clutter of reports whose different purposes is unclear. I have embarked on the kai simplification project (actually now for all coordinating adverbials). I am ripping out (consolidating) excess conjunctive adverbial reports left and right. This part of the kai simplification project is to destroy report.sconjunct, the very project I labored long and hard at. I am quite motivated to protect my investment, if I could find any reason. But I can''t find any at all. (The construction correlation is just mushy crossover interference with no substantial reason itself). And the imperative to simplify if possible overrides. Unnecessary complexity is not just a possibly interesting optional secondary feature. It is an enemy.  It grows like weeds. Soon it ruins the garden. Even though the little weeds are cute by themselves to some eye in their proper environment in their own unique multicultural way, they disrespect the higher order, which has much more value than they do individually.

Of course the nagging fear is that there is some real reason and that after I rip the sconjunct out, I will remember/discover what the reason is and want the sconjunct back and regret my rashness.  But waiting Oct09-Jul10 is not rashness.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 633, 227, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 641, 228, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 764, 229, N'see similar sqlnum=767
try to keep cnstmast.cnsttypk and cnstpmast.kaigrpreq in sync
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 765, 230, N'see similar sqlnum=767
try to keep cnstmast.cnsttypk and cnstpmast.kaigrpreq in sync
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 766, 231, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 767, 232, N'This error is similar to sqlnum=764 but triggered on cnstmast.cnsttypk rather than cnstpmast.kaigrpreq
	because the two switches are similar in purpose (required kaigrp in the construction-part)
	but operate at diferent lefels.
This error indicates that cnstmast.cnsttypk requires a kaigrp>0 in gnt for every cnstpart5.cnstgrp with this cnstnum, but it is missing.
Probably the fix is to remove the cnstgrp from cnstpart5.dbf because it has become obsolete.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 785, 233, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 829, 234, N'all negative conjunctions or conjuncts of any kaigrp in an i.s., even if there are more than one kaigrp, need to have the same negmo.

SELECT is FROM gnt WHERE kaigrp>0 AND negptr>0 AND is>0 GROUP BY is HAVING count(distinct negmo)=1 AND MIN(kaigrp)<MAX(kaigrp)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 836, 235, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 967, 236, N'The uniform articular coordinate rule applies to lower case nouns and adjectives and does not apply to third position articles
Here is an alternate expression of the SQL constraint
SELECT hdptr,kaigrp,MIN(art),MAX(art),MIN(lemma),MAX(lemma) FROM gnt ;
	WHERE report=''OP'' AND kaigrp>0 AND art<>''3'' AND class$''NJ'' AND substr(ntword,23,1)='' '' ;
	GROUP BY hdptr,kaigrp HAVING MIN(art)='' '' AND MAX(art)>'' ''

*there the population includes 121 coordinate constructions
SELECT hdptr,kaigrp,MIN(art),MAX(art),MIN(lemma),MAX(lemma) FROM gnt ;
	WHERE report=''OP'' AND kaigrp>0 AND art<>''3'' AND class$''NJ'' AND substr(ntword,23,1)='' '' ;
	GROUP BY hdptr,kaigrp

For an example of where this practice/rule helps determine the options, see RM 6:22.

Note that the rule does not generalize to all gramatical relations (like DO, APP, SUBJ, other than OP)
SELECT t.semfunc,a.lemma,a.class,a.upper,b.upper,a.artp,b.artp,b.* FROM gnt a LEFT OUTER JOIN gnt b on b.kaigrp=a.kaigrp AND b.artp>'' '' AND a.dfunc=b.dfunc AND b.class$''JN'' LEFT OUTER JOIN gnt t ON t.hdptr=b.gntnum AND t.semfunc=''CUMUL'' AND b.upper='' ''WHERE a.kaigrp=a.gntnum AND a.class$''JN'' AND NOT ISNULL(b.gntnum) AND NOT ISNULL(t.gntnum) AND a.artp='' '' AND a.upper='' ''

200 violations of the canon of Apollonius (10%)
SELECT a.artp,b.artp,a.art,b.art,COUNT(*) FROM gnt a,gnt b WHERE a.class=''N'' AND a.gntnum=b.hdptr AND b.class=''N'' GROUP BY a.artp,b.artp,a.art,b.art
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1068, 237, N'*This error means that the modifiers of the conjuncts (multiheaded construction) do not follow the normal asmpos order for the modifiers of the (single-headed) articular phrase.
The purpose of this constraint is to show that the order of the modifiers of the coordinated construction is the same as the ordinary modifiers of the articular phrase.

Aligning the inequalities in the sql shows that there are only 4 constructions in which two kinds of non-article modifier occur:
sele b.report,b.aphmtyppos,b.gntnum2,b.gntnum,a.* from sqlnum1068 a,sqlnum1068 b where a.kaigrp=b.kaigrp AND a.gntnum2<b.gntnum2 AND a.asmpos<b.asmpos AND a.class<>''A'' AND b.class<>''A'' into cursor temp1
So it is not a significant sql statistically.

This constraint begins with the creation of cursor sqlnum1068 by syntxsql1.prg. It contains 96 kaigrp with distal articles.', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1338, 238, N'This error indicates that PNJP is coded on a participle that does not have an adjective conjunct, which is an exception to the general policy that anarthrous nominative participles concordant with the subject should be circumstantial as a default.

It supports to sqlnum=346 q.v.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1340, 239, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1342, 240, N'This error means that all the conditions for report=PNJCP are present but the report is not PNJCP and should be changed to PNJCP.
This sqlnum=1342 is the sufficient condition converse of the necessary condition in 1340 for report=PNJCP.
Both of these sqlnum are part of a set (decision tree) for all hclass+nominative class=f+p with acfapir=BV/RV summarized in the comment for sqlnlum=346.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1627, 241, N' 11Nov15 
 This error indicates that some THAN-kaigrp (coordinate construction) has more than one than.
 On this date the former than-complements were removed and replaced with kaigrp and semfunc=THAN for lemma=J.
 ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1628, 242, N'This error indicates that some THAN-construction with kaigrp lacks the octhanptr on the first coordinate (where kaigrp=gntnum) that points to a comparative (lexeme.cmpr=C).
There are three exceptions
1. KALON the positive is used as comparison with J.
2. LUSITELEI is a comparative verb, (not marked as a comparative in lexeme since those comparatives are only for adjectives and adverbs)
3. ETERON J (other than) is a kind of morphological comparative but not so marked in lexeme because it lacks class=J/B.

Note that LK 15:7 is NOT an exception, even though it also lacks a comparative,
	because by convention a.octhanptr=b.gntnum (the comparative painter points to the comparative operator J rather than the comparative)
	means that there IS no comparative,
	which is one of the options,
	which means that the comparative operator J itself contains the comparative idea MORE THAN elliptically.
This J-THAN that lacks the explicit comparative parallels the prepositionoal comparative UPER 
	(as in "love me UPER(=more than) these") that likewise lacks the explicit comparative.
In contrast, the genitive comparative complement may not lack the explicit comparative.
Therefore there are 5 different comparative operators:
1. THAN-J in the comparative-coordinate construction with kaigrp>0  and explicit comparative (14)
		SELECT * from gnt WHERE semfunc=''THAN'' AND dfunc=''C''
2. THAN-J in the comparative-coordinate construction with kaigrp>0  but with only implicit comparative (1)
		SELECT * from gnt WHERE semfunc=''THAN'' AND dfunc=''C''
3. The four kinds of genitive comparative complements of a comparative: report=GCMPR/B/V/F with required comparative head (79)
		SELECT * from gnt WHERE report=''GCM''
4. prepositional comparasons with the comparative head of the preposition (report=THANP) (2)
	PARA (1) or PLJN (conjunction used as a preposition, taking the object of comparison), with the weak "comparative" as ALLOS=ETEROS.
5. prepositional comparison operator with implicit but no explicit comparative (report=B and semfunc=THAN) (6)


*former SQL before 24Jan16 when it was replaced by a better one
sele b.gntnum,l.cmpr,c.lemma,c.class,a.* from gnt a INNER JOIN gnt b ON a.kaigrp>0 AND a.kaigrp=b.kaigrp AND b.semfunc=''THAN'' LEFT OUTER JOIN gnt c ON a.octhanptr=c.gntnum LEFT OUTER JOIN lexeme l ON c.lemma=l.lemma AND c.lexart=l.lexart AND l.cmpr=''C'' where a.kaigrp=a.gntnum and a.octhanptr<>b.gntnum AND ISNULL(l.lemma) into cursor temp1sele b.gntnum,l.cmpr,c.lemma,c.class,a.* from gnt a ;
	INNER JOIN gnt b ON a.kaigrp>0 AND a.kaigrp=b.kaigrp AND b.semfunc=''THAN'' ;
	LEFT OUTER JOIN gnt c ON a.octhanptr=c.gntnum ;
	LEFT OUTER JOIN lexeme l ON c.lemma=l.lemma AND c.lexart=l.lexart AND l.cmpr=''C'' ;
	where a.kaigrp=a.gntnum and a.octhanptr<>b.gntnum AND not ISNULL(l.lemma) ;
	into cursor temp2

sele b.* from gnt b where semfunc=''THAN'' and kaigrp=0

sele b.gntnum,l.cmpr,c.lemma,c.class,a.* from gnt a ;
	INNER JOIN gnt ON b.semfunc=''THAN'' ;
	LEFT OUTER JOIN gnt c ON a.octhanptr=c.gntnum ;
	LEFT OUTER JOIN lexeme l ON c.lemma=l.lemma AND c.lexart=l.lexart AND l.cmpr=''C'' ;
	where a.kaigrp=a.gntnum and a.octhanptr<>b.gntnum AND not ISNULL(l.lemma) ;
	into cursor temp2



b.gnt has semfnc=THAN''
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1666, 243, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1720, 244, N'This error indicates that a pre-head attributive (other than an article) has been coordinated (kaigrp>0) with a post head coordinate attributive, strattling non-article coordinates on both sides of the head.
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
Note that substantival and adverbial (and even predicate adjectival) strattling is common.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1790, 245, N'This error means that some kaigrp>0 (both or K) lacks a conjunct
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1846, 246, N'The policy for coordinating MCONJ is that it must go with the first conjunct if the  head is coordinated
	or on the first independent clause if the head is not a conjunct
	or possibly on the first independent clause after the colon if the head not a conjunct.
	
This sqlnum=1846 enforces the first condition,
	and slqnum=1847 enforces the second and third conditions.

Inferrential or other non-coordinating MCONJ may fall whereever the author puts it,
	but internal MCLAU can and should generally be converted into a regular coordinate conjunction if possible,
	but an exception is made for the first coordinate MCONJ after a colon.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1871, 247, N'*sqlnum=1871
This error indicates that some participle of a link verb has been coded with participial report=PAJP/PAJPP/PNJP (PAJEP,PCJEP,PNJEP) 
	but is not coordinated with an adjective predicate complement,
	but these three adjectival predicate complement reports of link verbs only exist for participial conjunct siblings of adjectives. 
	Otherwise, the three reports would not exist. If the occurrences are not conjunct siblings of adjectives, they should default to PERIF.
	The idea of these three reports is that they are naturally periphrastic, not circumstantial, since their helping verb EIMI lacks its own predicate,
		but they cannot act as true periphrastic because they are coordinated with adjectives, which are obviously not periphrastic.
		
All grel=PCJE and acfpair=RV and report<>PERIF must be codes as one of the three participial reports,
	PAJP/PAJPP/PNJP (PAJEP,PCJEP,PNJEP) depending on the class of the helping verb.
They must have adjective conjunct siblings PAJE/PCJE/PNJE all with kaigrp>0.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1878, 248, N'20Nov11 (introducing report.bitrans.lem)
This error indicates that some verb has two non-coordinated transitive objects (acfpair=OV and grel<>IO), 
	thereby meeting the definition of a bitransitive verb,
	but the verb is not licenced by lexemev.bitranslem=.T. as one of the 32 bitransitive verbs.

A transitive object is acfpair=''OV'' and grel<>IO.
Normally all transitive objects are coordinated, and  it is possible for the conjuncts to have different transitive object reports (see mixed report.kairep).
Most transitive verbs are monotransitive. They only take one transitive object or coordinated set of transitive objects.
However, there are 32 bitransitive verbs with lexemev.bitrans=.T.; they are all in hlemrepsem.
(SELECT * FROM lexemev WHERE bitranslem AND NOT lemma in (SELECT lemma FROM hlemrepsem where report$''ID   ,IDN  ,DO1  ,DOSUN,GO   ,DATOB'')
These bitransitive verbs may take more than one uncoordinated transitive object (with more than one report).
7 of the 32 bitransitive verbs are simple, listed under hlemrepsem.report=DO1.
Most of the rest are some combo of infinitive and DO like DOSID, DOAID, DOSUN, DATOB.

SELECT a.report,b.report as btreport,COUNT(*) FROM gnt a,gnt b,report r ;
	WHERE a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<>b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY r.roword3,a.report,b.report INTO CURSOR bitrans_reports
*26

SELECT v.lemma,a.report,b.report as btreport,COUNT(*) FROM gnt v,gnt a,gnt b,report r ;
	WHERE v.gntnum=a.hdptr and ;
	a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY v.lemma,r.roword3,a.report,b.report;
	INTO CURSOR bitrans_lem

SELECT v.lemma,a.report,b.report as btreport,COUNT(*) FROM gnt v,gnt a,gnt b,report r ;
	WHERE v.gntnum=a.hdptr and ;
	a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<>b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY r.roword3,a.report,b.report ;
	GROUP BY v.lemma,a.report,b.report INTO CURSOR bitrans_lem
	





SELECT l.bitranslem,a.lemma,b.report,c.report,b.gntnum,c.gntnum,b.hdptr,c.hdptr,b.kaigrp,c.kaigrp FROM gnt a ;
	inner join lexemev l on a.lemma=l.lemma;
	inner join gnt b on a.gntnum=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' ;
	inner join gnt c on  a.gntnum=c.hdptr AND c.acfpair=''OV'' AND c.grel<>''IO'' AND b.report<>c.report AND (b.kaigrp=0 OR b.kaigrp<>c.kaigrp) ;
	left outer join bitrans t on t.report=b.report and t.btreport=c.report;
	where not isnul(t.report)
	
SELECT a.lemma,b.report,c.report,b.gntnum,c.gntnum,b.hdptr,c.hdptr,b.kaigrp,c.kaigrp FROM gnt a ;
	inner join lexemev l on a.lemma=l.lemma;
	inner join gnt b on a.gntnum=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' ;
	inner join gnt c on  a.gntnum=c.hdptr AND c.acfpair=''OV'' AND c.grel<>''IO'' AND b.report<>c.report AND (b.kaigrp=0 OR b.kaigrp<>c.kaigrp) ;
	left outer join bitrans t on t.report=b.report and t.btreport=c.report;
	where not isnul(t.report)', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1880, 249, N'This error indicates that a basic bitrans lemma (hlemrepsem.report=DO1) takes two non-coordinated transitive objects (acfpair=OV and grel<>IO),
	but neither of them is DO1.
	contrary to the GC coding  policy that a basic bitransitive verb with2 un-coordinated transitive objects must have the bitransitive DO1;
	remember that some transitive objects are coordinated with kairep if possible.

sqlnum=191 and sqlnum=1880 are inverse, if and only if licensing conditions for report=DO1 and hlemrepsem.report=DO1.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1881, 250, N'This error indicates that some verb has a new pair of uncoordinated transitive objects that is not licensed by bitrans_reports.dbf
21Nov18


SELECT b.report,a.* FROM gnt  a  INNER JOIN gnt b ON a.hdptr=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' AND (b.kaigrp=0 OR b.kaigrp<>a.kaigrp) ;
	LEFT OUTER JOIN bitrans_reports r ON a.report=r.report AND b.report=r.btreport;
	WHERE a.hdptr>0 AND a.acfpair=''OV'' AND  a.grel<>''IO'' AND a.report<>b.report AND ISNULL(r.report)
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1886, 251, N'Strong adverbials are a lexical licensing factor for two syntactical constructions
There are 24 strong adverbials in lexeme.dbf, with class=BCJT.
They are the only adverbials (dfunc=B) strong enough to create the two strong adverbial constructions.
There are two kinds of strong adverbials that must be used for two strong adverbial constructions:
1	nonverbal adverbial modifiers of nouns and personal pronouns (acfpair=Bs and class<>f) lexeme.strongadv=N/B
2	nonverbal adverbial modifiers of nonverbal conjuncts/coordinates (b.dfunc=B and b.lxclass=B/C/J/T and a.lxclass<>''V'' and a.kaigrp>0)
		(and repsemfunc.intimlev=B) lexeme.strongadv=C/B, where B stands for both.

The licensing of these two strong adverbial constructions by these two kinds of strong adverbial lexemes is constrained by sqlnum=1885,1886
This eror indicates that a adverbial other than a verb or noun, with a nonverbal conjunct head, has been coded with dfunc=B
	(i.e. is an occurrence of the secpmt construction) 
	but is not a strong adverbial of the second kind, contrary to GC licensing policy.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1900, 252, N'14Jan18
This error indicates that the trailing uncoordinated genitive skips the closest uncoordinated noun candidate for head,
	contrarary to the general coding policy,
	and lacks the exception justification ( justreas=38/39) in justreas_xref.
	
The two acceptable reasons for the exception are
1 semantic (at the discression of the coder)
2 syntactically determined by the articles (although not programmatically else these exceptions would be incorporated into the policy)
This policy was triggered by seeing semantic exception  to the general rule in Mark 2:28

SELECT distinct c.gntnum,c.grel,c.report,c.bkchapvers FROM gnt c INNER JOIN gnt a on a.gntnum=c.hdptr AND c.acfpair=''Zs'' AND c.kaigrp=0 AND c.grel=''GEN '';
	LEFT OUTER JOIN gnt b ON c.is=b.is AND b.class=''N'' AND a.isrn<b.isrn AND b.isrn<c.isrn AND b.kaigrp=0 ;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=c.gntnum;
	WHERE c.is>0 AND NOT ISNULL(b.gntnum) AND (ISNULL(j.gntnum) OR NOT INLIST(j.justreas,38,39))
15 exceptions
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''GEN '' AND a.gntnum2<b.gntnum2 AND b.kaigrp=0
*in a traling genitive population of 4345

', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (70, 1920, 253, N'This error indicates that a GNT occurrence with a report marked nodosib has uncoordinated grel=DO sibling, contrary the meaning and licencing of report.nodosib.
11Mar18 nodosib is largely replaced by nocmplsib
(However an exception is made to bitransitive verbs with DO1.)

report.align and nodosib are the determinants to divide grel=NDO into three report groups
		report			align	nodosib	helping verb count	occurrences
	1. PERFN			.T.		.T.			7						109
	2. NOBJI-NOA		.T.		.T.			22-6					51-8
	3. NCS				.F.		.T.			3						44
	4. NCT				.F.		.F.			7						20

hlemrepsem is the helping verb licenser that divides the grel=NDO into four reports 	
SELECT lemma,MIN(report),MAX(report) FROM hlemrepsem WHERE report in (SELECT report FROM report WHERE grel=''NC'') GROUP BY lemma HAVING COUNT(distinct report)>1

SELECT report,COUNT(*) FROM hlemrepsem WHERE report in (SELECT report FROM report WHERE grel=''NC '' ) GROUP BY report


SELECT a.lemma,b.report,a.osrcptr=b.osrcptr as align2,r.align,a.truepass,b.gntnum FROM gnt a,gnt b,report r WHERE a.gntnum=b.hdptr AND b.report=r. report AND r.grel=''NC ''  INTO CURSOR temp1
SELECT lemma,report,align,align2,COUNT(*) FROM temp1 GROUP BY lemma,report,align,align2 INTO CURSOR temp2

SELECT * FROM temp2 WHERE lemma in (SELECT lemma FROM temp2 WHERE report=''NCS'')
*this shows that all three NCS lemmas must be NCS, not NOBJI, because they have unaligned occurrences.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (73, 497, 254, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (73, 706, 255, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (74, 1345, 256, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (75, 704, 257, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (75, 705, 258, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (75, 706, 259, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (75, 707, 260, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (75, 710, 261, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (75, 1345, 262, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 150, 263, N'every phras=SCLAU needs report=SCONJ
and no other phras may have report=SCONJ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 181, 264, N'condition: a finite verb with subordinate conjunctions report=MCONJ,SCONJ,RCONJ,QCONJ
req: may not have 2 of these, whether the same report or different.

sqlnum=149 prohibits 2 kinds of report (MCONJ,SCONJ etc) per lemma (word=EI, etc) across various occurances of lemma 
sqlnum=181 prohibits 2 subordinates (MCONJ,SCONJ etc)  (whether ths same kind or not) per 1 finit verb occurance (hdptr=gntnum).
sqlnum=179 prohibits 2 kinds of superior clause types (phras=ICLAU,RCLAU etc) for a given report (MCONJ,SCONJ etc)

5 SQL''s deal with CLAU$phras and CONJ$report.
149 each of these particular conjunction lemma only has one report value over all its occurrances in gnt
181 each occurance of a finite verb (clause leader) has at most one primary conjunction (subord) [excep report=CONJ2]
179 each kind of conjunction report has reports to only one kind of superior phras.

see related sqlnum 149,179,181
17Mar10 see generalized sqlnum=642 for distal/transverse dependents.
This SQL 181 is broader than the other 149 because it includes words like INA
This SQL 181 goes from 1 verb occurance to any subordinate conjunction,
	while SQL 179 goes from all occurances of a certain report to ther superior phras. 181 and 179 are like complements.
	but 179 is not confined to occurrances.
SQL 179 is broader than 149 and 181 because it extends to non-conjunctions.
SQL 149 is broader in that it addresses all reports for particular lemma.
SQL 176 requires RCLAU to have RCONJ or RP and QCLAU to have QCONJ or QP
SQL 150 requires DCLAU to have SCONJ.
(these requirements to not extend to MCLAU.)
SQL 171 requires NBVW  to be paired with NCONJ.

	
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 236, 265, N'

inverse of 150
sele * from rpt3 where claustyp=''DCLAU'' AND NOT gntnum in (sele hdptr2 FROM rpt4 WHERE report=''SCONJ'') OR claustyp<>''DCLAU ''AND gntnum in (sele hdptr2 FROM rpt4 WHERE report=''SCONJ'')
 into cursor temp1
 
sele a.gntnum,a.word,a.report,a.class,b.gntnum,b.word,b.report,b.class from gnt a, gnt b, corresp c where a.claustyp<>''DCLAU ''AND a.gntnum=c.gntnum and b.gntnum=c.subgntnum and b.report=''SCONJ'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 255, 266, N'condition: fpair=C
requirement: only one such word per hdptr (head).
This comprehensive restriction rule applies to all conjunctions: coordinating, subordinating and main conjunctions.


Rare Exceptions:
report=CONJ2
word=OUTE and report=BOTH 

*note that 28Sep09 this sql was broadened to include all dfunc=C.
*note 19Oct09 this sql eliminated the fpair=D because fpair was normalized (there was no more dfunc=D)
*former sql
*obs**sele hdptr from gnt where hdptr>0 AND NOT report=''CONJ2'' AND lemma<>''OUTE'' AND lemma<>''OUDE'' and report in (sele report FROM report WHERE fpair=''C'') AND class=''C'' group by hdptr having count(*)>1 into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 325, 267, N'Normally KAI with class and dfunc=C must be a coordinating conjunction.
There is a circumstance when KAI is semantically a subordinator (equivalent to WHEN):
	when it coordinates 2 clauses and the first is interrogative and the second is declarative.

Is KAI as subordinator a subjective call?
Not really. It is actually identified by the NU punctuators.
In that case, the question mark is placed after the subsequent, declarative clause,
	rather than after the initial, interrogative clause.
This contrasts with the punctuation of two coordinated interrogative clause, 
	which each receive their own question mark.
It goes farther than that.
When an interrogative clause ends with a question mark and is followed by a declarative main clause,
	that is the regular signal that the senp ends with a question mark (in the period) and a new senp begins.
NU punctuation is not inspired.
But its practice indicates objective exegesis that is widely acknowledged and that I am not inventing.

Even though this exception (KAI has report=SCONJ) is justified by objective conditions,
	nevertheless it needs excode=v for two other related conjunctive constraints: sqlnum=149 and sqlnum=201.

At first glance the q-blank sequence of mclauftyp looks just like the condition that breaks senq/senp.
But it is not because the d in q-d ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 444, 268, N'*This constraint is probably redundant with LEMREPORT

SELECT word,semfunc,class,acfpair,count(*) FROM gnt WHERE report=''BCC'' GROUP BY word,semfunc,class,acfpair
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 501, 269, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 982, 270, N'Normally WSTV only allows hdptr.class=p/n (its head must be an infinite verb, not finite)
	but it may have a finite head if the finite verb has WS OTI, where WS is a kind of helping subordinator or modifier of the subordinator.
This is the approximating meaning of WS
WSTF is now redundant with sqlnum=1731	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1018, 271, N'If this error occurs, it means that the lexeme has report SCONJ in one place and QCONJ in a different occurrence
(and it is not EI=IF/WHETER). It is inconsistent and needs to be made consistent by making them all the same.
It is possible that it may also need to be added to the lexeme.fconj if it is new.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1050, 272, N'This error means that an attributive SCLAU with SCONJ=OPOU/OTAN/OTE/OU does not have report=JOPOU, but it should.

Normally such clause are adverbial, (temporal or local), but if they modify a noun like TOPOS or JMERA or some articular substantival, their subordinators are virtually relative subordinators. In this respect, they are much like the QCONJ, POU/POTE, except that claustyp=QCLAU is substantival while claustyp=SCLAU with report=JOPOU are adjectival. (Note that SCLAU other than JOPOU are not adjectival). While it might seem arbitrary to have some modifiers with substantival head component function be adjectival and most be substantival, the decision tree is objective. If the SCONJ is OPOU/OTAN/OTE/OU, then the clause is adjectivel, otherwise it is substantival.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1102, 273, N'While prepositional reports have not been as extensively separated as reports with verbal class=fnp, they have still been separated extensively as one of the 6 big syntagmas: NfPpJn.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1321, 274, N'This error means that the report belongs to a grel that requires a semfunc but the requirement has not yet been posted in report.reqsemfunc
The fix is usually to make report.reqsemfunc=R

Many reports require gnt.semfunc (report.reqsemfunc=R), particularly report=B.
Reports with dfunc=B are different from reports with dfunc=S/J because they are more frequent and undifferentiated in report=B (where semfunc is needed) and more infrequent and differentiated in report<>B (where semfunc is theoretically not needed).
This sqlnum=1321 takes the requirement a step higher beyond report and requires report.reqsemfunc=R for all reports of a grel. 
It helps with consistency.
It is part of the semfunc normalization project.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1481, 275, N'This error indicates that one of the 8 wstyp lexemes has been coded with some grel other than the licensed 5 grel.
*This generic sqlnum=1481 might be summarizing some set of detailed licensing restrictions contained in lemrepsem.
syntxsql=1481,1482 are converse, licensing wstyp.
also variant sqlnum=990

The four ways (grel) the eight lemmas with lexeme.wstyp=W may be used: grel=WSC,WST,WSCJ,SCONJ.  (
Grel=WSC,WST must use one of the eight lexemes with wstyp=W, and WST must use lemma=WS.
But SCONJ may use one of the eight or many other lemmas.



SELECT dfunc,grel,count(*) FROM gnt WHERE grel>'' '' AND lemma in (sele lemma FROM lexeme WHERE wstyp=''W'') GROUP BY dfunc,grel


SELECT dfunc,grel,acfpair,lemma,count(*) FROM gnt WHERE grel>'' '' AND lemma in (sele lemma FROM lexeme WHERE wstyp=''W'') GROUP BY dfunc,grel,acfpair,grel,lemma

WSTYP specifies 8 unparsed lexemes (class=C,B,T) that license grel=WSC,WST,WSCJ (these three grel must contain one of these lexemes)
(SELECT * from gnt WHERE grel$''WSC  WST  ,WSCJ '' AND NOT lemma in (sele lemma FROM lexeme WHERE wstyp=''W'') into cursor wsgrel)
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1606, 276, N'this error indicates that the subordinator clause verb (claustyp=S) does not have the mood (S/I) required by the subordinator (report=SCONJ) as licensed in subordmood.dbf, and is not a subjunctive exception licensed by EAN/AN and is not even in the list of appoved exceptions in subordmoodexcep.dbf.
Note that the subordexcep is a kind of extension of exapproved (but in place of it for sqlnum=1606) with additional info on the specific exceptions.
Note that a dozen of the 34 subordinators have one or more exceptions.
The moods of all subordinator clause verbs fall under one of the 34 licensed subordinator moods, or under one of the 13 exceptions
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1762, 277, N'This error indicates that the lemma used for report=SCONJ is not properly licensed by lexeme.conjtyp=S/s/X.
It defines the lexical side of subordinating conjunctions just as report=SCONJ defines the functional side.

Note that this licensing validation is a redundant subset of the lemma-report-semfunc validation for lemrepsem which requires a row for all dfunc=C, but it is taken from a different licensing attribute.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1766, 278, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1850, 279, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1884, 280, N'This error indicates that the coder has coded semfunc=CMPLZ (complementizer) on something that either 
	is not a subordinator (report=SCONJ)
	or the head is not substantival (a.dfunc=S),
	contrary to the definition of a complementizer.
By definition, a complementizer is a any subordinator of a substantival clause (b.report=SCONJ and a.hdptr=S),
	however, CMPLZ is a semantic label for only a majority subset of complementizers, which has no single attribute identifier.

Some subordinators of substantival clauses have other semfunc depending on the subordinator lexeme,
	however CMPLZ is the default and the most frequent semfunc for report=SCLAU (see repsemfunc).
Note that interrogative subordinators (report=QCONJ) are never called complementizers.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (76, 1892, 281, N'This error indicates that a marker is
	1 interrogative
	2 or relative
	3 or a subordinator
and has a proleptic verb forerunner, namely the matrix verb,
	contrary to language pattern usage.
	
It is possible for these markers to have verbal proleptic matrix members
	if they are part of a nominative pendant
	or if the marker is interrogative main
	(which could possibly be a different sqlnum constraint)
	but those forerunners may not be the clause matrix verb
(Note that for these markers mvptr=mcptr).
(These markers would have report.ord=2 if they were reports.)
Note that a subordinator may have a forerunner verb that is part of a nominative pendant, but that finite forerunner is not the matrix verb.
Here is an example of a forerunner nominative pendent containing a verb
SELECT s.report,n.isrn,s.isrn,n.* FROM gnt n INNER JOIN hierpair h ON n.gntnum=h.gntnum ;
	INNER JOIN gnt d ON d.gntnum=h.subgntnum AND d.class=''f''  ;
	INNER JOIN gnt b ON b.gntnum=n.hdptr;
	INNER JOIN gnt a ON a.gntnum=b.mcptr AND a.claustyp=''S'';
	INNER JOIN gnt s ON a.gntnum=s.mcptr AND s.report=''SCONJ'';
	WHERE n.grel=''NPEND''
Likewise relative pronouns have no other finite forerunner than the nominative/relative pendant.
SELECT b.word,b.gntnum,f.gntnum,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND (b.marker$''R'' OR b.marker=''C'' AND b.report=''SCONJ'');
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
And relative interrogative pronouns in relative interrogative clause have no finite forerunners at all 
SELECT b.word,b.gntnum,f.gntnum,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND b.marker$''I'' AND b.claustyp=''Q'';
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
In contrast, main interrogative clauses often have their interrogative marker embedded deep within, following an initial subordinator clause.
SELECT b.word,b.gntnum,f.gntnum,f.report,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND b.marker$''I'';
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr

*this sqlnum=1892
SELECT b.gntnum,b.mcptr,b.hdptr,b.rptr,a.fragment,a.* FROM gnt a,gnt b,lexeme l ;
	WHERE b.lemma=l.lemma AND a.gntnum=b.mcptr AND (b.marker$''IR'' OR b.marker=''C'' AND b.report=''SCONJ'');
	AND a.gntnum2<b.gntnum2 AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 201, 282, N'ALLA ,DE   ,GAR   ,KAI  ,OUN all have a limited set of REPORT that they may take.
for conditions under which KAI may have report=SCONJ, see sqlnum=325

*former report before 26Jan when it was simplified using grel
This SQL now has so many exceptions that is is about meaningless as a constraint.
sele * from gnt where report>'' '' AND LEFT(lemma,5)$''ALLA ,DE   ,GAR   ,KAI  ,OUN  '' AND NOT report$''MCONJ'' AND NOT LEFT(lemma,1)+ALLTRIM(grel)$''AK,ABCPLX,AADVRS,DK,KBOTH,KK,KTHEN,KALSF,KALSEV,KKBCR,KKBD2,KBCPLX,'' and not LEFT(lemma,1)+ALLTRIM(report)$''DBAPP,DBDE'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 251, 283, N'Normally non-postpositive MCONJ (mostly KAI) should follow punctuation,
	i.e. it should be the first word in the punctuation string (a little different from the first word in the head structure)
Note that this is largely a check on NU punctuation.
The biggest exception in NU punctuation is parenthetical clauses (report2=PAREN or once EPEX).
Also one of the Lucan EGENETO constructions.
There are a couple of cases where the KAI continues the relative clause loosely (independently) report2=RCONT.
There are two cases where it appears that it would have been more consistent to punctuate: report2=PUNCT.

*former sql prior to 30Nov2011
sele b.* from gnt a,gnt b where b.report>'' '' AND ''MCONJ''$b.report and a.gntnum+1=b.gntnum AND not EMPTY(a.lxclass) AND NOT ALLTRIM(LEFT(b.lemma,5))$''GAR,DE,OUN,TE,MEN,MENTOI,ARA,'' AND b.semfunc<>''PAREN'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 501, 284, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 503, 285, N'The nonpostpositive main conjunction (MCONJ mostly KAI and ALLA) must be first in its clause
(except it is possible for AC to precede it).
sqlnum=503 is more specific than the general sqlnum=501
	which includes subordinate clausal conjunctions 
	and postpositive main conjunctions

The AC exception is significant because both articles and conjunctions are starters, but in almost all occurrances, the conjunction PRECEDES the article! The exception occurs in a quote containing a main conjunction.

ARA seems to vacilate, sometimes postpositive, sometimes not.
This is the start of a breakdown of the mega sqlnum=239 for conjunctive starters in general', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 754, 286, N'*sqlnum prior to 14Nov2011 when report was differentiated by hfunc and grel was added to the system to handle reports with unspecified hfunc.
sele * from gnt where lemma=''KAI '' AND NOT report$''ALSEV,ALSF ,BOTH ,K    ,MCONJ,SCONJ,      '' into cursor temp1


1AUG2010 KAI simplification completed. 
1. Adverbial
	ALSEV		203		(head-unspecified Bx)
	ALSF		132		(head-specified BV)
2. coordinating conunctive
	BOTH		13
	K			1986
3. main conjunctive
	MCONJ	427
4. subordinating conjunctive
	SCONJ	2

SELECT report,fpair,count(*) FROM gnt WHERE lemma=''KAI '' AND report>'' '' GROUP BY report,fpair
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1076, 287, N'If the report has a conjunctive function (dfunc=C) then its hfunc should equal the lxcat of its head (except MCONJ with hfunc=V may go on a nonverb fragment).
25Jan2012
*previous sql prior to 28Dec14
sele a.lxcat,b.report,b.hfunc,b.gntnum,a.phras2 from gnt a,gnt b where a.gntnum=b.hdptr AND b.dfunc=''C'' AND a.lxcat<>UPPER(b.hfunc) AND a.lxcat+b.hfunc<>''Pb'' AND NOT (b.report=''MCONJ'' AND ''FRAG''$a.phras2) into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1102, 288, N'While prepositional reports have not been as extensively separated as reports with verbal class=fnp, they have still been separated extensively as one of the 6 big syntagmas: NfPpJn.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1321, 289, N'This error means that the report belongs to a grel that requires a semfunc but the requirement has not yet been posted in report.reqsemfunc
The fix is usually to make report.reqsemfunc=R

Many reports require gnt.semfunc (report.reqsemfunc=R), particularly report=B.
Reports with dfunc=B are different from reports with dfunc=S/J because they are more frequent and undifferentiated in report=B (where semfunc is needed) and more infrequent and differentiated in report<>B (where semfunc is theoretically not needed).
This sqlnum=1321 takes the requirement a step higher beyond report and requires report.reqsemfunc=R for all reports of a grel. 
It helps with consistency.
It is part of the semfunc normalization project.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1768, 290, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1769, 291, N'this error indicates that some occurrence is coded with report=MCONJ, but is not first (as marker) in unit,
	or is not earlier than fifth word in unit if postpositive.
There are two exceptions:
1 if the MCONJ is on a fragment
2 if the MCONJ is on a main clause with the articular quote (which is also a marker but one that precedes the MCONJ).
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1846, 292, N'The policy for coordinating MCONJ is that it must go with the first conjunct if the  head is coordinated
	or on the first independent clause if the head is not a conjunct
	or possibly on the first independent clause after the colon if the head not a conjunct.
	
This sqlnum=1846 enforces the first condition,
	and slqnum=1847 enforces the second and third conditions.

Inferrential or other non-coordinating MCONJ may fall whereever the author puts it,
	but internal MCLAU can and should generally be converted into a regular coordinate conjunction if possible,
	but an exception is made for the first coordinate MCONJ after a colon.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1849, 293, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (77, 1850, 294, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 30, 295, N'19Apr19 new SQLnum=30
SELECT b.gntnum,b.word,a.* FROM gnt a,gnt b WHERE a.class=''f'' ;
	AND (a.report>'' '' OR a.hdptr>0 OR a.report$''IMCLA,ISCLA'' OR a.fragment=''I'') AND a.period=b.period ;
	AND b.class=''f'' and (b.hdptr=0 and b.fragment<>''I'' AND NOT b.report$''IMCLA,ISCLA'' AND a.report='' '')

*old sqlnum=30, seemed to produce false positives
sele sen from gnt where class=''f'' group by sen having sum(IIF(hdptr>0 OR report$''IMCLA,ISCLA'' OR fragment=''I'',1,0))>0 AND sum(IIF(hdptr>0 OR report$''IMCLA,ISCLA'' OR fragment=''I'',0,1))>0 into cursor (into1)

complete = hdptr>0 OR report$''IMCLA,ISCLA'' OR fragment=''I'' for all members,     (both or either)
this sql looks for sentences with some complete and some incomplete


***********************
cnt = the number of expanded words in the bk-sen
hit =  the number of expanded words in the bk-sen comple filled out
finfin = the number of finite verbs finished - completely filled out
finunfin = the number of finite verbs unfinished - not completely filled out.


*************************************Junk?
bk,sen,count(*),sum(IIF(hdptr>0 OR report=''ICLAU'' OR report=''IFRAG'' OR phras=''ICLAU'' OR phras=''IFRAG'',1,0)) as hit, 	sum(IIF(mood=''F'' AND (EMPTY(report) OR EMPTY(phras) OR hdptr=0 AND NOT ALLTRIM(phras)$''ICLAU,IFRAG''), 1,0)) as finunfin,sum(IIF(mood=''F'' AND NOT EMPTY(report) AND not EMPTY(phras) AND (hdptr>0 OR ALLTRIM(phras)$''ICLAU,IFRAG''), 1,0))  as finfin


bk,sen,count(*),sum(IIF(hdptr>0 OR report=''ICLAU'' OR report=''IFRAG'' OR phras=''ICLAU'' OR phras=''IFRAG'',1,0)) as hit, 	sum(IIF(mood=''F'' AND (EMPTY(report) OR EMPTY(phras) OR hdptr=0 AND NOT ALLTRIM(phras)$''ICLAU,IFRAG''), 1,0)) as finunfin,sum(IIF(mood=''F'' AND NOT EMPTY(report) AND not EMPTY(phras) AND (hdptr>0 OR ALLTRIM(phras)$''ICLAU,IFRAG''), 1,0))  as finfin

completeness (either or both):
1. hdptr>0 or phras$''ICLAU,IFRAG''

2. if hdptr>0 or right(phras,4)$''CLAU,FRAG'' then not empty(report)

*if hdptr>0 phras$''ICLAU,IFRAG'' then report>'' ''

*if hdptr>0 then report>'' '' but phras may or may not be empty
hdptr report phras
>		x		x	c
>		x		-	c
=		x	IC/F	c
=		-	IC/F	absolute error
>		-			absolute error

=		x	~IC/F	incomplete
=		-	~IC/F	incomplete



							report=0			
phras=IC/F or hdptr>0	absolute error
not complete				incomplete

iif(hdptr>0 or phras$''ICLAU,IFRAG'',iif(empty(report),9,1),0) complete
iif(hdptr=0 and not phras$''ICLAU,IFRAG'')
sum(iif(hdptr>0 or phras$''ICLAU,IFRAG'',1,0))>0 and sum(iif(hdptr=0 and not phras$''ICLAU,IFRAG'',1,0))>0', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 31, 296, N'*period is almost complete


sele period,count(*) from gnt where class>'' '' group by period having count(*)>3 and sum(iif(hdptr>0 or fragment=''I'' or report$''ISCLA,IMCLA'',1,0))<count(*)  && this means the period has more than 3 completed words
and less than all completed words.

sele period,count(*) from gnt where class>'' '' group by period having count(*)>3 and sum(iif(hdptr>0 or fragment=''I'' or report$''ISCLA,IMCLA'',1,0))<count(*) and sum(iif(hdptr>0 or fragment=''I'' or report$''ISCLA,IMCLA'',1,0))>count(*)-3 into cursor (into1)

*former sql prior to 21Oct13 when the sencmpl was logically changed from sen to period.

the sentence is partially complete
sele sen,count(*) from gnt where class>'' '' group by sen having count(*)>3 and sum(iif(hdptr>0 or phras2=''IFRAG'' or report$''ISCLA,IMCLA,IPART'',1,0))<count(*) and sum(iif(hdptr>0 or phras2=''IFRAG'' or report$''ISCLA,IMCLA,IPART'',1,0))>count(*)-3 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 32, 297, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 43, 298, N'This error indicates that the singular finite verb does not agree with the plural nominative dependent and lacks a numbexcep code licencing the exception.

*predicate nominatives do not need to agree in number and neither do direct discourse fragments.


*for plural dep with sgl verb
SELECT a.fragment,b.fragment,a.numbexcep,b.numbexcep,b.word,b.report,b.dfunc,b.acfpair,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class=''f'' AND a.numb=''S'' AND b.case=''N'' AND b.numb=''P'' AND b.report<>''PNS'' AND b.report<>''PNJ ''AND b.report<>''VOC'' AND NOT b.report$''CIRD ,CALLN'' AND a.fragment<>''I'' AND b.fragment<>''D'' AND NOT b.numbexcep$''ONTA''

*for sinular dep with plural verb: older sql version before 11Jun17
SELECT a.fragment,b.fragment,b.word,b.report,b.dfunc,b.acfpair,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class=''f'' AND a.numb=''P'' AND b.case=''N'' AND b.numb=''S'' AND b.report<>''SUBJ'' AND b.report<>''PNS'' AND b.report<>''VOC'' AND a.fragment<>''I'' AND b.fragment<>''D'' AND NOT b.report$''BJNOM,BEACH''

generally, the nominative dependent of a singular verb must be singular, particularly a circumstantial participle.
But if it is neuter, it may be plural.
Also a nominative plural independent fragment as discourse object may depend on a singular verb
sele a.word,a.report,a.excode,b.* from gnt a,gnt b,corresp c where a.case=''N'' AND b.class=''f'' AND NOT a.report$''SUBJ ,PNS  '' AND a.numb=''P'' AND b.numb=''S'' and a.gntnum=c.subgntnum and b.gntnum=c.gntnum AND NOT ''n''$a.excode AND a.gend+a.numb+b.numb<>''NPS'' AND NOT a.phras2=''FRAG '' into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 50, 299, N'*inf=N means this report may not have any inferior (TERMINAL)
*(but coordinate constructionss may be "inferiors"
*(but a thing may exceptionally have inferiors if it is an ifrag
sele MAX(a.gntnum),a.grel,b.grel,count(*) from gnt a,gnt b,grel c where c.inf=''T'' AND a.grel=c.grel AND a.gntnum=b.hdptr AND b.grel<>''K '' AND a.fragment<>''I'' group by a.grel,b.grel into cursor (into1)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 90, 300, N'*if report.rcase $ ''NGADV'' 
	then the report.rcase must = gnt.case.
*exceptions are made for
*1 case='' ''
*2 phras=''FRAG'' (but see fragrel for constraints on even these cases)
*3 gramclas=pronoun and excode shows "attraction" (29Oct11 attraction, gnt.attrac, was subsumed under the gnt.casexcep)
*4 known exceptions in gnt.casexcep.
(29Oct11, case exceptions are so critical to grammatical relations, which are case-determinant for the majority, 
(that case exceptions were removed from the general exapproved system, contrary to general centralizing policy, and given a gnt.column)

*4 excode shows case exception (excode now eliminated)

SELECT * from gnt a,exapproved b WHERE a.gntnum=b.gntnum AND INLIST(b.sqlnum,90,435) AND a.phras2=''RP'' INTO CURSOR attraction

**************attraction (see sqlnum=435)
This sql shows that the attracted relative pronoun always changes to G/D in accordance with the REPORT rcase of the clausal verb (showing the function of the relative clause as a whole in its matrix)
sele a.gntnum,r.rcase,a.case,a.caseder,v.caseder as clausal_caseder,v.report from gnt v,gnt a,report r where left(a.phras2,2)$''RP/QP'' and a.report=r.report AND rcase$''NGADV'' AND a.case>'' '' AND rcase<>a.case AND a.phras2<>''FRAG'' and v.gntnum=a.rptr into cursor temp1

attraction of the case of the relative pronoun occurs from accusative to genitive/dative
Also in 2 instances the dative is attracted to the genitive.

*********Dec09 the excodes have been eliminated (see exapproved.dbf)
*formerly I had a general c excode, but excode=a only operated with gramclas=O.
*but LK 1:3 had an attraction with LOGWN also, so I removed the gramclas=O restriction on excode=a Dec 07.




******19Oct09 the former sql was changed when rpt3/rpt4 were eliminated.
sele * from rpt3 where rcase$''NGADV'' AND case>'' '' AND rcase<>case AND phras2<>''FRAG'' AND not ''a''$excode  AND NOT ''c''$excode into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 148, 301, N'*this error indicates that fragment=Deven though the report is not direct discourse

*sqlnum=148 and 155 are the only constraint on phras2=FRAG itself.
*Frequently, phras2=FRAG is an excepting condition in some other constraint, because fragments tend to disobey the normal constraints.
*The purpose of phras2=FRAG is first to identify the very important characteristic of the structure, and second to exempt it from many normal sentence syntax requirements.

*this sql shows the frequency of such exemption sql''s:
SELECT * from syntxsql WHERE ''FRAG''$wholesql AND NOT ''IFRAG''$wholesql AND obs=0

*former sql before gnt.discours was replaced by disc.disctyp
sele gntnum from gnt where hdptr>0 and phras2=''FRAG'' and not report$''DD   ,SUBJD'' and not discours=''d'' into cursor temp1
It is possible that the callset needs to be changed to hier to run after disc.dbf is recreated.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 179, 302, N'Some reports always report to a superior with a specific phras (given by report.sphras)

SELECT a.report,count(distinct b.phras) sreport,MIN(b.phras),MAX(b.phras),count(*) FROM gnt a,gnt b WHERE b.phras<>''FRAG'' AND a.hdptr=b.gntnum AND a.report>'' ''  GROUP BY a.report INTO CURSOR temp1

(Exception, excode=''V'', a vocative may report to claustyp=SCLAU with report=''DD'')

sqlnum=149 prohibits 2 kinds of report (ICONJ,DCONJ etc) per lemma (word=EI, etc) across various occurances of lemma 
sqlnum=181 prohibits 2 subordinates (ICONJ,DCONJ etc)  (whether ths same kind or not) per 1 finit verb occurance (hdptr=gntnum).
sqlnum=179 prohibits 2 kinds of superior clause types (phras=ICLAU,RCLAU etc) for a given report (ICONJ,DCONJ etc)

149 each of these particular conjunction lemma only has one report value over all its occurrances in gnt
181 each occurance of a finite verb (clause leader) has at most one primary conjunction (subord) [excep report=CONJ2]
179 each kind of conjunction report has reports to only one kind of superior phras.

see related sqlnum 149,179,181

This SQL 181 is broader than the other 149 because it includes words like INA
This SQL 181 goes from 1 verb occurance to any subordinate conjunction,
	while SQL 179 goes from all occurances of a certain report to ther superior phras. 181 and 179 are like complements.
	but 179 is not confined to occurrances.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 412, 303, N'

*24Apr10 new sql expanded to distal sib
SELECT dncat,periodcmpl,gntnum from gnt WHERE report=''OC'' AND NOT hdptr in (sele gntnum from gnt WHERE ''FRAG''$phras2) and NOT hdptr*1000000+octhanptr in (sele gntnum*1000000+subgntnum from corresp) and NOT hdptr*1000000+octhanptr in (sele hdptr*1000000+gntnum FROM gnt)
consider expanding OC sib to distal sib.
***********old sql
sele b.* from gnt a, gnt b where a.gntnum=b.octhanptr AND b.report=''OC'' and a.hdptr<>b.hdptr and not ''FRAG''$a.phras2 into cursor temp1

*positives
SELECT dncat,periodcmpl,gntnum from gnt WHERE report=''OC'' AND NOT hdptr in (sele gntnum from gnt WHERE ''FRAG''$phras2) and ( hdptr*1000000+octhanptr in (sele gntnum*1000000+subgntnum from corresp) or hdptr*1000000+octhanptr in (sele hdptr*1000000+gntnum FROM gnt))
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 446, 304, N'26Nov2011 hfunc=P was extended to lxcat=B/J and occasionally an articular adjective with lxcat=J could take an object and thus have internal hfunc=s and P.

sele hdptr from gnt where hdptr>0 AND not empty(hfunc) AND periodcmpl>0 AND upper(hfunc)<>hlxcat and not report in (sele report from report where coordadv=''Y'') group by hdptr having count(distinct hfunc)>1 into cursor temp1

prior to 26Nov11
sele hdptr from gnt where hdptr>0 AND not hfunc$''x '' AND periodcmpl>0 AND upper(hfunc)<>hlxcat and not report in (sele report from report where coordadv=''Y'') group by hdptr having count(distinct hfunc)>1 into cursor temp1

*prior to 23Feb10
sele hdptr from gnt where hfunc>'' '' AND periodcmpl>0 AND upper(hfunc)<>dncat and report<>''NECB'' and report<>''BBC'' and report<>''ALSB'' group by hdptr having count(distinct hfunc)>1 into cursor temp1

No head ever has more than one nondefault hfunc.
(As a corelary, no word can have more than two different-value proper hfunc or more than 3 functions (trifunctional)
If a word has dual hfunc, it is sibling bifunctional or trifunctional.

(Exception Sep09 after reclassification and report=NECB,BBC,ALSB. it is now possible to have an NECB as a second hfunc inversion where it equals the standardized dfunc, so the principle is fairly compromised)
(Another way to restated the exception to the rule is "in the core".


Dual hfunc means that the word has two or more hfunc and there are two kinds (default and nondefault where subord.dncat<>subord.hfunc)
(proper hfunc is stored in the dependent row).
Normally all hfunc of a particular head are the same, but a dual hfunc word has two different hfunc.
Each word may have a max of 2 different proper hfunc, the default hfunc (hfunc=dncat) and one non-default hfunc (hfunc<>dncat).

Proper dnrole (head role) is the relation between hfunc and dncat .
The default dnrole is S=standard for standard dncat=JBS, and O=organizer for organizer dncat=VP.
All non-default hfunc are standard. So the nondefault hfunc dnrole is R=replacement for standard dncat=JBS, and T=transformation for organizer dncat=VP.
Therefore dual hfunc always have default-dnrole:nondefault-dnrole=S:R or O:T.

(For organizer words (dncat=V/P) they are O=original default organizer function (V or P hfunc=dncat) plus T=transformation (into a standard function )
For standard (dncat=S/J/B) words they are S=original default standard function (hfunc=dncat) plus R=replacement (with a different standard function))
C/A/Z are never hfunc


******************************** table of possible dual hfunc (for trifunctional or sibling bifunctional words), tripple hfunc never occur
							default	
		dncat			1st	hfunc		2nd hfunc		1st dnrole		2nd dnfole
standard		J		standard	J			S					S=standard	R=replacement [note: role=S/R/T/Z are all func=S=standard]
			B					B			S					S				R
			S					S			B/J					S				R
organizer		P		organizer	P			B/J/S				O=organizer	T=transformation [would be Z=standardized for uprole]
			V					V			B/S					O				T
SELECT DISTINCT MIN(dncat),MIN(hfunc),MAX(hfunc),MIN(dnrole),MAX(dnrole) FROM gnt WHERE periodcmpl=1 AND class>'' '' AND hfunc>'' '' GROUP BY hdptr HAVING count(distinct hfunc)>1 INTO CURSOR temp1

It is possible for unifunctional heads not to have the default hfunct toward any dependent.
But all heads with dual hfunc have  one non-default hfunc and the default hfunc as the other one.
dual hfunc words may have max 2 dnroles and only one hfunc per dnrole:  (dnrole=S/O:hfunc=dncat) and (dnrole=R/T:hfunc=J/B/S)

*****it is possible for standard word with only one hfunc to have two different replacement functions (dfunc<>hfunc)
SELECT a.gntnum,b.dnrole,b.dncat,b.hfunc,a.dfunc from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.uprole=''R'' AND a.dfunc<>b.hfunc AND b.dnrole<>''S''
for example the adjective has an article but acts as an adverb toward its head.

SELECT a.gntnum,b.dnrole,b.dncat,b.hfunc,a.dfunc from gnt a,gnt b WHERE a.gntnum=b.hdptr and a.dfunc$''SBJ'' AND b.hfunc>'' '' AND a.upcat<>a.dfunc AND a.dfunc<>b.hfunc AND b.dncat<>b.hfunc

for example the adjective has an article but acts as an adverb toward its head.


4Jun11 the only dual hfunc are:
Pb/Pj/Ps
Vb/Vj/Vs
bs/js
(organizer word has standard hfunc, or substantivized word also has adjectival or adverbial modifier.


SELECT hdptr,hfunc from gnt WHERE periodcmpl=1 AND hdptr>0 AND hfunc<>''x'' GROUP BY hdptr,hfunc INTO CURSOR temp1
SELECT DISTINCT a.hfunc,b.hfunc FROM temp1 a,temp1 b WHERE a.hdptr=b.hdptr AND a.hfunc<b.hfunc
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 524, 305, N'Although the conjunction DE is very frequent with verbs, it is seldom used to coordinate nonverbal conjuncts.
When it is used for nonverbal conjuncts, it is used in an elliptical expression.
Usually it introduces a detached conjunct.
It is the second word in a phrase set apart by a comma by the NU editors, to indicate that it is contrasted with the prior conjunct.
It also may be part of elliptical constructions 6,11,12.
Unlike KAI, DE is seldom used as an adverb.

Unlike DE, KAI is both a verbal and a nonverbal conjunction.
 
 (see related superset sqlnum=784, which may be logically superceded by this more precise sqlnum=524)
 
DE may have nonverbal conjuncts if it is preceded by the comma or is part of the elliptical constructions 6,11,12 or if its conjunct has adverbial modifiers.



*former sql prior to 6Dec2010:
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) into cursor temp1

*former sql 6Dec2010
*Then I discovered that all the cnstnum 6,11,12 had the second exception also and so the construction condition was logically superfluous and I removed it
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) and NOT b.kaigrp in (select x.kaigrp from gnt x,gnt y where x.kaigrp>0 and x.gntnum=y.hdptr and y.dfunc=''B'') into cursor temp1

* Here is the NOT IN sql, but it is too inefficient (converting to inner join is not feasible because it is a NOT exist problem)
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) and not (b.kaigrp>0 and b.kaigrp in (select x.kaigrp from gnt x,gnt y where x.gntnum=y.hdptr and y.dfunc=''B'')) into cursor temp1

sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11,12)) and NOT b.kaigrp in (select x.kaigrp from gnt x,gnt y where x.kaigrp>0 and x.gntnum=y.hdptr and y.dfunc=''B'')) into cursor temp1

*the outer join is not equivalent to not exist
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a INNER JOIN gnt b ;
	ON a.gntnum=b.hdptr and b.lemma=''DE '' and a.lxclass<>''V'' and not ''FRAG''$a.phras2;
	INNER JOIN gnt c ON c.gntnum3+2=b.gntnum3 AND NOT c.word='','';
	LEFT OUTER JOIN cnstpart5 d ON b.gntnum=d.gntnum and  INLIST(cnstnum,6,11,12);
	LEFT OUTER JOIN gnt x ON b.kaigrp>0 and b.kaigrp=x.kaigrp ;
	LEFT OUTER JOIN gnt y ON x.gntnum=y.hdptr and y.dfunc=''B'';
	WHERE ISNULL(d.gntnum) and (b.kaigrp=0 or b.kaigrp>0 and ISNULL(y.dfunc));
	INTO CURSOR TEMP1
	

*the not exist variant takes the same time as the not in variant
sele c.bkchapvers,C.word,b.gntnum,b.word,b.report from gnt a,gnt b,gnt c where a.gntnum=b.hdptr AND b.lemma=''DE '' AND NOT a.class$''fnp'' AND NOT ''FRAG''$a.phras2 AND c.gntnum3+2=b.gntnum3 AND NOT c.word='','' AND NOT EXIST (sele d.gntnum from cnstpart5 d where b.gntnum=d.gntnum and INLIST(d.cnstnum,6,11,12))  and NOT EXIST (sele x.gntnum from gnt x,gnt y WHERE x.kaigrp>0 and b.kaigrp=x.kaigrp and x.gntnum=y.hdptr and y.dfunc=''B'')', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 539, 306, N'This sql was split off from former 224 on 17Oct2011 when the report.hfunc=''x'' was changed in gnt to mean that it could have any hfunc and syntxsql1.prg was changed to choose the hfunc that would cause no new hfunc to be added to the syntagma.

*former sql prior to 17Oct2011
sele a.report,a.claustyp,a.phras2,r.dfunc,r.hfunc,b.dfunc,b.hfunc,b.* from gnt a,gnt b,report r where a.gntnum=b.hdptr and b.report=r.report AND b.dfunc+b.hfunc<>r.dfunc+r.hfunc and a.hdptr>0 and a.dfunc<>''C'' and a.phras2<>''FRAG'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 545, 307, N'27Dec09 here is a sample response

Step 1
the proposed reportcc.dbf
SELECT report,dnclass as hclass,class as class,count(*) FROM gnt WHERE report>'' '' AND dncat>'' ''GROUP BY report,dnclass,class INTO CURSOR temp1

step 2
the proposed additions
sele * from temp1 where not report+hclass+class in (sele report+hclass+class from reportcc) into dbf tempdbf2

*step 3
*the review of the previous reports
SELECT * from reportcc WHERE report in (sele report FROM temp2) OR report=''TCL''

step 4
*acceptence of the additions
SELECT reportcc
APPEND FROM tempdbf2
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 665, 308, N'This error means that the report may not lack report.rcase because grammatical relations largly by case.
And it is GNTGC policy to extend case specification the non-case relations that may possibly be filled by case words.

This constraint constrains report.dbf to have rcase>'' '' if gnt.case>'' '' for the matching report.
It is a constraint on report.dbf, not on any specific report or lexeme or occurrance.

The identical constraint could be written (once removed) from the perspective of reportcc.dbf:

sele * from reportcc where class$''NOoAJp'' and report>'' '' AND NOT report in (sele report FROM report WHERE rcase>'' '') into cursor temp1

*****prior to 21Nov2011 this sql was:
sele * from gnt where case>'' '' and report>'' '' AND NOT report in (sele report FROM report WHERE rcase>'' '') and not report$''IPART,IFRAG'' into cursor temp1
Then it was discovered that sqlnum=1028 was a functional duplicate of 665.
Since 1028 was slightly faster, it replaced 665 and 1028 was made obsolete.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 685, 309, N'There are still possibly too many reports with anarthrous substantival prepositions (25% anarthrous)

sele art,count(*),count(distinct report) from gnt where dfunc=''S'' AND class$''PM'' group by art into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 790, 310, N'On 24Nov2011 prepositional head component function was extended to lxcat=B/J.
sele * from gnt where hfunc$''PV'' AND hlxcat>'' '' AND hfunc<>hlxcat AND NOT hdptr in (sele gntnum FROM gnt WHERE ''FRAG''$phras2) into cursor temp1

former sql prior to 24Nov2011
sele * from gnt where hfunc$''PV'' AND hlxcat>'' '' AND hfunc<>hlxcat AND NOT hdptr in (sele gntnum FROM gnt WHERE ''FRAG''$phras2) into cursor temp1

30May11 claustyp->claustyp
organizer_hfunc_p_v_only_comesfrom_claustyp_hdwrd_p_v

This constraint confines organizer hfunc V/P from occurring with any but claustyp dncat, unless the dependent depends on a fragment.
Presumably the violation will not occur because hopfully the web of constraints prevent it and it is technically redundant.
The main point of the constraint is to demonstrate the reason for the claustyp and standard categories in GNTGC.

claustyp (organizer) categories VP usually have organizer head component functions but may also have standard hfunc SJB/C.
But standard or conjunctive categories SJB/C may never take organizer hfunc VP.
Organizer hfunc are confined to claustyps, but Standard hfunc are not confined.

VP are categories that regularly take objects. Standard categories do not regularly take objects (acdfunc=O), although they may occasionally.
These broad distinctions in the typical head component functions (behavior) of the categories legitimize the division of categories into the two general kinds of categories:
	claustyp and standard (with conjunctive being completely different from the other two, in the conjunctive web).

This is distribution data that justifies the category-function system and its three kinds of categories.
It demonstrates that the DR category-function system derives from the discovered inherent nature of Greek and not from the invention of the gramatical theory.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 814, 311, N'This error indicates that negptr is not the 1st or 2nd matrix verb of the negative
	(and the head of the negative is not a fragment).

Fix it by pointing the negptr to the 1st or 2nd matrix verb.


sele a.negptr,a.mvptr,m.mvptr,h.phras2,a.* from gnt a,gnt m,gnt h where a.negptr>0 and h.gntnum=a.hdptr and m.gntnum=a.mvptr AND a.negptr<>a.mvptr and a.negptr<>m.mvptr and h.phras2<>''IFRAG'' into cursor temp1


**A variant of this sqlnum=812
sele a.negptr,a.mvptr,h.phras2,a.* from gnt a,gnt h where a.negptr>0 and h.gntnum=a.hdptr and h.phras2<>''IFRAG'' and a.negptr<>a.mvptr and a.mvptr>0 and a.mvptr in (sele gntnum from gnt x where a.negptr=x.mvptr)


**************The attempt below was made prior to the establishment of mv2neg.dbf
sele distinct c.gntnum from gnt a,gnt b,gnt c,cnstpart5 d,cnstpmast e where c.report=''NEC'' AND b.gntnum=c.hdptr AND b.class$''p'' AND b.dfunc$''JS'' AND a.gntnum=b.hdptr AND a.lxclass=''V'' AND c.gntnum=d.gntnum AND d.cnstnum=e.cnstnum AND d.cnstpart=e.cnstpart AND NOT e.negmorul$''OM'' AND a.gntnum=c.negptr into cursor mv2q813

sele distinct a.gntnum from gnt a,gnt b,cnstpart5 c,cnstpart5 d,gnt e,gnt f,gnt h where b.gntnum=a.hdptr AND a.negmo>'' '' AND a.gntnum=c.gntnum AND INLIST(c.cnstnum,7,11) AND c.cnstpart=''N'' AND a.periodcmpl=1 AND b.unit=''SCLAU'' AND c.cnstnum=d.cnstnum AND c.cnstgrp=d.cnstgrp AND d.cnstpart=''n'' AND d.gntnum=e.gntnum AND f.hdptr=e.gntnum AND f.report=''SCONJ'' AND h.gntnum=a.mvptr AND h.mvptr=a.negptr into cursor mv2q816

sele a.gntnum from gnt a,gnt b,gnt c where a.report=''NEC'' AND a.mvptr=c.gntnum AND c.mvptr=b.gntnum AND c.class=''n'' AND b.lxclass=''V'' AND a.gntnum2<b.gntnum2 AND b.gntnum2<c.gntnum2 AND a.negptr=b.gntnum into cursor mv2q817
sele a.gntnum,a.negmo,a.word,a.report,c.report,c.class,c.mood,b.report,b.mood from gnt a,gnt b,gnt c where a.negmo>'' '' AND a.mvptr=c.gntnum AND c.mvptr=b.gntnum AND c.class$''pn'' AND b.lxclass=''V''  and a.negptr=b.gntnum and a.negptr=b.gntnum into cursor mv2q818

sele a.negptr,a.mvptr,m.mvptr,h.phras2,a.* from gnt a,gnt m,gnt h where a.negptr>0 and h.gntnum=a.hdptr and m.gntnum=a.mvptr AND a.negptr<>a.mvptr and a.negptr=m.mvptr and h.phras2<>''IFRAG'' ;
	and not a.gntnum in (sele gntnum from mv2q813);
	and not a.gntnum in (sele gntnum from mv2q816);
	and not a.gntnum in (sele gntnum from mv2q817);
	and not a.gntnum in (sele gntnum from mv2q818);
	into cursor temp3
*16 left
	
	
sele c.gntnum from gnt a,gnt b,gnt c,cnstpart5 d,cnstpmast e where c.report=''NEC'' AND b.gntnum=c.hdptr AND b.class$''p'' AND b.dfunc$''JS'' AND a.gntnum=b.hdptr AND a.lxclass=''V'' AND c.gntnum=d.gntnum AND d.cnstnum=e.cnstnum AND d.cnstpart=e.cnstpart AND NOT e.negmorul$''OM'' AND a.gntnum=c.negptr ;
union sele a.gntnum from gnt a,gnt b,cnstpart5 c,cnstpart5 d,gnt e,gnt f,gnt h where b.gntnum=a.hdptr AND a.negmo>'' '' AND a.gntnum=c.gntnum AND INLIST(c.cnstnum,7,11) AND c.cnstpart=''N'' AND a.periodcmpl=1 AND b.unit=''SCLAU'' AND c.cnstnum=d.cnstnum AND c.cnstgrp=d.cnstgrp AND d.cnstpart=''n'' AND d.gntnum=e.gntnum AND f.hdptr=e.gntnum AND f.report=''SCONJ'' AND h.gntnum=a.mvptr AND h.mvptr=a.negptr ;
union sele a.gntnum from gnt a,gnt b,gnt c where a.report=''NEC'' AND a.mvptr=c.gntnum AND c.mvptr=b.gntnum AND c.class=''n'' AND b.lxclass=''V'' AND a.gntnum2<b.gntnum2 AND b.gntnum2<c.gntnum2 AND a.negptr=b.gntnum ;
union sele a.gntnum from gnt a,gnt b,gnt c where a.negmo>'' '' AND a.mvptr=c.gntnum AND c.mvptr=b.gntnum AND c.class$''pn'' AND b.lxclass=''V''  and a.negptr=b.gntnum and a.negptr=b.gntnum into cursor tempxx

SELECT DISTINCT a.gntnum FROM gnt a,gnt b WHERE a.negptr>0 AND a.mvptr=b.gntnum AND a.negptr=b.mvptr INTO CURSOR tempxy
SELECT * from tempxx UNION sele * from tempxy
*first and third cover the territory. (sqlnum=816+818)

*I need to review the logic of this. What does it show???
SELECT b.class,c.class,a.negmo,count(*) FROM gnt a,gnt b,gnt c WHERE a.negptr>0 AND a.mvptr=b.gntnum AND a.negptr=b.mvptr and b.mvptr=c.gntnum group by b.class,c.class,a.negmo into cursoR tempxz


SELECT b.class,c.class,a.negmo,''O'' as v2MO,count(*) FROM gnt a,gnt b,gnt c WHERE a.negptr>0 AND a.mvptr=b.gntnum AND a.negptr=b.mvptr and b.mvptr=c.gntnum and c.mood=''I'' group by b.class,c.class,a.negmo ;
	union SELECT b.class,c.class,a.negmo,''M'' as v2MO,count(*) FROM gnt a,gnt b,gnt c WHERE a.negptr>0 AND a.mvptr=b.gntnum AND a.negptr=b.mvptr and b.mvptr=c.gntnum and c.mood<>''I'' group by b.class,c.class,a.negmo into cursoR tempxz
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1008, 312, N'18Nov19
The uses of substantival nominative dependents of verbs:
This error indicates that the nominative dependent of a verb is not a fragment and not a case exception and not one of the four regular nominative dependents
1.	subject grel=SUBJ
2.	predicate complement grel=OCS
3.	vocative grel=VOC
4.	report=OCALN
The sample size of this absolute rule is over 4000

SELECT * FROM gnt WHERE fpair=''SV'' AND case=''N'' AND EMPTY(casexcep) AND NOT fragment$''DI'' AND NOT grel$''SUBJ  ,VOC  ,PCS  '' AND report<>''OCALN''

SELECT acfpair,grel,COUNT(*) FROM gnt WHERE fpair=''SV'' GROUP BY acfpair,grel
Note that substantival nominative dependents of adverbs and substantivals (grel=OC, APP, NPEND, TCLF) are also common.

****sqlnum=1008 before 18Nov19 when it was broadened from nominative dependents of participles to all verbs
sele b.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.fpair=''SV'' AND b.case=''N'' AND a.class=''p'' AND NOT b.report$''SUBJP ,PCSP  ,CALL ,PCSPV'' AND NOT b.fragment$''ID'' into cursor (into1)

generally the nominative absolute participle is not acknowledged
Most nominative dependents of participles are predicate complements or CALL (a kind of predicate complement)
It is also possible to have the distributive or EACH type of pronominal "subject" of a circumstantial participle.

sele b.report,count(*) from gnt a,gnt b where a.gntnum=b.hdptr AND b.fpair=''SV'' AND b.case=''N'' AND a.class=''p'' AND NOT ''FRAG''$b.phras2 group by b.report
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1069, 313, N'This errror indicates that a prepsition is given an adjectival internal head component function (by its dependent report),
	but the internal head component function of prepositions should be confined to Ps
	
	
sele husc
brow last for hlxcat=''P''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1076, 314, N'If the report has a conjunctive function (dfunc=C) then its hfunc should equal the lxcat of its head (except MCONJ with hfunc=V may go on a nonverb fragment).
25Jan2012
*previous sql prior to 28Dec14
sele a.lxcat,b.report,b.hfunc,b.gntnum,a.phras2 from gnt a,gnt b where a.gntnum=b.hdptr AND b.dfunc=''C'' AND a.lxcat<>UPPER(b.hfunc) AND a.lxcat+b.hfunc<>''Pb'' AND NOT (b.report=''MCONJ'' AND ''FRAG''$a.phras2) into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1118, 315, N'This error indicates that a general rule has been broken. See if it is actually broken (and add exgntnum) or just miscoded.
It should be examined carefully since it is exceptional.
Normally when organizers (lxcat=V/P) are substantivized with the genitive, they are so completely substantivized that they do not have any organizer head component functions left.
For examlpe, second position participles or adjectives cannot take genitives. Substantival relative clauses or interrogative clauses cannot take genitives.
Adjectival articular participles often have verbal head component functions toward objects but never genitives, and substantival articular participles often have substantival head component functions toward genitives but exclude objects.
It even occurs that participles with objects (a.hfunc=V) also take appositives/epexegetical (a.hfunc=s), but they do not take genitive (a.hfunc=s).
Even though appositive/epexegetical and genitive both have verbal (external) head component functions, they license objects differently.
Genitive and organizer headfunctions do not mix with the same head.
This general rule is not something that seems intuitively obvious or necessary. It is merly discovered heuristically as part of the incidental grain of the language in practice.


An exception to this general rule is LK 9:17 TO PERISSEUSAN AUTOIS KLASMATWN where dependents of participial PERISSEUSAN AUTOIS has acfpair=SV and KLASMATWN has acfpair=Zs.
(LK 9:17 had not been completed at this time 22Apr12; so there is no exgntnum yet.)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1121, 316, N'This error means the QCLAU or mflcautyp=qxr lack a subordinate with interrog=I.
Look for gnt.interrog or ";" in:
	hierpair (1 or many ranks down)
	next word punctuation
	distil corresp (one ranks down)
	MJ GENOITO
	IFRAG (no trace)
sqlnum=1121 is the converse of sqlnum=483
interrogative constraints are sqlnum=483,801,1121,1351. 483 and 1121 are converse and 1351 is lexical licensing for interrogative words.


sele is,lemma,gntnum,bkchapvers,report,phras2,claustyp,mclauftyp from gnt where periodcmpl=1 and word<>''GENOITO'' and phras2<>''IFRAG'' and (mclauftyp$''qxr'' or claustyp=''Q'') and not gntnum in (sele h.gntnum FROM gnt b,hierpair h WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') and not senp in (sele senp from gnt where word='';'')  and not gntnum in (sele c.gntnum from gnt d,corresp c where d.gntnum=c.subgntnum and d.interrog=''I'')




14Mar13 this old sql was retired
sele * from gnt where mclauftyp$''qrx'' AND periodcmpl=1  AND NOT ''FRAG''$phras2 AND word<>''GENOITO '' and word<>''AGE '' and interrog<>''Q'' AND NOT gntnum in (sele h.gntnum FROM gnt b,hierpair h WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') AND NOT gntnum in (sele h.gntnum FROM gnt b,corresp h WHERE b.gntnum=h.subgntnum AND b.interrog$''Ii'') AND NOT is in (sele is FROM gnt WHERE word='';'' AND interrog=''q'') into cursor temp1

This constraint is a work in progress 3Apr12', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1235, 317, N'see sqlnum=1237', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1237, 318, N'This sql constraint is the converse of sqlnum=1235
They require that all main clauses and fragments (and only main clauses and fragments) have mclauftyp>'' ''.



SELECT mclauftyp,claustyp,phras2,count(*) FROM gnt WHERE (claustyp=''M'' OR ''FRAG''$phras2) GROUP BY mclauftyp,claustyp,phras2
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1244, 319, N'The general hfunc policy is that hfunc should default to hlxcat and not be converted (to nondefault hfunc).
There are three exceptions:
1. the internal head component function of a nonsubstantive is always converted to substantival on the substantivizer dependent (acfpair=Js/Zs) by definition of acfpair (see sqlnum=1245)
2. the head component function of J/B is prepositional because it has an object (see sqlnum=1243 for specific restrictions)
3. the head component function is not B even though the head lxcat=C because the conjunctive web syntagmas (nonterminal) are eliminated by policy unless a.lxcat=a.dfunc=C (see sqlnum=1246) 

distribution of nondefault head uses (comparison between hlxcat and hfunc)
sele hfunc,hlxcat,count(*),ROUND(count(*)/52.39,0) as pct from gnt where hlxcat>'' '' AND hfunc<>''F'' AND UPPER(hfunc)<>hlxcat group by hfunc,hlxcat into cursor temp1.

Note that sqlnum=1244 is redundant with sqlnum=1044 (which constrains hlxcat+hfunc to hus.dbf) under its present form (8Aut12) with 7 nondefault (exception) rows.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1491, 320, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1594, 321, N'This error indicates that the head of a completed independent structure is not marked as an independent main clause or a fragment, contrary to coding policy.

This is an alternate 3-choice equivalent.
sele * from gnt where periodcmpl=''P''  AND class>'' '' AND hdptr=0 AND NOT report$''IMCLA,ISCLA'' AND phras2<>''IFRAG'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1600, 322, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1769, 323, N'this error indicates that some occurrence is coded with report=MCONJ, but is not first (as marker) in unit,
	or is not earlier than fifth word in unit if postpositive.
There are two exceptions:
1 if the MCONJ is on a fragment
2 if the MCONJ is on a main clause with the articular quote (which is also a marker but one that precedes the MCONJ).
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1776, 324, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1805, 325, N'This error indicates that negptr points to a non-verb (fragment)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1806, 326, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1823, 327, N'Sqlnum1823 is a better postpositive forerunner rule than sqlnum=1822 because it does not refer to thee complex concept of markers.
It states that the forerunner of a postpositive may be its head (and possibly a couple dependents of the head).
Otherwise, if the head follows the postpositive (the normal case)
	then at most one sibling of the postpositive (and possibly a dependent) may precede the postpositive as forerunner
	plus possibly KAI (as in KAI OFELON GE, KAI JMEIS MEN)  or OU (as in OU MONON DE, OUK EGW DE, OU MEGA OUN, OUK OION DE)
	
This error means that a postpositive whose head follows is preceded by more than one sibling forerunner other than KAI or OU.
SELECT a.gntnum,COUNT(*),MIN(b.lemma),MAX(b.lemma),MIN(h.lemma),MAX(a.class+a.report),MAX(a.fragment) FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma AND l.postpos=''P'' INNER JOIN gnt b ON a.hdptr=b.hdptr AND a.senp=b.senp AND b.sibrn<a.sibrn AND b.lemma<>''KAI '' AND b.lemma<>''OU '' INNER JOIN lexeme m ON m.lemma=b.lemma AND m.postpos='' '' INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.gntnum2>a.gntnum2 WHERE a.hdptr>0 GROUP BY a.gntnum HAVING COUNT(distinct b.gntnum)=1 INTO CURSOR (into1)
There are 559 of these regular postpositives with one preceding sibling.

SELECT a.gntnum,COUNT(*),MIN(b.lemma),MAX(b.lemma),MIN(h.lemma),MAX(a.class+a.report),MAX(a.fragment) FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma AND l.postpos=''P'' INNER JOIN gnt b ON a.hdptr=b.hdptr AND a.senp=b.senp AND b.sibrn<a.sibrn INNER JOIN lexeme m ON m.lemma=b.lemma AND m.postpos='' '' INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.gntnum2>a.gntnum2 WHERE a.hdptr>0 GROUP BY a.gntnum HAVING COUNT(distinct b.gntnum)>1 INTO CURSOR (into1)
7 of them have one sibling forerunner plus OU/KAI

Note that it is very common for the postpositive to be preceded by neither the head nor a sibling but some other forerunner that is a subordinate of the head.
SELECT a.periodcmpl,a.* FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma AND l.postpos=''P''  INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.gntnum2>a.gntnum2  LEFT OUTER JOIN gnt b ON a.hdptr=b.hdptr AND a.senp=b.senp AND b.sibrn<a.sibrn WHERE a.hdptr>0 and isnul(b.gntnum)
*464

*many of these no-head-no-sibling forerunners have a forerunner structure with more than one word (remote subordinate of the matrix head)
	for example EK TOU OCLOU DE
SELECT a.gntnum,COUNT(*) FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma AND l.postpos=''P'' INNER JOIN gnt h ON a.hdptr=h.gntnum AND a.gntnum2<h.gntnum2 INNER JOIN hierpair i ON h.gntnum=i.gntnum AND i.subgntnum2<a.gntnum2 LEFT OUTER JOIN gnt b ON a.hdptr=b.hdptr AND b.gntnum2<a.gntnum2 WHERE ISNULL(b.gntnum) GROUP BY a.gntnum HAVING COUNT(*)>1
*332

Therefore forerunner structures may be broken into 4 main kinds
1. head forerunner with one or more dependents
2. 1-sibling forerunner with one or more dependents
3. 1-sibling plus KAI/OU forerunner
4. no-sibling-no-head with one or more forerunners

*Note postpositives with head forerunners may also have sibling forerunners, but they still only have one forerunner structure.
SELECT h.lemma,b.lemma,a.* FROM gnt a INNER JOIN lexeme l ON l.lemma=a.lemma AND l.postpos=''P'' INNER JOIN gnt h ON a.hdptr=h.gntnum AND h.gntnum2<a.gntnum2 INNER JOIN gnt b ON a.hdptr=b.hdptr AND b.gntnum2<a.gntnum2
AS TWN KATA IOUDAIOUS EQNWN TE

Note that all postpositives are terminal (as are most conjunctions and particles, see lexeme.terminalex)
SELECT l.* FROM lexeme l WHERE NOT exist (SELECT a.gntnum FROM gnt a,gnt b WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr) AND NOT lxclass$''JNVPM'' into CURSOR temp1

*all postpositives and the maximum (lowest value) rank of their forerunners.
SELECT a.gntnum,a.gntnum2,a.hdptr,MIN(h.relrank) as relrank,COUNT(*) FROM gnt a INNER JOIN lexeme l ON l.lemma=a.lemma AND l.postpos=''P'' INNER JOIN hierpair h ON a.hdptr=h.gntnum AND h.subgntnum2<a.gntnum2 GROUP BY a.gntnum,a.gntnum2,a.hdptr INTO CURSOR temp1
*1336

*all postpositives with 2 forerunners of lowest rank
SELECT a.gntnum,a.gntnum2,a.hdptr,MIN(h.subgntnum2),MAX(h.subgntnum2),COUNT(*) ;
	FROM hierpair h,temp1 a ;
	WHERE a.hdptr=h.gntnum AND a.gntnum2>h.subgntnum2 AND a.relrank=h.relrank GROUP BY a.gntnum,a.gntnum2,a.hdptr ;
	HAVING COUNT(distinct h.subgntnum2)>1 into cursor temp2
	
*17

SELECT a.gntnum,a.gntnum2,a.hdptr,MIN(h.subgntnum),MAX(h.subgntnum),min(b.lemma),max(b.lemma),COUNT(*) ;
	FROM hierpair h,temp1 a ,gnt b;
	WHERE a.hdptr=h.gntnum AND a.gntnum2>h.subgntnum2 AND a.relrank=h.relrank  and h.subgntnum=b.gntnum and b.lemma<>''KAI '' and b.lemma<>''OU '';
	GROUP BY a.gntnum,a.gntnum2,a.hdptr ;
	HAVING COUNT(distinct h.subgntnum2)>1 into cursor temp2
*It is rarely (once) possible to have 2 sibling forerunner structures (subordinates of the the matrix head) (components of the matrix):
O TOU QEOU GAR UIOS
other than the occasional KAI/OU/co-postpositive.
However the rule remains that there is a maximum of one non-marker  forerunner component (I think, but is that true for sure)

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1892, 328, N'This error indicates that a marker is
	1 interrogative
	2 or relative
	3 or a subordinator
and has a proleptic verb forerunner, namely the matrix verb,
	contrary to language pattern usage.
	
It is possible for these markers to have verbal proleptic matrix members
	if they are part of a nominative pendant
	or if the marker is interrogative main
	(which could possibly be a different sqlnum constraint)
	but those forerunners may not be the clause matrix verb
(Note that for these markers mvptr=mcptr).
(These markers would have report.ord=2 if they were reports.)
Note that a subordinator may have a forerunner verb that is part of a nominative pendant, but that finite forerunner is not the matrix verb.
Here is an example of a forerunner nominative pendent containing a verb
SELECT s.report,n.isrn,s.isrn,n.* FROM gnt n INNER JOIN hierpair h ON n.gntnum=h.gntnum ;
	INNER JOIN gnt d ON d.gntnum=h.subgntnum AND d.class=''f''  ;
	INNER JOIN gnt b ON b.gntnum=n.hdptr;
	INNER JOIN gnt a ON a.gntnum=b.mcptr AND a.claustyp=''S'';
	INNER JOIN gnt s ON a.gntnum=s.mcptr AND s.report=''SCONJ'';
	WHERE n.grel=''NPEND''
Likewise relative pronouns have no other finite forerunner than the nominative/relative pendant.
SELECT b.word,b.gntnum,f.gntnum,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND (b.marker$''R'' OR b.marker=''C'' AND b.report=''SCONJ'');
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
And relative interrogative pronouns in relative interrogative clause have no finite forerunners at all 
SELECT b.word,b.gntnum,f.gntnum,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND b.marker$''I'' AND b.claustyp=''Q'';
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
In contrast, main interrogative clauses often have their interrogative marker embedded deep within, following an initial subordinator clause.
SELECT b.word,b.gntnum,f.gntnum,f.report,b.rptr,a.fragment,a.* FROM gnt a,gnt b,hierpair h,gnt f ;
	WHERE h.gntnum=a.gntnum AND h.subgntnum=f.gntnum AND f.class=''f'' AND f.gntnum2<b.gntnum2;
	AND a.gntnum=b.hdptr AND b.marker$''I'';
	AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr

*this sqlnum=1892
SELECT b.gntnum,b.mcptr,b.hdptr,b.rptr,a.fragment,a.* FROM gnt a,gnt b,lexeme l ;
	WHERE b.lemma=l.lemma AND a.gntnum=b.mcptr AND (b.marker$''IR'' OR b.marker=''C'' AND b.report=''SCONJ'');
	AND a.gntnum2<b.gntnum2 AND a.grel<>''IFRAG'' INTO CURSOR mcptrerr
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 1950, 329, N'This error indicates that some declensional or unparsed discourse object lacks fragment=D.
In itself it is a useless and redundant constraint because that is already a requirement.

The main point here is to say that most discourse objects are class=f/n and most verb objects of class=f/n are discourse objects (grel=DD/ID),
And most non-discourse objects of verbs are declensional or unparsed and most declensional or unparsed objects are non-discourse (97%)
	even if the verb is a discourse verb; the only exceptions are discourse fragments (fragment=D).
SELECT l.disclem,b.art,b.case,b.* FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND l.lemma=a.lemma AND l.lexart=a.lexart;
	AND NOT b.class$''fn'' AND b.grel=''DD''

Gvdcc has 56 rows (5-factor combos)(42 non-IO rows) in 8 sectors and 48 determinant cells (37 transitive object determinant cells).
For the most part in the 42 non-IO rows, the 4-determinants are actual determinants of grel.
Only 8 of the 48 (37) cells have two/ambiguous grel. (The other 40 cells determine grel unequivocably)
SELECT * FROM gvdcc WHERE grel4det in (SELECT grel4det FROM gvdcc GROUP BY grel4det HAVING COUNT(*)>1) ORDER BY grel2det,grel4det INTO CURSOR dual_grel_grel4dets

SELECT verbtype,disclem,g4class,case,grel2det,COUNT(*),MIN(grel),MAX(grel) FROM gvdcc WHERE grel<>''IO'' ;
	GROUP BY verbtype,disclem,g4class,case,grel2det HAVING COUNT(distinct grel)>1

verbtype	disclem	g4class case	grel2det grel4det	grels					discriminator resolution
t			T			f				1		1		DD/ID	559/279		claustyp, ipers
T			T			f				1		2		DD/ID	1/2				claustyp, ipers
f			T			f				1		3		DD/ID	20/15			claustyp, ipers
t						f				2		6		DO/IO	44/3			semantic The exceptional 4 IO are all RCLAU with RP.case=D
f			T			n				3		13		ID/NC	19/8			DOKEW is semantic
t			T			d		D		5		24		DD/IO	2/415			fragment=D
t			T			d		A		5		25		DD/DO	1/670			fragment=D
t			T			u				7		35		DD/IO	16/6			fragment=D
	
3 of these are merely DD/ID, which are differentiated by the simple rules of direct and indirect discourse.
1 of these is the DOKEW infinitive which has grel=ID/NC depending on the SEEM/THINK semantics.
The only ambiguous cell is transitive discourse accusative objects, which are almost all DO but may be DD if fragment=D.
Note that unparsed objects (sector 7) accidentally do not have this minor ambiguity between DO/DD due to very low volume.
verbtype
t	(16)	DD
G	(4)		DO
f	(f)		DD

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (78, 2016, 330, N'18Nov19 sqlnum=2016
Normally a dependent discourse fragment is any nonverbal report=DD or SUBJD or word in discourse quotes (AQ).
However, in MK 9:23 a DD subordinator clause occurs as a fragment because its subordinator is not the complementizer OTI.
All 40 dependent discourse fragments are substantival.

This error indicates that some word is marked as a dependent discourse fragment (gnt.fragment=D) but does not meet the definition.

SELECT * FROM gnt WHERE fragment<>''D'' AND ((report$''SUBJD,DD   '' OR gntnum in (SELECT hdptr FROM gnt WHERE report=''AQ'')) AND lxclass<>''V'' ;
	OR (claustyp=''S'' AND report=''DD'' AND gntnum in (SELECT hdptr FROM gnt WHERE report=''SCONJ'' AND lemma<>''OTI ''))) into cursor (into1)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 58, 331, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 90, 332, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 91, 333, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 93, 334, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 398, 335, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 408, 336, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 409, 337, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 435, 338, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 665, 339, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 668, 340, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 670, 341, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 733, 342, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 734, 343, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 795, 344, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 1422, 345, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 1589, 346, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (80, 1591, 347, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 44, 348, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 167, 349, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 168, 350, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 890, 351, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 1610, 352, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 1721, 353, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 1908, 354, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (83, 1909, 355, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 42, 356, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 53, 357, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 167, 358, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 198, 359, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 367, 360, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 595, 361, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 604, 362, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 611, 363, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 613, 364, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 891, 365, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 1086, 366, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 1259, 367, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (85, 1280, 368, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 55, 369, N'*26Jun19
GC policy is that in the reference source gend of a verb <> the gend of grel=PCJE,PCJN,CIR, (with the explicit report exceptions),
	then the justifiction for the exception must be posted in gnt.gendexcep.
sqlnum=55 overlaps sqlnum=58, but neither is a subset of the other.

This error means that a discrepancy occurs between the gender of the verb source (the osrcptr coded subject) and the gender of predicate complement or circumstantial participle of that verb, and the discrepancy is not coded with gendexcep.


*old sqlnum=55 prior to 26Jun19
sele a.gntnum,b.gntnum,c.gntnum,a.gend,b.gend from agre a,agre b,corresp c,corresp d where a.gntnum=c.subgntnum AND b.gntnum=d.subgntnum AND NOT a.gntnum in (sele gntnum FROM twosubj) AND c.gntnum=d.gntnum AND NOT c.gntnum in (sele gntnum FROM twosubj) AND a.gend+b.gend$''FN,FM,NM'' into cursor (into1)
It was discovered that the original agree-twosubj method was missing a lot of cases, and that the new one was broader.
The new one is much broader, switching from explicit subjects to reference subjects. It is also much stricter and unambiguous,
	demanding absolute equality.
When the new sqlnum=55 was developed, a number of new gendexcep had to be coded.
Before the old sqlnum=55 was replaced, it was tested to be sure that it was a mere subset of the new sqlnum.
Switching has the advantage of, broader, stricter, avoiding the squirrely agree/twosubj, avoiding the false positives. 


*subj, cir, perif, pnj all need the same gender unless the subj has mixed gender.
*this validation is not covered by report.rcase because rcase only constrains concordant words in direct immediate hierarchical relation, whereas these are SIBLINGS.
c.subgntnum=a.gntnum AND a.gend>'' '' AND NOT ''g''$a.excode AND NOT c.gntnum in (sele gntnum FROM twosubj)                                     
12Nov09 this sql was restructured in the exception recalibration project to cause the sql to return the exception row.
****old sql operated more efficiently on a groupby, but did not return the exception row.
sele c.gntnum from corresp c,agre a where c.subgntnum=a.gntnum AND a.gend>'' '' AND NOT ''g''$a.excode AND NOT c.gntnum in (sele gntnum FROM twosubj) group by c.gntnum having count(distinct gend)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 58, 370, N'This error indicates that the predicate nominative eliments like PNJ, CIR or PERIF fail to agree with the subject in gender, and are not justified by one of the gendexcep codes.

*previous sqlnum=58 before 24Jun19 when the constraint was broadened to all cases
*previous sql before 11Jun17 when the murky agre.dbf was abandoned and replaced by a more transparent sql
sele * from agre a,agre b where a.report=''SUBJ '' AND b.case=''N'' AND a.hdptr=b.hdptr AND a.kaigrp=0 AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend into cursor temp1
*11Jun17 The assessment that I have of the agre.dbf method is that it is murky non-transparent schmoozing, not able to be translated into a user principle. It seems to be comparing thousands, but I think that the majority of those are mere subject-subject comparisons (selfjoins). There are 6864 negatives (gend=gend) but only 1235 PN in agree! But many of those PN are also ineligible since they have no explicit subject. SO there are only 271 finite verbs whe both explicit SUBJ and PN. I have confirmed it. The new, simpler, more transparent one-step sql gets all the old violations and as many more. There is no need to resort to corresp since 

This sqlnum=58 is virtually identical to sqlnum=55
But I did find one case where periodcmpl=0 that 58 covered but 55 did not because it was not in corresp.dbf

**********broadened to all nominatives (now has a scope of 1064
*''g'' is an exemption from gender agreement (exception)
*kaigrp-subjects are omitted because agreement is complex when the members have different gender.

*previous sql selected 82 positive.
sele * from agre a,agre b where a.report=''SUBJ '' AND b.report$''PNJ  ,PNJP ,PERIF'' AND a.hdptr=b.hdptr AND a.kaigrp=0 AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend AND NOT ''g''$b.excode into cursor temp1


*******try to generalize
sele b.report,b.word,b.kaigrp,a.kaigrp,a.gendexcep,b.gendexcep,a.kaigrp,b.kaigrp,a.* from gnt a,gnt b,report r,report s where a.report=''SUBJ'' AND r.report=a.report AND r.rcase=''N'' and a.senp=b.senp and a.hdptr=b.hdptr AND b.grel$''CIR  ,PCJN ,PCJE '' AND NOT b.report$''CIRD ,CIRPT'' AND s.report=b.report AND s.rcase=''N'' AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend AND EMPTY(a.gendexcep) AND EMPTY(b.gendexcep) ORDER BY b.gntnum2 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 93, 371, N'This error indicates that the attributive gender does not agree with the head gender and is not one of the coded exceptions

*former sql prior to 11Jun17 when gendexcep was developed
sele a.bkchapvers,a.word,a.gntnum,a.numb,a.gend,b.word,b.report,b.gntnum,b.numb from gnt a,gnt b,corresp c,report r where a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.report=r.report AND r.rcase=''*'' AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend into cursor temp1

RCASE=''*'' means case,gender,number must match superior case, gender, number

**the former sql was replaced 19Oct09 when rpt3/rpt4 were elminated
sele a.bkchapvers,a.word,a.gntnum,a.numb,a.gend,b.word,b.report,b.gntnum,b.numb,b.gend from rpt3 a,rpt4 b where b.hdptr2>0 AND a.gntnum=b.hdptr2 AND b.rcase$''*'' AND b.gend>'' '' AND a.gend>'' '' AND a.gend<>b.gend AND NOT ''g''$b.excode into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 197, 372, N'former sql prior to 18Aug12 when RP was removed from phras2
sele b.* from gnt a,gnt b where LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''J''  AND b.srcptr=a.gntnum AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 352, 373, N'gender of accusative adjectival object complement agrees with its DO just as an attributive adjective would with its DO or a PAJ would would with its SUBJ.

Note that although the excode=g, in practice it is already there from some other disagreement.

*although there are other OC sql''s, this is the only one that addresses gender.
BROWSE LAST FOR (''OC''$wholesql OR sqlnum=189 OR ''OC''$ UPPER(into)) AND ''gend''$wholesql
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 366, 374, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 367, 375, N'The morphological dominance flows from NPEND to the case-pronoun.
But the hierarchical head flows in the other direction because the pronoun plays the grammatical role
	while the nominative pendent topic explains (epexegetical).
The nominative pendent is not exactly a dependency relation in the normal sense.
It is rather a division of labor. The nominative pendent gives the content while the pronoun gives the case role.
These two aspects are normally rolled up in one structure.', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 411, 376, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (86, 1976, 377, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 41, 378, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 43, 379, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 59, 380, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 92, 381, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 354, 382, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 1787, 383, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 1788, 384, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (87, 1789, 385, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (89, 1099, 386, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (89, 1100, 387, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (89, 1101, 388, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (90, 1073, 389, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (96, 1341, 390, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (97, 1076, 391, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (99, 1632, 392, N'codpolnum=88 is a mere redundant special case of sqlnum=1632 and a larger codpolnum=90', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (99, 1921, 393, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (100, 1481, 394, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (100, 1482, 395, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (102, 814, 396, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (102, 833, 397, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (104, 828, 398, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1053, 399, N'

SELECT a.verse,a.gntnum,a.aphtyp FROM gnt a WHERE NOT exist (sele * from aphtyp b WHERE a.aphtyp=b.aphtyp)
Lyle said that the not-exist was faster, but status-bar time shows that this one is not.
For some reason (apparently the 6 bytes?) this sql is slow (3.5 seconds)


This is the real issue: the proper order of the asmodtyp in the stations, and especially that only one asmpodtyp occurs per station.

SELECT a.hdptr,c.asmstation,MIN(c.asmodtyp),MAX(c.asmodtyp) FROM gnt a,report b,asmodtyp c ;
	WHERE a.periodcmpl>0 AND a.hdptr>0 AND a.report=b.report AND b.asmodtyp=c.asmodtyp;
	AND a.hdptr in(sele hdptr FROM gnt WHERE class=''A'' AND acfpair=''Js'')GROUP BY a.hdptr,c.asmstation HAVING count(distinct c.asmodtyp)>1 INTO CURSOR temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1054, 400, N'slow sql (3.84 seconds)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1063, 401, N'It is a policy that acfpair=Js reports  need sarticp=Y/N and report.aphmtyppos is restricted to acfpair=js,Zs,Bs

Asmtyppos is posted on 77 reports
	they are all exclusively with articular or anarthrous heads except 18 of the 77
	which have the odd aphmtyppos=s/R/b/B and are mixed sarticp=blank.
	
sele aphmtyppos,* from report where aphmtyppos>'' '' AND empty(sarticp) into cursor temp1

This error indicates that some report with aphmtyppos>'' '' other than the mixed 4 above has sarticp=blank', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1065, 402, N'The sequential position (aphmpos) of the modifiers of the articular phrase (gnt.aphmtyppos) must be in component order (sibrn).
This error indicates that the aphmpos of the aphmtyppos are not following the sibrn as required.

The regular "exceptions" to the order are the postpositive MEN and OU MONON of the negative elliptical constructions 6 and 11.

3Jan12
*sqlnum=1065 prior to 20Sep19 when the 9 position aphmtyppos was changed to 5-positions.
sele b.word,b.report,b.gntnum,a.aphmtyppos,b.aphmtyppos,a.* from gnt a,gnt b,aphmtyppos x,aphmtyppos y where a.aphmtyppos=x.aphmtyppos AND b.aphmtyppos=y.aphmtyppos AND a.periodcmpl=''P'' AND a.hdptr=b.hdptr AND a.sibrn<b.sibrn AND x.aphmpos>y.aphmpos AND b.lemma<>''MEN '' and not b.gntnum in (sele gntnum from cnstpart5 where INLIST(cnstnum,6,11)) into cursor (into1)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1066, 403, N'
*prior sqlnum=1066 before asctyp.dbf was removed from GC
sele * from gnt where hdptr in (sele gntnum FROM gnt WHERE artp=''A'') and periodcmpl=''P'' AND NOT acfpair+aphmtyppos in (sele acfpair+aphmtyppos FROM asctyp) into cursor (into1)

This error means that gnt.acfpair+gnt.aphmtyppos is not in the master asctyp.dbf which limits those possible combinations.
The acstyp.dbf was created 3Jan12
5Mar19 the scope of gnt.aphmtyppos as autopopulated by syntxsql1.prg was restricted to periodcmpl=P and a.artp=A.

aphmtyppos is posted on 77 reports. 

asctyp (articular phrase dependent component type) is a generalization of aphmtyp( articular phrase modifier type),
	although over 90% of such components are modifiers (with hfunc=s).
The UK of acstyp=acfpair+aphmtyppos.
There is no single column that identifies asctyp.
The syntactical focus on modifiers is because they are ordered in fixed positions.
The non-modifiers (except conjunctions and OP) are generally not ordered.

There is no pressing reason to study the non-modifiers components. This constraint is really more of an organization of the components rather than a restriction. The reason that they are classified is because it may be confusing to the student why some of the components of the articular phrase are classified (in the aphtyp ordering system) and others are ignored. Adding the classification of all components puts the aphmtyppos in their general component setting.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1068, 404, N'*This error means that the modifiers of the conjuncts (multiheaded construction) do not follow the normal aphmpos order for the modifiers of the (single-headed) articular phrase.
The purpose of this constraint is to show that the order of the modifiers of the coordinated construction is the same as the ordinary modifiers of the articular phrase.

Aligning the inequalities in the sql shows that there are only 4 constructions in which two kinds of non-article modifier occur:
sele b.report,b.aphmtyppos,b.gntnum2,b.gntnum,a.* from sqlnum1068 a,sqlnum1068 b where a.kaigrp=b.kaigrp AND a.gntnum2<b.gntnum2 AND a.aphmpos<b.aphmpos AND a.class<>''A'' AND b.class<>''A'' into cursor temp1
So it is not a significant sql statistically.

This constraint begins with the creation of cursor sqlnum1068 by syntxsql1.prg. It contains 96 kaigrp with distal articles.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1232, 405, N'The proximal articular word (artp=''A'') must have gnt.aphtyp if it has modifiers with other than the article.
This error indicates that an articular word in a completed sentence has a modifier other than the article, but the aphtyp is missing.
Aphtyp is autopopulated by syntxsql1.prg, so if it is missing, run that.

*older sqlnum=1232 prior to 20sep19 when aphtyp was changed from 9 position to 5 position.
sele * from gnt where periodcmpl=''P'' AND (artp=''A'' AND EMPTY(aphtyp) OR artp='' '' AND NOT EMPTY(aphtyp)) into cursor (into1)
sele * from gnt where periodcmpl=''P'' AND (artp=''A'' AND EMPTY(aphtyp) OR artp='' '' AND NOT EMPTY(aphtyp)) into cursor (into1)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1233, 406, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1483, 407, N'Which reports should have what aphmtyppos or blank?
SELECT sartic,aphmtyppos,count(*) FROM report GROUP BY sartic,aphmtyppos
This error means one of three things:
1. report with sartic=Y has lacks aphmtyppos (error. all 12 aphmtyppos should be represented, even sarticp=N)
2. report with sartic=N has aphmtyppos>'' '' (error. report with sartic=N may not have any aphmtyppos)
3. report with sartic=blank (either) has aphmtyppos>'' '' (error. only allowed for aphmtyppos=B or s in outer positions 1 and 9)

5Mar19 this sqlnum=1483 is apparently redundant with sqlnum=1063
6Feb14 original sqlnum=1067 was broken into three: 1067, 1483,1484

Note the pecularity that really aphmtyppos only applies to report.sarticp=Y for gnt.artp=A
	(a subset of sartic=Y where the article is proximal or distal for gnt.artp=A/2/a) where the article is priximal.
However the aphmtyppos is entered for all articular heads, whether actual (proximal) or elliptical (distal).
Note that there are actually 7 slightly different definitions of articular depending on the combinations of gnt.art+gnt.artp.
SELECT art,artp,count(*) FROM gnt WHERE periodcmpl=1 AND class>'' '' AND NOT EMPTY(art+artp) GROUP BY art,artp
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1484, 408, N'Which reports should have what aphmtyppos or blank?
SELECT sartic,aphmtyppos,count(*) FROM report GROUP BY sartic,aphmtyppos
This error means one of three things:
1. report with sartic=Y has lacks aphmtyppos (error. all 12 aphmtyppos should be represented, even sarticp=N)
2. report with sartic=N has aphmtyppos>'' '' (error. report with sartic=N may not have any aphmtyppos)
3. report with sartic=blank (either) has aphmtyppos>'' '' (error. only allowed for aphmtyppos=B or s in outer positions 1 and 9)

6Feb14 original sqlnum=1067 was broken into three: 1067, 1483,1484

Note the pecularity that really aphmtyppos only applies to report.sarticp=Y for gnt.artp=A
	(a subset of sartic=Y where the article is proximal or distal for gnt.artp=A/2/a) where the article is priximal.
However the aphmtyppos is entered for all articular heads, whether actual (proximal) or elliptical (distal).
Note that there are actually 7 slightly different definitions of articular depending on the combinations of gnt.art+gnt.artp.
SELECT art,artp,count(*) FROM gnt WHERE periodcmpl=1 AND class>'' '' AND NOT EMPTY(art+artp) GROUP BY art,artp
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 1782, 409, N'This error indicates that the inherited ancestral dfunc of aphmtyppos does not match the dfunc of the report that has that dfunc as a parent attribute.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (107, 2005, 410, N'19Sep19 
gnt.aphmtyppos that are prehead (aphmpos<3) must actually be pre-head in gnt,
and gnt.aphmtyppos that are post-head (aphmpos>2) must actually be posthead in gnt.

This error indicates that some modifier with aphmtyppos>'' '' has occurs on the wrong side of the head from where it should occur according to aphmtyppos.aphmpos.

SELECT b.* FROM gnt a,gnt b,aphmtyppos c WHERE a.gntnum=b.hdptr AND b.aphmtyppos=c.aphmtyppos;
	AND (c.aphmpos<''3'' AND a.senrn<b.senrn OR aphmpos>''2'' AND b.senrn<a.senrn)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (108, 1964, 411, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (108, 1965, 412, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (110, 778, 413, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (111, 783, 414, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (112, 783, 415, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 65, 416, N'The article is mainly articular (acfpair=''Js''
Occasionally it is substantivized in a O-MEN or O-DE construction or if the matrix clause is independent.
1 time  it is AGEN.



***previous sql before 19Jun19 when phras2 was removed in favor of mensigned.dbf
sele * from gnt where class=''A'' AND hdptr>0 AND NOT dfunc=''J'' AND NOT phras2$''CLASA,CNTRA'' and periodcmpl=''P'' and report<>''AGEN'' into cursor (into1)

Any article from rpt3 (class=A) in a complete row (hdptr>0) requires dfunc=A or phras2=CLASA/CNTRA (class=S).
The point here is that rclass=A for gnt.report=report.report is not sufficient in itself to legitimate a substantive report for an article.
There is a comprehensive disposition of gramclas=A: it must act as an article, or as a substantive with phras2=CLASA/CNTRA.

**************totally redone 1Nov07******obsolete below
This sql is not obsolete because every word has explicit proximal and distal report.rclass>'' '' for report,phras and phras2.

All gramclas=A must have a report/phras2 with exclusive clas=A.
The report/phras2 designation is comprehensive for gramclas=A.

********

The only reports for articles not used as articles are:
SUBJ, DO, OP
These reports all have dfunc=S

*the old sql
sele * from tempdbf3 where report>'' '' and gramclas=''A'' AND NOT report in (sele report FROM report WHERE dfunc=''S'' or ''A''$clas) into cursor temp1
sele * from gnt where gramclas=''A'' AND hdptr>0 AND (not report in (sele report FROM report WHERE clas=''A'') AND not phras2 in (sele report FROM report WHERE clas=''A'')) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 159, 417, N'The Policy is that MEN/DE are adjacent signs of the article or OS in mcnst=1,2,5 (181 occurrences)
This error indicates that such a pair has become separated.

*former sqlnum=159 before phras2 was removed in favor of mensigned.dbf
sele b.gntnum,a.* from gnt a,gnt b where a.somegrp2>0 AND a.somegrp2=b.somegrp2 AND a.phras2$''CNTRA/CLASA/CNTRI/CNTRO/CLASO'' AND b.phras2$''MEN  ,MENG '' AND a.gntnum2+1<b.gntnum2 into cursor (into1)

the members of the somegrp pair are adjacent with phras2=MEN second 
	unless ''X''$a.phras2+b.phras2.

*the exception should be the second member (after the gap)
*in theory this sql should not have any exceptions at all
*the one current exception is not truly an exception. if  hierpair.strucrn were used instead or gntnum2 it could be OK.
*But that is not possible because hierpair is for periodcmpl=1 and many of the instances of somegrp have periodcmpl=0 now.


sele a.* from gnt a,gnt b where a.somegrp>0 AND a.somegrp=b.somegrp AND RIGHT(a.phras2,1)$''AIO'' AND b.phras2$''MEN  ,MENG '' AND a.gntnum2+1<>b.gntnum2 into cursor temp1

sele a.* from gnt a,gnt b where a.somegrp>0 AND a.somegrp=b.somegrp and a.phras2=''C''  and b.phras2=''M'' AND not ''X''$a.phras2+b.phras2 AND a.gntnum2+1<>b.gntnum2 into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 165, 418, N'Sqlnum=165 redone 18Jun19 after creating mensigned.dbf

Syntax rule: relative or correlative pronouns (prontyp=R/C) are used in relative clauses unless they are demonstrativized by occurring early in the sentence in such a way that the matrix clause is independent. There are 1684 such pronouns in the GNT

This error indicates that some error some relative or correlative pronoun  not used as a relative pronoun in a completed sentence is also not in the set of demonstratized constructions (aox=R/O) in mensigned.dbf

The fix is to add a row to mensigned.dbf if the pronoun is not relative or make rptr>0 if it is.


SELECT a.* FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.periodcmpl=''P'' AND l.prontyp$''RC'' AND a.rptr>0
*573
SELECT a.* FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.periodcmpl=''P'' AND l.prontyp$''RC'' AND a.rptr=0 AND a.gntnum in ;
	(SELECT mensigned FROM mensigned WHERE aox$''OR'')
*45
*618

SELECT a.* FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.periodcmpl=''P'' AND l.prontyp$''RC''
*There are 1682 such pronouns in the GNT, and their function is binary: relative or demonstrative. (over a third of them are in the coded sample).

sele * from gnt where rp
****sqlnum=165 before 18Jun19 when phras2 was replaced by mensigned.
SELECT a.periodcmpl, a.rptr,a.* FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp=''R'' AND a.periodcmpl=''P''  AND  (a.rptr=0 AND NOT a.phras2$''CNTRO,CLASO ,DEM  '' OR a.rptr>0 AND NOT EMPTY(a.phras2)) into cursor (into1)

*******Documentation before 18Jun19 when the phras2 was replaced by mensigned.
into1=RP_has_rptr_or_phras2_claso_cntro_dem  

Every relative pronoun (lexeme.prontyp=R) requires one of 3  categories:
	1. it functions as a relative pronoun with lexical phrase marker=M and rptr>0
	2. phras2=CLASO,CNTRO converted to demonstrative by following DE.
	3. phras2=DEM, converted to demonstrative by early position in independent structure (stranded from subordination by editor''s period).
	
SELECT a.periodcmpl, a.rptr,a.* FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp=''R'' AND a.periodcmpl=''P'' ;
	AND  (a.rptr=0 AND NOT a.phras2$''CNTRO,CLASO ,DEM  '' OR a.rptr>0 AND NOT EMPTY(a.phras2))

SELECT a.phras2,COUNT(*),SUM(IIF(rptr>0,1,0)) as rptrcnt,a.marker,a.periodcmpl FROM gnt a,lexeme l ;
	WHERE l.lemma=a.lemma AND l.prontyp=''R'' GROUP BY a.phras2,a.marker,a.periodcmpl into cursor distribution_of_RPs

former sql prior to 27Mar19 
sele * from gnt where periodcmpl=''P'' and lemma in (sele lemma from lexeme where lextyp=''R'') and not phras2$''CLASO,CNTRO,DEM  '' and rptr=0 into cursor (into1)
former sql prior to 18Aug12 when RP was removed from phras2
sele * from gnt where periodcmpl=1 AND lemma=''OS '' and not phras2$''CLASO,CNTRO,DEM  '' and phras2<>''RP'' into cursor temp1

see apparent duplicate sqlnum=1779

However, by extension, when prontyp=C, we see the possibility of mixing the two types
	where relative pronouns in Jude 9 stay relative but also have the MEN/DE contrastant constructions.
SELECT a.phras2,COUNT(*),SUM(IIF(rptr>0,1,0)) as rptrcnt,a.marker,a.periodcmpl,MIN(a.gntnum),MAX(a.gntnum) ;
	FROM gnt a,lexeme l WHERE l.lemma=a.lemma AND l.prontyp$''RC'' GROUP BY a.phras2,a.marker,a.periodcmpl
Therefore we see that CLASO/CNTRO do not ALWAYS convert the RP to demonstrative.
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 657, 419, N'sqlnum=657 was redone 18Jun19 when phras2 was replaced by mensigned.

The general rule is that Relative (correlative) pronouns as RP are markers of the RC generally in first and second position,
	and demonstrativized RP (mencnst=6 outside the strict MEN constructions)  generally take the same marker position in their independent matrix clause.
There are two exceptions (out of the 30 instances of mencnst=6): EP 1:13 and 2P 1:4.
2P 1:4 could almost be considered not a well-formed sentence.
However, EP 1:13 is merely a subsequent demonstrativized RP within an independent sentence that starts with an initial demonstrativized RP.
Demonstrativized RP are not actually classified as markers in GC.
If sqlnum=657 finds others they might be new violations of the general rule for mencnst=6.

SELECT h.strucrn,l.prontyp,a.bkchapvers,m.* FROM gnt a,mensigned m, hierpair h,lexeme l WHERE m.mencnst=''6'' AND ;
	a.gntnum=m.mensigned AND a.periodcmpl=''P'' AND a.mcptr=m.mensign AND a.gntnum=h.subgntnum AND a.mcptr=h.gntnum ;
	AND a.lemma=l.lemma ORDER BY a.gntnum3
Notice that the non-MEN (mencnst=6) demonstrativized RP only occurs in Paul and 2nd Peter (29 times), not in the gospels or John or Acts, James, Jude,
	but once in Mark 15:22.
But the Mark 15:22 instance is OS DE (as in the MEN constructions) like O DE, but this construction does not occur in the 19 Pauline and Petrine occurrences.
Many of the ancient MMS have O DE in Mark:15:22.

*sqlnum=657 before 18Jun19
sele h.strucrn,b.* from gnt a,gnt b,hierpair h where h.gntnum=a.gntnum AND h.subgntnum=b.gntnum AND a.hdptr=0 AND b.phras2=''DEM'' AND h.strucrn>2 into cursor (into1)

This constraint restricts the use of fphras2=DEM to the bare minimum so that the conversion is not abused/overused,
in the process of constraining well-formed sentences.
The basic rule of making the relative pronoun OS into a demonstrative (phras2=DEM),
is that it is only done when forced by the NU punctuation because otherwise there would not be any main interpendent finite verb,
i.e. the sentence would not be well formed, and it does not appear that this is a mere sentence fragment.

If there is an alternate syntax that would allow the relative pronoun OS to function as such, that alternative should be selected.
The effect of the relative pronoun (phras2=RPx) functioning as such is that it is a subordination marker for its matrix clause (unit=RCLAU) (rptr points from the RCLAU to the RP).

At this point (30Apr10) there are 25 cases of DEM and two exceptions to sqlnum=657 in exapproved.dbf. Those exceptions are only exceptions to the first part of the constraint (normally the DEM occurs in 1st or 2nd word of the sentence). But they are still forced by the NU period.
How does the NU period force it. If the NU period could be wiped out, the current NU period could be made into a  RC of the previous period and hence not be a fragment. But the constraints accepted by the DR system are that it will not remove NU periods.  And syntax for relative clauses must connect within the i.s., within the period. (remember the period differs from the sentence by the question mark): period-senp-is-clause-unit




', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 784, 420, N'coordinating DE (report=K) is primarily for verbs and secondarily for special constructions and strong contrasts.

DE is often properly translated as AND for verbs.
DE is not often used as a coordinating conjunction for non-verbs
Exceptional constructions
1. strong contrast (see Jude for a surprising good example) which is usually translated AND.
2. negative elliptical constructions, with OU and MONON
3. PERISSOTERWS, MALISTA, MALON.

This constraint is initial. It should be followed up with constructions that exahustively categorize the exceptions, so that it is regularlized, with no exceptions.
(see related subset sqlnum=524)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1955, 421, N'12Jun19
This error indicates that there exists some substantival article (other than the sole report=AGEN) not in one of the 5 men constructions (mencnst=1,3,5,7,8) in mensigned.dbf
 
 The article is the most frequent lexeme in the GNT.
 Almost 98.5% of articles are attributive. There is one article TOU that equals AUTOU as in modern Greek.
 The other 1.5% of articles are substantival (or at least BSUBS) and are in the 5 mensigned.dbf constructions mencnst=1,3,5,7,8 O MEN, O DE, TA TOU
 
 mensigned.dbf was generated systematically Jun19 from a legacy system gnt.somegrp/mengrp/phras2.
 Thereafter it will be manually maintained. This sqlnum=1955 is the trigger indicating that a new substantival (or adverbial) article has been added to GNT.
 It will need to be added manually to mensigned (and mengrp).', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1956, 422, N'12Jun19
This error means that some mensigned (row) has been manually added to mensigned that does not conform to one of the 15 mensign-mensigned men constructions..
The manually added row is an error since it is highly unlikely that an new type of mensigned row will be developed.

SELECT a.mencnst,a.aox,a.mdx,b.mencnst1,COUNT(*) from mensigned a,mencnst b where a.mencnst=b.mencnst group by a.mencnst,a.aox,a.mdx,b.mencnst1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1957, 423, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1958, 424, N'12Jun19
This error indicates that a newly added mensigned row has a mensign mdx (see codes) that fails to correspond to the gnt row lexeme it points to in GNT.
(note that mdx=X is not tested)

MDX
A		article
M		MEN
D		DE
G		grel=GEN
X		other contrastant
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1959, 425, N'16Jun19
This error indicates that the mensigned.aox is marked as article or RP but is not.
contrastant aox=X is not validated.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1960, 426, N'16Jun19
This error indicates that some mengrp lacks mdx=M with mengrp=mensign for the MEN (MENTOI)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1961, 427, N'16Jun19
This error indicates that some lemma=MEN has a report but does not form a mengrp in mensigned.
Fix: add it.

The GC policy that all lexeme=MEN must form a MEN construction, but that MENTOI may or may not and MENOUNGE does not.
See GC podcase for the phony NU MENOUN.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1962, 428, N'16Jun19
mensigned.mencnst (one of the 4 subconstructions within the general mengrp construction (subartmen=M) is a property of the mengrp, not the subgrp.
However, it has been denormalized into into the subgrp level because  that is already a column and is the only slot for the mencnst of mencnst1=G/O (TA TOU and O DE)
This error indicates that somehow the same mengrp has more than one mencnst (on two different mensigned rows).
 ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (113, 1963, 429, N'Normally the men signed words in mencnst=1,2,5,7,8 are declensional and substantival.
However there are two exceptions. One of the is merely report=BSUBS.
The MEN at the start of Acts 1:6 has the contrastant as the implicit subject of a finite verb,
	and so is independent clausal rather than ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 181, 430, N'This error indicates that some clause has more than one main or subordinator conjunction (other than resumption words).


*sqlnum=181 prior to 20Jun19 when phras2=RESUM was removed in favor of  justreas=69
sele hdptr from gnt where hdptr>0 and report$''ICONJ,QCONJ,SCONJ'' and phras2<>''RESUM'' group by hdptr having count(*)>1 into cursor (into1)

condition: a finite verb with subordinate conjunctions report=MCONJ,SCONJ,RCONJ,QCONJ
req: may not have 2 of these, whether the same report or different.

sqlnum=149 prohibits 2 kinds of report (MCONJ,SCONJ etc) per lemma (word=EI, etc) across various occurances of lemma 
sqlnum=181 prohibits 2 subordinates (MCONJ,SCONJ etc)  (whether ths same kind or not) per 1 finit verb occurance (hdptr=gntnum).
sqlnum=179 prohibits 2 kinds of superior clause types (phras=ICLAU,RCLAU etc) for a given report (MCONJ,SCONJ etc)

5 SQL''s deal with CLAU$phras and CONJ$report.
149 each of these particular conjunction lemma only has one report value over all its occurrances in gnt
181 each occurance of a finite verb (clause leader) has at most one primary conjunction (subord) [excep report=CONJ2]
179 each kind of conjunction report has reports to only one kind of superior phras.

see related sqlnum 149,179,181
17Mar10 see generalized sqlnum=642 for distal/transverse dependents.
This SQL 181 is broader than the other 149 because it includes words like INA
This SQL 181 goes from 1 verb occurance to any subordinate conjunction,
	while SQL 179 goes from all occurances of a certain report to ther superior phras. 181 and 179 are like complements.
	but 179 is not confined to occurrances.
SQL 179 is broader than 149 and 181 because it extends to non-conjunctions.
SQL 149 is broader in that it addresses all reports for particular lemma.
SQL 176 requires RCLAU to have RCONJ or RP and QCLAU to have QCONJ or QP
SQL 150 requires DCLAU to have SCONJ.
(these requirements to not extend to MCLAU.)
SQL 171 requires NBVW  to be paired with NCONJ.

	
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 255, 431, N'7Jun19
The general rule of conjunctive dependents count (at the 99% level) is that a head (phrase) takes at most one conjunctive dependent component.
There are 4 regular exceptions. Exempting the 4 regular exceptions makes the general rule an absolute rule.
(notice that this is an expansion of the rule sqlnum=181)
SELECT MIN(grel),MAX(grel),hdptr FROM  gnt where grel$''K    SCONJ,MCONJ'' AND hdptr>0 AND NOT gntnum in (SELECT gntnum FROM justreas_xref WHERE justreas=69) GROUP BY hdptr HAVING COUNT(*)>1 INTO CURSOR temp1
SELECT min_grel,max_grel,COUNT(*) FROM temp1 GROUP BY min_grel,max_grel

SELECT b.lemma,b.report,a.* FROM gnt a,gnt b WHERE a.hdptr>0 AND a.grel$''K    ,MCONJ,SCONJ'' AND b.grel$''K    ,MCONJ,SCONJ'' AND a.isrn<b.isrn AND a.hdptr=b.hdptr AND b.phras2<>''RESUM'' AND a.grel+b.grel<>''K    SCONJ'' into cursor (into1)

And the absolute rule is that a head takes at most 2 conjunctions.
SELECT hdptr FROM gnt WHERE hdptr>0 AND dfunc=''C'' GROUP BY hdptr HAVING COUNT(*)>2

There are 5 conjunctive grel=MCONJ (26%0, SCONJ (21%),K (51%), BOTH (1%), MEN (1%).
SELECT grel,COUNT(*),ROUND(COUNT(*)/55.84,0) FROM gnt WHERE periodcmpl=''P'' AND dfunc=''C'' GROUP BY grel

The regular exceptions within the general rule where two conjunctions are allowed are:
1 initial-conjunct BOTH with MCONJ/K (3, the BOTH with K is the inner both with report=BTH-OUTE; BOTH with MCONJ is TE-GAR in Romans)
2 initial-conjunct MEN with MCONJ/SCONJ (11, MEN-OUN, MEN-GAR,  AN-MEN, EI-MEN) MENOUN is once written compound by editors, arbitrary.
3 K with SCONJ (32, none postpositive)
4 SCONJ may be repeated if justreas=69 (resumption) (3 OTI-OTI, INA-INA, a poetic resumetion)

SELECT MIN(grel) as mngrel,MAX(grel) as mxgrel,MIN(lemma),MAX(lemma) FROM gnt WHERE hdptr>0 AND dfunc=''C'' AND phras2<>''RESUM'' GROUP BY hdptr HAVING COUNT(*)=2 INTO CURSOR temp1
SELECT mngrel,mxgrel,COUNT(*) FROM temp1 GROUP BY mngrel,mxgrel INTO CURSOR regular_2_conjunctive

There are 49 (1%) instances of 2 conjunctions out of 5584 conjunctions in completed sentences.
SELECT a.grel,MIN(a.report),MAX(a.report),a.lemma,b.grel,MIN(b.report),MAX(b.report),b.lemma,COUNT(*) FROM gnt a,gnt b WHERE a.isrn<b.isrn AND a.dfunc=''C'' AND a.hdptr=b.hdptr AND a.hdptr>0 AND b.dfunc=''C'' GROUP BY a.grel,b.grel,a.lemma,b.lemma


**previous sqlnum=255 before 7Jun19 when lexeme=MEN/MENTOI were changed from particles to intersentence conjunctions.
sele hdptr,MIN(report),MAX(report) from gnt where hdptr>0 AND NOT report$''SCONJ,QCONJ,'' and not ''TE ''$lemma and dfunc=''C'' group by hdptr having count(*)>1 into cursor (into1)
condition: fpair=C
requirement: only one such word per hdptr (head).
This comprehensive restriction rule applies to all conjunctions: coordinating, subordinating and main conjunctions.


Rare Exceptions:
report=CONJ2
word=OUTE and report=BOTH 

*note that 28Sep09 this sql was broadened to include all dfunc=C.
*note 19Oct09 this sql eliminated the fpair=D because fpair was normalized (there was no more dfunc=D)
*former sql
*obs**sele hdptr from gnt where hdptr>0 AND NOT report=''CONJ2'' AND lemma<>''OUTE'' AND lemma<>''OUDE'' and report in (sele report FROM report WHERE fpair=''C'') AND class=''C'' group by hdptr having count(*)>1 into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 501, 432, N'This return gives the exception to the general rule that clausal conjunction markers have a maximum of 3 forerunners.
The only exception Luke 13:4 is the pendant construction (NPEND). 
With the regularized exception, the forerunner rule becomes absolute.
Counting dependent structure rather than all forerunner words, this one exceptoin also falls in the general rule.


*sqlnum=501 before 20Jun19 when phras2=RESUM was replaced by justreas=69
sele a.lemma,h.strucrn,a.gntnum from gnt a,hierpair h where a.report$''MCONJ,SCONJ,QCONJ,IBP  ,'' AND a.gntnum=h.subgntnum AND a.hdptr =h.gntnum AND h.strucrn>4 and a.periodcmpl=''P'' and a.phras2<>''RESUM'' into cursor (into1)', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 1606, 433, N'this error indicates that the subordinator clause verb (claustyp=S) does not have the mood (S/I) required by the subordinator (report=SCONJ) as licensed in subordmood.dbf, and is not a subjunctive exception licensed by EAN/AN and is not even in the list of appoved exceptions in subordmoodexcep.dbf.
Note that the subordexcep is a kind of extension of exapproved (but in place of it for sqlnum=1606) with additional info on the specific exceptions.
Note that a dozen of the 34 subordinators have one or more exceptions.
The moods of all subordinator clause verbs fall under one of the 34 licensed subordinator moods, or under one of the 13 exceptions
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 1735, 434, N'Subjects of participles must be AUTOS, EKASTOS, EIS or personal pronouns or resumptive.
If not, SUBJP is an erroneous coding.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 1773, 435, N'This error indicates that a conjunctive marker comes later than position 6 in its matrix, i.e. has more than 5 forerunners.
There are two regular exceptions listed in exrul=11 and 12 that make this rule absoluted even though it has exgntnum1=gntnum
	which makes it look like a general rule at first.


*here is a distribution of conjunctive positions in the matrix for non-postpositive conjunctions.
SELECT b.strucrn,COUNT(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C6'' GROUP BY b.strucrn INTO CURSOR temp1
*However postpositive conjunctions are such a big part of conjunctives that they should be included
SELECT b.strucrn,COUNT(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C64'' GROUP BY b.strucrn INTO CURSOR temp1
*There are only 5 structures where the conjunctive position is greater than 6
SELECT b.strucrn,a.* FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C6'' AND b.strucrn>4 INTO CURSOR temp1
SELECT b.strucrn,a.* FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C64'' AND b.strucrn>6 INTO CURSOR temp1
*There are 3 reasons for later conjunctives (they are very late): 
*	1 large NPEND for SCONJ; 
*	1 late BOTHV on a OUTE, OUTE; 
*	3 phras2=RESUM (resumptive SCONJ).
NPEND are within the main clause, but is felt to be outside the subordinator clause.
BOTHV allows the late marker position exception.

**************
sqlnum=1772 prior to 29Sep18 

Conjunctives is a word with dfunc=C, whether conjunction or not.
This error indicates that some nonpostpositive coununctive is not first in its matrix (even though it is a nonpostpositive marker) 
	(i.e. that its matrix has non-marker proleptic words in front of the conjunctive).

*It appears that an sql for nonpostpositive conjunctives can be produced with strucrn instead of 	sibrn giving the same list
*sibrn keeps a and f on the same rank, but strucrn does not keep them at the same rank
*therefore, it is possible that the strucrn SQL could catch some cases that the sibrn SQL does not.
*It is my opinion that the completeness of the simpler sibrn SQL is coincidental, not necessarily always true, and the strucrn SQL is more complete.

sele f.lemma,a.lemma,h.strucrn,a.gntnum,a.report from gnt a INNER JOIN hierpair h on a.gntnum=h.subgntnum AND a.hdptr=h.gntnum AND h.strucrn>1 INNER JOIN lexeme l on a.lemma=l.lemma and l.postpos='' '' INNER JOIN gnt f on a.is=f.is and a.hdptr=f.hdptr  INNER JOIN hierpair i ON f.gntnum=i.subgntnum and h.gntnum=i.gntnum and f.hdptr=i.gntnum and i.strucrn<h.strucrn INNER JOIN lexeme m on f.lemma=m.lemma and m.marker<>''M'' where a.dfunc=''C''  and a.periodcmpl=''P'' and a.phras2<>''RESUM'' into cursor temp2
	
	', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (115, 1893, 436, N'This error indicates that justreas=69 is coded as a resumption word (literary subling resumption/pleonastic/duplication/repetition) but there is no such prior sibling.

***prior sqlnum=1893 before 20Jun19 whe phras2=RESUM was replaced with justreas=69.

This error indicates that phras2 is coded RESUM (literary subling resumption/pleonastic/duplication/repetition) but there is no such prior sibling.
SELECT b.gntnum,c.dfunc,c.acfpair,c.grel,c.report,c.* FROM gnt c LEFT OUTER JOIN gnt b ON c.hdptr=b.hdptr AND b.lemma=c.lemma AND c.gntnum2>b.gntnum2 WHERE c.phras2=''RESUM'' AND ISNULL(b.gntnum) into cursor (into1)

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (117, 835, 437, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 239, 438, N'Every completed interrogative main clause (mclauftyp=q/r/x) needs a row in qmarkimarker.dbf.
If not run qmarkimarker.prg.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1772, 439, N'This error indicates that a postpositive in a completed sentence comes later than position 6 in its matrix

*prior SQLnum=1772 before 28Sep18 when a better understanding was reached.  The definition of forerunners was changed to include other markers, so there were 5 forerunners instead of 2 nonmarker proleptics. The test population is completed sentences.
sele b.gntnum,MAX(b.lemma),MAX(b.bkchapvers),MAX(b.report),MAX(b.sibrn),count(*) from gnt a,gnt b,gnt f where a.gntnum=b.hdptr AND b.mmarker$''2bks'' AND b.periodcmpl=''P'' AND b.sibrn>1 AND a.gntnum=f.hdptr AND f.sibrn<b.sibrn AND empty(f.mmarker) group by b.gntnum having count(*)>2 into cursor (into1)

sele f.bkchapvers,f.lemma,f.sibrn,b.gntnum,b.lemma,b.report,b.sibrn,b.class,b.semfunc from gnt a,gnt b,gnt f,lexeme l,lexeme m where b.lemma=l.lemma and a.gntnum=b.hdptr AND l.postpos='' '' AND b.periodcmpl=''P'' AND b.sibrn>1 AND a.gntnum=f.hdptr AND f.sibrn<b.sibrn AND f.lemma=m.lemma AND EMPTY(m.lxmarkrtyp) and b.dfunc=''C'' and b.phras2<>''RESUM'' into cursor temp1

sele f.bkchapvers,f.lemma,f.sibrn,b.gntnum,b.lemma,b.report,b.sibrn,b.class,b.semfunc from gnt a,gnt b,gnt f,lexeme l,lexeme m ;
	where b.lemma=l.lemma and a.gntnum=b.hdptr AND l.postpos='' '' AND b.periodcmpl=''P'' AND b.sibrn>1 AND a.gntnum=f.hdptr AND f.sibrn<b.sibrn AND f.lemma=m.lemma AND EMPTY(m.lxmarkrtyp) and b.dfunc=''C'' and b.phras2<>''RESUM'' into cursor temp1


This error indicates that postpositives p (lexeme.postpos=P) have more than 2 proleptic elements (a.hdptr=b.hdptr and a.sibrn<b.sibrn)
	not counting proleptic markers (lexeme.lxmarkrtyp>'' '').

21May17 This is the best (most explicit and concise) operational definition of postpositive I have developed in 10 years since starting.
The constraint depends on the new systematic development of markers, which were already big in 2008 but not systematiclly developed until yesterday.

proposed improvement
sele b.gntnum,MAX(b.lemma),MAX(b.bkchapvers),MAX(b.report),MAX(b.sibrn),count(*) from gnt a,gnt b,gnt f,lexeme l,lexeme m where b.lemma=l.lemma and a.gntnum=b.hdptr AND l.postpos=''P'' AND b.periodcmpl=''P'' AND b.sibrn>1 AND a.gntnum=f.hdptr AND f.sibrn<b.sibrn AND f.lemma=m.lemma AND m.marker<>''M'' group by b.gntnum having count(*)>2 into cursor temp1
*15 with >1

sele b.gntnum,MAX(b.lemma),MAX(b.bkchapvers),MAX(b.report),MAX(b.sibrn),count(*) from gnt a,gnt b,gnt f,lexeme l,lexeme m where b.lemma=l.lemma and a.gntnum=b.hdptr AND l.postpos=''P'' AND b.periodcmpl=''P'' AND b.sibrn>1 AND a.gntnum=f.hdptr AND f.sibrn<b.sibrn AND f.lemma=m.lemma AND m.marker<>''M'' and b.phras2<>''RESUM'' group by b.gntnum having count(*)>1 into cursor postpositive_test
*15 with >1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1773, 440, N'This error indicates that a conjunctive marker comes later than position 6 in its matrix, i.e. has more than 5 forerunners.
There are two regular exceptions listed in exrul=11 and 12 that make this rule absoluted even though it has exgntnum1=gntnum
	which makes it look like a general rule at first.


*here is a distribution of conjunctive positions in the matrix for non-postpositive conjunctions.
SELECT b.strucrn,COUNT(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C6'' GROUP BY b.strucrn INTO CURSOR temp1
*However postpositive conjunctions are such a big part of conjunctives that they should be included
SELECT b.strucrn,COUNT(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C64'' GROUP BY b.strucrn INTO CURSOR temp1
*There are only 5 structures where the conjunctive position is greater than 6
SELECT b.strucrn,a.* FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C6'' AND b.strucrn>4 INTO CURSOR temp1
SELECT b.strucrn,a.* FROM gnt a,hierpair b WHERE a.gntnum=b.subgntnum AND a.hdptr=b.gntnum AND a.marker$''C64'' AND b.strucrn>6 INTO CURSOR temp1
*There are 3 reasons for later conjunctives (they are very late): 
*	1 large NPEND for SCONJ; 
*	1 late BOTHV on a OUTE, OUTE; 
*	3 phras2=RESUM (resumptive SCONJ).
NPEND are within the main clause, but is felt to be outside the subordinator clause.
BOTHV allows the late marker position exception.

**************
sqlnum=1772 prior to 29Sep18 

Conjunctives is a word with dfunc=C, whether conjunction or not.
This error indicates that some nonpostpositive coununctive is not first in its matrix (even though it is a nonpostpositive marker) 
	(i.e. that its matrix has non-marker proleptic words in front of the conjunctive).

*It appears that an sql for nonpostpositive conjunctives can be produced with strucrn instead of 	sibrn giving the same list
*sibrn keeps a and f on the same rank, but strucrn does not keep them at the same rank
*therefore, it is possible that the strucrn SQL could catch some cases that the sibrn SQL does not.
*It is my opinion that the completeness of the simpler sibrn SQL is coincidental, not necessarily always true, and the strucrn SQL is more complete.

sele f.lemma,a.lemma,h.strucrn,a.gntnum,a.report from gnt a INNER JOIN hierpair h on a.gntnum=h.subgntnum AND a.hdptr=h.gntnum AND h.strucrn>1 INNER JOIN lexeme l on a.lemma=l.lemma and l.postpos='' '' INNER JOIN gnt f on a.is=f.is and a.hdptr=f.hdptr  INNER JOIN hierpair i ON f.gntnum=i.subgntnum and h.gntnum=i.gntnum and f.hdptr=i.gntnum and i.strucrn<h.strucrn INNER JOIN lexeme m on f.lemma=m.lemma and m.marker<>''M'' where a.dfunc=''C''  and a.periodcmpl=''P'' and a.phras2<>''RESUM'' into cursor temp2
	
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1774, 441, N'Prepositions, markers themselves, may have articles, adverbial or conunctive forerunners
	but not other attributive or substantival proleptic dependents.
*There is one notable exception in OP3 (see report.dbf and view.dbf)
*This is a forerunner type of constraint, but not thorough.

*This is the prior SQL before 29Sep18, which had a difficult to understand set of conditions.
sele c.lemma,c.gntnum,c.report,a.* from gnt a  LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND c.isrn<a.isrn AND EMPTY(c.mmarker) where NOT ISNULL(c.gntnum) AND a.class$''PM'' AND c.acfpair<>''BP'' AND c.report<>''JPPO1'' into cursor (into1)
Prepositions are structure markers.
gnt.lxmarkrtyp>'' '' indicates a matrix marker.
Matrix markers do not tolerate proleptics generally
	except for postpositives, which generally have one proleptic
	and except for adverbial conjunctions, which act like functional postpositives (instead of lexical postpositives).
However prepositions generally tolerate one adverbial proleptic even though they are not postpositive.


This error indicates that the prepositional preposition (class$PM and there is a dependent with b.acfpair=''OP'') has proleptic dependents
	that are other than the three authorized proleptic (c.gntnum2<a.gntnum2) dependents of the PP:
	1	markers (gnt.lxmarkrtyp>'' '')
	2	adverbials to a preposition (dependent with adverbial acfpair=BP)
	3	the first position predicate attributive PAS O or OUTOS O.
Note that the condition does not apply to adverbs and adjectives that take objects,
	since those objects may sometimes precede the prepositional head.
Generally the preposition only has one non-marker proleptic (adverbial)
But here is a small list that permits two
SELECT a.gntnum,count(*),MIN(c.report+c.lemma),MAX(c.report+c.lemma),MIN(c.gntnum),MAX(c.gntnum) from gnt a INNER join gnt b ON a.gntnum=b.hdptr and b.acfpair=''OP'' AND b.periodcmpl=''P'' LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND c.isrn<a.isrn AND EMPTY(c.lxmarkrtyp) where NOT ISNULL(c.gntnum) GROUP BY a.gntnum HAVING count(distinct c.gntnum)>1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1775, 442, N'This error indicates that qmark.qmark does not contain all the completed GNT occurrences of class>'' '' that have question marks ('';''$gnt.punctstr).
The solution is probably to rerun qmarkimarker.prg.
Note that the question mark is stored twice, once in word where empty(class) and once in the gnt.punctstr of the last word before a punctuation string.
qmark.dbf and qmark are generated automatically every run of QMARKIMARKER.prg
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1776, 443, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1780, 444, N'This exception indicates that the matrix marker follows the structure head, contrary to the norm, and is not OP or EVER or postpositive.

Generally, markers other than postpositive and prepositional precede the marker phrase head.
There are a few exceptions like an interrogative OP or CARIN TINOS or the PLJN objects (see the SQL exemptions).

SELECT * FROM gnt WHERE marker>'' '' AND NOT marker$''P234''
*25107
SELECT b.acfpair,b.fragment,b.marker,a.report,a.class,b.acfpair,b.* FROM gnt a, gnt b,marker_xref c WHERE b.gntnum=c.gntnum  AND a.gntnum=c.mgntnum AND b.marker$''ACIB5PRIi6'' AND a.gntnum2>b.gntnum2
*25051
99.8% of the non participial, non postpositive markers are leading. only 0.2% of them are trailing.



*previous sql before 29Sep18 when the marker phrase head mgntnum was introduced into marker_xref
sele b.mmarker,b.word,b.report,b.grel,a.* from gnt a,gnt b where a.gntnum=b.hdptr AND a.senp=b.senp AND a.gntnum2<b.gntnum2 AND b.mmarker>'' '' AND NOT b.mmarker$''2bks'' AND NOT b.mmarker+LEFT(b.report,2)$''ROP,IOP'' AND b.grel<>''EVER'' into cursor (into1)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1822, 445, N'Postpositive forerunners in the matrix include markers and/or the head or one sibling and possiTbly one or two subordinates. The  postpositive thus occurs normally in position 2 of the matrix but never in position 1 and never after position 6.

The postpositive rule is that only one component (head or dependent) of the matrix of the postpositive precedes the postpositive, ignoring markers.
This error indicates that a postpositive has no head forerunner in its matrix but more than one non-marker forerunner sibling.
Dependents/subordinates of forerunner head or siblings are ignored along with markers in  this test.
The position of such subordinates is generally after the postpositive, but occasionally before stylistically.

a. the postpositive
b. the non-marker forerunner
h. the hierpair record of the postpositive
i. the hierpair record of the forerunner before the postpositive in the matrix
l. the lexeme record of the postpositive
m. lexeme of the non-marker forerunner
j. the head forerunner (which is excluded)
SELECT a.gntnum FROM hierpair h,gnt a,lexeme l,hierpair i,gnt b,lexeme m ;
	WHERE m.lemma=b.lemma AND EMPTY(m.lxmarkrtyp) AND b.gntnum=i.subgntnum AND h.gntnum=i.gntnum ;
	AND h.strucrn>i.strucrn AND l.lemma=a.lemma AND l.postpos=''P'' AND a.gntnum=h.subgntnum ;
	AND h.relrank=1 AND h.strucrn>2 AND i.relrank>1 ;
	GROUP BY a.gntnum HAVING COUNT(distinct b.gntnum)>1

SELECT a.gntnum FROM hierpair h INNER JOIN gnt a ON a.gntnum=h.subgntnum AND h.relrank=1 AND h.strucrn>2;
	INNER JOIN lexeme l ON l.lemma=a.lemma AND l.postpos=''P'' ;
	INNER JOIN hierpair i ON h.gntnum=i.gntnum AND i.relrank=1 AND h.strucrn>i.strucrn;
	INNER JOIN gnt b ON  b.gntnum=i.subgntnum;
	INNER JOIN lexeme m ON m.lemma=b.lemma AND EMPTY(m.lxmarkrtyp);
	LEFT OUTER JOIN hierpair j ON h.gntnum=j.gntnum and j.relrank=0 and h.strucrn>j.strucrn;
	WHERE isnul(j.gntnum);
	GROUP BY a.gntnum HAVING COUNT(distinct b.gntnum)>1
	
	
*some SQLs used to support assertions of the Postpositive article for the GC MVP written 3May18	
SELECT a.* FROM hierpair h,gnt a,lexeme l,hierpair i,gnt b,lexeme m WHERE m.lemma=b.lemma AND EMPTY(m.lxmarkrtyp) AND b.gntnum=i.subgntnum AND h.gntnum=i.gntnum AND h.strucrn>i.strucrn AND l.lemma=a.lemma AND l.postpos=''P'' AND a.gntnum=h.subgntnum AND h.relrank=1 AND h.strucrn>2
*67
SELECT a.* FROM hierpair h,gnt a,lexeme l,hierpair i WHERE h.gntnum=i.gntnum AND h.strucrn>i.strucrn AND l.lemma=a.lemma AND l.postpos=''P'' AND a.gntnum=h.subgntnum AND h.relrank=1 AND h.strucrn>2
*183
SELECT a.* FROM hierpair h,gnt a,lexeme l,hierpair i,gnt b,lexeme m WHERE m.lemma=b.lemma AND EMPTY(m.lxmarkrtyp) AND b.gntnum=i.subgntnum AND h.gntnum=i.gntnum AND h.strucrn>i.strucrn AND l.lemma=a.lemma AND l.postpos=''P'' AND a.gntnum=h.subgntnum AND h.relrank=1 AND h.strucrn>2 AND i.relrank>1
*24
SELECT a.* FROM hierpair h,gnt a,lexeme l WHERE l.lemma=a.lemma AND l.postpos=''P'' AND a.gntnum=h.subgntnum AND h.relrank=1 AND h.strucrn>2
*84
SELECT b.lemma,a.gntnum2<b.gntnum2,b.lemma,b.acfpair,a.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class$''M'' AND a.report>'' '' AND b.acfpair=''OP''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (118, 1854, 446, N'This error indicates that gnt.marker has been coded on a lexeme other than the marker lexemes (lexeme.lxmarkrtyp>'' '').
29Sep18
This should not happen since gnt.marker is autopopulated by syntxsql1.prg.
However, If it does happen, it means that some lexical or report change has occurred that may cause the base population of 124 marker lexemes to be altered.

SELECT lxclass,marker,COUNT(*) FROM gnt WHERE marker>'' '' AND periodcmpl=''P'' GROUP BY lxclass,marker
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 167, 447, N'This error means that a first or second person (finite personal) verb has some subject other than the pronouns. Such verbs should not have explicit subjects. Nonpronominal subjects are reserved for third person or plural verbs.

It is possible to say EGW PAULOS PARAKALW (where report=EPXOR, not SUBJ for PAULOS). But there PAULOS is not the subject.
PAULOS GRAFW is wrong precisely because it LACKS the pronoun.
(SELECT b.* from gnt a,gnt b WHERE a.lemma=''EGW'' AND a.case=''N'' AND a.gntnum2+1=b.gntnum2 AND b.class$''N'' AND b.case=''N'' AND b.report>'' '' AND b.report<>''PNS'')

sele * from gnt where report=''SUBJ'' and hdptr>0 and not LEFT(lemma,5)$''EGW  ,SU   ,OS   ,AUTOS,TIS  ''and hdptr in (sele gntnum from gnt where pers+numb$''1S,2S'')

*************************Dec 07, report2=SALU is exempted
subjects of personal verbs (1st or 2nd finite)
	must be personal pronouons or other masculine pronouns or adjectives

(neuter subjects are prohibited, as are nouns ?why?????)

This more general statement seems to be true, but it is impossible generally (Timothy and I will come )
sele * from gnt where report=''SUBJ'' and hdptr>0 and not(gramclas+gmorphtag=''OP'' or gend=''M'' and gramclas$''OJ'') and hdptr in (sele gntnum from gnt where pers+numb$''1S,2S,1P,2P'') into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 455, 448, N'MCLAU do not have real gaps.
SCLAU,QCLAU,RCLAU rarely have real gaps.
exception (nominative/relative pendant sgapjust=16)

previous sql prior to shifting sgapjust from gnt to strucstats
sele * from gnt where sgapjust>0 AND sgapjust<99 AND sgapjust<>16 AND class=''f'' and periodcmpl=1 into cursor temp1

sele a.* from gnt a,strucstats s where a.gntnum2=s.gntnum2 and s.sgapjust<>98 into cursor temp1

(The postpositive DE etc by themselves merely cause separations, not real gaps: strucmast.sgapjust=99).
Real gaps (sgapjust) are calculated in syntxsql2.prg and posted to strucmast.dbf.
All mxrec2-mnrec2>=cnt indicate a discontinuity of the structure, either a separation or a real gap.
(it is possible to have more than one separation in the structure or both kinds).
Most gapped structures have only one gap, but a very small number have two.
i.s. is always ungapped, and this is almost a correlary of ungapped MCLAU.
It is possible for MCLAU to have a postpositive interrupter, but not for i.s. to have one. So ungapped is not quite the same as discontinuous.
sele s.sgapjust,a.* from gnt a,strucmast s where a.gntnum=s.gntnum AND s.sgapjust>0 AND s.sgapjust=99 AND a.class=''f'' AND (a.unit=''M'') and s.mxrec2-s.mnrec2>=s.cnt

WARNING FOR excode=''m''
The m goes on the structure HEAD, not on the detachment!


Instructions when you get this error to identify the gap(interruption) in the clause:
SELECT * from gnt WHERE gntnum in (sele subgntnum from strucbloc where gntnum=134871 and sctrtyp=''g'')

Normally the detachment is from a nonmain clause.
But a shell coordinating adverbial detachment may come off from a main clause as well.
These details are not constrained in this sql, but probably could be in another one if the gapped clause becomes more common.

', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 1522, 449, N'All policy exceptions in gnt.hdptr to the general policy (codpolnum=29) that nonverbal adverial components should report to one of the closest verbs on either side. Exceptions must be justified with justreas_xref.dbf row with that gntnum where justreas.justtyp=1.

This sqlnum=1522 indicates that the exception exists but  is not recorded in justreas_xref.

At first it seems like structure or unit interruptions would help this constraint against detached adverbials, i.e. against intervening verbs between the head verb and dep acfpair=BV.
However intervention is not interruption in structure. 
Structure interruptions are only identified for periodcmpl=P and besides the intervening verb is often not an interruption.
And units are also only identified for periodcmpl=''P''.
It is true that all non-head verb interventions between the adverbial and its verbal head are identified as interruptions in the unit analysis,	
	of completed sentences (see comparison under terms)
	nevertheless, the unit info adds nothing to the adverbial detachment  beyond the hdptr
	i.e., interventions are easy to detect and unit does not facilitate detection of interventions.

sqlnum=1522 and 1845 go together.

*******former sqlnum=1522 prior to 25Aug18 when sqlnum=1522, 1523 and 1623 were combined into 1522 and justreas_xref and justreas were updated.
sele a.word,x.word,x.gntnum,x.report,b.* from gnt a INNER JOIN gnt b ON  a.gntnum2<b.gntnum2 and a.gntnum=b.hdptr AND b.acfpair=''BV'' AND b.lxclass<>''V'' LEFT OUTER JOIN gnt x ON x.lxclass=''V'' AND a.senp=x.senp AND a.gntnum2<x.gntnum2 AND x.gntnum2<b.gntnum2 AND (b.kaigrp=0 or b.kaigrp=x.kaigrp) LEFT OUTER JOIN justreas_xref y on y.gntnum=b.gntnum and inlist(y.justreas,1,2) where NOT ISNULL(x.gntnum) AND ISNULL(y.gntnum) into cursor (into1)


SELECT a.word,x.word,x.gntnum,x.report,b.* from gnt a INNER JOIN gnt b ON  a.gntnum2<b.gntnum2 and a.gntnum=b.hdptr AND b.acfpair=''BV'' ;
	LEFT OUTER JOIN gnt x ON x.lxclass=''V'' AND a.senp=x.senp AND a.gntnum2<x.gntnum2 AND x.gntnum2<b.gntnum2;
	WHERE NOT ISNULL(x.gntnum) AND (b.kaigrp=0 or b.kaigrp=x.kaigrp);
	INTO CURSOR temp1
SELECT a.word,x.word,x.gntnum,x.report,b.* from gnt a INNER JOIN gnt b ON  a.gntnum2<b.gntnum2 and a.gntnum=b.hdptr AND b.acfpair=''BV'' ;
	LEFT OUTER JOIN gnt x ON x.lxclass=''V'' AND a.senp=x.senp AND a.gntnum2<x.gntnum2 AND x.gntnum2<b.gntnum2 AND (b.kaigrp=0 or b.kaigrp=x.kaigrp);
	WHERE NOT ISNULL(x.gntnum) INTO CURSOR temp1

SELECT a.word,x.word,x.gntnum,x.report,b.* from gnt a INNER JOIN gnt b ON  a.gntnum2<b.gntnum2 and a.gntnum=b.hdptr AND b.acfpair=''BV'' ;
	LEFT OUTER JOIN gnt x ON x.lxclass=''V'' AND a.senp=x.senp AND a.gntnum2<x.gntnum2 AND x.gntnum2<b.gntnum2 AND (b.kaigrp=0 or b.kaigrp=x.kaigrp);
	LEFT OUTER JOIN justreas_xref y on y.gntnum=b.gntnum and inlist(y.justreas,1,2);
	WHERE NOT ISNULL(x.gntnum) AND ISNULL(y.gntnum) INTO CURSOR temp1

SELECT a.word,x.word,x.gntnum,x.report,b.* from gnt a INNER JOIN gnt b ON  a.gntnum2<b.gntnum2 and a.gntnum=b.hdptr AND b.acfpair=''BV'' AND b.lxclass<>''V'';
	LEFT OUTER JOIN gnt x ON x.lxclass=''V'' AND a.senp=x.senp AND a.gntnum2<x.gntnum2 AND x.gntnum2<b.gntnum2 AND (b.kaigrp=0 or b.kaigrp=x.kaigrp);
	LEFT OUTER JOIN justreas_xref y on y.gntnum=b.gntnum and inlist(y.justreas,1,2);
	WHERE NOT ISNULL(x.gntnum) AND ISNULL(y.gntnum) INTO CURSOR temp1

In the sql 
a head word verb (a.gntnum=b.hdptr)
b dependent adverbial nonverb (acfpair=BV and b.lxclass<>''V'')
x the closer verb to b between a and b
y the coded exceptions to the "closest-verb" rule in justreas_xref.

', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 1755, 450, N'This error in parsedinf l indicates that some msmpl that allows no aorist for inherent stem reasons (msvstemiw=M0/W0) is so classified for a valid reason,
	not merely because there happens to be no aorist occurence in the NT.
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 1845, 451, N'5Sep18
This error indicates that a justtyp=1 justreas exception justification row exists in justreas_xref but the corresponding gnt occurrence matching the expected conditions for justtyp=1 (nonverbal adverbial with non-head verb intervening between itself and its verbal head) does not exist.
This validation supports the requirement/coding policy that exceptions to the general rule that nonverbal adverbials modify one of their nearest verbs must be recorded and justified in justreas_xref with justreas.justtyp=1.
Because the solution is to delete the justreas_xref row, it is called weeding justreas_xref.

sqlnum=1522 and 1845 go together.


SELECT j.* from justreas_xref j LEFT OUTER JOIN gnt c ON c.gntnum=j.gntnum AND c.acfpair=''BV'' AND c.lxclass<>''V'' left outer join gnt a on a.gntnum=c.hdptr and a.lxclass=''V'' LEFT OUTER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 WHERE ISNULL(b.gntnum) AND NOT ISNULL(jj.justtyp) into cursor (into1)
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 1900, 452, N'14Jan18
This error indicates that the trailing uncoordinated genitive skips the closest uncoordinated noun candidate for head,
	contrarary to the general coding policy,
	and lacks the exception justification ( justreas=38/39) in justreas_xref.
	
The two acceptable reasons for the exception are
1 semantic (at the discression of the coder)
2 syntactically determined by the articles (although not programmatically else these exceptions would be incorporated into the policy)
This policy was triggered by seeing semantic exception  to the general rule in Mark 2:28

SELECT distinct c.gntnum,c.grel,c.report,c.bkchapvers FROM gnt c INNER JOIN gnt a on a.gntnum=c.hdptr AND c.acfpair=''Zs'' AND c.kaigrp=0 AND c.grel=''GEN '';
	LEFT OUTER JOIN gnt b ON c.is=b.is AND b.class=''N'' AND a.isrn<b.isrn AND b.isrn<c.isrn AND b.kaigrp=0 ;
	LEFT OUTER JOIN justreas_xref j ON j.gntnum=c.gntnum;
	WHERE c.is>0 AND NOT ISNULL(b.gntnum) AND (ISNULL(j.gntnum) OR NOT INLIST(j.justreas,38,39))
15 exceptions
SELECT b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''GEN '' AND a.gntnum2<b.gntnum2 AND b.kaigrp=0
*in a traling genitive population of 4345

', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 1906, 453, N'17Jan19
This error indicates that a gntnum with more than one justreas occurs in justreas_xref 
		(which is permissible if the justtyp are different)
	but here the justtyp have the same justtyp,
		contrary to the intent, policy and construction of justreas_xref
			which makes justtyp-gntnum the effective UK of justreas_xref
				even though justtyp is only inherited by and does not actually occur in justreas_xref.
Note that this constraint does not occur automatically from the UK gntnum-justreas
	because justtyp is inherited and not an immediate attribute of justreas_xref;
	it is possible for the rows to comply with the UK constraint
		and still violate sqlnum=1906.
		
		', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (119, 1908, 454, N'27Jan19
This person agreement error (solecism) indicates that a relative clause is attributive to a first or second person personal pronoun,
	but the RC verb does not agree in person with the personal pronoun.
Instead of storing the exceptions in exapproved, these solicisms are stored in gnttag_xref under gnttag=1 (person
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (121, 1795, 455, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (125, 1860, 456, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (127, 1883, 457, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (128, 1865, 458, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (129, 1720, 459, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (134, 1920, 460, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (136, 1900, 461, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (137, 339, 462, NULL, False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (137, 398, 463, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 186, 464, N'22Nov18 direct objects and retained objects of  a true passive verb
This error indicates that the (noninfin and non subordinator clause transitive object)  has been coded with report=RETOB/DOP,
	as if it were the transitive object of a true passive verb,
	but lacks at least one of the four licensing conditions that license these two similar reports
	1	head verb must be licensed for this report in hlemrepsem (hlemrepsem.report$''RETOB,DOP  '')
	2	head verb lexeme must be transitive (verbtype1=t)
	3	head verb occurrence must be true passive (gnt.truepass=P)
	4	head verb lexeme is naturally active (lemvoic=A, not passive deponent) for RETOB
			or a technical passive deponent (lemvoic=a) for DOP for those two verbs.
Conditions 2 and 4 are redundant because they are already implied in the hlemrepsem rows,
	based on other syntxsql constraints supporting true passive as opposed to passive voice,
	but the conditions are included anyway in order to have a comprehensive picture of the topic of transitive objects of a true passive,
	a generally mysterious topic finally made precise here.
Note that in addition to validating the four licensing conditions for these two reports,
	the sqlnum=186 constraint also indicates the small differentiating condition between the two similar passive objects, RETOB and DOP,
	namely whether the lemma is inherently active transitive (lemvoic=A) or a passive deponent in the GNT but generally active (lemvoic=a).
	Clearly, both transitive objects of a true passive exclude intransitives and ordinary passive deponents, even if passive in voice.
	Clearly, both of these reports need verbtype1=t and lemvoic=A/a and truepass=P, and voic=P is not sufficient by itself.
While it is true that this sqlnum=186 constraint is complex with 4 licensing conditions and two different reports,
	it was made complex in order to document both types of transitive objects of a true passive 
	together in one SQL in order to capture all the 3 common conditions plus the one subtle difference in one snapshot,
	instead of having the individual constraints strewn in various SQLs in a way that is hard to trace and integrate.
This complex sql and its inverse for RETOB/DOP represent the careful integration of years of ideas and developments, reduced to testability.

Note that RETOP/DOP are only 2 of 26 specific grammatical relations that require true passive head verb (via report.trupas) 
	and that this condition (relation between head verb gnt.truepass=P and dependent report.trupas=P) is validated in sqlnum=1336/7,
	and that the head verb lemma itself is also validated independently in another sqlnum against head lexeme for hlemrepsem.report=RETOB/DOP.
	
*Sqlnum=186		checks for the report=DOP/RETOB but missing one of the 	
*SELECT a.lemma,a.truepass,a.voic,l.lemvoic,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr ;
	INNER JOIN lexemev l ON a.lemma=l.lemma INNER JOIN verbtype v ON v.verbtype=l.verbtype;
	LEFT OUTER JOIN hlemrepsem h ON h.lemma=a.lemma AND b.report=h.report;
	WHERE b.report$''DOP  ,RETOB'' AND (ISNULL(h.report) OR a.truepass<>''P'' OR NOT b.report+l.lemvoic$''RETOBA,DOP  a'' OR v.verbtype1<>''t'' or a.voic<>''P'')

*The inverse sqlnum=1882
SELECT a.lemma,a.truepass,a.voic,l.lemvoic,b.* FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr;
	 AND b.acfpair=''OV'' AND b.grel<>''IO'' AND b.class<>''n'' AND b.claustyp<>''SCLAU'';
	INNER JOIN lexemev l ON a.lemma=l.lemma INNER JOIN verbtype v ON v.verbtype=l.verbtype;
	LEFT OUTER JOIN hlemrepsem h ON h.lemma=a.lemma AND h.report$''RETOB,DOP  '';
	WHERE NOT ISNULL(h.report) AND v.verbtype=''t'' AND a.truepass=''P'' AND l.lemvoic$''aA'' and a.voic=''P'' AND b.report<>h.report


*former sqlnum=186 before 21Nov18 when DOP was changed from passive voice to truepass which excludes intransitive verbtype and passive deplonents.
sele b.* from gnt a,gnt b,corresp c where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and a.voic+c.report$''MDOP  ,PDO    '' into cursor (into1)
*Former constraint (into) label: passive_verb_has_report_dop_middle_has_do         


This sql constraint is per occurrance, not per lexeme.

This is the fuller version:
I have not completed its testing yet. (oct 29 07)
sele b.* from gnt a,gnt b,corresp2 c where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and a.voic+b.report$''MDOP  ,PDO    '' into cursor temp1

see similar but not same sqlnum=416
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 191, 465, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 722, 466, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 723, 467, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 730, 468, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1072, 469, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1108, 470, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1112, 471, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1307, 472, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1632, 473, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1644, 474, N'The extended discourse needs its discourse expression control verb to be one of the head verbs in hlemrepsem with one of the 6 dependent reports that belong to grel=DD/ID.
This error indicates that eqptr has been accidentally coded to point to an unlicensed discourse expression control word.

Even though eqptr and eqptr2 are a kind of discourse, they lack a discourse report and so do not fit in the hlemrepsem system directly,
	but are brought under the hlemrepsem discourse licensing indirectly through these 2 SQL''s.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1645, 475, N'This sql 1645 is a mere extension of sqlnum=1645 from eqptr to eqptr2, broken for runtime efficiency.
It was discovered that the OR or INLIST in 1645 made the SQL so inefficient that it was much much faster to run it twice.

The extended discourse needs its discourse expression control verb to be licensed by one of the a discourse control verb in hlemrepsem with one of the 6 dependent reports that belong to grel=DD/ID.
This error indicates that eqptr2 has been accidentally coded to point to an unlicensed discourse expression control word.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1655, 476, N'This error indicates that some report-semfunc+head lemma is in the master hlemrepsem but does not occur in gnt.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1671, 477, N'14Jan16 This SQL enforces the licensing of DOSUN by head verbs in hlemrepsem with report=DOSUN
This error violation indicates that a DOSUN governing verb has a SUBJA grandchild
	which is exceptional and requires justification in exapproved.comment (see reqexrule=R in this row)
The choice is between DOSUN and SUBJA for infinitives with an accusative subject
	where the infinitive is headed by a transitive verb
	and there is an accusative substantival that could either be considered
		the DO of the head verb or the SUBJA of the infinitive.
The GNTGC policy 1 is that if this situation occurs, the DOSUN chosen (i.e. DO must turn into DOSUN). (sqlnum=1659)
	(The enforcement mechanism is the osrcptr of the infinitive compared to the DOSUN)
	Only the coder knows if the accusative object qualifies as a DO.
		(GNTGC has no coding option at first to detect programmatically if SUBJA is coded improperly and should be DOSUN)
	(The exceptions is for coordinate constructions where only one of the coordinates is given as the source of the infinitive.
	(In that case the other coordinates are simply marked DO, and only the one is marked DOSUN.
	(Admittedly this is a coding shortcut since probably they are all subjects, but implicit).
However, the assertion is attempted that certain verbs are in fact DOSUN head licensers and they occur in hlemrespem.
	(Admittedly the method of detection of this licensing set of DOSUN verbs is merely generated from the actual coding results, all of them.)
	(But this sqlnum=1671 enforces a legitimacy to the DOSUN licensing set
		by insisting that if a verb ever does take DATSON, then it may not take SUBJA
		unless there are clearcut reasons
			that may be programmatically difficult to cram into a single SQL (such as tight proximity/juxtaposition)', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1682, 478, N'This error indicates that either
	hlemrepsem and lemgov_opcase and comparsup are not matched
	or the report=GCMP is based on a positive (PERISSOS) functioning as a comparative rather than a real comparative in comparsup.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1718, 479, N'This error indicates that some head verb takes two different kinds of substantival infinitival objects,
	i.e. that the strict partition of grel=NC by head verbs has been violated.
The method of constraint enforcement involves examining the hlemrepsem head licensing table
	because all grel=NC reports are in hlemrepsem.
	*SELECT * from report WHERE grel=''NC '' AND NOT report in (sele report FROM hlemrepsem)
This constraint sqlnum=1718 insures that a logical outline of substantival complement infinitives can be presented in GCUI by head verbe and type.

The "exception" for the articular infinitive (report=NOA) is because the reports mix marker syntax (structural) and function syntax.
*this SQL shows that NOA-NOBJI is the only violation of the partition.
SELECT lemma,count(*),MIN(report),MAX(report) FROM hlemrepsem WHERE report in (sele report FROM report WHERE grel$''NC   ,NB   '') GROUP BY lemma HAVING count(*)>1
NOA is a marker syntax report.

*this SQL shows that NOA is conceptually a subset of NOBJI.
*theoretically NOA could be replaced by NOBJI and the articular restriction removed from NOBJI in the licensing,
*	but this will not happen because the quick examination of licensing by articular marker in report is useful.
SELECT a.osrcptr,a.lemma,b.osrcptr,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.class=''n'' AND b.report<>''NOA'' AND a.lemma in (sele lemma FROM hlemrepsem WHERE report=''NOA '')
*This SQL shows that there are no other articular infinitives of a verb other than NOA and infinitival discourse (grel=ID, report=IDxx).
SELECT grel,report,art,count(*) from gnt WHERE class=''n'' AND acfpair$''OV,PV'' GROUP BY grel,report,art


*The neat partition of predicate infinitives is not extendable from substantival complements to adverbial infinitives
	because a number of verbs take both complementary (substantival) and adverbial infinitives.
	*SELECT lemma,count(*),MIN(report),MAX(report) FROM hlemrepsem WHERE report in (sele report FROM report WHERE grel$''NC   ,NB   '') GROUP BY lemma HAVING count(*)>1

SELECT lemma,count(*),MIN(report),MAX(report) FROM hlemrepsem WHERE report in (sele report FROM report WHERE grel$''NC   ,NB   '') GROUP BY lemma HAVING count(*)>1

*infinitives are broadly divided into 9 grel and 8 acfpair 
	and 8 of these 11 combinations may be articular.
	Interestingly, all OPI are articular (a spectacular rule, given the 182 occurrences).
SELECT acfpair,grel,MAX(art),MIN(art),count(*) FROM gnt WHERE class=''n'' AND report>'' '' GROUP BY acfpair,grel
*only grel=NB is exclusively infinitival;  the other 8 grel mix classes.
	SELECT * from infin_distrib WHERE grel in (sele grel FROM gnt WHERE class<>''n'')

*31 reports take infinitives
SELECT acfpair,grel,report,MAX(art),MIN(art),count(*) FROM gnt WHERE class=''n'' AND report>'' '' GROUP BY acfpair,grel,report INTO CURSOR infin_distrib_by_report
*only 7 of the 31 allow any other class besides infinitives
SELECT * from infin_distrib_by_report WHERE report in (sele report FROM gnt WHERE class<>''n'')
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1829, 480, N'This error, connected to sqlnum=1828 and 1830, q.v., indicates that a claustyp=RC could be indirect discourse (report=ID) but is not so coded.
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1880, 481, N'This error indicates that a basic bitrans lemma (hlemrepsem.report=DO1) takes two non-coordinated transitive objects (acfpair=OV and grel<>IO),
	but neither of them is DO1.
	contrary to the GC coding  policy that a basic bitransitive verb with2 un-coordinated transitive objects must have the bitransitive DO1;
	remember that some transitive objects are coordinated with kairep if possible.

sqlnum=191 and sqlnum=1880 are inverse, if and only if licensing conditions for report=DO1 and hlemrepsem.report=DO1.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (138, 1882, 482, N'see inverse 186', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 520, 483, N'This constraint is redundant with the same constraint in uk.dbf', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 521, 484, N'However adjectival relative pronoun heads  of AN/EAN with report=EVERO do not need srcptr.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1027, 485, N'This error indicates that some row in lemmrepsem is not a report-licensable lemma from lexeme.lr=L 
	and is not a lemma-licensable report from report.rl=RB
	and therefore has no reason for being in the licensing table lemrepsem and needs to be weeded.


*old
if a repsemfunc row does not represent a lemma that is licensed by its report, then it must represent a report that is licensed by its lemma (report.rl=RB)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1631, 486, N'This error indicates that a coded GNT occurrence (dfunc>'' '') has one of the three required conditions for inclusion in lemrepsem.dbf (scope)
	1 close class PMOoABITC (all but open classes VNJ, half)
	2 or report.rl=R/B
	3 or lexeme.lr=L
but the gnt.lemma+report+semfunc is not in (the licensing) lemrepsem.dbf

*former SQL before 29Dec18 when it was made to test all three inclusion conditions:
sele * from gnt where report>'' '' AND (class$''PMOo'' and dfunc=''B'' OR class$''ABCIT'' OR dfunc=''C'') and NOT lemma+report+semfunc in (sele lemma+report+semfunc FROM lemrepsem where lrstyp$''LRBX'') into cursor (into1)

The sqlnum=1631 constraint on lemrepsem licensing scope could be rewritten:
SELECT * FROM gnt WHERE (class$''OoABITCPM'') AND report>'' '' AND NOT report+lemma+semfunc in (SELECT report+lemma+semfunc FROM lemrepsem)


SELECT a.* from gnt a,class c,fgclass f,nomclass n WHERE a.class=c.class AND c.fgclass=f.fgclass AND f.nomclass=n.nomclass AND n.openclose$''Cc'' AND a.dfunc>'' '' AND NOT a.lemma+a.report+a.semfunc in (sele lemma+report+semfunc FROM lemrepsem)


*former SQL before 
sele * from gnt where report>'' '' AND (class$''ABCIT'' OR LEFT(lemma,7)$''ACRI   ,ENWPION,EWS    ,MECRI  ,MJN    '') AND NOT lemma+report+semfunc in (sele lemma+report+semfunc FROM lemrepsem WHERE lrstyp$''LB'') into cursor temp1

SELECT * from lemrepsem WHERE NOT lemma in (sele lemma FROM lexeme where lxclass$''ABCIT'' ) AND NOT LEFT(lemma,7)$''ACRI   ,ENWPION,EWS    ,MECRI  '' AND lrstyp$''LX''

combinations of class and dfunc

class	dfunc
A
B
C
I
T
		C (which only has class=CBMT)
P		B (so all dfunc=B except class=fnpNJ)
M		B
O		B
o		B

Note that the lemrepsem.dbf creation routine states it more simply
SELECT IIF(l.lr=''L'',IIF(r.rl$''RB'',''B'',''L''),IIF(r.rl$''RB'',''R'',IIF(a.lxclass$''PMOo'' AND a.dfunc=''B'',''X'',''Y''))) as lrstyp,;
	a.lemma,a.report,a.semfunc,a.lxclass,a.dfunc,0000 as uk1lrs,count(*);
	FROM gnt a,report r,lexeme l ;
	WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.report=r.report ;
	AND a.dfunc>'' '' AND (a.class$''PMOoABITC'' OR a.dfunc=''C'' OR l.lr=''L'' OR r.rl$''RB'') ;
	GROUP BY a.lemma,a.report,a.semfunc,a.lxclass,a.dfunc,l.lr,r.rl ;
	INTO dbf tempdbf1
	
This simply means that all 9 closed classes=PMOoABITC are fully licensed and included in repsemfunc.
The lexeme.lr=L condition only adds three lexemes not on those classes: W, MJN, ENOCOS.
SELECT lxclass,count(*),MIN(lemma),MAX(lemma) FROM lexeme WHERE lr=''L'' GROUP BY lxclass
*report.rl add 17 other reports that include open classes (N,J,f, but no p,n) to the 178 close-class reports.
SELECT a.class,a.dfunc,a.grel,a.report,count(*),count(distinct a.lemma) FROM gnt a,report r WHERE a.lxclass$''VNJ'' and a.report=r.report AND r.rl$''RB'' GROUP BY r.roword3,a.class,a.dfunc,a.grel,a.report
SELECT a.class,a.dfunc,a.grel,a.report,count(*),count(distinct a.lemma) FROM gnt a,report r WHERE NOT a.lxclass$''VNJ'' and a.report=r.report AND r.rl$''RB'' GROUP BY r.roword3,a.class,a.dfunc,a.grel,a.report



A logical place to extend lemrepsem would be adverbial adjectives:
SELECT DISTINCT lemma+report+semfunc from gnt WHERE class=''J'' AND dfunc=''B'' AND lemma+report+semfunc in (sele lemma+report+semfunc FROM lemrepsem)
*10
SELECT DISTINCT lemma+report+semfunc from gnt WHERE class=''J'' AND dfunc=''B'' AND NOT lemma+report+semfunc in (sele lemma+report+semfunc FROM lemrepsem)

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1633, 487, N'This lemma and report are in hlemrepsem, but not the SEMFUNC.
The policy is that if a lemma+report is in repsemfunc, then all its occurring 
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1634, 488, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1635, 489, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1636, 490, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1637, 491, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1638, 492, N'This error indicates that lexeme.conjtyp is conjunctive but the lemma is not licensed per report-semfunc in lemrepsem.
This error indicates that the lemma is conjunctive (lexeme.conjtyp>0 means that the word is a conjunction or used conjunctively)
	but the associated lemma-report-semfunc does not occur in lemrepsem as required by lemrepsem completness policy.

This sql is not a validation of the value of lexeme.conjtyp (which is only used as a substitute for the condition that class=C or dfunc=C).
An alternate form of the same validation without conjtyp is:
sele * from gnt g where g.report>'' '' and (g.class=''C'' or g.dfunc=''C'') AND NOT exist (sele m.* from lemrepsem m WHERE  g.lemma=m.lemma AND g.report=m.report AND g.semfunc=m.semfunc) into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1650, 493, N'This error indicates that some GNT word with dfunc=C lacks lemma+report+semfunc in lemrepsem.dbf.

This validation sqlnum=1650 appears to be a redundant subset of sqlnum=1631 since all conjunctive functions are performed by class=CBMT.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (139, 1654, 494, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (140, 269, 495, N'This error means that some lemma+semfunc in coded gnt (dfunc>'' '') is not licensed by repsemfunc.


Old sql prior to 18May17 (sometime before that all report-semfunc were required, regardless of dfunc.)
sele * from gnt where dfunc=''B'' AND NOT report+semfunc in (sele report+semfunc FROM repsemfunc WHERE advtype>'' '') OR dfunc>'' '' AND dfunc<>''B'' AND NOT report+semfunc in (sele report+semfunc FROM repsemfunc WHERE advtype='' '') into cursor temp1

30Sep15
This error indicates that either some report-semfunc combo is in gnt but not in the master repsemfunc,
	or that the repsemfunc.advtype is missing from an adverbial report,
	or that a repsemfunc.advtype occurs in a non-adverbial report.

*****former sql prior to 30Sep15 when advtype was added to repsemfunc and repsemfunc was expanded to include all blank gnt.semfunc
sele bkchapvers,report,semfunc,gntnum from gnt where semfunc> '' ''  AND NOT report+semfunc in (sele report+semfunc FROM repsemfunc) into cursor temp1

**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.rreqrep2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.rreqrep2=r means gnt.report2 should be posted for this report but is empty. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************


sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1

*obsolete below
*sql prior to 5Nov2011

sele bkchapvers,report,report2,gntnum from gnt where report2> '' '' AND report in (sele report FROM report WHERE rreqrep2$''BY'') AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1

gnt report+report2 must be in report2 if report.rreqrep2=Y/B

Certain reports (indicated by report.rreqrep2=Y/B) require the report+report2 combination in gnt
	to exist as a master row in report2.dbf.
report.rreqrep2=B - if report2 is not balnk for the exahustive report, then a matching report2 must be in report2.dbf
	(gnt.report+gnt.report in (sele report+report from report2)
report.rreqrep2=Y - the same as B, but if refcmpl=1 then report2 must not be empty for this report.report.

Not that this constraint is uncompleted.
When the coding project is finished, the condition limiting the scopy of rreqrep2 will be removed.
see sqlnum=424


*******prior to 24Oct08 when the report.rreqrep2 and gnt.refcmpl columns were added.

*former sql:
*report$''B    ,GEN  ,K    ,BC   '' AND report2>'' '' AND NOT report+report2 in (sele report+report2 FROM report2) and not ''p''$excode


The non-structural syntax goal is to type the adverbs and genitives.
This sql merely requires that report2 for these reports should be in report2.dbf master.
Note that the requirement for completion of report2 coding is completely separate (see refcmpl.dbf and refpair.prg).

The report2.dbf lookup/master insures a uniform treatment of the classification.
Report2 enters into the non-structural aspect of syntax.
It is definitely second class in the overall scheme of syntax.
This kind of nonstructural "syntax" classification is treated extensively in Wallace "Intermediate Greek Grammar".
While it might be the primary focus of some people, it is merely a tiny add-on in this DR project.
The quality of the non-structural aspect of this project is far below the quality of the structural syntax.
And the structural syntax is independent of the non-structural syntax.
The quality the whole project, especially the structural part, should not be judged on the quality of the non-structural part.
Bluntly, I would advise anyone who is looking for quality work in the non-structural syntax, of a level comparable to the quality in the structural syntax,.. I would advise such a person to simply discard the report2 classification and not get hung up on it.  It is a more or less endless swamp, and I do not have time to do any more than a rough job.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (140, 684, 496, N'**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.exhrpt2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.exhrpt2=r means gnt.report2 not empty for this report. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************
sqlnum=684 might be redundant with sqlnum=269 or 1039', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (140, 1039, 497, N'**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.exhrpt2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.exhrpt2=r means gnt.report2 not empty for this report. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************

*former sql
sele * from rreport2 where NOT report in (sele report FROM report WHERE NOT EMPTY(rreqrep2)) into cursor temp1
*obsolete below
This error means that report2.dbf contains a report that is not identified as report.rreqrep2=R/r
This violates the policy scope of reports that may occur in report2.dbf.
To fix this error, add report.rreqrep2=R/r for this report or remove the row from report2.dbf

This coding for rreport2 is unfinished
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (140, 1040, 498, N'This error means that report.rreqrep2 (the gnt.report2 must be in rreport2 for this report) is R/r, but no row for this report occurs in rreport2,
	so the rreqrep2 is useless.
	
Fix this inconsisency by
1.	blanking report.exhrpt2 for this report because it is useless, misleading and confusing
2. 	or adding rows for this report-report2 to rreport2.

*30Mar19 reqsemfunc is a redundant switch with repsemfunc (see explanation in colnam.comment under colnam=REQSEMFUNC.

**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.exhrpt2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.exhrpt2=r means gnt.report2 not empty for this report. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (140, 1041, 499, N'1Nov2011
rreport2.report2 is a foreign key in rreport2.dbf whose parent is report2.dbf
This temporary sql is redundant with a normalization in fkey constraint, but it is temporarily convenient to have it here also in the gnt.prg run 
	while there is a development focus on regularizing report2.
	
**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.exhrpt2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.exhrpt2=r means gnt.report2 not empty for this report. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (140, 1676, 500, N'This error indicates that repsemfunc.ca=M, i.e. that this report-semfunc is designated as a complementary prepositional mediator,
	but the GNT word coded with this report-semfunc is not a preposition, contrary the definition of a complementary prepositional mediator.
The solution is either to change the semfunc or to change repsemfunc.ca to include this new report-semfunc, if the OP really is a complementary OP.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 383, 501, N'DOSID= the direct object has the same source as the subject of its sib report+unit=ID+SCLAU/QCLAU
Normally a verb does not have 2 uncoordinated DO.
However, Indirect discourse control verbs regularly take an uncoordinated DO
	that is related to its ID in one of the following ways:
		subject DOSID
		appositive/epexegesis DOAID
		reflex DORID
		(coordination) DOKID
Note that the DOIDN is not a dosib if an ID. It IS the IDN (with the OC sib).

SELECT IIF(b.osrcptr=0,b.gntnum,b.osrcptr)=c.osrcptr as t,b.* from gnt b,gnt c WHERE b.hdptr=c.hdptr AND c.report=''ID '' AND b.report=''DO'' INTO CURSOR temp1
SELECT t,report,count(*) FROM temp1 GROUP BY t,report
This shows that any DO sibling of ID is generally DOAID or DOSID (occasionally DO1/DOP) but never DO.
It is DOSID if the DO sib is also the subject of ID.
It is DOAID if the DO sib is not the subject of ID.
see sqlnum=383,384', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 384, 502, N'sqlnum=384 and 385 are the same except that in 384 the do.osrcptr>0
whereas in the do.osrcptr=0 the gntnum must be used
The 2 sql''s could be combined, but the or subroutine is less efficient than 2 separate sql''s.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1096, 503, N'This sqlnum=1096 enforces the definition of report.DOSUN, i.e. that the syntax meets the conditions required by the report.
Sqlnum=1096 does not enforce codpolnum=84 (which cannot be enforced), but supports that codpolnum.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1659, 504, N'Subjects and objects with the same source.
This is the routine for populating codpolsqlnum for codpolnum=57', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1671, 505, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1869, 506, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1870, 507, N'This error indicates that a direct object has been coded report=DOSUN, but  the matrix verb is not active transitive, contrary to the report definition.

Note that although DOSUN and SUBJO are generally optionally interchangeable depending on their proximity, with DOSUN the default,
	if the matrix verb is passive or not transitive, DO report must be SUBJO instead of DOSUN.
SELECT l.verbtype,a.truepass,a.* FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.report=''SUBJO''
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1874, 508, N'This error  is that the grel=DO qualifies to be report=DOSID because it aligns with sibling subject of report=IDN (class=n) or report=ID (class=f).
Change the DO to DOSID do show the DO alignment with the infinitive.
Sqlnum=1879, which finds the report but not the condition, is the inverse of sqlnum=1874, which finds the condition but not the report.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1879, 509, N'21Nov18 This error indicates that an occurrence is coded with report=DOSID,
	direct object of a verb whose head verb also takes indirect discourse, either clausal or infinitival (report=ID/IDN),
	but the expected indirect discourse sibling is missing.
Sqlnum=1879, which finds the report but not the condition, is the inverse of sqlnum=1874, which finds the condition but not the report.
 ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1966, 510, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (142, 1967, 511, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (143, 1659, 512, N'This sqlnum=1659 ennforces the fact that any DO that is qualified to be DOSUN, actually becomes one.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (144, 1671, 513, N'As a general rule, DOSUB licensing verbs do not allow SUBJA grandchildren.
However there are specific exceptions. 
	The reason for the exceptions must be coded in exapproved.comment under sqlnum=1671 (see reqex', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 3, 514, N'This error indicates that distldep has been coded on a word that has no valid conjunct head.
It is not qualified to play the role of distal dependent.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 44, 515, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 53, 516, N'All the agre.dbf sql''s 57,58,59 work on SIBLING agreement, not head-dependent agreement (as in report.rcase=''='')

In general, the agreement checks could perhaps be replaced with the more direct type of sql below (method3):
SELECT hdptr FROM gnt WHERE hdptr>0 AND gend>'' '' AND kaigrp=0 AND (report$''SUBJ  ,PERIF,CIR  '' OR report=''PNJ'') AND NOT ''g''$excode GROUP BY hdptr HAVING count(distinct gend)>1

Here is an even wider generalization which also holds (method4):
SELECT hdptr FROM gnt WHERE hdptr>0 AND gend>'' '' AND kaigrp=0 AND case=''N'' AND (report=''SUBJ'' OR dfunc$''JB'') AND NOT report=''CIRPT'' AND NOT ''g''$excode AND hfunc=''V'' GROUP BY hdptr HAVING count(distinct gend)>1


sele c.gntnum from corresp c,agre a where c.subgntnum=a.gntnum AND a.gend>'' '' AND NOT ''g''$a.excode AND NOT c.gntnum in (sele gntnum FROM twosubj) group by c.gntnum having count(distinct gend)=1 and count(*)>1 into cursor method1
*453-465
It is now clear that the more complicated method one covers more cases than the streamlined method 4 because of the twosubj extension
however method 4 gets 14 that method1 does not (report=CALNJ,CIRE,PARTC,CIRCR)

SELECT hdptr,count(*) FROM gnt WHERE hdptr>0 AND gend>'' '' AND kaigrp=0 AND (report$''SUBJ  ,PERIF,CIR  '' OR report=''PNJ'') AND NOT ''g''$excode GROUP BY hdptr HAVING count(distinct gend)=1 INTO CURSOR method3
*2364

SELECT hdptr,count(*) FROM gnt WHERE hdptr>0 AND gend>'' '' AND kaigrp=0 AND case=''N'' AND (report=''SUBJ'' OR dfunc$''JB'') AND NOT report=''CIRPT'' AND NOT ''g''$excode AND hfunc=''V'' GROUP BY hdptr HAVING count(distinct gend)=1 INTO CURSOR method4
*2410


Effectively this only tests 290-275 verbs with multiple non-coordinated nominatives (fpair=SV).
SELECT hdptr,count(*) FROM gnt WHERE hdptr>0 AND gend>'' '' AND kaigrp=0 AND (report$''SUBJ  ,PERIF,CIR  '' OR report=''PNJ'') AND NOT ''g''$excode GROUP BY hdptr HAVING count(*)>1 and count(distinct gend)=1 INTO CURSOR method3
*275

SELECT hdptr,count(*) FROM gnt WHERE hdptr>0 AND gend>'' '' AND kaigrp=0 AND case=''N'' AND (report=''SUBJ'' OR dfunc$''JB'') AND NOT report=''CIRPT'' AND NOT ''g''$excode AND hfunc=''V'' GROUP BY hdptr HAVING count(*)>1 and count(distinct gend)=1 INTO CURSOR method4
*290

SELECT * from method3 WHERE NOT hdptr in (sele hdptr FROM method4)
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 634, 517, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 1667, 518, N'This error indicates that otherrels has otherreltyp=D (distal head with replaced report),
	but the word is not a shared dependent (gnt.distldep='' ''), so it has no distal head.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 1668, 519, N'This error indicates that otherrels has otherreltyp<>D (distal head with replaced report),
	but the word is shared dependent (gnt.distldep='' ''), so it should have otherreltyp=D', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 1758, 520, N'This error indicates that distlhd is posted on all conjuncts of a coordinate construction.
It is a violation of the meaning of distlhd, which is to specify a subset of the members to serve as distal heads of a distal dependent.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 1759, 521, N'This error indicates that indicates that distlhd has been posted on a non member of a coordinate construction, possibly a conjunction
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 1912, 522, N'10Feb19
This error indicates that some distldep=2/3 has been coded without a corresponding a.distlhd=b.distldep).', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (145, 1913, 523, N'*9Feb19
This error indicates that a single distlhd has been coded on a set of conjuncts,
	but distlhd is used to distribute the distldep to more than one conjunct;
	otherwise if the dependent only has one head it is proximal
		and there is no need to code distldep or distlhd.
		', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 15, 524, N'This UK sql is not obsolete but has been transferred to UK.DBF/UK/PRG

former sql (prior to normalization Dec 09)
sele gntnum,subgntnum,count(*),MIN(prox),MAX(prox) from corresp group by gntnum,subgntnum having count(*)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 41, 525, N'This error indicates that the proximal or distal subject of a finite verb does not match in number and does not have one of the four numbexcep codes coded.


sele b.acfpair,b.numbexcep,a.numbexcep as numbexceph,c.gntnum,c.subgntnum,c.prox,b.* from gnt a,gnt b, corresp c, report r where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and b.report=r.report AND r.grel=''SUBJ'' AND b.numb>'' '' AND a.numb>'' '' AND b.case>'' ''  and not b.numbexcep$''AENOT'' and a.numbexcep<>''2'' and a.numb<>b.numb into cursor temp1

*prevous sql before 12Jun when numbexcep system was developed

sele a.gntnum,a.word,b.word from gnt a,gnt b,corresp c where a.report=''SUBJ'' AND a.kaigrp=0 AND a.numb$''PS'' AND a.case>'' '' AND a.gend+a.numb+b.numb<>''NPS'' AND a.gntnum=c.subgntnum AND c.gntnum=b.gntnum  AND b.class=''f'' AND a.numb<>b.numb and not a.report=''SUBJE'' and a.numbexcep<>''O'' into cursor temp1

*subject-verb agreement (finite verbs only)
*exclude subj with no numb-gend-case
*exclude neut-plur subject with sgl verb
*exclude subjects in kai-grp

Note that the exception code ''a'' goes on the subject.

SELECT a.gntnum,a.word,b.word from gnt a,gnt b,corresp c;
	WHERE a.report=''SUBJ'' AND a.kaigrp=0 AND a.numb$''PS'' ;   			&&exclude kaigrp  && subj must have #
	AND a.case>'' '' AND a.gend+a.numb+b.numb<>''NPS'' ;					&&subject must have case. &&exclude neut plural subj with sgl verb
	AND a.gntnum=c.subgntnum AND c.gntnum=b.gntnum  AND b.mood=''F'';  && verb mood finite
	AND a.numb<>b.numb AND NOT ''n''$a.excode;							&& exclude coded exceptions

*before removing excode 18Nov09
sele a.gntnum,a.word,b.word from gnt a,gnt b,corresp c where a.report=''SUBJ'' AND a.kaigrp=0 AND a.numb$''PS'' AND a.case>'' '' AND a.gend+a.numb+b.numb<>''NPS'' AND a.gntnum=c.subgntnum AND c.gntnum=b.gntnum  AND b.class=''f'' AND a.numb<>b.numb AND NOT ''n''$a.excode into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 42, 526, N'If the verb is plural, the circumstantial participle or other nominative dependent of the verb must not be singular
But Subject and substantive predicate nominative may be singular
sele b.word,b.report,a.* from gnt a,gnt b,corresp c where b.case=''N'' AND a.class=''f '' AND NOT b.report$''SUBJ ,PNS  ,DD   ,OCALL,CIRPT,OCALN,BJNOM,'' AND b.numb=''S'' AND a.numb=''P'' and b.gntnum=c.subgntnum and a.gntnum=c.gntnum and not ''n''$b.excode into cursor temp1', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 43, 527, N'This error indicates that the singular finite verb does not agree with the plural nominative dependent and lacks a numbexcep code licencing the exception.

*predicate nominatives do not need to agree in number.


*for plural dep with sgl verb
SELECT a.fragment,b.fragment,a.numbexcep,b.numbexcep,b.word,b.report,b.dfunc,b.acfpair,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class=''f'' AND a.numb=''S'' AND b.case=''N'' AND b.numb=''P'' AND b.report<>''PNS'' AND b.report<>''PNJ ''AND b.report<>''VOC'' AND NOT b.report$''CIRD ,CALLN'' AND a.fragment<>''I'' AND b.fragment<>''D'' AND NOT b.numbexcep$''ONTA''

*for sinular dep with plural verb: older sql version before 11Jun17
SELECT a.fragment,b.fragment,b.word,b.report,b.dfunc,b.acfpair,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class=''f'' AND a.numb=''P'' AND b.case=''N'' AND b.numb=''S'' AND b.report<>''SUBJ'' AND b.report<>''PNS'' AND b.report<>''VOC'' AND a.fragment<>''I'' AND b.fragment<>''D'' AND NOT b.report$''BJNOM,BEACH''

generally, the nominative dependent of a singular verb must be singular, particularly a circumstantial participle.
But if it is neuter, it may be plural.
Also a nominative plural independent fragment as discourse object may depend on a singular verb
sele a.word,a.report,a.excode,b.* from gnt a,gnt b,corresp c where a.case=''N'' AND b.class=''f'' AND NOT a.report$''SUBJ ,PNS  '' AND a.numb=''P'' AND b.numb=''S'' and a.gntnum=c.subgntnum and b.gntnum=c.gntnum AND NOT ''n''$a.excode AND a.gend+a.numb+b.numb<>''NPS'' AND NOT a.phras2=''FRAG '' into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 44, 528, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 54, 529, N'actually twosubj is counting twogend
Feb 09 I extended this sql with gend>'' '' to increase the number of instances validated.
Note that agre.dbf is for SIBLINGS', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 55, 530, N'*subj, cir, perif, pnj all need the same gender unless the subj has mixed gender.
*this validation is not covered by report.rcase because rcase only constrains concordant words in direct immediate hierarchical relation, whereas these are SIBLINGS.
c.subgntnum=a.gntnum AND a.gend>'' '' AND NOT ''g''$a.excode AND NOT c.gntnum in (sele gntnum FROM twosubj)                                     
12Nov09 this sql was restructured in the exception recalibration project to cause the sql to return the exception row.
****old sql operated more efficiently on a groupby, but did not return the exception row.
sele c.gntnum from corresp c,agre a where c.subgntnum=a.gntnum AND a.gend>'' '' AND NOT ''g''$a.excode AND NOT c.gntnum in (sele gntnum FROM twosubj) group by c.gntnum having count(distinct gend)>1 into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 56, 531, N'Link verbs may not have D.O.

*old sql prior to 27Aug12 when linkv was removed in favor of lexical lexemev.verbtype=e
sele b.* from gnt a,gnt b,corresp c where a.report=''DO'' AND b.linkv$''e'' AND a.gntnum=c.subgntnum AND c.gntnum=b.gntnum into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 59, 532, N'This error indicates that the number of the subject and predicate nominative (like PNJ or PERIF or CIR) do not match
	and the proper numbexcep codes are absent.

*prevous sql before 12Jun17 when the numbexcep system was introduced to track the hits for the users and the misses and type the misses with agreetyp
sele * from agre a,agre b where a.report=''SUBJ '' AND b.report$''PNJ  ,PNJP ,PERIF'' AND a.hdptr=b.hdptr AND a.kaigrp=0 AND a.numb>'' '' AND b.numb>'' '' AND a.numb<>b.numb into cursor temp1

sele b.numb,p.numb,b.kaigrp,p.acfpair,p.numbexcep,b.numbexcep,c.subgntnum as sgntnum,p.gntnum,c.prox  from gnt a,gnt b, corresp c, report r, gnt p where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and p.report=r.report AND b.grel=''SUBJ'' AND b.numb>'' '' and r.rcase=''N'' AND a.numb>'' '' AND b.case>'' ''  and a.gntnum=p.hdptr and p.grel$''CIR  ,PCJN ,PCJE '' AND NOT p.report$''CIRD ,CIREP,CIRPT'' and not p.numbexcep$''PO'' and not b.numbexcep$''ET'' and b.numb<>p.numb into dbf tempdbf1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 61, 533, N'This error indicates that the actual OP of a preposition lacks the case required in gnt.casegov.
Casegov is not actually a licensing constraint. It is just a backwards posting of the observed OP case into the "governing" preposition.
For the cases that prepositions govern (and other lexemes that take OP) see lemgov_opcase.dbf


GRAMCORD has helpfully coded the case that the preposition expects in the gmorphtag of the preposition.
This must match the case of the OP, if the OP has a case.
There are a couple exceptions in Rev where the OP is nominative.

SELECT a.bkchapvers,a.word,a.gramclas,b.word,b.gramclas,b.report FROM tempdbf3 a,tempdbf3 b,corresp c ;
	WHERE b.gntnum=c.subgntnum AND a.gntnum=c.gntnum AND a.gramclas=''P'' AND b.report=''OP '';
	AND a.gmorphtag<>b.case AND NOT EMPTY(b.case) and not ''c''$b.excode
	

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 68, 534, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 91, 535, N'values for RCASE
N nom
G gen
D dat
A accus
= case must match superior case
* case,gender,number must match superior case, gender, number

**former sqlnum=91 replaced 22Sep15 to account for case exceptions, which are detected elsewhere.
sele r.rcase,a.gend,b.* from gnt a,gnt b,corresp c,report r where a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.report=r.report AND r.rcase$''*='' AND b.case>'' '' AND a.case>'' '' AND a.case<>b.case into cursor temp1


**the former sql was replaced 19Oct09 when rpt3/rpt4 were eliminated
sele a.bkchapvers,a.word,a.gntnum,a.case,b.word,b.report,b.gntnum,b.case from rpt3 a,rpt4 b where b.hdptr2>0 AND a.gntnum=b.hdptr2 AND b.rcase$''*='' AND b.case>'' '' AND a.case>'' '' AND a.case<>b.case AND NOT ''c''$b.excode into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 92, 536, N'This error indicates that the number of the attributive and its head do not agree even though both are declensional.

sqlnum=1786 overlaps with sqlnum=92 
	sqlnum=1786 includes conjuncts but not distal heads. It incorporates some new numbexcep.
	sqlnum=92 includes distal heads but not conjuncts. Besides the attributives, sqlnum=92 checks two other agreement reports.
	
RCASE=''*'' means case,gender,number must match superior case, gender, number

*older more restricted
sele a.bkchapvers,a.word,a.gntnum,a.numb,a.gend,b.word,b.report,b.gntnum,b.numb from gnt a,gnt b, corresp c, report r where a.gntnum=c.gntnum and b.gntnum=c.subgntnum and b.report=r.report and not (b.numb=''P'' and a.numb=''S'' and a.kaigrp>0 and not EMPTY(b.distldep)) AND r.rcase$''*'' AND b.numb>'' '' AND a.numb>'' '' AND a.numb<>b.numb AND b.case>'' '' and b.report<>''AC '' and not b.numbexcep$''BXO'' into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 93, 537, N'This error indicates that the attributive gender does not agree with the head gender and is not one of the coded exceptions

*former sql prior to 11Jun17 when gendexcep was developed
sele a.bkchapvers,a.word,a.gntnum,a.numb,a.gend,b.word,b.report,b.gntnum,b.numb from gnt a,gnt b,corresp c,report r where a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.report=r.report AND r.rcase=''*'' AND a.gend>'' '' AND b.gend>'' '' AND a.gend<>b.gend into cursor temp1

RCASE=''*'' means case,gender,number must match superior case, gender, number

**the former sql was replaced 19Oct09 when rpt3/rpt4 were elminated
sele a.bkchapvers,a.word,a.gntnum,a.numb,a.gend,b.word,b.report,b.gntnum,b.numb,b.gend from rpt3 a,rpt4 b where b.hdptr2>0 AND a.gntnum=b.hdptr2 AND b.rcase$''*'' AND b.gend>'' '' AND a.gend>'' '' AND a.gend<>b.gend AND NOT ''g''$b.excode into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 100, 538, N'The definition of anarthrous for a report is that no word with that report has a proximal or distal article.
equivalent constraint;
SELECT a.* FROM gnt a,report r WHERE a.report=r.report AND r.artic=''N'' AND NOT a.art$'' 3''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 102, 539, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 103, 540, N'This is a non rpt version of the same constraint.
sele * from gnt a, gnt b, corresp c, report r where a.gntnum=c.gntnum and b.gntnum=c.subgntnum AND b.report=r.report and r.ord=''2'' AND a.rn<b.rn and not ''o''$b.excode into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 105, 541, N'converse of sqlnum=307
Note that art=3 is considered anarthrous

*Dec08 this sqlnum was changed
sele * from rpt4 where sartic=''Y'' AND NOT hdptr2 in (sele a.gntnum FROM rpt3 a,rpt4 b WHERE a.gntnum=b.hdptr2 AND b.class=''A'') into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 106, 542, N'
*old sql prior to 16Sep12
sele a.word,a.gntnum,a.report,a.dfunc,b.hfunc,b.dfunc,b.subadv from gnt a, gnt b, corresp c, report r where a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND a.report=r.report AND r.artic=''N'' AND b.class=''A'' AND b.dfunc=''J'' AND NOT a.dfunc+b.subadv=''BB'' into cursor temp1

SELECT a.word,a.gntnum,a.report,a.dfunc,b.hfunc,b.dfunc,b.subadv from gnt a, gnt b, corresp c, report r ;
	WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND a.report=r.report AND r.artic=''N'' AND b.dfunc=''A'' AND NOT a.dfunc+b.subadv=''BB''
*****old constraint:
sele * from rpt4 where sartic=''N'' AND hdptr2 in (sele a.gntnum FROM rpt3 a,rpt4 b WHERE a.gntnum=b.hdptr2 AND b.class=''A'' and b.report<>''ART2S'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 112, 543, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 134, 544, N'This report must have subordinates

*prior to 15Dec09
sele a.* from gnt a,report r where a.report=r.report and r.inf=''Y '' AND NOT a.gntnum in (sele c.gntnum FROM gnt b,corresp c where b.gntnum=c.subgntnum and b.kaityp<>''k'') into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 136, 545, N'this constraint is a duplicate of "hdptr_stays_in_extended_period2" sqlnum=113 (redundant systems)
probably 136 should replace 113 (but no, that is run first to determine periodcmpl=1).

Aug 08 the scope of this constraint was tightened from period to senp, which is sometimes only part of period.
senp is the official sentence.
senp is autopopulated by discptr.prg (based on senq).
discptr.prg depend on first running syntxsql2.prg which follows syntxsql1.prg
to some extent, this is circular since sqlnum=283 from syntxsql1.prg may need senp.prg to run first.
So the errorfree state may require two runs to work.

WARNING on CORRECTING this error:
To have the senp recalculated, the syntxsql1 AND syntxsql2 must be run first, THEN DISCPTR.prg, which depends on syntxsql2.  
THEN run syntxsql1.prg AGAIN to remove the error.
THEN run discrptr AGAIN to remove the error from that program caused by the senp prg.


normally hdptr stays within the bounds of bk-period of its gntnum 
	(i.e. every superior-subordinate are in the same bk-period.)

exceptions are coded with ''x''$excode.
the x = crossover is on the inferior gntnum where the superior has a different bk-period.
sept 2007 there are 30 of them


the parallel system (which may be abandoned) is to use gnt.period2.
period2 normally = period, but sometimes 2 periods are combined in one extended period2.

An advantage of the period2 system is that sometimes the stray hdptrs chain 4 periods together.
the period2 makes them  all one.
However, it is only a rough system anyway.

The allowable cases where hdptr corsses NU period:
1. the new period is in a gramatically subordinate clause (e.g. OTI or Relative) or circumstantial paprticiples,GENABS.
2. the new period is part of a (discourse) SUBJECT coordinate construction (RM11:27 )
	(the DD/ID is an object category. This type of crossover occurs constantly, and there is no excuse for occasional exceptions)
3. the vocuative if its hdptr is the same as one of the straying circumstantial participles
These x$excode crossover hdptrs are necessary when:
	the highest ranking word in the NU period is dependent
	and the dependent REPORT/PHRAS is one of the 3 above.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 150, 546, N'every phras=SCLAU needs report=SCONJ
and no other phras may have report=SCONJ', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 171, 547, N'Infin with infinitive conjunction (PRIN/WSTE. report=NCONJ) must be marked with report=NBVW .
This is a very dubious constraint because it is not analytic.
WSTE/PRIN may be independent of the function.
I have already encountered one such case, MT10: 1, where the infinitival claustyp is epexegetical to a verbal noun, and not a complement at all. I put a patch on the ragged sql. (Aug 08)
But even the exceptions, NBJ  /EPEXS, leave the orignina concept intact involving an infinitive reporting to a finite head verb always being coded NBVW  if it takes the subordinator.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 175, 548, N'Every relative or interrogative clause needs a relative or interrogative pronoun.

former sql prior to 18Aug12 when RP was removed from phras2
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

*prior to 14Sep11 when senp was removed.
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1


*prior to 12Aug10 when bk was removed and period was absolutized.
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

sele * from gnt where phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+senp in (sele gntnum*100000+senp FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

original before period was changed to senp
sele * from gnt where phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE claustyp=''QCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.claustyp=''QCLAU'') into cursor temp1

original before RCONJ was removed:
phras2=''RP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras=''RCLAU'') or phras2=''QP'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras=''QCLAU'') or report=''RCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.phras=''RCLAU'') or report=''QCONJ'' AND not gntnum in (sele c.subgntnum FROM gnt a,corresp c WHERE a.gntnum=c.gntnum AND a.phras=''QCLAU'')
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 176, 549, N'phras=RCLAU is defined thru rptr to phras2=RPx or thru hdptr to report=RCONJ

former sql prior to 18Aug12 when RP was removed from phras2
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE phras2=''RP'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor temp1
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE rptr=0 and class=''o'' and lemma=''O'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+period in (sele gntnum*100000+period FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor temp1

*prior to 12Aug10 when bk was removed and period was absolutized
sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''RP'') and phras2<>''RCOOR'' or claustyp=''QCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'') into cursor temp1

sele * from gnt where claustyp=''RCLAU'' AND NOT rptr*100000+bk+period*100 in ;
	(sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''RP'')
	and not phras2=''RCOOR'' 
	
	or claustyp=''QCLAU'' AND NOT rptr*100000+bk+period*100 in ;
	(sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''QP'') ;
	and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'');
	
	into cursor temp1

**************
*original before removing RCONJ
phras=''RCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''RP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''RCONJ'') or phras=''QCLAU'' AND NOT rptr*100000+bk+period*100 in (sele gntnum*100000+bk+period*100 FROM gnt WHERE phras2=''QP'') and not gntnum in (sele c.gntnum from gnt a,corresp c where a.gntnum=c.subgntnum and a.report=''QCONJ'')', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 183, 550, N'Ordinarily the gntnum of SUBJG is put in its antpt. (its antpt may not be empty).
However, the antpt of SUBJG may contain a reference to Christ (2) etc or, if it is a pronoun or participle, to another substantive gntnum.
The antpt of the GNABS will contain the antpt of one of its SUBJG (if SUBJG is compound, a coordinate, a conjunct)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 189, 551, N'sele a.* from gnt a,gnt b,corresp c where b.report=''OC''; 
	AND b.gntnum=c.subgntnum AND c.gntnum=a.gntnum; 
	and NOT a.gntnum in (sele c.gntnum FROM corresp c,gnt a WHERE a.gntnum=c.subgntnum AND a.report=''DO'')', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 190, 552, N'This error indicates that a finite link verb has been mistakenly coded with a predicate accusative dependent (report=PA),
	because the predicate accusative of the finite verb should have report=OC but the PA must have a verbid head.
Generallly, the accusative OC can be converted at will to a PA/PC by simplly inserting an optional WN/EINAI into the clause.

1Mar12 this sql should say that the head of the PA must be both infinitive and equitive (predicate complements of link participles go under PCxx):
sele a.* from gnt a,gnt b,corresp c where b.report=''PA'' AND NOT b.report=''PAR'' AND b.gntnum=c.subgntnum AND c.gntnum=a.gntnum and a.class+a.vt<>''ne'' into cursor temp1



Primarily report=PA(predicate accusative) is used for object complement (OC) of a non-link verb.
However, PA can also serve as the accusative participial or infinitival equivalent of the PN for link verbs (but not for finite verbs).
These two cases,  (non-link object complement and accusative link analog of PN) at first seem quite different).
However they are virtually equivalent semantically.
Generally, the OC (object complement) construction may have the EINAI/WN added without alteration of meaning.
The EINAI/WN may just be elliptical/implied in the OC construction.

*old sql prior to 27Aug12 when linkv was removed in favor of lexical lexemev.verbtype=e
sele a.* from gnt a,gnt b,corresp c where b.report=''PA'' AND NOT b.report=''PAR'' AND b.gntnum=c.subgntnum AND c.gntnum=a.gntnum AND a.linkv$''e'' and not a.class$''np'' into cursor temp1

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 214, 553, N'
*the former sql using rpt4 was replaced:
sele * from gnt where hdptr>0 AND class$''fnp'' AND mood<>''S'' AND NOT ''M''$excode AND gntnum in (sele hdptr2 FROM rpt4 WHERE lemma=''INA '' OR lemma=''OPWS'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 236, 554, N'

inverse of 150
sele * from rpt3 where claustyp=''DCLAU'' AND NOT gntnum in (sele hdptr2 FROM rpt4 WHERE report=''SCONJ'') OR claustyp<>''DCLAU ''AND gntnum in (sele hdptr2 FROM rpt4 WHERE report=''SCONJ'')
 into cursor temp1
 
sele a.gntnum,a.word,a.report,a.class,b.gntnum,b.word,b.report,b.class from gnt a, gnt b, corresp c where a.claustyp<>''DCLAU ''AND a.gntnum=c.gntnum and b.gntnum=c.subgntnum and b.report=''SCONJ'' into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 267, 555, N'verbs with subjects should have srcptr that match one of their subjects.

INCOMPLETE
note that at this stage (May 08) it is only coded for some kinds of subjects, and ONLY ones with srcptr>0.
It must be extended to all verbs with any subject.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 299, 556, N'Report=BC refers to elliptical expressions containing negatives that amount to:
 moreover, only, otherwise, 
 that must modify a main clause (not necessarily independent)
 
 In technical terms, if the word has report=BC then the hdptr of the hdptr is zero.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 307, 557, N'reports with report.sartic=N may not have articular heads.
This is the negative counterpart to sqlnum=105.
(Note that superior.art=3 is not considered subord.sartic=Y)

*Dec08 rpt4 removed. former sql:
(It was obsserved that sartic only occurs where report.phrasrep=r)
sele * from rpt4 where sartic=''N'' AND hdptr2 in (sele a.gntnum FROM rpt3 a,rpt4 b WHERE a.gntnum=b.hdptr2 AND b.dfunc=''A'') into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 357, 558, N'The octhanptr (secrpt=3) of the OCJPG points to the GO as usual.
However the "GO" may be DO if it is a relative pronoun attracted into genitive.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 366, 559, N'gender concord of predicate nominative adjectives and circumstantial/periphrastic participles with their (often coordinated mixed gender) sibling hedwords (subjects)
This sqlnum=366 complements sqlnum=55 (mixed_gender) where the subjects all have the same gender.

I only found one 3-gender subject with predicate nominatives or circumstantial participles.
Old rule: If the mixed-gender subject has F-N, the gender of the the predicate participle is N. Otherwise, it is M
New rule: if any nominative subject conjunct is masculine, all circumstantial/periphrastic participles and predicate adjectives must be masculine.

**********9May09 I reviewed the dominance rules: M over NF is solid. N over F is not. So I changed the sql to validate only masculine.
***14Aug09 I found an exception LK23:29 where the masculine breast has a natural feminine gender in this context

SELECT b.bkchapvers,a.word,b.word,a.report,b.report,b.gntnum,a.gend,b.gend,a.excode,b.excode,b.distldep,a.kaigrp FROM gnt a,gnt b,corresp c,corresp d ;
	WHERE a.gntnum=c.subgntnum AND b.gntnum=d.subgntnum AND c.gntnum=d.gntnum;
	AND a.report=''SUBJ'' and a.case=''N'' AND b.case=''N'' and b.gend>'' '' and b.report<>''SUBJ'';
	AND a.gend=''M'' and b.gend$''FN'' AND (b.class=''p'' or b.dfunc=''J'') INTO CURSOR mixtgendprednom

**********here is the damning evidence against the N-over-F "rule"
*pred nom of secondary head subjects kaigrp with neut+fem:
SELECT * from gnt WHERE case=''N'' AND report<>''SUBJ'' AND gend$''NF'' AND hdptr in ;
	(SELECT d.gntnum FROM gnt c,corresp d WHERE d.subgntnum=c.gntnum ;
	AND c.report=''SUBJ'' AND c.case=''N'' AND c.case>'' '' ;
	GROUP BY d.gntnum HAVING count(distinct c.gend)=2 AND MIN(c.gend)=''F'' AND MAX(c.gend)=''N'') INTO CURSOR nf
there are only two cases, and one is N and one is F.  They are not predicted by the fixed-order gender dominance rule.
They are however, predicted by the NEAREST-GENDER rule.
(The nearest gender rule does not extend to masculine in with the predicate nominatives, but does with attributives. see below.)

**********9May09 old sql:
sele a.* from agre a,twosubj b where a.hdptr=b.gntnum AND a.report<>''SUBJ'' AND (b.min_gend+b.max_gend=''FN'' AND a.gend<>''N'' OR b.min_gend+b.max_gend<>''FN'' AND a.gend<>''M'') into cursor temp1



***********9May09 independent backup study of the practice of gender concord with mixed gender heads a different setting: 
	shared distal/proximal attributives (with coordinated declensional heads).
	conclusion: the N over F rule does not hold up here either (the M over F rule does not even hold up. The NEAREST GENDER rule is a better predictor).
In the 20% of the completed NT, there are only 3 instances outside Rev
MK 3:28 N->FN	follows the nearest rule and the N-over-F rule.
2C7:11 F->FFFMFMF (nearest rule F over M:follows a rule that for a premodifier, several fem start nouns override a later masc!
PP2:1 EI TIS SPLAGCNA KAI OIKTIRMOI (follows the rule M over N, not nearest, although the number accord is wonderfully complex)
RV 5: 9 (nearest rule F over M)
RV 6:14 (nearest rule and N over F)
RV 13:7 (nearest rule F over F,M,F,N)
RV 18:7 (nearest rule and M over N)
There are only 7 instances. All but 2C7:11 follow the NEAREST RULE (all 7 are premodifiers).
And that one has a previous TIS, so the TIS pattern carries over.
So frankly, the validity of the entire mixed gender dominance rules that you read in grammar books is doubious for the NT: M over F/N and N over F.

SELECT b.bkchapvers,a.word,b.word,b.report,b.gntnum,a.gend,b.gend,b.excode,b.distldep FROM gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.report=''J'' AND a.gend>'' '' AND b.gend>'' '' AND a.kaigrp>0 AND a.gend<>b.gend INTO CURSOR mixtgendattrib
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 412, 560, N'

*24Apr10 new sql expanded to distal sib
SELECT dncat,periodcmpl,gntnum from gnt WHERE report=''OC'' AND NOT hdptr in (sele gntnum from gnt WHERE ''FRAG''$phras2) and NOT hdptr*1000000+octhanptr in (sele gntnum*1000000+subgntnum from corresp) and NOT hdptr*1000000+octhanptr in (sele hdptr*1000000+gntnum FROM gnt)
consider expanding OC sib to distal sib.
***********old sql
sele b.* from gnt a, gnt b where a.gntnum=b.octhanptr AND b.report=''OC'' and a.hdptr<>b.hdptr and not ''FRAG''$a.phras2 into cursor temp1

*positives
SELECT dncat,periodcmpl,gntnum from gnt WHERE report=''OC'' AND NOT hdptr in (sele gntnum from gnt WHERE ''FRAG''$phras2) and ( hdptr*1000000+octhanptr in (sele gntnum*1000000+subgntnum from corresp) or hdptr*1000000+octhanptr in (sele hdptr*1000000+gntnum FROM gnt))
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 422, 561, N'When a coordinate construction has a shared attributive, the attributive may not fall in the middle of the kaigrp.
Usually it precedes the first conjunct, but it may also follow the last one.
The only exception is the rare JPPOS, which may be placed in the predicate position after the first conjunct.

*9oct11 here is a more streamlined equivalent of the same sql:
SELECT b.gntnum,a.kaigrp FROM gnt a,gnt b,corresp c WHERE a.kaigrp>0 AND a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND b.fpair=''Js'' AND b.report<>''JPPOS'' GROUP BY b.gntnum,a.kaigrp HAVING MIN(b.gntnum2)>MIN(a.gntnum2) AND MAX(b.gntnum2)<MAX(a.gntnum2)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 793, 562, N'*this error is that this verb has a dependent with a lower fall-through order than the fall-through order of the predtyp assigned to this verb by chiefpd.prg.
In other words this error indicates that a different component is really the chief predicate dependent, and gnt.predtyp is now incorrect.

The solution is probably to rerun the unscheduled chiefpd.prg to correct the error since both gnt.predtyp and chiefpt are autopopulated.

*old sql prior to 11Feb13 when the class fall-thru order was introduced in chiefpd for fthruord>26, which may occasionally violate the report.predtyp fthruord slightly.
sele a.* from gnt a,gnt b,corresp c,report r,pred p,pred q where a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.report=r.report AND a.lxclass=''V'' AND a.periodcmpl=1 AND p.predtyp=a.predtyp AND r.predtyp=q.predtyp AND q.fthruord<p.fthruord into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 965, 563, N'
What is a shared dependent?
Shared inferiors are dependents of one conjunct that are additionally elliptical (tacit) dependents of another conjunct (called its distal head in the distal hierarchy). The shared dependents of the distal hierarchy, implemented through gnt.distldep and corresp.dbf, is a secondary hierarchy, besides the main proximal hierarchy (implemented by gnt.hdptr), that allows a word to have more than one immediate head, violating the notion of hierarchy. But it still preserves hierarchy strictly in the proximal system. The most typical shared dependent is the leading article that (ellliptically) modifies the later substanntive conjuncts, e.g. MK 16:14 TJN APISTIAN AUTWN KAI SKLJROKARDIAN.


What is a cross-i.s. shared dependents.
Normally the conjuncts with the shared dependents are not independent  but all belong to the same independent structure (i.s.). However, subjects, adjuncts and objects are also sometimes be shared between two different coordinated main clauses (i.s.), for example in a compound predicate. The conjunction OTI may also be shared this way.

This error indicates that some other dependent, like a modifier, or a predicate complement is being shared between two independent finite verbs (very rare). However this sql constraind does allow for one exception to that restriction, namely that these other sentence parts may also be shared if the two finite verbs have the same subject, as given in osrcptr.
This is a very broad loophole, seldom needed at that. If this error occurs, it indicates that the violation is flagrant indeed, violating even this lax restriction.

Kinds of acdfunc
yes: BOS
no: IMRVC(except OTI)
It should be noted that this constraint is syntactically informative but trivial from a constraint perspective. It is virtually impossible for a modifier to cross i.s. because the substantive head of the modifier is virtually never head of an i.s., unless it is a fragment. And normally there is no occasion for the link verb predicate complement to be shared, because a link verb can coordinate as many predicate complements as it wants. And conjunctions are not even in the proximal hierarchy except technically. Conceptually they join two "heads", but actually in the system they only point to the second conjunct, or the subordinate member. Independent words cannot be shared and vocatives do not need to be shared (although they could).






', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1121, 564, N'This error means the QCLAU or mflcautyp=qxr lack a subordinate with interrog=I.
Look for gnt.interrog or ";" in:
	hierpair (1 or many ranks down)
	next word punctuation
	distil corresp (one ranks down)
	MJ GENOITO
	IFRAG (no trace)
sqlnum=1121 is the converse of sqlnum=483
interrogative constraints are sqlnum=483,801,1121,1351. 483 and 1121 are converse and 1351 is lexical licensing for interrogative words.


sele is,lemma,gntnum,bkchapvers,report,phras2,claustyp,mclauftyp from gnt where periodcmpl=1 and word<>''GENOITO'' and phras2<>''IFRAG'' and (mclauftyp$''qxr'' or claustyp=''Q'') and not gntnum in (sele h.gntnum FROM gnt b,hierpair h WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') and not senp in (sele senp from gnt where word='';'')  and not gntnum in (sele c.gntnum from gnt d,corresp c where d.gntnum=c.subgntnum and d.interrog=''I'')




14Mar13 this old sql was retired
sele * from gnt where mclauftyp$''qrx'' AND periodcmpl=1  AND NOT ''FRAG''$phras2 AND word<>''GENOITO '' and word<>''AGE '' and interrog<>''Q'' AND NOT gntnum in (sele h.gntnum FROM gnt b,hierpair h WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') AND NOT gntnum in (sele h.gntnum FROM gnt b,corresp h WHERE b.gntnum=h.subgntnum AND b.interrog$''Ii'') AND NOT is in (sele is FROM gnt WHERE word='';'' AND interrog=''q'') into cursor temp1

This constraint is a work in progress 3Apr12', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1421, 565, N'
*3Aug15 former SQL using hierpair, now replaced more precisely by mcptr
sele * from gnt where claustyp=''Q'' AND NOT gntnum in (sele h.gntnum FROM hierpair h,gnt b WHERE b.gntnum=h.subgntnum AND b.interrog=''I'') AND NOT gntnum in (sele c.gntnum FROM corresp c,gnt d WHERE d.gntnum=c.subgntnum AND d.interrog=''I'') into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1425, 566, N'This error indicates that the predicate complement has pnsjust=R but it has no pronominal subject, which violates the definition of pnsjust=R.
To fix it, either code a pronominal subject, e.g. with distldep, or code the correct pnsjust, or change report to a different report that is not a complement or does not require pnsjust (see report.reqpnsjust).
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1433, 567, N'This error indicates that gnt.pnsjust occurs in pnsjust.dbf with pnsjust.artsubj=Y, meaning that it belongs to a PNS construction containing an articular subject, but the row/word has no corresponding articular subject.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1434, 568, N'


*former sql prior to 16Jan14
sele a.* from gnt a,pnsjust p where a.gntnum<>43722 and NOT a.pnsjust$''Ss'' and a.pnsjust=p.pnsjust AND  p.artsubj=''N'' AND NOT a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.art$''3 '') AND NOT a.hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND art$''3 '') into cursor temp1


SELECT pnsjust,count(*),''A'' as art from gnt WHERE pnsjust>'' '' AND hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND art$''2A'') GROUP BY pnsjust;
	UNION SELECT pnsjust,count(*),'' '' as art from gnt WHERE pnsjust>'' '' AND NOT hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND art$''2A'') GROUP BY pnsjust


sele a.* from gnt a INNER JOIN pnsjust p ON a.pnsjust=p.pnsjust AND  p.artsubj=''N''  LEFT OUTER JOIN gnt b ON a.hdptr=b.hdptr and b.report=''SUBJ'' and b.art$''2A'' WHERE NOT isnul(b.gntnum)

AND (a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.art$''2A'') OR a.hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND art$''2A'')) into cursor temp1

sele a.* from gnt a,pnsjust p where a.pnsjust=p.pnsjust AND  p.artsubj=''Y'' AND NOT a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.art$''2A'') AND NOT a.hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND art$''2A'') into cursor temp1

sele a.* from gnt a,pnsjust p where a.pnsjust=p.pnsjust AND  p.artsubj=''N'' AND NOT a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.art$''3 '') AND NOT a.hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND art$''3A'') into cursor temp1', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1440, 569, N'sele a.* from gnt a,pnsjust p where a.pnsjust=p.pnsjust AND  p.artsubj=''Y'' AND NOT a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.class=''o'') AND NOT a.hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND class=''o'')', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1441, 570, N'sele a.pnsjust,a.* from gnt a inner join pnsjust p on a.pnsjust=p.pnsjust AND  p.subjpron=''N'' LEFT OUTER JOIN AND (a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.class=''o'') OR a.hdptr in (sele hdptr FROM gnt WHERE report=''SUBJ'' AND class=''o'')) into cursor temp1

sele a.pnsjust,a.* from gnt a,pnsjust p where a.pnsjust=p.pnsjust AND  p.subjpron=''N'' AND a.hdptr in (sele c.gntnum FROM gnt b,corresp c WHERE c.subgntnum=b.gntnum AND b.report=''SUBJ'' AND b.class=''o'') ', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1478, 571, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1604, 572, N'3Jul15
This error indicates that a RCLAU or SCLAU containes an interrogative word contrary to the definition.
Only QCLAU or MCLAU with mclauftyp=m contain interrogative markers.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1606, 573, N'this error indicates that the subordinator clause verb (claustyp=S) does not have the mood (S/I) required by the subordinator (report=SCONJ) as licensed in subordmood.dbf, and is not a subjunctive exception licensed by EAN/AN and is not even in the list of appoved exceptions in subordmoodexcep.dbf.
Note that the subordexcep is a kind of extension of exapproved (but in place of it for sqlnum=1606) with additional info on the specific exceptions.
Note that a dozen of the 34 subordinators have one or more exceptions.
The moods of all subordinator clause verbs fall under one of the 34 licensed subordinator moods, or under one of the 13 exceptions
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1675, 574, N'This error indicates that the report.ord=e, indicating that the subordinate must precede the superior unless the subordinate is a postpositive,
	but that this row fails the test for this report.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1742, 575, N'This error indicates that the elliptical EIMI with eljust=IDOU lacks a dependent IDOU, which is the meaning of the justification IDOU.

*this is the positive of the error (the population of hits)
sele * from gnt a where a.eljust=''IDOU '' AND a.gntnum in (sele c.gntnum FROM corresp c,gnt b WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.word=''IDOU '' AND a.senp=b.senp) into cursor temp1

*this is the population of possibles from which the error is sought
sele * from gnt where eljust=''IDOU ''
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1761, 576, N'This error indicates that some lexeme has been made a syndeton member (conjunct) of a coordinate construction (i.e. it has a proximal or distal coordinating conjunction) but the coordinating conjunction lexeme is not licensed by lexeme.conjtyp to serve that function.
Either the conjunct  with asynd=S is not a conjunct or does not have a coordinating conjunction (grel=K or BOTH) or the coordinating conjunction it has is not properly licensed.
 ', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1877, 577, N'19Nov18 This error indicates that a verb in lexemev has verbtype1=t (general transitive)
	but lacks any GNT instance of the verb taking a transitive object (acfpair=OV and grel<>IO).
In general transitive means taking a direct (accusative) or dative or genitive object, not counting indirect objects.


SELECT l.* FROM lexemev l ,verbtype v where l.verbtype=v.verbtype AND v.verbtype1=''t'' AND l.cnt>0;		[transitive verbs occurring in GNT]
	AND l.verbtype<>''T'' AND NOT exist ;																		[actual transitive, not just presumed]
	(SELECT b.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND b.acfpair=''OV'' AND b.report<>''IO'');
																												[verb has object occurrence other than IO]
	AND NOT exist ;
	(SELECT b.gntnum FROM gnt a,gnt b,report r,corresp c WHERE a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND a.lemma=l.lemma AND c.report=r.report AND r.acfpair=''OV'' AND b.report<>''IO'')
																		[or verb has distal OV other than IO]
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1894, 578, N'12Dec18 This error indicates that a verb is marked dative transitive (verbtype=d/D) taking a dative object (DATOB),
	but lacks any actual coded instance of taking DATOB.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (146, 1914, 579, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (147, 1666, 580, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (147, 1667, 581, N'This error indicates that otherrels has otherreltyp=D (distal head with replaced report),
	but the word is not a shared dependent (gnt.distldep='' ''), so it has no distal head.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (147, 1668, 582, N'This error indicates that otherrels has otherreltyp<>D (distal head with replaced report),
	but the word is shared dependent (gnt.distldep='' ''), so it should have otherreltyp=D', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (147, 1677, 583, N'This error indicates that otherrel.gntnum-subgntnum correspond to an existing proximal hdptr-gntnum relation already explicit in GNT.
The only purpose of such a otherels row would be to supply an alternate REPORT label for an existing parent-child pair.
Although not conceptually wrong, this purpose is a violation of FGENT coding policy because it misuses the otherels.dbf mechanism for a trivial purpose other than the three main purposes for which otherels.dbf was designed.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (147, 1678, 584, N'This error indicates that a distal otherrels row (othereltyp=D) has the same distal report as the proximal report, contrary to the only purpose of adding distal rows to otherels.dbf.
Fix: Either change otherels.report the correct different distal report (wich will then feed into corresp to be validated by syntxsql.dbf) or remove the row if it actually refers to a distal relation (in the coordinate construction).

The whole purpose of the othereltyp=D row is not to add a new row to corresp or somehow duplicate the existing corresp system of adding distal rows. The purpose of otherreltyp=D is to change the distal report to a DIFFERENT report from the proximal report, probably because the distal coordinate is not licensed in the syntxsql validations to take the dependent with the proximal report. Not every SQL in syntxsql takes advantage of the distal pairs in corresp, but many do, particularly if the distal coordinate is in some construction that is defined by the distal report.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (147, 1915, 585, N'9Feb19
This weeding error in otherels.dbf with othereltyp=D (distal) indicates that the intended distal relation between a dependent (o.subgntnum=b.gntnum) of a conjunct and a sibling (o.gntnum=k.gntnum and k.kaigrp=a.kaigrp and a.gntnum=b.hdptr) of the conjunct either does not exist on gnt or has not been coded properly as a distal relation (b.disdlrel=1 or b.distlrel+k.distlhd=22,33)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (150, 1471, 586, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (150, 1475, 587, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (150, 1605, 588, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (150, 1647, 589, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 148, 590, N'*this error indicates that phras2=FRAG even though the report is not direct discourse
	(phras2=FRAG is confined by policy to direct discourse)

*sqlnum=148 and 155 are the only constraint on phras2=FRAG itself.
*Frequently, phras2=FRAG is an excepting condition in some other constraint, because fragments tend to disobey the normal constraints.
*The purpose of phras2=FRAG is first to identify the very important characteristic of the structure, and second to exempt it from many normal sentence syntax requirements.

*this sql shows the frequency of such exemption sql''s:
SELECT * from syntxsql WHERE ''FRAG''$wholesql AND NOT ''IFRAG''$wholesql AND obs=0

*former sql before gnt.discours was replaced by disc.disctyp
sele gntnum from gnt where hdptr>0 and phras2=''FRAG'' and not report$''DD   ,SUBJD'' and not discours=''d'' into cursor temp1
It is possible that the callset needs to be changed to hier to run after disc.dbf is recreated.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 276, 591, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 283, 592, N'This constraint objects to quot1/quot2 becomming unnormalized,
	where the same head verb is pointed to by both columns (in different rows of course).
It can occur accidentally based on manual entry of eqptr	.
It could also be triggered by eqptr2

********
consider 2P 3: 4 after the question mark (;).
The senp is broken after the question mark before a declarative main clause, 
	in accordance with the policy that determines where DR sentences should end at the question mark.
This new independent DR sentence is actually controlled by twp levels of discourse control verbs 
	(up the chain of command):
	GINWSKONTES   and LEGONTES, (with ELEUSONTAI between them in the chain).
But the current system provides no mechanism for propagating quot1 from a previous senp,
	or initiating the quot2 of an independent word (quot1 is initiated from edptr)
	(BROWSE LAST FOR quot2>0 AND hdptr=0 AND periodcmpl=1)
The second option, gnt.discours, does not work for words whose discourse control words are not their own headowrds,
(i.e. it cannot help for words whose discourse control verbs are in a prior senp.)
There are only 2 solutions:
1. break the rule requiring a break after the first question mark befor a declarative and leave the whole period as the senp.
2. add a second source field edptr2.
While the second one may sound comprehensive, it seems problematic to me that hearers would really retain two discourse control verbs in mind accross a sentence break.  Modern editors leave the issue vague. The upper level (indirect) cause no quote marks. And both second level main clauses are put in the same pair of quote marks, with a question mark after the first and a period after the second.  In the discourse case, they, like the NU Greek editors, avoid answering the question whether the sentence ends after the question mark.  The question itself is just not formulated.  If they were pressed to assign a unique id to each sentence, they would be hard pressed.  They would probably break at the question mark and then not consider themselves obligated to answer whether the indirect control verb stretched also across the sentence (in addition to the direct control verb). If they were pressed to identify all the control verbs for every direct and indirect discourse, as my system does, they would probably extend both control verbs to the independent declarative sentence. So I will add the edptr2 also.

I added the column edptr2. But I have an uneasy feeling about it. This is it. Up to this point, no DR sentence has ever had two discourse sets that were coextensive (they are still not coextensive at the NT level).
Here is the technical sql that demonstrates the anomaly caused by eqptr2:
SELECT senp,quot1,min(quot2) FROM gnt GROUP BY senp,quot1 HAVING MAX(quot2)>0 AND count(distinct quot2)=1
But before eqptr2, quot2 was a PROPER subset of quot2 (and quot3 of quot2) within any given senp. They are still all proper subsets in the dependent discourse senp. But in the extended discourse senp''s they become coextensive.
(He is owner of a shell business which does nothing but own one other business, of which he is also owner).  Up til now this proper-subset-different-head rule has held for discourse hierarchy as well, even with the introduction of eqptr on independent words into the mix.  Each word is still head of only one discourse structure.  The method of the senp propagation routine in discptr.prg depends on this one-discourse-structure-per-head restriction.  But the edptr2 boldly violates this restriction.  The independent word that heads a discourse structure (its i.s.) now has 2 discourse control verbs. Clearly it ruins the discptr.prg routine, and we need to start over from scratch with a different method, maybe.  Even If I could succeed in finding an alternate method, the arrangement is a booby trap that will most likely have other bad consequences and distorting ripple effects later. Anyway, at this point, this is the proposed work-around. eqptr will be restricted to quot1. (I do not see any problem with that since the word is independent). After the current routine has run, I will propagate eqptr2 to quot2, unless there is already one. If there is, I will first shift quot2 to quot3 and then fill quot2 with eqptr2. It is risky and may not work out. But the procedure is rare.  Still, due to the fact that a few eqptr2 exist and a few extended discourse without the preliminary dependent discourse exist exceptionally, the coincidence of the two anomalies would spell problems if it ever occurred. (see Murphies law.)

*****former sql before 21Mar15 when quot1 was normalized to disc.dbf
sele distinct a.quot1 from gnt a,gnt b where a.quot1>0 AND b.quot2>0 AND a.quot1=b.quot2 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 284, 593, N'discourse sql=284-287 make sure that quote2 is a proper subset of quot1 and quot3 of quot2.
They are jeopardized by eqptr and eqptr2 in the autopopulation routine in discptr.prg.
See note in sqlnum=283.
The likelihood that these 4 will be violated is small, but it could happen.
They are efficient to run.

**former sqlnum=284 before 21Mar15 when quot1 was normalized from gnt to disc.dbf
sele quot2 from gnt where quot2>0 group by quot2 having count(distinct quot1)>1 into cursor temp1
**former sqlnum=285 before 21Mar15 when quot1 was normalized from gnt to disc.dbf
sele quot3 from gnt where quot3>0 group by quot3 having count(distinct quot2)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 288, 594, N'13Mar15
For internal discourse structures, the discourse head has discours=d/i (autopopulated from report.rdiscours by syntxsql1) 
	and hdptr points to the discourse control word.
For extended discourse structures (all direct) eqptr and eqptr2 (manually populated) are the discours heads; they point to the discourse control word.
discptr.prg populates quot1/2/3 from the discourse heads of the discourse structures
	and it populates qtypdi1/2/2 from discours for internal discours and as d for external discours.

There are 3 methods of (mechanisms for) signaling the a discourse structure head and its discourse control verb (second superior).
1. the hdptr of a dependent discourse report like ID, DD, SUBJD
2. the hdptr of a dependent discourse as signaled when gnt.discours=d/i (within i.s.)
3. the eqptr (and derivative quot1) of independent extended discourse (outside i.s.).
In all 3 cases, the discourse control verb is pointed to by the discourse structure head.

It is invalid to use the discours>'' '' mechanism (trigger) on independent (extended) discourse structure heads.
	(because the hdptr then cannot point to the discourse control verb because hdptr is confined to i.s.)
It is invalid to have (independent) extended discourse eqptr>0 on dependent discourse structure heads.
	(of course the eqptr is spread by discptr.prg to the dependent words in the discourse structure
	not exempted by qnot.)
It is also invalid to have eqptr2>0 unless eqptr>0.
	
*former sql prior to 25Mar15
sele DISTINCT a.discexpres as gntnum from disc a, discstruhd b where b.disctyp=''e'' AND a.discstruhd=b.discstruhd AND NOT a.discexpres in (sele d.discexpres FROM disc d,discstruhd e WHERE d.discstruhd=e.discstruhd AND e.disctyp$''id'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 308, 595, N'
The extended discourse pointer must have the same book as the discourse control verb but a different independent structure.
This error indicates that the independent structure of the discourse control verb is the same as the extended discourse,
	which violates the definition of extended discourse.

It is invalid for the extended discourse (eqptr) to have the same i.s. as the discourse control word or different bk,
	although they may have the same or different senp.
i.s. is in gnt.dbf but not in gnt.dbf.
(It is impossible for the dependent discourse to have a different senp or i.s. from its control verb because the hdptr must stay inside the i.s.. So this needs no constraint.)

What to do when you get this error?
1. copy the eqptr=xx from the error file.
2. at gnt.dbf:   brow last for eqptr=xx
3. you will see two different books in the verse.


One possible way for the book to be different is if the discourse structure head (ESTIN) is elliptical and copied from a source in another book and the bk is not zeroed in the ellipsborrow.prg.

The majority of dependent discourse does not have extended discourse, but some does.
The majority of extended discourse has original dependent discourse, but not all does.
So no constraint is valid.

Question: why does a discourse in a new i.s. of the same senp use extended discourse instead of dependent (original bound) discourse?
Answer: the mechanism. all dependent discourse uses hdptr to point to the discourse control verb, but hdptr is confined to i.s. by definition. The only mechanism to reach the control verb from a new i.s., even in the same senp, is eqptr, and eqptr is by definition extended discourse.  This is a refinement from an earlier idea that extended discourse belonged to a new sentence.

*previous sql prior to 26Mar15 when discourse was normalized into two tables, disc.dbf and discstruhd.dbf.
sele a.sen,a.bk,a.is,b.sen,b.bk,b.is,b.gntnum from gnt a,gnt b,disc d where d.extnd=''e'' AND d.gntnum=b.gntnum and d.discexpres=a.gntnum AND (a.bk<>b.bk OR a.is=b.is) and a.periodcmpl=1 into cursor temp1

*previous sql prior to 21Mar15 when discourse was normalized out of gnt into its own disc.dbf
sele a.sen,a.bk,a.is,b.eqptr,b.sen,b.bk,b.is,b.gntnum from gnt a,gnt b where b.eqptr>0 AND a.gntnum=b.eqptr AND (a.bk<>b.bk OR a.is=b.is) and a.periodcmpl=1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 1103, 596, N'This error indicates that gnt.discours has some value not licenced by report.rdiscours for that report.
(the sql construction is the invalid OR type that should be broken into three so as to immediately identify the particular error unambiguously).
(however, it is nice to see the whole picture of rdiscours determining discours at once.)

*decode of the where clause of the sql
sele a.gntnum,a.report,a.discours,r.rdiscours from gnt a,report r where a.report=r.report AND r.rdiscours>'' '' AND 
	(r.rdiscours=UPPER(r.rdiscours) AND EMPTY(a.discours)  && if report.rdiscours=D/I/E, then gnt must be d/i for that report.
	OR  a.discours>'' ''  and r.rdiscours$''IDid'' AND UPPER(a.discours)<>UPPER(r.rdiscours)  &&if report.rdiscours=D/I then discours=d/i. if rdiscours=d/i then discours=d/i or blank.
	OR r.rdiscours$''Ec'' AND a.discours>'' '' AND NOT a.discours+LEFT(a.claustyp,1)$''dMd ,iS,iQ,iR'')  &&if rdiscours=E then discours=d if claustyp=M/blank but discours=i if claustyp=S/R/Q.

rdiscours							&&if rdiscours=c then same if discours is not empty, but empty(discours) is also optional.
D	discours=d
I	discours=i
d	discours=d/blank
i	discours=i/blank
E	discours=d if claustyp=M/blank. discours=i if claustyp=S/R/Q
c	discours=d if claustyp=M.  discours=i if claustyp=S/R/Q. discours=blank if claustyp=blank

**********
former sql before 21Mar15 when discours was removed from gnt and normalized into disc.dbf produced by syntxsql2.prg
sele a.gntnum,a.report,a.discours,r.rdiscours from gnt a,report r where a.report=r.report AND r.rdiscours>'' '' AND (r.rdiscours=UPPER(r.rdiscours) AND not a.discours$''di'' OR  a.discours>'' '' and r.rdiscours$''IDid'' AND UPPER(a.discours)<>UPPER(r.rdiscours) OR r.rdiscours$''Ec'' AND a.discours>'' '' AND NOT a.discours+LEFT(a.claustyp,1)$''dMd ,iS,iQ,iR'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 1104, 597, N'former sql before 21Mar15 when gnt.discours was normalized into disc.disctyp autogenerated by syntxsql2
sele a.discours,r.rdiscours,* from gnt a,report r where a.report=r.report AND (r.rdiscours=''E'' or a.discours>'' '' AND r.rdiscours=''c'') and  not a.discours+LEFT(claustyp,1)$''d ,dM,iS,iR,iQ'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 1524, 598, N'This error (14Mar15) indicates that extended discours head with e.eqptr>0 lacks internal discourse (with discours=i/d and i.hdptr=e.eqptr)
*former sql before 25Mar15 when discourse was normalized into two tables disc and discstruhd.dbf

sele discexpres,MIN(discstruhd) as gntnum from disc where extnd=''e'' AND discexpres in (sele gntnum FROM gnt WHERE periodcmpl=1) AND NOT discexpres in (sele discexpres  FROM disc WHERE disctyp=''d'') group by discexpres into cursor temp1

*former sql before 21Mar15 when discours was torn out of gnt and put into a separate normalized table disc.dbf
sele a.* from gnt a INNER JOIN gnt c ON c.gntnum=a.eqptr AND c.periodcmpl=1 LEFT OUTER JOIN gnt b ON a.eqptr=b.hdptr AND b.discours>'' '' where ISNULL(b.gntnum) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (152, 1602, 599, N'This error indicates that the subject is discours but is coded as a plain subject (report=SUBJ) and needs to be changed to SUBJD.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 221, 600, N'EPXO is for a finite clause epexegetical modifier of oblique pronouns (ODE,OS,OUTOS,AUTOS,TIS) with report=DO/OP

Its case contrasts with TCLFT (which also modifies a pronoun, but whose case=N).

A second EPXO option is the nominative pronoun head that is a sib of IDOU
(The grammarians take IDOU as an interjection, but if it meant the original imperative verb Behold, then the pronoun would be the direct object)
For nominative with IDOU, see 2Cor 7:11: IDOU GAR AUTO TOUTO.
However, even though it is coded nominative, its form is also accusative as a DO (but IDOU usually takes nom).


', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 302, 601, N'Exaustive list of generic (report=K) coordinating conjunction (kaityp=k) lemmas and classes.

report=K is requires one of a fixed finite set of report2.
Only the report2 in report2.dbf can go with them.
When report=K and report2 is empty, then normally the word is restricted to categorical conjunctions (must have class=C. they all are dfunc=C) The only 3 exceptions are MEN-DE with class=T, or the word KAI where gramcord has coded class=B, but I have used it as a conjunction (dfunc=C), either thru disagreement with Gramcord, or because I have supplied the ellipsis and hence altered its function as perceived in the original by Gramcord.

In addition, the lemmas for class=C are exhaustively limited:

''ALLA ,DE   ,EITE ,J    ,JTOI ,KAI  ,KAQWS,MJDE ,MJTE ,OUDE ,OUTE ,PLJN ,TE   ,WS   '' 

Here is an exhaustive list of all report/report2/class with kaityp=k:
SELECT report,report2,count(*),lemma,class FROM gnt WHERE kaityp=''k'' GROUP BY report,report2,lemma,class

Note particularly that the four negative-conjunctions are the only coordinating negatives with dfunc=C that do not have special report-report2 coding. (what does that mean exactly? see list in issues.dbf)

Note Sep09 all report=blank because the others were replaced by the NECB-construction system.

*******original form only
sele * from gnt where class<>''C'' AND report=''K '' AND EMPTY(report2) AND NOT class+LEFT(lemma,4)$''TDE  ,BKAI ,TMEN '' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 304, 602, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 424, 603, N'This error means that report.reqsemfunc=R for this report but gnt.semfunc is empty.
Please supply the missing semfunc from repsemfunc.dbf.

*30Mar19 reqsemfunc is a redundant switch with repsemfunc (see explanation in colnam.comment under colnam=REQSEMFUNC.


***3Jan13 all obsolete below
**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.exhrpt2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.exhrpt2=r means gnt.report2 not empty for this report. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************

Coding Policy: If referencing is marked as complete (gnt.refcmpl=1) and the report is marked as requiring report2 to be completed in gnt (report.rreqrep2=R)
	then report2 may not be blank for this row.
	
see complementary sqlnum=269
for a stricter version of sqlnum=424, see sqlnum=1043.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 458, 604, N'[sqlnum 458,459 are converses. generally word rows have secondary relations if and only if their report is in r2report,
[but there are a few adjustments for r2report restrictions, and for optional uses of secondary reports]

(octhanptr is the secondary relation head pointer just as hdptr is the total proximal hierarchy head pointer).

sqlnum=458 before 17May17 when r2report was removed.

sele * from gnt where report in (sele report FROM r2report) AND octhanptr=0 into cursor temp1

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 459, 605, N'*sqlnlum=459 before 17May17 when r2report was removed.

sele * from gnt where octhanptr>0 and not report in (sele report from r2report) and semfunc<>''THAN '' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 510, 606, N'*this is not a constraint.
It is a classification of the kinds of attributive modifiers the anarthrous pronoun may take.
There are 169 such attributives, not counting the article, at 25% completed.
Here is a less complicated form of the sql

SELECT b.acfpair,b.grel,b.report,b.lemma,b.gntnum from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.gntnum=b.hdptr ;
	AND a.class$''oO'' AND b.dfunc=''J'' and b.class<>''A'' AND a.art='' '' ;
	AND b.report<>''J3'' ;
	and not l.pronadj$''qn'' ;
	AND b.report<>''JR'' ;
	AND b.lemma<>''AUTOS ''   AND b.lemma<>''TIS '' ;
	AND b.report<>''JGEN '';
	AND NOT ( b.report=''JPREP'' AND b.semfunc=''PARTV'')

sele a.word,a.report,a.art,l.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.gntnum=b.hdptr AND a.class$''oO'' AND b.dfunc=''J'' and b.class<>''A'' AND a.art='' '' AND (NOT b.unit$''RCLAU'' and not LEFT(b.lemma,6)$''TIS   ,AUTOS '' AND NOT l.pronadj$''nq'' OR LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''JOREL'') into cursor temp1


1. article
2. third position modifier
3. quantitative modifier
4. relative clause
5. the word modifiers AUTOS or TIS
6. PP EK/APO used like a genitive
7. PP EN used as a partitive





***********below is the original sql prior to 1Jan12


First, the only attributive modifiers of anarthrous pronouns are:
1. relative clauses
2. quantitative adjectives like three or many
3. TIS, AUTOS
4. exceptionally (with excode=$) JPREP (e.g. TIS EN UMIN)
	(although the policy is to make anarthrous PP adverbial when possible)
5. TIS EX with report=JGEN (10Jun10)
	
Second, the only attributives of the relative/interrogative pronoun are second position J2OP, mostly participles and prepositions.

sele a.word,a.report,a.art,l.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b,lexeme l where b.lemma=l.lemma and b.lexart=l.lexart and a.gntnum=b.hdptr AND a.class$''oO'' AND b.dfunc=''J'' and b.class<>''A'' AND a.art='' '' AND (NOT b.unit$''RCLAU'' and not LEFT(b.lemma,6)$''TIS   ,AUTOS '' AND NOT l.pronadj$''nq'' OR LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''JOREL'') into cursor temp1

sele a.word,a.report,a.art,l.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b,lexeme l 
	where b.lemma=l.lemma and b.lexart=l.lexart 
	and a.gntnum=b.hdptr 
	AND a.class$''oO'' AND 
	b.dfunc=''J'' and b.class<>''A'' 
	AND a.art='' '' AND 
	(NOT b.unit$''RCLAU'' 
	and not LEFT(b.lemma,6)$''TIS   ,AUTOS '' 
	AND NOT l.pronadj$''nq'' 
	OR LEFT(b.phras2,2)$''RP,QP'' 
	AND b.report<>''JOREL'') into cursor temp1

sele a.word,a.report,a.art,b.excode,b.prontyp,b.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b ;
	where a.gntnum=b.hdptr ; & a-b parent-child
	AND a.class$''oO'' ;	&& parent is a pronoun
	AND b.dfunc=''J''  && child is attributive
	AND a.art='' '' ;	&& parent is anarthrous


sele a.word,a.report,a.art,b.excode,b.prontyp,b.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b where a.gntnum=b.hdptr AND a.class$''oO'' AND b.dfunc=''J'' AND a.art='' '' AND (NOT b.unit$''RCLAU'' and not LEFT(b.lemma,6)$''TIS   ,AUTOS '' AND NOT b.pronadj$''nq'' AND b.report+b.excode<>''JPREP$'' OR LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''JOREL'') into cursor temp1

sele a.word,a.report,a.art,b.excode,b.prontyp,b.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b ;
	where a.gntnum=b.hdptr ; & a-b parent-child
	AND a.class$''oO'' ;	&& parent is a pronoun
	AND b.dfunc=''J''  && child is attributive
	AND a.art='' '' ;	&& parent is anarthrous
	AND (NOT b.unit$''RCLAU'' ;	&& OK if child is RC
	and not LEFT(b.lemma,6)$''TIS   ,AUTOS '' ;  && OK if child is TIS or AUTOS
	AND NOT b.pronadj$''nq'' ;		&& OK if child is a pronomial adjective like a number
	AND b.report+b.excode<>''JPREP$'' OR LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''JOREL'') into cursor temp1


****20Nov09 sql mechanics when the excod system was dumped
This error was too conditional to program efficiently.
So I removed the excode.
The agreement will be that the coder will only code the exception for JPREP.
sele a.word,a.report,a.art,b.excode,b.prontyp,b.pronadj,b.class,b.report,b.gntnum from gnt a,gnt b where a.gntnum=b.hdptr AND a.class$''oO'' AND b.dfunc=''J'' AND a.art='' '' AND (NOT b.unit$''RCLAU'' and not LEFT(b.lemma,6)$''TIS   ,AUTOS '' AND NOT b.pronadj$''nq'' AND b.report+b.excode<>''JPREP$'' OR LEFT(b.phras2,2)$''RP,QP'' AND b.report<>''JOREL'') into cursor temp1

***
Background Setting (attributeve scale):
When two words, either of which may head an attributive or substantival structure, combine to create a single substantival structure, which of the two on the attributive-appositive scale will play the attributive function.

Consider RM10:13 PAS GAR OS AN EPIKALESAITE TO ONOMA KURIOU?
OTO makes PAS modify OS, which I reject as a policy.
Leedy makes the RC modify PAS, which is also my policy.

see related
BROWSE LAST FOR ''attrib''$comment AND ''scale''$comment

*******Mar11 The following sql track the class (o/O) of AUTOS
360,393,510,562,563,564,656

If AUTOS is adjectival or articular (art=A/a) then class=0, otherwise class=O
SELECT * from gnt WHERE lemma=''AUTOS '' AND ((dfunc=''J'' OR UPPER(art)=''A'') AND class<>''o'' OR dfunc$''BS'' AND art$'' 3'' AND class<>''O'')

WARNING. Class=o (for lemma=AUTOS) is the only unstable class in the NT where the class is liable to change from o to O after coding (report) is completed. The liability to change from O to o is unknown. It depends on Gramcord''s accuracy with the byte 2 of gmorphtag1.

The following 209 occurrences of AUTOS with class=o are liable to be changed to class=O 
SELECT * from gnt where lemma=''AUTOS '' AND class=''o'' AND dfunc='' '' AND NOT gntnum in (sele gntnum+1 FROM gnt WHERE class=''A'')

Note that class change between O/o needs gramcord_change.chfield=gmorphtag, not chfield=GRAMCLAS1 (because Gramcord did not have that distinction)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 688, 607, N'*former sql prior to 5Jan13 when MDEST was changed from acfpair=BV to SV
sele b.* from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND (b.gmorphtag=''A'' AND LEFT(b.lemma,4)$''EIS ,EPI ,PROS'' AND b.class=''P'' or LEFT(b.lemma,4)$''ACRI,MECRI'') AND c.verbtype=''m'' AND NOT b.semfunc$''MDEST,PURP '' and b.report=''B '' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 689, 608, N'this error indicates that semfunc=MDEST but the word is not one of the usual prepositional EIS/PROS/ACRI or EPI with accusative even though its head verb is a verb of motion.


**former sql prior to 3Jan12
sele b.* from gnt a,gnt b,lexemev c where a.gntnum=b.hdptr AND a.lemma=c.lemma AND not ((b.gmorphtag=''A'' AND LEFT(b.lemma,4)$''EIS ,EPI ,PROS'' AND b.class=''P'' or b.lemma=''ACRI'' ) AND (upper(c.verbtype)=''M'' or c.sslemma=''ERCOMAI '' or c.lemma=''GINOMAI '')) AND b.semfunc$''MDEST'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 701, 609, N'sqlnum=1409 is a partial converse of sqlnum=701', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 744, 610, N'This error indicates that the conditions for KAI (report=ALSF/ALSEV) have not been met for requiring semfunc=SOHTN but semfunc=SOTHN.
Fix by making report2<>SOTHN.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 745, 611, N'This error indicates that the conditions for KAI (report=ALSF/ALSEV) have been met for requiring report2=SOHTN but report2<>SOTHN.
Fix by making report2=SOTHN.
Tempinto=sothn1.dbf: sqlnum=743 precedes sqlnum=744,745 because FoxPro is too inefficient to handle all the conditions in one sql
sqlnum=744,745 are necessary and sufficient conditions (if and only if)

Conditions
1. KAI with dfunc<>C is the first word in the same section-division with its clausal verb (immediate or remote) (report=ALSF/ALSEV)
2. SCLAU with report=PROTA/B (a cohort of the clausal verb) precedes KAI.


Result
KAI has the SO/THEN meaning

Implication/understanding.
This KAI differs somewhat from the ordinary KAI in that, although it still has a coordinating idea, it also has an inferential idea.
The fact that the Greeks could use KAI in this inferential sense in this context indicates that the the division break is a valid criterion in syntax.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1007, 612, N'The substantival participle normally refuses to take substantival modifiers (fpair=''Ss, acdfunc=M), instead preferring complements (fpair=SV, acdfunc=O).
However, rarely substantival participles do take genitive or appositive dependents.
But this constraint indicates that adjectival and adverbial participles never take substantival modifiers (fpair=Ss and acdfunc=M).
(Adjectival and adverbial participles may take objects, complements or adjuncts (dependent.acdfunc=ROB).
Second position adjectival participles may also take the article (dependent.fpair=Js and acdfunc=M).
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1042, 613, N'**********************report2 constraint system
*there are 8 constraints for report2 at this time (5Nov2011)
BROWSE LAST FOR INLIST(sqlnum,269,1041,424,1043,1042,1039,684,1040)
*1* gnt.report+report2 FK to rreport2 (269)
sele bkchapvers,report,report2,gntnum from gnt where report2> '' ''  AND NOT report+report2 in (sele report+report2 FROM rreport2) into cursor temp1
*2* rreport2.report2 FK to report2 (1041)
sele * from rreport2 where NOT report2 in (Sele report2 FROM report2) into cursor temp2
*3* report.exhrpt2=R means gnt.report2 not empty for this report for completed. (424)
sele a.* from gnt a,report r where a.report=r.report AND r.rreqrep2=''R'' AND EMPTY(report2) AND periodcmpl=1 into cursor temp3
*4* report.exhrpt2=r means gnt.report2 not empty for this report. (1043)
sele * from gnt a,report r where a.report=r.report AND EMPTY(a.report2) AND r.rreqrep2=''r'' into cursor temp4
*5* lexeme.lreqrep2=R means gnt.report not empty for this lemma (1042)
sele * from gnt a,lexeme b where a.lemma=b.lemma AND EMPTY(a.report2) AND b.lreqrep2=''R'' AND periodcmpl=1 into cursor temp5
*6* weed rreport2 if not in gnt (1039)
sele * from rreport2 where NOT report+report2 in (sele report+report2 FROM gnt) into cursor temp6
*7* weed report2 if not in rreport2 (684)
sele * from report2 where NOT report2 in (sele report2 FROM rreport2 ) into cursor temp7
*8* weed rreqrep2 from report (1040)
sele * from report where rreqrep2>'' '' AND NOT report in (sele report FROM rreport2) into cursor temp8
**********************************
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1238, 614, N'Possessive pronouns are not used on participles except ARCWN and UPARCONTA
But see HB 8: 9 EPILABONDOS MOU, which looks like the English gerund "on the day of my helping them"
	which looks like a genitive absolute except that genitive absolute modifies a verb
Although participles are supposed to be and adjectival form of the verb, this same restriction absolutely does not belong to the adjective.

However participles ARCWN (ruler), UPARCONTA (property) and JGEOUMENOS (governor) were treated like nouns that could take possessives.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1257, 615, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1320, 616, N'sqlnum=1319 is an exception supplement to sqlnum=1078

It is a FG Syntax policy that the only relative clauses that may serve as substantival modifiers of substantival heads (acfpair=Zs, like report=EPEX) are
1. genitives
2. this-clefts
3. relative pendant
In particular, the appositive/epexegical grammatical functions are off limits for relative clauses (such RC should be attributive).
Attributive and substantival modifiers (acfpair=Js/Zs) are very close to eachother when clausal.
The rule for Zs clauses is that main/subordinator/interrogative are EPEX/TCLFT and relative clauses are attributive, not substantival.
However, inconsistently there are JEPEX  main and subordinator clauses, and JOPOU subordinator clauses (not affecting this RC constraint).

EXCEPTION for EPEXB licensed in this sqlnum=1319
An exception to the attributive rule for EPEX RC can be made if the relative pronoun is part of a PP in EF/EN which functions as a subordinator and is so declared in semfunc=PPC on the preposition.
Substantival RC of a substantival head (acfpair=Zs) are always indefinite.because the policy is to ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1346, 617, N'This error means that LOC has been coded in report or semfunc on some word not an adjective.

The only permitted accusative locals are adjectives like MAKRAN with report=BACCJ
The former report=LOCA for CORAN in AC26:20 was eliminated 21Feb13 by supplying the (original) ellipsis that had dropped out in the Alexandrian MSS. (see verse notes)
The basic issue at stake is that distribution evidence from coordination prohibits adjuncts and complements from being coordinated, even where the adjunct and complement IO are semantically equivalent. This absolute statistical rule over vast numbers of coordinate constructions helps establish the evidentiary basis for the grammatical classification of adjuncts as functionally different from complements
Even though this particular sqlnum=1346 does not directly support this distinction, it is involved in the main test case (elliptical EIS in AC26:20). It eliminates an option (coordinating IO with adverbial locative accusative of general reference).
see sqlnum=1347', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1410, 618, N'
working toward a generalization
SELECT b.acfpair,b.report,a.lemma,b.lemma,MIN(b.semfunc),MAX(b.semfunc),count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.semfunc>'' '' AND b.lemma<>''KAI '' AND NOT b.class$''MP'' AND NOT  b.report$''B    ,CIR  ,SCONJ'' GROUP BY b.acfpair,b.report,a.lemma,b.lemma HAVING count(distinct b.semfunc)>1 into CURSOR temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1411, 619, N'*30Mar19 reqsemfunc is a redundant switch with repsemfunc (see explanation in colnam.comment under colnam=REQSEMFUNC.

SELECT * FROM grel WHERE NOT grel in (SELECT a.grel FROM gnt a,repsemfunc r WHERE a.report=r.report AND a.semfunc=r.semfunc AND EMPTY(a.semfunc))
*18
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1614, 620, N'This error states that this report has blank semfunc in gntnum=field1 and a nonblank semfunc in gntnum=field2, contrary to policy that requires all instinces of any given report to have blank semfunc or all to have nonblank semfunc, prohibiting the snaggletooth some-some pattern.
Just browlast for report=xxx to see whether the established pattern is already full or empty. Or look in repsemfunc.

*This sql is presumably redundant. It was added 30Sep15 when repsemfunc was extended to blank semfunc to accommodate the new advtype.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1653, 621, N'this error indicates that the lemma is marked as a verbal noun in lexeme but does not occur in gnt as report=IOVN or DATN or a subjective or objective genitive
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1658, 622, N'report+semfunc=IOxx+DATOB means that this lexeme is not a dative object governing lexeme (probably because it takes accusative DO elsewhere or is a verb of motion),
	but in this occurrence it behaves as if it were governing a dative object.
So this error means that semfunc=DATOB has accidentally been put a dative word with report=IOxx and headed by a verb with lexemev.verbtype=d.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1661, 623, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1672, 624, N'This error indicates that semfunc=THAN requires octhanptr to point to a comparative, but either octhanptr=0 or it fails to point to a comparative. (see exapproved under sqlnum=1672 for exceptions)
Note that there are really two reports, 
	1 conjunctions with grel=K (few of these are exceptions)
	2 prepositions with report=B (most of these are exceptions)
At this time 13Jan16 there are 4 exceptions, in exapproved.
If syntxsql1.prg detects more exceptions, find the new one and either fill out the octhanptr pointer to the comparative or enter the exception in exapproved if it is valid and no comparative exists.


*a=gnt comparative (with l.cmpr=C)
*r=gnt conjunctive with semfunc=THAN
sele l.cmpr,a.lemma,r.* from gnt r LEFT OUTER JOIN gnt a ON a.gntnum=r.octhanptr ;
	LEFT OUTER JOIN lexeme l ON a.lemma=l.lemma AND l.cmpr=''C'' ;
	where r.semfunc=''THAN'' AND r.dfunc=''C'' AND (ISNULL(a.gntnum) OR ISNULL(l.lemma)) AND a.lemma<>''ETEROS'' into cursor (into1)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1679, 625, N'This error indicates that EIMI-EIS has no predicate complement,
	yet the BPIO semfunc is not one of the four permitted ones (BCOME,BHALF,PURP ,RSULT)

The predicate complement restriction (and the silent no-OPI restriction) makes this EIMI EIS a candidate for semfunc=BCOME,
	which should be considered at each opportunity.
However the removal of the silent no_OPI restriction makes no difference to the general constraint syntxsql=1679
This is a pragmatic coding detail policy for the common EIS-BPIO, the majority of which are LOC.
It is not raised to the level of a policy with a codpolnum.
It is more restrictive than the general BPIO licensing, specifically for EIMI-EIS with the two restrictions.
Certainly EIMI-EIS may not have semfunc=LOC/IO/ADVRS/CAUSAL/MDEST/TEMP (i.e. 95 percent of BPIO-SEMFUNC).
One of the purposes of pragmatic policies like this sqlnum=1679 is to prevent extra semfunc from accidentally geting added to hlemrepsem
	as it builds up for EIS in normal sentence coding (just because repsem permits it).
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (153, 1680, 626, N'This error indicates that someone accidentally extended semfunc=OBJ to some other category besides the only two (very different) legitimate uses:
	1 objective genitives, which are not complements of verbs (grel=GEN semfunc=OBJ)
	2 prepositional complementary mediators of complementary OP (however the prepositions themselves are not objects or complements)
Particularly semfunc=OBJ may never be used on declensional dependents of verbs.
There is a definite set of complementary adjuncts under grel=BSUBS.
SELECT dfunc,acfpair,grel,report,semfunc,count(*) FROM gnt WHERE gntnum in (sele gntnum FROM complementary WHERE complemtyp=''C'') GROUP BY dfunc,acfpair,grel,report,semfunc
However these declensional complementary adjuncts all have semfunc specifying the exact kind of complement, not the generic semfunc=OBJ.



the adverbial repsemfunc to include some class other than prepositions in repsemfunc=OBJ.
This is a misuse of semfunc=OBJ which is only for genitives and as a identifier of complementary mediator prepositions (report=''B,BPIO,JPREP,JPRPA).

Particularly declensional dependents of verbs may not waffle back and forth as complementaries (kind of complement and kind of adjuncts)
There is a definite set of adjunct complements.
The main purpose of this sql is to protect repsemfunc and hlemrepsem and lemrepsem from encroachment by another meaning semfunc=OBJ,
	and simultaneously to protect the complementary system.
	
	
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (154, 1917, 627, N'srel.dbf was added 28Feb19 to provide grammatical relations like grel that were more intuitive and diagnostic than grel for dfunc=B.
Although there are only 20 adverbial grel and there are 33 adverbial srel,
	the srel are more descriptive and intuitive than the 20 grel because the grel are often technical and not semantic.

This error indicates that the master contains srel-dfunc that does not occur in repsemfunc-gnt', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (154, 1918, 628, N'srel.dbf was added 28Feb19 to provide grammatical relations like grel that were more intuitive and diagnostic than grel for dfunc=B.
Although there are only 20 adverbial grel and there are 33 adverbial srel,
	the srel are more descriptive and intuitive than the 20 grel because the grel are often technical and not semantic.

This error indicates that some grel other than adverbial lacks a corresponding srel in srel, contrary to the grel design and intent.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (154, 1919, 629, N'28Feb19
This error indicates that repsemfunc.srel is not in master/parent srel.dbf contrary to UK requirement.
It is slightly more complex than the UK constraint because it involves dfunc, which is not actually in repsemfunc but is inherited by it.
It is necessary for the corresponding report-grel-semfunc to all trace back to the same dfunc ancester as the corresponding repsemfunc.srel,
	even though dfunc and gfunc are not in repsemfunc.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (154, 1941, 630, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (154, 1942, 631, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 18, 632, N'
*former sql before orig/wprofil were removed from gnt 11Dec13 in the gramcord interface rewrite.
sele gntnum from gnt where ellips>'' '' and (empty(class) or empty(word) or not ''(''$word or empty(lemma) and class<>''A'' or ellips$''12'' and point2*point3=0 or empty(bkchapvers) or not ellips$''1234e''  or gntnum<200000 or gntnum>400000  or not empty(typ) or EMPTY(wprofil) or seq>0) into cursor temp1

*former sql prior to the 1Oct10 and the utf8-unicode project with Lyle Brouwer.
*At that time I needed contextual inflections (like grave and the enclytic throwback accent) and their indicators (orig and wprofil) for wordu.prg to autogenerate gnt.wordu in utf8. Particularly I needed them for elliptical words, which had no such indicators of their own.
*Prior to that time I had only focused on standardized inflections, which totally overlooked the contextual inflections. I had a standard that orig and wprofil should be empty for ellips='' '' (sqlnum=18) from the earliest times of GNTGC (even from the 2004 version), because the sources of the ellipsis are varied and the source row orig/wprofil is not always correct for the supplied ellipsis.
So in Oct2010 I did a one-time manual update of all wprofil/orig for all elliptical rows.

*
sele gntnum from gnt where ellips>'' '' and (empty(class) or empty(word) or not ''(''$word or empty(gmorphtag) or empty(lemma) and class<>''A'' or ellips$''12'' and point2*point3=0 or empty(bkchapvers) or not ellips$''1234e'' or period=0 or gntnum<200000 or gntnum>400000  or not empty(typ+wprofil+orig) or seq>0) into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 80, 633, N'This sql validates the original rows to see that they have no elliptical traits

There are thousands of ellipses that are not supplied.
The only ellipses that must be supplied are thoses needed to support subordinates.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 140, 634, N'This error means that
1. the gntnum of the elliptical row is not = some gntnum-200000
2. ellips=1/2 and point2 is not a real word
3. ellips=1/2 and point3 is not a real word
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 141, 635, N'the location source is approximately the place in the bk-period-sen that the ellipsis is inserted.
ellipsis.gntnum=source.gntnum+200000.
They will have the same bk,bkchapvers,sen,period, and probably the same section.


Aug 08
Sen is such a worthless column due to the ellipsis rows that it should be removed from the gnt.dbf.
Here is an example of the useless trouble it causes:
sqlnum=141 requires the ellipsis row to have the same sen as its source sen.
But RM 10: 6 has a 1-word 1-letter severely elliptical sen (J), between two colons,
	and needs to borrow 2 words for ellipsis.  
Since the 2 elliptical rows must come from different source rows in the same sen, that is totally impossible,
	and the sen part of sqlnum=141 is utterly impossible.
I removed the validation.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 142, 636, N'this is the word source from which the ellipsis was supplied (point2)
It is not necessarily the same as the form source (point3)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 245, 637, N'ellipsis completeness constraint
continuation of sqlnum=18
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 335, 638, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 336, 639, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 338, 640, N'This constraint constrains the definitional meaning of ellips=e(quative verb).
sqlnum=337 and 338 are the converse of the if and only if conditins. (see related justification sqlnum=336)

(Oct 08) this constraint has always been true and mostly enforced somehow.
But since the error still crept in and was found this late in the game, the constraint finally had to be made explicit.

*old sql prior to 27Aug12 when linkv was removed in favor of lexical lexemev.verbtype=e
sele * from gnt where ellips=''e'' AND NOT linkv=''e'' into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 659, 641, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1092, 642, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1665, 643, N'This error indicates that the notes cover a supplied ellipsis, but the elgntnum pointer does not point to an elliptical row in gnt.dbf
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1742, 644, N'This error indicates that the elliptical EIMI with eljust=IDOU lacks a dependent IDOU, which is the meaning of the justification IDOU.

*this is the positive of the error (the population of hits)
sele * from gnt a where a.eljust=''IDOU '' AND a.gntnum in (sele c.gntnum FROM corresp c,gnt b WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND b.word=''IDOU '' AND a.senp=b.senp) into cursor temp1

*this is the population of possibles from which the error is sought
sele * from gnt where eljust=''IDOU ''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1812, 645, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1813, 646, N'This error indicates that the ellipsis lacks either the lemma source (point2) or the parsing source (point3).
New simplified point2-point3 standard 10Dec17', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1814, 647, N'This error indicates that ellips=2/3 but point2=point3.
With ellips=2 s.lemma=e.lemma for s.gntnum=e.point2 but s.pars7=e.pars7 where s.gntnum=e.point3 and e.point2<>e.point3
With ellips=3 s.lemma<>e.lemma for s.gntnum=e.point2 but slpars7=e.pars7 where s.gntnum=e.point3
	Theoretically the lemma source could be the same as the parsing source, but it does not happen.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (159, 1916, 648, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (161, 1731, 649, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (162, 1663, 650, N'This sqlnum=1663 validates that if eljust=NOTES, that gntnum must be in notes eljust or gentnua, or gntnumb, or gnenumc (sometimes four coordinate terminal ellipses are supplied in the same verse. It is a slot system but maybe could be normalized by creating more rows.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (162, 1664, 651, N'This sqlnum=1664 merely validates the requirement that all terminal supplied ellipses must have eljust=NOTES.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (163, 1055, 652, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (164, 1928, 653, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (166, 995, 654, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (166, 1049, 655, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (167, 138, 656, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (167, 455, 657, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (168, 989, 658, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (172, 1326, 659, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 292, 660, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 755, 661, N'this error indicates that gnt.word=MONON needs cnstgrp in cnstpart5 with cnstnum=6,12,17 (the three OU MONON ALLA constructions) because there is a negative (gnt.negmo) in the unit along with MONON.

MONON with a negative in the unit must belong to
cnstnum		MONON report
6	NEC		BCC
12	NEB		MOROV
17	verbal		BACCJ
		
NEC = negative elliptical conjunct construction (cnstpmast.negellip=C)
NEC = negative elliptical adverbial construction (cnstpmast.negellip=B)

**sql for the distribution of cnstnum/report for the 3 OU-MONON-ALLA constructions.
sele b.cnstnum,a.report,count(*) from gnt a,cnstpart5 b where a.word=''MONON '' AND a.report>'' '' AND NOT a.dfunc=''J'' AND a.is*1000+a.sect in (sele is*1000+sect FROM gnt WHERE negmo>'' '') AND a.gntnum=b.gntnum and INLIST(b.cnstnum,6,12,17) group by b.cnstnum,a.report
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 777, 662, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 778, 663, N'If the negmo row in gnt has a construction part with fixed (unvarying) negative mood rule (negmorul=O/M,)
	then gnt.negmo must= cnstpmast.negmorul
This error means that the part expects a fixed M/O negmo, but this occurrance has the opposite.
To fix it, either reassign the construction for the occurrance, or make it a genuine exception in exapproved.

Previous sqlnum=778 before 14Feb20 when gnt.negptr was removed to negrel.negptr with negreltyp=123
sele a.mood,b.negmo,c.cnstnum,c.cnstpart,d.negmorul,b.* from gnt a,gnt b,cnstpart5 c,cnstpmast d where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul$''MO'' AND d.negmorul<>b.negmo into cursor (into1)
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 783, 664, N'*14Feb20
*sqlnum=783
*Enforcement of negative mood rule 1 (for cnstpmast.negmorul=1)
*Every negative part under negmorul=1 that violates the rule must also have a fixed negative mood part (with negmorul=O/M) or cnstnum=230 (classical with negmorul=X) 

This error indicates a negmorul=1 part in gnt that violates negative mood rule 1 and lacks the required mitigating fixed negmorul=O/M/X.
The new sql does not go on to validate that the violation complies with the fixed or classical rule, but that is done elsewhere.

b=negative in gnt
a=negative mood cue verb
n=negrel with negreltyp=123
z=construction part record for this negative in cnstpart5
y=cnstpmast with negmorul=1
v=alternate construction part record for this negative in cnstpart5
u=cnstpmast with negmorul=OMX

SELECT y.negmorul,a.mood,b.negmo,z.* FROM cnstpmast y,cnstpart5 z,gnt a,gnt b,negrel n ;
	WHERE y.negmorul=''1'' AND y.cnstnum=z.cnstnum AND y.cnstpart=z.cnstpart ;
	and b.gntnum=z.gntnum AND n.gntnum=z.gntnum AND n.negreltyp$''123'' AND a.gntnum=n.neghd AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'';
	AND NOT b.gntnum in (SELECT v.gntnum FROM cnstpart5 v,cnstpmast u WHERE v.cnstnum=u.cnstnum AND v.cnstpart=u.cnstpart;
	AND u.negmorul$''OMX'')

*sqlnum=783 (enforcement of negmorul1) prior to 14Feb20 when negptr was removed from gnt and put as negrel.neghd with negreltyp=123
sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,b.report,a.mood,a.word,d.cnstnum from gnt a,gnt b,cnstpart5 c,cnstpmast d where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul=''1'' AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' and not b.gntnum in (sele x.gntnum from cnstpart5 x,cnstpmast y where x.cnstnum=y.cnstnum and x.cnstpart=y.cnstpart and y.negmorul$''OM'') and not b.gntnum in (sele gntnum from cnstpart5 where cnstnum=230) into cursor (into1)

It should be noted that negmorul=1 was not a rule in classical Greek (OU for indicative and MJ for others), but became increasingly a general rule in simplified KOINE, which is all that sqlnum=783 reflects.

This exception to the general rule cnstpmast.negmorul=1 indicates that this negative word (negmo) has a construction part with negmorul=1 but the occurrence negmo and negptr mood cue verb mood do not comply with negmorul=1, and they are not one of the two licensed exceptions:
	1. the occurrence is also in another construction with fixed negmorul=M/O (which is always complient) and takes precedence
	2. the occurrence follows the classical factual/separated rule with exrul=1,2 instead of the negmorul=1
	


This "error" (exception to the general rule) indicates that this negative word (negmo>'' '') has a construction part (gcverse.gntnum=cnstpart5.gntnum) whose cnstpmast.negmorul=1 requires the negmo (negative mood) to match the mood of the cue verb (as determined by dependent gnt.negptr).
However the occurrence negative mood does not match the mood of the mvptr verb.
And the gntnum occurrence is also not in any other negative construction with negmood=O/M that matches the occurrence negmo. In other words this error does not include those that violate negmorul=1 if they comply with another negmorul=O/M.
For example the "solicism" RV 9: 4 where INA MJ points by mvptr to indicative mood verb is not a violation of sqlnum=783 even though it violates negmorul1 because it complies with the INA MJ construction with negmorul=M.


General negative mood rule one (cnstpmast.negmorul=1) requires that usually the negmo is O if the cue verb is indicative and M otherwise.
(Remember that not all negatives  in negative constrcutions are subject to negmorul 1 because there are 4 other negative mood rules).
(The cnstpmast.negmorul=1 is canceled/overridden for particular words that are ALSO in a construction part with negmorul=MOF, because those take precedence in the 12% of negative words that belong to more than one construction part/negmorul).
See SQL study of MOF precedence over negmorul=1 in dual negmorul in negmorul.comment for negmorul=1.



If this error is encountered,
	change the report 
	or change the negptr 
	or change the negmorul.
	

How the SQL constraint is constructed in detail:	
sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,b.report,a.mood,a.word,d.cnstnum,d.cnstpart ;
	from gnt a,gnt b,cnstpart5 c,cnstpmast d ;	
	where a.gntnum=b.negptr ;
	AND b.gntnum=c.gntnum ;
	AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart ;
	AND d.negmorul=''1'' ;
	AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' ;
	and not b.gntnum in (sele x.gntnum from cnstpart5 x,cnstpmast y ;
	where x.cnstnum=y.cnstnum and x.cnstpart=y.cnstpart ;
	and y.negmorul$''OMF'';
	) into cursor temp1

sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,b.report,a.mood,a.word,d.cnstnum,d.cnstpart ;
	from gnt a,gnt b,cnstpart5 c,cnstpmast d ;	(a=negative mood cue verb, b=negative with negmo>'' '', c=construction part for this word, d=cnstpmast)
	where a.gntnum=b.negptr ; (connect the negative with its mood cue verb)
	AND b.gntnum=c.gntnum ; (connect the negative with its construction part group)
	AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart ; (connect the word with its construction part master)
	AND d.negmorul=''1'' ; (this construction part is governed by negative mood rule 1 (negative mood follows the mood of the mood cue verb)
	AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' ; (these are the 6 combos that actually follow the negative mood rule 1)
	and not b.gntnum in (sele x.gntnum from cnstpart5 x,cnstpmast y ; (dual construction words allow negmorul=1 to be overridden by negmorul=MOF)
	where x.cnstnum=y.cnstnum and x.cnstpart=y.cnstpart ;
	and y.negmorul$''OMF'';
	) into cursor temp1
	
sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,b.report,a.mood,a.word,d.cnstnum from gnt a,gnt b,cnstpart5 c,cnstpmast d ;
	where a.gntnum=b.negptr ;
	AND b.gntnum=c.gntnum ;
	AND c.cnstnum=d.cnstnum ;
	AND c.cnstpart=d.cnstpart ;
	AND d.negmorul=''1'' ;
	AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' ;
	and not b.gntnum in ;
	(sele x.gntnum from cnstpart5 x,cnstpmast y ;
	where x.cnstnum=y.cnstnum ;
	and x.cnstpart=y.cnstpart ;
	and y.negmorul$''OM'';
	and b.negmo=y.negmorul) ;
	into cursor (into1)
*for some reason adding the b.negmo=y.negmorul above does not change the error hit count 22 although this seems more accurate/better.

*I tried a left outer join variant below, but it gets false positives along with the positive error hits; so the not-in variant works better.
sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,b.report,a.mood,a.word,d.cnstnum ;
	from gnt a inner join gnt b on a.gntnum=b.negptr ;
	left outer join cnstpart5 c on b.gntnum=c.gntnum;
	left outer join cnstpmast d on c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul=''1'' ;
	left outer join cnstpart5 x on b.gntnum=x.gntnum;
	left outer join cnstpmast y on x.cnstnum=y.cnstnum AND x.cnstpart=y.cnstpart AND y.negmorul$''MO'';
	where not ISNULL(d.cnstnum) and not b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' ; 
	and not (not ISNULL(y.cnstnum) and b.negmo=y.negmorul)

*this variant shows that it really does know the difference between false and true positives, but can''t show it in the results.
sele y.cnstnum,y.negmorul,d.negmorul,b.bkchapvers,b.negmo,b.lemma,b.gntnum,b.report,a.mood,a.word,d.cnstnum ;
	from gnt a inner join gnt b on a.gntnum=b.negptr ;
	left outer join cnstpart5 c on b.gntnum=c.gntnum;
	left outer join cnstpmast d on c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul=''1'' ;
	left outer join cnstpart5 x on b.gntnum=x.gntnum;
	left outer join cnstpmast y on x.cnstnum=y.cnstnum AND x.cnstpart=y.cnstpart AND y.negmorul$''MO'';
	where not ISNULL(d.cnstnum) and not b.negmo+a.mood$''OI,MS,MO,MM,MP,MN''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 787, 665, N'If a construction is charactherized as negative, (cnstmast.cnsttyp=N), it must have at least one part that is ALL negative 
(cnstpmast.negmorul>'' '' and negallsom=A.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 788, 666, N'negmorul is always used for constructions that are all or partly negative (negallsom=A/S), never for positive constructions that are never negative (negallsom=P)
Note that this is not a constraint against what''s in cnstpart5 or gnt.dbf.
It is merely a consisistency constraint between two colunns of cnstpmast.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 798, 667, N'This error indicates that cnstpmast (negallsom=S) claims that some occurrenes of the part are negative (negmo>'' '') and some are not.
But no negative occurrences are found.
Maybe change cnstpmast.negallsom=P (positive=no negmo>'' '')

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 799, 668, N'This error means that all cnstpart5 occurrances of this cnstnum-cnstpart in gnt have negmo>'' ''
	but the part master cnstpmast.negallsom is not marked negallsom=A as it should be
	because the part occurs more than twice and all occurances are negative 
	(looks like an unrecognized pattern)
Probably the correction is to make cnstpmast.negallsom=A for this construction part.

This error finds a non-negative occurrance of this part, but there are not supposed to be any since negallsom=A.

*here is another form of this error message
sele * from cnstpmast where negallsom=''A'' AND cnt>2 AND STR(cnstnum,3)+cnstpart in (sele STR(b.cnstnum,3)+b.cnstpart FROM gnt a,cnstpart5 b WHERE a.gntnum=b.gntnum AND a.negmo='' '') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 800, 669, N'Negmorul is a slight variation of negmorul 1 where negmo=O if negative mood cue verb has mood=ISOPN and only mood=M causes negmo=M.
This error indicates that the construction part is coded to be constrained by rule 2 in cnstpmast (cnstpmast.negmorul=2)
(only one construction part, 71N, fillows negmorul=2. It has only 6 occurrences.)
(the "rule" is based on such a tiny set of data that it is dubious whether it is a rule or an accident, although I have often suspected this mysterious 5th negative mood rule in elliptical exceptions, and it borders on the detatchment exception exrul="(". The rule delves into the twilight sector of ellipsis).
To fix it, change the rule in cnstpmast, or the construction in cnstpart5.dbf, or make a legitimate exception in exapproved.dbf

This error is the little brother of syntxsql=783



sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,a.mood,a.word,d.cnstnum,d.cnstpart from gnt a,gnt b,cnstpart5 c,cnstpmast d ;
	where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul=''2'' ;
	AND NOT b.negmo+a.mood$''OI,OS,OO,MM,OP,ON'' and not b.gntnum in ;
	(sele x.gntnum from cnstpart5 x,cnstpmast y where x.cnstnum=y.cnstnum and x.cnstpart=y.cnstpart and y.negmorul$''OM'') ;
	into cursor temp1


*prior sql constraint without excempting the fixed rule (cnstpmast.negmorul$OM) negative rule members (some words belong to two constraints)
sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,a.mood,a.word,d.cnstnum,d.cnstpart from gnt a,gnt b,cnstpart5 c,cnstpmast d where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul=''2'' AND NOT b.negmo+a.mood$''OI,OS,OO,MM,OP,ON'' into cursor temp1
************consider the following program to decide whether rule 1 (only indic has negmo=O)
*or rule 2 (only imper has negmo=M) is a better fit for a particular construction part

sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,a.mood,a.word,d.cnstnum,d.cnstpart from gnt a,gnt b,cnstpart5 c,cnstpmast d where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul$''21'' AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' into cursor temp1

sele b.bkchapvers,b.negmo,b.lemma,b.gntnum,a.mood,a.word,d.cnstnum,d.cnstpart from gnt a,gnt b,cnstpart5 c,cnstpmast d where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul$''12'' AND NOT b.negmo+a.mood$''OI,OS,OO,MM,OP,ON'' into cursor temp2

SELECT cnstnum,cnstpart,count(*) FROM temp1 GROUP BY cnstnum,cnstpart INTO CURSOR rul1viol
SELECT cnstnum,cnstpart,count(*) FROM temp2 GROUP BY cnstnum,cnstpart INTO CURSOR rul2viol
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 803, 670, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 804, 671, N'
Distribution of all negatives
SELECT fpair,a.report,d.cnsttyp,b.cnstnum,b.cnstpart,c.negallsom,count(*) FROM gnt a,cnstpart5 b,cnstpmast c, cnstmast d WHERE a.gntnum=b.gntnum;
	AND a.negmo>'' '' AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart AND b.cnstnum=d.cnstnum GROUP BY fpair,a.report,d.cnsttyp,b.cnstnum,b.cnstpart,c.negallsom

SELECT a.fpair,a.report,d.cnsttyp,b.cnstnum,b.cnstpart,c.negallsom,c.optreq,rbneg,r.negellip,c.negellip,count(*) FROM gnt a,cnstpart5 b,cnstpmast c, cnstmast d,report r WHERE a.gntnum=b.gntnum;
	AND a.negmo>'' '' AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart AND b.cnstnum=d.cnstnum AND a.report=r.report;
	GROUP BY a.fpair,a.report,d.cnsttyp,b.cnstnum,b.cnstpart,c.negallsom,c.optreq,rbneg,r.negellip,c.negellip
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 805, 672, N'this error indicates that cnstpmast.negallsom=P, meaning that the construction part is not expected to have any occurrences with gnt.negmo>'' ''
	but such occurrances are found.
The usual fix is to make negallsom=S
	or, if this construction part should be without any negatives by definition, to remove the occurance from this particular construction.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1085, 673, N'This error was made half obsolete immediately as soon as it was discovered that the 5 mclauftyp=m with mood=S and numb=S were just an accident.
MT 5:17 MJ NOMIZETE has mclauftyp=m and mood=S and tens=A

17Mar12
In spite of these three ways, it appears that Greek negative aorist imperative can only be made with subjunctive mood.

imperative present or aorist positive (mclauftyp=m) is made with mood=M
imperative aorist negative is made with mood=S

*prior sql
sele b.word,a.pers,a.tens,a.numb,a.* from gnt a,gnt b where a.gntnum=b.hdptr AND b.negmo=''M'' AND a.pers=''2'' AND a.mclauftyp=''m'' AND a.mood=''S'' AND NOT (a.tens=''A'' AND a.numb=''S'') into cursor temp1

This error indicates that a second person finite verb with negative has been coded as imperative (with mclauftyp=m), but it is not both aorist and singular (tens=A and numb=S).
Specifically, the plural or present verbs may not be be negative imperative.
The plural or present negative imperative must be constructed with imperative mood.
But the singular aorist second person imperative function with negative may be constructed with eiter imperative or subjunctive mood.
Either may be constructed with future tense.
Note that English has all three of these imperative constructions also, so the equivalences are natural:
Thou shalt not kill (future, but this negative is OU)
Do not kill (imperative with MJ).
You should not kill (subjunctive with MJ).
So even though this is coded as mclauftyp=m, it really is still only subjunctive meaning "you should".', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1086, 674, N'sqlnum=1085/1086 complement eachother.
imperative present or aorist positive (mclauftyp=m) is made with mood=M
imperative aorist negative is made with mood=S
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1595, 675, N'This error indicates that even though the verb is OU MJ subjunctive, it''s main clause type is not coded as declarative or interrogative.

alternate form
sele a.* from gnt a left outer join gnt b on a.gntnum=b.hdptr and b.negmo=''O'' left outer join gnt c on a.gntnum=c.hdptr and c.negmo=''M'' where not ISNULL(a.gntnum) and not ISNULL(c.gntnum) and  a.claustyp=''M'' AND a.mood=''S'' AND  not a.mclauftyp$''dq'' into cursor temp1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1596, 676, N'Main Clause type is correlated with finite mood.
There are two uncommon conditions under which a subjenctive main clause may be delcarative
	OU MJ
	report=DOMC

This error indicates that a subjunctive main clause type is coded mistakenly as declarative even though these two conditions are not met.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1794, 677, N'This error indicates that an interrogative OU (with a positive expectation) has a non-indicative matrix verb.
In fact even all interrogative MJ (with a negative expectation) have indicative matrix verbs except one.

With interrogative OU, MJ, hdptr=mvptr=negptr.
Therefore, the following constratints are interchangeable.
SELECT * from gnt WHERE report=''QNEG'' AND negmo=''O'' AND NOT mcptr in (sele gntnum FROM gnt WHERE mood=''I'') INTO CURSOR (into1)
SELECT * from gnt WHERE report=''QNEG'' AND negmo=''O'' AND NOT hdptr in (sele gntnum FROM gnt WHERE mood=''I'') INTO CURSOR (into1)
SELECT * from gnt WHERE report=''QNEG'' AND negmo=''O'' AND NOT negptr in (sele gntnum FROM gnt WHERE mood=''I'') INTO CURSOR (into1)


********************prior SQL before 27Mar19
SELECT * from gnt WHERE report=''QNEG'' AND negmo=''O'' AND NOT mcptr in (sele gntnum FROM gnt WHERE mood=''I'') INTO CURSOR (into1)

***current sql
SELECT a.* FROM gnt a LEFT OUTER JOIN gnt m ON a.gntnum+1=m.gntnum AND m.lemma=''MJ '';
	LEFT OUTER JOIN gnt v ON a.mcptr=v.gntnum ;
	WHERE a.report=''QNEG'' AND a.negmo=''O'' AND v.mood<>''I'' AND ISNULL(m.gntnum)
On 25Mar19 the report.rrepdersql was added and all negatives (negmo>'' '') with interrog>'' '' that have dfunc=C are coded with report=QNEG (policy).
However, Luke 18:7 has a rhetorical OU MJ (expecting a positive response) with interrog=I on the OU, appropriately.
This is the only OU MJ that is rhetorical/interrogative (as indicated by the following qmark).
However, even though the construction expects a positive answer, the matrix clause is subjunctive, contrary to the SQL.
Therefore, accordingly, since the coding is correct, the sqlnum=1794 was modified to accommodate this exception.
It is possible that this instance of a positive interrogative OU with subjunctive will have consequences in the negative-interrogative system, but that has  not fallen out yet.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1795, 678, N'This error indicates that some negative cnst part in cnstpmast has been coded with a fixed negmorul=M/O, yet there is no example in cnstpart5 and gnt where this violation of the general negmorul=1 (negmo=O if negtive cue verb is indicative and M otherwise) is needed, contrary to negmorul coding policy.

SELECT c.* from cnstpmast c WHERE c.negmorul$''OM'' AND NOT exist (sele b.cnstnum FROM cnstpart5 b,gnt a,gnt v,negrel n WHERE v.gntnum=n.neghd and n.negreltyp$''123'' and a.gntnum=n.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND a.gntnum=b.gntnum AND (a.negmo=''O'' AND v.mood<>''I'' OR a.negmo=''M'' AND v.mood=''I'')) INTO CURSOR (into1)

***previous sqlnum=1795 before negptr was moved from gnt into negrel.neghd with negreltyp=123
SELECT c.* from cnstpmast c WHERE c.negmorul$''OM'' AND NOT exist (sele b.cnstnum FROM cnstpart5 b,gnt a,gnt v WHERE v.gntnum=a.negptr AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND a.gntnum=b.gntnum AND (a.negmo=''O'' AND v.mood<>''I'' OR a.negmo=''M'' AND v.mood=''I'')) INTO CURSOR (into1)

SELECT * from gnt WHERE negptr>0 OR negmo>'' '' AND periodcmpl=''P''
*1156
SELECT c.negmorul,c.cnstnum,c.cnstpart,b.gntnum FROM cnstpmast c,cnstpart5 b,gnt a WHERE c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND b.gntnum=a.gntnum AND c.negmorul>'' '' AND a.negmo>'' '' INTO CURSOR gntnegmorul
*1392
SELECT DISTINCT b.gntnum FROM cnstpmast c,cnstpart5 b,gnt a WHERE c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND b.gntnum=a.gntnum AND c.negmorul>'' '' AND a.negmo>'' '' INTO CURSOR negtntnum
*1113
SELECT v.mood,c.negmorul,c.cnstnum,c.cnstpart,b.gntnum,a.negmo FROM cnstpmast c,cnstpart5 b,gnt a,gnt v WHERE a.negptr=v.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND b.gntnum=a.gntnum AND c.negmorul>'' '' AND a.negmo>'' '' INTO CURSOR gntnegmorul_mood
*1366
*negmorul distribution
SELECT negmorul,count(*),ROUND(count(*)/13.66,0) as ptc,sum(iif(mood=''I'' AND negmo=''O'' OR mood<>''I'' AND negmo=''M'',1,0)) as cntrul1,count(distinct STR(cnstnum,5)+cnstpart) as dcnt_cnstpart FROM gntnegmorul_mood GROUP BY negmorul INTO CURSOR negmorul_distrib

SELECT a.negmo,v.mood,c.* from cnstpmast c,cnstpart5 b,gnt a,gnt v WHERE c.negmorul$''OMF'' and v.gntnum=a.negptr AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND a.gntnum=b.gntnum AND (a.negmo=''O'' AND v.mood<>''I'' OR a.negmo=''M'' AND v.mood=''I'') INTO CURSOR temp31
*78/72
SELECT cnstnum,cnstpart,count(*) FROM temp31 GROUP BY cnstnum,cnstpart INTO CURSOR temp32
*17/12
SELECT a.cnstnum,a.cnstpart,count(*) FROM cnstpart5 a,temp32 b WHERE a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart GROUP BY a.cnstnum,a.cnstpart INTO CURSOR temp33
*17/12
SELECT a.*,b.cnt,ROUND(100*a.cnt/b.cnt,0) as pct,c.negmorul FROM temp32 a,temp33 b,cnstpmast c WHERE a.cnstnum=c.cnstnum and a.cnstpart=c.cnstpart and a.cnstnum=b.cnstnum and a.cnstpart=b.cnstpart INTO CURSOR temp34
*17/12

Of the 17 irregular parts about 5 are suspicious. I eliminated them

10M 1/41
61M OU MJ subjunctive
69F 2/7
73F 1/10
73f 1/3
74M 1/5
76F 1/46 
The entire category of follower appears to be completely flimsy. I eliminated it 4Jul17

SELECT * from gnt WHERE negptr>0 OR periodcmpl=''P'' AND negmo>'' ''
1156

So about 6% of negatives go by fixed rules M/O.
22 (about 2% of the regular negative rules are exceptional.
44 (about 4% of the negatives have second matrix cue verbs.

*sqlnum=783
sele distinct b.gntnum from gnt a,gnt b,cnstpart5 c,cnstpmast d where a.gntnum=b.negptr AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul=''1'' AND NOT b.negmo+a.mood$''OI,MS,MO,MM,MP,MN'' and not b.gntnum in (sele x.gntnum from cnstpart5 x,cnstpmast y where x.cnstnum=y.cnstnum and x.cnstpart=y.cnstpart and y.negmorul$''OMF'') into cursor (into1)
', False);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1802, 679, N'This error indicates that some cnstpmast.negmorul is fixed at negmorul=O/M when it does not need to be fixed (could float as negmorul=1)
The coding policy is to make the negmorul=1 for a negative part if possible and only default to a fixed negmorul=O/M if negmorul=1 does not always qualify and if the negmorul=O/M is absolute.
Even if the negmorul=O/M is absolute, that is not sufficient for the fixed rule because gemera; negmorul is default.


*previous sql before 26Nov17 when primcnst was removed
SELECT a.* from cnstpmast a WHERE a.negmorul$''OM'' AND NOT exist (sele h.gntnum FROM cnstpart5 b,gnt c,gnt h WHERE a.cnstnum=b.cnstnum  AND b.gntnum=c.gntnum AND a.negmorul=c.negmo AND h.gntnum=c.negptr AND (not h.class$''fnp'' OR NOT h.mood+c.negmo$''IO,SM,MM,OM,PM,NM''))  into cursor (into1)

SELECT a.negmorul,b.primcnst,count(*),MIN(b.cnstnum),MAX(b.cnstnum) FROM gnt c,cnstpart5 b,cnstpmast a WHERE a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart AND b.gntnum=c.gntnum AND c.negmo>'' '' GROUP BY a.negmorul,b.primcnst into cursor negmorul_distrib

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1804, 680, N'This error indicates that some cnstnum in the main partition (cnstoutlin.cnstrow=112) lacks a negative contrary to the purpose of cnstoutlin.
	
Previous sqlnum=1804
SELECT * from cnstmast WHERE cnstnum in (sele cnstnum FROM cnstrow_cnstnum WHERE cnstrow=112) AND NOT cnstnum in (sele cnstnum FROM cnstoutlin WHERE primcnt>0) into cursor (into1)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (176, 1924, 681, N'25Mar19
Negative coding policy (codpol is integrated with rrepder)
	1 negmo>'' '' (lexical negative) has grel=NEG if and only if lxcat=B/C and dfunc=B (see  negative_grel_by_dfunc_lxcat below)
	2 grel=NEG has report=NEGP, NEGJ, NEGB for head lxcat=P, J, BC respectively, but head lxcat=V has 3 reports: NEG, QNEG, NEGF 
		(grel=NEG itself is not head specified but its report must be specific) (see report_distrib_of_grel_neg below)
		3 NEG is the default for lxcat=B/C and dfunc=B and head lxcat=V
		4 QNEG is for interrog=Ii
		5 NEGF is for whole-structure (gnt.intimlev=W) negative OU preceding WS/KAQWS/KAQO (approximately lexeme.wstyp=W)

This error indicates that the negative with grel=NEG to a verb
	1 has negmo=O
	2 stands immediately before WS/KAQWS/KAQO
	but is not coded as NEGF (with intimlev=W) as per negative coding policy 5 above.


SELECT dfunc,grel,COUNT(*),lxcat FROM gnt WHERE negmo>'' '' AND hdptr>0 GROUP BY dfunc,grel,lxcat INTO CURSOR negative_grel_by_dfunc_lxcat

SELECT b.report,a.lxcat,b.interrog,COUNT(*),MIN(a.class),MAX(a.class),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b ;
	WHERE a.gntnum=b.hdptr AND b.grel=''NEG '' GROUP BY b.interrog,a.lxcat,b.report into cursor report_distrib_of_grel_neg
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (177, 892, 682, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (179, 1510, 683, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (180, 892, 684, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (183, 860, 685, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (185, 570, 686, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (186, 576, 687, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (187, 577, 688, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (188, 860, 689, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (189, 1518, 690, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (190, 1519, 691, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (191, 1533, 692, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (192, 1534, 693, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (192, 1708, 694, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (193, 390, 695, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (195, 1334, 696, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (197, 568, 697, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (198, 618, 698, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (199, 618, 699, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (202, 1304, 700, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (202, 1488, 701, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (204, 1515, 702, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (204, 1516, 703, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 971, 704, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 972, 705, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 973, 706, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 974, 707, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 975, 708, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 976, 709, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 977, 710, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (207, 978, 711, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (209, 1536, 712, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (209, 1538, 713, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (210, 1306, 714, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (212, 570, 715, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (213, 572, 716, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (214, 576, 717, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (215, 577, 718, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (216, 616, 719, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (217, 859, 720, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (218, 867, 721, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (219, 975, 722, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (220, 977, 723, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (221, 1293, 724, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (222, 1519, 725, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (223, 1537, 726, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (226, 1707, 727, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (228, 595, 728, NULL, NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (245, 1529, 729, N'This error means that the codpolnum.validate claims that it is validated by an sqlnum, but there is no sqlnum or no codpolsqlnum trail to one.

*previous sql  before 25Apr16
sele * from codpol where codpolnum>0 AND EMPTY(nosqlnum) AND NOT codpolnum in (sele codpolnum FROM CODPOLSQLNUM   ) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (245, 1715, 730, N'This error means that the code policy-sqlnum xref (codpolsqlnum) contains a coding policy number (codpolnum) that is not in the master (codpol).

This may mean that the sqlnum has been changed or deleted. If so, find the new sqlnum and replace it in codsqlnum.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (245, 1716, 731, N'This error means that the code policy outline (codpoloutlin) contains a coding policy number (codpolnum) that is not in the master (codpol).

Fix: add the codpolnum to the master codpol.dbf and either make codpol.nosqlnum=N if it is a non-inforcable general policy or if the enforcement involves more than one SQL,
or add the codpolnum row(s) to the yoke table codpolsqlnum with the enforcing sqlnum.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (245, 1901, 732, N'15Jan19
Codpoloutlin.dbf, a user interface search feature of GNT GC, is a work in progress, dependent on codpolhier.
Many policies in syntxsql.dbf have not been coded at all, and half of the identified policies in codpol have not been classified in codpolhier/codpoloutlin.dbf.

This error indicates that a coding policy has been entered in codpol but not entered in the outline for search and classification.
There is no constraint to identify policies in syntxsql that have not been coded in codpol.dbf,
	although a search of syntxsql.comment for ''policy'' would help identify that lack when coordinated with codpolsqlnum,
	which, unfortunately, is also quite incomplete.
This sqlnum=1901 was triggered when entering codpolnum=169', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (245, 1910, 733, N'23Jan19 descrmemo is the bare description (long label) but comment is the detailed description of the policy.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (245, 1933, 734, N'*The intent of the codpol system is to have every sqlnum included in codpolsqlnum,
*	categorizing the sqlnum meaningfully under the coding policy outline.
*Currently, 4Apr19', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1506, 735, N'This error indicates that some filnam lacks a 1-col UK  in ukcolnam (ukcolnam.basicuk>'' '' and ukcolnam.compord=0 and uk.where=empty)

A 1-col unique key (UK) is a column in a table with unique values per row. 
	It is marked fcolnam.filuk=P (primary) if ukcolnam.uknum=1 or filuk=U (secondary) if uknum>0 or vvtype=R (reusable)
	All filuk=P/U are 1-col UK.
If the 1-col UK is not reusable (vvtype=R, in more than one table with uncoordinated values), it is in the ukcolnam with compord=0 and ukwhere=blank.
	SELECT * from fcolnam WHERE filuk$''UP'' AND vvtype<>''R'' AND NOT filnam+colnam in (sele b.filnam+b.colnam FROM uk a,ukcolnam b WHERE a.uknum=b.uknum AND a.filnam=b.filnam AND b.compord=0 AND EMPTY(ukwhere))
	Note that even the reusable 1-col UK are unconditional on the whole table and have unique values. They are just selfevident and not recorded in fcolnam.
	
Basic keys are a subset of 1-col non-reusable UK. They are less than 27 bytes and not coltyp2=DM%2. And there is exactly one for every file.


If the source 1-col
This is constraint verifies first a necessary condition (requirement, licensing) for the filnam (it must have at least one basic key, i.e. basicuk>'' '')
And second it is a necessary condition for the basic key (it must have 1-col, i.e. compord=0, and no conditions, i.e. ukwhere=blank).
In other words, this requires that basicuk in fact be on a unique key of the whole table.

SELECT b.basicuk,f.filuk ,count(*),b.compord,MIN(b.uknum),MAX(b.uknum),MAX(u.ukwhere),f.vvtype,MIN(f.colnam+f.filnam),MAX(f.colnam+f.filnam),MIN(u.import) FROM ukcolnam b,fcolnam f,uk u WHERE u.filnam=b.filnam AND u.uknum=b.uknum AND b.colnam=f.colnam AND b.filnam=f.filnam AND NOT EMPTY(b.basicuk) GROUP BY b.basicuk,b.compord,f.filuk,f.vvtype
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1507, 736, N'This error indicates that a file has more than one basic key (basicuk>'' '') in ukcolnam.

This constraint (sqlnum=1507) is a necessary condition for filnam.
There can be at most one basicuk per filnam.
Together with sqlnum=1506 this requires that each filnam must have one and only one basic UK.

Note that these two constraints are not a constraint on the key itslef since a column may be the basic UK on two different tables.
SELECT colnam FROM ukcolnam WHERE basicuk>'' ''GROUP BY colnam HAVING count(*)>1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1508, 737, N'This error indicates that the code ukcolnam.pruk1=s is coded even though this colnam occurs in more than one file.
Usually basicuk=b are special primary 1-col UK named PRK1xxxx that occur in only one table (see fcolnam).
Fix: change pruk1=B.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1550, 738, N'This error indicates that a basic UK has length greater than 26, contrary to policy (It is not basic).
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1551, 739, N'this error indicates that some file lacks a basic UK with colwin<=26', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1585, 740, N'This error sqlnum=1585 is the con of 1508. It indicates that basicuk might have been correctly identified as a basic UK,
	but the type of basic UK was incorrectly identified as multi-table (basicuk=B) instead of 1-table (basicuk=b).

basicuk=b is important since if a row is added or deleted and the key gets out of sorts, it can be regenerated at least from the recno()
	since it is in isolation and does not need to be spread to any foreign key and kept synchronized.
	
An alternate sql to this one is:
SELECT a.* from ukcolnam a,fcolnam b WHERE a.filnam=b.filnam AND a.colnam=b.colnam AND a.basicuk=''B'' AND b.vvtype=''U''
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1811, 741, N'This error means that a basic UK in ukcolnam (ukcolnam.basicuk=B/b) is not even marked as a UK in fcolnam.dbf (filuk=P/U).

basicuk and filuk indicate UK as file attributes. vvtype indicate parent-child valid value source including UK as system-wide column attributes.
basicuk and filuk do not indicate whether the table on which the column is UK is the valid value source for the values of this colnam.

fcolnum is basicuk for 6 files; fcolnum is filuk for 6 files.
SELECT colnam,count(*) FROM fcolnam WHERE filuk$''PU'' GROUP BY colnam HAVING count(*)>1 INTO CURSOR multifiluk
SELECT colnam,count(*) FROM ukcolnam WHERE basicuk>'' '' GROUP BY colnam HAVING count(*)>1 INTO CURSOR multibasicuk
However the 441 columns with vvtype=PSU each have only one valid value source file.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1819, 742, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1834, 743, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (248, 1836, 744, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 870, 745, N'This error means that either the value of clitic is missing for original words,
	or the value is N and the word is in the clitics table.
Since clitic is populated by accrul.prg using clitics.dbf,
	this means that clitics.dbf and gnt.dbf resulting from accrul.prg are out of sync.
The first thing to try is rerun accrul.prg to see if it fixes sqlnum=870.
If not then the program must be adjusted (possibly to some new condition).

Formersqlprior to 15Apr18 when mword was normalized from gnt to parsedinfl
sele * from gnt where class>'' '' AND clitic='' '' and ellips='' '' and tgntnum=0 OR clitic=''N'' AND lemma+mstword in (sele lemma+mstword FROM clitics) into cursor (into1)
former sql prior to 29Mar13 when the definition of clitic was simplified
sele * from gnt where class>'' '' AND clitic='' '' OR clitic=''N'' AND stword in (sele stword FROM clitics WHERE EMPTY(ncstword)) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 871, 746, N'This error means that the word has clitic=EIP but the lemma+stword is not licenced by clitics.dbf
see sqlnum=1352

*former sql before 15Apr18 when mword was normalized from gnt to parsedinfl
sele * from gnt where clitic$''IEP'' AND NOT lemma+mstword in (sele lemma+mstword FROM clitics) into cursor (into1)

*sqlnum prior to 29Mar13 when the clitic system was greatly simplified.
sele * from gnt a,clitics b where a.stword=b.stword AND a.clitic<>b.clitic AND NOT (a.clitic=''N'' AND NOT EMPTY(b.ncstword)) into cursor temp1

This error means that the standardized inflection of this occurrence (gnt.stword) is in the clitic.dbf
	but gnt.clitic <> clitics.clitic (P=proclitic or E=enclitic)
	or gnt.clitic = N (nonclitic) but it is not one of the five clitic inflections that permit nonclitic variants (clitic.ncstword>'' '').

The 5 are ESTIN, OU, SE, SOI, SOU.
sele a.* from gnt a,parsedinfl p where a.uk1pi=p.uk1pi and a.clitic$''IEP'' AND NOT p.lemma+p.mstword in (sele lemma+mstword FROM clitics) into cursor (into1)', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 953, 747, N'gnt.ntword+stword for class=P occur in prefix.dbf as lxprefix+sprefix where preftyp=P.
If this error occurs, some anauthorized combination of contextual and standardized preposition has been added to gnt or removed from prefix.dbf. 
sprep is the standardized form used to compare prepositional prefixes in compounds with stand-alone prepositions in a sentence.

*15Apr11 sqlnum=953 replaces sqlnum=920 which was en force when sprep still resided on gnt.dbf (redundantly)


*5Jun13 the previous sql below was replaced when sprep was normalized from prefixes to slxprefix
sele * from gnt where class=''P'' AND NOT LEFT(ntword,12)+LEFT(stword,4)IN (sele lxprefix+sprep FROM prefixes WHERE preftyp=''P'') into cursor temp1

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1266, 748, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1267, 749, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1352, 750, N'This error means that some lemma+stword is marked with gnt.clitic=E/P (by accrul.prg), but it now no longer matches the licensing master clitics.dbf.

This is a supplement to sqlnum=871', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1354, 751, N'This normalization error means that a filnam has a colnam where filnam=colnam, but colnam is not a 1-column UK of filnam.
Now if filnam=colnam, it can safely be assumed that colnam is a 1-column prime key of filnam unless.

On 15May13 this additinal requirement was added to normalization.
the following columns failed this test:
CNSTRULE,DEFINITION, BACK, WSTAT, TERM COL5VALN1, KERNEL, FKEYSQL, LEMMA2, PREFIX, REPDAT, TOCPRG, TOCDIM, POSITIVE, ACCLEMMA
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1362, 752, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1384, 753, N'This error indicates that the three conditions for uksourc are present but the ukcolnam row is not marked as uksourc in 

Note that vvuk/uksourc is for vvtype=PSTU, but vvsourcfil is also for vvtype=QO, although these are not in ukcolnam and so don''t have uksourc.

*previous sql
sele * from fcolnam where vvtype$''PUupQ'' AND NOT filnam+colnam in (sele filnam+colnam FROM ukcolnam where compord=0) into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1385, 754, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1505, 755, N'This error means that some PUK in fkey1col is not actually the 1-col UK of fkey1col.pfilnam as required.
The error should not occur since fkey1col is programmatically generated, but the generation conditions could change later.
The fix is to rerun the generation of fkey1col.dbf from filnam.dbf where filnam=''FKEY1COO''
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1506, 756, N'This error indicates that some filnam lacks a 1-col UK  in ukcolnam (ukcolnam.basicuk>'' '' and ukcolnam.compord=0 and uk.where=empty)

A 1-col unique key (UK) is a column in a table with unique values per row. 
	It is marked fcolnam.filuk=P (primary) if ukcolnam.uknum=1 or filuk=U (secondary) if uknum>0 or vvtype=R (reusable)
	All filuk=P/U are 1-col UK.
If the 1-col UK is not reusable (vvtype=R, in more than one table with uncoordinated values), it is in the ukcolnam with compord=0 and ukwhere=blank.
	SELECT * from fcolnam WHERE filuk$''UP'' AND vvtype<>''R'' AND NOT filnam+colnam in (sele b.filnam+b.colnam FROM uk a,ukcolnam b WHERE a.uknum=b.uknum AND a.filnam=b.filnam AND b.compord=0 AND EMPTY(ukwhere))
	Note that even the reusable 1-col UK are unconditional on the whole table and have unique values. They are just selfevident and not recorded in fcolnam.
	
Basic keys are a subset of 1-col non-reusable UK. They are less than 27 bytes and not coltyp2=DM%2. And there is exactly one for every file.


If the source 1-col
This is constraint verifies first a necessary condition (requirement, licensing) for the filnam (it must have at least one basic key, i.e. basicuk>'' '')
And second it is a necessary condition for the basic key (it must have 1-col, i.e. compord=0, and no conditions, i.e. ukwhere=blank).
In other words, this requires that basicuk in fact be on a unique key of the whole table.

SELECT b.basicuk,f.filuk ,count(*),b.compord,MIN(b.uknum),MAX(b.uknum),MAX(u.ukwhere),f.vvtype,MIN(f.colnam+f.filnam),MAX(f.colnam+f.filnam),MIN(u.import) FROM ukcolnam b,fcolnam f,uk u WHERE u.filnam=b.filnam AND u.uknum=b.uknum AND b.colnam=f.colnam AND b.filnam=f.filnam AND NOT EMPTY(b.basicuk) GROUP BY b.basicuk,b.compord,f.filuk,f.vvtype
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1507, 757, N'This error indicates that a file has more than one basic key (basicuk>'' '') in ukcolnam.

This constraint (sqlnum=1507) is a necessary condition for filnam.
There can be at most one basicuk per filnam.
Together with sqlnum=1506 this requires that each filnam must have one and only one basic UK.

Note that these two constraints are not a constraint on the key itslef since a column may be the basic UK on two different tables.
SELECT colnam FROM ukcolnam WHERE basicuk>'' ''GROUP BY colnam HAVING count(*)>1
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1508, 758, N'This error indicates that the code ukcolnam.pruk1=s is coded even though this colnam occurs in more than one file.
Usually basicuk=b are special primary 1-col UK named PRK1xxxx that occur in only one table (see fcolnam).
Fix: change pruk1=B.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1520, 759, N'sqlnum=1520 is redundant with sqlnum=1379 and 1387
10Nov14
Note that vvuk/uksourc is for vvtype=PSTU, but vvsourcfil is also for vvtype=QO, although these are not in ukcolnam and so don''t have uksourc.

converse=1384,1520
25Jun15 uksourc was made independent of vvtype/vvfcoltype and made mechanically dependent on 
	vvmflnam
	compord>0
	uk.import>20
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1550, 760, N'This error indicates that a basic UK has length greater than 26, contrary to policy (It is not basic).
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1551, 761, N'this error indicates that some file lacks a basic UK with colwin<=26', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1585, 762, N'This error sqlnum=1585 is the converse of 1508. It indicates that basicuk might have been correctly identified as a basic UK,
	but the type of basic UK was incorrectly identified as multi-table (basicuk=B) instead of 1-table (basicuk=b).

basicuk=b is important since if a row is added or deleted and the key gets out of sorts, it can be regenerated at least from the recno()
	since it is in isolation and does not need to be spread to any foreign key and kept synchronized.
	
An alternate sql to this one is:
SELECT a.* from ukcolnam a,fcolnam b WHERE a.filnam=b.filnam AND a.colnam=b.colnam AND a.basicuk=''B'' AND b.vvtype=''U''
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1586, 763, N'This error indicates that the table is called a master in filnam.descr but does not meet the qualificaitions:
1-col primary key with colnam=filnam

A master is a table whose 1-col primary key has colnam=filnam (vvtype=P/U depending on whether it is a parent)

There are 171 masters, but only 61 bear the title MASTER in the label (filnam.descr).
SELECT f.vvtype,f.filuk,u.* from ukcolnam u,fcolnam f WHERE f.filnam=u.filnam AND f.colnam=u.colnam AND u.uknum=1 AND u.compord=0 AND u.filnam=u.colnam INTO CURSOR masters

Masters are either a subset of prime ((parents) or of 1-table (no children) vvtype=P/S
SELECT vvtype,filuk,count(*),MIN(colnam+filnam) FROM masters GROUP BY vvtype,filuk


Other tables that are like masters but do not fit exactly, for example having m-col primary key, may be called source file but not master.
A master is not necessarily a parent, but it must be a source
SELECT * from filnam WHERE ''master''$descr AND NOT ''not master''$descr AND NOT filnam in (sele vvsourcfil FROM colnam)

61 of the masters actually have the word master in the label (but this makes no difference in classification).
SELECT f.vvtype,f.filuk,u.* from ukcolnam u,fcolnam f WHERE f.filnam=u.filnam AND f.colnam=u.colnam AND u.uknum=1 AND u.compord=0 AND u.filnam=u.colnam AND u.filnam in (sele filnam FROM filnam WHERE ''master''$descr) INTO CURSOR masters_in_name
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1730, 764, N'This error indicates that fcolnam.filuk=S but the filnam-colnam lacks a conditional 1-col UK (uk.ukwhere>'' ''), which is the definitional meaning of filuk=S
	namely that "unique single-column key on a subset (conditional) on this particular file".

see ', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1746, 765, N'Osrc is a visual column for the human to verify the source word and normally contains the mstword  of the source.
However, if the anaphor and source lemmas are the same (copies) then there is no need to repeat it.
If the oscr=6/9 then the osrc is impersonal.

If osrcptr>9 (if it is specific)
	if empty(osrc)
		then a.lemma=b.lemma
	if not empty(osrc)
		then a.mstword=b.osrc
This error indicates that osrc has been populated with some word/contents that does not meet either of  these conditions.
Referencing 9Apr17

*sql before 29Apr18 when mstword was normalized from gnt to parsedinfl.
sele b.* from gnt b LEFT OUTER join gnt a on a.gntnum=b.osrcptr AND (a.lemma=b.lemma and EMPTY(b.osrc) or a.mstword=b.osrc) where b.osrcptr>9 AND ISNULL(a.gntnum) into cursor (into1)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1757, 766, N'This error indicates that some conjugational attribute is put on a nonverb or that some verb lacks a conjugational attribute.
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1786, 767, N'Parents of dualfkey are fkey1col and dualuk. The same parent  ukcolnam.uk1ukcoln is parent of both of those parents (grandparent of dualfkey).
This error indicates that the ukcolnam grandparent ancestry by the two different lines back from dualfkey is different whereas it must be the same.
This SQL is presumably mere documentation since the table is autogenerated programmatically (hopefilly without possibility of error) by dualfkey.prg.
This duplication (3 grandparents of dualfkey instead of 4) is not incest; it is simply a requirement to show all the true parent-child relations in fkey1col.
See comment under filnam.filnam=DUALFKEY.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1807, 768, N'3Dec17 This error indicates that a filnam-colnam is a conditional (uk.ukwhere>'' '') 1-col (ukcolnam.compord=0) UK (in uk/ukcolnam) and is not a table UK (fcolnam.filuk=P/U) so it meets the definition of a subset UK but is not so coded (fcolnam.filuk=S) but instead is mistakenly coded as fcolnam.filuk=N (not a full or subset UK on this file).
sqlnum=1807 is a complement of sqlnum=1730 in defining the concept of fcolnam.filuk=S.
Either a concept/attribute like subset UK (filuk=S) should be fully defined operationally and enforced programmatically (if and only if) or it should not be introduced into the system at all.

The big UK picutre (fcolnam.filuk) is that either a column in fcolnam is a UK (filuk=P/U) or it is not (filuk=S/N), but even a UK on a defined (ukwhere>'' '') subset is significant and should be noted/coded; in a fully normalized system it might be UK of its own table.

The bigger picture (vvtype) for colnam goes beyond the file level to the multi-table system level. 1.) With vvtype some UKs (vvtype=P/S/U) are parents (vvtype=P/S) (and some subset parent UKs are parents, vvtype=T), and some non-UKs are parents (vvtype=Q, source). 2.) Some colnam are children of parents (vvtype=p/s/t/q) and others otherwise sourced (vvtype=C/O/N). 3.) Finally, reusable colnam (vvtype=R) are non-parent and non-children colnam used in more than one table but with uncoordinated values. Many reusable colnam are UK or subset UK on their files and even PK. Of course many UKs are multi-column, but GC requires every table to have a 1-column basic UK equivalent for every multicolumn UK (see fkey1col.dbf).

There are 6 reusable UK colnam in over 200 tables: UK DESCR,DESCRIP,ROWORD,ROWORD3,ORDFACTOR,SUBGNTNUM
sele c.colnam,count(*),coltyp,c.coltyp2,f.filuk from colnam c LEFT OUTER JOIN fcolnam f ON f.colnam=c.colnam AND f.filuk$''PUS'' where f.vvtype=''R'' group by c.colnam,c.coltyp2,coltyp,f.filuk into cursor reusable_uk
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1808, 769, N'This error indicates that some table lacks a single-column UK, contrary to inviolable GC system policy.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1811, 770, N'This error means that a basic UK in ukcolnam (ukcolnam.basicuk=B/b) is not even marked as a UK in fcolnam.dbf (filuk=P/U).

basicuk and filuk indicate UK as file attributes. vvtype indicate parent-child valid value source including UK as system-wide column attributes.
basicuk and filuk do not indicate whether the table on which the column is UK is the valid value source for the values of this colnam.

fcolnum is basicuk for 6 files; fcolnum is filuk for 6 files.
SELECT colnam,count(*) FROM fcolnam WHERE filuk$''PU'' GROUP BY colnam HAVING count(*)>1 INTO CURSOR multifiluk
SELECT colnam,count(*) FROM ukcolnam WHERE basicuk>'' '' GROUP BY colnam HAVING count(*)>1 INTO CURSOR multibasicuk
However the 441 columns with vvtype=PSU each have only one valid value source file.', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1827, 771, N'This error indicates that some unconditional compound UK (uk.cnt>1 and empty(uk.ukwhere)) is missing from dualuk.dbf with its corresponding basic UK, contrary to RDB UK policy (see syntxovervw, not in coding policy codpol.dbf).

Warning: conditional rows of dualuk and dualfkey are deceptive and should be avoided or eliminated. (They might be valid in some cases.)
5Aug18 This constraint sqlnum=1827 wants to guarantee that conditional subsets in UK are all in dualuk.dbf. However, I am having serious doubts about the validity or utility of (reason/justification for) even putting the non-empty UKWHERE rows in dualuk.dbf and dualfkey.dbf in the first place at all.
Consider the parent-child relation between ukcolnam and dualuk on 1-col UK uk1ukcoln (UK of ukcolnam) 
	and on the parent conditional m-col UK filnam-colnam with the ukwhere condition (UKNUM=1).
This is frankly a trivial parent subset parent file that lacks fullness to actually be a valid parent to dualuk on filnam-colnam as shown by connon sense and by dualfkey2.prg once the ukwhere condition was incorporated into the test sql in tempdbf1.fo2sql.
filnam.comment under dualuk lacks any such justification, and so does colnam.colnam=UKWHERE, or fcolnam.
dualuk has size 254 and dualfkey has 162,
but without the conditional rows dualuk has 207 and dualfkey has 130.
I think that the problem with including conditionals in the duals is that the condition appears to apply to the parent but also applies to the child file in some unspecified way thereby destroying the generality of the parent-child relation.
 
 It is true that conditional parent keys are sometimes valid anyway because the conditions do not happen to interfere with the parent-child scope.
 An example is the condition cnt>0 on PARSEDINFL uknum=26 when serving as parent to GNT without the lexart column. However, these are trivial and the loss of them is trivial.



', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1832, 772, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1833, 773, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1835, 774, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (250, 1839, 775, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (251, 1504, 776, N'This error indicates that this fcolnam.filnam+colnam has vvparent=P (meaning that this column is a 1-col UK in this file, which contains all its valid values that other tables containing this column must match) so that the filnam-colnam has ukcolnam.compord=0, and that child tables with this FK exist
	and thus meets the required conditions to be in fkey1col,
	but is not in there yet.
Fix: put it in (probably by rerunning uk) or remove vvparent=P if the table is not a valid parent.

This constraint was added 21Jun14 when fkey1col.dbf was first created in the 1-column foreign key project (eliminating former pcfcolnam/pcfpair)


a=ukcolnam with compord=0
b=filnam irrelevant
f=fcolnam with vvtype=PST (uk parent)

sele a.* from ukcolnam a,filnam b,fcolnam f ;
	where a.filnam=f.filnam AND a.colnam=f.colnam AND a.filnam=b.filnam AND compord=0 AND f.vvtype$''PST'' ;
	AND NOT a.uk1ukcoln in (sele uk1ukcoln FROM fkey1col) into cursor (into1)

*former sql before 13July18 adding the one exception.
sele a.* from ukcolnam a,filnam b,fcolnam f where a.filnam=f.filnam AND a.colnam=f.colnam AND a.filnam=b.filnam AND compord=0 AND f.vvtype$''PST'' AND NOT a.uk1ukcoln in (sele uk1ukcoln FROM fkey1col) into cursor (into1)

There is one exception where a valid parent with vvtype=PST is not in fkey1col.dbf: RTREEHIER.RTREENUM2.
Although this is actually a legitimate parent of RTREEOUTLIN.RTREENUM2, 
	that child-parent relation is overwridden by the direct alias child-grandparent relation
	RTREEOUTLIN-RTREE  and thus does is unnecessary and does not appear.
	', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (251, 1505, 777, N'This error means that some PUK in fkey1col is not actually the 1-col UK of fkey1col.pfilnam as required.
The error should not occur since fkey1col is programmatically generated, but the generation conditions could change later.
The fix is to rerun the generation of fkey1col.dbf from filnam.dbf where filnam=''FKEY1COO''
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (251, 1556, 778, N'This error indicates that a valid value parent (vvparent=P/p) but the filnam+colnam is not in fkey1col.

Theoretically fkey1col is created from vvparent=P/p and this error can''t occur.


former sql prior to 13Jul18 
sele * from fcolnam where vvtype$''PST'' AND NOT filnam+colnam in (sele pfilnam+puk FROM fkey1col) into cursor (into1)

RTREENUM2
There is one exception where a valid parent with vvtype=PST is not in fkey1col.dbf: RTREEHIER.RTREENUM2.
Although this is actually a legitimate parent of RTREEOUTLIN.RTREENUM2, 
	that child-parent relation is overwridden by the direct alias child-grandparent relation
	RTREEOUTLIN-RTREE  and thus does is unnecessary and does not appear.
	', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (251, 1744, 779, N'This error means that anclin.desfilnam does not equal the fkey1fil.filnam pointed to by the first ancpair of anclins for that ancestral line.
The normal problem is that fkey1col has changed (it is automatically recreated in uk.prg), but anclin.dbf is out of date and anclins.prg needs to be rerun.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (251, 1745, 780, N'This error means that anclin.ancfilnam does not equal the fkey1col.pfilnam pointed to by the last ancpair of anclins for that ancestral line.
The normal problem is that fkey1col has changed (it is automatically recreated in uk.prg), but anclin.dbf is out of date and anclins.prg needs to be rerun.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (251, 1786, 781, N'Parents of dualfkey are fkey1col and dualuk. The same parent  ukcolnam.uk1ukcoln is parent of both of those parents (grandparent of dualfkey).
This error indicates that the ukcolnam grandparent ancestry by the two different lines back from dualfkey is different whereas it must be the same.
This SQL is presumably mere documentation since the table is autogenerated programmatically (hopefilly without possibility of error) by dualfkey.prg.
This duplication (3 grandparents of dualfkey instead of 4) is not incest; it is simply a requirement to show all the true parent-child relations in fkey1col.
See comment under filnam.filnam=DUALFKEY.
', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1264, 782, N'former sql before fcolnam.vvtype was reintroduced 22Jun15
sele * from colnam where right(vvfcoltype,2)$''1K,1k'' AND NOT colnam in  (sele a.colnam FROM ukcolnam a,uk b WHERE a.filnam=b.filnam and a.uknum=1 and compord=0 AND b.uknum=1 AND EMPTY(ukwhere)) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1265, 783, N'Necessary and sufficient condition for prime key (vvtype=P)
This error indicates that the the column identified as a prime key (vvtype=P) lacks the conditions in colnam/ukcolnam or vice versa.


A primary key is one with ukcoltype.uknum=1, which may be multicolumn.
But a prime key is one that has (colnam a,fcolnam b,ukcolnam u)
	1.	u.compord=0 (1-column UK/SubsetKey)
	2.	has a same-name child
	3.	is a valid value source a.vvsourcfil=b.filnam
	4.	primary u.uknum=1 (which implies 4. ukwhere='''' and 6. uk.import>20)


	
Anything that has these conditions must be fcoltype=1K/1K.
Any colnam that lacks these conditions must not have fcoltype=1K/1K.
If it has a UK with compord=0 and lacks any of these conditions then it is  fcoltype=UK/uk/SB

former sql before 22Jun15
sele b.* from colnam a INNER JOIN fcolnam b ON a.colnam=b.colnam AND a.vvsourcfil=b.filnam LEFT OUTER JOIN ukcolnam u ON a.colnam=u.colnam AND b.filnam=u.filnam AND u.uknum=1 AND u.compord=0 where ISNULL(u.colnam) AND RIGHT(b.vvfcoltype,2)$''1K,1k'' OR NOT ISNULL(u.colnam) AND NOT RIGHT(b.vvfcoltype,2)$''1K,1k'' into cursor temp1

former sql before 10Jun15
sele * from colnam where not right(vvfcoltype,2)$''1K,1K'' AND colnam in  (sele a.colnam FROM ukcolnam a,uk b WHERE a.filnam=b.filnam and a.uknum=1 and compord=0 AND b.uknum=1 AND EMPTY(ukwhere)) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1268, 784, N'*previous sql under the old vvtype prior to 22Jun15:
sele b.* from fcolnam b inner join vvfcoltype x on b.vvfcoltype=x.vvfcoltype AND x.vvfcoltype<>x.vvfcoltypp LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND f.vvfcoltype=x.vvfcoltypp where ISNULL(f.colnam) into cursor temp1


This important error indicates that this fcolnam.filnam-colnam is a one of the three fcoltype=FK foreign keys (FK,FKS,FK1, i.e. that fcoltype.fcoltype<>coltype (the parent)),
	but that there is no other matching parent colnam in fcolnam with a parent fcoltype (fcoltype.coltype=1KP,ORS,UKP)






previous sql before 10Jun15 when attributes were transferred down from vvtype/fcoltype to vvfcoltype.
sele b.* from fcolnam b inner join vvfcoltype x on b.vvfcoltype=x.vvfcoltype INNER JOIN fcoltype a ON x.fcoltype=a.fcoltype AND a.coltype<>a.fcoltype LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND right(f.vvfcoltype,3)=a.coltype where ISNULL(f.colnam) into cursor temp1







*SELECT b.* from fcolnam b INNER JOIN vvfcoltype x on b.vvfcoltype=x.vvfcoltype INNER JOIN fcoltype a ON x.fcoltype=a.fcoltype AND a.coltype<>a.fcoltype LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND right(f.vvfcoltype,3)=a.coltype where ISNULL(f.colnam) into cursor temp1

sele b.* from fcolnam b inner join vvfcoltype x on b.vvfcoltype=x.vvfcoltype INNER JOIN fcoltype a ON x.fcoltype=a.fcoltype AND a.coltype<>a.fcoltype LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND right(f.vvfcoltype,3)=a.coltype where ISNULL(f.colnam) into cursor temp1

sele a.* from fcolnam a,fcolnam b,vvfcoltype v where a.colnam=b.colnam AND b.vvfcoltype=v.vvfcoltype AND a.vvfcoltype<>b.vvfcoltype AND v.vvfcoltype<>v.vvfcoltypp AND v.vvfcoltypp<>a.vvfcoltype into cursor temp1

*alternate SQL''s
*sele b.* from fcolnam b LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam and RIGHT(f.vvfcoltype,3)$''1KP,UKP,ORS'' where SUBSTR(b.vvfcoltype,2,1)=''F'' and ISNULL(f.colnam) into cursor temp1

*SELECT b.* from fcolnam b INNER JOIN vvfcoltype a ON a.vvfcoltype=b.vvfcoltype INNER JOIN fcoltype f ON a.fcoltype=f.fcoltype LEFT OUTER JOIN fcolnam x ON b.colnam=x.colnam AND RIGHT(x.vvfcoltype,3)=f.fcoltype where a.fcoltype=''F'' AND ISNULL(x.colnam)


*sql prior to 7Jun15 when coltype became part of fcoltype
sele * from fcolnam b INNER JOIN fcoltype a ON a.fcoltype=b.fcoltype AND a.coltype<>a.fcoltype LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND f.fcoltype=a.coltype where ISNULL(f.fcoltype) into cursor temp1
*sql prior to 17May13 when colnam was removed from uk.dbf to normalize it.
sele * from colnam where coltype=''FKA'' AND not vvpalias in(sele a.colnam FROM uk a,colnam b WHERE a.colnam=b.colnam and a.cnt=1 and uktyp=''1'' AND EMPTY(a.ukwhere) and b.coltype$''1K ,N  '') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1378, 785, N'This errror indicates that some colnam in fcolnam that is not a valid value source colnam (these colnam have one vvtype for the 1 source and another vvtype for the children),
	nevertheless has two different vvtype contrary to the policy that this is valid only for colnam with no parent or source.
This test tests the 619 1-vvtype colnam from the 1035 colnam in colnam.
The general rule is that all the colnam in fcolnam have only 1 vvtype per colnam, regardless of table, except that the vv sourced child colnam have a single different vvtype for the source  table to distinguish them from the source table they need to validate their values against, which is also indicated in colnam.vvsourcfil+vvmafilnam)

*prior sql before 22Jun15 when vvtype was reintroduced new
sele colnam,count(*) from fcolnam where NOT LEFT(vvfcoltype,1)$''PpQqSs'' group by colnam having count(distinct LEFT(vvfcoltype,1))>1 into cursor temp1


alternate form of the sql
SELECT a.colnam,MIN(vvtype),MAX(vvtype) from fcolnam a,vvfcoltype x WHERE NOT LEFT(a.vvfcoltype,1)$''PpQqSs'' AND a.vvfcoltype=x.vvfcoltype GROUP BY a.colnam HAVING count(distinct x.vvtype)>1


*previous sql
sele colnam,count(*) from fcolnam where vvtype$''P1QqVvUu'' group by colnam having count(*)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1392, 786, N'Here is the converse
SELECT c.* from colnam c INNER JOIN vvfcoltype v ON c.vvfcoltype=v.vvfcoltype AND NOT v.vvparsourc$''PS'';
	left outer join fcolnam f on f.colnam=c.colnam and UPPER(LEFT(f.vvfcoltype,1))$''XYZ'';
	where NOT ISNULL(f.colnam)

former sql before 25Jun15 when vvfcoltype was changed
sele c.* from colnam c INNER JOIN vvfcoltype v ON c.vvfcoltype=v.vvfcoltype AND v.vvparsourc$''PS'' left outer join fcolnam f on f.colnam=c.colnam and UPPER(LEFT(f.vvfcoltype,1))$''XYZ'' where ISNULL(f.colnam) into cursor temp1
	
*former SQL that did not work exactly
sele c.* from colnam c INNER JOIN vvfcoltype v ON v.vvfcoltype=c.vvfcoltype  LEFT OUTER JOIN fcolnam f ON f.colnam=c.colnam AND f.vvfcoltype<>c.vvfcoltype LEFT OUTER JOIN vvfcoltype u ON f.vvfcoltype=u.vvfcoltype where v.vvparsourc$''PS'' AND (ISNULL(u.vvfcoltype) OR NOT ISNULL(u.vvfcoltype) AND (u.vvfcoltypp<>v.vvfcoltype OR u.vvchild<>''V'')) into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1449, 787, N'This is a confusing and unimportant constraint and maybe should be removed 27Jun15

This error indicates that the key column in uk.dbf is single and primary (uknum=1 and cnt=1) (ukwhere=empty follows from uknum=1) 
	in the broad sense for this table (uk.filnam),
	and that the column itself in colnam.dbf also has the conditions for being colnam=prime key in the narrow sense:
		1 not an alias of some other column
		2 not the reusable column names DESCR or GNTNUM2
	but the colnam lacks the required/expected prime key designation (coltype=prime key).

In the broader sense, a non prime key (coltype=N,1KS,FKA,ORS) can also be a prime key for some particular table,
	even though the column itself is not a prime key (
SELECT c.coltype,u.* from uk u,colnam c WHERE u.ukcols=c.colnam AND u.uknum=1 AND u.cnt=1 AND c.coltype<>''1K ''

*former sql before 22Jun15 when new vvfcoltype was introduced
sele u.* from uk u INNER JOIN colnam c ON colnam=LEFT(ukcols,10) AND u.filnam=c.vvsourcfil AND u.cnt=1 AND u.uknum=1 where NOT ''1K''$UPPER(vvfcoltype) into cursor temp1

There are three levels of single-column prime key:
This is the list of columns that are prime keys in the basic sense for some table, but they are not prime keys in the broad sense as a column in itself.
SELECT DISTINCT colnam,coltype from uk u,colnam c WHERE u.ukcols=c.colnam AND u.uknum=1 AND u.cnt=1 AND c.coltype<>''1K '' INTO CURSOR temp1

DESCR N has no valid value complete child file that contains all its values in one table.
GNTNUM2 ORS has no file for which it is a prime key because in GNT it has duplicate blanks for punctuation, and the other table for which it is uknum=1 is incomplete.
STWORD FKA is an alias of infl.MWORD. STWORD is a prime key (uknum=1) of CLITICS, but does not contain all its values.
											STWORD has all of its values in parsedinfl, but they are duplicated and not a prime key. Similar for infl.dbf.
INTOFIL,KGNTNUM,LEMID,LEMMA,PTCMLEMMA,REFID,UTF8M,UTF8P with coltype=1KS are prime keys in the narrow sense for some table.
	and they are even prime keys in the coltype sense, but coltype=1KS, not 1K.  (This is a third sense for single-column prime key).
	All the values of the colnam occur as a prime key in some valid values master table, 
	but this column is an alias of some more basic column, which has other values
Note that coltype=1KS have two valid value validations.
	1 the colnam must be in vvsourcfil (and be a single 1K of it)
	2 the all the values must also occur as alias in vvmafilnam.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1451, 788, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1497, 789, N'*prior sql before 22Jul15 when the new vvfcoltype was introduced
sele * from codes where NOT colnam in (sele colnam FROM colnam WHERE vvfcoltype=''DVL'') into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1501, 790, N'previous sql prior to 22Jun15 when the new vvfcoltype was introduced
sele * from colnam where vvfcoltype in (sele vvfcoltype FROM vvfcoltype WHERE inuk=''I'')AND not vvsourcfil+colnam in (sele filnam+colnam FROM ukcolnam where compord=0) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1502, 791, N'This error means that the maintenance method (SQL) for colnam=UK1 should be in maintuk1 but is missing.
Fix: add the row to maintuk1.dbf
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1504, 792, N'This error indicates that this fcolnam.filnam+colnam has vvparent=P (meaning that this column is a 1-col UK in this file, which contains all its valid values that other tables containing this column must match) so that the filnam-colnam has ukcolnam.compord=0, and that child tables with this FK exist
	and thus meets the required conditions to be in fkey1col,
	but is not in there yet.
Fix: put it in (probably by rerunning uk) or remove vvparent=P if the table is not a valid parent.

This constraint was added 21Jun14 when fkey1col.dbf was first created in the 1-column foreign key project (eliminating former pcfcolnam/pcfpair)


a=ukcolnam with compord=0
b=filnam irrelevant
f=fcolnam with vvtype=PST (uk parent)

sele a.* from ukcolnam a,filnam b,fcolnam f ;
	where a.filnam=f.filnam AND a.colnam=f.colnam AND a.filnam=b.filnam AND compord=0 AND f.vvtype$''PST'' ;
	AND NOT a.uk1ukcoln in (sele uk1ukcoln FROM fkey1col) into cursor (into1)

*former sql before 13July18 adding the one exception.
sele a.* from ukcolnam a,filnam b,fcolnam f where a.filnam=f.filnam AND a.colnam=f.colnam AND a.filnam=b.filnam AND compord=0 AND f.vvtype$''PST'' AND NOT a.uk1ukcoln in (sele uk1ukcoln FROM fkey1col) into cursor (into1)

There is one exception where a valid parent with vvtype=PST is not in fkey1col.dbf: RTREEHIER.RTREENUM2.
Although this is actually a legitimate parent of RTREEOUTLIN.RTREENUM2, 
	that child-parent relation is overwridden by the direct alias child-grandparent relation
	RTREEOUTLIN-RTREE  and thus does is unnecessary and does not appear.
	', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1546, 793, N'This error indicates that a coltype is marked UK or OR but it does not occur in ukcolnam as a UK with uknum>1, contrary to policy.
It must occur in as a UK colnam (see coltype.uniq=U) but if it is uknum=1 then it would be prime key instead of UK or OR.
Coltype=N also occurs as a UK of every table it populates. But by policy it is a tacit UK, not necessarily explicit in ukcolnam, since it can ever serve as FK.
Coltype=SEQ also occurs as a UK of every table it populates and is always named ROWORDxx.
But by policy it is a tacit  UK, not explicit in ukcolnam, since it can never serve as FK.
The columns with coltype=N/SEQ have no valid value source since their meaning is self evident whereas prime key,UK,OR do require a valid value source.


This distribution of  prime keys shows that they are mostly prime (fcoltype=1K/1K) but never UK or SB.
SELECT vvtype,v.fcoltype,v.acoltype,count(*) from fcolnam a,ukcolnam u,vvfcoltype v WHERE a.vvfcoltype=v.vvfcoltype AND a.filnam=u.filnam AND a.colnam=u.colnam AND u.uknum=1 AND u.compord=0 GROUP BY v.roword,vvtype,v.fcoltype,v.acoltype

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1548, 794, N'This error indicates that vvsourcfil is empty when fsource=Fc or vvsourcfil is not empty when fsource=CNR.
fsource=R means that the colnam is reusable and there is no valid value source file/table.
fsource=CN means that the valid value source is codes, but these tables are not put in vvsourcfil since these colnam do not occur in these files under that name.
fsource=F means that the valid value source of colnam.colnam is colnam.vvmmfilnam.
fsource=c means that the valid value is binary, either the first letter of the colnam or N=not.


*******former explanation prior to 22Jun15
This error indicates that there is a reusable column (or reusable child alias, vvfcoltype=R/r) that claims to have a valid value source (vvsourcfil>'' ''),
	or conversely that there is no valid value source but it is not a reusable colnam, contrary to policy.
vvfcolltype=R/z is the necessary and sufficient condition for empty(vvsourcfil).	
The vvfcoltype have three main kinds: only in one file (vvtype=AoU), In two or more files as a parent-child: vvtype=PQS/pqs-XYZxyz or as reusable vvtype=Rr (not a valid value parent or child but occurring in more than one table, with uncoordinated values)  
So whenever a colnam occurs in two tables, either one is a source and the other is a child, or they are reusable.

*former sql before 22Jun15 when vvfsource was introduced to disambiguate the use of vvsourcfil
sele * from colnam where NOT EMPTY(vvsourcfil) AND LEFT(vvfcoltype,1)$''rR'' OR EMPTY(vvsourcfil) AND NOT LEFT(vvfcoltype,1)$''rR'' into cursor temp1
sele * from colnam where vvfsource=''F'' AND EMPTY(vvsourcfil) OR vvfsource<>''F'' AND NOT EMPTY(vvsourcfil) into cursor temp1

*former sql before 10Jun15, when novvsource was used:
sele * from colnam where NOT EMPTY(vvsourcfil)and novvsource=''N'' OR EMPTY(vvsourcfil) and novvsource=''V'' into cursor temp1
This error probably indicates that the vvsourcfil/novvsource dichotomy has not been investigated and the proper column has not been entered into colnam.dbf.
Conceivably it could also mean that somehow both columns have been coded, inadvertently.
Since these two columns constitute a review procedure, start with fcolnam checking which files the column occurs in.
Then do some IN sqls to see if one is the valid value source of the others (usually it is).
15May15
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1549, 795, N'This error indicates that colnam.vvpalias signals an alias original, but coltyp2 does not (must be 1KA,UKA,FKA).
	or that coltyp2 signals an alias, but vvpalias does not.
18May15

former sql before 6Jun15
sele * from colnam where vvpalias>'' '' AND NOT coltyp2$''FKA,1KA,UKA'' OR vvpalias='' '' AND coltyp2$''FKA,1KA,UKA'' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1553, 796, N'This error indicates that the parent in fcolnam lacks a proper child in fcolnam.
It is a variant of sqlnum=1581

former sql
sele * from fcolnam where LEFT(vvfcoltype,1)$''PpQq'' AND RIGHT(vvfcoltype,2)$''1K,SK,1k,sk'' and NOT colnam in (sele colnam FROM fcolnam WHERE UPPER(SUBSTR(vvfcoltype,2,1))=''F'') into cursor temp1
	
although vvparent=P, the filnam-colnam lacks a FK child, which is required by the definion of vvparent=P.

*former SQL before 10Jun15
sele * from fcolnam where vvtype$''PpQq'' AND (not fcoltype$''1K ,UK ,UKP,1KP,ORS'' or NOT colnam in (sele colnam FROM fcolnam WHERE fcoltype=''FK'')) into cursor temp1
*former SQL before 6Jun15
sele * from fcolnam where vvtype$''PpQq'' AND (not coltype$''1K ,UK ,UKP,1KP,ORS'' or NOT colnam in (sele colnam FROM fcolnam WHERE coltype=''FK'')) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1554, 797, N'This error indicates that some colnam has more than one valid value parent file (vvparent=P) coded on it.
19May15

*prior sql before 22Jun15 when the new vvtype was introduced:
sele colnam from fcolnam where LEFT(vvfcoltype,1)$''PpQqASsUuOo'' group by colnam having count(*)>1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1556, 798, N'This error indicates that a valid value parent (vvparent=P/p) but the filnam+colnam is not in fkey1col.

Theoretically fkey1col is created from vvparent=P/p and this error can''t occur.


former sql prior to 13Jul18 
sele * from fcolnam where vvtype$''PST'' AND NOT filnam+colnam in (sele pfilnam+puk FROM fkey1col) into cursor (into1)

RTREENUM2
There is one exception where a valid parent with vvtype=PST is not in fkey1col.dbf: RTREEHIER.RTREENUM2.
Although this is actually a legitimate parent of RTREEOUTLIN.RTREENUM2, 
	that child-parent relation is overwridden by the direct alias child-grandparent relation
	RTREEOUTLIN-RTREE  and thus does is unnecessary and does not appear.
	', NULL);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1559, 799, N'This error indicates that the parsourc colnam occurs in more than fcolnam, contrary to definition, else it would not be THE source (vvsourcfil)
	since these vvtype may only occur once per colnam, as their source of unique value.
Either this vvtype is only for 1-table columns, or it is for the source table if the colnam occurs in several tables.

*previous sql before vvtype was changed 25Jun15
sele b.colnam from fcolnam b,vvfcoltype v where b.vvfcoltype=v.vvfcoltype and v.vvparsourc$''PS'' group by colnam having count(*)>1 into cursor temp1

sqlnum=1559,1569 are sufficient and necessary conditions for vv1tab
alternate form of the sql
sele colnam,count(*) from fcolnam where vvtype$''P1QqVvUuOo'' group by colnam having count(*)>1 into cursor temp1 (out of date)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1561, 800, N'This error indicates that some fcolnam with fcoltype=1K,1KP,UK,UKP,ORD (fcoltype.uniqval=U) lacks a UK/1K in ukcolnam with compord=0, 
	contrary to the meaning of unique keys.
Note that technically fcoltype=SEQ/N are also UK on their tables, but this fact is not explicitly stored in ukcolnam for valid UK validation since it is generic and automatic anyway.

c=colnam with vvtype=PSTU
a=uk with import>20
b=ukcolnam with compord=0
sele c.* from colnam c left outer join ukcolnam b on c.vvsourcfil=b.filnam and c.colnam=b.colnam and compord=0 ;
	left outer join uk a on a.filnam=b.filnam and a.uknum=b.uknum and a.import>20 ;
	where ISNULL(a.filnam) and  c.vvtype$''PSTU'' into cursor (into1)


previous sql before 22Jun15 when the new vvfcoltype was introduced
sele b.* from fcolnam b INNER JOIN vvfcoltype f on b.vvfcoltype=f.vvfcoltype AND f.uniqval=''U'' INNER JOIN colnam c ON b.colnam=c.colnam LEFT OUTER JOIN ukcolnam u ON b.colnam=u.colnam AND b.filnam=u.filnam AND u.compord=0 where NOT f.fcoltype$''N ,RO'' AND (ISNULL(u.compord) OR c.vvsourcfil<>b.filnam) into cursor temp1
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1562, 801, N'This error indicates that the valid value parent child relation between vvfcoltype and fcolnam is broken.
*former sql before 22Jun15 when new vvfcoltype was introduced
sele b.* from fcolnam b INNER JOIN colnam c ON b.colnam=c.colnam AND b.vvfcoltype<>c.vvfcoltype LEFT OUTER JOIN vvfcoltype v ON c.vvfcoltype=v.vvfcoltype AND c.vvfcoltype=v.vvfcoltype AND b.filnam<>c.vvsourcfil where ISNULL(c.vvfcoltype) into cursor temp1

This error indicates that although b is a child of source a (because b.filnam=a.vvsourcfil and b.colnam=a.colnam) 
	neverthless b lacks the proper child vvtype (lower case analogue of parent).
Note that if this sql is true, it does not prove that every parent has a child.
It only proves that IF the colnam occurs in a 	file other than the source, then it is a proper child with the right vvtype.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1568, 802, N'This error indicates that a UK is marked in ukcolnam (compord=0) and it has no condition (ukwhere=blank) and it is not coltyp2=N,
	but it does not have inuk=I.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1570, 803, N'This error indicates that vvparsourc=P for fcolnam row, but nevertheless it has no same-name child (in a different table)

former sql before new vvtype was introduced 22Jun15
sele b.* from fcolnam b INNER JOIN vvfcoltype v ON b.vvfcoltype=v.vvfcoltype AND v.vvparsourc$''PS'' LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND b.filnam<>f.filnam left outer join vvfcoltype u on f.vvfcoltype=u.vvfcoltype and u.vvchild=''V'' where ISNULL(f.colnam) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1571, 804, N'*former sql before the new vvtype 22Jun15
sele b.* from fcolnam b INNER JOIN vvfcoltype v ON b.vvfcoltype=v.vvfcoltype AND v.vvchild=''V'' LEFT OUTER JOIN fcolnam f ON b.colnam=f.colnam AND b.filnam<>f.filnam left outer join vvfcoltype u on f.vvfcoltype=u.vvfcoltype and u.vvparsourc$''PS'' where ISNULL(f.colnam) into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1573, 805, N'sqlnum=1573 and 1569 are converse (necessary and sufficient for vv1tab)
prior sql before new vvtype 22Jun15
sele b.colnam,count(*) from fcolnam b,colnam c,vvfcoltype v where c.colnam=b.colnam AND c.vvfcoltype=v.vvfcoltype AND NOT v.vvtype$''CD'' AND v.vv1tab<>''V'' group by b.colnam having count(*)=1 into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1576, 806, N'This error indicates that some vvfcoltype in vvfcoltype do not even occur in the valid value child colnam

*former sql before 22Jun15 when new vvfcoltype was introduced
sele * from vvfcoltype where vvfcoltype=vvfcoltypp AND NOT vvfcoltype in (sele vvfcoltype FROM colnam) into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1579, 807, N'This error indicates that colnam.vvacoltype finds no matching vvacoltype in fcolnam
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1580, 808, N'This error indicates that fcolnam.vvtype1+acoltype (excepting children) finds no match in colnam
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1581, 809, N'This error indicates that a parent colnam lacks the corresponding child in fcolnam (with a different filnam

This is 1581
sele * from colnam c LEFT OUTER JOIN fcolnam f ON f.colnam=c.colnam AND f.filnam<>c.vvsourcfil AND LOWER(LEFT(c.vvacoltype,1))=LEFT(f.vvacoltype,1) where LEFT(c.vvacoltype,1)$''PSTQ'' AND ISNULL(f.colnam) into cursor temp1

Here is a variant of the SQL
sele f.* from fcolnam f,vvacoltype v where v.vvacoltype=f.vvacoltype AND v.vvparsourc$''PS'' AND NOT f.colnam+LOWER(left(f.vvacoltype,1)) in (sele colnam+left(vvacoltype,1) FROM fcolnam) into cursor temp1

sqlnum=1553
sele * from fcolnam where LEFT(vvacoltype,1)$''PQST'' AND NOT colnam+LOWER(LEFT(vvacoltype,1)) in (sele colnam+LEFT(vvacoltype,1) FROM fcolnam) into cursor temp1

*this simple sql achieves what INTO says for sqlnum=1581 , 1553
sele * from colnam where LEFT(vvfcoltyp2,1)$''PSTQ'' AND NOT colnam+LOWER(LEFT(vvfcoltyp2,1)) in (sele colnam+vvtype1 FROM fcolnam) into cursor temp1
But the actual sql places the additional requirement that the f.filnam<>c.vvsourcfil
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1583, 810, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1584, 811, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1729, 812, N'This error means that the filuk of this filnam-colnam does not correspond to the vvtype (invalid combination)

SELECT vvtype,filuk,count(*),MIN(filnam+colnam),MAX(filnam+colnam) FROM fcolnam GROUP BY vvtype,filuk into cursor vvtype_filuk_correl
*26

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1737, 813, N'This error indicates that colnam.attrnam=N (named code or half code) does not meet the definition.
Definition of colnam.attrnam=N (the simplest and best kind of labeled UK code)
1	colnam.colnam+vvsourcfil must be in attrlabel.colnam=filnam (and in fcolnam with filuk=P/U)
2	and attrlabel.colnam is a code (colnam.codeselfid=C/H)
3	and with attrlabel.lcolnam in attrlabel.filnam
4	and attrlabel.attrnam$12
5 	and colnam.vvtype=UPS (UK of colnam.vvsourcfil)
sele a.* from colnam a left outer join attrlabel b on b.attrnam=''N'' AND b.colnam=a.colnam and a.vvsourcfil=b.filnam AND b.ncolnam>'' '' where a.attrnam=''N'' and ISNULL(b.filnam) into cursor temp1
sele b.attrlabel,a.* from colnam a left outer join attrlabel b on b.attrnam=''N'' AND b.colnam=a.colnam and a.vvsourcfil=b.filnam AND b.ncolnam>'' '' and b.attrlabel$''123456'' where a.attrnam=''N'' and ISNULL(b.filnam) into cursor temp1
sele b.filnam,a.vvtype,b.attrlabel,a.* from colnam a left outer join attrlabel b on b.attrnam=''N'' AND b.colnam=a.colnam and a.vvsourcfil=b.filnam AND b.ncolnam>'' '' and b.attrlabel$''123456'' where a.attrnam=''N'' and (ISNULL(b.filnam) or not a.vvtype$''UPS'') into cursor temp1
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1739, 814, N'this error indicates that attrlabel.lcolnam fails to meet the requirements.
1. attrlabel.lcolnam+filnam is in fcolnam.colnam+filnam
2. it is a UK or at least coltyp2=1 (unique character value colnam in the file even if reusable)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1809, 815, N'This error indicates that colnam has a UK source vvtype (PSTU) in colnam but lacks the corresponding fcolnam.uksourc=U marker for it.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (253, 1810, 816, N'This error indicates that colnam lacks a UK source vvtype (PSTU) in colnam but has a mistaken ukcolnam.uksourc=U marker for it.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (254, 1263, 817, N'prior sql before colnam.coltype was reintroduced 22Jun15
sele * from colnam where coltyp$''MD'' AND not coltyp+vvfcoltype$''DOD ,MOM ,MRM '' OR not coltyp$''MD'' AND coltyp+vvfcoltype$''DOD ,MOM ,MRM '' into cursor temp1', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (254, 1272, 818, N'former sql before 22Jun13 when vvfcoltype was replaced by colnam.coltype', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (254, 1582, 819, N'This error indicates that fcolnam.emptyval=E and it is not a memo/date/binary or statistics column and so should be in vvempty with where condition for where it is empty, 
	but does not occur as a column.
vvempty.dbf is a column extension of a subset of the rows in fcolnam (as is ukcolnam.dbf).
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (254, 1841, 820, N'This error means that the logical attribute colnam.dens does not match the coltyp2=''!'' for dense.
Why are there two (redundant) flags for the same attribute?
	(i.e. why is a particular value of coltyp2 given its own separate logical attribute?)
Because colnam.dens is permanent and normative (licensing)
	while acolnam is heuristic depending on the set of values in the column and thus subject to change with the running of coltyp2.prg.
	(Although colnam.coltyp2 is not autopopulated bycoltype.prg, it is suggested, and the suggestion is often followed manually.)
	
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (255, 1557, 821, N'This error indicates that the vvtype.vvparalias is not marked even though the conditions are present.
If this error is false, it shows that vvparalalias=V is a necessary condition to have a parent alias status

former sql prior to 25Jun15 when vvfcoltype was changed to the new one.
sele b.* from fcolnam b,vvfcoltype v where b.vvfcoltype=v.vvfcoltype AND not v.acoltype$''AB'' AND filnam+colnam in (sele vvmafilnam+vvpalias FROM colnam) into cursor temp1

The vvtype=1,2,3 are for parent aliases.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (255, 1558, 822, N'This error indicates that  although the vvtype is marked with acoltype=AB (parent alias), nevertheless the filnam+colnam does not find a matching vvmafilnam+vvpalias,
	indicating that this is a parent alias.
If this error is false, it shows the sufficiency of the vvparalias code to demonstrate the status of the colnam as a parent alias.
It does not matter here what the child alias is or how many there are.
The vvtype=1,2,3 are for parent aliases.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (255, 1578, 823, N'This error indicates that f.fcolnam is parent alias of c.colnam (via c.vvpalias) but thier vvfcoltype pairs are not licensed by vvatyppair.dbf
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (256, 2021, 824, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (256, 2022, 825, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (256, 2023, 826, N'29Nov19 
This error indicates that two systcol have been associated as parent-child in systcol_xref,
	but the two lack a common filnam in fcolnam that shares the two systcol.
In order to qualify for such a parent-child entity relation, the two columns would need a common file to create a foreign key parent-child relation.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (256, 2025, 827, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 551, 828, N'exception
even though prg.autopopula=''infl'' for prg=''infl''
	there is one filed, MWORDU (the centralized utf8 inflection) that is autogenerated by another program after infl.prg runs.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1253, 829, N'This error means that a new CNT column has been added to some table x, but the cnt.prg autopopulation utility has not been properly triggered by a row in cnt.dbf with cnt.intofil=x.
(cnt.prg is unscheduled)

The practice for autopopulating cnt is that counts should be included in the cnt.prg autogeneration unless the table is already autopopulated.
1Sep12
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1255, 830, N'This normalized system error indicates that some ocurcolnam is not empty in colnam but it does not occur with colnam in fcolnam.
If the ocurcolnam is to be used (especially for cntincol.prg) then it must match some real file with this column.
Note that technically this constraint should be part of fkey.dbf or fkey.prg.

', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1277, 831, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1389, 832, N'SELECT * from colnam WHERE ocurfilnam>'' '' AND (NOT ''CODES''$vvsourcfil OR NOT EMPTY(vvpalias))
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1395, 833, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1396, 834, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1406, 835, N'sqlnum=1406 and sqlnum=1394 are converse (fcolnam.emptyval=E is necessary and sufficient condition for row in vvempty.dbf)
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1450, 836, N'This error indicates that someone has coded the valid value master file the same as the complete child file and was mixed up
	because that does not make sense.
	', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1547, 837, N'This error indicates that colnam.vvsourcfil+colnam is not in fcolnam.filnam+colnam, contrary to the definition of vvsourcfil, and it is also not CODES (coltyp2=VL).
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1738, 838, N'this error indicates that attrlabel=2 does not follow the definition
It is the second ncolnam for this attrlabel.colnam+filnam with one label (ncolnam) in the filnam.
', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (257, 1923, 839, N'13Mar19
This error indicates that the redundant inherited column filnam dens fails to match its parent colnam.dens.
This validation does not validate filnam.ordfilcol that lacks vvsourcfil 
	because the parent colnam may be dense without the child ordfilcol being dens.', True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (258, 1925, 840, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (258, 1926, 841, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (258, 1927, 842, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (261, 407, 843, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (261, 660, 844, NULL, True);

INSERT INTO [codpolsqlnum] ([CODPOLNUM], [SQLNUM], [PRK1CPOLSQ], [COMMENT], [PRIMCODPOL]) VALUES (261, 1932, 845, NULL, True);

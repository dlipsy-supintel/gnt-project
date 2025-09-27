INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'i', N'i', N'i', N'i', N'independent (main finite verb)                                                  ', 1, NULL, 3358, 7, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'S', N'S', N'S', N'V', N'subject [subject/addresee]                                                      ', 2, NULL, 3503, 8, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'V', N'V', N'S', N'V', N'vocative [subject/addresee]                                                     ', 3, NULL, 176, 0, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'O', N'L', N'S', N'x', N'oblique object, mostly of verb/prep, including discourse & infinitival object   ', 4, N'What is the difference between  the three adjunct-complement complements (ac=L, but acdfunc=O/P/R)?

acdfunc
O	= the oblique object whose case is directly imposed by the head
T	= the transitive complement. nominative or oblique complement 
		whose case is imposed transitively by a third (referencial head in the octhanptr trinary relation system)?
P	= the substantival predicate complement
R	= the adjectival predicate complement
Both are complements in the general sense (Adjunct-Complement). The difference is the source of the imposition of the complement case.

Note that there is an even more general sense of "complement" than the ac complement in the literature, in the sense of something needed for completion, especially for the verb. In DR syntax this is a complementary adjunct (intimlev=A) or the chief predicate dependent, which is what completes the predicate, but in the AC sense may be an adjunct.

Object complements are a subset of predicate complements, which are a subset of complements.


', 9605, 21, N'replace reporta WITH ''OPI'' FOR dfunc=''S'' AND gnt6.class$''PM'' AND class=''n''
replace reporta WITH ''OP'' FOR dfunc=''S'' AND gnt6.class=''P'' ;
	AND (gnt6.casegov=case OR class$''BMPf'' AND claustyp<>''SCLAU'' OR casexcep=''S'' AND gnt6.casegov=caseder)
replace reporta WITH ''OP2'' FOR dfunc=''S'' AND (gnt6.class=''M'' OR gnt6.lemma=''PLJN '') AND (case=''G'' OR class$''BMPfI'')
replace reporta WITH ''OP3'' FOR dfunc=''S'' AND gnt6.class=''M'' AND lemma=''OS ''
replace reporta WITH ''OATH'' FOR gnt6.lemma=''NJ ''
*the lexeme.datobj is redundant with hlemrepsem.report=''DATJJ''
*SELECT ''DATJJ'' as reporta,b.gntnum,b.report from gnt a,gnt b,lexeme l ;
	WHERE a.gntnum=b.hdptr AND (b.case=''D'' OR b.claustyp=''R'' OR b.casexcep=''S'' AND b.caseder=''D'');
	AND b.dfunc=''S'' AND a.class=''J'' AND l.lemma=a.lemma ;
	AND l.lexart=a.lexart AND l.datobj=''D'' INTO CURSOR temp1
SELECT ''DATJJ'' as reporta,a.dfunc,a.lemma,b.* from gnt a INNER JOIN gnt b ;
	ON a.gntnum=b.hdptr AND  a.class=''J'' AND b.dfunc=''S'' AND (b.case=''D'' OR b.caseder=''D'');
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''DATJJ'';
	WHERE NOT ISNULL(h.report) INTO CURSOR temp1
DO fillreporta

SELECT IIF(b.class=''p'',''GENJP'',''GENJ '') as reporta,a.dfunc,a.lemma,b.* from gnt a INNER JOIN gnt b ;
	ON a.gntnum=b.hdptr AND  a.class=''J'' AND b.dfunc=''S'' AND b.case$''G '' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''GENJ'';
	WHERE NOT ISNULL(h.report) INTO CURSOR temp1
DO fillreporta

SELECT ''GENB '' as reporta,a.dfunc,a.lemma,b.report,b.gntnum from gnt a INNER JOIN tempdbf1 b ;
	ON a.gntnum=b.hdptr AND  a.class=''B'' AND b.dfunc=''S'' AND b.case=''G'' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''GENB '';
	WHERE NOT ISNULL(h.report) AND NOT (a.lemma=''PLJSION '' AND b.class=''O'')INTO CURSOR temp1
DO fillreporta

*SELECT ''DATOS'' as reporta,a.word,b.gntnum,b.report from gnt a,gnt b,lexeme l ;
	WHERE a.gntnum=b.hdptr AND b.case=''D'';
	AND b.dfunc=''S'' AND a.class=''o'' AND l.lemma=a.lemma ;
	AND l.lexart=a.lexart AND l.datobj=''D'' AND a.gntnum2<b.gntnum2 INTO CURSOR temp1
SELECT ''DATOS'' as reporta,b.report,b.gntnum from gnt a,tempdbf1 b WHERE a.lemma=''AUTOS '' ;
	AND a.gntnum=b.hdptr AND b.dfunc=''S'' AND b.case=''D'' INTO CURSOR temp1

DO fillreporta

SELECT IIF(a.dfunc=''B'',''GCMPB'',''GCMPR'') as reporta,b.report,b.gntnum from gnt a,tempdbf1 b,lexeme l ;
	WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma  AND b.case$''G '' AND (l.cmpr=''C'' OR b.exderivtyp=''8'') ;
	AND b.dfunc=''S'' AND b.exderivtyp<>''7'' INTO CURSOR temp1
DO fillreporta

SELECT ''GCMPF'' as reporta,b.report,b.gntnum,b.word from gnt a,tempdbf1 b,lexeme l ;
	WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma  AND b.class=''f'' AND l.cmpr=''C'' and b.exderivtyp=''9'' ;
	AND b.dfunc=''S'' INTO CURSOR temp1
DO fillreporta
');

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'P', N'L', N'S', N'V', N'substantival predicate (subj-obj) complement (not only nominative)              ', 5, N'see acdfunc=O', 651, 1, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'T', N'L', N'S', N'x', N'substantival transitive complement                                              ', 6, N'What does transitive complement mean?  Grandparent- not head-, imposed case.
	A complement with fxed nominative case or case determined by the grandparent.
SELECT b.acfpair,b.grel,b.caseder,b.case,a.lemma,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''T'' GROUP BY b.acfpair,b.grel,b.caseder,b.case,a.lemma
It means that the case of the transitive complement is determined by the case of the head of the head, not by the head (KATA, WS, which is transparent)..
It is fixed nominative for KAQ EIS, or it is complement of WS whose case is determined by the grandparent (remote).
SELECT acfpair,grel,cnt,* fROM report WHERE acdfunc=''T''


There are 120 transitive complements.
4 of them are KAQ EIS (each adverbial EKASTOS) with fixed nominative complement matching the subject.
116 of them are WS complements whose head is an WS lexeme whose head has case matching the WS complement.
The transitive idea is that the case imposition passes through the head to the head of the head as if the transitive complement had a direct grammatical relation to the head of the head besides its transitive complement relation to its head.

*Here is a set of transitives with their case and grandparent case compared, and some of them (18) do not match.
SELECT a.acfpair,a.grel,a.report,r.descr,h.lemma,a.case,g.caseder,a.casexcep,a.periodcmpl,COUNT(*) FROM gnt a,report r,gnt h,gnt g WHERE g.gntnum=h.hdptr AND h.gntnum=a.hdptr AND a.report=r.report AND a.acfpair=''T'' GROUP BY a.acfpair,a.grel,a.report,r.descr,h.lemma,a.case,g.caseder,a.casexcep,a.periodcmpl INTO CURSOR transitive_report_distrib

*in contrast, here is a distribution, based on sqlnum=217, that shows a perfect correlation between WC case and grandparent case with a count of 64
sele a.case,c.case,c.caseder,c.casexcep,COUNT(*) from gnt a, gnt b,gnt c where a.gntnum=b.hdptr AND b.gntnum=c.hdptr AND c.report=''WC'' and a.case>'' '' group by a.case,c.case,c.caseder,c.casexcep into cursor temp2

*The solution is to use the actual grandparent case, if any, not the derived case.
*Then we get an exact grandparent case match on the 64, except the 2 casexcep.
SELECT a.acfpair,a.grel,a.report,r.descr,h.lemma,a.case,g.case,a.casexcep,h.casexcep,a.periodcmpl,COUNT(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,report r,gnt h,gnt g WHERE g.gntnum=h.hdptr AND h.gntnum=a.hdptr AND a.report=r.report AND a.acfpair=''T'' GROUP BY a.acfpair,a.grel,a.report,r.descr,h.lemma,a.case,g.case,a.casexcep,h.casexcep,a.periodcmpl INTO CURSOR transitive_report_distrib
BROWSE LAST FOR case_b>'' '' AND case_a<>case_b

*Even the 4 KAQ EIS have the nominative case of EIS imposed by the granparent verb, which is a nominative participle or finite, considering finite verbs nominative.
', 116, 0, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'R', N'L', N'J', N'V', N'adjectival predicate (subj-obj) complement (not only nominative)                ', 7, NULL, 702, 2, N'*Part 3 reports by acfpair
*Part 3RV
*section acfpair=RV
*All acfpair=RV have grel=OCJ (3) or PCJ (19).
*The OCJ have octhanptr>0 and PCJ have octhanptr=0
*All acfpair=RV have class=J/p except for PNJ,PCJP with class=o that are all generic determiners (lexeme.determ=G)
*There are 22 RV reports (constructions)
*They are all anarthrous
*(SELECT * from gnt WHERE acfpair=''RV'' AND art>'' '')

*25Oct18 I do not see any contribution of hlemrepsem to this OCJ report derivation besides confirming that the head verb is in hlemrepsem.dbf
*SELECT DISTINCT IIF(b.class=''J'',''OCJ  '',IIF(b.case=''G'',''OCJPG'',''OCJP '')) as reporta,b.gntnum,b.report ;
	from gnt a inner JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class$''Jp'' ;
	INNER JOIN lexeme l ON b.lemma=l.lemma AND b.lexart=l.lexart  ;
	WHERE  b.periodcmpl=''P'' AND b.octhanptr>0 INTO CURSOR temp2
*Confirmed. Same result without it.

*3RV.1 all OCJ RV-OCJ: OCJ,OCJP,OCJPG (set 1 in decision tree in acfpair.comment)
*are determined by hlemrepsem.report=OCJ and b.dfunc=J and b.class=Jp
*They all have octhanptr>0; they are the only acfpair=RV with octhanptr>0.
SELECT DISTINCT IIF(b.class=''J'',''OCJ  '',IIF(b.case=''G'',''OCJPG'',''OCJP '')) as reporta,b.gntnum,b.report ;
	from gnt a inner JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class$''Jp'' ;
	INNER JOIN lexeme l ON b.lemma=l.lemma AND b.lexart=l.lexart  ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''OCJ'' ;
	WHERE  b.periodcmpl=''P'' AND b.octhanptr>0 AND NOT ISNULL(h.lemma) INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta,justreas with 41 for temp1.gntnum>0

*This distributin shows that OCJ is for b.class=J, OCJP is for class=p; 
OCJPG is for class=p and case=G (otherwise case=A)
*SELECT b.report,b.class,b.case,b.casexcep,count(*),MAX(b.gntnum) from gnt a INNER JOIN  gnt b on a.gntnum=b.hdptr AND b.report=''OCJ'' AND b.class$''Jp'';
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND b.report=h.report;
	WHERE not ISNULL(h.lemma) GROUP BY b.report,b.class,b.case,b.casexcep

*Note that althought all a.lemma-b.report combos are licensed in hlemrepsem, 
*  nevertheless, some a.lemmas have more than one of these b.reports.
*Therefore the exact report of the three is determined by class and case.
*SELECT a.lemma,MIN(b.report),max(b.report) from gnt a INNER JOIN  gnt b on a.gntnum=b.hdptr AND b.report=''OCJ'' AND b.class$''Jp'';
	GROUP BY a.lemma HAVING count(distinct b.report)>1

*Also note that some of these combos of a.lemma-b.class also exist outside octhanptr.
*Therefore octhanptr is also necessary to distinguish the constructions.
*SELECT DISTINCT IIF(b.class=''J'',''OCJ  '',IIF(b.case=''G'',''OCJPG'',''OCJP '')) as reporta,b.gntnum,b.report ;
	from gnt a inner JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class$''Jp'' ;
	INNER JOIN lexeme l ON b.lemma=l.lemma AND b.lexart=l.lexart  ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''OCJ'' ;
	WHERE  b.periodcmpl=''P'' AND b.octhanptr=0 AND NOT ISNULL(h.lemma) INTO CURSOR temp1

******(set 3 in decision tree in acfpair.comment)
*3RV.2 CALLJ,CALLP,CALNJ (all report=CAL and dfunmc=J)
*a.voic=P, b.dfunc=J,b.class<>''A'', b.pronadj<>pronadj, h.report=CALL
*Note that all CALNJ lemmas are also CALLJ in hlemrepsem.
*All call have passive control verb
*CALLJ has class=J and hclass=p
*CALLP has class=p and hclass=f
*CALNP has class=J and hclass=f


*In contrast to OCJ, CALL is significantly limited to the correct head population by hlemrepsem
SELECT DISTINCT IIF(b.hclass=''p'',''CALLJ'',IIF(b.class=''p'',''CALLP'',''CALNJ'')) as reporta,b.gntnum,b.report ;
	from gnt a inner JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class$''Jp'' ;
	INNER JOIN lexeme l ON b.lemma=l.lemma AND b.lexart=l.lexart AND EMPTY(l.pronadj) ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''CALL'' ;
	WHERE  a.voic=''P''  AND NOT ISNULL(h.lemma) INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0

*SELECT DISTINCT IIF(b.hclass=''p'',''CALLJ'',IIF(b.class=''p'',''CALLP'',''CALNJ'')) as reporta,b.gntnum,b.report,a.class,b.class,a.case,b.case ;
	from gnt a inner JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class<>''A'' ;
	INNER JOIN lexeme l ON b.lemma=l.lemma AND b.lexart=l.lexart AND EMPTY(l.pronadj) ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''CALL'' ;
	WHERE  a.voic=''P''  AND NOT ISNULL(h.lemma) INTO CURSOR temp1

*******

******(set 4 in decision tree in acfpair.comment)
*3RV.3 PERIF,PNJP
*all a.lemma=link and b.dfunc=J and b.class=p and case=N
*It also happens that they are all anarthrous.
*hlemrepsem.report=PERIF is available, but not even used here.
*Most of these are PERIF, but PNJP if there is a nonparticipial kai sibling.
*All anarthrous nominative adjectival participles of EIMI/GINOMAI are periphrastic 
*	except coordinate siblings of non-participles.
*This sql does not determine which anarthrous nom participial reports are PERIF (acfpair=JV) and which are CIRE (acfpair=BV)
*	because dfunc=J/B is an input/determinant, not a derived result.
SELECT DISTINCT b.gntnum,b.report,IIF(ISNULL(c.gntnum),''PERIF'',''PNJP '') as reporta ;
	from gnt a INNER JOIN gnt b on b.dfunc=''J'' and a.gntnum=b.hdptr ;
	AND LEFT(a.lemma,7)$''GINOMAI,UPARCW ,EIMI   '' AND b.class=''p'' AND b.art='' '' AND b.case=''N'' AND a.class$''fnp'';
	LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND c.kaigrp>0 AND c.kaigrp=b.kaigrp AND c.class<>''p'';
	INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0

*3RV.4 PARTC
* h.report=PARTC b.dfunc=J, b.class=p, (hclass=f)
SELECT DISTINCT ''PARTC'' as reporta,b.gntnum,b.report,b.kaigrp;
	from gnt a inner JOIN tempdbf1 b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class=''p'' ;
	LEFT OUTER JOIN gnt c ON c.is=b.is AND b.kaigrp>0 AND b.kaigrp=c.kaigrp AND c.dfunc<>''C'' AND c.class<>''p'' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''PARTC'' ;
	WHERE  b.periodcmpl=''P'' AND NOT ISNULL(h.lemma) AND ISNULL(c.gntnum) INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0
*Note that 2 potential PARTC are disqualified because they have non-participial kai siblings
* with report=PNJCP
*SELECT DISTINCT ''PARTC'' as reporta,b.gntnum,b.report,b.kaigrp;
	from gnt a inner JOIN tempdbf1 b ON a.gntnum=b.hdptr AND b.dfunc=''J'' AND b.class=''p'' ;
	LEFT OUTER JOIN hlemrepsem h ON a.lemma=h.lemma AND h.report=''PARTC'' ;
	WHERE  b.periodcmpl=''P'' AND NOT ISNULL(h.lemma)  INTO CURSOR temp2


********* adjective dependents of participles (passive and not, in section 2,4,5)
*3RV.5 PCJP,PCJPV,PCJPC
*all the adjectival dependents of participles in section 2,4,5 (there are no participial dep of participles
*b.dfunc=J,case==,hclass=p,b.class=J or (b.class=o and prontyp=T (quantitative) only 1 TOIOUTOS) pronadj$qn. 
*pronadj=qn number or quantitative
SELECT IIF(l.verbtype=''e'',''PCJP '',IIF(a.voic=''P'',''PCJPV'',''PCJPC'')) as reporta,b.report,b.gntnum from gnt a ;
	INNER JOIN tempdbf1 b ON a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.dfunc=''J'' AND b.periodcmpl=''P'' AND a.case=b.case ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart ;
	INNER JOIN lexeme m ON b.lemma=m.lemma AND b.lexart=m.lexart ;
	AND (b.class=''J'' OR b.class=''o'' AND m.prontyp=''T'')AND NOT m.pronadj$''qn'' ;
	WHERE a.class=''p''  AND EMPTY(b.art) AND l.verbtype$''tem''  AND EMPTY(b.reporta);
	INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0
	
********* participial dependents of finite not PERIF,OCJ,CALL in section 4,5)
*case=N
*3RV.6 PNJVP,PNJCP
*
SELECT b.acfpair,IIF(a.voic=''P'',''PNJVP'',''PNJCP'') as reporta,a.lemma,b.report,b.word,b.gntnum from gnt a, tempdbf1 b;
	WHERE a.gntnum=b.hdptr AND b.class=''p'' AND a.class=''f'' AND b.case=''N'' AND b.dfunc=''J'' ;
	AND NOT LEFT(a.lemma,7)$''GINOMAI,UPARCW ,EIMI   '' AND b.casexcep<>''S'' AND b.artp='' '' ;
	AND EMPTY(b.reporta) INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0

********* adjective dependents of link infinitive not PERIF,OCJ,CALL in section 4,5)
*3RV.7 PNIJ,PNIJC, case=A,N
SELECT b.gntnum,b.report,IIF(l.verbtype=''e'',''PNIJ '',''PNIJC'') as reporta from gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND a.class=''n'' AND b.dfunc=''J'' AND b.class=''J'' AND b.case=''N'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart WHERE a.voic$''AM'';
	INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0

*3RV.8 PAJ,PAJC,PAJP
SELECT a.voic,b.gntnum,b.report,IIF(b.class=''J'',IIF(l.verbtype=''e'',''PAJ  '',''PAJC ''),''PAJP '') as reporta from gnt a ;
	INNER JOIN tempdbf1 b ON a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND a.class=''n'' AND b.dfunc=''J'' AND b.class$''Jp'' AND b.case=''A'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart ;
	WHERE a.voic$''AM'' AND EMPTY(reporta) INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0

*3RV.9PNJ,PNJV,PNJC
SELECT a.voic,b.gntnum,b.report,IIF(l.verbtype=''e'',''PNJ  '',IIF(a.voic=''P'',''PNJV '',''PNJC '')) as reporta from gnt a ;
	INNER JOIN tempdbf1 b ON a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND a.class=''f'' AND b.dfunc=''J'' AND b.class$''Jo'' AND b.case=''N'' ;
	INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart ;
	WHERE  EMPTY(reporta) INTO CURSOR temp1
INDEX ON gntnum TAG gntnum
SELECT tempdbf1
SET RELATION TO gntnum INTO temp1 ADDITIVE 
replace reporta WITH temp1.reporta for temp1.gntnum>0

SELECT DISTINCT report FROM tempdbf1 WHERE reporta>'' '' INTO CURSOR temp1
SELECT a.report,a.reporta,count(*) FROM tempdbf1 a WHERE  a.report in (sele report FROM temp1) ;
	GROUP BY a.report,a.reporta INTO CURSOR dreporta
SELECT grel,report,reporta,MIN(hclass),MAX(hclass),count(distinct hclass),count(*) FROM tempdbf1 WHERE acfpair=''RV'' ;
	GROUP BY grel,report,reporta INTO CURSOR reporta2
');

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'Z', N'M', N'S', N's', N'substantival substantivizer=modifier of substantival head(genitive, appositive) ', 8, N'Substantivizers are depedents of substantivized heads only, as opposed to adverbial modifiers of verbs, adverbs and adjectives. They could be called S-Modifiers. Substantivized refers to the head''s head component function. Substantivizers are not to be confused with modifiers of substantivals, which refers to the head''s dependency relation/role in its matrix.

The primary substantive modifiers are
1. attributive	fpair=JV
2. geintive		fpair=Ss
3. appositive	fpair=Ss (epexegetical/npend)


DR syntax classifies all genitive dependents in the adnominal genitive relation as modifiers, not complements.
Although most modern grammarians consider attributive adjectives and appositives as adnominal modifiers, because they are case concordant with their head, modern grammarians are severly divided on whether Greek genitive dependents of nouns are modifiers or complements.  (In DR syntax, verbs often take genitive noun as either genitive objects or adverbial genitive modifiers. And prepositions, adverbs and adjectives also take genitive objects.) The majority of modern grammarians, by my estimation, think of adnominal genitives as modifiers. But some grammarians think of them as complements, and many think of some adnominal genitives as complements and others as modifiers. The two most obvious ones are objective genitive (a complementary adjunct/modifier) and attributive genitive (modifier), identified semantically rather than morphologically or syntactically.  In the main, the modifier-complement divide is clear. But at the bottom 15% it mushes out and varies from author to author and language to language. Modifiers are supposed to limit, but naturally complements also limit. Complements are supposed to complete the expression, but of course modifiers also help complete the picture for the expression. These are definitions that satisfy the fresh thinker but not the exact methodical thinker. 


Antipostmodern rant below.
"Modern" grammar is actually postmodern (i.e. romantic) and as such generally hostile to pushing sterile objectivity and definitions too far, preferring insight and freshness over dry rigor. It is almost always comfortable with unexpressed fuzzy edges, which are more natural and lifelike than boring mathematical pedantic precision.

The average postmodern will naturally object vociferously to this romantic characterization. How can the highly educated, highly intellectual scientific technical age of computers and theory be mushy?  It is true that postmoderns are full of love for lots of precision and logic, which they regard as proof of their opinions. But in a contest between precision and mush, mush sometimes wins out. How can this be? They use precision and logic when they want to, when it suits them, often to snow students. But they also feel free to abandon it occasionally when they wish. This is the hallmark of the technology-loving romantic in all ages.  There is no conflict between romantics and intellectuals, but there is a core difference between romantics and realists. Both romantics and realists love precision and logic. The realist is always affraid to transcend or abandon them, but the romantic is not always bound by such petty bourgeois shakles.

So what does the non-romantic, non-postmodern grammarian do in the face of profuse multicultural diversity and definitional flexibility or dearth when using somewhat usefull well-known terminology like modifier-complement? The answer is definition. It is not arbitrariness. It is rather a courtesy to the readers so they do not need to grope around deducing definitions from examples. In the table (report.dbf, acdfunc.dbf) of grammatical relations for DR grammar, each relation is attributed as modifier or complement or other. DR syntax simply chooses a common way of referring to adnominal genitives as modifiers, although the opposite choice (complements) would cause no particular disturbance.  In the table, the genitive relations are adnominal modifiers (of course nouns with genitive case have a number of other functions). There is a second, broader meaning of complements that fits some genitives. But even though some may feel strongly that that system should be applied, it is sloppy as a system overall because many genitives are neither modifiers nor complements in any clear-cut sense. The mixed classification (some modifiers and some complements) is the more insightful, mushier route. How do you classify the common subjective genitive? As a modifier or a complement? As a subject? I have never seen anyone formally classify the genitive as the subject of a noun and attract ridicule. One of the common mistakes of modern grammarians is sometimes to prefer to classify some kind of imaginary transformation instead of the actual specimen before them. They see relative clauses in phrases without any relative pronouns or finite verbs, etc. They consider this helpful, suggestive and insightful, pedagogical. In contrast, realists think that calling a cow a hourse because it is a big domestic mammel with four legs is irritating and counterproductive.





', 3651, 8, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'J', N'M', N'J', N's', N'attributive substantivizer=modifier of a substantival head, including article   ', 9, N'Substantivizers are depedents of substantivized heads only, as opposed to adverbial modifiers of verbs, adverbs and adjectives. They could be called S-Modifiers. Substantivized refers to the head''s head component function. Substantivizers are not to be confused with modifiers of substantivals, which refers to the head''s dependency relation/role in its matrix.

The primary substantive modifiers are
1. attributive	fpair=JV
2. geintive		fpair=Ss
3. appositive	fpair=Ss (epexegetical/npend)


DR syntax classifies all genitive dependents in the adnominal genitive relation as modifiers, not complements.
Although most modern grammarians consider attributive adjectives and appositives as adnominal modifiers, because they are case concordant with their head, modern grammarians are severly divided on whether Greek genitive dependents of nouns are modifiers or complements.  (In DR syntax, verbs often take genitive noun as either genitive objects or adverbial genitive modifiers. And prepositions, adverbs and adjectives also take genitive objects.) The majority of modern grammarians, by my estimation, think of adnominal genitives as modifiers. But some grammarians think of them as complements, and many think of some adnominal genitives as complements and others as modifiers. The two most obvious ones are objective genitive (complement) and attributive genitive (modifier), identified semantically rather than morphologically or syntactically.  In the main, the modifier-complement divide is clear. But at the bottom 15% it mushes out and varies from author to author and language to language. Modifiers are supposed to limit, but naturally complements also limit. Complements are supposed to complete the expression, but of course modifiers also help complete the picture for the expression. These are definitions that satisfy the fresh thinker but not the exact methodical thinker. 


Antipostmodern rant below.
"Modern" grammar is actually postmodern (i.e. romantic) and as such generally hostile to pushing sterile objectivity and definitions too far, preferring insight and freshness over dry rigor. It is almost always comfortable with unexpressed fuzzy edges, which are more natural and lifelike than boring mathematical pedantic precision.

The average postmodern will naturally object vociferously to this romantic characterization. How can the highly educated, highly intellectual scientific technical age of computers and theory be mushy?  It is true that postmoderns are full of love for lots of precision and logic, which they regard as proof of their opinions. But in a contest between precision and mush, mush sometimes wins out. How can this be? They use precision and logic when they want to, when it suits them, often to snow students. But they also feel free to abandon it occasionally when they wish. This is the hallmark of the technology-loving romantic in all ages.  There is no conflict between romantics and intellectuals, but there is a core difference between romantics and realists. Both romantics and realists love precision and logic. The realist is always affraid to transcend or abandon them, but the romantic is not always bound by such petty bourgeois shakles.

So what does the non-romantic, non-postmodern grammarian do in the face of profuse multicultural diversity and definitional flexibility or dearth when using somewhat usefull well-known terminology like modifier-complement? The answer is definition. It is not arbitrariness. It is rather a courtesy to the readers so they do not need to grope around deducing definitions from examples. In the table (report.dbf, acdfunc.dbf) of grammatical relations for DR grammar, each relation is attributed as modifier or complement or other. DR syntax simply chooses a common way of referring to adnominal genitives as modifiers, although the opposite choice (complements) would cause no particular disturbance.  In the table, the genitive relations are adnominal modifiers (of course nouns with genitive case have a number of other functions). There is a second, broader meaning of complements that fits some genitives. But even though some may feel strongly that that system should be applied, it is sloppy as a system overall because many genitives are neither modifiers nor complements in any clear-cut sense. The mixed classification (some modifiers and some complements) is the more insightful, mushier route. How do you classify the common subjective genitive? As a modifier or a complement? As a subject? I have never seen anyone formally classify the genitive as the subject of a noun and attract ridicule. One of the common mistakes of modern grammarians is sometimes to prefer to classify some kind of imaginary transformation instead of the actual specimen before them. They see relative clauses in phrases without any relative pronouns or finite verbs, etc. They consider this helpful, suggestive and insightful, pedagogical. In contrast, realists think that calling a cow a hourse because it is a big domestic mammel with four legs is irritating and counterproductive.





', 9310, 21, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'B', N'M', N'B', N'x', N'adverbial modifier (adjunct) of verbs, (or of adverbs, adjectives, even nouns)  ', 10, NULL, 8457, 19, NULL);

INSERT INTO [acdfunc] ([ACDFUNC], [AC], [DFUNC], [XHFUNC], [DESCR], [ROWORD], [COMMENT], [CNT], [PCT], [REPDER4]) VALUES (N'C', N'C', N'C', N'x', N'conjunctival                                                                    ', 11, NULL, 5665, 12, N'*conjunctions dfunc=C

*Licensing conditions
*gnt.dfunc=''C''
*gnt.kaigrp>0 on the conjunctive for GREL=BOTH/K
*2 conjunctives with same kaigrp,hdptr for report=BTHI
*lexeme.conjtyp>0
*gnt6.hdptr and gn6.fragment (to switch SCONJ to MCONJ
*gnt6.dfunc=S for QCONJ with EI

*SELECT PADR(IIF(b.kaigrp=b.hdptr,''BOTH'',''K'')+CHRTRAN(b.hlxcat,''P'',''B''),5) as reporta,b.hlxcat,b.* from gnt a,gnt b WHERE b.dfunc=''C'' AND b.kaigrp>0 AND b.hdptr>0 AND a.gntnum=b.kaigrp INTO CURSOR temp1
SELECT PADR(IIF(b.kaigrp=b.hdptr,''BOTH'',''K'')+b.hlxcat,5) as reporta,b.hlxcat,b.* from gnt a,gnt b ;
	WHERE b.dfunc=''C'' AND b.kaigrp>0 AND b.hdptr>0 AND a.gntnum=b.kaigrp INTO CURSOR temp1
DO fillreporta


*BTHIV/J are internal BOTH that double with grel=K on the same head (the only exception with two coordinating conjunctions on the same head)
*	but the BTHI follows the coordinating conjunction. There are only 2 of them.
SELECT ''BTHI''+c.lxcat as reporta,b.* FROM gnt a,gnt b,gnt c WHERE c.gntnum=b.hdptr AND a.kaigrp>0 AND a.dfunc=''C'' ;
	AND a.kaigrp=b.kaigrp AND a.hdptr=b.hdptr AND a.gntnum2<b.gntnum2 INTO CURSOR temp1
DO fillreporta


REPLACE reporta WITH ''MCONJ'' FOR dfunc=''C'' AND kaigrp=0 AND lexeme.conjtyp$''CIi''
REPLACE reporta WITH ''QCONJ'' FOR dfunc=''C'' AND kaigrp=0 AND lexeme.conjtyp$''Q''
REPLACE reporta WITH ''SCONJ'' FOR dfunc=''C'' AND kaigrp=0 AND lexeme.conjtyp$''SsXx''
*If lexical SCONJ reports to independent clause and is not a fragment, then it defaults to MCONJ
REPLACE reporta WITH ''MCONJ'' FOR dfunc=''C'' AND kaigrp=0 AND lexeme.conjtyp$''s'' AND gnt6.hdptr=0 AND gnt6.fragment='' ''

*These 7 uses of EI below for QCONJ cannot be deduced from syntactical or morphological clues 
*	because both lcass=f and claustyp=Q/S with dfunc=S have subordinator EI
*SELECT b.report,a.dfunc,a.grel,a.report,COUNT(*),a.hclass FROM gnt a,gnt b WHERE b.lemma=''EI '' AND b.dfunc=''C'' AND a.gntnum=b.hdptr GROUP BY a.dfunc,a.grel,a.report,b.report,a.hclass
*Therefore the immitation process has to resort to semantic clues (extra syntactical, extra lexical)
replace reporta WITH ''QCONJ'', justreas with 40 FOR dfunc=''C'' AND kaigrp=0 and lemma=''EI '' AND semfunc=''WHTHR''');

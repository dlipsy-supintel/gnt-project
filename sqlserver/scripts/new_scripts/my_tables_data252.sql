INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (7, 16, 16, 13121, N'proclitic remains unaccented as a default                                       ', N'SELECT * FROM tempdbf1a where ipacctyp=''P'' AND accrul2=0 INTO CURSOR temp1', N'P', N'N', NULL, N'1', 9);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (5, 14, 14, 106, N'proclitic b4 enclitic (except EIMI/SU) is throwback oxytone acute               ', N'SELECT a.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''PM'' AND (a.iacctyp2=''E'' OR b.iacctypduo=''eE'') INTO CURSOR temp1', N'P', N'A', N'*accrul2=14
Most proclitic before metaclitics default to unaccented (accrul2=16), but there are 2 kinds of oxytone proclitics that do not:
	1.accrul2= 16 oxytone acute throwback before enclitics of class TCo (particle GE, PWS, POTE , conjunction TE, adjectival pronooun TIS.  
	2.accrul2=15 emphatic meaning "no" (accrul2d=17) before punctuation, OU or ALLA.
SELECT iacctypduo,linkbreak,COUNT(*),accrul2,class2,lemma2,MIN(ntword2),MAX(ntword2) FROM tempdbf1a WHERE ipacctypdu=''PM'' GROUP BY iacctypduo,linkbreak,accrul2,class2,lemma2

*proclitic before enclitic with class=TCo'': the remainder of the accented proclitics
SELECT * FROM tempdbf1a where ipacctypdu=''PM'' AND class2$''TCo'' INTO CURSOR temp1

All accented proclitic before enclitic has class2=TCo, accrul2d=6
All unaccented proclitic before enclitic has class2=fO, accrul2d=3
The only other initial proclitic in an adjacent pair iacctypduo is accented OU="no", accrul2=3

SELECT lemma2,COUNT(*) FROM tempdbf1a WHERE gntnum in (SELECT gntnum FROM acclink WHERE accrul2=2) GROUP BY lemma2
GE,POTE,PWS particle
TE	conjunction
TIS grave 

*current accrul2sql
SELECT * FROM tempdbf1a WHERE ipacctypdu=''PM''AND NOT LEFT(lemma2,5)$''SU   ,EIMI '' INTO CURSOR temp1
*previous accrulsql, which seems to be cheating circular using the output fact of accent as input, which is to be determined.
SELECT a.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''PM'' AND (a.iacctyp2=''E'' OR b.iacctypduo=''eE'') INTO CURSOR temp1
*before that it was mistakenly thought that the 106 selection depended on the class of the second member,
	but that is an accidental consequence of the 2 unenclitic type lemmas and the set of pairs participating in accrul2=14.

Originally it was thought that this accrul2=14 depended on the class of the enclitic,
proclitic before enclitic with class=TCo receives throwback oxytone acute
SELECT * FROM tempdbf1a where ipacctypdu=''PM'' AND class2$''TCo'' INTO CURSOR temp1.
But then it was discovered that  accrul2=14 is for metaclitic second member other that EIMI/SU unenclitic type.
SELECT a.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''PM'' AND (a.iacctyp2=''E'' OR b.iacctypduo=''eE'') INTO CURSOR temp1
', N'1', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (6, 15, 15, 17, N'oxytone proclitic OU meaning "no" (before punctuation, OU, ALLA)                ', N'SELECT * FROM tempdbf1a where ipacctypdu=''P'' AND ntword=''OU '' AND (punct OR ntword2=''OU '' OR ntword2=''ALLA '') INTO CURSOR temp1', N'P', N'P', N'This is unproclitic. It is like unenclitic, both becoming nonclitic, because it loses its link status and thus is not really pro anything.
It would be possible to invent a new unproclitic iacctyp=i for this OU, but it is not as elaborate as iacctyp=I
because those accents are distinctive (not oxytone)
but OU is oxytone like the other nonclitics.
So such an invention would be overkill.
', N'1', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (8, 17, 17, 1363, N'unaccented elided preposition, article or conjunction remains unaccented        ', N'SELECT * FROM tempdbf1a where ipacctypdu=''U'' INTO CURSOR temp1', N'U', N'N', NULL, N'1', 1);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (9, 18, 18, 17, N'elided TOUT before unenclitic ESTIN                                             ', N'SELECT * FROM tempdbf1a where ntword=''TOUT '' INTO CURSOR temp1', N'T', N'N', NULL, N'1', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (10, 19, 19, 1099, N'throwback: 2nd accent on proparoxytone/properispomeon nonclitic before enclitic ', N'SELECT t.* FROM tempdbf1a t,tempdbf1a u WHERE t.gntnum+1=u.gntnum AND t.cacctyp$''3C'' AND (u.cacctyp='' '' OR u.ipacctypdu=''MM'') AND t.ipacctypdu=''NM'' INTO CURSOR temp1', N'N', N'N', N'ACCRUL2=6 second accent on nonclitic (with cacctyp=3/C and iacctyp=2) before metaclitic (ipacctypdu=NM)
properispomenon or proparoxytone nonclitic before metaclitic takes the second accent
	if the metaclitic is unaccented iacctyp2=E or if the metaclitic is doubled (which causes the metaclitic in the pair to be iacctyp2=e)
	but not if the

SELECT t.gntnum,t.cacctyp,t.cacctyp2,t.ntword2,t.class,u.ipacctypdu FROM tempdbf1a t,tempdbf1a u,acclink a ;
	WHERE t.gntnum+1=u.gntnum AND a.gntnum=t.gntnum AND t.cacctyp$''3C'' AND t.ipacctypdu=''NM'';
	AND (u.cacctyp='' '' OR u.ipacctypdu=''MM'')

There is a condition on the metaclitic.
1. unaccented (i.e. ipacctyp2=E
2. or double ipacctyp string =NMM nonclitic followed by 2 metaclitics (which makes the first metaclitic oxytone.

Excluded string=NI (accent type = paroxitone ESTIN or perispomenon SOU
Excluded string=NMN where the metaclitic is oxytone due to rule 28 but does not cause the throwback second accent 

SELECT a.accrul2,b.accrul2,COUNT(*) FROM acclink a,acclink b WHERE a.gntnum+1=b.gntnum GROUP BY a.accrul2,b.accrul2
BROWSE LAST FOR accrul2_a=6
accrul2_b is 25 (8), 28 (1090) 31 (1), but 25 and 28 are paired with many other accrul2
SELECT t.iacctypduo,COUNT(*) FROM tempdbf1a t,acclink a WHERE a.gntnum=t.gntnum AND a.accrul2=6 GROUP BY t.iacctypduo
SELECT t.iacctypduo,COUNT(*),a.accrul2 FROM tempdbf1a t,acclink a WHERE a.gntnum=t.gntnum AND (t.accrul2=6 OR t.iacctypduo$''2E,2e'') GROUP BY t.iacctypduo,a.accrul2
*2E-2e and accrul6 are synonymous

', N'1', 1);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (11, 22, 22, 36070, N'oxytone nonclitic defaults to grave lacking one of the 2 acute conditions (20-21', N'sele * from tempdbf1a where ipacctypdu=''N'' AND cacctyp=''O'' AND accrul2=0 into cursor temp1', N'N', N'G', NULL, N'1', 26);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (11, 20, 20, 1150, N'oxytone nonclitic before unaccented enclitic or 2 enclitics is throwback acute  ', N'SELECT a.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''NM'' AND a.cacctyp=''O'' AND b.iacctyp<>''I'' AND (b.ipacctypdu=''MM'' OR a.iacctyp2=''E'') into cursor temp1', N'N', N'A', N'*All NMM
SELECT a.accent,b.ntword2,a.* FROM tempdbf1a a,tempdbf1a b ;
	WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''NM'' AND b.ipacctypdu=''MM'' AND a.cacctyp=''O'' AND b.iacctyp<>''I''
24

SELECT iacctypduo,accrul2,accent,COUNT(*),MIN(lemma2),MAX(lemma2) FROM tempdbf1a ;
	WHERE iacctyp=''N'' AND cacctyp=''O'' AND ipacctyp2=''M'' GROUP BY iacctypduo,accent,accrul2

Accrul=7,8,9
7 The norm for oxytone nonclitic before unaccented enclitic is acute (1126)  A/ EISIN
8 The norm for oxytone nonclitic before accented metaclitic is grave (111) APO\ SOU~, A\ EISI/IN 
9 But the oxytone nonclitic before 2 enclitics (not counting unenclitics) is acute (24)
But if the enclitic is TIS or followed by an enclitic, the oxytone nonclitic is accute (6, 18)  
	ANJ/R TI/S ESTIN, DE/ POU/ TIS

normally oxytone nonclitic before enclitic is accute
DE/  POU/, ANJ/R TI/S, A/ ESIN, A/N TI 

A/ EISIN
A\ EISI/IN

This determination
	1. acute oxy N before unaccented E (new accrul 8) 1st output of sql NE
	2. and grave oxy N before I or accented e (new accrul2=7) 2nd and 4th output of sql NI,NeG
	3. but acute oxy N before I or accented ee  (new accrul2=9) 3rd output of sql NeA
		sounds simple and avoids the squirrly TIS as a determinant,
		but the defect is that it is circular
		because it does not explain why the metaclitic is accented, except for the 2 metaclitics
		but supposedly that is legit because that part is explained by sections 4-5-6
The order goes this way.
1. I because of sect 4
2. accented e or ee because of sections 4-5
3. E defaults because of section 6

accrul2=25,26 (basically 25 by itself0 make MM oxytone accute and also make oxytone N before MM accute
		



normally oxytone nonclitic before accented enclitic is grave (default accrul2=7) KAI\ SOI/, UPO\SOU~
	but if the following accented enclitic is partitive TIS UPOthe oxytone nonclitic is accute as if the TIS were unaccented.
	
It would be ideal if accrul2=20/22 could be distinguished by lemma and the rule description could be so stated, but it is not possible.
Oxytone nonclitic followed by single enclitic can  be  either accrul2=20 acute if the enclitic ESMAN is unaccented or accrul2=22 grave if enclitic ESMEN is accented. This follows from the enclitic accent throwback. The acute is a throwback, a vestitual mixture of the oxytone and the enclitic accent, but the grave is  not throwback (because the enclitic keeps its accent instead of throwing it back). The 4 throwback rules are 9,14,19,20.
It is not  legitimate for rules to be  circular, the outcome accent depending on codes for the accent.
accrul2=20/22 escape this trap by using the accent of the second member, which is an enclitic, which is determined by an earlier rule.', N'1', 1);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (11, 21, 21, 2804, N'nonclitic TIS,TI,INATI or oxytone-followed-by-punct is acute and breaks the link', N'SELECT * FROM tempdbf1a WHERE iacctyp=''N'' AND cacctyp=''O'' AND (punct OR left(lemma,6) $''TIS   ,INATI '' AND NOT iacctyp2$''Ee'' ) into cursor temp1', N'N', N'A', N'The TIS/TI must not be followed by enclitic because that is a link (in accrul2=8) and accrul2=9 is a break.
Some oxytone TIS are in accrul2=8 if linked to the following enclitic', N'1', 2);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (12, 23, 23, 78246, N'nonoxytone nonclitic links to following enclitic, breaks otherwise              ', N'sele * from tempdbf1a where ipacctypdu=''N'' AND accrul2=0 into cursor temp1', N'N', N'N', NULL, N'1', 57);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (13, 24, 24, 17, N'unaccented Hebrew words                                                         ', N'sele * from tempdbf1a where iacctyp=''H'' into cursor temp1', N'H', N'N', NULL, N'1', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 1, 1, 150, N'metaclitic EIMI/SU after proclitic is unenclitic type                           ', N'SELECT b.*  FROM tempdbf1a a INNER JOIN gnt b ON a.gntnum+1=b.gntnum WHERE a.ipacctypdu=''PM'' AND LEFT(a.lemma2,5)$''EIMI ,SU   '' INTO CURSOR temp1', N'M', N'P', N'accrul2=1 metaclitic EIMI/SU after proclitic is unenclitic type   
This means that these are the only 2 lemmas that are licensed for this rule
and if the inflections are ESTIN or SOU they must be unenclitic,
	otherwise they are normal oxytone, which may be acute or grave depending on punctuation.

*former sql accrul2=1 OUK before EIMI before 15May24 when accrul2=1 was completely changed
SELECT gntnum+1 as gntnum FROM tempdbf1a where lemma2=''EIMI '' AND ntword=''OUK '' AND ipacctyp2=''M'' into cursor temp1

An unenclitic type rule is a contextual accent rule where the metaclitic is accented and is unenclitic if possible (i.e. ESTIN/SOU)
	so that ESTI/N or SOU/ or unaccented enclitic never occur in this rule.
All unenclitics are in this section 1, but accented enclitics may be in section 1,2,3 but all unaccented enclitics are all in section 4.

SELECT a.lemma,c.*,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum+1=b.gntnum AND b.iacctyp$''IEe'' INNER JOIN carap c ON c.gntnum=b.gntnum WHERE a.negmo=''O'' AND a.lemma=''OU '' AND b.lemma<>''EIMI ''
*0
Although metaclitic EIMI appears to be a condition on accrul2=1, it is not.
It is merely an absolute GNT Greek rule that negative OU never appears before any other metaclitic.
This is not a rule invented by grammarians or an accent rule. It is a rule strictly practiced by Greek writers of the GNT.
Tellingly, accrul1 is frequently broken by MJ with GE, ME, TIS, SE, POU

SELECT a.lemma,b.lemma,c.accrul2,c.iacctypduo,b.ntword,COUNT(*) FROM gnt a INNER JOIN gnt b ON a.gntnum+1=b.gntnum AND b.iacctyp$''IEe'' ;
	INNER JOIN carap c ON c.gntnum=b.gntnum WHERE a.iacctyp$''Pp'' GROUP BY a.lemma,b.lemma,c.accrul2,c.iacctypduo,b.ntword
*40
This new revealing SQL shows that all proclitic before unenclitic type lexeme has unenclitic type accent on the second inflection.
It includes ALL of accrul2=1, some of accrul2=2 (proclitic prepositions) and some of accrul2=4 (before proclitic EI)

SELECT a.lemma,b.lemma,c.accrul2,c.iacctypduo,b.ntword,COUNT(*) FROM gnt a INNER JOIN gnt b ON a.gntnum+1=b.gntnum AND b.iacctyp$''IEe'' ;
	INNER JOIN carap c ON c.gntnum=b.gntnum WHERE (a.iacctyp$''Pp'' OR a.class=''P'') GROUP BY a.lemma,b.lemma,c.accrul2,c.iacctypduo,b.ntword
*89 This SQL shows that all accrul2=1 and 2 can be combined into 1 accrul2.  TODO* [reject the combin because conditions are different
BROWSE LAST FOR (lemma_b=''SU '' OR lemma_b=''EIMI '') AND accrul2>7
*2 the 2 PROS SE exceptions with exceptional accrul2=10
SELECT a.lemma,b.lemma,c.accrul2,c.iacctypduo,b.ntword,COUNT(*) FROM gnt a INNER JOIN gnt b ON a.gntnum+1=b.gntnum AND b.iacctyp$''IEe'' ;
	INNER JOIN carap c ON c.gntnum=b.gntnum inner join infl i on i.mword=a.nword WHERE (a.iacctyp$''Pp'' OR a.class$''MP'' and i.cacctyp$''O '') GROUP BY a.lemma,b.lemma,c.accrul2,c.iacctypduo,b.ntword
Apparently the best argument for NOT combinint acrul2=1,2 is that into general proclitic-oxytone preposition meets enlitic
	is that  accrul2=1 works for unrestricted metaclitic as a rule
	but accrul2=2 is restricted to metaclitic=SU.
	accrul2
SELECT a.lemma,c.accrul2,COUNT(*),p.lemma,cp.iacctypduo,cp.accrul2,ap.descr,MIN(a.gntnum),MIN(a.bkchapvers),MIN(a.ntword) ;
	FROM carap c INNER JOIN gnt a ON a.gntnum=c.gntnum AND a.iacctyp$''IEe'' ;
	INNER JOIN gnt p ON p.gntnum+1=a.gntnum AND p.iacctyp$''pP'' inner JOIN carap cp ON cp.gntnum=p.gntnum ;
	INNER JOIN accrul2 ap ON ap.accrul2=cp.accrul2 GROUP BY cp.accrul2,a.lemma,c.accrul2,p.lemma,cp.iacctypduo,ap.descr INTO CURSOR allPEpairs
*18
TODO*[new acc2sql finished 15May24], reorganize accrul2=1,2,4, 7 so that all unencitic type metaclitic after proclitic (accrul=1,2,4,7) are in accrul2=1
and restrict accrul2=2 to SU after oxy prep, and remove EI from accrul2=4, and move O SE from accrul7 to accrul1.
There will be 3 combos: pE 14-13, pe 14-9 and Pe/PI 16-1
1. 16-1 Pe/PI is for all unenclitic type metaclitic before proclitic. Most common OUK ESTIN
2a. 14-9 pE is for non unenclitic type metaclitic (not followed by enclitic) before proclitic. Most common EI TIS
2b. 14-13 pe is for all double enclitic before proclitic (EI TIS) only 

*13May24 Initial back prep for the changes to accrul2.acc2sql:
SELECT * FROM accrul2 INTO dbf accrul2bk9
SELECT * FROM carap
*138167
SELECT * FROM carap UNION sele * FROM carapbk2
*138167
SELECT * FROM acchain
*83491
SELECT * FROM acchain UNION sele * FROM acchainbk2
*83491
*I removed accrul2 from accrul2.prg and reran it.

*The first difficulty with accrul2.prg is that its determinants are restricted to the word pair, of which the carap.gntnum is the first member,
	but the tempdbf1a.dbf lacks the iacctyp of the prior occurrence,
	which is precicely one of the determinants of the new proposed accrul2=1.
*No this imagined difficulty is easily overcome by taking tempdbf1a and a prior tempdbf1a in acc2sql.

	
', N'2', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 2, 2, 97, N'metaclitic SU is unenclitic type after oxytone preposition                      ', N'SELECT b.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum2=b.gntnum AND a.class$''PM'' AND a.iacctyp=''N'' AND b.lemma=''SU '' AND a.cacctyp=''O'' AND b.cacctyp>'' '' INTO CURSOR temp1', N'M', N'P', N'former sql before 15May24
SELECT b.* FROM tempdbf1a a,tempdbf1a b WHERE a.cacctyp$''O '' AND b.cacctyp+LEFT(b.ntword,4)$''PSOU ,OSOI ,OSE  '' AND a.class$''PM'' AND b.lemma=''SU '' AND a.gntnum+1=b.gntnum INTO CURSOR temp1

Accrul2=2 enclitic oblique EGW/SU immediately after proper preposition or METAXU have unencltic type accents except PROS ME.

This any proper preposition (they are all oxytone) or oxytone METAXU followed by ME,MOI,MOU,SE,SOI,SOU takes the accent (unenclitic if possible)
	except ME in PROS ME (regular enclitic default to unaccented metaclitic accrul2=13) is exempted categorically from rule 2
	and there are 2 editorial exceptional instances where SE in PROS SE where SE remains unaccented (accrul2=10)
Nobody knows why.
These 2 fall in the tiny arbitrary unaccented exceptional accrul2=10,11,12 with 6 occurrences.
These 6 should be corrected if the text editors would do a more consistent job and publish their rules.

SELECT z.word,c.*,x.casegov,y.case,y.class,x.ntword,i.cacctyp,y.ntword,a.descr FROM gnt x INNER JOIN gnt y on x.gntnum+1=y.gntnum AND y.iacctyp$''IEe'' ;
	INNER JOIN infl i ON i.mword=x.ntword AND i.cacctyp$'' O'' INNER JOIN carap c ON c.gntnum=y.gntnum ;
	INNER JOIN accrul2 a ON a.accrul2=c.accrul2 INNER JOIN gnt z ON x.gntnum+2=z.gntnum where x.class$''MP'';
	AND y.class=''O'' ORDER BY x.lemma,y.lemma
*124
BROWSE LAST FOR ntword_a=''PROS '' AND ntword_b=''SE ''
EMPROSQEN, ENWPION, OPISW also take enclitic unaccented MOU/SOU because they are not oxytone
ENEKEN also takes unenclitic SOU as edititorial emphatic accrul2=7 in Alex RM 8:36 but not in Byz.
Presumably CWRIS, EKTOS, ENTOS, PAREKTOS would also follow accrul2=2 if they took immediately following metaclitic objects.

*1May24 PROS ME.
Although SU and EGW both have metacitic oblique inflections,
	the GNT rule is that for all OP of EGW or of preposition other that PROS, non enclitic EMOU is used instead of enclitic MOU
	and therefore the only prepositional phrase (PP) with EGW as OP is PROS ME with no accent on enclitic ME.
This MOU/EMOU rule is an absolute rule of the GNT writers, not an accent rule, disovered, not invented by grammarians.
The GNT writers never use clitic EGW after KAI either (to trigger accrul2=4), 
and the editors make sure never to precede it with punctuation either (to triger accrul2=3).
MOU with the circumflex is not a GNT lexeme and never occurs.
The only place MOU accented at all (oxytone) is before another enclitic (accrul2=9).
Of course ME and MOI can''t take circumflex because they are short.
SELECT ntword,COUNT(*),c.accrul2,a.descr,e.dfunc,e.grel FROM gnt e,carap c,accrul2 a ;
	WHERE a.accrul2=c.accrul2 AND c.gntnum=e.gntnum and (word=''MOU '' OR word=''EMOU '' )GROUP BY ntword,c.accrul2,a.descr,e.dfunc,e.grel INTO CURSOR mou

The GNT authors alway substitute EX EMOU for EK MOU, just as they always substituted EK SOU~ for EK SOU with no accent,
	presumably, according to the miniscule accents,
	even though they used accented PROS SE but unaccented PROS ME,
	for reasons unknown
	other than perhaps that SOU has the unenclitic circumflex.
Note that, although MOU and EMOU seem similar are are used in place of eachother, MOU is a personal pronoun and thus never used adjectivally
	while EMOU is actually an adjective; so they have different uses and syntax.
While PROS ME, which never has the accet, appears at first glance to be similar to PROS SE 
	(which always has the accent and in fact the unenclitic type accent)
	PROS ME is not an exception to accrul2=2 (although I have been tempted to claim that it is)
	because SU is an unenclitic type lexeme but EGW is not an unenclitic type lexeme,
	but accrul2=2 is only for SU by definition (accrul2=1,2,5,6,7 only take the 2 unenclitic type lexemes),
	and none of the unenclitic type accrul2=1-7 ever even applies to (governs, identifies, includes) EGW.
	
SELECT ntword,COUNT(*),c.accrul2,c.iacctypduo,a.descr,e.dfunc,e.grel,e.class,e.lemma FROM gnt e,carap c,accrul2 a ;
	WHERE a.accrul2=c.accrul2 AND c.gntnum=e.gntnum and (lemma=''EGW '' AND case<>''N'' );
	GROUP BY ntword,c.accrul2,a.descr,e.dfunc,e.grel,c.iacctypduo,e.class,e.lemma INTO CURSOR mou
', N'2', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 3, 3, 56, N'metaclitic after  punctuation is unenclitic type                                ', N'SELECT ipacctypdu,cacctyp,* FROM tempdbf1a WHERE lpunct AND ipacctyp=''M'' AND accrul2=0 AND ipacctypdu<>''MM'' into cursor temp1', N'M', N'P', N'
accrul2=3 metaclitic after punctuation has unenclitic type accent.
SELECT c.*,m.* FROM carap c,gnt  p,gnt m  WHERE p.gntnum+1=m.gntnum AND m.iacctyp$''IEe'' AND p.class='' '' AND c.gntnum=m.gntnum ORDER BY m.lemma

Although accrul2=3 applies to all 10 metaclitic lemmas, for some reason, the editors only allow EIMI, FJMI, SOU and TIS after punctuations.
This is like accrul=3 is unlike accrul2=1,5,6,7 which are restricted by rule definition to 1 lexeme.

', N'2', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 4, 4, 38, N'metaclitic SU,EIMI, FJMI after KAI, ALL, J, OUDE, is unenclitic type            ', N'SELECT gntnum+1 as gntnum FROM tempdbf1a WHERE ipacctyp2=''M'' AND LEFT(ntword,5)$''KAI  ,ALL  ,ALLA ,J    ,OUDE '' AND LEFT(lemma2,5)$''EIMI ,FJMI ,SU   '' AND cacctyp2>'' '' INTO CURSOR temp1', N'M', N'P', N'1May24 accrul2=4
SELECT e.lemma,c.accrul2,COUNT(*),MIN(d.word),MAX(d.word),COUNT(distinct d.word) FROM carap c INNER JOIN gnt e ON e.gntnum=c.gntnum AND e.iacctyp$''EeI'' INNER JOIN gnt d ON d.gntnum+1=e.gntnum and LEFT(d.ntword,5)$''EI   ,KAI  ,ALL  ,ALLA ,J    ,OUDE '' GROUP BY e.lemma,c.accrul2 INTO CURSOR temp1
SELECT e.lemma,c.accrul2,e.iacctyp,COUNT(*),MIN(d.word),MAX(d.word),COUNT(distinct d.word),MIN(e.iacctyp),MAX(e.iacctyp);
	FROM carap c INNER JOIN gnt e ON e.gntnum=c.gntnum AND e.iacctyp$''EeI'' ;
	INNER JOIN gnt d ON d.gntnum+1=e.gntnum and LEFT(d.ntword,5)$''EI   ,KAI  ,ALL  ,ALLA ,J    ,OUDE '' ;
	GROUP BY e.lemma,c.accrul2,e.iacctyp INTO CURSOR temp1
*12
Unlike accrul2=3 (which also includes metaclitic lexemes other than the unenclitic type lexemes EIMI and SOU)
	the lexeme RESTRICTIONS of accrul2=4 are a restrictive PART of this squirrly RULE ITSELF, not coincidental
	because there are a number of instances of PWS ,GE, TE, TIS  that have the prior KAI trigger (in fact the majority are TIS),
	yet do not trigger the unenclitic type accent rule accrul2=4 (i.e. the metaclitic remains unaccented).
	
This is the only accrul2 that has such a squirry feature, along with other fatal defects as follows:
Contextual Accent rule=4 is probably the most horrible, arbitrary, irrational and inconsistent of all the contextual accent rules
and would ideally be eliminated if text editors published their accent rules and followed them
	much as they do with punctuation
	finally admitting that none of the accents are reliably ancient or have any trail back to the autograph
	and ancient, in this case is just an Orwellian word to fool text buyers into believing that these accents might come from the autograph.
Accents and punctuations were not introduced with any regularity into GNT manuscripts until the miniscules about the 9th century
	and that even if accents happen to appear in uncials,
		they were not any more original or inspired than punctuation and not even contemporary with the Uncials,
		but inserted by later copyists from the miniscules.
Not 1 GNT reader in 10,000 knows all the accent rules
	and no 2 manuscripts have exactly the same accents
	and not 1 out of 10,000 GNT readers would notice or care
	if the GNT accent rules were regularized, published and followed.
This is an easy programmatic task for an ordinary programmer once the rules are decided.
Of all the accent rules, this condemnation is probably most true of accrul2=4.
The proof of that is that even accrul2 is never consistently applied by any editor
and  no GNT scolar has ever complained about this inconsistency,
	although DA Carson, who wrote the best GNT accent book, was very observant and careful and mentions it.
', N'2', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 6, 10, 9, N'editorial EIMI=exists is unenclitic type                                        ', N'SELECT * FROM tempdbf1a WHERE lemma=''EIMI '' AND ipacctyp=''M'' AND accrul2=0 AND cacctyp>'' '' into cursor temp1', N'M', N'P', N'accrul2=6 editorial EIMI=exists is  unenclitic type. See studies 19Apr24

The alleged 5 conditions for unenclitic ESTIN were already attempted in 2011
	but were always bogus and circular.
4 of  these conitions (accrul2=1,3,4,5) are accurate and objective,
	but  the 5th condition (accrul2=6): gnt.predtyp2=13 "virtually bare(nothing but conj/neg/parenthesis), link"
	is doubly false because
	1. some NU editorial NU accrul2=6 are NOT bare but some are bare
	2. some NU clitic EIMI in NU with accrul2<>2 are NOT bare but some are bare
	3. A number of these clitic EIMI are accented differently in TRS/Patriarchal
	See studies for  proof.
These proofs confirm DA Carson''s claim that unclitic type EIMI (accrul2=6) are editorial (arbitrary) like accrul2=7
	', N'e', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 5, 5, 17, N'ESTIN after TOUT (i.e.) is paroxytone unenclitic and breaks the link            ', N'SELECT gntnum+1 as gntnum FROM tempdbf1a WHERE ntword=''TOUT '' into cursor temp1', N'M', N'P', NULL, N'2', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (1, 7, 12, 19, N'parallel editorial emphatic metaclitic SE/SOI/SOU is unenclitic typ             ', N'SELECT * FROM tempdbf1a WHERE lemma=''SU '' AND ipacctyp=''M'' AND accrul2=0 AND cacctyp>'' '' into cursor temp1', N'M', N'P', N'8Apr24
These are NU editorial emphatic accents, not followed by the Patriarchal editors. See caraptrnu.dbf under accrul2=7
Originally I had billed rule 7 as a strictly Alexandrian editorial clitic accent rule,
	but then upon closer visual comparision with the TR, which I do not have digitize, 
	I discovered that Scrivener also rarely gives the unenclitic type accent to SU inflections too
	which makes it a more genenral rule (althouh one I disapprove of because it is only available for 2 lexemes 
	and thus arbitrary, and accents are not original dispite what scolars pretend.
It is still a notable fact that there are only 2 unenclitic inflections, ESTIN and SOU
	and their clitic lexemes are the only inflections to which the 2 editorial rule 

The reason they are irrational, arbitrary and subjective is because the other 99.9% of GNT do not access this editorial emphatic option 
	so this 0.1% does not need it either as shown by Shrivener and Ralf.
SELECT c.iacctypduo,g.* FROM gnt g INNER JOIN carap c ON g.gntnum=c.gntnum WHERE accrul2=7
*19 oblique unenclitic type inflections (iacctyp=I/e) of SU whose accents are not explained by the 6 regular unenclitic type metaclitic rules in accrul2=1-6.

*a few of these below are now wrong, see SQL above
MT 7: 4 	3621	SOU
MT 7: 5 	3621	SOU
MT18:33	12385	SE
MT27:19	19686	DIKAIw
LK 4: 7		36770	EMOU
LK 9:33	42355	MWuSEI        
LK14: 9	47079	AUTON
JN 7: 3		? emphatic Patriarchal has no accent
JN17: 1	70072 UION Patriarchal has no accent
JN17: 3	70113 IJSOUN Patriarchal has no accent
AC 5: 4		parallel not too clear probably the Holy Spirit 
AC26:29	92733 but this time Patriarchal has accnt (both editorial traditions are somewhat subjective)
', N'e', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (2, 8, 6, 297, N'dissyllabic enclitic after paroxyton grav anapest. breaks if TINWN or b4 punct  ', N'SELECT b.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''NM'' AND b.sylcnt=2 AND a.cacctyp=''A'' and a.cacctyp2<>''A'' and b.ipacctypdu<>''MM'' into cursor temp1', N'M', N'P', N'*accrul2=20 NMM
SELECT a.cacctyp,a.iacctyp,b.sylcnt,b.iacctypduo,b.cacctyp,b.accent,b.punct,b.sylcnt,MIN(b.ntword),MAX(b.ntword),COUNT(*) FROM acclink l,tempdbf1a a,tempdbf1a b WHERE a.gntnum=l.gntnum AND b.accrul2=20 AND a.gntnum+1=b.gntnum;
	GROUP BY a.cacctyp,b.sylcnt,a.iacctyp,b.iacctypduo,b.cacctyp,b.accent,b.punct,b.sylcnt
This is the anapestic pattern

earlier this was split intwo because it had both grave and acute, but there are already 7 other accrul2 with both grave and accute: 3,13,14,15,16,17,19
and they have gravacut=P or p; so they are now recombined
SELECT b.* FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.ipacctypdu=''NM'' AND b.sylcnt=2 AND a.cacctyp=''A'' and a.cacctyp2<>''A'' and b.ipacctypdu<>''MM'' AND (not b.oxy OR b.punct) into cursor temp1

accrul2=16 always links with accrul2=24 or 27 and these always follow 16 with iacctypduo=Ne
accrul2=24 generally paroxytone nonclitic forms an accent link, without changing accent, with the following dissyllabic metaclitic, 
	forms of EIMI, FJMI, POTE, TIS,
	which becomes ultima and never unenclitic
	to give the characteristic accent-non/ non-accent trochaic rhythm.
However, the link is broken/overridden by the metaclitic becoming unclitic paroxytone ESTIN
	via exceptional existence override accrul2=21 (possibly done by the editor)
 
 
 SELECT a.iacctypduo,b.accrul2,s.cacctyp,t.cacctyp,COUNT(*),r.descr,b.iacctypduo FROM acclink a,acclink b,accrul2 r,tempdbf1a s,tempdbf1a t WHERE s.gntnum=a.gntnum AND t.gntnum=b.gntnum AND b.accrul2=r.accrul2o AND a.accrul2=16 AND a.gntnum+1=b.gntnum GROUP BY a.iacctypduo,b.accrul2,r.descr,b.iacctypduo,s.cacctyp,t.cacctyp


generally dissyllabic metaclitic after paroxytone nonclitic will have the ultima accent (-..-)
	(oxytone if 
	
Generally paroxytone nonclitic ', N'2', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (3, 9, 9, 51, N'double enclitic:enclitic w throwback acute from following unaccented enclitic   ', N'SELECT t.* FROM tempdbf1a t WHERE accrul2=0 AND ipacctypdu=''MM'' into cursor temp1', N'M', N'A', N'8Apr24 accrul2=9 double enclitics are all in accrul2=9 in the byzantine (TR and Patriarchal) accent system (iacctypduo=eE)
	(The simple rule is that the first enclitic loses its accent by throwing it back but gains the accent of the second enclitic which loses its accent),
	But in the NU Alexandrian accent system there is one exception (iacctyp=Ee unaccented ESTIN before emphatic editorial accented SOI in RM13: 3 gntnum=100619 special NU accent rule 12) 
		because in NU, unlike objective TR, subjective scholars get to decide which oblique SU inflection gets to be emphasized 
		and communicate this to the translators and readers. It is an irrational and arbitrary system even if it might have SOME historical precedent.
		If editorial emphasis is not needed for the other 99.9% it is not needed for this 0.1% either as Schrivener and Ralf show.
There are no other double enclitics in the GNT. Writers simply avoided tripple enclitics because they are all specialzed and never need 3 in a row.
All accented enclitics in both systems occur in accrul2=1-9.
	
SELECT accrul2,iacctypduo,COUNT(*) FROM carap WHERE LEFT(iacctypduo,1)$''IEe'' AND RIGHT(iacctypduo,1)$''IEe'' ;
	GROUP BY accrul2,iacctypduo INTO cursor doublemetaclitic
*4. 
In the SQL for the general double metaclitic, the wider setting/matrix of the double enclitic.
Note first that of the 9 theoretical potential double metaclitics, II, Ie, IE, ee, eE, eI, Ee, EE, EI most are accrul2=9 (iacctyp=eE) with 51 occurrences
	and these are of the regular accented enclitic type, excluding unenclitics,
	and the only other regular double metaclitics are iacctypduo=IE in accrul2=1,2, also with the first metaclitic accented and the secod not (iacctyp=E).
	Otherwise the other 7 potential combos are excluded except the 1 NU arbitrary academic anomaly Ee in RM13: 3.
Why are all these 7 iacctypduo not used? Ie, ee,Ee are not used because writers instinctively avoided tripple metaclitics.
	II, eI, EI cannot occur because they end in unenclitics, which all according to accrul6 need something other than enclitic preceding.
	EE is of course impossible becaue the secon enclitic would cause the first to be accented. QED
This limitation to eE an IE is very natural, not a grammar point for the writer to watch out for, and extremely easy to get right accentwise:
	just throw the first accent forward and the throw the second enclitic (it cannot be an unenclitic) off from the second to the first word.
	This rule is the same for accrul2=1,2,9. It is all simple and natural. They are all enclitic links, never breaks.
	The first is accented an the second enclitic is unaccented (iacctyp=E)
***********************

SELECT r.accsect,iacctypduo,t.acclinktp5,t.accrul2,COUNT(*),t.cacctyp,r.descr,MIN(t.ntword+ntword2),MAX(ntword+ntword2) FROM tempdbf1a t,accrul2 r WHERE r.accrul2=t.accrul2 AND t.ipacctypdu=''MM'' GROUP BY r.accsect,iacctypduo,t.acclinktp5,t.cacctyp,t.accrul2,r.descr
Aside from 8 unenclitic-IE (unenclitic type accrul2=1,2) most double metaclitics (51) are eE in non unenclitic type accrul2=21 with oxytone acute
They are all throwback enclitic adjacent type links.

Kinds of throwback accents (from enclitic adjacent pairs (acclinktp=E/g gntnum=100619 unaccented ESTIN before )
1* second accent is throwback onto proparoxytone-properispomenon nonclitics from unaccented enclitic (accrul2=6)
2 default oxytone nonclitic before enclitic (accrul2=7 grave,8 acute*)  The acute is throwback but the grave is not throwback
3 nonoxytone nonclitic (accrul2=12) also links to enclitic but this link is not considered throwback
4. uninclitic (accrul2=13,14) makes a link but is not throwback
5. *enclitic before enclitic accrul2=21 is the main throwback besides accrul2=6 and 8
the dissyllabic ultima after proparoxytone (accrul2=20 seems to show that in this case the enclitic can have its own accnt on itself,
	but otherwise the majority of enclitics (accrul=22) are unaccented and break the link.
In summary, all 3 of the enclitic throwbacks (accrul2=6, 8 and 21) are oxytone acute links
8 switches the normal grave oxytone to acute as their throwback.
21 puts the enclitic accent back on the previous enclitic very much as 6 does to the previous nonclitic.
Trochaic 20 is the only accented enclitic that is not receiving an accent from the previous enclitic (21)
Grave is always link (89% of oxytone) and  generally oxytone acute is break (7%) but oxytone acute is throwback link (3%) for accrul2=8 and 21 (and on the second accent in accrul2=6) and on the proclitic in accrul2= 2 and 3.
', N'1', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (4, 13, 13, 3416, N'metaclitic defaults to unaccented, terminates the chain                         ', N'select * from tempdbf1a where ipacctyp=''M''  and accrul2=0 into cursor temp1', N'M', N'N', NULL, N'1', 2);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (4, 11, 7, 3, N'unaccented EIMI/FJMI after KAI. exceptions to the KAI rule 4                    ', N'SELECT gntnum+1 as gntnum,cacctyp2 FROM tempdbf1a WHERE ipacctyp2=''M'' AND LEFT(ntword,5)$''EI   ,KAI  ,ALL  ,ALLA ,J    ,OUDE '' AND LEFT(lemma2,5)$''EIMI ,FJMI ,SU   '' AND cacctyp2='' '' INTO CURSOR temp1', N'M', N'N', NULL, N'x', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (4, 10, 11, 2, N'unaccented PROS SE. breaks the link, exception to the OP rule 2                 ', N'SELECT b.* FROM tempdbf1a a,tempdbf1a b WHERE a.ntword=''PROS '' AND b.ntword=''SE '' AND a.gntnum+1=b.gntnum AND b.cacctyp='' '' into cursor temp1', N'M', N'N', NULL, N'x', 0);

INSERT INTO [accrul2] ([ACCSECT], [ACCRUL2], [ACCRUL2ORD], [CNT], [DESCR], [ACC2SQL], [IPACCTYP], [GRAVACUT], [COMMENT], [AFTB4], [PCT]) VALUES (4, 12, 8, 1, N'Alex enclitic before accented enclitic lacks throwback.RM13:4 exception to rule9', N'sele * from tempdbf1a where ipacctypdu=''MM'' AND cacctyp='' '' AND cacctyp2>'' '' into cursor temp1', N'M', N'N', N'Accrul2=25
The Alexandrian (NU) accent rules are different from the Byzantine rules (also followed by Ralf LXX) because they remove the arbitrary editorial factor.

RM 13:4 ESTIN is an unccented enclitic before the editorially accented enclitic SOI/. This is exceptional since all other double enclitics cause the first to receive the throughback oxytone acute from the second, which is unaccented, which happens 51 times. But in none of them is the second enclitic an editorially accented enclitic as here. The reason for editorially accenting SOU here is unknown, and apparently unnecessary, since there is not an obvious parallel contrast. If the decision to emphasize SOI is valid with the oxytone, then the exceptional lack of accent on ESTIN is correct since the accented SOI keeps its own accent and has no accent to throw back onto the previous enclitic. However, editors usually avoid that anomaly.

Neither the NA nor the UBS has a textual footnote for SOI, but the source for it is very strange and at odds with the NU editorial selection principles.
The only source is the 10th century manuscript 1891. If Swanson is right, the inclusion of SOI in the text violates both the older taxt and shorter text selection principles and the principle of going by the majority of early witnesses, although this decision comes straight from the NA1904, although it seems like a violation even then. Neither Vaticanus nor Sinaiticus have SOI according too Swanson, but Comfrort has it in P46, although Swanson lacks it (must be a mistake.)

This could be an editor error (as in accrul4=10), but is more likely an intentional (new rule) consequense of the following editorially accented enclitic (from accrul2=19).

it is complex because there is no other case of an editor emphasizing the second enclitic.
Smyth says the first of 2 metaclitics gets the oxytone acute throwback (accrul2=21)
	(But of course unenclitic ESTIN before metaclitic is paroxytone, not oxytone, and breaks, 
	so Smyth''s rule is not as absolute as it sounds
	in the semantic sense that unenclitic is not counted as enclitic (and he does not have the word metaclitic).
So it may be that Aland just made up a new enclitic accent rule for a new case that he invented
	namely that metaclitic is unaccented before editorial edited metaclitic,
	because the second enclit cannot throw its accent back onto the first because it already has it on itself.
Although this accrul2=12 COULD be a TR rule also, the actual condition never occurs.


', N'X', 0);

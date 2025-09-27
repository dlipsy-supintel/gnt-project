INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (1, 1, N'KAI GAR                                                                         ', NULL, NULL, 2, NULL, NULL, N'K', N'K', NULL, N' ', N' ', NULL, 0, N'N', N' ', 12, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (2, 1, N'DE KAI, ALLA KAI                                                                ', NULL, NULL, 2, NULL, N'sele b.dfunc,b.class,b.report,b.lemma,count(*) from gnt b where b.cnstnum=2 and cnstpart=''1'' group by b.dfunc,b.class,b.report,b.lemma

The dfunc, class, report,lemma, upcat all fluxuate with word one of this construction,
	though the cat1 and class1 are all conjunctive.
The preceding word is ALLA,ARA,DE,DIO,PLJN, so far.

The most common form is DE KAI.
It sometimes seems to indicate a break larger than sentence, maybe a paragraph.
But not all DE KAI are of this construction since sometimes both function as conjunctions.', N'K', N'K', NULL, N' ', N' ', NULL, 111, N'C', N' ', 37, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (3, 1, N'INA KAI                                                                         ', NULL, NULL, 2, NULL, N'The first member is any SCONJ', N'K', N'K', NULL, N' ', N' ', NULL, 111, N'N', N' ', 54, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (4, 1, N'KAI AUTOS                                                                       ', NULL, NULL, 2, NULL, N'KAI AUTOS where the AUTOS refers to a immediately preciding substantival in the section

*****************
But the flaw in the thinking below is that KAI does not need to modify AUTOS just because it immediately precedes it.
*****************
Why is AUTOS in (KAI AUTOS) substantival (appositive) not adjectival (itself)?
Because KAI never modifies a nonverbal adjective unless it is a conjunct.


first it is almost impossible for an adverbial KAI to modify any nonverbal adjective.
SELECT b.report,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.lemma=''KAI '' AND b.dfunc=''B'' AND NOT a.class$''fnp''

second, adverbial KAI never modifies a nonverbal adjective if it is not a conjunct
SELECT b.report,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.lemma=''KAI '' AND a.kaigrp=0 AND NOT a.class$''fnp''

SELECT b.report,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.dfunc=''C'' AND a.kaigrp=0 AND NOT a.class$''fnp''
SELECT b.report,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.dfunc=''B'' AND a.kaigrp=0 AND NOT a.class$''fnp''

SELECT b.report,a.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.dfunc=''J'' AND b.lemma=''KAI '' AND b.dfunc=''B'' AND NOT a.class$''fnp''
', N'K', N'K', NULL, N' ', N' ', NULL, 111, N'C', N' ', 4, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (5, 1, N'KAI (CRASIS)                                                                    ', NULL, NULL, 2, NULL, NULL, N'K', N'K', NULL, N' ', N' ', NULL, 999, N'N', N' ', 37, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (6, 0, N'OU MONON ALLA KAI(coordinate RNC) NOT ONLY                                      ', True, True, 5, NULL, NULL, N'N', N'A', NULL, N'K', N'C', NULL, 5, N'C', N'N', 13, 0, 7, 1);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (7, 0, N'OU MONON ALLA KAI(RNC) NOT ONLY (inf/particip) (obsol->6                        ', True, True, 5, NULL, NULL, N'N', N'A', NULL, N'K', N'C', NULL, 5, N'C', N'N', 10, 0, NULL, 2);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (8, NULL, N'OUK x EI MJ y (coordinate RNC)                                                  ', True, True, 5, N'This construction contains ', N'*cnstnum=8,9,13,18

*21Jul12 circular negative reports were removed from regenprg
*note 23Jul12 below is the program does not work any more for *program for cnstnum=8,9,18 


*1st all adverbial EI/EAN followed immediately by MJ (with same hdptr.
*also find kaigrp of head of EI/EAN (cnstnum=8,9,13,18)
SELECT a.gntnum as egntnum,b.gntnum as mgntnum,a.hdptr as mhdwdgntnum,h.kaigrp,b.gntnum2 as mgntnum2,b.negmo ;
	from gnt h,gnt a,gnt b;
	WHERE LEFT(a.lemma,4)$''EI  ,EAN '' AND b.lemma=''MJ '';
	AND a.period=b.period AND a.gntnum2+1=b.gntnum2 and a.dfunc=''B'' AND a.report=''BCC'' AND b.report=''NEC'';
	AND a.hdptr=b.hdptr and h.gntnum=a.hdptr into cursor temp1

*all conjuncts and conjunctions of EI/MJ head kaigrp (cnstnum=8,9,18) (13 is NEB and has no kaigrp)	
SELECT 000000 as cnstnum,b.egntnum,b.mgntnum,b.mgntnum2,a.gntnum2,a.gntnum,a.lemma,a.report,;
	a.kaigrp,a.negmo,a.fpair,IIF(a.dfunc=''C'',''C'',;
	IIF(a.lemma=''TIS                 1B '',''T'',IIF(LEFT(a.lemma,6)$''OUDEIS,MJDEIS'',''O'','' ''))) as cnstpart,;
	00 as cnstpart2,a.hdptr ;
	from gnt a,temp1 b WHERE a.kaigrp=b.kaigrp ORDER BY b.mgntnum,a.gntnum2;
	INTO DBF tempdbf2

*cnstpart2 for conjuncts
kmgntnum=9999

SCAN FOR fpair<>''C''
	IF mgntnum<>kmgntnum
		kcnstpart2=1
		kcnstpart=''1''
		kallasw=''N''
	ENDIF
	IF gntnum2>mgntnum2 AND kallasw=''N''
		kcnstpart=''2''
		kallasw=''Y''
	ENDIF
	replace cnstpart2 WITH kcnstpart2
	IF EMPTY(cnstpart)
		replace cnstpart WITH kcnstpart
	ENDIF
	kcnstpart2=kcnstpart2+1
	kmgntnum=mgntnum
	kcnstpart=''3''
ENDSCAN

*all the negatives in 8,9,13 so far (in the EI,MJ, conjunct, conjunction positions)
SELECT gntnum FROM tempdbf2 WHERE negmo>'' '' UNION sele mgntnum as gntnum from temp1 WHERE negmo>'' '' INTO CURSOR temp3
*all the remaining negatives in the period prior to MJ (for 8/18)
SELECT a.egntnum,a.mgntnum,a.mgntnum2,b.* from tempdbf2 a,gnt b,hierpair h WHERE a.gntnum=h.gntnum AND b.gntnum=h.subgntnum AND a.fpair<>''C'';
	AND b.negmo>'' '' AND a.mgntnum2>b.gntnum2 AND NOT b.gntnum in (sele gntnum FROM temp3) INTO CURSOR temp4

*equivalence between group mgntnum2 and cnstnum-cnstgrp
SELECT IIF(cnstpart=''T'',009,IIF(cnstpart=''O'',018,008)) as cnstnum,mgntnum2,mgntnum,egntnum,gntnum as cnstgrp,gntnum2,cnstpart ;
	FROM tempdbf2 WHERE cnstpart2=1 INTO CURSOR temp5
	

*first row of each cnstgrp, EI, MJ, conjunctions in the kaigrp, other negative adverbs prior to MJ, conjuncts after the first	
SELECT cnstnum,cnstgrp,cnstgrp as gntnum,cnstpart,01 as cnstpart2 FROM temp5 ;
	UNION SELECT b.cnstnum,b.cnstgrp,a.mgntnum as gntnum,''M'' as cnstpart,000 as cnstpart2 FROM temp1 a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2;
	UNION SELECT b.cnstnum,b.cnstgrp,a.egntnum as gntnum,''E'' as cnstpart,000 as cnstpart2 FROM temp1 a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum as gntnum,;
	IIF(a.gntnum2<a.mgntnum2,''o'',''C'') as cnstpart,c.cnstpart2 FROM tempdbf2 a,temp5 b,tempdbf2 c ;
	WHERE a.mgntnum2=b.mgntnum2 AND a.cnstpart=''C'' AND a.hdptr=c.gntnum;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum as gntnum,''N'' as cnstpart,000 as cnstpart2 FROM temp4 a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum as gntnum,a.cnstpart,;
	a.cnstpart2 FROM tempdbf2 a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2 AND a.cnstpart2>1;
	INTO dbf tempdbf1



*********Older notes from before 21Jul12
OUK x EI MJ y
Not x unless y = only y among x
This construction is between the full coordinating construction like OU MONON ALLA KAI (6)
and the full contrast conjunctions like OUK (7) or OUK ALLA (9).

Tuesday, September 22, 2009
*I see that the construction OU x EI MJ y (NEC) is not coordinating like the other 4, but subordinating (which is still negative, elliptical and "conjunctive").
When I remove the kaityp=k from EI and MJ, there will not only be no coordinating conjunction left but there will be no conjuncts either properly speaking, because we have a double standard with conjuncts. Subordinating conjunctions are called conjunctions, but the conjoined partners are NOT allowed to be called conjuncts.
The conjuncts are distinct entities, although they may not be equal, because one is excluded. But with EIMJ there is a subset relation, a mingling, not a distinctness.  Instead of being joined or contrasted, they the subset is included in but contrasted with the rest of the superset. So in this way, the contrast between the in''s and the out''s is just the same as the OUK ALLA opposition.  Once we consider that coordinating constructions (kaigrp) can be contrastive (ALLA, J) as well as coordinating (KAI), and that OUK EI MJ can be regarded as contrasting two conjuncts, the clincher that inclines me to classify OUK EI MJ as a NEC is that the conjuncts are in the same case, function and even the same kind of kaireport. These are very strong features of a conjunctive construction. They are all obeyed by the EIMJ NEC without exception. In concept, EI MJ might be considered like the preposition EXCEPT (EKTOS, PLJN). But those govern cases and EIMJ certainly does not.  Syntactically EIMJ certainly is not like a PP.
', N'N', N'1', N'*cnstnum=13 OUK EI MJ (NEB)
*cnstnum=8 OUK EI MJ (NEC)
*cnstnum=9 TIS EI MJ (NEC)
*cnstnum=18 OUDEIS EI MJ (NEC)

*first separate out cnstnum=13 (NEB)
*this sql was already run in cnstnum7
*SELECT MAX(a.gntnum2) as ogntnum,b.gntnum as egntnum,c.gntnum as mgntnum FROM gnt a,gnt b,gnt c;
	WHERE b.lemma=''EI '' AND c.lemma=''MJ '' AND b.gntnum2+1=c.gntnum2 ;
	AND a.period=b.period AND  a.gntnum2<b.gntnum2 AND a.negmo=''O'' AND a.acfpair=''BV'' AND a.interrog='' '';
	AND b.acfpair$''BV,BP'' AND c.acfpair$''BV,BP'';
	GROUP BY b.gntnum,c.gntnum into cursor temp1

*1st all adverbial EI/EAN followed immediately by MJ (with same hdptr.
*also find kaigrp of head of EI/EAN (cnstnum=8,9,13,18)
SELECT a.gntnum as egntnum,b.gntnum as mgntnum,a.hdptr as mhdwdgntnum,h.kaigrp,b.gntnum2 as mgntnum2,b.negmo,a.acfpair,b.acfpair,a.report,b.report,h.acfpair,h.class ;
	from gnt h,gnt a,gnt b;
	WHERE LEFT(a.lemma,4)$''EI  ,EAN '' AND b.lemma=''MJ '';
	AND a.period=b.period AND a.gntnum2+1=b.gntnum2 and a.dfunc=''B'';
	AND a.hdptr=b.hdptr and h.gntnum=a.hdptr into cursor temp2
*28 cnstgrp

*cnstnum=8,9,18 (NEC)	
SELECT * from temp2 WHERE NOT egntnum in (sele egntnum FROM temp1) INTO CURSOR temp2a
*24 cnstgrp

*all conjuncts and conjunctions of EI/MJ head kaigrp (cnstnum=8,9,18) (13 is NEB and has no kaigrp, excluded)	
SELECT 000000 as cnstnum,b.egntnum,b.mgntnum,b.mgntnum2,a.gntnum2,a.gntnum,a.lemma,a.report,;
	a.kaigrp,a.negmo,a.fpair,IIF(a.dfunc=''C'',''C'',;
	IIF(a.lemma=''TIS                 1B '',''T'',IIF(LEFT(a.lemma,6)$''OUDEIS,MJDEIS'',''O'','' ''))) as cnstpart,;
	00 as cnstpart2,a.hdptr ;
	from gnt a,temp2a b WHERE a.kaigrp=b.kaigrp ORDER BY b.mgntnum,a.gntnum2;
	INTO DBF tempdbf2

*create cnstpart2 sequentially for conjuncts
kmgntnum=9999

SCAN FOR fpair<>''C''
	IF mgntnum<>kmgntnum
		kcnstpart2=1
		kcnstpart=''1''
		kallasw=''N''
	ENDIF
	IF gntnum2>mgntnum2 AND kallasw=''N''
		kcnstpart=''2''
		kallasw=''Y''
	ENDIF
	replace cnstpart2 WITH kcnstpart2
	IF EMPTY(cnstpart)
		replace cnstpart WITH kcnstpart
	ENDIF
	kcnstpart2=kcnstpart2+1
	kmgntnum=mgntnum
	kcnstpart=''3''
ENDSCAN

*all the negatives in 8,9,13 so far (in the EI,MJ, conjunct, conjunction positions)
SELECT gntnum FROM tempdbf2 WHERE negmo>'' '' UNION sele mgntnum as gntnum from temp1 WHERE negmo>'' '' INTO CURSOR temp3
*all the remaining negatives in the period prior to MJ (for 8/18)
SELECT a.egntnum,a.mgntnum,a.mgntnum2,b.* from tempdbf2 a,gnt b,hierpair h WHERE a.gntnum=h.gntnum AND b.gntnum=h.subgntnum AND a.fpair<>''C'';
	AND b.negmo>'' '' AND a.mgntnum2>b.gntnum2 AND NOT b.gntnum in (sele gntnum FROM temp3) INTO CURSOR temp4

*equivalence between group mgntnum2 and cnstnum-cnstgrp
SELECT IIF(cnstpart=''T'',009,IIF(cnstpart=''O'',018,008)) as cnstnum,mgntnum2,mgntnum,egntnum,gntnum as cnstgrp,gntnum2,cnstpart ;
	FROM tempdbf2 WHERE cnstpart2=1 INTO CURSOR temp5
	

*first row of each cnstgrp, EI, MJ, conjunctions in the kaigrp, other negative adverbs prior to MJ, conjuncts after the first	
SELECT cnstnum,cnstgrp,cnstgrp as gntnum,cnstpart,01 as cnstpart2 FROM temp5 ;
	UNION SELECT b.cnstnum,b.cnstgrp,a.mgntnum as gntnum,''M'' as cnstpart,000 as cnstpart2 FROM temp2a a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2;
	UNION SELECT b.cnstnum,b.cnstgrp,a.egntnum as gntnum,''E'' as cnstpart,000 as cnstpart2 FROM temp2a a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum as gntnum,;
	IIF(a.gntnum2<a.mgntnum2,''o'',''C'') as cnstpart,c.cnstpart2 FROM tempdbf2 a,temp5 b,tempdbf2 c ;
	WHERE a.mgntnum2=b.mgntnum2 AND a.cnstpart=''C'' AND a.hdptr=c.gntnum;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum as gntnum,''N'' as cnstpart,000 as cnstpart2 FROM temp4 a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum as gntnum,a.cnstpart,;
	a.cnstpart2 FROM tempdbf2 a,temp5 b ;
	WHERE a.mgntnum2=b.mgntnum2 AND a.cnstpart2>1;
	union SELECT 013 as cnstnum,b.egntnum as cnstgrp,a.gntnum,''O'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b WHERE a.gntnum2=b.ogntnum ;
	union SELECT 013 as cnstnum,b.egntnum as cnstgrp,a.gntnum,''E'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b WHERE a.gntnum=b.egntnum ;
	union SELECT 013 as cnstnum,b.egntnum as cnstgrp,a.gntnum,''M'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b WHERE a.gntnum=b.mgntnum ;
	INTO dbf tempdbf1', N'K', N'C', N'lemma=EI/EAN/MJ/TIS/OUDEIS/MJDEIS
gntnum2, hdptr,kaigrp,period,negmo,frel
dfunc=B,C
report=BCC/NEC
hierpair.dbf
', 5, N'C', N'N', 6, 0, 10, 3);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (9, NULL, N'TIS EI MJ y (coordinate RNC) only                                               ', True, True, 4, NULL, N'see cnstnum=8', N'N', N'T', NULL, N'K', N'C', NULL, 5, N'C', N'N', 9, 0, 9, 4);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (10, 0, N'INA MJ = LEST                                                                   ', False, NULL, 2, NULL, NULL, N'N', N'I', NULL, N' ', N' ', NULL, 5, N'C', N'N', 36, 1, NULL, 22);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (11, NULL, N'OU MONON ALLA KAI (coordinate RNC) NOT ONLY anacoluthon                         ', True, True, 5, N'cnstnum=11 differs from cnstnum=6 in being triggered by semfunc=ANACO having cnstpmast.negmorul=O instead of 1 for cnstpart=N because the OU construction started out for finite OTI, but switched med-sentence to infinitive and so fails to follow negmorul=1. 
The point is that in cnstnum=6, negmorul=1 (either O/M), not fixed negmorul=O,
	and cnstnum=11 would also follow negmorul=1 if it were not anacoluthon.', N'One of the 6 negative elliptical conjunct constructions.
Even though it contains an adversitive, the meaning is positive for both conjuncts.
The adversitive conjunction ALLA/DE is semantically equivalent to the conjunctive coordinating conjunction in this construction.
And the negative member OU/MJ/OUDE does not negate the first conjunct.', N'N', N'A', N'*constructions 6,12,17

*21Jul12 remove circular refernce to negative-supporting report MOROV
*SELECT MAX(c.gntnum2) as ogntnum2,MIN(IIF(a.report=''MOROV'',012,IIF(a.report=''BACCJ'',017,006))) as cnstnum,;
	a.gntnum as mgntnum,MIN(a.gntnum2) as mgntnum2,MIN(b.gntnum2) as agntnum2,MAX(b.hdptr) as hdptr ;
	from gnt a,gnt b,gnt c WHERE a.lemma=''MONOS '' AND b.lemma=''ALLA '' AND c.negmo>'' '' AND b.kaigrp>0;
	AND a.report>'' '' AND a.period=b.period AND a.gntnum2<b.gntnum2 AND a.period=c.period AND c.gntnum<a.gntnum ;
	GROUP BY a.gntnum INTO CURSOR temp1
SELECT MAX(c.gntnum2) as ogntnum2,MIN(IIF(a.hdptr=0 AND a.periodcmpl=''P'',012,IIF(a.report=''BACCJ'',017,006))) as cnstnum,;
	a.gntnum as mgntnum,MIN(a.gntnum2) as mgntnum2,MIN(b.gntnum2) as agntnum2,MAX(b.hdptr) as hdptr ;
	from gnt a,gnt b,gnt c WHERE a.lemma=''MONOS '' AND b.lemma=''ALLA '' AND c.negmo>'' '' AND b.kaigrp>0;
	AND a.report>'' '' AND a.period=b.period AND a.gntnum2<b.gntnum2 AND a.period=c.period AND c.gntnum<a.gntnum ;
	GROUP BY a.gntnum INTO CURSOR temp1

*next obtain cnstpart=1,2 conjunct immediately before and after ALLA, focusing cnstgrp on ALLA
SELECT d.cnstnum,MAX(a.gntnum) as cnstgrp,MAX(b.gntnum2) as gntnum2a,MIN(c.gntnum2) as gntnum2b,;
	d.agntnum2,MAX(a.kaigrp) as kaigrp ;
	from gnt a,gnt b,gnt c,temp1 d WHERE a.gntnum2=d.agntnum2 ;
	AND a.kaigrp=b.kaigrp AND NOT b.grel$''K    ,BOTH '' AND b.gntnum2<d.agntnum2;
	AND a.kaigrp=c.kaigrp AND NOT c.grel$''K    ,BOTH '' AND c.gntnum2>d.agntnum2;
	GROUP BY d.cnstnum,d.agntnum2 INTO CURSOR temp2

*all the conjuncts of the kaigrp of ALLA
SELECT b.cnstnum,b.cnstgrp,a.gntnum,;
	IIF(a.gntnum2=b.gntnum2a,''1'',IIF(a.gntnum2=b.gntnum2b,''2'',''3'')) as cnstpart,;
	00 as cnstpart2,b.kaigrp from gnt a,temp2 b ;
	where a.kaigrp=b.kaigrp and not a.grel$''K    ,BOTH '' ;
	INTO dbf tempdbf2 ORDER BY cnstnum,cnstgrp,a.gntnum2

*number the cnstpart2 of the conjuncts
kcnstgrp=999999
SCAN
	IF cnstgrp<>kcnstgrp
		kcnstpart2=1
	ENDIF
	replace cnstpart2 WITH kcnstpart2
	kcnstpart2=kcnstpart2+1
	kcnstgrp=cnstgrp
ENDSCAN
	
*add the conjunctions, MONON, OU, adverbial KAI after ALLA, and the DE of MONON DE.
SELECT cnstnum,cnstgrp,gntnum,cnstpart,cnstpart2 FROM tempdbf2 ;	
	WHERE NOT (cnstnum=12 AND cnstpart$''12'');	
	UNION SELECT a.cnstnum,a.cnstgrp,b.gntnum,IIF(a.cnstgrp=b.gntnum,''A'',''C'') as cnstpart,a.cnstpart2;
	FROM tempdbf2 a,gnt b ;
	WHERE a.kaigrp=b.kaigrp AND b.hdptr=a.gntnum AND b.grel$''K    ,BOTH '';
	union SELECT a.cnstnum,a.cnstgrp,b.mgntnum as gntnum,''M'' as cnstpart,00 as cnstpart2;
	FROM temp2 a,temp1 b WHERE a.agntnum2=b.agntnum2;
	union SELECT a.cnstnum,a.cnstgrp,c.gntnum,''O'' as cnstpart,00 as cnstpart2;
	FROM temp2 a,temp1 b,gnt c WHERE a.agntnum2=b.agntnum2 and b.ogntnum2=c.gntnum2;
	union SELECT c.cnstnum,c.cnstgrp,a.gntnum,''K'' as cnstpart,00 as cnstpart2 ;
	from gnt a,temp1 b,temp2 c WHERE a.lemma=''KAI '' AND b.agntnum2=c.agntnum2;
	AND a.hdptr=b.hdptr AND a.dfunc=''B'' AND a.gntnum2>b.agntnum2 ;
	union SELECT c.cnstnum,c.cnstgrp,a.gntnum,''D'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b,temp2 c WHERE a.lemma=''DE '' AND a.hdptr=b.mgntnum AND b.agntnum2=c.agntnum2;
	INTO dbf tempdbf1
', N'K', N'C', N'lemma=MONOS
negmo>'' '' in same PERIOD  (immediately preceding MONOS)
lemma=ALLA in same period (immediately following MONOS)
period
kaigrp
dfunc
report=K,BOTH
gntnum2
', 5, N'C', N'N', 1, 0, 5, 5);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (12, 1, N'OU MONON DE ALLA KAI (coordinate RNC)                                           ', True, True, 5, NULL, NULL, N'N', N'A', N'RETURN && this program is completed in cnstnum=6', N'K', N'C', NULL, 5, N'C', N'N', 1, 0, 4, 6);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (13, NULL, N'non-coordinate OUK EI MJ (RNC)                                                  ', False, True, 3, NULL, N'*see cnstmast.regnprg for cnstnum=8 where cnstnum=13 is created.
*21Jul12 circular negative reports were removed from regenprg
*first I replaced sqlnum 1 with sqlnum2.
*later I removed the whole cnstnum13 to cnstnum=8.

*SELECT MAX(a.gntnum2) as ogntnum,b.gntnum as egntnum,c.gntnum as mgntnum FROM gnt a,gnt b,gnt c;
	WHERE b.lemma=''EI '' AND c.lemma=''MJ '' AND b.gntnum2+1=c.gntnum2 AND b.report=''CEB'';
	AND a.period=b.period AND a.report=''NEB'' AND a.gntnum2<b.gntnum2;
	GROUP BY b.gntnum,c.gntnum into cursor temp1

SELECT MAX(a.gntnum2) as ogntnum,b.gntnum as egntnum,c.gntnum as mgntnum FROM gnt a,gnt b,gnt c;
	WHERE b.lemma=''EI '' AND c.lemma=''MJ '' AND b.gntnum2+1=c.gntnum2 ;
	AND a.period=b.period AND  a.gntnum2<b.gntnum2 AND a.negmo=''O'' AND a.acfpair=''BV'' AND a.interrog='' '';
	AND b.acfpair$''BV,BP'' AND c.acfpair$''BV,BP'';
	GROUP BY b.gntnum,c.gntnum into cursor temp1

SELECT 013 as cnstnum,b.egntnum as cnstgrp,a.gntnum,''O'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b WHERE a.gntnum2=b.ogntnum ;
	union SELECT 013 as cnstnum,b.egntnum as cnstgrp,a.gntnum,''E'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b WHERE a.gntnum=b.egntnum ;
	union SELECT 013 as cnstnum,b.egntnum as cnstgrp,a.gntnum,''M'' as cnstpart,00 as cnstpart2;
	FROM gnt a,temp1 b WHERE a.gntnum=b.mgntnum ;
	INTO dbf tempdbf1

*old notes

OUK EBALLEI TA DAIMONIA EI MJ EN Tw BEELZEBOUL (MT12:24)
=MONON EKBALLE TA DAIMONIA EN Tw BEELZEBOUL
O KLEPTJS OUK ERCETAI EI MJ INA KLEYj (JN10:10)


This OUK EI MJ is not conjunctive because there is no explicit negative conjunct.
OUK EI MJ is equivalent to the adverb MONON=ONLY (fpair=Bb), modifying an adverbial (EN)


Even though this elliptical construction is adverbial and EI is the subordinator of an adverbial clause,
	EI is not a subordinator here. It modifies an adverbial', N'N', N'E', NULL, N' ', N' ', N'lemma=EI /MJ 
report=CEB/NEB
gntnum2', 5, N'C', N'N', 7, 0, 12, 7);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (14, NULL, N'EI DE MJ GE (noncoordinate RNC)                                                 ', True, True, 3, N'The reason for making EI the head of cnstnum=14 OTHRW EI DE MJ (GE) (report=OTHRW) instead of MJ is because EI and MJ must be connected because the construction is adverbial but does not negate its verbal  head semantically and therefore the adverbial construction is internally negated but not a negator of its head; therefore MJ should be internal/dependent within the construction and remote from the verb (relrank=2). This syntax policy preserves the rules that all adverbial negatives are negators and all self-negators are substantival. While it does violate the general rule that the nondeclensional (nonadjectival) negator should precede the head, this is an elliptical construction RNC and some concession is inevitable. I.e. if you squeeze the balloon some place it will bulge out and cause some other inconsistency. Observe that the other EI MJ RNC do not have this problem since the two words are not connected (the head of each is not the other), but in cnstnum=14 the connection is inevitable because we want to curb the impact of the negator MJ to internal/dependent within what is essentially an elliptical fragment, although syntactically it is not marked as a fragment since, as an adverbial phrase headed by EI, it behaves as a normal acfpair=BV adverbial. Altering the syntax connection to make MJ the head might be more semantically pleasing, but it  would cause a bigger swath of inconsistencies and fails to represent the negator as a direct modifier of the head verb, which it does not directly negate semantically. "Otherwise"  is simply not a direct negator semantically. The MJ head syntax would misrepresent the idiom semantically as well as in various other ways and would be a terrible choice and must be rejected regardless of how appealing adverbial negative order consistency might appear to someone from some corner.
Note that this syntax choice (EI over MJ) regulates the head-dependent order (report.ord), not the negator-negated order in negrel.dbf.
', NULL, N'N', N'E', NULL, N' ', N' ', NULL, 5, N'C', N'N', 7, 0, 8, 8);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (15, NULL, N'KAI KAQWS/WS KAI                                                                ', NULL, NULL, 4, NULL, NULL, N'K', N'1', NULL, N'K', N'C', NULL, 112, N'C', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (16, NULL, N'OUTWS KAI                                                                       ', NULL, NULL, 2, NULL, NULL, N'K', N'B', NULL, N' ', N' ', NULL, 111, N'C', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (17, 0, N'OUK OUDEIS EI MJ y obsol->8                                                     ', True, NULL, 4, N'
22Jan20 cnstnum=8,17,18 were consolidated into cnstnum=8 coordinate OUK EI MJ
Construction 17 is the only construction that has negative dependent of negative, one of the four kinds of double negatives. All three negated negatives are cnstnum=17 and all three cnstnum=17 are negated negatives. The three negated negatives are confirming O-O.

1 negated negative OU-OUDEIS cnstnum=17

2a same head OU MJ strong negative cnstnum=60,61
2b same head MJ OU true double negative cnstnum=203
2c same head OU-OU or MJ-MJ confirming negative cnstnum=204

3a conjunct siblings, in OUK OUDEN EI MJ cnstnum=17
3b conjunct siblings in OUK EI MJ cnstnum=18

uncoordinated
4a negated head-dependent alligned, both negated (see neghddep) cnstnum=75
4b negated head-dependent nonaligned verbs 206
4c negated head-dependent, both negative. cnstnum=207
uncoordinated OUK EI MJ is a subset of these (cnstnum=13)', NULL, N'N', N'O', NULL, N'K', N'C', NULL, 5, N'C', N'N', 3, 0, NULL, 13);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (18, 0, N'OUDEIS EI MJ y (obsol->8                                                        ', True, NULL, 3, NULL, N'see cnstnum=8', N'N', N'O', NULL, N'K', N'C', NULL, 5, N'C', N'N', 5, 0, NULL, 14);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (20, NULL, N'EGENETO+EN+(INFIN=OP)+KAI+MCLAU                                                 ', NULL, NULL, 4, NULL, NULL, N'G', N'G', NULL, N' ', N'C', NULL, 200, N'C', N' ', 4, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (21, NULL, N'EGENETO+EN+(INFIN=OP)+INFIN=SUBJ+KAI+MCLAU                                      ', NULL, NULL, 5, NULL, NULL, N'G', N'G', NULL, N' ', N'C', NULL, 200, N'C', N' ', 3, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (22, NULL, N'EGENETO+OTE+FIN=SUBJ                                                            ', NULL, NULL, 3, NULL, NULL, N'G', N'G', NULL, N' ', N' ', NULL, 200, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (23, NULL, N'EGENETO+EN+(INFIN=OP)+FIN=SUBJ                                                  ', NULL, NULL, 3, NULL, NULL, N'G', N'G', NULL, N' ', N' ', NULL, 200, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (24, NULL, N'EGENETO+EN+INFIN=SUBJ                                                           ', NULL, NULL, 3, NULL, NULL, N'G', N'G', NULL, N' ', N' ', NULL, 200, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (31, NULL, N'cognate accusative of passive transitive verb                                   ', NULL, NULL, 2, NULL, NULL, N'A', N'A', NULL, N' ', N' ', NULL, 150, N'N', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (32, NULL, N'cognate accusative of act/middle transitive/intrasitive verb                    ', NULL, NULL, 2, NULL, N'Note that it is possible for an active/middle transitive verb to have a do and a cognitive accusative, but it is rare.
Most active/middle verbs with cognate accusative are intransitive
The accusative here is a noun/adjective, not a pronoun/verb
', N'A', N'A', NULL, N' ', N' ', NULL, 150, N'N', N' ', 5, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (33, NULL, N'cognate accusative DO of act/middle verb                                        ', NULL, NULL, 2, NULL, NULL, N'A', N'A', NULL, N' ', N' ', NULL, 150, N'N', N' ', 9, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (34, NULL, N'semi-cognate accusative of passive transitive verb                              ', NULL, NULL, 2, NULL, NULL, N'A', N'A', NULL, N' ', N' ', NULL, 150, N'N', N' ', NULL, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (35, NULL, N'relative clause acting as cognate accus of intransitive head verb               ', NULL, NULL, 2, NULL, NULL, N'A', N'R', NULL, N' ', N' ', NULL, 145, N'C', N' ', 3, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (36, NULL, N'cognate accusative relative pronoun (antecedent is cognate)                     ', NULL, NULL, 2, NULL, NULL, N'A', N'A', NULL, N' ', N' ', NULL, 150, N'N', N' ', 7, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (37, NULL, N'cognate accusative DO relative pronoun                                          ', NULL, NULL, 2, NULL, NULL, N'A', N'A', NULL, N' ', N' ', NULL, 150, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (40, 1, N'O TI (two separate words)                                                       ', NULL, NULL, 2, NULL, N'O TI (as opposed to compound OTI) is an editor''s convention to indicate a substantival O TI as opposed to the subordinating conjunction OTI.
There are 8 occurrances in the NT.
', N'S', N'O', NULL, N' ', N' ', NULL, 150, N'C', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (43, NULL, N'comparative verb with J=THAN (2 comparanda)                                     ', NULL, NULL, 4, NULL, NULL, N'S', N'T', NULL, N' ', N' ', NULL, 150, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (53, NULL, N'KAI = absolute even. 1-part. "prior conjunct" = all/everything.                 ', NULL, NULL, 1, NULL, NULL, N'K', N'K', NULL, N' ', N' ', NULL, 150, N'C', N' ', 8, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (60, NULL, N'OU MJ subjunctive                                                               ', NULL, NULL, 2, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, 20, N'C', N'N', 11, 0, NULL, 15);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (61, NULL, N'OU MJ future                                                                    ', NULL, NULL, 2, NULL, NULL, N'N', N'O', N'*cnstnum=60/61 program 21Jul12 without using report
SELECT a.tens,IIF(a.tens=''F'',61,60) as cnstnum,a.gntnum as vgntnum,b.gntnum as cnstgrp,c.gntnum as mgntnum from gnt a,gnt b,gnt c;
	WHERE a.gntnum=b.hdptr AND a.gntnum=c.hdptr AND b.negmo=''O'' AND c.negmo=''M'';
	AND (a.mood=''S'' OR a.tens=''F'') AND b.gntnum2<c.gntnum2 INTO CURSOR temp1 ORDER BY a.mood,a.gntnum2

SELECT cnstnum,cnstgrp,cnstgrp as gntnum,''O'' as cnstpart,0 as cnstpart2 FROM temp1;
	union SELECT cnstnum,cnstgrp,mgntnum as gntnum,''M'' as cnstpart,0 as cnstpart2 FROM temp1;
	union SELECT cnstnum,cnstgrp,vgntnum as gntnum,''V'' as cnstpart,0 as cnstpart2 FROM temp1 INTO dbf tempdbf1', N' ', N' ', NULL, 20, N'C', N'N', 1, 0, NULL, 16);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (62, NULL, N'OU/OUCI as NO                                                                   ', NULL, NULL, 1, N'SELECT * from gnt WHERE negmo>'' '' AND dfunc$''iS'' AND class<>''J''
', N'The reason OU is substantival as the word NO is because it is head of a terminal discourse structure (which is always substantival as the object of speaking)
', N'N', N'O', NULL, N' ', N' ', NULL, 20, N'C', N'N', 12, 0, NULL, 17);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (63, NULL, N'interrogative OU expecting a positive reply                                     ', NULL, NULL, 1, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, 20, N'C', N'N', 48, 1, NULL, 20);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (64, NULL, N'interrogative MJ expecting a negative reply                                     ', NULL, NULL, 1, NULL, NULL, N'N', N'M', NULL, N' ', N' ', NULL, 20, N'C', N'N', 23, 0, NULL, 21);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (65, NULL, N'adjectival negative                                                             ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, 20, N'C', N'N', 20, 0, NULL, 18);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (66, NULL, N'subordinator MJ (lest, purpose not to)                                          ', NULL, NULL, 1, NULL, NULL, N'N', N'M', NULL, N' ', N' ', NULL, 20, N'C', N'N', 16, 0, NULL, 29);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (67, NULL, N'substantival negative (other than NO)                                           ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, 25, N'C', N'N', 67, 1, NULL, 19);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (68, NULL, N'adverbial negative except conjunctive and interrogative                         ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, 25, N'C', N' ', 364, 11, NULL, 30);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (69, NULL, N'independent answer NO                                                           ', NULL, NULL, 1, N'Independent NO (cnstnum=69) is the independent subset on NOs (cnstnum=62). The only reason this subset is separated out is to classify it properly in negative set 3 of cnstoutlin by the method of populating negptr (1st mvptr or 2nd mvptr or independent with no mvptr).
', NULL, N'N', N'O', NULL, N' ', N' ', NULL, NULL, N'C', N'N', 3, NULL, 3, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (70, NULL, N'subordinator EI/EAN MJ  (unless) of noncoordinate clause (RNC)                  ', False, True, 2, N'EI and MJ are both subordinators in their own right. Theoretically they could both be coded as subordinators of the same clause. However, it is GNTGC coding policy to allow only one subordinator per clause; so MJ is coded as adverbial. Theoretically MJ could negate EAN and be a dependent in order to indicate a single subordinator construction. However, it is GNTGC coding policy to eliminate all modifiers of conjunctions except AN/EAN and to disallow conjunctive syntagmas otherwise.


EI MJ or EAN MJ both point to the same finite verb head. They work as a team as a subordinator meaning unless or except.  The reports on the two words do not reveal this teamwork, but inclusion in construciton 70 does. There are 20 construction 70s so far. Normally EAN and MJ are adjacent markers initiating the clause, but in a couple instances they are separated by the postpositive DE or OUN. In one case, 1J 3:21, the MJ is actually not adjacent to the EAN. This instance is also included in this EAN MJ subordinator construction (cnstnum=70) even though there could be a slight semantic difference between "unless he does it" and "if he does not do it". It would be possible to make this instance into a separate construction.

In rtree cnstnum=70 is not listed as NEC=RNC but RNC was put on the 70 label later but I took it back off 11Aug24 because it is not.
', N'EI MJ is normally an elliptical expression, indicating EXCEPT.
However, sometimes, as in the clausal subordinator expression EI MJ with a finite head, it is not an elliptical. But this MJ (=except) still does not determine the subjunctive, the way the ordinary MJ does, because sometimes the time of the clausal verb is indicative.
Most of these constructions have another contrasting negative on the main verb (just as the NEC OUK EI MJ has a main negative).
However, that negative is not included in the construction 70 itself, (although it mayby should be).
But a few of thes cnstnum=70 are relative clauses of the type OS EAN MJ, and really form a different subgroup.
', N'N', N'M', NULL, N' ', N' ', NULL, 20, N'C', N'N', 15, 0, 13, 9);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (71, NULL, N'negative adverb modifying a nonverb                                             ', NULL, NULL, 1, NULL, N'*suggested sql for BBNEG
SELECT b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.dfunc=''B'' AND b.negmo>'' '' AND a.class=''B'' AND a.kaigrp=0
', N'N', N'N', NULL, N' ', N' ', NULL, 25, N'C', N' ', 29, 0, 0, 31);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (74, 0, N'subordinator MJ (with fear, redundant negative, see 66)                         ', NULL, NULL, 1, NULL, NULL, N'N', N'M', N'RETURN
*see cnstnum=66', N' ', N' ', NULL, 20, N'C', N'N', 5, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (75, NULL, N'negated head and dependent verbs, same subject                                  ', False, NULL, 2, NULL, N'Most sets of multiple negatives (that English would CALL double negatives) are NOT double negatives in Greek
because Greek alligned negative (MJ MJ or OU OU) agrees with the other negatives. It does not negate the negatives.

*the following program produces the set of apparent double negatives.
SELECT DISTINCT b.negptr,b.gntnum2,b.gntnum FROM gnt b,cnstpart5 c,cnstpmast d WHERE b.negptr>0 AND b.gntnum=c.gntnum AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart AND d.negmorul>'' '' AND NOT d.negmorul$''MO'' into cursor temp1
SELECT 076 as cnstnum,negptr,gntnum as cnstgrp,gntnum,gntnum2,''N'' as cnstpart,00 as cnstpart2 from temp1 WHERE negptr in (SELECT negptr FROM temp1 GROUP BY negptr HAVING count(*)>1) ORDER BY negptr,gntnum2 into dbf tempdbf1


kcnstgrp=999999
SCAN
	IF kcnstgrp<>cnstgrp
		kcnstpart2=1
	ENDIF
	replace cnstpart2 with kcnstpart2
	kcnstpart2=kcnstpart2+1
	kcnstgrp=cnstgrp
ENDSCAN

It will be seen that virtually all of these apparent double negatives are in the negative follower constructions 69,72,73.
SELECT * from tempdbf1 WHERE NOT gntnum in (sele gntnum FROM cnstpart5 WHERE INLIST(cnstnum,69,72,73))
', N'N', N'N', N'*cnstnum=75: true double negatives (different kind) cnstnum=75 with O on verb and M on verbi*determinants:hdptr,negmo,mood,tens
*determinants:hdptr,negmo,class

SELECT 075 as cnstnum,a.gntnum as cnstgrp,d.gntnum,''M''as cnstpart,00 as cnstpart2 ;
	from gnt a,gnt b,gnt c,gnt d WHERE a.hdptr=b.gntnum AND a.negmo=''O'' ;
	AND b.class=''f'' AND c.hdptr=b.gntnum AND c.class$''np'' AND d.hdptr=c.gntnum AND d.negmo=''M'' ;
	union SELECT 075 as cnstnum,a.gntnum as cnstgrp,a.gntnum,''O''as cnstpart,00 as cnstpart2;
	from gnt a,gnt b,gnt c,gnt d WHERE a.hdptr=b.gntnum AND a.negmo=''O'' ;
	AND b.class=''f'' AND c.hdptr=b.gntnum AND c.class$''np'' AND d.hdptr=c.gntnum AND d.negmo=''M'' INTO dbf tempdbf1
*some O have more than one M in the cnstgrp. set the later cnstpart=A (alternate negative, not required)
SELECT cnstgrp,MIN(gntnum) as gntnum FROM tempdbf1a WHERE cnstpart=''M'' GROUP BY cnstgrp HAVING count(*)>1 INTO CURSOR temp1
INDEX ON cnstgrp TAG cnstgrp
SELECT tempdbf1
SET RELATION TO cnstgrp INTO temp1
REPLACE cnstpart WITH ''A'' FOR temp1.cnstgrp>0 AND cnstpart=''M'' AND gntnum<>temp1.gntnum


*generalization
*SELECT a.bkchapvers,a.osrcptr,b.osrcptr,a.senp,a.is,c.word,a.class,a.word,d.word,b.word,b.class,b.dfunc,b.grel,b.report,a.gntnum as gntnum1,c.gntnum as gntnumn1,d.gntnum as gntnumn2,''N''as cnstpart;
	from gnt a,gnt b,gnt c,gnt d WHERE b.hdptr=a.gntnum AND c.negmo>'' '' ;
	AND a.class$''fnp'' AND c.hdptr=a.gntnum AND b.class$''fnp'' AND d.hdptr=b.gntnum AND d.negmo>'' '' AND a.osrcptr=b.osrcptr INTO CURSOR negnddep
', N' ', N' ', NULL, 20, N'C', N'N', 21, 0, NULL, 26);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (100, NULL, N'coordinate construction                                                         ', NULL, NULL, 2, NULL, N'cnstnum=100 lists the conjuncts of each conjunctive construction.
It is the integrative relation for the kaigrp.
kaigrp is more efficient in the constraint sql.
But integrative relatations are better for queries and broad comprehension.
cnst=100 is related to rel2=1, which gives the shared dependents
The conjunctions (including the initial BOTH) for each conjunct are identified by report=K/BOTH and their hdptr,
	unless there is none, in which case gnt.asynd=A.

Note that at this point (10Mar10) when they cnstnum=100 was added,
	cnstnum=100 overlaps with cnstnum=6,7,8,9,11.
It is possible that this redundancy of coding will be revised.

The fields of the constraint system are kaigrp,distlhd,distldep,asynd.', N'C', N'1', N'*********************
*create cnstnum=100
*********************

*all coordinating conjunctions
SELECT 100 as cnstnum,kaigrp as cnstgrp,gntnum,''K'' as cnstpart,hdptr;
	from gnt where kaigrp>0 AND grel$''K    ,BOTH '' into cursor temp1 order by gntnum2
*all conjuncts
SELECT 100 as cnstnum,kaigrp as cnstgrp,gntnum;
	from gnt where kaigrp>0 AND NOT grel$''K    ,BOTH '' into cursor temp2 order by kaigrp,gntnum2

*add dense rn2 to conjuncts	
selecT *,RECNO() as rn2 FROM temp2 INTO CURSOR temp3

*find min (rn2)=rn3 for each kaigrp=cnstgrp
SELECT cnstgrp,count(*),MIN(rn2) as rn3 FROM temp3 GROUP BY cnstgrp INTO CURSOR temp4

*form the conjunct rows with cnstpart2 in dense gntnum2 sequential order.
*cnstpart is the same as cnstpart2 for the first two, but a constant ''3'' for later parts
SELECT a.cnstnum,a.cnstgrp,a.gntnum,IIF(a.rn2-b.rn3>1,''3'',STR(a.rn2+1-b.rn3,1)) as cnstpart,;
	a.rn2+1-b.rn3 as cnstpart2;
	FROM temp3 a,temp4 b WHERE a.cnstgrp=b.cnstgrp INTO CURSOR temp5
*form the coordinating conjunction rows by adding the conspart2 from the conjunct row
*	that corresponds to the conjunction head (hdptr).
*then unino the two to form cnstpart5 for cnstnum=100
SELECT * from temp5 UNION SELECT a.cnstnum,a.cnstgrp,a.gntnum,a.cnstpart,b.cnstpart2 ;
	from temp1 a,temp5 b WHERE a.cnstgrp=b.cnstgrp AND a.hdptr=b.gntnum ;
	into dbf tempdbf1
', N'K', N'C', N'kaigrp
report=K,BOTH
gntnum2', 99, N'N', N' ', 2002, 38, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (101, NULL, N'also adverbial "conjunction" pair  not-KAI                                      ', NULL, NULL, 3, NULL, N'cnstnum=101 adverbial "conjuncts"
cnstpart=1 first conjunct
cnstpart=2 second conjunct (there are never any more)

The main coordinating conjunction is KAI, but KAI is also often the adverb ALSO.
A third common use is the MCONJ main conjunction.
The conjuncts of the coordinating conjunction are subject to stringent constraints.
They must report to the same head and have the same relational channel and greport.
The adverbial KAI also generally relates two adverbial "conjuncts" but lacks the other constraints.
The "conjuncts" do not need to be in the same isn or period or have the same head or function,
	although thy generally have some kind of similarity.
As in every KAI coordination, the ALSO-KAI falls between the two conjuncts,
	and its hdptr points to the second conjunct (there is never a third).
It is impossible for cnstnum=101 to be asyndeton.

A special feature of the cnstnum=101 is that both members may occasionally be the same word,
	if it is very hard to find the prior "conjunct" explicitly written (it is implicit).
SELECT * from cnstpart5 WHERE cnstgrp*1000+cnstnum in (sele cnstgrp*1000+cnstnum FROM cnstpart5 WHERE gntnum=114515) ORDER BY cnstnum,cnstgrp,gntnum
cnstnum is the only construction that may duplicate a gntnum within the cnstgrp.

', N'C', N'K', NULL, N' ', N' ', NULL, 110, N'N', N' ', 293, 6, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (102, NULL, N'also adverbial "conjunction" pair     KAI                                       ', NULL, NULL, 3, NULL, NULL, N'C', N'K', NULL, N' ', N' ', NULL, 105, N'N', N' ', 31, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (103, NULL, N'asyndeton coordinate construction                                               ', NULL, NULL, 2, NULL, NULL, N'C', N'1', NULL, N' ', N'C', NULL, 80, N'C', N' ', 23, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (110, NULL, N'TA TOU                                                                          ', NULL, NULL, 2, NULL, N'The TA TOU elliptical construction has 2 parts: 
	the substantival article (cnstpart=A) 
	and its immediately following genitive modifier (cnstpart=G) of the article.
In the phrase TA TWN DAIMONIZOMENWN, TA has cnstpart=A and TWN has cnstpart=G.
In the elliptical TA TOU construction, an article functions as a substantive and is modified (imediately or remotely) by a (dependent) genitive, usually a genitive article.
(The only word that may intervene between the two parts is a postpositive like DE).
The most common substantival grammatical function for the is DO. 
However, the next most common function is an appositive like a second position article.
MT 4:21 IAKWBON TON TOU ZEBEDAIOU.
Since TON refers elliptically to UION and does not actually modify a second position adjective, it is substantival, not attributive,
	as in IAKWBON TON PRWTON.

Note that the TA TOU elliptical construction starts out just like the normal explicit first position genitive construction (report=GEN1):
e.g. MT13:55 O TOU TEKTONOS UIOS.
So the difference between construciton 110 (TA TOU) is not the TA TOU article-article sequence itself but the presence or (elliptical) absence or explicit head of the article.



SELECT word,count(*) FROM gnt WHERE gntnum in (sele gntnum FROM cnstpart5 WHERE cnstnum=110 AND cnstpart=''A'') GROUP BY word
SELECT word,count(*) FROM gnt WHERE gntnum in (sele gntnum FROM cnstpart5 WHERE cnstnum=110 AND cnstpart=''G'') GROUP BY word

The article generally functions substantivally, but may function adverbially as an accusative of general reference (as any substantival category may).
SELECT fpair,dfunc,report,count(*) FROM gnt WHERE gntnum in (sele gntnum FROM cnstpart5 WHERE cnstnum=110 AND cnstpart=''A'') GROUP BY fpair,dfunc,report
e.g. 2C11:30 TA TJS ASQENEIAS MOU KAUCJSOMAI "I will boast concerning my weaknesses."

The genitive is not always the article.
In MT16:13 KAISAREIAS TJS FILIPPOU, the immediately following genitive is an anarthrous noun.
In some ways the article is reduncant (It is equivalent to KAISAREIAS FILIPPOU) because the genitive does not require that article,
and in other ways this structure is like KAISAREIAS TOU FILIPPOU.
However, TJS cannot modify FILIPOU (as OTO mistakenly does).
Some grammar systems make the trailing article modify the preceding head, but DR grammar never does that,
	because it is either a modifier of the second position adjective, or pronominal as here.
Instead, in DR grammar second attributives are modeled internally (toward the second article) as appositives but externally (toward the substantival head) as attributive structures. What this phrase means is "Caesarea, the one that is Philip''s" or "Caesarea the city of Philip". 
Like all second position articles, it is an elliptical appositive, but here the attributive head is missing so it cannot be a second position attributive.

TA TOU is a member of a larger family of constructions in which the article is used as a pronoun. Although the genitive here is not partitive, genitives often are partitive, and the pronominal artical often functions partitively as in O DE, O MEN (some, some). So the connection between the pronominal article and the genitive or partitive is a wider theme in the language.

cnst=110 is the integrated relations parallel to phras2=CLASA-MENG q.v.
', N'D', N'A', NULL, N' ', N' ', NULL, 140, N'N', N' ', 55, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (111, 1, N'O DE (pronominal non-partitive)                                                 ', NULL, NULL, 2, NULL, N'In the non-partitive O-DE elliptical construction 111 there are two parts
cnstpart=A - the pronominal article
cnstpart=D/M - the DE/MEN marker that immediately follows the article and pronominalizes it.

Note that in a way this construction is an editors trick because the original manuscripts had no spaces between words. If the pronominal article is accusative, the NT editors write the two words TON DE as one commpound word TONDE, and it is so listed in the lexicons. But if the same construction occurs in the nominative, the editors separate the two words so that they are not a compound word. It would seem more logical to treat both O DE and TONDE as compound words or both not.

The marker that pronominalizes the article is usually DE, but may occasionally be an unpared MEN.
Note that the non-partitive construction in itself is like the partitive contrastive construction O MEN, O DE, but differs syntactically because it lacks the contrastive pair, i.,e. it is isolated in the construction.

Also note that the non-partitive O-DE construction is not a standard hierarchical because the DE does not report to the article and may have various other additional (probably conjunctive) functions besides its marker function in the O-DE construction. The partitive or contrastive O-DE, O-MEN construction is also not a standard hierarchical relation because it is not even confined to a single sentence, and the independent structure within the sentence is the unit of syntax in which the standard hierarchy operates.
The non-partitive O-DE construction trurns the article into a third person pronoun HE whereas the partitive O-DE variant turns the article into a partitive SOME (of them).

', N'D', N'A', NULL, N' ', N' ', NULL, 140, N'N', N' ', 40, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (112, 1, N'OS DE (pronominal non-partitive)                                                ', NULL, NULL, 2, NULL, N'OS DE is an exceptional variant of the non-partitive O-DE construction
In the non-partitive OS-DE elliptical construction 112 there are two parts
cnstpart=A - the pronominal relative pronoun
cnstpart=D- the DE marker that immediately follows the article and pronominalizes it.

This construction converts the relative pronoun into a demonstrative substantival pronoun. The practical syntactical effect of this conversion is to elevate the level of the pronouns unit from subordinate to main.
Although this construction is infrequent, the interchange between O DE and OS DE in the partitive constructions is common.

From another perspective, this may not need to be viewed as a separate construction.
The DET construction is an editor''s construction (based on the location of the period) that is able to elevate the relative pronoun to a demonstrative pronoun without the requirement of the catalyst marker DE.
', N'D', N'O', NULL, N' ', N' ', NULL, 140, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (113, NULL, N'MEN DE group of "conjuncts" partitive contranstants                             ', NULL, NULL, 4, NULL, N'The typical construction here is O MEN, O DE.
The construction proper has 2 members (the first and second partitive, cnstpart=1,2.
It may have additional men-conjuncts, cnstpart=3.
Markers for the construction (MEN/DE) are indicated by rel2=3.

The two men-conjuncts (partitive contrastants) are often articles or relative pronouns that are elevated (converted) to function as demonstrative pronouns OUTOS by the construction and their MEN/DE markers. (In this respect the markers with rel2=2 and 3 are similar.)

In some respects the men-group (construction 113) is similar to the kai-group (construction 100). Both have a set of two or more "conjuncts" joined by the BOTH-AND or MEN-DE facilitators.  But construction 100 is a very tight set of conjuncts in the same sentence with the same head and the same fpair and greport. In contrast, the men group partitive contrastants may have different sentences, heads and functions.  The partitive (distributive) idea is prominant in the MEN-group, construction 113.

Another difference between the two sets of "conjuncts" is the role of the conjunctive facilitators. The function of conjunctions is to join the conjuncts. The hdptr of the conjunction in the proximal hierarchy indicates their function. In contrast, the MEN-group facilitators in rel2=3 have a proximal function that is often unrelated to their joining function in the men group.

****MEN-DE is broken into four subtypes
CNTRA	the contrastant is an article		12
CNTRO	the contrastant is OS				15
CNTRI		ALLOS/ETEROS/TIS, class=o	15
CNTRX	all other generic contrastants		63


SELECT a.phras2,b.phras2,a.class,count(*),a.lemma FROM gnt a,gnt b WHERE a.phras2=''CN'' AND b.phras2=''M'' and a.mengrp=b.mengrp and a.somegrp=b.somegrp GROUP BY a.phras2,b.phras2,a.class,a.lemma
', N'D', N'M', N'*cnstnum=113
*the partative contrastants ("conjuncts")
SELECT 113 as cnstnum,mengrp as cnstgrp,gntnum2,gntnum,'' '' as cnstpart,00 as cnstpart2,somegrp,fpair,report,lemma,hdptr,phras2 FROM gnt;
	WHERE phras2=''CN'' INTO dbf tempdbf2 ORDER BY cnstgrp,gntnum2

*number cnstpart2 sequentially
kcnstgrp=999999
SCAN
	IF cnstgrp<>kcnstgrp
		kcnstpart2=1
	ENDIF
	replace cnstpart2 WITH kcnstpart2
	kcnstpart2=kcnstpart2+1
	kcnstgrp=cnstgrp
ENDSCAN

*cnstpart=cnstpart2 for 1,2. but above that cnstpart=3
REPLACE ALL cnstpart WITH IIF(cnstpart2>2,''3'',STR(cnstpart2,1))

*add the MEN-DE conjunctions
SELECT cnstnum,cnstgrp,gntnum,cnstpart,cnstpart2 FROM tempdbf2;
	union SELECT a.cnstnum,a.cnstgrp,b.gntnum,IIF(a.cnstpart2<3,LEFT(b.lemma,1),''C'') as cnstpart,a.cnstpart2;
	FROM tempdbf2 a,gnt b WHERE a.cnstgrp=b.mengrp AND a.somegrp=b.somegrp AND b.phras2=''M'';
	INTO dbf tempdbf1

*one or two MEN-DE cnstgrps that lack DE (they have CNTR1) need to be changed to cnstnum=114
sele cnstgrp from tempdbf1 group by cnstgrp having count(*)=3 into cursor temp2
index on cnstgrp tag cnstgrp
sele tempdbf1
set relation to cnstgrp into temp2
replace cnstnum with 114 for temp2.cnstgrp>0

', N' ', N' ', N'phras2=CN/M
mengrp
somegrp
gntnum2', 140, N'N', N' ', 47, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (114, NULL, N'MEN group of "conjuncts" partitive contranstants (elliptical DE)                ', NULL, True, 3, NULL, N'This uncomon construction is almost like 113 (MEN-DE), with 2 contranstants except that the second contrastant lacks the explicit DE and is coded with phras2=''CNTR1''
', N'D', N'M', N'RETURN && this program is completed in 113', N' ', N' ', NULL, 140, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (120, NULL, N'distal dependent in the distal hierarchy                                        ', NULL, NULL, 2, NULL, NULL, N'H', N'H', N'SELECT 120 as cnstnum,a.gntnum as cnstgrp,b.gntnum2,b.gntnum,''D'' as cnstpart,000 as cnstpart2 ;
	from gnt a,gnt b,corresp c ;
	WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum AND NOT c.gntnum*1000000+c.subgntnum in ;
	(sele hdptr*1000000+gntnum FROM gnt) ;
	INTO dbf tempdbf2 ORDER BY a.gntnum,b.gntnum2

kcnstgrp=999999
scan
	if cnstgrp<>kcnstgrp
		kcnstpart2=1
	endif
	replace cnstpart2 with kcnstpart2
	kcnstpart2=kcnstpart2+1
	kcnstgrp=cnstgrp
endscan
replace all cnstpart with ''d'' for cnstpart2>1


sele cnstnum,cnstgrp,gntnum,cnstpart,cnstpart2 from tempdbf2;
	union sele cnstnum,cnstgrp,cnstgrp as gntnum,''H'' as cnstpart,00 as cnstpart2 from tempdbf2;
	into dbf tempdbf1
', N' ', N' ', NULL, 135, N'N', N' ', 782, 15, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (121, NULL, N'relation between the relative pronoun and its RCLAU unit verb                   ', NULL, NULL, 2, NULL, NULL, N'H', N'F', NULL, N' ', N' ', NULL, 138, N'C', N' ', 602, 11, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (122, NULL, N'relation between the interrogative "relative" pronoun and its QCLAU unit verb   ', NULL, NULL, 2, NULL, N'Although it seems inconsistent to make the finite verb the lead part of the relative clause construction (RCLAU) and the interrogative pronoun the lead part of the interrogative relative clause construction (QCLAU) this difference is due to a difference in the syntax of the two types of non-main clauses. The relative clause never has two relative pronouns but the same relative pronoun may serve two different relative clauses (one proximal and the others distal). However, interrogative relative clauses work the opposite. One interrogative relative clause may have two interrogative pronouns. But the interrogative pronouns are never shared with two interrogative clauses.
SELECT * from gnt where phras2=''RP'' AND distldep>0
SELECT * from gnt where phras2=''QP'' AND distldep>0
', N'H', N'P', NULL, N' ', N' ', NULL, 140, N'C', N' ', 58, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (123, NULL, N'relative pronoun OS functions as a demonstrative OUTOS in period (phras2=DET)   ', NULL, NULL, 1, NULL, N'OS functions as a demonstrative (AUTOS/OUTOS) rather than as a relative pronoun.
The effect is that the level of its matrix unit is raised from a dependent clause to a 
rel5.subgntnum is OS and rel5.gntnum is the main finite verb.
rel2=2 is like rel2=4 (where the relative pronoun actually functions as such).

rel2=2 is the integrated relations parallel to phras2=DEM.
However, note that rel2 is more than must phras2=DEM (which would properly be a wstat).
rel2 relates to the clausal matrix control verb, just as rel2=4 does.', N'H', N'D', NULL, N' ', N' ', NULL, 140, N'C', N' ', 27, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (124, NULL, N'oblique pleonastic                                                              ', NULL, NULL, 2, NULL, N'rel2=6 is the integrated relation parallel to report2=PLEON.
But it points to the original of the redundant pleonastic pronoun.
Note that this construction is not used for nominative pendants, which are similar but different (having an immediate proximal relation/report).
', N'H', N'H', N'SELECT 124 as cnstnum,MIN(a.gntnum) as cnstgrp,b.gntnum,''P'' as cnstpart,00 as cnstpart2 from gnt a,gnt b WHERE (a.report=b.report OR a.report=''GEN'' AND a.lemma=''OS '' AND b.report=''POP'') AND a.hdptr>0 AND a.hdptr=b.hdptr AND a.phras2<>''PLEON'' AND b.phras2=''PLEON'' GROUP BY b.gntnum INTO cursor temp1
sele cnstnum,cnstgrp,gntnum,''P'' as cnstpart,00 as cnstpart2 from temp1 union sele cnstnum,cnstgrp,cnstgrp as gntnum,''H'' as cnstpart,00 as cnstpart2 from temp1 into dbf tempdbf1', N' ', N' ', N'MIN(a.gntnum) as cnstgrp
a.report=b.report 
OR a.report=''GEN'' 
a.lemma=''OS '' 
b.report=''POP'') 
a.hdptr=b.hdptr 
b.phras2=''PLEON'' 
', 140, N'C', N' ', 15, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (140, NULL, N'genitive of an comparative adjective                                            ', False, NULL, 2, NULL, NULL, N'c', N'c', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 21, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (141, 0, N'genitive of an comparative adverb                                               ', False, NULL, 2, NULL, NULL, N'c', N'c', NULL, N' ', N' ', NULL, 0, N'C', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (142, 0, N'genitive of a verb (more excelent than)                                         ', False, NULL, 2, NULL, NULL, N'c', N'c', NULL, N' ', N' ', NULL, 0, N'C', N' ', 4, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (143, 0, N'genitive RC of an comparative adjective                                         ', False, NULL, 2, NULL, NULL, N'c', N'c', NULL, N' ', N' ', NULL, 0, N'C', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (144, NULL, N'disjunctive than between comparanda of comparative                              ', NULL, NULL, 4, NULL, NULL, N'c', N'C', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 13, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (145, NULL, N'disjujnctive than between comparanda of a comparative substitute                ', NULL, NULL, 4, NULL, NULL, N'c', N'C', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 3, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (146, NULL, N'uper/para THAN with comparative verb                                            ', NULL, NULL, 3, NULL, NULL, N'c', N'C', NULL, N' ', N' ', NULL, NULL, N' ', N' ', NULL, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (147, NULL, N'uper/para THAN comparing two substantives                                       ', NULL, NULL, 1, NULL, NULL, N'c', N'C', NULL, N' ', N' ', NULL, NULL, N' ', N' ', NULL, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (148, NULL, N'uper/para THAN like an object of a comparative adjective                        ', NULL, NULL, 1, NULL, NULL, N'c', N'C', NULL, N' ', N' ', NULL, NULL, N' ', N' ', NULL, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (199, NULL, N'INA MJ EI MJ coordinate (except) (RNC)                                          ', False, True, 3, NULL, NULL, N'N', N'1', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 2, NULL, 11, 10);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (200, NULL, N'negative EI MJN oath (noncoordinate RNC)                                        ', False, True, 2, NULL, NULL, N'N', N'E', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 1, NULL, 14, 11);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (201, NULL, N'negative otherwise with MJTI (noncoordinate RNC)                                ', False, True, 2, NULL, NULL, N'N', N'E', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 1, NULL, NULL, 12);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (202, NULL, N'MJ PWS                                                                          ', False, NULL, 2, NULL, NULL, N'N', N'M', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 7, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (203, NULL, N'MJ OU true double negative on the same head                                     ', False, NULL, 2, NULL, NULL, N'N', N'M', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 5, NULL, NULL, 23);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (204, NULL, N'confirming double negative on the same head                                     ', False, NULL, 2, NULL, NULL, N'N', N'1', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 13, NULL, NULL, 28);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (205, NULL, N'negative of a conjunct in negative-positive coordinate constructions            ', True, NULL, 2, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 356, NULL, NULL, 32);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (206, NULL, N'negated head and dependent verbs, different subjects                            ', False, NULL, 3, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 15, NULL, NULL, 27);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (207, NULL, N'negated head, negated nonverbal dependent                                       ', False, NULL, 2, NULL, NULL, N'N', N'1', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 30, NULL, NULL, 0);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (208, NULL, N'negative of a conjunct in all-negative coordinate constructions                 ', True, NULL, 2, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 52, NULL, NULL, 33);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (209, NULL, N'interrogative OU MJ expecting a positive reply                                  ', NULL, NULL, 2, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 1, NULL, NULL, 24);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (210, NULL, N'OU negating a whole VP before sconj/WS (report=NEGF)                            ', NULL, NULL, 1, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 11, NULL, 15, 25);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (211, NULL, N'negatives to periphrastics infinitives using the second matrix verb             ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 22, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (213, NULL, N'negative to a participle/infin matrix verb where neg immediately precedes finite', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 16, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (215, NULL, N'negative adjective with verbid matrix using second matrix                       ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 9, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (216, NULL, N'negatives to periphrastics participles using the second matrix verb             ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 18, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (217, NULL, N'negative OUTE to mixed verb and non-verb conjunct                               ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 4, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (219, NULL, N'negative with first matrix verb as negative mood cue verb                       ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 1074, NULL, 19, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (220, NULL, N'negative follower conjunction of an o negative leader conunction in a kaigrp    ', NULL, NULL, 2, NULL, NULL, N'N', N'1', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 2, NULL, 16, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (221, NULL, N'negative of object complement                                                   ', NULL, NULL, 1, N'OU is the negative of the relatively detached object complement, even when the first or second matrix verb has the MJ mood.


SELECT MIN(n.negmo),a.kaigrp,a.hdptr FROM gnt a,gnt n WHERE a.kaigrp>0 AND a.gntnum=n.hdptr AND n.negptr>0  GROUP BY a.kaigrp,a.hdptr HAVING MAX(UPPER(a.lxclass))=''V'' AND MIN(UPPER(a.lxclass))<''V'' AND min(n.negmo)=''O'' INTO CURSOR temp1
SELECT n.* FROM gnt a,temp1 b,gnt n WHERE a.kaigrp=b.kaigrp AND a.lxclass=''V'' AND a.gntnum=n.hdptr AND n.negmo=''O'' INTO CURSOR temp222

', NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 4, NULL, 18, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (229, NULL, N'negative to an independent nonverbal fragment                                   ', NULL, NULL, 1, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 1, NULL, 2, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (230, NULL, N'negative classical exceptions to rule 1 and fixed mood rules                    ', NULL, NULL, 1, N'The predominant determinant of negative mood is indicative mood (for cnstpmast.negmorul=1). The prioritized determinant of negative mood is the construction part with fixed mood (cnstpmast.negmorul=O/M'' However this is occasionally violated in favor of the classical determinant, which is OU for factual and MJ for hypothetical, in spite of the mood of the nmcv.
These 20 classical overrides are predominately OU to emphasize factual.
SELECT a.* FROM gnt a,cnstpart5 c WHERE a.gntnum=c.gntnum AND c.cnstnum=230 AND c.cnstpart=''N''
SELECT * FROM negrel WHERE negmorul=''X''
', NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 15, NULL, NULL, 34);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (231, 0, N'negative in uncompleted sentence                                                ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 1, NULL, 1, 35);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (232, NULL, N'negative mood determined by fixed mood rule and violates negmorul 1             ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 76, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (233, NULL, N'negative mood determined by fixed mood rule but matches negmorul 1              ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 64, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (234, NULL, N'negative mood determined by negative mood rule 1 only                           ', NULL, NULL, 1, NULL, NULL, N'N', N'N', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 974, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (300, NULL, N'concordant EIS EKASTOS                                                          ', NULL, NULL, 2, NULL, N'The EIS-EKASTOS construction is absolute, by lemma and sequence, not dependent on completion, report or hdptr 
(except for the optional partitive genitive part).
', N'E', N'K', N'SELECT 300 as cnstnum,b.gntnum as cnstgrp,a.gntnum,''1'' as cnstpart,0 as cnstpart2;
	from gnt a,gnt b WHERE a.gntnum+1=b.gntnum AND a.lemma=''EIS                 8B    '' AND b.lemma=''EKASTOS '' AND a.case=b.case;
union SELECT 300 as cnstnum,b.gntnum as cnstgrp,a.gntnum,''1'' as cnstpart,0 as cnstpart2;
	from gnt a,gnt b WHERE a.gntnum+2=b.gntnum AND a.lemma=''EIS                 8B    '' AND b.lemma=''EKASTOS '' AND a.case=b.case;
	into cursor temp1
sele 300 as cnstnum,cnstgrp,cnstgrp as gntnum,''K'' as cnstpart,0 as cnstpart2 from temp1 into cursor temp2
sele * from temp1 union sele * from temp2;
	union sele 300 as cnstnum,a.cnstgrp,b.gntnum,''G'' as cnstpart,0 as cnstpart2;
		from temp2 a,gnt b where b.report=''GEN'' and b.hdptr=a.gntnum;
		into dbf tempdbf1
', N' ', N' ', NULL, 200, N'N', N' ', 3, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (311, NULL, N'distributive KATA with nominative OP EIS, possibly EIS KAQ EIS                  ', NULL, NULL, 2, NULL, NULL, N'E', N'P', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 3, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (312, NULL, N'distributive KATA with accusative OP ENA or EIS EKASTON                         ', NULL, NULL, 2, NULL, NULL, N'E', N'P', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 1, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (313, NULL, N'distributive KATA with accusative plural number OP                              ', NULL, NULL, 2, NULL, NULL, N'E', N'P', N'SELECT 313 as cnstnum,a.gntnum as cnstgrp,a.gntnum,''P'' as cnstpart,0 as cnstpart2 from gnt a,gnt b, lexeme c ;
	WHERE a.gntnum=b.hdptr AND a.lemma=''KATA                1D    '' AND b.report=''OP '' and b.case=''A''  AND b.lemma=c.lemma and c.pronadj=''n''  AND b.numb=''P'';
union SELECT 313 as cnstnum,a.gntnum as cnstgrp,b.gntnum,''O'' as cnstpart,0 as cnstpart2 from gnt a,gnt b, lexeme c ;
	WHERE a.gntnum=b.hdptr AND a.lemma=''KATA                1D    '' AND b.report=''OP '' and b.case=''A''  AND b.lemma=c.lemma and c.pronadj=''n''  AND b.numb=''P'' into dbf tempdbf1
SELECT cnstgrp,max(gntnum) as gntnum FROM tempdbf1 where cnstpart=''O'' GROUP BY cnstgrp HAVING cnt(*)>1 into cursor temp1
IF RECCOUNT()>0
	index on gntnum tag gntnum
	sele tempdbf1
	set relation to gntnum into temp1
	replace cnstpart with ''2'' for temp1.gntnum>0
ENDIF

', N' ', N' ', NULL, NULL, N'C', N' ', 3, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (314, NULL, N'distributive KATA with 1 of 6 temporal or local object (e.g. in each city)      ', NULL, NULL, 2, NULL, NULL, N'E', N'P', N'SELECT 314 as cnstnum,a.gntnum as cnstgrp,a.gntnum,''P'' as cnstpart,0 as cnstpart2;
	from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lemma=''KATA                1D    '' AND b.report=''OP '' and b.case=''A''  ;
	AND LEFT(b.lemma,6)$''JMERA  ,POLIS ,KWMJ   ,SABBAT,CWRA  ,MJN   '' ;
union SELECT 314 as cnstnum,a.gntnum as cnstgrp,b.gntnum,''O'' as cnstpart,0 as cnstpart2;
	from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lemma=''KATA                1D    '' AND b.report=''OP '' and b.case=''A''  ;
	AND LEFT(b.lemma,6)$''JMERA  ,POLIS ,KWMJ   ,SABBAT,CWRA  ,MJN   '' ;
	into dbf tempdbf1
	
SELECT cnstgrp,max(gntnum) as gntnum FROM tempdbf1 where cnstpart=''O'' GROUP BY cnstgrp HAVING cnt(*)>1 into cursor temp1
IF RECCOUNT()>0
	index on gntnum tag gntnum
	sele tempdbf1
	set relation to gntnum into temp1
	replace cnstpart with ''2'' for temp1.gntnum>0
ENDIF

', N' ', N' ', NULL, NULL, N'N', N' ', 10, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (321, NULL, N'non-distributive ANA (MESON/MEROS)                                              ', NULL, NULL, 2, NULL, NULL, N'L', N'P', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (322, NULL, N'distributive ANA with plural accusative numeric OP                              ', NULL, NULL, 2, NULL, NULL, N'E', N'P', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (323, NULL, N'distributive ANA with DO pseudo-OP                                              ', NULL, NULL, 2, NULL, NULL, N'E', N'P', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 2, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (324, NULL, N'distributive ANA with SUBJ pseudo-OP                                            ', NULL, NULL, 2, NULL, N'*Note that this pseudo_OP construction is the same as RP attraction after the preposition of the RC.
*But here the case is natural while there it is artificial.', N'E', N'P', NULL, N' ', N' ', NULL, NULL, N'N', N' ', NULL, NULL, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (325, NULL, N'distributive duplicates                                                         ', NULL, NULL, 2, NULL, NULL, N'E', N'D', NULL, N' ', N' ', NULL, NULL, N'C', N' ', 3, 0, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (330, NULL, N'attraction in relative pronouns                                                 ', NULL, NULL, 2, NULL, NULL, N'a', N'P', NULL, N' ', N' ', NULL, NULL, N'N', N' ', 33, 1, NULL, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (222, 0, N'negative follower conjunction of an m negative leader conunction in a kaigrp    ', False, False, 2, NULL, NULL, N'N', N'1', NULL, N' ', N' ', NULL, 0, N'C', N' ', 2, 0, 17, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (223, 0, N'negative adjective follower of 1st negative with negmo=O in IS also has negmo=O ', False, False, 2, NULL, NULL, N'N', N'1', NULL, N' ', N' ', NULL, 0, N'C', N' ', 2, 0, 17, NULL);

INSERT INTO [cnstmast] ([CNSTNUM], [CNSTRULE1], [DESCR], [CNSTKAIGRP], [ELLIPTCNST], [PARTCNT], [COMMENT], [COMMENTO], [CNSTTYP], [LEADPRT], [REGENPRG], [KAIGRPFULL], [CNSTTYPK], [CNSTTRIGRS], [CNSTPRIOR], [PERCMPLREQ], [NEGREDO], [CNT], [PCT], [CNSTFTHRU], [CNSTNORD]) VALUES (212, 0, N'OU before sconj/WS negating nonverb head with the participle matrix verb        ', False, False, 1, NULL, NULL, N'N', N'O', NULL, N' ', N' ', NULL, 0, N'C', N' ', 11, 0, 15, NULL);

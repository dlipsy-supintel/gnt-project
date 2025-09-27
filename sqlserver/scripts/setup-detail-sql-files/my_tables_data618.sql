INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'B', N'head conjunct negator, hdptr=mvptr                                              ', N'b.mvptr=b.hdptr,a.kaigrp ', 414, 12, N'SELECT b.gntnum,''B'' as negreln,b.hdptr FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.kaigrp>0 WHERE b.negmo>'' '' AND b.periodcmpl=''P'' AND b.hdptr=b.mvptr into dbf tempdbf1a', N'SELECT b.gntnum,''B'' as negreltyp,b.hdptr as neghd FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.kaigrp>0 and NOT (a.grel=''IFRAG'' AND a.class<>''f'') WHERE b.negmo>'' '' AND b.periodcmpl=''P'' AND b.hdptr=b.mvptr and not (b.report$''PNS  ,SUBJD,DD   '' or b.kaigrp=b.gntnum AND b.kaigrp>0) into dbf tempdbf1a', N'SELECT b.fragment,n.*,c.* FROM gnt c INNER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp>0 AND b.fragment<>''I'' and c.mvptr=c.hdptr AND c.negmo>'' '';
	AND NOT c.report$''PNS  DD   '' LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum AND n.negreltyp=''B'' ;
	WHERE ISNULL(n.gntnum)
', NULL, 10);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'D', N'non superior distal conjunct negator                                            ', N'c.gntnum, a.kaigrp       ', 36, 1, N'c.* is the distal (not proximal) head of a negative
b. is the negative
n 
SELECT c.* FROM corresp c INNER JOIN gnt b ON b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'';
	LEFT OUTER JOIN negreln n ON c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND n.negreltyp=''D'' WHERE ISNULL(n.gntnum)
0
SELECT distinct n.* FROM corresp c INNER JOIN gnt b ON b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'';
	LEFT OUTER JOIN negreln n ON c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND n.negreltyp=''D'' WHERE NOT ISNULL(n.gntnum)
*36 distal negator-negated relations
SELECT * FROM negreln WHERE negreltyp=''D''
*36 negreltyp=D
SELECT distinct n.gntnum FROM corresp c INNER JOIN gnt b ON b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'';
	LEFT OUTER JOIN negreln n ON c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND n.negreltyp=''D'' WHERE NOT ISNULL(n.gntnum)
*31 distal negatives.
SELECT distinct n.* FROM corresp c INNER JOIN gnt b ON b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'';
	LEFT OUTER JOIN negreln n ON c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND n.negreltyp=''D'' WHERE NOT ISNULL(n.gntnum)
SELECT distinct n.* FROM corresp c INNER JOIN gnt b ON b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'';
SELECT n.* from negreln n WHERE negreltyp=''D'' AND NOT EXIST ;
	(SELECT c.* from gnt b,corresp c WHERE c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'')
*0
SELECT n.* from negreln n WHERE negreltyp=''D'' AND EXIST ;
	(SELECT c.* from gnt b,corresp c WHERE c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'')
*36




b negative distldep
a head of the distal dependent and a conjunct
c conjunct sibling

b head of negative
SELECT n.* FROM negrel n INNER JOIN gnt b ON n.gntnum=b.gntnum AND b.distldep>'' '';
	INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.kaigrp>0;
	INNER join gnt c on c.kaigrp=a.kaigrp and c.dfunc<>''C'' and c.gntnum<>a.gntnum and (b.distldep=''1'' or b.distldep=c.distlhd) AND c.gntnum=n.neghd;
	WHERE n.negreltyp=''D''
', N'SELECT b.gntnum,''D'' as negreltyp,c.gntnum as neghd FROM gnt b INNER JOIN corresp c ON c.subgntnum=b.gntnum AND c.prox$''23'' INNER JOIN gnt a ON a.gntnum=c.gntnum where b.negmo>'' '' INTO dbf tempdbf1a', N'SELECT c.* FROM corresp c INNER JOIN gnt b ON b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23 LEFT OUTER JOIN negreln n ON c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND n.negreltyp=''D'' WHERE ISNULL(n.gntnum) into cursor temp1', N'SELECT n.* from negreln n WHERE negreltyp=''D'' AND NOT EXIST (SELECT c.* from gnt b,corresp c WHERE c.gntnum=n.neghd AND b.gntnum=c.subgntnum AND b.negmo>'' '' AND c.prox$''23'') into cursor temp1', 7);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'E', N'elliptical negator of nonsuperior nondstl initial conjunct in infl ptoint kaigrp', N'   a.kairp               ', 40, 1, N'SELECT b.gntnum,''E'' as negreltyp,c.gntnum as neghd FROM gnt b ;
	INNER JOIN gnt h ON h.gntnum=b.hdptr  ;
	INNER JOIN gnt c ON c.kaigrp=c.gntnum AND c.gntnum<>b.gntnum  ;
	inner join hierpair p  on c.gntnum=p.subgntnum and h.gntnum=p.gntnum AND INLIST(p.relrank,1,2) ;
	LEFT OUTER JOIN gnt cj ON c.kaigrp=cj.kaigrp AND cj.gntnum<>cj.kaigrp AND cj.senrn>b.senrn AND cj.senrn-b.senrn<18 ;
	LEFT OUTER JOIN gnt cc ON cc.hdptr=cj.gntnum AND LEFT(cc.lemma,4)$''ALLA,DE  ,EI  ,EAN '' ;
	WHERE b.negmo>'' '' AND b.report$''NEG  ,SUBJ '' AND NOT ISNULL(cc.gntnum) AND NOT (c.lxclass=''V'' AND p.relrank=2) INTO DBF tempdbf1a
	
The adverbial negator (negreln.gntnum) with head word class=f/p is elliptical because,
	although it would seem to negate the verb,
	and althouh it does take it''s negative mood from the head verb,
	instead of negating the head verb,
	it negates the initial conjunct (kaigrp=gntnum) of a kaigrp that is subordinate to that head verb
	if the kaigrp (coordinate construction) is an inflection (pivot) point kaigrp.
The inflection point from negative conjuncts to positive is the conjunct, usually the final, with conjunctive either ALLA, DE or EI MJ.
In the inflection point kaigrp any other noninitial conjuncts before the inflection point always have their own negative conjuncts like OUDE.
The initial conjunct may itself occasionally have its own negative conjunct, 
	in which case it is double negated.
	
These 39 non superior non distal negated conjuncts (with negreltyp=E) are all initial conjuncts excep 1 which is also before the reverse negative inflection point
SELECT b.gntnum,''E'' as negreltyp,c.gntnum as neghd,.f. as negextra ;
	FROM gnt b INNER JOIN gnt h ON h.gntnum=b.hdptr AND h.class$''fp'' AND b.senrn<h.senrn AND h.senrn-b.senrn<8;
	INNER JOIN gnt c ON c.senp=b.senp AND c.kaigrp=c.gntnum AND c.dfunc<>''C'' ;
	AND c.gntnum<>b.hdptr AND c.gntnum<>b.gntnum AND c.gntnum<>b.mvptr;
	inner join hierpair p  on c.gntnum=p.subgntnum and h.gntnum=p.gntnum AND INLIST(p.relrank,1,2) ;
	INNER JOIN kaigrp k ON k.kaigrp=c.kaigrp;
	LEFT OUTER JOIN negreln n ON n.gntnum=b.gntnum;
	LEFT OUTER JOIN gnt cj ON c.kaigrp=cj.kaigrp AND cj.dfunc<>''C'' AND cj.gntnum<>cj.kaigrp AND cj.senrn>b.senrn AND cj.senrn-b.senrn<17;
	LEFT OUTER JOIN gnt cc ON cc.hdptr=cj.gntnum AND LEFT(cc.lemma,4)$''ALLA,DE  ,EI  ,EAN '';
	WHERE b.negmo>'' '' AND b.report$''NEG  ,SUBJ '' AND NOT ISNULL(cc.gntnum) AND NOT (c.lxclass=''V'' AND p.relrank=2) ;
	INTO DBF TEMPDBF1A
	
SELECT c.mvptr=c.hdptr,c.kairn,cj.kairn,cj.hdptr as inflhdptr,cj.mvptr as inflmvptr,cj.gntnum as inflconjunct,relrank,cj.senrn-b.senrn,cc.lemma,cc.semfunc,c.kaigrp,n.*,c.class, b.* ;
	FROM gnt b INNER JOIN gnt h ON h.gntnum=b.hdptr AND h.class$''fp'' AND b.senrn<h.senrn AND h.senrn-b.senrn<8;
	INNER JOIN gnt c ON c.senp=b.senp AND c.kaigrp=c.gntnum AND c.dfunc<>''C'' ;
	AND c.gntnum<>b.hdptr AND c.gntnum<>b.gntnum AND c.gntnum<>b.mvptr;
	inner join hierpair p  on c.gntnum=p.subgntnum and h.gntnum=p.gntnum AND INLIST(p.relrank,1,2) ;
	INNER JOIN kaigrp k ON k.kaigrp=c.kaigrp;
	LEFT OUTER JOIN negreln n ON n.gntnum=b.gntnum;
	LEFT OUTER JOIN gnt cj ON c.kaigrp=cj.kaigrp AND cj.dfunc<>''C'' AND cj.gntnum<>cj.kaigrp AND cj.senrn>b.senrn AND cj.senrn-b.senrn<17;
	LEFT OUTER JOIN gnt cc ON cc.hdptr=cj.gntnum AND LEFT(cc.lemma,4)$''ALLA,DE  ,EI  ,EAN '';
	WHERE b.negmo>'' '' AND b.report$''NEG  ,SUBJ '' AND NOT ISNULL(cc.gntnum) AND NOT (c.lxclass=''V'' AND p.relrank=2) INTO CURSOR temp11
', N'SELECT b.gntnum,''E'' as negreltyp,c.gntnum as neghd FROM gnt b INNER JOIN gnt h ON h.gntnum=b.hdptr INNER JOIN gnt c ON c.kaigrp=c.gntnum AND c.gntnum<>b.gntnum inner join hierpair p  on c.gntnum=p.subgntnum and h.gntnum=p.gntnum AND INLIST(p.relrank,1,2) LEFT OUTER JOIN gnt cj ON c.kaigrp=cj.kaigrp AND cj.gntnum<>cj.kaigrp AND cj.senrn>b.senrn AND cj.senrn-b.senrn<18 LEFT OUTER JOIN gnt cc ON cc.hdptr=cj.gntnum AND LEFT(cc.lemma,4)$''ALLA,DE  ,EI  ,EAN '' WHERE b.negmo>'' '' AND b.report$''NEG  ,SUBJ '' AND NOT ISNULL(cc.gntnum) AND NOT (c.lxclass=''V'' AND p.relrank=2) INTO DBF tempdbf1a', NULL, NULL, 3);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'F', N'negative negates independent nonverbal discourse fragment head conjunct         ', N'b.hdptr,a.IFRAG,a.kaigrp ', 2, 0, N'The negreln row with negreltyp=F(negator and dependent of nonverbal independent fragment) 
	1 has the head as its mvptr and as its negated word (negreln.neghd), which has fragment=F
	2 and h.hdptr=0 and h.class<>verb (this is the only negative with mvptr.class=nonverb)
	3 and a conjunct (h.kaigrp>0. that is why negreltyp is upper)
There are only 2 of them. (although there are 3 negators of independent fragment subordinate clauses)
 
SELECT m.gntnum,m.is,a.is,h.fragment,a.* FROM gnt a INNER JOIN negreln n ON n.negreltyp=''F'' AND n.gntnum=a.gntnum;
	LEFT outer JOIN gnt h ON h.gntnum=a.hdptr LEFT outer JOIN gnt m ON m.gntnum=a.mvptr;
	WHERE ISNULL(h.gntnum) OR ISNULL(m.gntnum) OR NOT ISNULL(h.gntnum) AND NOT ISNULL(m.gntnum) AND (h.fragment<>''I'' OR m.class$''fnp'' or m.kaigrp=0) INTO CURSOR temp1
*0 exceptions
SELECT m.gntnum,m.is,a.is,h.fragment,a.* FROM gnt a INNER JOIN negreln n ON n.negreltyp=''F'' AND n.gntnum=a.gntnum;
	LEFT outer JOIN gnt h ON h.gntnum=a.hdptr LEFT outer JOIN gnt m ON m.gntnum=a.mvptr
*2 hits

SELECT a.* FROM gnt a INNER JOIN gnt h ON a.hdptr=h.gntnum AND a.mvptr=h.gntnum AND h.fragment=''I'' AND a.negmo>'' '' AND NOT h.class$''fnp'' AND h.kaigrp>0;
	LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum
*2 hits
SELECT a.* FROM gnt a INNER JOIN gnt h ON a.hdptr=h.gntnum AND a.mvptr=h.gntnum AND h.fragment=''I'' AND a.negmo>'' '' AND NOT h.class$''fnp'' AND h.kaigrp>0;
	LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum WHERE NOT ISNULL(n.gntnum) AND n.negreltyp<>''F''
*0 exceptions', N'SELECT b.gntnum,''F'' as negreltyp,b.hdptr as neghd FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND b.negmo>'' '' AND b.periodcmpl=''P'' AND a.grel=''IFRAG'' AND a.class<>''f'' into dbf tempdbf1a', N'SELECT m.gntnum,m.is,a.is,h.fragment,a.* FROM gnt a INNER JOIN negreln n ON n.negreltyp=''F'' AND n.gntnum=a.gntnum LEFT outer JOIN gnt h ON h.gntnum=a.hdptr LEFT outer JOIN gnt m ON m.gntnum=a.mvptr WHERE ISNULL(h.gntnum) OR ISNULL(m.gntnum) OR NOT ISNULL(h.gntnum) AND NOT ISNULL(m.gntnum) AND (h.fragment<>''I'' OR m.class$''fnp'' or m.kaigrp=0) INTO CURSOR temp1', N'SELECT a.* FROM gnt a INNER JOIN gnt h ON a.hdptr=h.gntnum AND a.mvptr=h.gntnum AND h.fragment=''I'' AND a.negmo>'' '' AND NOT h.class$''fnp'' AND h.kaigrp>0 LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum WHERE NOT ISNULL(n.gntnum) AND n.negreltyp<>''F'' into cursor temp1', 8);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'G', N'negative negates grandparent conjunct which is not mvptr                        ', N'a.hdptr<>b.mvptr,g.kaigrp', 1, 0, N'the one conjunct grandparent negator AC17:21 has g.class<>fnp and n.neghd=g.gntnum and n.negreltyp=G, which has g.kaigrp>0
Of course actually the attributive negator negates its head, but the GC negative principle is to bump the negated word
	up the ladder to the conjjunct, which in this case happens to be the grandparent, which happens not to be the mvptr.
SELECT n.neghd,a.* FROM gnt a INNER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''G'';
	INNER JOIN gnt h ON h.gntnum=a.hdptr ;
	INNER JOIN gnt hh ON hh.gntnum=h.hdptr;
	WHERE a.hdptr=a.mvptr OR hh.kaigrp=0 OR hh.gntnum<>n.neghd
*0 excptions

SELECT n.neghd,a.* FROM gnt a INNER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''G'';
	INNER JOIN gnt h ON h.gntnum=a.hdptr ;
	INNER JOIN gnt hh ON hh.gntnum=h.hdptr
*1 hit

 SELECT n.neghd,a.* FROM gnt a;
	INNER JOIN gnt h ON h.gntnum=a.hdptr and a.mvptr<>a.hdptr and a.mvptr<>h.hdptr;
	INNER JOIN gnt hh ON hh.gntnum=h.hdptr and hh.kaigrp>0;
 	LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.neghd=hh.gntnum ;
 	WHERE NOT ISNULL(n.gntnum) and n.negreltyp=''G''
*1 hit
 SELECT n.neghd,a.* FROM gnt a;
	INNER JOIN gnt h ON h.gntnum=a.hdptr and a.mvptr<>a.hdptr and a.mvptr<>h.hdptr;
	INNER JOIN gnt hh ON hh.gntnum=h.hdptr and hh.kaigrp>0;
 	LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.neghd=hh.gntnum ;
 	WHERE NOT ISNULL(n.gntnum) and n.negreltyp<>''G''
*0 exceptions ', N'SELECT n.gntnum,''G''as negreltyp,a.gntnum as neghd FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.kaigrp=0 INNER JOIN gnt n ON b.gntnum=n.hdptr AND n.negmo>'' '' AND n.mvptr<>a.gntnum AND n.mvptr<>b.gntnum AND a.kaigrp>0 INTO dbf tempdbf1a', N'SELECT n.neghd,a.* FROM gnt a INNER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''G'' INNER JOIN gnt h ON h.gntnum=a.hdptr INNER JOIN gnt hh ON hh.gntnum=h.hdptr WHERE a.hdptr=a.mvptr OR hh.kaigrp=0 OR hh.gntnum<>n.neghd into cursor temp1', N'SELECT n.neghd,a.* FROM gnt a INNER JOIN gnt h ON h.gntnum=a.hdptr and a.mvptr<>a.hdptr and a.mvptr<>h.hdptr INNER JOIN gnt hh ON hh.gntnum=h.hdptr and hh.kaigrp>0 LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.neghd=hh.gntnum WHERE NOT ISNULL(n.gntnum) and n.negreltyp<>''G''', 9);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'H', N'head conjunct negator                                                           ', N'b.mvptr<>b.hdptr,a.kaigrp', 156, 4, N'negreltyp=H head conjunct negator


c=negative
h=head of the negative, which is a conjunct and the negated word (neghd)
SELECT c.mvptr=b.mvptr,n.*,c.* FROM gnt c INNER JOIN gnt b ON c.hdptr=b.gntnum AND c.negmo>'' '' ;
	AND b.kaigrp>0 AND c.periodcmpl=''P'' AND c.hdptr<>c.mvptr;
	LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum  AND b.gntnum=n.neghd WHERE NOT ISNULL(n.gntnum) AND n.negreltyp<>''H''
*0 exceptions
SELECT c.mvptr=b.mvptr,n.*,c.* FROM gnt c INNER JOIN gnt b ON c.hdptr=b.gntnum AND c.negmo>'' '' ;
	AND b.kaigrp>0 AND c.periodcmpl=''P'' AND c.hdptr<>c.mvptr;
	LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum  AND b.gntnum=n.neghd WHERE NOT ISNULL(n.gntnum) AND n.negreltyp=''H''
*152 hits

Note that some of these hits also negate additinal distal conuncts.

SELECT c.* FROM gnt c INNER JOIN negreln n ON n.gntnum=c.gntnum AND n.negreltyp=''H'';
	INNER JOIN gnt b ON b.gntnum=c.hdptr WHERE b.kaigrp=0 OR n.neghd<>b.gntnum

', N'SELECT c.gntnum,''H'' as negreltyp,c.hdptr as neghd FROM gnt c INNER JOIN gnt b ON c.hdptr=b.gntnum AND c.negmo>'' '' and c.periodcmpl=''P'' AND b.kaigrp>0 AND c.hdptr<>c.mvptr where c.negmo>'' '' INTO dbf tempdbf1a', N'SELECT c.mvptr=b.mvptr,n.*,c.* FROM gnt c INNER JOIN gnt b ON c.hdptr=b.gntnum AND c.negmo>'' '' AND b.kaigrp>0 AND c.periodcmpl=''P'' AND c.hdptr<>c.mvptr LEFT OUTER JOIN negreln n ON n.gntnum=c.gntnum  AND b.gntnum=n.neghd WHERE NOT ISNULL(n.gntnum) AND n.negreltyp<>''H'' into cursor temp1', N'SELECT c.* FROM gnt c INNER JOIN negreln n ON n.gntnum=c.gntnum AND n.negreltyp=''H'' INNER JOIN gnt b ON b.gntnum=c.hdptr WHERE b.kaigrp=0 OR n.neghd<>b.gntnum into cursor temp1', 6);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'M', N'matrix conjunct verb negator                                                    ', N'b.mvptr<>b.hdptr,a.kaigrp', 28, 0, N'25Aug24
Old replaced SQL
SELECT c.gntnum,''M'' as negreltyp,b.mvptr as neghd FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.kaigrp=0 INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 where c.negmo>'' '' INTO dbf tempdbf1a
*41
New replaced SQL
SELECT c.gntnum,''M'' as negreltyp,b.mvptr as neghd FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.kaigrp=0 INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 AND c.senrn<a.senrn where c.negmo>'' '' INTO dbf tempdbf1a
*28
I have changed the SQL to exclude the backnegated. These 13 negativs have been switched from negreltyp=M to negreltyp=h.
For development reason, see gntnumcomment under gntnum=149467
	which ironically is not even affected by this change
	but search memos for backneg or back neg.

22Mar23
TODO
I am testing a radical plan to remove the class=J condition from negreltyp=M
SELECT c.gntnum,''M'' as negreltyp,b.mvptr as neghd FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.kaigrp=0 AND c.class=''J'' INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 where c.negmo>'' '' INTO dbf tempdbf1a
*11
SELECT c.gntnum,''M'' as negreltyp,b.mvptr as neghd FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.kaigrp=0  INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 where c.negmo>'' '' INTO dbf tempdbf1a
*41
This plan would increase the number of negreltyp=M from 11 to 22.
I think the former class=J had to do with the tendency of declensional negatives to be confirming double negatives on the same head.
Then I implemented the closest component rule for adverbial negative heads, and moved a bunch of the negatives off from the verb onto the closer conjunct.
A casee in point is kaigrp=5929 where the component UMEIS comes between OU and the verb, which is a conjunct
	in an obvious OUK ALLA  N->P tp kaigrp.
But in the new developing conjunct routine the pivot kaigroup is spoiled
	because that routine operates on dependent negatives
	whereas not whe negator is burried at level 2 (a subordinate) and unavailable to the routine.
I discovered this problem by comparing the old conjunct.dbf to the new tempdbf1 output from the test temp422.prg.
The advantage of shifting this negative from negreltyp=h to M is that it has no affect on the conunct routine
	because the UMEIS hdptr is not a conjunct and so is ignored by the counjunct routine,
	but the change in the negreltyp will shift the kaigrp back into the N-P pivot type.
I woner what the collateral damage of this change might be.
SELECT n.negreltyp,COUNT(*) FROM negreln n,negreltyp nn WHERE n.negreltyp=nn.negreltyp GROUP BY nn.roword,n.negreltyp INTO CURSOR negreln_olddistrib
*15
SELECT n.negreltyp,COUNT(*) FROM negreln n,negreltyp nn WHERE n.negreltyp=nn.negreltyp GROUP BY nn.roword,n.negreltyp INTO CURSOR negreln_newdistrib
*15
*I reran the new M SQL and found that it transferred about 30 negreltyp=h to M.
DO temp422
SELECT c.negjunct,t.negjunct,n.*,c.*,t.* FROM conjunct c INNER JOIN tempdbf1 t ON c.kaigrp=t.kaigrp AND c.gntnum=t.gntnum ;
	LEFT OUTER JOIN negreln n ON n.neghd=t.gntnum where c.negjunct>'' '' AND c.negjunct<>t.negjunct
*37 this change did reduce the canged from old conjunct to new from 50 to 37
in studying the negator 7692, I find that it looks like the both hdptr AND negreln treatment needes to be extended
	from the conjunctive negatives to the adverbial negatives in tempdbf1.gntnumn.
I will try it.




negreltyp=M negative adjective negating conjunct matrix verb where head<>matrix verb and head is not a conjunct
1. class=J
2. hdptr<>mvptr
3. hdptr.kaigrp=0
4. mvptr.kaigrp>0 (negreln.neghd=mvptr)
This choice comes from the GC policy of promoting the negated word of a negative adective up the chain until it hits the mvptr or a conjunct .

SELECT b.class,n.*,c.* FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr ;
	AND b.periodcmpl=''P'' AND b.kaigrp=0 AND c.negmo>'' '' AND c.class=''J'';
	INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 inner  JOIN negreln n ON n.gntnum=c.gntnum
*11 hits
SELECT b.class,n.*,c.* FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.periodcmpl=''P'' AND b.kaigrp=0 AND c.negmo>'' '' AND c.class=''J'';
	INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 inner  JOIN negreln n ON n.gntnum=c.gntnum;
	where n.negreltyp<>''M''
*0 exceptions

SELECT b.class,n.*,c.* FROM gnt c  inner  JOIN negreln n ON n.gntnum=c.gntnum and n.negreltyp=''M'';
	LEFT OUTER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.periodcmpl=''P'' AND b.kaigrp=0 AND c.negmo>'' '' AND c.class=''J'';
	LEFT OUTER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 ;
	where ISNULL(b.gntnum) or isnull(a.gntnum)
*0

SELECT b.class,n.*,c.* FROM gnt c  inner  JOIN negreln n ON n.gntnum=c.gntnum and n.negreltyp=''M'';
	LEFT OUTER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.periodcmpl=''P'' AND b.kaigrp=0 AND c.negmo>'' '' AND c.class=''J'';
	LEFT OUTER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 ;
	where NOT ISNULL(b.gntnum) AND NOT isnull(a.gntnum)
*11 hits', N'SELECT c.gntnum,''M'' as negreltyp,b.mvptr as neghd FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.kaigrp=0 INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 AND c.senrn<a.senrn where c.negmo>'' '' INTO dbf tempdbf1a', N'SELECT b.class,n.*,c.* FROM gnt c  INNER JOIN gnt b ON b.gntnum=c.hdptr AND c.hdptr<>c.mvptr AND b.periodcmpl=''P'' AND b.kaigrp=0 AND c.negmo>'' '' AND c.class=''J'' INNER JOIN gnt a ON a.gntnum=b.mvptr AND a.kaigrp>0 inner  JOIN negreln n ON n.gntnum=c.gntnum where n.negreltyp<>''M'' into cursor temp1', NULL, 5);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'S', N'self negating conjunct                                                          ', N'b.gntnum, a.kaigrp       ', 17, 1, N'negreltyp=S means that the negative is a self negating conjunct (negreln.neghd=gnt.gntnum) because it has
	1 report=PNS,SUBJD,DD or kaigrp=gntnum
	2 and negmo>'' '' and periodcmpl=''P''

*any negative that meets the 3 conditions must have negreltyp=s	
SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''S'' AND n.neghd=n.gntnum;
	WHERE (a.report$''PNS  ,SUBJD,DD   '' or a.kaigrp=a.gntnum) AND a.kaigrp>0  AND negmo>'' '' AND a.hdptr>0 AND NOT ISNULL(n.gntnum)
*15 hits
SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''S'' AND n.neghd=n.gntnum;;
	WHERE (a.report$''PNS  ,SUBJD,DD   '' or a.kaigrp=a.gntnum) AND a.kaigrp>0  AND negmo>'' '' AND a.hdptr>0 AND ISNULL(n.gntnum)
*0 exceptions

SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''S'';
	WHERE ((NOT a.report$''PNS  ,SUBJD,DD   ''  AND a.kaigrp<>a.gntnum) OR  a.kaigrp=0  OR negmo='' '' OR a.hdptr=0) AND NOT ISNULL(n.gntnum)
', N'SELECT gntnum,''S'' as negreltyp,gntnum as neghd,'' '' as negreli FROM gnt WHERE periodcmpl=''P'' AND (report$''PNS  ,SUBJD,DD   '' or kaigrp=gntnum) AND kaigrp>0  AND negmo>'' '' AND hdptr>0 INTO dbf tempdbf1a', N'SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''S'' WHERE (a.report$''PNS  ,SUBJD,DD   '' or a.kaigrp=a.gntnum) AND a.kaigrp>0  AND negmo>'' '' AND a.hdptr>0 AND ISNULL(n.gntnum) into cursor temp1', N'SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum AND n.negreltyp=''S'' WHERE ((NOT a.report$''PNS  ,SUBJD,DD   ''  AND a.kaigrp<>a.gntnum) OR  a.kaigrp=0  OR negmo='' '' OR a.hdptr=0) AND NOT ISNULL(n.gntnum) into cursor temp1', 1);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'b', N'head non conjunct negator, hdptr=mvptr                                          ', N'b.mvptr=b.hdptr          ', 453, 13, NULL, N'SELECT b.gntnum,''b'' as negreltyp,b.hdptr as neghd FROM gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND a.kaigrp=0 WHERE b.negmo>'' '' AND b.periodcmpl=''P'' AND b.hdptr=b.mvptr into dbf tempdbf1a', NULL, NULL, 12);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'h', N'head non conjunct negator                                                       ', N'b.hdptr<>b.mvptr         ', 57, 2, N'negative has negreltyp=h means  that it negates its non-conjunct head (which differs from its mvptr)
	except rarely when the negreltyp<>M/G (which both jump over the nonconjunct head)
h 44
M 11
G 1
SELECT c.gntnum,''h'' as negreltyp,c.hdptr as neghd FROM gnt c ;
	INNER JOIN gnt b ON c.hdptr=b.gntnum AND c.negmo>'' ''  and c.periodcmpl=''P'' AND b.kaigrp=0 AND c.hdptr<>c.mvptr ;
	INTO dbf tempdbf1a
*88

SELECT ISNULL(g.gntnum),b.hdptr=b.mvptr,n.*,c.* FROM gnt c ;
	INNER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp=0 AND c.hdptr<>c.mvptr AND c.negmo>'' '' AND c.hdptr>0 AND c.periodcmpl=''P'' ;
	LEFT OUTER JOIN gnt m ON m.gntnum=c.mvptr AND NOT (m.kaigrp>0 AND c.class=''J'');
	LEFT OUTER JOIN gnt g ON b.hdptr=g.gntnum AND g.kaigrp>0 AND g.gntnum<>m.gntnum;
	LEFT  OUTER  JOIN negreln n ON c.gntnum=n.gntnum ;
	WHERE NOT ISNULL(m.gntnum) AND ISNULL(g.gntnum)
*44 hits
SELECT ISNULL(g.gntnum),b.hdptr=b.mvptr,n.*,c.* FROM gnt c ;
	INNER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp=0 AND c.hdptr<>c.mvptr AND c.negmo>'' '' AND c.hdptr>0 AND c.periodcmpl=''P'' ;
	LEFT OUTER JOIN gnt m ON m.gntnum=c.mvptr AND NOT (m.kaigrp>0 AND c.class=''J'');
	LEFT OUTER JOIN gnt g ON b.hdptr=g.gntnum AND g.kaigrp>0 AND g.gntnum<>m.gntnum;
	LEFT  OUTER  JOIN negreln n ON c.gntnum=n.gntnum ;
	WHERE NOT ISNULL(m.gntnum) AND ISNULL(g.gntnum) AND n.negreltyp<>''h''
*0 exceptions

SELECT ISNULL(g.gntnum),b.hdptr=b.mvptr,n.*,c.* FROM gnt c ;
 	INNER JOIN negreln n ON c.gntnum=n.gntnum and n.negreltyp=''h'';
	LEFT OUTER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp=0 AND c.hdptr<>c.mvptr AND c.negmo>'' '' AND c.hdptr>0 AND c.periodcmpl=''P'' ;
	LEFT OUTER JOIN gnt m ON m.gntnum=c.mvptr AND NOT (m.kaigrp>0 AND c.class=''J'');
	LEFT OUTER JOIN gnt g ON b.hdptr=g.gntnum AND g.kaigrp>0 AND g.gntnum<>m.gntnum;
	WHERE NOT isnul(b.gntnum) AND NOT ISNULL(m.gntnum) AND ISNULL(g.gntnum)
*44 hits
SELECT ISNULL(g.gntnum),b.hdptr=b.mvptr,n.*,c.* FROM gnt c ;
 	INNER JOIN negreln n ON c.gntnum=n.gntnum and n.negreltyp=''h'';
	LEFT OUTER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp=0 AND c.hdptr<>c.mvptr AND c.negmo>'' '' AND c.hdptr>0 AND c.periodcmpl=''P'' ;
	LEFT OUTER JOIN gnt m ON m.gntnum=c.mvptr AND NOT (m.kaigrp>0 AND c.class=''J'');
	LEFT OUTER JOIN gnt g ON b.hdptr=g.gntnum AND g.kaigrp>0 AND g.gntnum<>m.gntnum;
	WHERE isnul(b.gntnum) OR ISNULL(m.gntnum) OR NOT ISNULL(g.gntnum)
*0 exceptions
', N'SELECT c.gntnum,''h'' as negreltyp,c.hdptr as neghd FROM gnt c INNER JOIN gnt b ON c.hdptr=b.gntnum AND c.negmo>'' ''  and c.periodcmpl=''P'' AND b.kaigrp=0 AND c.hdptr<>c.mvptr INTO dbf tempdbf1a
', N'SELECT ISNULL(g.gntnum),b.hdptr=b.mvptr,n.*,c.* FROM gnt c INNER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp=0 AND c.hdptr<>c.mvptr AND c.negmo>'' '' AND c.hdptr>0 AND c.periodcmpl=''P''  LEFT OUTER JOIN gnt m ON m.gntnum=c.mvptr AND NOT (m.kaigrp>0 AND c.class=''J'') LEFT OUTER JOIN gnt g ON b.hdptr=g.gntnum AND g.kaigrp>0 AND g.gntnum<>m.gntnum LEFT  OUTER  JOIN negreln n ON c.gntnum=n.gntnum WHERE NOT ISNULL(m.gntnum) AND ISNULL(g.gntnum) AND n.negreltyp<>''h'' into cursor temp1', N'SELECT ISNULL(g.gntnum),b.hdptr=b.mvptr,n.*,c.* FROM gnt c INNER JOIN negreln n ON c.gntnum=n.gntnum and n.negreltyp=''h'' LEFT OUTER JOIN gnt b ON b.gntnum=c.hdptr AND b.kaigrp=0 AND c.hdptr<>c.mvptr AND c.negmo>'' '' AND c.hdptr>0 AND c.periodcmpl=''P'' LEFT OUTER JOIN gnt m ON m.gntnum=c.mvptr AND NOT (m.kaigrp>0 AND c.class=''J'') LEFT OUTER JOIN gnt g ON b.hdptr=g.gntnum AND g.kaigrp>0 AND g.gntnum<>m.gntnum WHERE isnul(b.gntnum) OR ISNULL(m.gntnum) OR NOT ISNULL(g.gntnum) into cursor temp1', 11);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N's', N'self negating non conjunct                                                      ', N'b.gntnum                 ', 2, 0, N'negreltyp=s means that the negative is self negating non conjunct (negreln.neghd=gnt.gntnum) because it has
	1 report=PNS,SUBJD,DD
	2 negmo>'' '' and  periodcmpl=''P''
	3 kaigrp=0

*any negative that meets the 3 conditions must have negreltyp=s	
SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.negreltyp=''s'';
	WHERE a.report$''PNS  ,SUBJD,DD   '' AND a.kaigrp=0  AND negmo>'' '' AND a.hdptr>0 AND NOT ISNULL(n.gntnum)
*3 hits
SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.negreltyp=''s'';
	WHERE a.report$''PNS  ,SUBJD,DD   '' AND a.kaigrp=0  AND negmo>'' '' AND a.hdptr>0 AND NOT ISNULL(n.gntnum)
*0

*any negative lacking the 3 conditions must lack negreltyp=s
SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.negreltyp=''s'';
	WHERE (NOT a.report$''PNS  ,SUBJD,DD   '' OR a.kaigrp>0  OR negmo='' '' OR a.hdptr=0) AND NOT ISNULL(n.gntnum)
*0 exceptions', N'SELECT gntnum,''s'' as negreltyp,gntnum as neghd FROM gnt WHERE periodcmpl=''P'' AND report$''PNS  ,SUBJD,DD   '' AND kaigrp=0  AND negmo>'' '' AND hdptr>0 INTO dbf tempdbf1a', N'SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.negreltyp=''s'' WHERE a.report$''PNS  ,SUBJD,DD   '' AND a.kaigrp=0  AND negmo>'' '' AND a.hdptr>0 AND NOT ISNULL(n.gntnum) into cursor temp1', N'SELECT n.* ,a.* FROM gnt a LEFT OUTER JOIN negreln n ON n.gntnum=a.gntnum and n.negreltyp=''s'' WHERE (NOT a.report$''PNS  ,SUBJD,DD   '' OR a.kaigrp>0  OR negmo='' '' OR a.hdptr=0) AND NOT ISNULL(n.gntnum) into cursor temp1', 2);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'N', N'elliptical negator of nonsuperior nondstl initial conjunct in all negativ kaigrp', N'   a.kairp               ', 11, 0, N'SELECT distinct v.gntnum,vn.gntnum,vn.ntword,c.gntnum,c.class,b.ntword,n.negreltyp FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''C'' AND b.negmo>'' '' AND b.kaigrp>0 ;
	inner join gnt c on c.kaigrp=a.kaigrp and c.kairn=1 INNER JOIN gnt v ON v.gntnum=c.hdptr AND v.lxclass=''V'';
	INNER JOIN gnt vn ON v.gntnum=vn.hdptr AND vn.negmo>'' '' AND vn.negmo=b.negmo;
	LEFT OUTER JOIN negreln n ON n.gntnum=vn.gntnum;
	WHERE NOT exist (SELECT bo.* FROM gnt bo WHERE bo.hdptr=c.gntnum;
	AND bo.report=''BOTH'')and a.kairn>1 AND a.hdptr>0 AND NOT a.kaigrp in ;
	(SELECT d.kaigrp FROM gnt d WHERE d.kairn>1 AND NOT exist (SELECT e.* FROM gnt e ;
	WHERE d.gntnum=e.hdptr and e.negmo>'' '' AND e.dfunc=''C'' AND e.kaigrp=d.kaigrp)) INTO CURSOR temp1

1 b the negative conjunction of a conjunct
2 a a noninitial conjunct (kairn>1)
3 c the initial conjunct of the kairp (kaigrp=gntnum, kairn=1
4 v. the verb head of the initial conjunct
5 vn a negator of the head verb
n nereln (not a condition)
6 bo a potential both conunction dependent of the initial conjunction, condition that it not exist
7(includin a an maybe more but not c) 
	d any noninitial conjunct in the a=c kaigrp no conjunction (condition to exclude)
8 e  a potential negative conunction of d
These conditions 4+ gnt rows  specify a kaigrp that has
	1 a verb head of all the conuncts
	2 the verb head is negated by b the elliptical negative
	3 the initial conjunct lacks a conjunction
	4 all the non initial conjuncts have a negative conjunction

SELECT distinct v.gntnum,vn.gntnum,vn.ntword,c.gntnum,c.class,b.ntword,n.negreltyp FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''C'' AND b.negmo>'' '' AND b.kaigrp>0 ;
	inner join gnt c on c.kaigrp=a.kaigrp and c.kairn=1 INNER JOIN gnt v ON v.gntnum=c.hdptr AND v.lxclass=''V'';
	INNER JOIN gnt vn ON v.gntnum=vn.hdptr AND vn.negmo>'' '' AND vn.negmo=b.negmo;
	LEFT OUTER JOIN negreln n ON n.gntnum=vn.gntnum;
	WHERE NOT exist (SELECT bo.* FROM gnt bo WHERE bo.hdptr=c.gntnum;
	AND bo.report=''BOTH'')and a.kairn>1 AND a.hdptr>0 AND NOT a.kaigrp in ;
	(SELECT d.kaigrp FROM gnt d WHERE d.kairn>1 AND NOT exist (SELECT e.* FROM gnt e ;
	WHERE d.gntnum=e.hdptr and e.negmo>'' '' AND e.dfunc=''C'' AND e.kaigrp=d.kaigrp)) INTO CURSOR temp1
*11
v', N'SELECT distinct vn.gntnum,''N'' as negreltyp,c.gntnum as neghd,.f. as negextra FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.dfunc=''C'' AND b.negmo>'' '' AND b.kaigrp>0 inner join gnt c on c.kaigrp=a.kaigrp and c.kairn=1 INNER JOIN gnt v ON v.gntnum=c.hdptr AND v.lxclass=''V'' INNER JOIN gnt vn ON v.gntnum=vn.hdptr AND vn.negmo>'' '' AND vn.negmo=b.negmo LEFT OUTER JOIN negreln n ON n.gntnum=vn.gntnum WHERE NOT exist (SELECT bo.* FROM gnt bo WHERE bo.hdptr=c.gntnum AND bo.report=''BOTH'')and a.kairn>1 AND NOT a.kaigrp in (SELECT d.kaigrp FROM gnt d WHERE d.kairn>1 AND NOT exist (SELECT e.* FROM gnt e WHERE d.gntnum=e.hdptr and e.negmo>'' '' AND e.dfunc=''C'' AND e.kaigrp=d.kaigrp)) INTO dbf tempdbf1a', NULL, NULL, 4);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'i', N'independent NO fragment                                                         ', N'                         ', 3, 0, NULL, N'SELECT gntnum,''i'' as negreltyp FROM gnt WHERE periodcmpl=''P'' AND negmo>'' '' AND NOT gntnum in (SELECT gntnum FROM tempdbf1) into dbf tempdbf1a
', NULL, NULL, 13);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'U', N'negatives in uncompleted sentences with verb or conjunct head                   ', N'                         ', 55, 1, NULL, N'SELECT b.gntnum,''U'' as negreltyp,a.gntnum as neghd from gnt b INNER JOIN gnt a ON a.gntnum=b.hdptr AND (a.kaigrp>0 OR a.lxclass=''V'') where b.periodcmpl='' '' and b.negmo>'' '' into dbf tempdbf1a', NULL, NULL, 14);

INSERT INTO [negreltyp] ([NEGRELTYP], [DESCR], [NEGHDESCR], [CNT], [PCT], [COMMENT], [NRTYPSQL], [NRTYPSQL1], [NRTYPSQL2], [ROWORD]) VALUES (N'u', N'negatives in uncompleted sentences without verb or conjunct head                ', N'                         ', 2297, 65, NULL, N'SELECT gntnum,''u'' as negreltyp from gnt where periodcmpl='' '' and negmo>'' ''  and not hdptr in (sele gntnum from gnt where kaigrp>0 or lxclass=''V'' ) into dbf tempdbf1a', NULL, NULL, 15);

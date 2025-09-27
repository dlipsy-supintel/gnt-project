INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 1, N'agent of a passive verb goes with the passive verb                              ', N'SELECT DISTINCT C.GNTNUM,c.report,c.semfunc,a.truepass,b.truepass,a.periodcmpl,jj.justreas FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  jj.justtyp=1 WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) AND (c.report=''AGNTD'' OR c.semfunc=''AGNTP'')  INTO CURSOR temp1

28Jan19*******justreas=1 was originally
intervening verb is conjunct sibling or subord thereof of the distal adverbial  
However, there are only three such cases, and they are all superseded by justreas=2, so that this reason is useless
	and the justreas=1 is reused for a different purpose: report=AGNTD or semfunc=AGNTP
Note that previously, a complex system of exemptoins/exceptions (justtyp=3) to the exceptions (justtyp3) was used (super confusing)
in which justreas=18 was for all report=AGNTD.


*Is it possible to unmake the conjunction and move the adverbial under the adverbial verb?
*not sure if this is a description of the coded structure or a valid reason for not being able to move.

SELECT DISTINCT C.GNTNUM FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' and b.kaigrp>0 INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V''  and b.kaigrp=c.kaigrp WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1r
INDEX on gntnum TAG id
SELECT justreas_xref
SET RELATION TO gntnum INTO temp1r
REPLACE justreas WITH 2 FOR temp1r.gntnum>0


*20Jan19 just returning to the justtyp=1 project (started Sep18).
1. I find no justreas=1 in justreas_xref, although justreas.cnt=5 (the 5 must have fallen out in the mean time?)
A number of other justreas now also have zero representatives in justreas_xref although their cnt>0, 
	confirming the evidence that some of the justreas_xref have fallen out.
2. the justreas.sql now only finds 3 hits of this justified exception 
	a. two are caused by elliptical supply (suggestion: move the location of supplied DOTW)
	b. the only other instance occurs in an anacoluthon,
	confirming the idea that this alleged exception, although plausibly grammatical, is not an actual grammatical Greek pattern.', True, 3, N'SELECT a.word,b.word,c.* FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' and b.kaigrp>0 INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V''  and b.kaigrp=c.kaigrp WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1r', 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 2, N'adverbial modifier may not modify its subordinate                               ', N'*6Feb19 start over
*this is the basic justtyp=1 SQL
SELECT distinct c.gntnum,j.justreas,c.hdptr,c.bkchapvers FROM gnt c ;
	 INNER JOIN gnt a ON a.gntnum=c.hdptr ;
	 INNER JOIN gnt b ON b.hdptr=c.gntnum and b.lxclass=''V'';
	 LEFT OUTER JOIN justreas_xref j on c.gntnum=j.gntnum;
	 WHERE c.acfpair=''BV'' AND c.lxclass<>''V''  AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1r
SELECT distinct c.gntnum,j.justreas,c.hdptr,c.bkchapvers FROM gnt c ;
	 INNER JOIN gnt a ON a.gntnum=c.hdptr ;
	 INNER JOIN gnt b ON b.senp=c.senp and b.lxclass=''V'';
	 left outer join gnt d on c.kaigrp=d.kaigrp and d.gntnum=b.hdptr;
	 LEFT OUTER JOIN justreas_xref j on c.gntnum=j.gntnum;
	 WHERE c.acfpair=''BV'' AND c.lxclass<>''V''  AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) and c.kaigrp>0 INTO CURSOR temp1r

*this is an undenyably valid reason for the adverbial detachment

SELECT DISTINCT C.GNTNUM FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' LEFT OUTER JOIN hierpair h ON c.gntnum=h.gntnum AND b.gntnum=h.subgntnum WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) AND NOT ISNULL(h.gntnum) INTO CURSOR temp1r
INDEX on gntnum TAG id
SELECT justreas_xref
SET RELATION TO gntnum INTO temp1r
REPLACE justreas WITH 4 FOR temp1r.gntnum>0
', True, 52, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 4, N'adverbial may not modify the subordinate of a conjunct sibling                  ', N'*6Feb19 start over
*this is the basic justtyp=1 SQL
SELECT distinct c.gntnum,j.justreas,c.hdptr,c.bkchapvers FROM gnt c ;
	 INNER JOIN gnt a ON a.gntnum=c.hdptr ;
	 INNER JOIN gnt b ON b.senp=c.senp and b.lxclass=''V'';
	 LEFT OUTER JOIN justreas_xref j on c.gntnum=j.gntnum;
	 WHERE c.acfpair=''BV'' AND c.lxclass<>''V''  AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1r
*387
SELECT distinct c.gntnum,j.justreas,c.hdptr,c.bkchapvers FROM gnt c ;
	 INNER JOIN gnt a ON a.gntnum=c.hdptr ;
	 INNER JOIN gnt b ON b.senp=c.senp and b.lxclass=''V'';
	 left outer join gnt d on c.kaigrp=d.kaigrp and d.gntnum=b.hdptr;
	 LEFT OUTER JOIN justreas_xref j on c.gntnum=j.gntnum;
	 WHERE c.acfpair=''BV'' AND c.lxclass<>''V''  AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) and c.kaigrp>0 INTO CURSOR temp1r
*40
', True, 41, N'SELECT j.justreas,c.* FROM gnt a ;
	 INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V''  and c.kaigrp>0;
	 INNER JOIN gnt k ON a.gntnum=k.hdptr AND k.kaigrp>0 AND k.kaigrp=c.kaigrp AND k.gntnum<>c.gntnum;
	 INNER JOIN hierpair h ON h.gntnum=k.gntnum;
	 INNER JOIN gnt b ON b.gntnum=h.subgntnum and b.lxclass=''V'';
	 LEFT OUTER JOIN justreas_xref j on c.gntnum=j.gntnum;
	 WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1r
*18
SELECT j.justreas,c.* FROM gnt a ;
	 INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V''  ;
	 INNER JOIN gnt s ON a.gntnum=s.hdptr AND s.report=''SUBJ'';
	 INNER JOIN hierpair h ON h.gntnum=s.gntnum;
	 INNER JOIN gnt b ON b.gntnum=h.subgntnum and b.lxclass=''V'';
	 LEFT OUTER JOIN justreas_xref j on c.gntnum=j.gntnum;
	 WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1r
*36', 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 7, N'the detached adverbial is a conjunct sibling of a home adverbial                ', N'*this is an undenyably valid reason for the adverbial detachment
SELECT DISTINCT C.GNTNUM,c.kaigrp,c.periodcmpl FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' AND c.kaigrp>0 AND c.periodcmpl=''P'' INNER JOIN gnt d ON d.kaigrp>0 and d.unit>0 AND d.sect>0 and c.kaigrp=d.kaigrp AND a.sect=d.sect LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum AND INLIST(j.justreas,2,4)  WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) AND ISNULL(j.gntnum) INTO CURSOR temp1
INDEX on gntnum TAG id
SELECT justreas_xref
SET RELATION TO gntnum INTO temp1
REPLACE justreas WITH 10 FOR temp1.gntnum>0
', True, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 9, N'adverbial precedes article of intervening articular verb                        ', N'*After deliberation, I have  concluded that the articular participle sometimes can take an adverbial
	and that the detatched adverbial could possibly modify the articular participle sometimes
	and that therefore, although the presumption is in favor of detachment,
	each of these 59 instances must be verified visually and individually for necessity vs optionality
	since nonverbal adverbial modifiers of articular participles are very common and very diversified in position and lexeme.
(However, specifically the only adverbials before the article of an infinitive are conjunctive adverbials of class=C/T, not the regular class=B/P, see below, so the reason is valid for other advderbials)	
SELECT * FROM gnt WHERE gntnum in (SELECT gntnum FROM tempx2 WHERE justreas=12) AND class$''CT''

* This sql shows 73 instances of adverbials preceding the article of the articular participle
SELECT t.* FROM tempx2 t,gnt b,gnt r,gnt c WHERE t.igntnum=b.gntnum AND r.hdptr=b.gntnum AND r.class=''A'' AND r.report=''A'' AND c.gntnum=t.gntnum AND c.gntnum2<r.gntnum2
*Yet even this condition is not sufficient to guarantee that the adverbial may not modify the participle
However, they are confined mainly to 6 Lemmas

SELECT c.lemma,COUNT(*),MIN(c.gntnum) FROM gnt b,gnt r,gnt c WHERE r.hdptr=b.gntnum AND r.class=''A'' AND r.report=''A'' AND b.class$''fnp'' AND b.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' AND c.gntnum3<r.gntnum3 GROUP BY c.lemma INTO CURSOR prearticular_adverbials
So if we exclude those six, then the rest of the prearticular adverbials must modify the distal verb.

SELECT c.* FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.class=''p'' AND b.art>'' '' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' AND NOT LEFT(c.lemma,6)$''KAI   ,OU    ,MONOS ,EI    ,MJ    ,MALIST'' WHERE a.lxclass=''V'' AND ((a.gntnum3<b.gntnum3 AND b.gntnum3<c.gntnum3) OR (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)) INTO CURSOR temp1


SELECT DISTINCT C.GNTNUM FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.class=''p'' AND b.art>'' '' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' INNER JOIN gnt r ON r.hdptr=b.gntnum and r.class=''A'' and r.acfpair=''Js'' WHERE a.lxclass=''V'' AND a.gntnum3>b.gntnum3 AND r.gntnum3>c.gntnum3 INTO CURSOR temp1
INDEX on gntnum TAG id
SELECT justreas_xref
SET RELATION TO gntnum INTO temp1
REPLACE justreas WITH 12 FOR temp1.gntnum>0 AND justreas=1
', False, 0, N'SELECT b.* FROM gnt v,gnt a,gnt b WHERE v.class$''fnp'' AND a.class=''A'' AND a.report=''ART'' AND a.hdptr=v.gntnum;
	AND b.dfunc=''B'' AND b.hdptr=v.gntnum AND b.senrn<a.senrn INTO dbf tempdbf1
', 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 11, N'adverbial precedes the relative pronoun and may not modify the intervening RC   ', N'SELECT DISTINCT C.GNTNUM FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' AND (b.claustyp=''R'' OR b.claustyp=''Q'') INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' INNER JOIN gnt r ON r.gntnum=b.rptr WHERE a.lxclass=''V'' AND ((a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3 AND c.gntnum3<r.gntnum3 )) INTO CURSOR temp1
INDEX on gntnum TAG id
SELECT justreas_xref
SET RELATION TO gntnum INTO temp1
REPLACE justreas WITH 14 FOR temp1.gntnum>0 AND justreas=1
', True, 24, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 12, N'adverbial precedes the subordinator and may not modify the intervening SC       ', N'SELECT DISTINCT C.GNTNUM FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' AND (b.claustyp=''S'' OR b.claustyp=''Q'')  INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' INNER JOIN gnt r ON r.hdptr=b.gntnum AND r.report$''SCONJ,QCONJ'' WHERE a.lxclass=''V'' AND ((a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3 AND c.gntnum3<r.gntnum3 )) INTO CURSOR temp1
INDEX on gntnum TAG id
SELECT justreas_xref
SET RELATION TO gntnum INTO temp1
REPLACE justreas WITH 15 FOR temp1.gntnum>0 AND justreas=1
', True, 36, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (3, 13, N'leading adverbial modifies leading cir participle exceptionally semantic reasons', NULL, False, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (3, 14, N'leading adverbial modifies leading cir particple optionally                     ', NULL, False, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 15, N'detached adverbial before circumstantial modified distal verb as default        ', N'SELECT c.gntnum3,c.gntnum as gntnum1,b.gntnum as gntnum2,a.gntnum as gntnum3,3 as hed,d.justreas,00 as justreas2,c.bkchapvers,a.svcord  FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''CIR'' AND b.class=''p'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' inner join justreas_xref d on d.gntnum=c.gntnum WHERE a.class=''f'' AND (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3) INTO CURSOR tempz1
	INDEX on gntnum1 TAG gntnum1
SELECT justreas_xref
SET RELATION TO gntnum INTO tempz1
replace justreas with 1 FOR tempz1.justreas=1
', False, 15, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (3, 16, N'leading MJ modifies proximal circumstantial participle                          ', NULL, False, 37, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (3, 17, N'WS WST modifies circumstantial participle explicitly                            ', NULL, False, 11, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (3, 18, N'AGNTD modifies passive                                                          ', NULL, False, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 19, N'KAI (acfpair=BV) after ALLA is fixed construction, always has same hdptr as ALLA', NULL, True, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 20, N'IDOU modifies finite verb, not verbid                                           ', N'SELECT DISTINCT C.GNTNUM,jj.justtyp,jj.justreas FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  INLIST(jj.justtyp,1,3) WHERE a.lxclass=''V'' AND  (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)  AND c.report=''I'' AND a.class=''f'' and b.class<>''f'' AND ISNULL(jj.justtyp) INTO CURSOR temp1', True, 1, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 21, N'adverbial in wrong positing to modify proximal adjectival participle            ', NULL, True, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 22, N'OU skips participle/infinitive to modify finite verb                            ', NULL, True, 1, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 23, N'adverbial EI MJ coordinates distal verb, not proximal circumstantial participle ', N'SELECT b.gntnum as gntnumm,a.* FROM gnt a,gnt b WHERE a.gntnum+1=b.gntnum AND a.word=''EI '' AND b.word=''MJ '' AND a.hdptr>0 AND b.hdptr=a.hdptr into cursor temp1

SELECT a.* FROM gnt a,gnt b WHERE a.gntnum+1=b.gntnum AND a.word=''EI '' AND b.word=''MJ '' AND a.hdptr>0 AND b.hdptr<>a.hdptr
EI MJ always have same hdptr
', True, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 24, N'OU negates a conjunct sibling infinitive,  not the finite verb                  ', NULL, True, 8, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 25, N'adverbial modifies the distal subject infinitive of DEI                         ', NULL, True, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 26, N'MJ/OU plus ALLA modify the coordinate conjunct, not the proximal verb           ', NULL, True, 6, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 27, N'adverbial cannot modify participial attributive before its head if it follows   ', N'There are 186 leading participial attributives
SELECT a.* FROM gnt a,gnt b,gnt c WHERE a.class=''p'' AND a.dfunc=''Js'' AND b.gntnum=a.hdptr AND a.gntnum<b.gntnum AND a.gntnum=c.hdptr
And none of them follow the head
SELECT a.* FROM gnt a,gnt b,gnt c WHERE a.class=''p'' AND a.dfunc=''Js'' AND b.gntnum=a.hdptr AND a.gntnum<b.gntnum AND a.gntnum=c.hdptr AND b.gntnum<c.hdptr
Any such positioned 
', True, 5, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 28, N'OU negates a negative participle conjunct, not the control verb                 ', NULL, True, 0, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 29, N'OCB modifies the same head as the DO                                            ', NULL, True, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 30, N'IBN modifies infinitive, not participle or finite verb                          ', NULL, True, 1, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 31, N'MJ in infinitival phrase before infinitive always modifies infinitive           ', N'*SELECT m.lemma,h.strucrn,a.* FROM gnt a,hierpair h,gnt m WHERE a.gntnum=h.gntnum AND a.class=''n'' AND m.lemma=''MJ '' AND h.subgntnum=m.gntnum AND m.gntnum2<a.gntnum2 AND m.hdptr<>a.gntnum
If MJ is in the infinitival phrase before the infinitive, it always modifies the infinitive, even if another verb intervenes, unless it is part of an EI MJ construction, and then it modifies the head of EI.', NULL, 2, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 32, N'adverbial must be detached but the reason is too complex to label (see notes)   ', NULL, True, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 33, N'detached adverbial agrees with editor''s comma                                   ', NULL, False, 2, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 34, N'coder''s preference with reason but debatable                                    ', NULL, False, 2, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 35, N'adverbial modifier of verb does not modify closest verb for semantic reason     ', NULL, False, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 36, N'verbal noun governs this preposition                                            ', NULL, True, 44, N'9Jan18
coding reasons for attributive report=JPRAN


SELECT a.dfunc,a.grel,a.report,COUNT(*),ROUND(COUNT(*)/40.09,0) as pct,g.descr,r.descr,h.art FROM gnt a,grel g,report r,gnt h ;
	WHERE a.report=r.report AND a.grel=g.grel AND a.class$''PM'' AND h.gntnum=a.hdptr and a.gntnum in ;
	(SELECT hdptr FROM gnt WHERE acfpair=''OP'') AND a.dfunc$''J'' GROUP BY a.dfunc,a.grel,a.report,g.descr,r.descr,h.art;
	INTO CURSOR adv_adttrib_PP
', 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 37, N'preposition goes with the head verbal noun better than with the matrix verb     ', NULL, False, 66, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (7, 38, N'uncoordinated trailing genitive skips nearest noun candidate for semantic reason', NULL, NULL, 8, NULL, 1900);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (7, 39, N'uncoordinated trailing genitive skips nearest noun candidate due to articles    ', NULL, True, 11, NULL, 1900);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 40, N'PP attributive to a fragment                                                    ', NULL, True, 1, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 41, N'PP belongs to s subset of the verb dependents                                   ', NULL, NULL, 41, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 42, N'PP is so close after noun and so distant from verb                              ', NULL, NULL, 28, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 43, N'PP would be EIS/PROS IO-PP but verb already has IO                              ', NULL, NULL, 1, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (6, 44, N'tack-on SUN PP like semfunc=WIO goes with noun, not with verb                   ', NULL, NULL, 2, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (8, 45, N'person agreement exception (solecism) between RC verb and antecedent ppronoun   ', NULL, NULL, 2, NULL, 1908);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 51, N'leading adverbial skips circumstantial participle or gen abs for remote finite  ', N'SELECT DISTINCT C.GNTNUM,jj.justtyp,jj.justreas FROM gnt a INNER JOIN gnt b ON a.senp=b.senp AND b.lxclass=''V'' INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.acfpair=''BV'' AND c.lxclass<>''V'' LEFT OUTER JOIN justreas_xref j ON c.gntnum=j.gntnum LEFT OUTER JOIN justreas jj ON j.justreas=jj.justreas AND  INLIST(jj.justtyp,1,3) WHERE a.lxclass=''V'' AND  (a.gntnum3>b.gntnum3 AND b.gntnum3>c.gntnum3)  AND b.grel=''CIR'' AND a.class=''f'' AND ISNULL(jj.justtyp) INTO CURSOR temp1', True, 62, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 52, N'INA MJ always both modify the subordinator clause verb                          ', NULL, True, 2, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 53, N'adverbial modifies remote content verbid rather than unitary head verb          ', NULL, True, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 54, N'adverbial modifies remote content verbid rather than the nearest clause matrix  ', NULL, True, 7, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 55, N'adverbial must modify remote unitary participle rather than nearer llnk helping ', NULL, True, 8, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (9, 60, N'independent  discourse clause fragment.subordinator OTI=because, answer to why q', NULL, NULL, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (9, 61, N'independent subordinator clause with subordinator KAQWS or INA                  ', NULL, NULL, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (10, 63, N'negative negates its head but not its coordinate matrix verb                    ', NULL, NULL, 8, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (10, 64, N'EI MJ negates its head but not its coordinate matrix verb                       ', NULL, NULL, 2, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (11, 65, N'samesubj infinitival object of DOKEW is report=IDN exceptionally instead of NOBJ', N'1May19  
Discourse is a major discriminator of control verb types (lexemev.verbtype) based on lexemev.disctyp1.
DOKEW is the only discourse control verb that may take a non-discourse infinitive (report=NOBJI) meaning SEEM
	which it usually does if samesubj, with one IDN exception (justtyp=11).', NULL, 3, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (8, 66, N'tack-on subject of singular finite verb fails to agree in person                ', N'This rare person agreement exception (tack-on subject) is put in justreason instead of inventing a colnam attribute gnt.persexcep like numbexcep.
1May19 justtyp=12 (justreas=66) is used in sqlnum=167,168.

This SQL shows that the tack-on subject of a singular verb that fails at person agreement has a prior conjunct subject sibling that does agree.
SELECT b.sibrn,c.sibrn, b.pers,a.pers,b.word,c.* FROM gnt a INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.grel=''SUBJ'' AND c.kaigrp>0 ;
	AND a.numb=''S'' AND a.class=''f'' AND c.lxclass<>''V'' AND a.pers<>c.pers AND NOT a.pers+c.pers$''3 ''  ;
	LEFT OUTER JOIN gnt b on b.kaigrp=c.kaigrp and b.grel=''SUBJ''  and b.pers=a.pers AND b.sibrn<c.sibrn WHERE NOT ISNULL(b.gntnum)
', True, 2, N'SELECT c.* FROM gnt a INNER JOIN gnt c ON a.gntnum=c.hdptr AND c.grel=''SUBJ'' AND c.kaigrp>0 AND a.numb=''S'' AND a.class=''f'' AND c.lxclass<>''V'' AND a.pers<>c.pers AND NOT a.pers+c.pers$''3 ''  INTO CURSOR temp1', 167);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (13, 67, N'interrogative word without explicit interrogative clause                        ', NULL, NULL, 1, NULL, 483);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (12, 68, N'tack-on RC with indefinite pronoun instead of RP but with conjunct RC           ', NULL, NULL, 1, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (15, 69, N'resumption word                                                                 ', NULL, NULL, 6, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (14, 70, N'circumstantial participle subject other than pronoun or number                  ', NULL, NULL, 1, NULL, 1735);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (16, 71, N'marker preceded by npend which puts its position number high                    ', NULL, NULL, 1, NULL, 1773);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (17, 72, N'single subject has naturally plural verb                                        ', NULL, NULL, 2, NULL, 1978);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (18, 73, N'discourse subject not clausal or not subject of passive discourse verb          ', N'derivation of report=SUBJD', NULL, 15, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (19, 74, N'genitive dependent of comparative is merely genitive, not comparative           ', N'exceptional discriminator for report GCMPR', NULL, 4, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (20, 75, N'genitive dependent of positive acts as a genitive object of comparison          ', N'exception to derivation of report GCMPR', NULL, 1, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (21, 76, N'report=DOSUN is a coordinate sibling of a  DOSUN whose osrcptr matches          ', N'This justtyp=21 is for rrepder for report=DOSUM and it compensates for the limits of the referencing system where one source substitutes for a whole coordinate set.', NULL, 3, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (22, 77, N'anarthrous genitive case of articular genitive is genitive, not app             ', N'rrepder GEN2, APP', NULL, 22, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (23, 78, N'articular genitive case of articular genitive is app, not genitive              ', N'rrepder GEN2/APP', NULL, 7, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (24, 79, N'genitive case of anarthrous genitive is genitive, not appositive                ', N'rrepder: GEN, APP

29Dec19 since trailing genitive genitive is 4 times as frequent as appositive genitive, this strategy for justreas=77,79 seems flawed (from the perspective of minimizing the exceptions and maximizing the defaults) and should probably be reversed, especially since this is the largest justreas.
SELECT b.grel,b.art,COUNT(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''Zs'' AND a.case=''G'' AND b.case=''G'' AND a.senrn<b.senrn GROUP BY b.grel,b.art
', NULL, 130, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (25, 80, N'negative in interrogative sentence is not QNEG                                  ', N'rrepder for QNEG', NULL, 35, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (26, 81, N'negative in noninterrogative sentence is QNEG                                   ', N'rrepder for QNEG', NULL, 2, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (27, 82, N'oblique DD fragments                                                            ', N'rrepder for report=DD', NULL, 5, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (28, 83, N'fully concordant adjective to articular head is appositive, not attributive     ', N'created 20Sep19 for RM12: 2 for sqlnum=339', NULL, 3, NULL, 339);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (29, 84, N'articular phrase gap other than finite verb                                     ', N'This is an exception to sqlnum=1049, a general rule to gaps in articular phrases by interruptions other than finite verbs,
for bkchapvers=2P 1: 4, see notes.
', NULL, 1, NULL, 1049);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (30, 85, N'anarthrous participle other than ARCWN with substantival modifier (app/gen)     ', N'This syntax construction, at AC 5:14 is a violation of both sqlnum=1996 and 2003.', NULL, 1, NULL, 1996);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (31, 86, N'bitransitive report=DO2                                                         ', N'9Oct19
rrepder for grel=dO', NULL, 11, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (32, 87, N'temporal dative relative pronoun                                                ', N'rrepder for report=TMPDO', NULL, 4, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (34, 89, N'relative pronoun of means                                                       ', N'rrepder for report=MEANS', NULL, 4, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (36, 91, N'local dative relative pronoun                                                   ', N'rrepder for report=LOCE', NULL, 2, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 97, N'adverbial is separated from the nearest verb by a comma                         ', NULL, NULL, 25, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 98, N'adverbial is separated from nearest verb for good semantic reason               ', NULL, NULL, 5, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (1, 99, N'adverbial is separated from nearest verb for semantic reason deemed by coder    ', NULL, NULL, 39, NULL, 0);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (37, 100, N'second genitive on the same head (one not coordinated)                          ', N'This justreas was introduced in the 10Dec19 kai simplification (see studies)
', NULL, 12, NULL, 2036);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (39, 102, N'asyndeton conjunct is an explicit conjunct with kaigrp>0 for semantic reasons   ', NULL, NULL, 4, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (40, 103, N'tack-on subject of singular finite verb fails to agree in number                ', NULL, NULL, 1, NULL, 1978);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (41, 104, N'true double negative MJ on PERIF/PERFN and OU on head verb                      ', NULL, NULL, 1, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (41, 106, N'negative in a MJ clause would be MJDE but is OUDE because the indicativ verb    ', NULL, NULL, NULL, NULL, NULL);

INSERT INTO [justreas] ([JUSTTYP], [JUSTREAS], [DESCR], [COMMENT], [DETERMINED], [CNT], [JUSTSQL], [SQLNUM]) VALUES (41, 107, N'classical negative: O=factual, M=hypothetical, contrary to negmorul=1           ', N'This set was loaded from cnstpart5 with cnstnum=230 but I do not see where it is used
28Feb24
SELECT periodcmpl,cnstnumm,* FROM gntneg WHERE gntnum in (SELECT gntnum FROM justreas_xref WHERE justreas=107)
Interestingly, this justreas=107 from cnstpart5 agrees well with the programmatic identification made by the cnstnumm SQL
	but that system did not rely on manually posted exceptions as discovered by syntxsql1 violations.
A search of sqlnumex shows that justreas=107 is not a violation of any particular sqlnum.
SELECT * FROM justreas_xref WHERE justreas=107
*0', NULL, NULL, NULL, NULL);

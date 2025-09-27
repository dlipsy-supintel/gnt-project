INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'lexeme, sole or limited alternate construction parts                            ', N'list of (68) SELECTED LEXEMES, and an exhaustive list of  CONSTRUCTION PARTS  each lexeme must occur in.
This means that the lexeme must occur in one of these constructions listed below it.
The lexeme may also occur in other optional constructions.

*all lemmas-construction parts where lemmas are required unique or limited alternates.
SELECT lemma,cnstnum,cnstpart FROM cnstpmast WHERE lemma>'' '' UNION sele lemma,cnstnum,cnstpart from cnstlem INTO CURSOR temp1
*247

*distribution of those lemma-cnstruction-part, frequency from gnt.dbf.
*This shows all the constructions for a particular lemma.
SELECT a.lemma,a.cnstnum,a.cnstpart,MIN(c.bkchapvers) as bkchapvers,count(*) FROM temp1 a,cnstpart5 b,gnt c;
	WHERE a.lemma =c.lemma AND a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart AND b.gntnum=c.gntnum;
	GROUP BY a.lemma,a.cnstnum,a.cnstpart INTO CURSOR temp2


*add three labels to the TOC (this is only a frequency distribution)
*Order: lemma, general construction type, construction, construction part, frequency of occurrences.
SELECT a.lemma,a.cnt,c.cnsttyp,d.vc1descr as gen_construc_type,a.cnstnum,a.cnstpart,c.descr as cnstnam,b.descr as partnam,b.optreq,b.leadpart,b.wdsperpart FROM temp2 a,cnstpmast b,cnstmast c,codes d WHERE a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart AND a.cnstnum=c.cnstnum AND d.colnam=''CNSTTYP '' AND c.cnsttyp=d.code INTO CURSOR lemcnsttoc ORDER BY a.lemma,c.cnsttyp,d.vc1descr,a.cnstnum,a.cnstpart

************************************************
*all words in with those lemmas and construction parts, plus the gntnum and sentence and construction group
SELECT a.lemma,a.cnstnum,a.cnstpart,b.gntnum,c.senp,b.cnstgrp,c.bkchapvers FROM temp1 a,cnstpart5 b,gnt c;
	WHERE a.lemma =c.lemma AND a.cnstnum=b.cnstnum AND a.cnstpart=b.cnstpart AND b.gntnum=c.gntnum;
	into cursor temp3

*TOC by lemma, cnstnum,cnstpart,senp also telling how many construction groups of that construction are in each sentence.
	
SELECT lemma,cnstnum,cnstpart,senp,count(distinct cnstgrp) FROM temp3 GROUP BY lemma,cnstnum,cnstpart,senp into cursor temp4

', N'lex  ', N'cnst ', N'3/4 levels of TOC
lemma in alpha order, (cnsttyp, cnstnum-cnstpart)
The primary TOC is cnstnum-cnstpart per lemma.
But cnsttyp is a way of grouping the constructions.

Scope of lemmas:
	cnstpmast.lemma>'' '' (this construction part must be played by this particular lemma only)
	or cnstlem.lemma (this lemma 


There are pontentially three levels of lemma inclusion for this TOC order:
1. all lemmas for all members of  construction structures (most inclusive)
2. all lemmas for all parts of constructions
3. all lemmas for parts that have a sole or limited alternate set of lemmas (most exclusive): this TOC.


*************', 1);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'logically-grouped dependent category/class, grouped grammatical relations       ', N'5 Levels in 2 dimensions: (lxcat,class) (acfpair, acfpair, report)


*total competed word for the percents.
sele count(*) from gnt where periodcmpl=1 and class>'' '' into cursor count
kcnt=cnt

*Distribution with counts and percents
SELECT a.lxcat,a.class,b.acfpair,b.grel,a.report,b.descr,;
	count(*),round(count(*)*100/kcnt,2) as ptc,count(distinct lemma) as lexemecnt, min(lemma) as minlemma, max(lemma) as maxlemma;
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.lxcat,a.class,b.acfpair,b.grel,a.report,b.descr;
	INTO CURSOR temp1

*add the TOC labels for the 5 levels.	
SELECT k.lxcatname,c.classname,r.descr as gen_gram_rel1,g.descr as gen_gram_rel,a.descr as detail_gram_rel,a.cnt,a.ptc,a.lexemecnt ;
	from temp1 a,class c,acfpair r,grel g,cat k ;
	WHERE a.class=c.class and a.grel=g.grel and a.lxcat=k.lxcat  and a.acfpair=r.acfpair;
	ORDER BY k.roword,c.roword,g.roword,a.report;
	into cursor reports_by_class

************ Sentence sentence details for the 5-level classification of grammatical relation by class above
SELECT a.lxcat,a.class,b.acfpair,b.grel,a.report,b.descr,min(bkchapvers) as bkchapvers,a.sen,a.senp,count(*);
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.lxcat,a.class,b.acfpair,b.grel,a.report,b.descr,a.sen,senp;
	INTO CURSOR temp2



*************************************************************************************below the 7 levels (now changed to 5
*The grammatical relations distribution by class are outlined by 7 levels
*	(lexical category, class), (dependency function, head component function, complement-adjunct, general grammatical function, specific grammatical function)


*total competed word for the percents.
sele count(*) from gnt where periodcmpl=1 and class>'' '' into cursor count
kcnt=cnt

*Distribution with counts and percents
SELECT a.lxcat,a.class,a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.grel,a.report,b.descr,;
	count(*),round(count(*)*100/kcnt,2) as ptc,count(distinct lemma) as lexemecnt, min(lemma) as minlemma, max(lemma) as maxlemma;
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.lxcat,a.class,a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.grel,a.report,b.descr;
	INTO CURSOR temp1
*615 classificaiton headings
*add the TOC labels for the 7 levels.	
SELECT k.catname,c.classname,d.hfuncnam,u.dfuncnam,s.mdescr as struc_part,g.descr as gen_gram_rel,a.* ;
	from temp1 a,class c,fpair f,acdfunc s,grel g,lxcat k,hfunc d,dfunc u ;
	WHERE a.class=c.class AND a.fpair=f.fpair AND a.acdfunc=s.acdfunc and a.grel=g.grel and a.lxcat=k.lxcat and a.hfunc=d.hfunc and a.dfunc=u.dfunc ;
	ORDER BY k.roword,c.roword,f.roword,s.roword;
	into cursor reports_by_class

************ Sentence details for the 7-level classification of grammatical relation by class above

SELECT a.lxcat,a.class,a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.grel,a.report,b.descr,min(bkchapvers) as bkchapvers,a.sen,a.senp,count(*);
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.lxcat,a.class,a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.grel,a.report,b.descr,a.sen,senp;
	INTO CURSOR temp2
*25806 instances of the sentences (out of 1747 sentences)
*SELECT senp,count(*) FROM temp2 GROUP BY senp INTO CURSOR temp3
*1747 completed sentences
*SELECT avg(cnt) FROM temp3
*The average sentence has 14.77 distinct class-grammatical relation combinations


', N'class', N'gr   ', NULL, 2);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'logically-grouped grammatical relations                                         ', N'*The grammatical relations distribution are outlined by 4 levels.
*	(dependency function, general grammatical function levels 1 and 2, specific grammatical function)
*all the attributes of the report would naturally be accessible via this TOC organization

Order: dfunc,acfpair,greport2,report
(acfpair=fpair+acdfunc. fpair=dfunc+hfunc)

*total competed word for the percents.
sele count(*) from gnt where periodcmpl=1 and class>'' '' into cursor count
kcnt=cnt


*Distribution with counts and percents
SELECT a.dfunc,b.acfpair,b.greport2,a.report,b.descr,;
	count(*),round(count(*)*100/kcnt,2) as ptc,count(distinct lemma) as lexemecnt, min(lemma) as minlemma, max(lemma) as maxlemma;
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.dfunc,b.acfpair,b.greport2,a.report,b.descr;
	INTO CURSOR temp1
*364 classificaiton headings (reports)
*add the TOC labels for the 7 levels.	
SELECT u.dfuncnam as dep_func,r.descr gen_gram_rel1,g.descr as gen_gram_rel,a.* ;
	from temp1 a,dfunc u,acfpair r,greport2 g;
	WHERE a.dfunc=u.dfunc and a.acfpair=r.acfpair and a.greport2=g.greport2;
	ORDER BY g.roword,a.report;
	into cursor reports
*364

	

************ Sentence details for the r-level classification of grammatical relation

SELECT a.dfunc,b.acfpair,b.greport2,a.report,b.descr,min(bkchapvers) as bkchapvers,a.sen,a.senp,count(*);
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.dfunc,b.acfpair,b.greport2,a.report,b.descr,a.sen,senp;
	INTO CURSOR temp2
*22775 instances of the sentences (out of 1747 sentences)
*SELECT senp,count(*) FROM temp2 GROUP BY senp INTO CURSOR temp3
*1747 completed sentences
*SELECT avg(cnt) FROM temp3
*The average sentence has 13.04 distinct grammatical relations


*************************************************************************************old below prior to acfpair
*Distribution with counts and percents
SELECT a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.greport2,a.report,b.descr,;
	count(*),round(count(*)*100/kcnt,2) as ptc,count(distinct lemma) as lexemecnt, min(lemma) as minlemma, max(lemma) as maxlemma;
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.greport2,a.report,b.descr;
	INTO CURSOR temp1
*367 classificaiton headings (reports)
*add the TOC labels for the 7 levels.	
SELECT d.hfuncnam,u.dfuncnam,s.mdescr as struc_part,g.descr as gen_gram_rel,a.* ;
	from temp1 a,fpair f,acdfunc s,greport2 g,hfunc d,dfunc u ;
	WHERE a.fpair=f.fpair AND a.acdfunc=s.acdfunc and a.greport2=g.greport2 and a.hfunc=d.hfunc and a.dfunc=u.dfunc ;
	ORDER BY f.roword,s.roword,a.greport2,a.report;
	into cursor reports_by_class

************ Sentence details for the 7-level classification of grammatical relation by class above

SELECT a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.greport2,a.report,b.descr,min(bkchapvers) as bkchapvers,a.sen,a.senp,count(*);
 	FROM gnt a,report b WHERE a.report=b.report AND a.periodcmpl=1;
	GROUP BY a.fpair,a.dfunc,a.hfunc,b.acdfunc,b.greport2,a.report,b.descr,a.sen,senp;
	INTO CURSOR temp2
*22775 instances of the sentences (out of 1747 sentences)
*SELECT senp,count(*) FROM temp2 GROUP BY senp INTO CURSOR temp3
*1747 completed sentences
*SELECT avg(cnt) FROM temp3
*The average sentence has 13.04 distinct grammatical relations', N'gr   ', N'     ', NULL, 3);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'alphabetic dependent lexeme, logically-grouped grammatical relations            ', N'*The grammatical relations distribution by class are outlined by 7 levels
*	(lexical category, class), (dependency function, head component function, complement-adjunct, general grammatical function, specific grammatical function)

4 Levels in 2 dimensions: (lemma) (acfpair, greport2, report)



*total competed word for the percents.
sele count(*) from gnt where periodcmpl=1 and class>'' '' into cursor count
kcnt=cnt

*Distribution with counts and percents
SELECT l.grcolate,a.lemma,a.lexart,b.acfpair,b.greport2,b.report,b.descr,;
	count(*),round(count(*)*100/kcnt,2) as ptc;
 	FROM gnt a,report b,lexeme l WHERE a.report=b.report AND a.periodcmpl=1 and a.lemma=l.lemma and a.lexart=l.lexart;
	GROUP BY l.grcolate,a.lemma,a.lexart,b.acfpair,b.greport2,b.report,b.descr;
	INTO CURSOR temp1
*8567 classificaiton headings for the 3118 lexemes that have been used so far of the total 5458 lexemes.


*add the TOC labels for the 7 levels.	
SELECT a.lemma,a.lexart,r.descr as gen_gram_rel1,g.descr as gen_gram_rel2,a.descr,a.cnt ,a.ptc;
	from temp1 a, acfpair r,greport2 g;
	WHERE a.greport2=g.greport2 and a.acfpair=r.acfpair;
	ORDER BY a.grcolate,r.roword;
	into cursor lexemes_reports
*8567

SELECT * from gnt WHERE periodcmpl=1 AND class>'' ''
*41486 words
************ Sentence details for the 7-level classification of grammatical relation by class above
SELECT l.grcolate,a.lemma,b.acfpair,b.greport2,b.report,b.descr,min(a.bkchapvers) as bkchapvers,a.sen,a.senp,count(*);
 	FROM gnt a,report b,lexeme l WHERE a.report=b.report AND a.periodcmpl=1 and a.lemma=l.lemma and a.lexart=l.lexart;
	GROUP BY l.grcolate,a.lemma,b.acfpair,b.greport2,b.report,b.descr,a.sen,a.senp;
	INTO CURSOR temp2
*33335 instances of the sentences (out of 1747 sentences)
*SELECT senp,count(*) FROM temp2 GROUP BY senp INTO CURSOR temp3
*1747 completed sentences
*SELECT avg(cnt) FROM temp3
*The average sentence has 14.77 distinct class-grammatical relation combinations


', N'lex  ', N'gr   ', NULL, 4);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'predicate type type (lexical)                                                   ', N'SELECT n.vn1descr,a.fthruord,a.predtyp1,a.predtyp,a.preddescr,count(*),ROUND(count(*)*100/8002,0) as pct FROM pred a,gnt b,colvaln1 n WHERE a.predtyp=b.predtyp AND n.colnam=''FTHRUORD1 '' AND a.fthruord1=n.valn1 GROUP BY a.fthruord1,n.vn1descr,a.fthruord,a.predtyp1,a.predtyp,a.preddescr INTO CURSOR predtyp_distrib2
', N'pt   ', N'     ', NULL, 5);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'structure type                                                                  ', N'This is obsolete see new lxstructyp.dbf
new since ciupdat
SELECT cat,syntagtyp,cidfunc,''A'' as art,dfunc,count(*),MIN(gntnum),MAX(gntnum) FROM gnt WHERE class>'' '' AND periodcmpl=1 AND gntnum in (sele hdptr FROM gnt WHERE class=''A'' AND fpair=''Js'') GROUP BY cat,syntagtyp,cidfunc,dfunc;
	UNION SELECT cat,syntagtyp,cidfunc,'' '' as art,dfunc,count(*),MIN(gntnum),MAX(gntnum) FROM gnt WHERE class>'' '' AND periodcmpl=1 AND NOT gntnum in (sele hdptr FROM gnt WHERE class=''A'' AND fpair=''Js'') GROUP BY cat,syntagtyp,cidfunc,dfunc
*157

**prior to ciupdat
SELECT gntnum,cat,IIF(EMPTY(syntagtyp),cat,syntagtyp) as syntagtyp,art,dfunc FROM gnt WHERE dfunc>'' '' AND periodcmpl=1 INTO CURSOR temp1
*41468
SELECT cat,syntagtyp,art,dfunc,count(*) FROM temp1 GROUP BY cat,syntagtyp,art,dfunc INTO CURSOR lxstructyp
*now put them in the proper order with labels
', N'st1  ', N'     ', N'Here are several proposals for lxstructyp:
sele acfpair,fpair,ihfunc,ihfunc2,count(*) from gnt where NOT EMPTY(acfpair+fpair+ihfunc+ihfunc2+hfunc) group by acfpair,fpair,ihfunc,ihfunc2
*128 (but lacks the natural hfunc)

sele cat,acfpair,fpair,ihfunc,ihfunc2,count(*) from gnt where NOT EMPTY(acfpair+fpair+ihfunc+ihfunc2+hfunc) group by cat,acfpair,fpair,ihfunc,ihfunc2
*217
sele cat,fpair,ihfunc,ihfunc2,count(*) from gnt where NOT EMPTY(acfpair+fpair+ihfunc+ihfunc2+hfunc) group by cat,fpair,ihfunc,ihfunc2
*167 (but lacks the natural hfunc)
sele a.cat,a.fpair,a.ihfunc,a.ihfunc2,count(*) from gnt a where NOT EMPTY(a.acfpair+a.fpair+a.ihfunc+a.ihfunc2+a.hfunc) group by a.cat,a.fpair,a.ihfunc,a.ihfunc2
167

sele a.cat,a.fpair,a.ihfunc,a.ihfunc2,r.spart,count(*) from gnt a, report r where a.report=r.report and  NOT EMPTY(a.acfpair+a.fpair+a.ihfunc+a.ihfunc2+a.hfunc) group by a.cat,a.fpair,a.ihfunc,a.ihfunc2,r.spart
*205 (but lacks the hfuncr for report)

sele cat,acfpair,ihfunc,ihfunc2,count(*) from gnt where NOT EMPTY(acfpair+fpair+ihfunc+ihfunc2+hfunc) group by cat,acfpair,ihfunc,ihfunc2
*194 (but lacks the natural hfunc)

sele cat,ihfunc,ihfunc2,acfpair,hfunc,count(*) from gnt where NOT EMPTY(acfpair+fpair+ihfunc+ihfunc2+hfunc) group by cat,ihfunc,ihfunc2,acfpair,hfunc
*217


The 217 ones are my favorite at this point, 23Oct2011, because they have all three natural, actual hfunc, plus each report only goes under one acfpair.

sele cat,ihfunc,ihfunc2,acfpair,hfunc,count(*) from gnt where NOT EMPTY(acfpair+fpair+ihfunc+ihfunc2+hfunc) group by cat,ihfunc,ihfunc2,acfpair,hfunc into cursor temp1
*now 222

SELECT a.*,b.roword from temp1 a,cat b,ihfuncpair c WHERE a.cat=b.cat and a.ihfunc=c.ihfunc and a.ihfunc2=c.ihfunc ORDER BY b.roword,c.roword
SELECT a.*,b.roword from temp1 a,cat b,ihfuncpair c,acfpair d, hfunc e ;
	WHERE a.cat=b.cat and a.ihfunc=c.ihfunc and a.ihfunc2=c.ihfunc2 and a.acfpair=d.acfpair and a.hfunc=e.hfunc;
	ORDER BY b.roword,c.roword,d.roword,e.roword;
	into cursor temp2
	


', 6);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'attributive-appositive scale                                                    ', NULL, N'     ', N'     ', NULL, 7);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'structure architecture (gaps)                                                   ', N'use sctpattern', N'     ', N'     ', NULL, 8);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'grammatical relations, logically grouped lexeme                                 ', NULL, N'gr   ', N'lex  ', N'This is organized like reportcc
', 9);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'simplexes                                                                       ', NULL, N'     ', N'     ', NULL, 10);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'declensions                                                                     ', NULL, N'     ', N'     ', NULL, 11);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'conjugations                                                                    ', NULL, N'     ', N'     ', NULL, 12);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'predicate type (VP type) functional                                             ', NULL, N'     ', N'     ', NULL, 13);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'logically-grouped grammatical relations, structure part                         ', NULL, N'gr   ', N'cnst ', NULL, 14);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'logically-grouped grammatical relations, dependent lexical category             ', NULL, N'gr   ', N'class', NULL, 15);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'syntax coding policies                                                          ', NULL, N'     ', N'     ', N'see codpoloutlin.dbf (which has the TOC outline format.
(also policy.dbf and issues.dbf should be transferred into codpoloutlin.dbf', 16);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'declension, grammatical relaiton                                                ', NULL, N'decl ', N'gr   ', NULL, 17);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'actual case, grammatical relation                                               ', NULL, N'case ', N'gr   ', NULL, 18);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'grammatical relation, required dependent case                                   ', NULL, N'gr   ', N'case ', NULL, 19);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type: aphmtyp,complexity,aphmpos (116)                         ', N'level 1	articular phrase modifyer type (aphmtyp) 
level 2	complexity, (number of articular phrase modifyer type, not counting adverbial)
level 3  modifier positions (with adverbial as least important)

*develop level 2 complexity ordering factor
sele *,len(alltrim(aphtyp1)) as mcnt from aphtyp1 into cursor aphtyp1b

SELECT a.acdfunc,b.aphmtyp,e.*,a.descr,b.descr,c.descr,d.descr FROM acdfunc a,aphmtyp b,aphtyp1b c,aphtyp2 d,aphtyp e WHERE a.acdfunc=b.acdfunc AND OCCURS(b.aphmtyp,c.aphtyp1)=1 AND c.aphtyp1=e.aphtyp1 AND d.aphtyp2=e.aphtyp2 ORDER BY b.roword,c.mcnt,e.roword INTO CURSOR temp1
*116

****************

*The aphtyp order is JSBC in order to place the article-only pattern first.
*REPLACE ALL aphtyp1 WITH iif(''J''$upper(aphtyp),''J'','''')+iif(''P''$upper(aphtyp),''P'','''')+iif(''o''$aphtyp,''O'','''')+iif(''G''$upper(aphtyp) or ''0''$aphtyp or ''3''$aphtyp,''G'','''')+iif(''s''$aphtyp,''S'','''')

*the standard order SJBC is rejected
*REPLACE ALL aphtyp1 WITH iif(''G''$upper(aphtyp) or ''0''$aphtyp or ''3''$aphtyp,''G'','''')+iif(''s''$aphtyp,''S'','''')+iif(''J''$upper(aphtyp),''J'','''')+iif(''P''$upper(aphtyp),''P'','''')+iif(''o''$aphtyp,''O'','''')

*these were already performed on aphtyp.dbf
*REPLACE ALL aphtyp1 WITH iif(''P''$upper(aphtyp),''P'','''')+iif(''J''$upper(aphtyp),''J'','''')+iif(''G''$upper(aphtyp) or ''0''$aphtyp or ''3''$aphtyp,''G'','''')+iif(''o''$aphtyp,''O'','''')+iif(''s''$aphtyp,''S'','''')
replace all aphtyp1 with ''A'' for empty(aphtyp1)
*REPLACE ALL aphtypord WITH IIF(''C''$aphtyp,1,0)+IIF(''B''$aphtyp,2,0)+IIF(''S''$aphtyp1,4,0)+IIF(''O''$aphtyp1,4,0)+IIF(''P''$aphtyp1,8,0)+IIF(''J''$aphtyp1,16,0)+IIF(''G''$aphtyp1,32,0)
REPLACE ALL aphtyp2 WITH CHRTRAN(aphtyp,''ABC'','''')
REPLACE ALL aphtyp2ord WITH LEN(ALLTRIM(aphtyp2))+1
replace all aphtyp2 with ''A'' for empty(aphtyp2)
REPLACE ALL asms WITH IIF(''0''$aphtyp OR ''P''$aphtyp,''1'','''')+IIF(''J''$aphtyp, ''2'','''')+IIF(''G''$aphtyp, ''3'','''')+IIF(''g''$aphtyp OR ''p''$aphtyp,''4'','''')+IIF(''j''$aphtyp, ''5'','''')+IIF(''o''$aphtyp, ''6'','''')+IIF(''s''$aphtyp OR ''3''$aphtyp, ''7'','''')+IIF(''B''$aphtyp, ''8'','''')+IIF(''C''$aphtyp, ''9'','''')

REPLACE ALL asms WITH IIF(''0''$aphtyp OR ''P''$aphtyp,''1'','''')+IIF(''J''$aphtyp, ''2'','''')+IIF(''G''$aphtyp, ''3'','''')+IIF(''g''$aphtyp OR ''p''$aphtyp,''4'','''')+IIF(''j''$aphtyp, ''5'','''')+IIF(''o''$aphtyp, ''6'','''')+IIF(''s''$aphtyp OR ''3''$aphtyp, ''7'','''')+IIF(''B''$aphtyp, ''8'','''')

REPLACE ALL asms2 WITH IIF(''0''$aphtyp2 OR ''P''$aphtyp2,''1'','''')+IIF(''J''$aphtyp2, ''2'','''')+IIF(''G''$aphtyp2, ''3'','''')+IIF(''g''$aphtyp2 OR ''p''$aphtyp2,''4'','''')+IIF(''j''$aphtyp2, ''5'','''')+IIF(''o''$aphtyp2, ''6'','''')+IIF(''s''$aphtyp2 OR ''3''$aphtyp2, ''7'','''')

REPLACE ALL asms2 WITH IIF(''0''$aphtyp2 OR ''P''$aphtyp2,''2'','''')+IIF(''J''$aphtyp2, ''4'','''')+IIF(''G''$aphtyp2, ''5'','''')+IIF(''g''$aphtyp2 OR ''p''$aphtyp2,''6'','''')+IIF(''j''$aphtyp2, ''7'','''')+IIF(''o''$aphtyp2, ''8'','''')+IIF(''s''$aphtyp2 OR ''3''$aphtyp2, ''9'','''')+IIF(''A''$aphtyp, ''3'','''')

REPLACE ALL asms WITH IIF(''0''$aphtyp OR ''P''$aphtyp,''2'','''')+IIF(''A''$aphtyp, ''3'','''')+IIF(''J''$aphtyp, ''4'','''')+IIF(''G''$aphtyp, ''5'','''')+IIF(''g''$aphtyp OR ''p''$aphtyp,''6'','''')+IIF(''j''$aphtyp, ''7'','''')+IIF(''o''$aphtyp, ''8'','''')+IIF(''s''$aphtyp OR ''3''$aphtyp, ''9'','''')+IIF(''B''$aphtyp, ''B'','''')

REPLACE ALL asms3 WITH IIF(''0''$aphtyp2 OR ''P''$aphtyp2,''2'','''')+IIF(''A''$aphtyp2, ''3'','''')+IIF(''J''$aphtyp2, ''4'','''')+IIF(''G''$aphtyp2, ''5'','''')+IIF(''g''$aphtyp2 OR ''p''$aphtyp2,''6'','''')+IIF(''j''$aphtyp2, ''7'','''')+IIF(''o''$aphtyp2, ''8'','''')+IIF(''s''$aphtyp2 OR ''3''$aphtyp2, ''9'','''')+IIF(''B''$aphtyp2, ''B'','''')


SELECT * from aphtyp2 INTO dbf tempdbf1 ORDER BY roword1,aphtyp2cnt,asms2
BROWSE last
REPLACE ALL roword WITH RECNO()

*forst construct the aphmtyp-aphtyp1 crossproduct.
SELECT ''G'' as aphmtyp,''Z'' as acdfunc,aphtyp1 FROM aphtyp1 WHERE ''G''$aphtyp1;
	UNION SELECT ''J'' as aphmtyp,''J'' as acdfunc,aphtyp1 FROM aphtyp1 WHERE ''J''$aphtyp1;
	UNION SELECT ''O'' as aphmtyp,''J'' as acdfunc,aphtyp1 FROM aphtyp1 WHERE ''O''$aphtyp1;
	UNION SELECT ''P'' as aphmtyp,''J'' as acdfunc,aphtyp1 FROM aphtyp1 WHERE ''P''$aphtyp1;
	UNION SELECT ''S'' as aphmtyp,''Z'' as acdfunc,aphtyp1 FROM aphtyp1 WHERE ''S''$aphtyp1;
	INTO CURSOR temp12
*43
	
select  ''J'' as acdfunc, ''A'' as aphmtyp,* from aphtyp where aphtyp1=''A'';
	union SELECT a.acdfunc,a.aphmtyp,b.* from temp12 a,aphtyp b WHERE a.aphtyp1=b.aphtyp1 into cursor temp13
*116

sele * from temp13 ORDER BY acdfunc,aphmtyp,aphtyp1,aphtyp2ord,asmposstr into cursor temp14
sele b.descr,c.descr,d.descr,e.descr,a.* from temp14 a,acdfunc b,aphmtyp c,aphtyp1 d, aphtyp2 e ;
	where a.acdfunc=b.acdfunc and a.aphmtyp=c.aphmtyp and a.aphtyp1=d.aphtyp1 and a.aphtyp2=e.aphtyp2 into cursor temp15
114

Now we need some kind of station description
dfunc 2		b
aphmtyp 8	c
aphtyp1 14		d
aphtyp2 52		()a
asmposstr 66		e





5 order levels Order: dfunc(of astmodtyp), aphtyp1, aphtyp2 (in aphtyp2ord), asmposstr,aphtyp


SELECT hdptr,aphtyp, ;
	padr(iif(''P''$upper(aphtyp),''P'','''')+iif(''J''$upper(aphtyp),''J'','''')+iif(''G''$upper(aphtyp) or ''0''$aphtyp or ''3''$aphtyp,''G'','''')+iif(''o''$aphtyp,''o'','''')+iif(''s''$aphtyp,''s'',''''),4) as aphtyp2 ;
	FROM gnt WHERE aphtyp>'' '' INTO CURSOR temp1
SELECT aphtyp2,count(*) FROM temp1 GROUP BY aphtyp2

The idea is to classify them first by 5 aphmtyp (GJPOS, excluding A,B,C). They can go in alpha order.


SELECT DISTINCT a.hdptr,m.aphmtyp,m.asmposstrtation,m.aphmtyppos,h.aphtyp, ;
	padr(iif(''P''$upper(aphtyp),''P'','''')+iif(''J''$upper(aphtyp),''J'','''')+iif(''G''$upper(aphtyp) or ''0''$aphtyp or ''3''$aphtyp,''G'','''')+iif(''o''$aphtyp,''o'','''')+iif(''s''$aphtyp,''s'',''''),4) as aphtyp2 ;
	FROM gnt a,gnt h,report r,aphmtyppos m ;
	WHERE a.report=r.report AND r.aphmtyppos=m.aphmtyppos AND h.gntnum=a.hdptr and h.aphtyp>'' '' INTO CURSOR temp1
*9282
	
*SELECT hdptr,count(distinct aphmtyp) as cntmt,MIN(aphmtyp) as aphmtyp1,MAX(aphmtyp) as aphmtyp3 FROM temp1 WHERE aphmtyp$''PJGOS'' GROUP BY hdptr into cursor temp2

SELECT hdptr,count(distinct aphmtyp) as cntmt,MIN(aphmtyp) as aphmtyp1,MAX(aphmtyp) as aphmtyp2,aphtyp FROM temp1 WHERE aphmtyp$''PJGOS'' GROUP BY hdptr,aphtyp into cursor temp2
2485

SELECT cntmt,count(*) FROM temp2 GROUP BY cntmt
1 2136
2 324
3 25



', N'     ', N'     ', NULL, 20);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type: aphmtyp,aphmpos (132)                                    ', N'SELECT a.acdfunc,c.aphmtyp,c.asmpos,x.aphtyp,x.asmposstr,x.cnt,x.descr FROM acdfunc a,aphmtyp b,aphmtyppos c,aphtyp x WHERE a.acdfunc=b.acdfunc AND b.aphmtyp=c.aphmtyp AND OCCURS(c.aphmtyppos,x.aphtyp)=1 AND (x.aphtyp=''A '' OR c.aphmtyp<>''A'') INTO CURSOR temp1 ORDER BY c.roword,x.roword
*132
', N'     ', N'     ', NULL, 21);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type: aphmpos,aphm (132)                                       ', N'SELECT c.asmpos,c.aphmtyp,x.asmposstr,x.aphtyp,x.cnt,x.descr FROM acdfunc a,aphmtyp b,aphmtyppos c,aphtyp x WHERE a.acdfunc=b.acdfunc AND b.aphmtyp=c.aphmtyp AND OCCURS(c.aphmtyppos,x.aphtyp)=1 AND (x.aphtyp=''A '' OR c.aphmtyp<>''A'') INTO CURSOR temp1 ORDER BY c.asmpos,b.roword,x.asmposstr,aphtyp
*132
', N'     ', N'     ', NULL, 22);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type unduplicated (64)                                         ', N'SELECT * from aphtyp ORDER BY roword
', N'     ', N'     ', NULL, 23);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type, unduplicated, position set order (64)                    ', N'SELECT * from aphtyp ORDER BY asmposstr,roword
', N'     ', N'     ', NULL, 24);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type 1 (ignoring position and adverbials) (22)                 ', N'SELECT a.aphtyp1,a.descr,count(*) FROM aphtyp1 a,aphtyp b,gnt c WHERE a.aphtyp1=b.aphtyp1 AND b.aphtyp=c.aphtyp GROUP by a.roword,a.aphtyp1,a.descr
', N'     ', N'     ', NULL, 25);

INSERT INTO [tocprgs] ([DESCR], [TOCPRG], [TOCDIM1], [TOCDIM2], [COMMENT], [PRK1TOCP]) VALUES (N'articular phrase type 1 (ignoring position) (52)                                ', N'SELECT a.aphtyp2,a.descr,count(*) FROM aphtyp2 a,aphtyp b,gnt c WHERE a.aphtyp2=b.aphtyp2 AND b.aphtyp=c.aphtyp GROUP by a.roword,a.aphtyp2,a.descr
', N'     ', N'     ', NULL, 26);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'AN_EAN_marker_grel                                                              ', N'EAN                 ', N'MARKER    ', N'SELECT a.class,a.lemma,a.marker,m.descr,a.dfunc,a.grel,MIN(a.report+'' ''+r.descr),COUNT(*) FROM gnt a INNER JOIN report r ON a.report=r.report LEFT OUTER JOIN marker m ON a.marker=m.marker WHERE(a.lemma=''AN '' OR a.lemma=''EAN '') AND a.hdptr>0 GROUP BY a.class,a.lemma,a.marker,m.descr,a.dfunc,a.grel into CURSOR AN_EAN_marker_grel', N'SELECT a.class,a.lemma,a.marker,m.descr,a.dfunc,a.grel,MIN(a.report+'' ''+r.descr),COUNT(*) FROM gnt a INNER JOIN report r ON a.report=r.report LEFT OUTER JOIN marker m ON a.marker=m.marker WHERE(a.lemma=''AN '' OR a.lemma=''EAN '') AND a.hdptr>0 GROUP BY a.class,a.lemma,a.marker,m.descr,a.dfunc,a.grel into AN_EAN_marker_grel
', 1, 51, N'd', 5, 6, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'EI_report_distrib                                                               ', N'                    ', N'REPORT    ', N'SELECT a.dfunc,a.acfpair,a.grel,g.descr as general_relation,a.report,r.descr,count(*),ROUND(count(*)/1.82,0) as pct FROM gnt a,report r,grel g WHERE r.grel=g.grel AND a.report=r.report AND a.lemma=''EI '' AND a.periodcmpl=''P'' GROUP BY g.roword,a.dfunc,a.acfpair,a.grel,a.report,r.descr,g.descr INTO CURSOR EI_report_distrib', NULL, 2, 42, N'd', 5, 9, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'KAI_reports_distrib                                                             ', N'                    ', N'REPORT    ', N'SELECT a.dfunc,a.grel,g.descr,a.semfunc,count(*) FROM gnt a,grel g WHERE a.grel=g.grel AND a.lemma=''KAI '' AND a.periodcmpl=''P'' GROUP BY a.dfunc,a.grel,g.descr,a.semfunc INTO CURSOR KAI_reports_distrib', NULL, 3, 42, N'd', 5, 7, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'MEN_contrastants_and_demonstrativized_RP_with_signs                             ', N'GNT                 ', N'MENGRP    ', N'SELECT m.aox,c.descr100 as men_word_OR_demonstrativized_RP,m.mdx,cc.descr100 as ''contrastant_type'',COUNT(*),a.dfunc,a.periodcmpl FROM mensigned m,codes c,codes cc,gnt a WHERE m.mdx=cc.code AND cc.colnam=''MDX'' AND m.aox=c.code AND c.colnam=''AOX '' AND a.gntnum=m.mensigned GROUP BY m.aox,m.mdx,c.descr100,cc.descr100,a.dfunc,a.periodcmpl INTO CURSOR MEN_contrastants_and_demonstrativized_RP_with_signs', N'These are kinds of components in the MEN 8 men constructions (mencnst.dbf),
	which includes the demonstrativized relative pronouns due to the editorial period,
	due to the similarity of these 8 constructions, even though the demonstrativized RP sometimes lacks MEN.', 4, 62, N'd', 5, 28, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'NT_metaclitics_and_contextual_accent_rule_and_previous_word                     ', N'GNT                 ', N'ACCRUL2   ', N'SELECT a.bkchapvers,a.ntword,b.ntword,b.gntnum,a.iacctyp,ia.descr,b.iacctyp,ib.descr,r.accsect,s.descr as section,l.accrul2, r.descr as contextualrule FROM gnt a,gnt b,iacctyp ia,iacctyp ib,carap l,accrul2 r,accsect s WHERE r.accrul2=l.accrul2 AND b.gntnum=l.gntnum AND a.iacctyp=ia.iacctyp AND b.iacctyp=ib.iacctyp AND b.iacctyp$''IEe'' AND a.gntnum2+1=b.gntnum2 AND r.accsect=s.accsect INTO CURSOR NT_metaclitics_and_contextual_accent_rule_and_previous_word', N'This lists all the GNT metaclitic words in their verse order along with their prior word and contextual accent rule.
	These include all enclitic links plus all adjacent pairs with unenclitics as second member,
	but does not indicate the 16 enclitic rules/types
	SELECT caraptyp7,enclinktyp,iacctypduo,COUNT(*) FROM carap WHERE right(iacctypduo,1)$''EeI'' GROUP BY enclinktyp,caraptyp7,iacctypduo

	
SELECT a.bkchapvers,a.ntword,b.ntword,b.gntnum,a.iacctyp,ia.descr,b.iacctyp,ib.descr,r.accsect,s.descr as section,l.accrul2, r.descr as contextualrule ;
	FROM gnt a,gnt b,iacctyp ia,iacctyp ib,carap l,accrul2 r,accsect s ;
	WHERE r.accrul2=l.accrul2 AND b.gntnum=l.gntnum AND a.iacctyp=ia.iacctyp AND b.iacctyp=ib.iacctyp AND b.iacctyp$''IEe'' AND a.gntnum2+1=b.gntnum2 AND r.accsect=s.accsect ;
	INTO CURSOR NT_metaclitics_and_contextual_accent_rule_and_previous_word', 5, 116, N'v', 5, 4156, N'D', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'NT_proclitics_and_contextual_accent_rule_and_following_word                     ', N'GNT                 ', N'ACCRUL2   ', N'SELECT a.bkchapvers,a.ntword,b.ntword,b.gntnum,a.iacctyp,ia.descr,b.iacctyp,ib.descr,l.accrul2, r.descr FROM gnt a,gnt b,iacctyp ia,iacctyp ib,carap l,accrul2 r WHERE r.accrul2=l.accrul2 AND a.gntnum=l.gntnum AND a.iacctyp=ia.iacctyp AND b.iacctyp=ib.iacctyp AND a.iacctyp$''Pp'' AND a.gntnum2+1=b.gntnum2 INTO CURSOR NT_proclitics_and_contextual_accent_rule_and_following_word                     ', N'This lists all the proclitic links in verse order.', 6, 116, N'v', 5, 13244, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'OP_reports_and_order                                                            ', N'                    ', N'REPORT    ', N'SELECT ''OP after'' as ord,b.hclass,b.caseder,b.grel,b.report,r.descr,COUNT(*) FROM gnt a,gnt b,report r WHERE b.report=r.report AND a.gntnum=b.hdptr AND b.acfpair=''OP'' AND a.gntnum2<b.gntnum2 GROUP BY b.hclass,b.caseder,r.roword3,b.grel,b.report,r.descr UNION SELECT ''OP before'' as ord,b.hclass,b.caseder,b.grel,b.report,r.descr,COUNT(*) FROM gnt a,gnt b,report r WHERE b.report=r.report AND a.gntnum=b.hdptr AND b.acfpair=''OP'' AND a.gntnum2>b.gntnum2 GROUP BY b.hclass,b.caseder,r.roword3,b.grel,b.report,r.descr into cursor OP_reports_and_order', N'SELECT ''OP after'' as ord,b.hclass,b.caseder,b.grel,b.report,r.descr,COUNT(*) FROM gnt a,gnt b,report r ;
	WHERE b.report=r.report AND a.gntnum=b.hdptr AND b.acfpair=''OP'' AND a.gntnum2<b.gntnum2 GROUP BY b.hclass,b.caseder,r.roword3,b.grel,b.report,r.descr;
	UNION SELECT ''OP before'' as ord,b.hclass,b.caseder,b.grel,b.report,r.descr,COUNT(*) FROM gnt a,gnt b,report r ;
	WHERE b.report=r.report AND a.gntnum=b.hdptr AND b.acfpair=''OP'' AND a.gntnum2>b.gntnum2 GROUP BY b.hclass,b.caseder,r.roword3,b.grel,b.report,r.descr
', 7, 42, N'u', 5, 23, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'VP_functional_component_order                                                   ', N'                    ', N'VPFCS     ', N'SELECT a.vpfcs,a.descr,b.vpfcord,b.descr,b.cnt from vpfcs a,vpfcord b where a.vpfcs=b.vpfcs order by a.roword3,b.roword3 INTO CURSOR VP_functional_component_order', N'Note that these 853 verb-type functional component orders only record the first occurrence of each functional componant.
There would be several times more if all the later components were included.

SELECT SUM(cnt) FROM vpfcord
            8936
            
            
For example 8% of VP start with an object and 11% start with the subject and 17% of VP start with an adverbial and 35% start with a conjunctive and 19% start with the verb
SELECT SUM(cnt) FROM vpfcord WHERE LEFT(vpfcord,1)=''B''
*1485

SELECT * FROM vpfcord WHERE SUBSTR(vpfcord,2)=''B''
*126
SELECT * FROM vpfcord WHERE SUBSTR(vpfcord,2)=''C''
*166
SELECT SUM(cnt) FROM vpfcord WHERE LEFT(vpfcord,1)$''npiqsmr''
WAIT WINDOW             1687/89.36
', 8, 59, N'd', 5, 862, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'VP_functional_component_order_detail                                            ', N'GNT                 ', N'VPFCORD   ', N'SELECT a.vpfcord as vpfcord1,b.descr,v.gntnum as gntnumv,v.vpfcompon,c.descr100 as vpfcompont,a.* from gnt a left outer join vpfcord b on a.vpfcord=b.vpfcord LEFT OUTER JOIN vpfcompon_xref v ON a.gntnum=v.dc1gntnum LEFT OUTER JOIN codes c ON c.code=v.vpfcompon AND c.colnam=''VPFCOMPON'' INTO CURSOR VP_functional_component_order', NULL, 9, 59, N'v', 5, 159885, N'A', N'gntnum,gntnumv', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'VP_the_eleven_verb_phrase_types_plus_VP_fragments                               ', N'GNT                 ', N'          ', N'SELECT a.claustyp,ccc.descr,c.vptyp,cc.descr100,a.mclauftyp,ct.descr100 as declar_interrog,f.descr100 as fragment,COUNT(*), ROUND(COUNT(*)/89.46,0) as pct,MIN(a.gntnum),MAX(a.gntnum) FROM gnt a INNER JOIN vpfcord b ON a.vpfcord=b.vpfcord INNER JOIN vpfcs c ON b.vpfcs=c.vpfcs INNER JOIN codes cc ON c.vptyp=cc.code AND cc.colnam=''VPTYP'' LEFT OUTER JOIN claustyp ccc ON a.claustyp=ccc.claustyp LEFT OUTER JOIN codes ct ON a.mclauftyp=ct.code AND ct.colnam=''MCLAUFTYP'' LEFT OUTER JOIN codes f ON a.fragment=f.code and f.code$''DI'' AND f.colnam=''FRAGMENT'' GROUP BY cc.valord,c.vptyp,cc.descr100,a.claustyp,ccc.descr,a.mclauftyp,ct.descr100,f.descr100 INTO CURSOR VP_the_eleven_verb_phrase_types_plus_VP_fragments', N'SELECT a.claustyp,ccc.descr,c.vptyp,cc.descr100,a.mclauftyp,ct.descr100 as declar_interrog,f.descr100 as fragment,COUNT(*),;
	ROUND(COUNT(*)/89.46,0) as pct,MIN(a.gntnum),MAX(a.gntnum) FROM gnt a ;
	INNER JOIN vpfcord b ON a.vpfcord=b.vpfcord;
	INNER JOIN vpfcs c ON b.vpfcs=c.vpfcs;
	INNER JOIN codes cc ON c.vptyp=cc.code AND cc.colnam=''VPTYP'' ;
	LEFT OUTER JOIN claustyp ccc ON a.claustyp=ccc.claustyp;
	LEFT OUTER JOIN codes ct ON a.mclauftyp=ct.code AND ct.colnam=''MCLAUFTYP'';
	LEFT OUTER JOIN codes f ON a.fragment=f.code and f.code$''DI'' AND f.colnam=''FRAGMENT'';
	GROUP BY cc.valord,c.vptyp,cc.descr100,a.claustyp,ccc.descr,a.mclauftyp,ct.descr100,f.descr100 INTO CURSOR VP_the_eleven_verb_phrase_types_plus_VP_fragments', 10, 49, N'd', 5, 16, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ablaut_ppart_456                                                                ', N'                    ', N'ABLAUT    ', N'SELECT mslemma,secaor6,count(*),MIN(ppart),MAX(ppart),MIN(ppmslemma),MAX(ppmslemma) FROM parsedinfl WHERE ablaut>'' '' GROUP BY mslemma,secaor6 INTO CURSOR ablaut_ppart_456', NULL, 11, 10, N'd', 5, 14, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'absolut_accent_rules_acc_type_order                                             ', N'ACCRUL              ', N'          ', N'SELECT ad.descr as dd_non_ultima_rule_1,a.accruld,a.descr as acc_typ_ord_subrul,a.accrul0,ae.isosyl,ad.ddcacctyp3,d.accsylshft,s.descr as acc_syl_shift,a.inflcnt FROM accrul a INNER JOIN accrule ae ON a.accrule=ae.accrule INNER JOIN accruled ad ON a.accruled=ad.accruled LEFT OUTER JOIN ddattrib d ON a.accrul=d.accrul LEFT OUTER JOIN accsylshft s ON d.accsylshft=s.accsylshft order BY a.accruld,a.descr,ae.isosyl,ad.ddcacctyp3,s.roword,d.accsylshft,s.descr INTO CURSOR absolut_accent_rules_acc_type_order', N'SELECT ad.accrul0d,a0.descr as rule_type,ar.accruled,ad.descr as abs_acc_rul_typ_ord,ar.accruld,ar.descr as detail,i.cacctyp,c.descr100,COUNT(*) FROM accrul ar,parsedinfl p,infl i,accruled ad,accrul0d a0,codes c WHERE c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND a0.accrul0d=ad.accrul0d AND ar.accruled=ad.accruled AND p.accrul=ar.accrul AND i.mword=p.mword GROUP BY ad.accrul0d,a0.descr,ar.accruled,ad.descr,ar.accruld,ar.descr,c.descr100,i.cacctyp INTO CURSOR absolute_accent_rules_45_in_rule_type_order
*134
Normally there are 100 subrules (accrul) in either accent type order or quantitative order.
But when accent types (cacctyp) are added, the number of rows expands to 134.
These resolutions of CACCTYP from accrul.CACCTYPS list are explained in cacctyps.prg.

SELECT ad.descr as dd_non_ultima_rule_1,a.accruld,a.descr as acc_typ_ord_subrul,a.accrul0,ae.isosyl,;
	ad.ddcacctyp3,d.accsylshft,s.descr as acc_syl_shift,a.inflcnt,c.descr100,count(*) FROM accrul a;
	INNER JOIN accrule ae ON a.accrule=ae.accrule;
	INNER JOIN accruled ad ON a.accruled=ad.accruled;
	INNER JOIN parsedinfl p ON p.accrul=a.accrul;
	INNER JOIN infl i ON i.mword=p.mword;
	INNER JOIN codes c on c.code=i.cacctyp AND c.colnam=''CACCTYP '';
	LEFT OUTER JOIN ddattrib d ON a.accrul=d.accrul LEFT OUTER JOIN accsylshft s ON d.accsylshft=s.accsylshft ;
	GROUP BY ad.descr,a.accruld,a.descr,a.accrul0,ae.isosyl,ad.ddcacctyp3,d.accsylshft,s.descr,a.inflcnt,
		
	a.accruld,a.descr,ae.isosyl,ad.ddcacctyp3,s.roword,d.accsylshft,s.descr INTO CURSOR absolut_accent_rules_acc_type_order

The absolute accent rules (99 subrules) have 2 orders: quantitative (accrul) and accent-type (accruld).
They each have 10 sections (accrul0,accrul0d) broken into rules and and subrules. 
Sections 1,2,3,4,8,9,10 have the same rules and subrules in both orders.

In accent type order, the three sections of derived declensionals are section 5=oxytone, 
	section 6=perispomenon and section 7=ultima (the other 3 accent types).
There are 13 rules in sections 5,6,7 depending on the accent type 3, quantitative status, primitive status and isosyllabic status
Within these the subrules are ordered by inflection frequency, most frequent first.

In quantitative order, there are also 3 sections of derived declensionals: gen-dat non-quantitative,
	nom-acc-voc non-quantiative and quantitative.

31Dec21
There are 100 accent subrules in accrul.dbf with two orders 1.) quantitative (UK=accrul) and accent type (UK accruld)
The 100 subrules are grouped into 51 accent rules in quantitative order (accrule.dbf) in 13 sections (accrul0.dbf).
The 100 subrules are grouped into 45 accent rules in quantitative order (accruled.dbf) in 10 sections (accrul0d.dbf)

SELECT p.accrul,i.cacctyp FROM parsedinfl p,infl i WHERE i.mword=p.mword GROUP BY p.accrul,i.cacctyp
SELECT a.accruld,i.cacctyp FROM parsedinfl p,infl i,accrul a WHERE a.accrul=p.accrul AND i.mword=p.mword GROUP BY a.accruld,i.cacctyp
*134
So why do we have 258 rows in not just 134?
My conclusion is that this sql is crapped up. It meshes the two orders and comes out with a mish mash.
SELECT e.accrul0,a.accrule,d.accrul0d,a.accruled,a.accruld,a.accrul,i.cacctyp FROM parsedinfl p,infl i,accrul a,accruled d,accrule e WHERE e.accrule=a.accrule AND d.accruled=a.accruled AND a.accrul=p.accrul AND i.mword=p.mword GROUP BY e.accrul0,a.accrule,d.accrul0d,a.accruled,a.accruld,a.accrul,i.cacctyp
*So even adding all 6 accrul does not expand the count beyond the basic 134 subrul-cacctyp combos.

SELECT e.accrul0,a.accrule,e.descr,d.accrul0d,a.accruled,d.descr,a.accruld,a.accrul,a.descr,i.cacctyp,c.descr100 FROM parsedinfl p,infl i,accrul a,accruled d,accrule e,codes c WHERE c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND e.accrule=a.accrule AND d.accruled=a.accruled AND a.accrul=p.accrul AND i.mword=p.mword GROUP BY e.accrul0,a.accrule,e.descr,d.accrul0d,d.descr,a.accruled,a.accruld,a.accrul,a.descr,i.cacctyp,c.descr100
*so I finally discovered the error: a missing space after CACCTYP, picking up extra wrong codes.', 12, 115, N'v', 5, 100, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'accent_corrections_by_GC_to_NU                                                  ', N'                    ', N'ERRORORIG ', N'SELECT a.bkchapvers,a.gntnum,h.gcacc,c.descr100,i.accent,a.ntword,h.gcaccpos2,i.acc2pos FROM infl i,gnt a,gramcord_chang g,gc2 h,codes c WHERE h.gcacc=c.code AND c.colnam=''GCACC'' AND  a.seq=h.seq AND a.ntword=i.mword AND a.gntnum=g.gntnum AND g.errororig=''N'' into cursor accent_corrections_by_GC_to_NU', N'Here is a better SQL of the  7 NU accent errors
SELECT ntword,i.cacctyp,g.*,b.iacctyp,a.* FROM gramcord_chang g,gnt b,gc2 a,infl i WHERE b.gntnum=g.gntnum AND g.gcchang=''D'' AND g.errororig=''N'' AND b.seq=a.seq AND i.mword=b.ntword
The paradigm error on EUQEIAN             3E    .
The wrong TI (ll the translators get it right)
and 5 contextual errors.', 13, 30, N'v', 5, 8, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'absolute_accent_rules_45_in_rule_type_order                                     ', N'ACCRUL              ', N'          ', N'SELECT ad.accrul0d,a0.descr as rule_type,ar.accruled,ad.descr as abs_acc_rul_typ_ord,ar.accruld,ar.descr as detail,i.cacctyp,c.descr100,COUNT(*) FROM accrul ar,parsedinfl p,infl i,accruled ad,accrul0d a0,codes c WHERE c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND a0.accrul0d=ad.accrul0d AND ar.accruled=ad.accruled AND p.accrul=ar.accrul AND i.mword=p.mword GROUP BY ad.accrul0d,a0.descr,ar.accruled,ad.descr,ar.accruld,ar.descr,c.descr100,i.cacctyp INTO CURSOR absolute_accent_rules_45_in_rule_type_order', N'SELECT ad.accrul0d,a0.descr as rule_type,ar.accruled,ad.descr as abs_acc_rul_typ_ord,ar.accruld,ar.descr as detail,i.cacctyp,c.descr100,COUNT(*) ;
	FROM accrul ar,parsedinfl p,infl i,accruled ad,accrul0d a0,codes c ;
	WHERE c.code=i.cacctyp AND c.colnam=''CACCTYP'' AND a0.accrul0d=ad.accrul0d AND ar.accruled=ad.accruled AND p.accrul=ar.accrul AND i.mword=p.mword ;
	GROUP BY ad.accrul0d,a0.descr,ar.accruled,ad.descr,ar.accruld,ar.descr,c.descr100,i.cacctyp ;
	INTO CURSOR absolute_accent_rules_45_in_rule_type_order

*out of date below
*SELECT a.accrul,r.descr as accent_rule,r.acctyps,a2.descr as accent_type,i.cacctyp,c.descr100 as accent_type2,a.clitic,c2.descr100 as clitic_type,a.accrul2,c3.descr100 as accent_rule_2,count(*),MIN(ntword),MAX(ntword) ;
	FROM gnt a INNER JOIN infl i ON a.ntword=i.mword INNER JOIN accrul r ON r.accrul=a.accrul INNER JOIN acctyps a2 ON a2.acctyps=r.acctyps INNER JOIN codes c2 ON c2.colnam=''CLITIC '' AND c2.code=a.clitic LEFT OUTER JOIN CODES c ON c.colnam=''CACCTYP'' AND c.code=i.cacctyp LEFT OUTER JOIN codes c3 ON c3.colnam=''ACCRUL2 '' AND c3.code=a.accrul2 WHERE a.ellips='' '' AND a.tgntnum=0 ;
	GROUP BY a.accrul,r.descr,r.acctyps,a2.descr,i.cacctyp,c.descr100,a.clitic,c2.descr100,a.accrul2,c3.descr100 INTO CURSOR accent_rule_distrib

*Here is the skeleton code form
SELECT a.accrul,r.descr as accent_rule,r.acctyps,a2.descr as accent_type,i.cacctyp,c.descr100 as accent_type2,a.clitic,c2.descr100 as clitic_type,a.accrul2,count(*),MIN(ntword),MAX(ntword) ;
	FROM gnt a INNER JOIN infl i ON a.ntword=i.mword INNER JOIN accrul r ON r.accrul=a.accrul INNER JOIN acctyps a2 ON a2.acctyps=r.acctyps INNER JOIN codes c2 ON c2.colnam=''CLITIC '' AND c2.code=a.clitic LEFT OUTER JOIN CODES c ON c.colnam=''CACCTYP'' AND c.code=i.cacctyp LEFT OUTER JOIN codes c3 ON c3.colnam=''ACCRUL2 '' AND c3.code=a.accrul2 WHERE a.ellips='' '' AND a.tgntnum=0 ;
	GROUP BY a.accrul,r.descr,r.acctyps,a2.descr,i.cacctyp,c.descr100,a.clitic,c2.descr100,accrul2 INTO CURSOR temp2

*How many accent rules are there? (109 accrul (57)-accrul2 (9) and 112 if expanded to clitic, but the distribution expands it to 144)
SELECT a.accrul,a.accrul2,count(*),MIN(ntword),MAX(ntword) ;
	FROM gnt a WHERE a.ellips='' '' AND a.accrul>0 AND a.tgntnum=0 ;
	GROUP BY a.accrul,accrul2 INTO CURSOR temp3
SELECT a.accrul,a.clitic,a.accrul2,count(*),MIN(ntword),MAX(ntword) ;
	FROM gnt a WHERE a.ellips='' '' AND a.accrul>0 AND a.tgntnum=0 ;
	GROUP BY a.accrul,a.clitic,accrul2 INTO CURSOR temp4
', 14, 115, N'd', 5, 134, N'A', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'accent_types_per_absolute_accent_rules                                          ', N'ACCRUL              ', N'          ', N'SELECT a1.accrul0,ai.descr as accent_inflection_type,a.accrule,a1.descr as accent_rule,p.accrul,a.descr as accent_rule_detail,i.cacctyp,COUNT(*),c.descr100 as accent_type FROM parsedinfl p,accrul a,infl i,codes c,accrule a1,accrul0 ai WHERE ai.accrul0=a1.accrul0 AND a1.accrule=a.accrule AND c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND a.accrul=p.accrul AND i.mword=p.mword GROUP BY a.accrule,a1.descr,p.accrul,a.descr,i.cacctyp,c.descr100,a1.accrul0,ai.descr INTO CURSOR accent_types_per_absolute_accent_rules', N'SELECT a1.accrul0,ai.descr as accent_inflection_type,a.accrule,a1.descr as accent_rule,p.accrul,a.descr as accent_rule_detail,i.cacctyp,COUNT(*),c.descr100 as accent_type ;
	FROM parsedinfl p,accrul a,infl i,codes c,accrule a1,accrul0 ai ;
	WHERE ai.accrul0=a1.accrul0 AND a1.accrule=a.accrule AND c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND a.accrul=p.accrul AND i.mword=p.mword ;
	GROUP BY a.accrule,a1.descr,p.accrul,a.descr,i.cacctyp,c.descr100,a1.accrul0,ai.descr INTO CURSOR accent_types_per_absolute_accent_rules
*Normally there are 100 basic subrules in either order, but adding accent types expands the number of combos to 134


Dec2020 current system
SELECT a1.accinfltyp,ai.descr as accent_inflection_type,a.accrul1,a1.descr as accent_rule,p.accrul,;
	a.descr as accent_rule_detail,i.cacctyp,COUNT(*),c.descr100 as accent_type ;
	FROM parsedinfl p,accrul a,infl i,codes c,accrul1 a1,accinfltyp ai;
	WHERE ai.accinfltyp=a1.accinfltyp AND a1.accrul1=a.accrul1 AND c.code=i.cacctyp AND c.colnam=''CACCTYP '' AND a.accrul=p.accrul AND i.mword=p.mword ;
	GROUP BY a.accrul1,a1.descr,p.accrul,a.descr,i.cacctyp,c.descr100,a1.accinfltyp,ai.descr INTO CURSOR accent_types_per_absolute_accent_rules

*obsolete SQL prior to 2020 when the absolute accent rule system was redone
*nonclitic_accent_rules_details   *fix    
SELECT a.plinfltyp,a.rulinplinf,a.descr as accent_rule,b.descr as detail_rule,b.cnt,b.cacctyps,b.addsyl,b.progreg,b.isomorphic,b.isotonic,b.reces,b.classes,b.cases,pl.descr as plinfltyp_label,b.accruln,b.comment FROM accrul1 a,accrul b,plinfltyp pl WHERE a.accrul1=b.accrul1 AND a.plinfltyp=pl.plinfltyp INTO CURSOR nonclitic_accent_rules_details', 15, 115, N'd', 5, 134, N'A', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'accrul_distrib                                                                  ', N'ACCRUL              ', N'          ', N'SELECT a1.accrul0,a0.descr,a1.descr,d.accsylshft,a.* FROM accrul a inner join accrule a1 on a1.accrule=a.accrule inner join accrul0 a0 ON a0.accrul0=a1.accrul0 LEFT OUTER JOIN ddattrib d ON a.accrul=d.accrul ORDER BY a.accrul INTO CURSOR accrul_distrib', NULL, 16, 115, N'd', 5, 100, N'A', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'acdfunc_fpair                                                                   ', N'                    ', N'FPAIR     ', N'SELECT r.acdfunc,s.descr,a.fpair,f.rdescr,count(*),ROUND(count(*)/406.8,1) as pct,count(distinct r.report),MIN(r.report),MAX(r.report)  FROM gnt a INNER JOIN report r ON a.report=r.report LEFT OUTER JOIN acdfunc s ON r.acdfunc=s.acdfunc LEFT OUTER JOIN fpair f ON a.fpair=f.fpair WHERE a.periodcmpl=''P'' AND a.class>'' '' GROUP BY s.roword,f.roword,f.roword,r.acdfunc,s.descr,a.fpair,f.rdescr INTO CURSOR acdfunc_fpair', N'Here is a variant of the 22 frel-spart
SELECT a.frel,r.spart,f.rdescr,s.mdescr,count(*),ROUND(count(*)/406.8,1) as pct,count(distinct r.report),MIN(r.report),MAX(r.report) FROM gnt a,report r,frel f,spart s WHERE a.report=r.report AND a.periodcmpl=1 AND a.tgntnum=0 AND a.ellips='' '' AND r.frel=f.frel AND r.spart=s.spart GROUP BY f.roword,a.frel,s.roword,r.spart,f.rdescr,s.mdescr
', 17, 69, N'd', 5, 23, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'acdfunc_view                                                                    ', N'ACDFUNC             ', N'ACDFUNC   ', N'SELECT a.acdfunc,a.descr,a.ac,b.descr100 as acname,a.dfunc,a.cnt,a.pct FROM acdfunc a,codes b WHERE a.ac=b.code AND b.colnam=''AC '' ORDER BY a.roword INTO CURSOR acdfunc_view', NULL, 18, 71, N'v', 5, 11, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'acfpair_Bs_modifier_lexical_distribution                                        ', N'GNT                 ', N'ACFPAIR   ', N'SELECT a.class,COUNT(*),MIN(a.lemma),MAX(a.lemma),COUNT(distinct a.lemma),a.claustyp,l.strongadv FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.acfpair=''Bs'' GROUP BY a.class,a.claustyp,l.strongadv  into cursor acfpair_Bs_modifier_lexical_distribution', NULL, 19, 69, N'd', 5, 9, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'active_or_passive_verbs_that_use_middle_for_future_only                         ', N'GNT                 ', N'LEMVOIC   ', N'SELECT l.lemvoic,l.lemvoic2,s.MSCJUGA,s.MSCJUGB,l.sslemma,l.lemma,l.verbtype,l.cnt,l.voica,l.voicm,voicmwo2,l.voicp FROM lexemev l,ssmpl s WHERE s.sslemma=l.sslemma AND l.lemma in (SELECT lemma FROM gnt WHERE voic+tens=''MF'') AND NOT l.lemma in (SELECT lemma FROM gnt WHERE voic=''M'' AND tens<>''F'') AND not l.lemvoic$''MS'' ORDER BY l.sslemma,l.lemma INTO CURSOR active_or_passive_verbs_that_use_middle_for_future_only', NULL, 20, 17, N'd', 5, 34, N'A', N'SELECT lemma,COUNT(*) FROM active_or_passive_verbs_that_use_middle_for_future_only GROUP BY lemma HAVING COUNT(*)>1', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'adjectival_type                                                                 ', N'ADJTYP              ', N'ADJTYP    ', N'SELECT r.acdfunc,f.descr as adj_compl,a.adjtyp,a.descr,r.report,r.descr as rdescr,r.cnt FROM adjtyp a,report r,acdfunc f WHERE r.acdfunc=f.acdfunc AND r.adjtyp=a.adjtyp ORDER BY a.roword,r.roword3 INTO CURSOR adjectival_type', N'SELECT r.adjtyp,a.descr,r.grel,g.descr as gdescr,COUNT(*) FROM grel g,report r,adjtyp a WHERE r.grel=g.grel AND a.adjtyp=r.adjtyp AND r.acfpair$''Js,RV'' GROUP BY a.roword,r.adjtyp,r.grel,a.descr,g.descr INTO CURSOR adjectival_type
', 21, 79, N'v', 5, 74, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'adjtyp_by_aphmtyppos                                                            ', N'                    ', N'ADJTYP    ', N'SELECT r.adjtyp,j.descr,a.acfpair,r.aphmtyppos,p.descr,MIN(a.gntnum),count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt h INNER JOIN gnt a ON h.gntnum=a.hdptr AND a.periodcmpl=''P''INNER JOIN report r ON a.report=r.report INNER JOIN adjtyp j ON  r.adjtyp=j.adjtyp LEFT OUTER JOIN aphmtyppos p ON a.aphmtyppos=p.aphmtyppos GROUP BY j.roword,r.adjtyp,j.descr,a.acfpair,r.aphmtyppos,p.descr into cursor adjtyp_by_predpos', N'This is a variant with grel

SELECT r.adjtyp,j.descr,a.acfpair,a.grel,a.aphmtyppos,p.descr,MIN(a.gntnum),count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt h INNER JOIN gnt a ON h.gntnum=a.hdptr AND a.periodcmpl=1INNER JOIN report r ON a.report=r.report INNER JOIN adjtyp j ON  r.adjtyp=j.adjtyp LEFT OUTER JOIN aphmtyppos p ON a.aphmtyppos=p.aphmtyppos GROUP BY j.roword,r.adjtyp,j.descr,a.acfpair,a.grel,a.aphmtyppos,p.descr into cursor adjtyp_by_predpos
', 22, 79, N'd', 5, 13, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'adjunct_complement_distrib                                                      ', N'                    ', N'AC        ', N'SELECT a.ac,count(*),ROUND(count(*)/433.94,0) as pct,LEFT(c.descr100,20) as adjunct_complement FROM acdfunc a, report r, gnt g,codes c WHERE a.ac=c.code AND c.colnam=''AC '' AND g.periodcmpl=''P'' AND g.report=r.report AND a.acdfunc=r.acdfunc GROUP BY c.valord,a.ac,c.descr100 INTO CURSOR adjunct_complement_distrib', NULL, 23, 71, N'd', 5, 6, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'adverb_report_distrib                                                           ', N'                    ', N'REPORT    ', N'SELECT a.rephfunc,a.acfpair,a.grel,a.report,count(*),class FROM gnt a,report r WHERE a.report=r.report AND a.class$''BIT''  AND a.periodcmpl=''P'' GROUP BY a.rephfunc,a.acfpair,a.grel,a.report,class INTO CURSOR adverb_report_distrib', N'
', 24, 42, N'd', 5, 80, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'adverbial_conjunctions                                                          ', N'GNT                 ', N'CONJTYP   ', N'SELECT l.lemma,a.dfunc,c.conjtyp1,d.descr100,c.conjtyp,count(*) FROM gnt a,lexeme l,conjtyp c,codes d WHERE d.colnam=''CONJTYP1'' AND c.conjtyp1=d.code AND l.conjtyp=c.conjtyp AND a.class=''C'' AND a.lemma=l.lemma AND a.dfunc$''SJB'' GROUP BY l.lemma,a.dfunc,c.conjtyp1,d.descr100,c.conjtyp INTO CURSOR adverbial_conjunctions', N'For an overview of fcnum=73, colnam=gnt.CONJFUNC (codes), conjtyp.CONJFUNCS, lexeme.CONJTYP, conjtyp.CONJTYP1 (codes)
	the conjunctive functional subsystem of GC, see syntxovervw.comment under "conjunctive system".

Of the 54 conjunctions, 21 are used adverbially. This is the lists. The 3 with conjtyp=B are always used adverbially. Conjunctions are never used substantivally or adjectivally.
Correction, this list includes the few substantival an adjectival uses of conjunctions but excludes the conjunctive ones.

Conjunctions (lexemes with lexeme.lxclass=C) all serve as conjunctive functions except KAQOSPER and OUKOUN with conjtyp=B that have conjunction forms but no conjunctive function in the NT.
All conjunctions have lexeme.conjtyp>'' '' and some adverbs, improper prepositions and particles are also conjunctive types. All conjunctive functions have conjunctive types.
Therefore conjtyp is for all conjunctions and all conjunctives and only such lexemes.
Conjunctions never serve substantival or adjectival functions (nondefault), but conjunctions with conjtyp that have conjtyp.bconj may serve as adverbials (dusc=CB, usctyp=N).
The non_conjunctive_conjunction distribution shows all the conjtyp for conjunctions with dfunc=B (conjtyp.bconj=B) [conjtyp for class=BMT may have any dfunc]', 25, 73, N'd', 15, 23, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'adverbial_reports_taking_reference_sources                                      ', N'REPORT              ', N'REFADVSW  ', N'SELECT IIF(refadvsw=''1'',''req  '',''allow'') as refadv,grel,report,descr,acfpair,cnt FROM report WHERE refadvsw>''0'' ORDER BY refadvsw,roword3 INTO CURSOR adverbial_reports_taking_reference_sources', NULL, 26, 70, N'v', 5, 32, N'R', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'advtype_grel_distrib                                                            ', N'                    ', N'ADVTYPE   ', N'SELECT a.advtype1,c.descr100 as gen_advtype1,a.advtype,a.descr as advtype_descr,g.grel,count(*),MIN(g.semfunc),MAX(g.semfunc),count(distinct g.semfunc) FROM advtype a,codes c,gnt g,repsemfunc r,report s WHERE g.report=r.report AND g.report=s.report AND g.semfunc=r.semfunc AND a.advtype=r.advtype AND a.advtype1=c.code AND c.colnam=''ADVTYPE1'' GROUP BY a.roword,a.advtype1,c.descr100,a.advtype,a.descr,g.grel INTO CURSOR advtype_grel_distrib', N'This distribution gives a much better overview than advtyp_report_distrib
', 27, 70, N'd', 5, 106, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'advtype_report_distrib                                                          ', N'                    ', N'ADVTYPE   ', N'SELECT a.advtype1,c.descr100 as gen_advtype1,a.advtype,a.descr as advtype_descr,g.acfpair,g.grel,g.report,count(*),MIN(g.semfunc),MAX(g.semfunc),count(distinct g.semfunc) FROM advtype a,codes c,gnt g,repsemfunc r,report s WHERE g.report=r.report AND g.report=s.report AND g.semfunc=r.semfunc AND a.advtype=r.advtype AND a.advtype1=c.code AND c.colnam=''ADVTYPE1'' GROUP BY a.roword,s.roword3,a.advtype1,c.descr100,a.advtype,a.descr,g.acfpair,g.grel,g.report INTO CURSOR advtype_report_distrib', N'At this time 23Oct15, this distribution is defective because advtype=1/2 are not normalized.
The recent advtyp (based on report-semfunc) is a big advancement over mere acdfunc in bringing order to the sprawling set of 182 adverbial (dfunc=B) reports.
', 28, 70, N'd', 5, 331, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'advtype_view                                                                    ', N'ADVTYPE             ', N'ADVTYPE   ', N'SELECT a.advtype1,c.descr100 as gen_advtype1,a.advtype,a.descr as advtype_descr,a.cnt,a.pct FROM advtype a,codes c WHERE a.advtype1=c.code AND c.colnam=''ADVTYPE1'' ORDER BY a.roword INTO CURSOR advtype_view', N'SELECT a.advtype1,c.descr100 as gen_advtype1,a.advtype,a.descr as advtype_descr,s.acfpair,r.report,r.semfunc,r.cnt,s.descr as rdescr,t.semdescr FROM advtype a,codes c,repsemfunc r,report s,semfunc t WHERE r.semfunc=t.semfunc AND r.report=s.report AND a.advtype=r.advtype AND a.advtype1=c.code AND c.colnam=''ADVTYPE1'' ORDER BY a.roword,s.roword3 INTO CURSOR advtype_report_semfunc_distrib', 29, 70, N'v', 5, 23, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ambiguous_and_unambiguous_gender_inflections                                    ', N'                    ', N'GEND      ', N'SELECT p.gend,mgend,IIF(ISNULL(c.descr100),PADR(''personal pronoun'',100),descr100) as mixed_gender,sum(p.cnt) as cnt,ROUND(sum(p.cnt)/747.27,1) as pct,MIN(mword),MAX(mword),MIN(decl),MAX(decl),MIN(class),MAX(class),MIN(case),MAX(case),MIN(numb),MAX(numb) FROM parsedinfl p LEFT OUTER JOIN codes c ON c.code=p.mgend AND c.colnam=''MGEND'' LEFT OUTER JOIN gend g on p.gend=g.gend  WHERE class$''NOoAJp'' GROUP BY c.valord,p.gend,mgend,c.descr100 INTO CURSOR ambiguous_and_unambiguous_gender_inflections', NULL, 30, 20, N'd', 5, 17, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'anacoluthon_and_independent_fragments                                           ', N'GNT                 ', N'SEMFUNC   ', N'SELECT a.semfunc,a.semdescr,b.bkchapvers,b.gntnum FROM semfunc a,gnt b WHERE a.semfunc=b.semfunc AND b.report=''IFRAG'' ORDER BY b.semfunc,b.gntnum2 INTO CURSOR anacoluthon_and_independent_fragments', NULL, 31, 55, N'd', 5, 31, N'P', N'UK=gntnum
order=semfunc,gntnum2', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'anclin_seg_types_by_termini_reasons                                             ', N'                    ', N'ANCLIN    ', N'SELECT a.dscntminus,d.descr100,a.anctminus,c.descr100,count(*) from anclin a,codes d,codes c WHERE a.dscntminus=d.code AND d.colnam=''DSCNTMINUS'' AND a.anctminus=c.code AND c.colnam=''ANCTMINUS'' GROUP BY a.dscntminus,a.anctminus,d.descr100,c.descr100 INTO CURSOR anclin_seg_types_by_termini_reasons', NULL, 32, 90, N'd', 5, 16, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'anclins_view                                                                    ', N'ANCLINS             ', N'ANCLIN    ', N'SELECT a.*,b.ancpair,b.prk1anclin,c.*  from anclin a,anclins b,fkey1col c WHERE a.anclin=b.anclin AND b.fkey1col=c.fkey1col ORDER BY b.prk1anclin INTO CURSOR anclins_view', N'This is too slow to run', 33, 90, N'v', 5, 15525, N'S', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'aoristtyp_sigmatic_thematic_distrib_per_principal_part                          ', N'                    ', N'SIGMATIC3 ', N'SELECT m.aoristtyp,c.descr100 as aoristtyps,b.ppart,sigmatic3,e.descr100 as sigmatic3s,k.thematic,d.descr100 as thematics,b.cjug,j.cjugdescr,count(*),MIN(a.msvstemiw),MAX(a.msvstemiw),count(distinct a.msvstemiw),MIN(b.mslemma),MAX(b.mslemma) FROM msvstemiw a INNER join parsedinfl b on a.msvstemiw=b.msvstemiw AND b.mslemml=''L'' INNER JOIN msvtyp m ON a.msvtyp=m.msvtyp INNER JOIN cjug k ON b.cjug=k.cjug INNER JOIN codes d ON d.code=k.thematic AND d.colnam=''THEMATIC'' LEFT OUTER JOIN codes c ON m.aoristtyp=c.code AND c.colnam=''AORISTTYP'' INNER JOIN codes e ON m.sigmatic3=e.code and e.colnam=''SIGMATIC3'' INNER JOIN cjug j on b.cjug=j.cjug GROUP BY c.valord,m.aoristtyp,b.ppart,k.roword,k.thematic,sigmatic3,j.roword,b.cjug,c.descr100,d.descr100,e.descr100,j.cjugdescr INTO CURSOR aoristtyp_sigmatic_thematic_distrib_by_principal_part', N'SELECT a.miw,a.aoristtyp,a.aorist3typ,c.descr100,count(*),MIN(a.msvstemiw),MAX(a.msvstemiw),count(distinct a.msvstemiw),MIN(b.mslemma),MAX(b.mslemma) FROM msvstemiw a INNER join parsedinfl b on a.msvstemiw=b.msvstemiw AND b.mslemml=''L'' LEFT OUTER JOIN codes c ON a.aorist3typ=c.code AND c.colnam=''AORIST3TYP'' GROUP BY a.aoristtyp,c.valord,a.miw,a.aorist3typ,c.descr100 INTO CURSOR aorist3typ_distribFor overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 34, 16, N'd', 10, 39, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'art_dfunc_report_semfunc_distrib_for_eis_pros_adverbial_epi                     ', N'GNT                 ', N'DFUNC     ', N'sele b.art,b.dfunc,b.acfpair,b.grel,b.report,b.semfunc,COUNT(*),MIN(b.lemma),MAX(b.lemma),COUNT(distinct b.lemma) from gnt a,gnt b where a.gntnum=b.hdptr AND LEFT(b.lemma,5)$''EIS  PROS ,EPI  '' AND b.casegov=''A'' group by b.art,b.dfunc,b.acfpair,b.grel,b.report,b.semfunc into cursor art_dfunc_report_semfunc_distrib_for_eis_pros_adverbial_epi', N'sele b.art,b.dfunc,b.acfpair,b.grel,b.report,b.semfunc,COUNT(*),MIN(b.lemma),MAX(b.lemma),COUNT(distinct b.lemma) from gnt a,gnt b ;
	where a.gntnum=b.hdptr AND LEFT(b.lemma,5)$''EIS  PROS ,EPI  '' AND b.casegov=''A'';
	group by b.art,b.dfunc,b.acfpair,b.grel,b.report,b.semfunc into cursor art_dfunc_report_semfunc_distrib_for_eis_pros_adverbial_epi
', 35, 46, N'd', 5, 63, N'A', N'b.art,b.dfunc,b.acfpair,b.grel,b.report,b.semfunc', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'articular_phrase_type_position                                                  ', N'                    ', N'ART       ', N'SELECT a.aphmpos,a.aphmtyp,t.descr,a.aphmtyppos,a.descr,count(*),ROUND(count(*)/91.63,0) as pct FROM aphmtyppos a,gnt b,aphmtyp t WHERE a.aphmtyp=t.aphmtyp AND a.aphmtyppos=b.aphmtyppos AND periodcmpl=''P'' GROUP BY a.aphmpos,a.roword,a.aphmtyp,t.descr,a.aphmtyppos,a.descr into cursor articular_phrase_type_position', NULL, 36, 53, N'd', 5, 14, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'articular_phrase_type_position_by_grel                                          ', N'                    ', N'ART       ', N'SELECT a.aphmpos,a.descr as aphmdescr,a.aphmtyp,b.acfpair,b.grel,COUNT(*),r.descr as greldescr,MIN(b.report),MAX(b.report) FROM aphmtyppos a,gnt b,grel r WHERE a.aphmtyppos=b.aphmtyppos AND b.grel=r.grel GROUP BY a.roword,r.roword,a.aphmpos,a.descr,a.aphmtyp,b.acfpair,b.grel,r.descr into cursor articular_phrase_type_position_by_grel', NULL, 37, 53, N'd', 5, 18, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'attraction                                                                      ', N'                    ', N'CASE      ', N'SELECT * FROM gnt WHERE caseder>'' '' AND lemma=''OS '' AND caseder<>case INTO CURSOR attraction', N'SELECT * from gnt a,exapproved b WHERE a.gntnum=b.gntnum AND INLIST(b.sqlnum,90,435) AND a.phras2=''RP'' INTO CURSOR attraction
*The first sql is a little broader, containing some periodcmpl=0.', 38, 121, N'v', 5, 33, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'attributive_concord_exceptions                                                  ', N'GNT                 ', N'          ', N'SELECT c.descr100 as gendexcep,cc.descr100 as numbexcep,b.gend,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''Js''  AND (a.gend>'' '' AND b.gend>'' '' AND a.numb>'' '' AND b.numb>'' '' AND (a.gend<>b.gend OR a.numb<>b.numb)) LEFT OUTER JOIN codes c ON b.gendexcep=c.code AND c.colnam=''GENDEXCEP'' LEFT OUTER JOIN codes cc ON b.numbexcep=cc.code AND cc.colnam=''NUMBEXCEP'' INTO CURSOR attributive_concord_exceptions', N'SELECT c.descr100 as gendexcep,cc.descr100 as numbexcep,b.gend,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''Js'' ;
	AND (a.gend>'' '' AND b.gend>'' '' AND a.numb>'' '' AND b.numb>'' '' AND (a.gend<>b.gend OR a.numb<>b.numb));
	LEFT OUTER JOIN codes c ON b.gendexcep=c.code AND c.colnam=''GENDEXCEP'';
	LEFT OUTER JOIN codes cc ON b.numbexcep=cc.code AND cc.colnam=''NUMBEXCEP'' INTO CURSOR attributive_concord_exceptions', 39, 49, N'v', 5, 11, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'attributive_scale_justification                                                 ', N'                    ', N'ATTRSCALE ', N'SELECT IIF(a.attrscale<b.attrscale,''<'',IIF(a.attrscale=b.attrscale,''='',''>'')) as attrscale1,b.dfunc=''J'' as attrib,a.senrn<b.senrn as trailing,;
	a.art$''A2a'' as hdartic,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND (b.grel=''APP'' OR b.acfpair=''Js'') INTO CURSOR temp1
SELECT a.attrib,a.attrsjust,a.hdartic,a.attrscale1,a.trailing,COUNT(*),b.descr FROM temp1 a ;
	LEFT OUTER JOIN attrsjust b ON a.attrsjust=b.attrsjust GROUP BY a.attrib,a.attrsjust,a.attrscale1,a.hdartic,a.trailing,b.descr INTO CURSOR attributive_scale_justification', N'The two purposes of the attributive justification are to distinguish between attributive/appositive and to decide which parter is the modifier.
It is coding policy for hdptr syntax coding.

The attributive scale is organized in the report by 4 factors
1. attributive/appositive
2. head is articular or anarthrous
3. the connection complies with the attributive scale policy (head.attrscale>modifier.attrscale) or they are equal or in violation
4. the modifier is leading or trailing.

The same attrsjust may not be used for both appositive and attributive because one of its two purposes is to differentiate.
Otherwise some attrsjust are restricted to some factors.
', 40, 75, N'p', 5, 42, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'attributive_scale_justification_per_report                                      ', N'                    ', N'ATTRSCALE ', N'SELECT IIF(a.attrscale<b.attrscale,''<'',IIF(a.attrscale=b.attrscale,''='',''>'')) as attrscale1,b.dfunc=''J'' as attrib,a.senrn<b.senrn as trailing,;
	a.art$''A2a'' as hdartic,b.* FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND (b.grel=''APP'' OR b.acfpair=''Js'') INTO CURSOR temp1
SELECT a.grel,a.report,a.attrib,a.attrsjust,a.hdartic,a.attrscale1,a.trailing,COUNT(*),b.descr FROM temp1 a,attrsjust b,report r ;
	WHERE a.report=r.report AND a.attrsjust=b.attrsjust ;
	GROUP BY r.roword3,a.grel,a.report,a.attrib,a.attrsjust,a.attrscale1,a.hdartic,a.trailing,b.descr INTO CURSOR attributive_scale_justification_per_report', NULL, 41, 75, N'p', 5, 124, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'attrscale_appositive_overrides                                                  ', N'GNT                 ', N'          ', N'SELECT b.attrsjust,j.descr,COUNT(*) FROM gnt a,gnt b,attrsjust j WHERE b.attrsjust=j.attrsjust AND a.gntnum=b.hdptr AND b.attrsjust>'' '' AND j.acdfunc=''Z'' AND a.periodcmpl=''P'' AND NOT b.class$''ON'' GROUP BY b.attrsjust,j.descr INTO CURSOR attrscale_appositive_overrides', N'14% of appositives lack class=N/O and need one of these 12 attributive scale justifications to differentiate them from the default trailing attributive.
Attributives and appositives are case concordant modifiers that are differentiated from eachother by the attributive scales of the partners (for attributive) or by the attrscale attrjust justifications when they are autopopulated by syntxsql1.prg

', 42, 49, N'd', 5, 12, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'attrscale_attributive_overrides                                                 ', N'GNT                 ', N'          ', N'SELECT b.attrsjust,j.descr,COUNT(*) FROM gnt a,gnt b,attrsjust j WHERE b.attrsjust=j.attrsjust AND a.gntnum=b.hdptr AND b.attrsjust>'' '' AND a.attrscale<=b.attrscale AND j.acdfunc=''J'' GROUP BY b.attrsjust,j.descr INTO cursor attrscale_attributive_overrides', N'0.6% of attributives override the attributive scale with one of these 7 reasons.
', 43, 49, N'd', 5, 7, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'average_structure_size_per_morphological_class                                  ', N'CLASS               ', N'CLASS     ', N'SELECT a.class,c.classname,avg(s.strucsiz) as average_structure_size,o.oscname as class_type,ROUND(count(*)/437.24,1) as percent_of_occurrences FROM gnt a,strucstats s,class c,lxclass l,lxcat t,osc o WHERE o.osc=t.osc AND l.lxcat=t.lxcat AND c.lxclass=l.lxclass AND a.class=c.class AND a.gntnum=s.gntnum AND a.tgntnum=0 GROUP BY c.roword,a.class,c.classname,o.oscname INTO CURSOR average_structure_size_per_morphological_class', NULL, 44, 13, N'd', 60, 14, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'avg_dep_per_lxclass                                                             ', N'                    ', N'CLASS     ', N'SELECT l.lxclass,l.lxclassnam,l.pct as pct_of_lxclass,l.lxcat,sum(a.depcnt) as dep_cnt,count(*),ROUND(sum(a.depcnt)/count(*),3) as avg_dep_per_lxclass FROM gnt a,lxclass l WHERE a.lxclass=l.lxclass AND periodcmpl=''P''  GROUP BY l.roword,l.lxclass,l.lxclassnam,l.lxcat,l.pct into cursor avg_dep_per_lxclass', N'Conclusion:
average number of dependents per lxclass is only a mediocre discriminator of use comparison type for categorical class: organizer, standard, conjunctive

There are 4 categorical classes that have more than one dependent on average:
verb, noun, preposition, improper preposition.
All organizer lexical categories (V,P,M) are in this prime control class group.
But nouns are in it, and have even more dependents on average.
So average number of dependents is a discriminator between organizer on the one hand and standard on the other hand.


*******************
*********good variant with class for lxclass
*average number of dependents per class in completed sentences
**SELECT ROUND(a.cnt/b.cnt,1) as avgdep_perclass,c.* FROM cntlxclassdep a,cntlxclass b,lxclass c WHERE a.lxclass=c.lxclass AND a.lxclass=b.lxclass  ORDER BY c.roword into cursor avg_dep_cnt_per_syntagma_class

*****obsolete more complex method without using gnt.depcnt
**SELECT l.lxclass,l.lxclassnam,l.pct,l.lxcat,ROUND(sum(IIF(b.gntnum>0,1,0))/count(distinct a.gntnum),3) as avg_dep_per_lxclass FROM gnt a INNER JOIN lxclass l ON a.lxclass=l.lxclass  LEFT OUTER JOIN gnt b ON a.gntnum=b.hdptr WHERE a.periodcmpl=''P'' AND a.lxclass>'' '' GROUP BY l.roword,l.lxclass,l.lxclassnam,l.pct,l.lxcat INTO CURSOR avg_dep_per_lxclass

*******nearly useless 3-sql program for doing the same thing
*observe that the only significant syntagmas are VP,NP,PP(MP) with JP trailing (mostly because of second position)
*number of heads by lxclass in completed periods
**SELECT count(*),a.lxclass from gnt a,gnt b WHERE a.periodcmpl=''P'' AND a.class>'' '' AND a.gntnum=b.hdptr GROUP BY a.lxclass INTO CURSOR cntlxclassdep

*number of words by lxclass in completed sentences
**SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

', 45, 13, N'd', 5, 12, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'backs_by_btype_backdomain                                                       ', N'                    ', N'BACK      ', N'SELECT b.btype1,c.descr100,p.btype,b.descr,p.btype2,p.backdomain,cd.descr100 as back_domain,p.backexcep,p.back FROM parsedinfl p,btype b,codes c,codes cd WHERE c.colnam=''BTYPE1'' AND c.code=b.btype1 AND b.btype=p.btype AND cd.colnam=''BACKDOMAIN'' AND cd.code=p.backdomain GROUP BY c.valord,b.btype1,p.btype,p.btype2,p.backdomain,p.backexcep,p.back,b.descr,c.descr100,cd.descr100 INTO CURSOR backs_by_backtype_backdomain', N'SELECT b.btype1,c.descr100,p.btype,b.descr,p.btype2,p.backdomain,cd.descr100 as back_domain,p.backexcep,p.back FROM parsedinfl p,btype b,codes c,codes cd;
	WHERE c.colnam=''BTYPE1'' AND c.code=b.btype1 AND b.btype=p.btype AND cd.colnam=''BACKDOMAIN'' AND cd.code=p.backdomain;
	GROUP BY c.valord,b.btype1,p.btype,p.btype2,p.backdomain,p.backexcep,p.back,b.descr,c.descr100,cd.descr100;
	INTO CURSOR backs_by_backtype_backdomain
	
SELECT b.btype1,c.descr100,p.btype,b.descr,p.btype2,p.backdomain,cd.descr100 as back_domain,p.backexcep,p.back ;
	FROM parsedinfl p,btype b,codes c,codes cd ;
	WHERE c.colnam=''BTYPE1'' AND c.code=b.btype1 AND b.btype=p.btype AND cd.colnam=''BACKDOMAIN'' AND cd.code=p.backdomain ;
	GROUP BY c.valord,b.btype1,p.btype,p.btype2,p.backdomain,p.backexcep,p.back,b.descr,c.descr100,cd.descr100 ;
	INTO CURSOR backs_by_backtype_backdomain', 46, 26, N'd', 5, 174, N'S', N'input btype,backexcep,backdomain outputs back
SELECT btype,backexcep,backdomain,COUNT(*) FROM backs_by_backtype_backdomain GROUP BY btype,backexcep,backdomain
*175
UK=btype2=btype+backdomain+backexcep
SELECT btype2,COUNT(*) FROM backs_by_backtype_backdomain GROUP BY btype2 HAVING COUNT(*)>1
', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'backs_per_btype_backdomain_class_declension                                     ', N'PARSEDINFL          ', N'BACK      ', N'SELECT c.descr100,p.btype2,p.btype,p.backdomain,p.backexcep,p.back,MIN(p.class),MAX(p.class),p.SUBDECL3G,s.descr,COUNT(*),COUNT(distinct p.mslemma+p.mart),MIN(p.mslemma+p.trunk+p.mword),MAX(p.mslemma+p.trunk+p.mword) FROM parsedinfl p,subdecl3g s,btype b,codes c WHERE p.btype=b.btype AND b.btype1=c.code AND c.colnam=''BTYPE1'' AND p.subdecl3g=s.subdecl3g AND NOT EMPTY(p.btype) group BY c.valord,b.uk1btypdcl,c.descr100,p.btype2,p.btype,p.backdomain,p.backexcep,p.back,p.SUBDECL3G,s.descr INTO CURSOR backs_per_btype_backdomain_class_declension', N'This view gives the back-btype-backdomain-subecl (class) in the context of the mlexeme and the particular inflection with that particular back
	so that the viewer may see how the back system is organized and also now the back is part of the inflection.
Although this table ups the count slightly from 175 to 204, it gives more insight by example of the inner workings of the back system
Although the btype.descr is omitted from this table, the details of class,declension, mlexeme, and inflection 
	supply the content of btype.descr more completely than btype.descr does itself.
These details are the content from which the description/label is drawn.

SELECT c.descr100,p.btype2,p.btype,p.backdomain,p.backexcep,p.back,MIN(p.class),MAX(p.class),p.SUBDECL3G,s.descr,COUNT(*),COUNT(distinct p.mslemma+p.mart),MIN(p.mslemma+p.trunk+p.mword),MAX(p.mslemma+p.trunk+p.mword) FROM parsedinfl p,subdecl3g s,btype b,codes c WHERE p.btype=b.btype AND b.btype1=c.code AND c.colnam=''BTYPE1'' AND p.subdecl3g=s.subdecl3g AND NOT EMPTY(p.btype) group BY c.valord,b.uk1btypdcl,c.descr100,p.btype2,p.btype,p.backdomain,p.backexcep,p.back,p.SUBDECL3G,s.descr INTO CURSOR backs_per_btype_backdomain_class_declension

SELECT c.descr100,p.btype2,p.btype,p.backdomain,p.backexcep,p.back,MIN(p.class),MAX(p.class),;
	p.SUBDECL3G,s.descr,COUNT(*),COUNT(distinct p.mslemma+p.mart),MIN(p.mslemma+p.trunk+p.mword),MAX(p.mslemma+p.trunk+p.mword) ;
	FROM parsedinfl p,subdecl3g s,btype b,codes c ;
	WHERE p.btype=b.btype AND b.btype1=c.code AND c.colnam=''BTYPE1'' AND p.subdecl3g=s.subdecl3g AND NOT EMPTY(p.btype) ;
	group BY c.valord,b.uk1btypdcl,c.descr100,p.btype2,p.btype,p.backdomain,p.backexcep,p.back,p.SUBDECL3G,s.descr ;
	INTO CURSOR backs_per_btype_backdomain_class_declension
	
*3Dec20 This particular distribution appears to lack focus and clear purpose.
*Instead, it appears to be  confused partial cross reference with no meaningful purpose.
*Modivated by a vague desire to demonstrate useless and uninsightful relations/ties between the morphological variables/attributes.
As shown by viewuk, it is a crossreference between btype2 and subdeclg3.
However, the purpose of btype2 is to predict back (see backs_by_btype_backdomain ) and the purpose of subdeclg3 is to predict/determine termin.
Yet this SQL determines back but not termin. If we insert termin, it doubles the number of output rows.
So there is no purpose of the correlation (xref) without its demonstration of its determinative power, which is lacking.
', 47, 26, N'd', 5, 203, N'S', N'SELECT btype2,subdecl3g,COUNT(*) FROM  backs_per_btype_backdomain_class_declension GROUP BY btype2,subdecl3g HAVING COUNT(*)>1
', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'big_13_verb_type_mi_w_sigmatic_aoristtyp_1_3                                    ', N'                    ', N'VERBTYPE  ', N'SELECT c.msvtyp,c.descr as msverbtyp,c.aoristtyp,c.sigmatic3,e.descr100,c.miw,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma),e.descr100 FROM parsedinfl a,msvstemiw b,msvtyp c,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=c.sigmatic3 AND a.msvstemiw=b.msvstemiw AND b.msvtyp=c.msvtyp GROUP BY c.msvtyp,c.aoristtyp,c.sigmatic3,c.descr,e.descr100,c.miw INTO CURSOR big_13_verb_type_mi_w_sigmatic_aoristtyp_1_3', N'Ancestral parent-child lines: 
gnt->parsedinfl=msmpl->msvstemiw (20) ->msvtyp (13)->msaoristyp (7)->codes.aoristtyp(4)/codes.sigmatics3(4)
	[factors 2,3]
msmpl->msvstemiw (20) ->msvtyp (13)->miw(3) [factor 1]
The 3 main verb type classification factors are
1. MI-W (codes.MIW=M-W-H) (3) msvtyp.miw
2. aorist (codes.AORISTTYP=0-1-2-3) (4),msaoristyp.aoristtyp
3. sigmatic3 (code.SIGMATIC3=S-L-A-0) (4) msaoristyp.sigmatic3
(besides msvstemiw,mscjug, and lexical lexemev.verbtype,verbtype1 and occurence gnt.predtyp2).
Combining factors 1&3 or 1&2 make two different big 7 verb types, (see two big_7_verb_type distributions above),
	combining factors 2&3 makes a big 9 verb types below
	(SELECT c.miw,d.sigmatic3,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma),e.descr100 FROM parsedinfl a,msvstemiw b,msvtyp c,msaoristyp d,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=d.sigmatic3 AND a.msvstemiw=b.msvstemiw AND b.msvtyp=c.msvtyp AND d.msaoristyp=c.msaoristyp GROUP BY c.miw,d.sigmatic3,e.descr100)
	but combining all three factors makes the big 13 verb types as in msvtyp.dbf (this distribution).
	

For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 48, 57, N'd', 5, 13, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'big_7_verb_type_aorist_1_3_by_sigmatic3                                         ', N'                    ', N'VERBTYPE  ', N'SELECT c.aoristtyp,c.sigmatic3,e.descr100,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma) FROM parsedinfl a,msvstemiw b,msvtyp c,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=c.sigmatic3 AND a.msvstemiw=b.msvstemiw AND b.msvtyp=c.msvtyp  GROUP BY c.aoristtyp,c.sigmatic3,e.descr100 INTO CURSOR big_7_verb_type_aorist_1_3_by_sigmatic3', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 49, 57, N'd', 5, 7, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'big_7_verb_type_mi_w_aorist_1_3                                                 ', N'                    ', N'VERBTYPE  ', N'SELECT a.aorcjug,a.miw,c.descr100 as aorist_type,d.descr100 as W_mi_verb,count(*),MIN(a.mscjug),MAX(a.mscjug),count(distinct a.mscjug),MIN(b.mslemma),MAX(b.mslemma) FROM mscjug a INNER join parsedinfl b on a.mscjug=b.mscjug AND b.mslemml=''L'' INNER JOIN codes c ON a.aorcjug=c.code AND c.colnam=''AORCJUG'' INNER JOIN codes d ON a.miw=d.code AND d.colnam=''MIW '' GROUP BY a.aorcjug,a.miw,c.descr100,d.descr100  INTO CURSOR big_7_verb_type_mi_w_aorist_1_3', N'SELECT a.aorcjug,a.miw,c.descr100 as aorist_type,d.descr100 as W_mi_verb,count(*),MIN(a.mscjug),MAX(a.mscjug),count(distinct a.mscjug),MIN(b.mslemma),MAX(b.mslemma) FROM mscjug a INNER join parsedinfl b on a.mscjug=b.mscjug AND b.mslemml=''L'' INNER JOIN codes c ON a.aorcjug=c.code AND c.colnam=''AORCJUG'' INNER JOIN codes d ON a.miw=d.code AND d.colnam=''MIW '' GROUP BY a.aorcjug,a.miw,c.descr100,d.descr100  INTO CURSOR big_four_by_two_verb_type2
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 50, 57, N'd', 5, 7, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'block_view_of_gnt_structure                                                     ', N'                    ', N'SCTRTYP   ', N'SELECT b.sctrtyp,b.sctr,h.strucrn,a.isrn,h.relrank,a.rank,a.* FROM strucbloc b INNER JOIN gnt a on a.gntnum=b.subgntnum LEFT outer JOIN hierpair h ON h.gntnum=b.gntnum AND b.subgntnum=h.subgntnum WHERE b.gntnum=46261 into cursor block_view_of_gnt_structure', N'To run this view of a structure block, insert the head gntnum.
', 51, 63, N'd', 5, 26, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'cjug_per_msmpl                                                                  ', N'PARSEDINFL          ', N'CJUG      ', N'SELECT mword,pars7,stdm,nstreas,class,prefix,trunk,back,termin,ptrunk,cjug,mscjug,msvstemiw,subdecl from parsedinfl WHERE mslemma=''ISTJMI'' ORDER BY parsord INTO CURSOR cjug_per_msmpl', N'Operational instruction:
swap in the desired mslemma (and maybe the msart=2)For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 52, 14, N'v', 5, 190, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'cjug_termin_view                                                                ', N'CJUG_TERMIN         ', N'CJUG      ', N'SELECT IIF(e.subdecl>'' '',e.subdecl,''  '') as subdecl, IIF(ISNULL(c.termexcep),'' '',c.termexcep) as termexcep,IIF(b.tens$''IAL'' AND b.mood=''I'',''a'','' '') as aug,b.ppart, b.parsord,b.ptcdomain,a.* from cjug_termin a inner join pars7 b on a.pars7=b.pars7 left outer join subdecl3gn e on  a.subdecl3g=e.subdecl3g AND b.gend=e.gend LEFT outer join subdecl_termin c on  e.subdecl=c.subdecl AND a.termin=c.termin AND b.numb=c.numb AND b.case=c.case INTO CURSOR cjug_termin_view', N'This view of cjug_termin restores 8 inherited columns. It could also include some labels. columns are not ordered.
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.

SELECT IIF(e.subdecl>'' '',e.subdecl,''  '') as subdecl,IIF(d.back>'' '',d.back,SPACE(10)) as back,;
	IIF(d.backdomain>'' '',d.backdomain,'' '') as backdomain, IIF(ISNULL(c.termexcep),'' '',c.termexcep) as termexcep,;
	IIF(b.tens$''IAL'' AND b.mood=''I'',''a'','' '') as aug,b.ppart, b.parsord,b.ptcdomain,a.* ;
	from cjug_termin a inner join pars7 b on a.pars7=b.pars7 ;
	left outer join subdecl3gn e on  a.subdecl3g=e.subdecl3g AND b.gend=e.gend ;
	LEFT outer join subdecl_termin c on  e.subdecl=c.subdecl AND a.termin=c.termin AND b.numb=c.numb AND b.case=c.case ;
	LEFT OUTER JOIN back_subdecl3g d ON a.btype=d.btype AND a.subdecl3g=d.subdecl3g ;
	AND b.numb=d.numb AND b.gend=d.gend AND b.case=d.case AND EMPTY(d.backexcep) ;
	INTO CURSOR cjug_termin_view
	
SELECT IIF(e.subdecl>'' '',e.subdecl,''  '') as subdecl, IIF(ISNULL(c.termexcep),'' '',c.termexcep) as termexcep,;
	IIF(b.tens$''IAL'' AND b.mood=''I'',''a'','' '') as aug,b.ppart, b.parsord,b.ptcdomain,a.* ;
	from cjug_termin a inner join pars7 b on a.pars7=b.pars7 ;
	left outer join subdecl3gn e on  a.subdecl3g=e.subdecl3g AND b.gend=e.gend ;
	LEFT outer join subdecl_termin c on  e.subdecl=c.subdecl AND a.termin=c.termin AND b.numb=c.numb AND b.case=c.case ;
	INTO CURSOR cjug_termin_view', 53, 14, N'v', 5, 1101, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'class_view                                                                      ', N'CLASS               ', N'CLASS     ', N'SELECT a.class,a.classname,a.lxclass,b.lxcat,g.lxcatname,h.m4class,b.gramclas,c.tclass,a.latclass,a.thraxclass,d.nomclass,fgclass,d.tclassname,f.nomclasnam,h.thclassnam,g.osc,u.oscname,a.cnt,a.pct FROM class a,lxclass b,gramclas c,tclass d,nomclass f,lxcat g, thraxclass h, osc u WHERE c.tclass=d.tclass and d.nomclass=f.nomclass AND h.thraxclass=a.thraxclass AND u.osc=g.osc AND b.lxcat=g.lxcat AND a.lxclass=b.lxclass and b.gramclas=c.gramclas INTO CURSOR class_view ORDER BY a.roword', N'SELECT a.class,a.classname,a.lxclass,b.lxcat,g.lxcatname,g.inflected,b.gramclas,c.tclass,a.latclass,;
	a.thraxclass,d.nomclass,d.tclassname,f.nomclasnam,h.thclassnam,g.usctyp,u.usctypnam,a.cnt,a.pct ;
	FROM class a,lxclass b,gramclas c,tclass d,nomclass f,lxcat g, thraxclass h, usctyp u ;
	WHERE c.tclass=d.tclass and d.nomclass=f.nomclass AND h.thraxclass=a.thraxclass AND u.usctyp=g.usctyp;
	AND b.lxcat=g.lxcat AND a.lxclass=b.lxclass and b.gramclas=c.gramclas ;
	INTO CURSOR class_view ORDER BY a.roword

Class derives from three sources.
1. inflectional morphology (class,m4class)
2. lexicon (lxclass,gramclass,tclass,latclass,thraxclass,nomclass)
3. functional category (lxcat, osc)


The most conspicuous aspect of class is inflectional morphology. Morphology is classified by the 7 parsing dimensions: conjugational (tense, voic, mood), declensinal (number, gender, mood), and person. (of course number occurs in class=f also, and gender fails in the declensional words EGW SU JMEIS UMEIS).  The six morphological divisions are displayed in lexclass.inflection, thraxclass.cjugv, thraxclass.decld, class.persp.
Inflected (I)							class
	conjugational (V)	
		personal   (P)					f
		impersonal (I)					n
	conjugational+declensional (VD)	p
	declensional (D)
		personal (P)					O
		impersonal (I)					NoJA
Uninflected (U)						PMBITC

', 54, 13, N'v', 5, 14, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'clitic_per_licensed_clitic_distrib                                              ', N'IACCTYP             ', N'CLITIC    ', N'SELECT i.clitictype,COUNT(*),c.descr100 as clitic_type,i.iacctyp,i.descr as inflection_accent_type,cl.clitic FROM gnt a,iacctyp i,codes c ,clitic cl WHERE cl.clitic=a.ntword AND cl.lemma=a.lemma AND a.iacctyp=i.iacctyp AND i.clitictype=c.code AND c.colnam=''CLITICTYPE'' GROUP BY i.roword,i.clitictype,c.descr100,i.iacctyp,i.descr,cl.clitic INTO CURSOR clitictype_distrib', N'SELECT i.clitictype,COUNT(*),c.descr100 as clitic_type,i.iacctyp,i.descr as inflection_accent_type,cl.clitic FROM gnt a,iacctyp i,codes c ,clitic cl WHERE cl.clitic=a.ntword AND cl.lemma=a.lemma AND a.iacctyp=i.iacctyp AND i.clitictype=c.code AND c.colnam=''CLITICTYPE'' GROUP BY i.roword,i.clitictype,c.descr100,i.iacctyp,i.descr,cl.clitic INTO CURSOR clitictype_distrib

This distribution fails to include 5 clitic inflections in clitic because they are theoretical or standard and do not actually occur in GNT
This distribution of clitics is an expansion/detail of view=clitictype_distrib_including_nonclitic', 55, 116, N'd', 5, 106, N'A', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'clitictype_distrib_including_nonclitic                                          ', N'IACCTYP             ', N'CLITICTYPE', N'SELECT i.clitictype,COUNT(*),c.descr100 as clitic_type,i.iacctyp,i.descr as inflection_accent_type FROM gnt a,iacctyp i,codes c WHERE a.iacctyp=i.iacctyp AND i.clitictype=c.code AND c.colnam=''CLITICTYPE'' GROUP BY i.roword,i.clitictype,c.descr100,i.iacctyp,i.descr INTO CURSOR clitictype_distrib_including_nonclitic', N'SELECT i.clitictype,COUNT(*),c.descr100 as clitic_type,i.iacctyp,i.descr as inflection_accent_type FROM gnt a,iacctyp i,codes c ;
	WHERE a.iacctyp=i.iacctyp AND i.clitictype=c.code AND c.colnam=''CLITICTYPE'' GROUP BY i.roword,i.clitictype,c.descr100,i.iacctyp,i.descr;
	INTO CURSOR clitictype_distrib
	
This is a good basic overview of clitic types (broken down by iacctyp)
', 56, 116, N'd', 5, 10, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'codeselfid_codetyp_distrib                                                      ', N'COLNAM              ', N'          ', N'SELECT c.codeselfid,LEFT(c1.descr100,40) as codetyp,c.attrnam,c2.descr100,count(*),ROUND(count(*)/11.28,0) as pct FROM colnam c,codes c1,codes c2 WHERE c1.colnam=''CODESELFID'' AND c2.colnam=''ATTRNAM '' AND c.codeselfid=c1.code AND c.attrnam=c2.code GROUP BY c1.valord,c2.valord,c.codeselfid,c.attrnam,c1.descr100,c2.descr100 INTO CURSOR codeselfid_codetyp_distrib', N'Attribute name (colnam) type for labels (see codes.colnam=''ATTRNAM'')
25Jun20 The validity of this system (attrnam-codeselfid-labeltyp-prk1alabel) is not constrained other than valid values, and the whole subsystem, although a good idea, may be garbage by values.

See also colnam.codeselfid and attrlabel.labeltyp.

SELECT c.codeselfid,LEFT(c1.descr100,40) as codetyp,c.attrnam,c2.descr100,count(*),ROUND(count(*)/11.28,0) as pct FROM colnam c,codes c1,codes c2 WHERE c1.colnam=''CODESELFID'' AND c2.colnam=''ATTRNAM '' AND c.codeselfid=c1.code AND c.attrnam=c2.code GROUP BY c1.valord,c2.valord,c.codeselfid,c.attrnam,c1.descr100,c2.descr100 INTO CURSOR codeselfid_codetyp_distrib', 57, 87, N'd', 5, 250, N'S', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'codpol_sqlnum_correl                                                            ', N'CODPOLSQLNUM        ', N'CODPOLNUM ', N'SELECT a.sqlnum,a.into,b.* from codpoloutlin b LEFT OUTER join codpolsqlnum c ON  b.codpolnum=c.codpolnum left outer join syntxsql a on a.sqlnum=c.sqlnum WHERE NOT ISNULL(a.sqlnum)ORDER BY POLLEV1,POLLEV2,POLLEV3,POLLEV4,POLLEV5 INTO CURSOR codpol_sqlnum_correl', N'Policies in codpoloutlin (a subset of codpoloutlin with codpolnum>0) have a many-to-many relation with the validating SQL''s of syntxsql.
This correlation gives the correlations between them in policy order.
', 58, 112, N'v', 5, 250, N'p', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'compare_thraxclass_with_m4class_pronominal                                      ', N'                    ', N'CLASS     ', N'SELECT f.m4class,m.descr as label,f.pronominal,t.thraxclass,t.thclassnam,MIN(f.fgclass) as fgclass1,MAX(f.fgclass) as fgclass2,MIN(f.fgclassnam)as name1,MAX(f.fgclassnam) as name2,MIN(f.lxcat),MAX(f.lxcat),count(*) FROM class c,fgclass f,thraxclass t,gnt g, m4class m WHERE g.class=c.class AND c.fgclass=f.fgclass AND c.thraxclass=t.thraxclass AND m.m4class=f.m4class GROUP BY t.roword,f.m4class,f.pronominal,t.thraxclass,t.thclassnam,m.descr into cursor compare_thraxclass_with_m4class_pronominal', NULL, 59, 13, N'd', 5, 9, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'completed_chapters                                                              ', N'                    ', N'BKCHAP    ', N'SELECT a.bkchap,MIN(c.periodcmpl),MIN(refcmpl) FROM chapsen a,senp b,period c WHERE a.senp=b.senp AND b.period=c.period GROUP BY c.bk,a.bkchap HAVING MIN(c.periodcmpl)=''P'' into cursor completed_chapters', N'Old sql
SELECT b.bk,b.chap FROM gnt a,chap b WHERE a.class>'' '' and LEFT(a.bkchapvers,4)=b.chap GROUP BY b.bk,b.chap HAVING MIN(a.periodcmpl)=1  AND MIN(a.refcmpl)=1 into cursor completed_chapters', 60, 83, N'd', 5, 52, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjtyp_distrib                                                                 ', N'LEXEME              ', N'CONJTYP   ', N'SELECT d.descr100,l.conjtyp,c.descr,count(*),ROUND(count(*)/53.97,0) as pct,count(distinct g.lemma),MIN(g.lemma),MAX(g.lemma) FROM gnt g,lexeme l,conjtyp c, codes d WHERE d.code=c.conjtyp1 AND d.colnam=''CONJTYP1'' AND c.conjtyp=l.conjtyp AND g.dfunc=''C'' AND g.lemma=l.lemma AND periodcmpl=''P'' GROUP BY c.roword,l.conjtyp,c.descr,d.descr100 INTO CURSOR conjtyp_distrib', N'This distribution merely lists the 10 conjunctive types for lexemes used conjunctively (ignoring the 11th type for conjunctions only used adverbially).
Unlike the other distributions, this one gives no lexemes.
', 61, 73, N'd', 60, 10, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjtyp_lemma_distrib                                                           ', N'GNT                 ', N'CONJTYP   ', N'SELECT d.descr100,l.conjtyp,c.descr,a.lemma,a.class,count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt a,lexeme l,conjtyp c,codes d WHERE d.code=c.conjtyp1 AND d.colnam=''CONJTYP1'' AND a.report>'' '' AND l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND l.conjtyp>'' '' GROUP BY c.roword,l.conjtyp,c.descr,a.lemma,a.class,d.descr100 INTO CURSOR conjtyp_lemma_distrib', N'lemma is UK of this distribution (not lemma-lexart). conjtyp.roword orders the rows of the distribution.
This distribution, unlike prk1view=95, omits the grammatical functions.

*here is a variant involving grel (28Mar19)
SELECT l.conjtyp,c.descr,l.lemma,COUNT(*),a.grel,MIN(kaigrp),MAX(kaigrp) FROM gnt a,lexeme l,conjtyp c ;
	WHERE l.conjtyp>'' '' AND a.dfunc=''C'' AND a.lemma=l.lemma AND l.conjtyp=c.conjtyp AND a.periodcmpl=''P'';
	group BY c.roword,l.conjtyp,l.lemma,a.grel,c.descr


', 62, 73, N'd', 5, 68, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjugations                                                                    ', N'                    ', N'CJUG      ', N'SELECT b.mscjug,a.descr,MAX(b.mlemma) mlexeme_example,count(distinct b.mlemma+b.mart) as mlexeme_cnt,sum(b.cnt) as occurrence_cnt,count(*) as inflection_cnt FROM mscjug a,parsedinfl b WHERE a.mscjug=b.mscjug AND lxclass=''V'' GROUP BY a.roword,b.mscjug,a.descr into cursor conjugations', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 63, 14, N'd', 5, 28, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjunct_distrib                                                                ', N'CONJUNCT            ', N'CONJTYP2  ', N'SELECT a.asynd,MAX(b.descr100) as asyndeton,a.conjtyp2,MAX(c.descr100) as conjtype2,a.conjneg,MAX(d.descr100) as negativetyp,COUNT(*) FROM conjunct a INNER JOIN codes b ON b.colnam=''ASYND'' AND a.asynd=b.code LEFT OUTER JOIN codes c ON c.colnam=''CONJTYP2'' AND a.conjtyp2=c.code LEFT OUTER JOIN codes d ON d.colnam=''CONJNEG'' AND a.conjneg=d.code GROUP BY a.asynd,a.conjtyp2,a.conjneg into cursor conjunct_distrib
', N'SELECT a.asynd,MAX(b.descr100) as asyndeton,a.conjtyp2,MAX(c.descr100) as conjtype2,a.conjneg,MAX(d.descr100) as negativetyp,COUNT(*) FROM conjunct a ;
	INNER JOIN codes b ON b.colnam=''ASYND'' AND a.asynd=b.code;
	LEFT OUTER JOIN codes c ON c.colnam=''CONJTYP2'' AND a.conjtyp2=c.code;
	LEFT OUTER JOIN codes d ON d.colnam=''CONJNEG'' AND a.conjneg=d.code;
	GROUP BY a.asynd,a.conjtyp2,a.conjneg into cursor conjunct_distrib
', 64, 44, N'd', 5, 70, N'A', N'asynd,a.conjtyp2,a.conjneg', True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjunctive_lemmas_alpha_order_with_a_four_counts_grid                          ', N'GNT                 ', N'CONJTYP   ', N'SELECT a.lemma,d.descr100,count(*),sum(IIF(a.dfunc=''B'',1,0)) as b,sum(IIF(a.report=''MCONJ'',1,0)) as mconj,sum(IIF(a.grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not a.grel$''K    ,BOTH ,MCONJ'' AND a.report=''SCONJ'',1,0)) as sconj,sum(IIF(report=''QCONJ'',1,0)) as qconj,sum(IIF(hdptr>0,1,0)) as hdptrcnt FROM gnt a,lexeme l,conjtyp c,codes d WHERE d.code=c.conjtyp1 AND d.colnam=''CONJTYP1'' and l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND l.conjtyp>'' ''  GROUP BY a.lemma,d.descr100 INTO CURSOR conjunctive_lemmas_alpha_order_with_a_four_counts_grid', NULL, 65, 73, N'd', 60, 68, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjunctive_lemmas_in_alpha_order_listing_grel_semfunc_conjtive_type1           ', N'GNT                 ', N'CONJTYP   ', N'SELECT a.lemma,a.dfunc,a.grel,a.semfunc,MIN(a.report),a.lxclass,c.conjtyp1,d.descr100,count(*) FROM gnt a,lexeme l,conjtyp c,codes d WHERE c.conjtyp1=d.code AND d.colnam=''CONJTYP1'' and a.dfunc>'' '' AND l.conjtyp=c.conjtyp AND a.lemma=l.lemma GROUP BY a.lemma,a.dfunc,a.grel,a.semfunc,c.roword,c.conjtyp1,d.descr100,a.lxclass INTO CURSOR conjunctive_lemmas_in_alpha_order_listing_grel_semfunc_conjtive_type1', NULL, 66, 73, N'd', 60, 190, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjunctive_lemmas_organized_by_conjtyp_with_a_four_counts_grid                 ', N'GNT                 ', N'CONJTYP   ', N'SELECT d.descr100,l.conjtyp,c.descr,a.lemma,count(*),sum(IIF(a.dfunc=''B'',1,0)) as b,sum(IIF(a.report=''MCONJ'',1,0)) as mconj,sum(IIF(a.grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not a.grel$''K    ,BOTH ,MCONJ'' AND a.report=''SCONJ'',1,0)) as sconj,sum(IIF(report=''QCONJ'',1,0)) as qconj,sum(IIF(hdptr>0,1,0)) as hdptrcnt FROM gnt a,lexeme l,conjtyp c,codes d WHERE d.code=c.conjtyp1 AND d.colnam=''CONJTYP1'' and l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND l.conjtyp>'' ''  GROUP BY c.roword,d.descr100,l.conjtyp,c.descr,a.lemma INTO CURSOR conjunctive_lemmas_organized_by_conjtyp_with_a_four_counts_grid', N'viewid=48 and 43 are quite similar in organization.

This correlates the lemmas used conjunctively with marker
SELECT d.descr100,l.conjtyp,c.descr,a.lemma,count(*),sum(IIF(a.report=''MCONJ'',1,0)) as mconj,sum(IIF(a.grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not a.grel$''K    ,BOTH ,MCONJ'' AND a.report=''SCONJ'',1,0)) as sconj,sum(IIF(report=''QCONJ'',1,0)) as qconj,sum(IIF(hdptr>0,1,0)) as hdptrcnt,a.marker FROM gnt a,lexeme l,conjtyp c,codes d WHERE a.dfunc=''C'' AND a.marker>'' '' AND d.code=c.conjtyp1 AND d.colnam=''CONJTYP1'' and l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND l.conjtyp>'' ''  GROUP BY c.roword,d.descr100,l.conjtyp,c.descr,a.lemma,a.marker INTO CURSOR conjunctive_lemmas_organized_by_conjtyp_and_marker

', 67, 73, N'd', 5, 68, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjunctive_lemmas_organized_by_grel_semfunc_listing_conjtive_type              ', N'GNT                 ', N'CONJTYP   ', N'SELECT a.dfunc,a.grel,a.semfunc,a.lemma,a.lxclass,l.conjtyp,c.descr,count(*),sum(IIF(dfunc=''C'',0,1)) as nonconj FROM gnt a,lexeme l,conjtyp c WHERE a.dfunc>'' '' AND l.conjtyp=c.conjtyp AND a.lemma=l.lemma GROUP BY a.dfunc,a.grel,a.semfunc,c.roword,c.descr,l.conjtyp,a.lemma,a.lxclass INTO CURSOR conjunctive_lemmas_organized_by_grel_semfunc_listing_conjtive_type', N'This distribution includes all words that are either conjunctions or that are particles, improper prepositions or adverbs that ever function conjunctively in the NT.
Therefore, many of the entries are adverbial, either by conjunctions or adverbs.  Conjunctions never function adjectivally or substantivally. Three conjunctions have conjunctive form but never function conjunctively in the NT.
Usually prk1view=178 is a better (less cluttered) view of lemmas by grel-semfunc.
For a similar distribution omitting the grammatical functions, see prk1view108


', 68, 73, N'd', 10, 190, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjunctive_lemmas_organized_by_grel_semfunc_listing_conjtive_type1             ', N'GNT                 ', N'CONJTYP   ', N'SELECT a.dfunc,a.grel,a.semfunc,a.lemma,a.lxclass,c.conjtyp1,d.descr100,count(*) FROM gnt a,lexeme l,conjtyp c,codes d WHERE c.conjtyp1=d.code AND d.colnam=''CONJTYP1'' and a.dfunc>'' '' AND l.conjtyp=c.conjtyp AND a.lemma=l.lemma GROUP BY a.dfunc,a.grel,a.semfunc,a.lemma,c.roword,c.conjtyp1,d.descr100,a.lxclass INTO CURSOR conjunctive_lemmas_organized_by_grel_semfunc_listing_conjtive_type1', N'prk1view-178 is the same as prk1view=95 except that that has the detailed conjtyp.
Since such detail is not organizational, this view is generally better.
', 69, 73, N'd', 20, 190, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'constpgntnum_view                                                               ', N'CONSTPGNTNUM        ', N'          ', N'SELECT a.*,b.descr,c.optreq,c.partdescr from constpgntnum a,const b,cconstp c WHERE a.const=b.const AND a.const=c.const AND a.constp=c.constp INTO CURSOR constpgntnum_view', N'work in progress 20Aug15', 70, 54, N'v', 5, 142709, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'constructions                                                                   ', N'CNSTPART5           ', N'          ', N'SELECT b.cnstnum,b.cnstgrp,a.gntnum,d.descr,b.cnstpart,c.negmorul,a.negmo,h.mood,b.primcnst,a.* from gnt a,cnstpart5 b,cnstpmast c,gnt h,cnstmast d WHERE b.cnstnum=d.cnstnum AND a.negptr=h.gntnum AND a.gntnum=b.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart union SELECT b.cnstnum,b.cnstgrp,a.gntnum,d.descr,b.cnstpart,c.negmorul,a.negmo,'' '' as mood,b.primcnst,a.* from gnt a,cnstpart5 b,cnstpmast c,cnstmast d WHERE b.cnstnum=d.cnstnum AND a.gntnum=b.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND EMPTY(a.negmo) INTO CURSOR constructions
', N'SELECT b.cnstnum,b.cnstgrp,a.gntnum,d.descr,b.cnstpart,c.negmorul,a.negmo,h.mood,b.primcnst,a.* from gnt a,cnstpart5 b,cnstpmast c,gnt h,cnstmast d WHERE b.cnstnum=d.cnstnum AND a.negptr=h.gntnum AND a.gntnum=b.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart ;
	union SELECT b.cnstnum,b.cnstgrp,a.gntnum,d.descr,b.cnstpart,c.negmorul,a.negmo,'' '' as mood,b.primcnst,a.* from gnt a,cnstpart5 b,cnstpmast c,cnstmast d WHERE b.cnstnum=d.cnstnum AND a.gntnum=b.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND EMPTY(a.negmo) INTO CURSOR constructions
', 71, 43, N'u', 10, 250, N'P', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'enclitic_link_types                                                             ', N'ACCRUL2             ', N'ENCLINKTYP', N'SELECT c.enclinktyp,e.descr,c.iacctypduo,i.descr,c.accrul2,d.accrul2,COUNT(*),s.accsect,s.descr as section1,y.accsect,y.descr as section2 FROM carap c,carap d ,enclinktyp e,accrul2 r,accsect s,accrul2 x,accsect y,iacctyp i WHERE c.iacctypduo=i.iacctyp AND d.accrul2=x.accrul2 AND x.accsect=y.accsect AND c.accrul2=r.accrul2 AND r.accsect=s.accsect AND e.enclinktyp=c.enclinktyp AND c.caraptyp7$''Eg'' AND c.gntnum+1=d.gntnum GROUP BY c.enclinktyp,e.descr,c.accrul2,d.accrul2,s.accsect,s.descr,y.accsect,y.descr,c.iacctypduo,i.descr into cursor enclitic_link_types', N'*old no longer works
*SELECT r.accsect,t.accrul2,r.descr,t.iacctyp,r.clitacreas,c.descr100 as clitic_reason,t.acclinktp5,r2.clitacreas as clitacreas2,COUNT(*) FROM tempdbf1a t ;
	INNER JOIN accrul2 r on t.accrul2=r.accrul2 AND linkbreak<>''B'' ;
	INNER JOIN codes c ON c.colnam=''CLITACREAS'' AND c.code=r.clitacreas;
	LEFT OUTER JOIN tempdbf1a u ON t.gntnum+1=u.gntnum AND t.acclinktp5$''Eg'';
	LEFT OUTER JOIN accrul2 r2 ON r2.accrul2=u.accrul2;
	GROUP BY r.accsect,t.accrul2,r.descr,t.iacctyp,r.clitacreas,c.descr100,t.acclinktp5,r2.clitacreas;
	INTO CURSOR contextual_accent_link_types
SELECT c.enclinktyp,e.descr,c.iacctypduo,i.descr,c.accrul2,d.accrul2,COUNT(*),s.accsect,s.descr as section1,y.accsect,y.descr as section2 ;
	FROM carap c,carap d ,enclinktyp e,accrul2 r,accsect s,accrul2 x,accsect y,iacctyp i ;
	WHERE c.iacctypduo=i.iacctyp AND d.accrul2=x.accrul2 AND x.accsect=y.accsect AND c.accrul2=r.accrul2 AND r.accsect=s.accsect AND e.enclinktyp=c.enclinktyp ;
	AND c.caraptyp7$''Eg'' AND c.gntnum+1=d.gntnum GROUP BY c.enclinktyp,e.descr,c.accrul2,d.accrul2,s.accsect,s.descr,y.accsect,y.descr,c.iacctypduo,i.descr ;
	into cursor enclitic_link_types
Run requirements: first run accrul2.prg to produce tempdbf1a input

Table UK=accrul2_a,accrul2_b the accent rules that determine the 2 members of the link
Table order: enclinktyp
The second member of an enclitic link is always has iacctyp=Ee, accented or unaccented enclitic, never iacctyp=I unenclitic,
	and all such accent pairs with second members =Ee are accent links.
The xref between accrul2, contextual accent, and enclitic link is carap, which contains both attributes along with both iacctyp (redundantly)', 72, 116, N'd', 20, 26, N'A', N'accrul2_a,accrul2_b the accent rules that determine the 2 members of the link
Table order: enclinktyp
', False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'contextual_accent_rules_xref_adjacent_pair_in_adj_pair_type_order               ', N'ACCRUL2             ', N'ACCRUL2   ', N'SELECT l.caraptyp7,l.iacctypduo,a.accsect,a.accrul2,COUNT(*),a.descr,i1.descr as accpair FROM carap l INNER JOIN codes c ON c.colnam=''CARAPTYP7'' AND c.code=l.caraptyp7 inner JOIN accrul2 a ON a.accrul2=l.accrul2 INNER JOIN iacctypduo i ON l.iacctypduo=i.iacctypduo INNER JOIN iacctyp i1 ON l.iacctypduo=i1.iacctyp GROUP BY c.valord,i.roword,l.caraptyp7,l.iacctypduo,a.accsect,a.accrul2,a.descr,i1.descr INTO CURSOR contextual_accent_rules_xref_adjacent_pair_in_adj_pair_type_order', N'This is a distribution of the 7 contextual link types with each of the contextual rules (out of 25) that occurs in them.
Carap.dbf has 5 attributes per GNT occurrence for a total of 120 combos
	SELECT caraptyp7,accrul2,enclinktyp,caraptyp3,iacctypduo,COUNT(*) FROM carap GROUP BY caraptyp7,accrul2,enclinktyp,caraptyp3,iacctypduo
	and these qre 2 of the 5.
	
SELECT l.caraptyp7,l.iacctypduo,a.accsect,a.accrul2,COUNT(*),a.descr,i1.descr as accpair FROM carap l ;
	INNER JOIN codes c ON c.colnam=''CARAPTYP7'' AND c.code=l.caraptyp7 inner JOIN accrul2 a ON a.accrul2=l.accrul2 ;
	INNER JOIN iacctypduo i ON l.iacctypduo=i.iacctypduo ;
	INNER JOIN iacctyp i1 ON l.iacctypduo=i1.iacctyp ;
	GROUP BY c.valord,i.roword,l.caraptyp7,l.iacctypduo,a.accsect,a.accrul2,a.descr,i1.descr ;
	INTO CURSOR contextual_accent_rules_xref_adjacent_pair_in_adj_pair_type_order
', 73, 116, N'd', 5, 104, N'A', N'acclink.accrul2,acclink.iacctyp', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'coordinating_conjunction_lemma14_distrib                                        ', N'GNT                 ', N'CONJTYP   ', N'SELECT lemma,count(*),sum(IIF(dfunc=''B'',1,0)) as b,sum(IIF(report=''MCONJ'',1,0)) as mconj,sum(IIF(grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not grel$''K    ,BOTH ,MCONJ'' AND report=''SCONJ'',1,0)) as sconj FROM gnt WHERE lemma in (sele lemma FROM lexeme WHERE conjtyp$''KkCX'' ) GROUP BY lemma INTO CURSOR coordinating_conjunction_lemma14_distrib', NULL, 74, 73, N'd', 10, 13, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'coordinating_conjunctions_alpha_order_with_function                             ', N'                    ', N'DFUNC     ', N'SELECT a.lemma,dfunc,grel,semfunc,c.conjtyp,c.descr,count(*) FROM gnt a,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND c.conjtyp$''KkCX'' AND dfunc>'' '' GROUP BY a.lemma,dfunc,grel,semfunc,c.conjtyp,c.descr INTO CURSOR coordinating_conjunctions_alpha_order_with_function', NULL, 75, 46, N'd', 5, 41, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'coordinating_conjunctions_organized_by_function                                 ', N'                    ', N'DFUNC     ', N'SELECT dfunc,grel,semfunc,a.lemma,c.conjtyp,c.descr,count(*) FROM gnt a,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND c.conjtyp$''KkCX'' AND dfunc>'' '' GROUP BY dfunc,grel,semfunc,a.lemma,c.conjtyp,c.descr INTO CURSOR coordinating_conjunctions_organized_by_function', NULL, 76, 46, N'd', 5, 41, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'correlate_adjcomp_with_acdfunc                                                  ', N'                    ', N'ACDFUNC   ', N'SELECT r.acdfunc,q.adjcomp,count(*),MIN(b.gntnum) from gnt a,gnt b,predtyp2 p,predtyp q,report r WHERE a.chiefpd=b.gntnum AND b.report=r.report AND a.predtyp2=p.predtyp2 AND p.predtyp=q.predtyp GROUP BY r.acdfunc,q.adjcomp into cursor correlate_adjcomp_with_acdfunc', NULL, 77, 71, N'd', 5, 10, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'correlate_negmorul_with_cnstnumpart_mv2                                         ', N'                    ', N'NEGMORUL  ', N'SELECT c.negmorul,c.cnstnum,c.cnstpart,d.mv2neg,count(*) from gnt a,cnstpart5 b,cnstpmast c,mv2neg5 d WHERE a.negptr>0 AND a.gntnum=b.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND c.negmorul>'' '' and a.gntnum=d.gntnum GROUP BY c.negmorul,c.cnstnum,c.cnstpart,d.mv2neg INTO CURSOR correlate_negmorul_with_cnstnumpart_mv2', NULL, 78, 52, N'd', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'correlate_second_aorist_in_ppart3_with_ppart6                                   ', N'                    ', N'TENS      ', N'SELECT b.secaor6,b.cjug,c.msvtyp,m.descr,count(*),count(distinct b.sslemma),MIN(b.msvstemiw+b.mslemma+b.ppmslemma),MAX(b.msvstemiw+b.mslemma+b.ppmslemma) FROM parsedinfl b,msvstemiw c,msvtyp m WHERE b.ppslemml=''L''  AND c.msvtyp=m.msvtyp AND b.msvstemiw=c.msvstemiw AND b.ppart=''6'' AND tens=''A'' GROUP BY b.secaor6,c.msvtyp,b.cjug,m.descr INTO CURSOR correlate_second_aorist_in_ppart3_with_ppart6', N'The conclusion is that every msmpl is first, second or third aorist if it tolerates aorists.
All second aorists in ppart3 have first aorist in ppart=6.
All second aorists in ppart6 have first aorist in ppart=3.
No verb has second aorist in both third and sixth principal part or in both aorists.


********old stuff below
morphological simplexes may have aorist ppart3 and ppart6 or both or neither
(This SQL includes future passive since the aorist passive builds on the same ppart stem.)

If ppart6 is second aorist6 then aorist3 is first aorist
If ppart6 is first aorist then aorist3 may be first, second or third aorist
12
11
21
31
SELECT a.sigmatic,b.cjug,count(*) from parsedinfl a INNER JOIN parsedinfl b ON a.mslemma=b.mslemma AND b.ppart=''3'' AND b.ppslemml=''L'' WHERE a.ppart=''6'' AND a.tens=''A'' AND a.ppslemml=''L'' GROUP BY a.sigmatic,b.cjug

Since second aorist may refer to ppart 3 or 6, and since if the one is second aorist then the other must be first aorist, the unqualified term SECOND AORIST is misleading and ambiguous. Since the term first aorist on ppart1 may also have a second on ppart6, the term FIRST AORIST is also misleading and ambiguous, at least on ppart 3.
On ppart3 AORIST3TYP is either first, second or third depending on msvstemiw. It is a termination attribute dependent on the three types of msvstemiw.cjug3. 
On ppart6 parsedinfl.SECAOR6 is a ptrunk (stem) attribute for ppart, not a termination attribute. For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 79, 25, N'd', 5, 12, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'corresp_view                                                                    ', N'CORRESP             ', N'          ', N'SELECT c.gntnum,a.kaigrp,a.distlhd,c.subgntnum,b.distldep,a.periodcmpl as complsen,b.periodcmpl as subperiodcmpl,c.prox,b.kairn,c.report,cj.asynd,cj.kaigrp as hdkaygrp FROM corresp c INNER JOIN gnt a ON a.gntnum=c.gntnum INNER JOIN gnt b ON b.gntnum=c.subgntnum LEFT OUTER JOIN conjunct cj ON b.gntnum=cj.gntnum ORDER BY c.subgntnum,c.gntnum INTO cursor corresp_view
', N'SELECT c.gntnum,a.kaigrp,a.distlhd,c.subgntnum,b.distldep,a.periodcmpl as complsen,b.periodcmpl as subperiodcmpl,;
	c.prox,b.kairn,c.report,cj.asynd,cj.kaigrp as hdkaygrp FROM corresp c INNER JOIN gnt a ON a.gntnum=c.gntnum ;
	INNER JOIN gnt b ON b.gntnum=c.subgntnum LEFT OUTER JOIN conjunct cj ON b.gntnum=cj.gntnum ORDER BY c.subgntnum,c.gntnum INTO cursor corresp_view

*Previous view SQL before 2021 when asynd was normalized and diversified.
SELECT c.gntnum,a.kaigrp,a.asynd,a.distlhd,c.subgntnum,b.distldep,b.asynd as subasynd,a.periodcmpl as complsen,b.periodcmpl as subperiodcmpl,iif(a.gntnum=b.hdptr,1,0) as prox,c.report FROM gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum INTO cursor corresp_view

corresp.dbf (produced by everse.prg to expand immediate proximal relations of hdptr to included distal relations) was reduced from 11 columns to 3, 17Dec09 in the normalization project to get rid of redundant denormalized columns.

Now everse.prg produces tempdbf4a.dbf (which is exactly the old correspond.dbf).
corresp.report could not be replaced in the view (even though it was not part of the UK) because it derived partly from transv.dbf (where relnum=1).

Somewhat similarly, corresp.prox could not be exactly reproduce in the view for prox=2,3. However, since prox, unlike report, is not a programmatic column used in constraints, it was eliminated from the new corresp.dbf

sql evidence:
the view without prox (and report derived directly from the child record).
SELECT c.gntnum,a.kaigrp,a.asynd,a.distlhd,c.subgntnum,b.distldep,b.asynd as subasynd,a.periodcmpl as complsen,b.periodcmpl as subperiodcmpl,b.report FROM gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND b.gntnum=c.subgntnum INTO cursor temp1

SELECT gntnum,kaigrp,asynd,distlhd,subgntnum,distldep,subasynd,complsen,subperiodcmpl,report FROM tempdbf4a UNION sele * from temp1 INTO CURSOR temp2

duplicate rows where the transval report in corresp does not match the original gnt.report for the distal dependent.
SELECT gntnum,subgntnum FROM temp2 GROUP BY gntnum,subgntnum HAVING count(*)>1
', 80, 47, N'v', 5, 250, N'P', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'dative_verbtype_correlation                                                     ', N'                    ', N'VERBTYPE  ', N'SELECT b.acfpair,b.grel,b.report,b.class,l.verbtype,count(*),MIN(b.gntnum) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.case=''D'' AND b.acfpair$''BV,OV'' AND NOT ''FRAG''$b.phras2 GROUP BY b.acfpair,b.grel,b.report,b.class,l.verbtype INTO CURSOR dative_verbtype_correlation', NULL, 81, 57, N'd', 5, 250, N'A', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'declension_by_class_distrib                                                     ', N'                    ', N'CLASS     ', N'SELECT p.decl,d.ddescr,p.class,c.classname,sum(p.cnt),count(distinct p.lemma),MIN(lemma),MAX(lemma) FROM parsedinfl p,class c,decl d WHERE p.decl=d.decl AND p.class=c.class AND p.decl>'' '' GROUP BY d.roword,p.decl,d.ddescr,c.roword,p.class,c.classname INTO CURSOR declension_by_class_distrib', N'declension is a family of subdeclensions.
subdeclension has one termination per parsing.
Most classes (A,J,O,o,p) have more than one declension/subdeclension per lexeme.
Nouns usually have only one declension/subdeclension, but  even they often have more than one.
SELECT lemma,lexart,lxclass,count(distinct subdecl) FROM parsedinfl WHERE subdecl>'' '' GROUP BY lemma,lexart,lxclass INTO CURSOR temp1
SELECT lxclass,dcnt_subdecl,count(*) FROM temp1 GROUP BY lxclass,dcnt_subdecl INTO CURSOR temp2

', 82, 13, N'd', 5, 25, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'declensions_per_participial_domain                                              ', N'PTCDOMAIN           ', N'ART       ', N'SELECT a.ptcdomain,p.descr as ptcdomain_name,a.subdecl3g,s.descr as declension,a.tens,MIN(a.voic),MAX(a.voic),COUNT(*),MIN(a.ptcmslemma),MAX(a.ptcmslemma),COUNT(distinct a.mslemma) FROM parsedinfl a,ptcdomain p,subdecl3g s WHERE a.subdecl3g=s.subdecl3g AND a.ptcdomain=p.ptcdomain AND a.class=''p'' GROUP BY p.roword,s.roword,a.ptcdomain,a.tens,a.subdecl3g,p.descr,s.descr into cursor declensions_per_participial_domain', NULL, 83, 53, N'd', 5, 11, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'deponent_verbtype_lemvoic_distrib                                               ', N'                    ', N'VOIC      ', N'SELECT v.verbtype1,l.lemvoic,l.verbtype,count(*),sum(l.cnt),v.descr,c.descr100 FROM lexemev l,verbtype v,codes c WHERE c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.lemvoic$''PMSa'' GROUP BY v.roword,v.verbtype1,l.verbtype,l.lemvoic,v.descr,c.descr100 INTO CURSOR deponent_verbtype_lemvoic_distrib', N'deponent is a subcategory/breakdown of lemvoic. Both are lemma deponent attributes.
SELECT v.verbtype1,l.lemvoic,l.deponent,count(*),MIN(l.lemma),MAX(l.lemma),sum(l.cnt),c.descr100,d.descr FROM lexemev l,verbtype v,codes c,deponent d WHERE l.deponent=d.deponent AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.lemvoic$''PMSa'' GROUP BY v.verbtype1,c.valord,l.lemvoic,l.deponent,c.descr100,d.descr INTO CURSOR deponent_verbtype_lemvoic_distrib2', 84, 17, N'd', 5, 39, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'determiner_view                                                                 ', N'                    ', N'DETERM    ', N'SELECT lxclass,determ,pronadj,predpos,count(*),MIN(lemma),MAX(lemma) FROM lexeme WHERE (determ>'' '' OR lxclass=''o'' OR NOT EMPTY(pronadj)) GROUP BY lxclass,determ,pronadj,predpos into cursor determiner_view', N'SELECT a.acfpair,l.determ,l.pronadj,l.predpos,count(*) FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND l.determ>'' '' GROUP BY a.acfpair,l.determ,l.pronadj,l.predpos INTO CURSOR acfpair_distrib_of_determinants
', 85, 13, N'd', 5, 11, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'dfunc_view                                                                      ', N'DFUNC               ', N'DFUNC     ', N'SELECT a.dfunc,a.dfuncnam,a.osc,LEFT(descr100,20) as systemname,a.cnt,a.pct from dfunc a,codes c WHERE a.funcsystem=c.code AND c.colnam=''FUNCSYSTEM'' ORDER BY a.roword into cursor dfunc_view', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 86, 46, N'v', 5, 5, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'disc_view_of_NT_discourse_sentences                                             ', N'                    ', N'DISCTYP   ', N'SELECT a.disctyp,a.disctyp2,b.*,d.descr from disc b,discstruhd a,disctyp2 d WHERE a.discstruhd=b.discstruhd and d.disctyp2=a.disctyp2 INTO CURSOR disc2
SELECT a.bkchapvers,a.word,a.report,a.gntnum,a.hdptr,d.discexpres as q1,d.disctyp2,d.descr,e.discexpres as q2,e.disctyp2 as disctyp3,e.descr as descr3,f.discexpres as q3,f.disctyp2 as disctyp4,f.descr as descr4,g.discexpres as q4,g.disctyp2 as disctyp5,g.descr as descr5 FROM gnt a LEFT OUTER JOIN disc2 d ON d.disclev=1 AND a.gntnum=d.gntnum LEFT OUTER JOIN disc2 e ON e.disclev=2 AND a.gntnum=e.gntnum LEFT OUTER JOIN disc2 f ON f.disclev=3 AND a.gntnum=f.gntnum LEFT OUTER JOIN disc2 g ON g.disclev=4 AND a.gntnum=g.gntnum ORDER BY a.rn INTO CURSOR disc_view_of_NT_discourse_sentences', NULL, 87, 85, N'p', 5, 157351, N'd', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'discourse_distrib                                                               ', N'DISCTYP2            ', N'DISCTYP2  ', N'SELECT d.disctyp,c.descr100,d.disctyp2,d.descr,d.cnt,d.pct FROM disctyp2 d,codes c WHERE c.code=d.disctyp AND c.colnam=''DISCTYP '' ORDER BY d.roword INTO CURSOR discourse_distrib', NULL, 88, 85, N'v', 10, 12, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'discourse_type_broken_by_grel_report                                            ', N'                    ', N'DISCTYP   ', N'SELECT a.disctyp,a.disctyp2,d.descr,b.grel,b.report,r.descr as reportname,count(*) FROM discstruhd a,gnt b,disctyp2 d,report r WHERE b.report=r.report AND a.disctyp2=d.disctyp2 AND b.gntnum=a.discstruhd group by a.disctyp,a.disctyp2,d.descr,b.grel,b.report,r.descr INTO CURSOR discourse_type_broken_by_grel_report', N'For a full display of discourse, including the whole context sentence, please run disc.prg
', 89, 85, N'd', 5, 37, N'd', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'distrib_acfpair_grel                                                            ', N'                    ', N'ACFPAIR   ', N'SELECT a.acfpair,a.grel,g.descr,count(*) FROM gnt a,grel g,acfpair f WHERE a.acfpair=f.acfpair AND a.grel=g.grel AND periodcmpl=''P'' GROUP BY f.roword,g.roword,a.acfpair,a.grel,g.descr INTO CURSOR distrib_acfpair_grel', N'SELECT a.acfpair,a.grel,g.descr,count(*) FROM gnt a,grel g WHERE a.grel=g.grel AND periodcmpl=1 GROUP BY g.roword,a.acfpair,a.grel,g.descr INTO CURSOR distrib_acfpair_grel
an interesting order variant
', 90, 69, N'd', 5, 89, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'distrib_by_dfunc_acfpair_grel                                                   ', N'                    ', N'DFUNC     ', N'SELECT d.dfuncnam as dfunc,count(*),ROUND(count(*)/426.41,0) as pct,r.descr as gramrel FROM gnt g,acfpair a,grel r,dfunc d WHERE g.dfunc=d.dfunc AND g.periodcmpl=''P'' AND g.grel=r.grel AND a.acfpair=g.acfpair AND g.dfunc>'' '' GROUP BY d.roword,g.dfunc,d.dfuncnam,a.roword,r.roword,g.acfpair,g.grel,a.descr,r.descr HAVING ROUND(count(*)/426.41,0)>0 INTO CURSOR distrib_by_dfunc_acfpair_grel', N'For a comprehensible view,
BROWSE LAST FOR pct>0
and shove aside 
SELECT d.dfuncnam as dfunc,count(*),ROUND(count(*)/426.41,0) as pct,r.descr as gramrel FROM gnt g,acfpair a,grel r,dfunc d WHERE g.dfunc=d.dfunc AND g.periodcmpl=''P'' AND g.grel=r.grel AND a.acfpair=g.acfpair AND g.dfunc>'' '' GROUP BY d.roword,g.dfunc,d.dfuncnam,a.roword,r.roword,g.acfpair,g.grel,a.descr,r.descr HAVING ROUND(count(*)/426.41,0)>0 INTO CURSOR distrib_by_dfunc_acfpair_grel
', 91, 46, N'd', 5, 27, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'distrib_lemma_termin_cjug_pars7                                                 ', N'                    ', N'CJUG      ', N'SELECT stdm,ppart,pars7,termin,MIN(cjug),MAX(cjug),count(distinct cjug),count(*),MIN(mword),MAX(mword) FROM PARSEDINFL WHERE LXCLASS=''V'' AND ''2''$lemmaid AND cjug<>''y'' GROUP BY ppart,PARS7,stdm,termin union SELECT stdm,ppart,pars7,termin,MIN(cjug),MAX(cjug),count(distinct cjug),count(*),MIN(mword),MAX(mword) FROM PARSEDINFL WHERE LXCLASS=''V'' AND ''2''$lemmaid AND cjug=''y'' GROUP BY ppart,PARS7,stdm,termin INTO CURSOR distrib_lemma_termin_cjug_pars7', N'





This distribution can be used to visually quality-check the lemma inflections that were manually added to parsedinfl (not actually occurring in the NT gnt: parsedinfl.stcntx=s).
Since the pars7, termin and cjug are/maybe added manually, there could be errors.
The patterns should be the same as with the standardized lemmas (that actually occur).

The number of distinct cjug per row should be 1 or 2. Anything bigger is an error.
Notice that APOKUEW has cjug=1 instesd of the expected cjug=e, deliberately because its inflections do not follow the lemma in ppart=1.

Order: principal part, pars7,termin
Selection (the set of 1 or 2 principal part cjug per lemma-termin per termin

SELECT stdm,ppart,pars7,termin,MIN(cjug),MAX(cjug),count(distinct cjug),count(*),MIN(mword),MAX(mword) ;
	FROM PARSEDINFL ;
	WHERE LXCLASS=''V'' AND ''2''$lemmaid AND cjug<>''y'' ;
	GROUP BY ppart,PARS7,stdm,termin 
union SELECT stdm,ppart,pars7,termin,MIN(cjug),MAX(cjug),count(distinct cjug),count(*),MIN(mword),MAX(mword) ;
	FROM PARSEDINFL ;
	WHERE LXCLASS=''V'' AND ''2''$lemmaid AND cjug=''y'' ;
	GROUP BY ppart,PARS7,stdm,termin ;
	INTO CURSOR distrib_lemma_termin_cjug_pars7For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 92, 14, N'd', 5, 26, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'distrib_lxcat_by_dfunc                                                          ', N'                    ', N'DFUNC     ', N'SELECT d.dfunc,d.dfuncnam,a.lxcat,l.lxcatname,count(*),ROUND(count(*)/433.94,0) as pct,MIN(a.lemma),MAX(a.lemma),count(distinct a.lemma) FROM gnt a,lxcat l,dfunc d WHERE a.dfunc=d.dfunc AND a.lxcat=l.lxcat AND periodcmpl=''P'' GROUP BY d.roword,l.roword,a.lxcat,l.lxcatname,d.dfunc,d.dfuncnam HAVING count(*)/433.94>.4 INTO CURSOR distrib_lxcat_by_dfunc', NULL, 93, 46, N'd', 5, 14, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'distrib_of_lexical_category_of_syntagma_head                                    ', N'                    ', N'LXCAT     ', N'SELECT c.lxcat,c.lxcatname,count(*),ROUND(count(*)/207.14,0) as pct,c.catstrunam,c.osc,o.oscname from gnt a,lxcat c, osc o WHERE a.periodcmpl=''P'' AND a.gntnum in (sele hdptr FROM gnt) AND a.lxcat=c.lxcat AND c.osc=o.osc GROUP BY c.roword,c.lxcat,c.lxcatname,c.catstrunam,c.osc,o.oscname INTO CURSOR distrib_of_lexical_category_of_syntagma_head', N'viewid=187 is the same six lexical categories as viewid=188 except that 188 is all occurrences in the NT while this is only for syntagma heads in completed periods.
Therefore the distribution of lexical categories is radiclly different, since the majority of verbs are heads while almost no articles or conjunctions are.
', 94, 13, N'd', 5, 6, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'distrib_of_wstyp_by_report_lxcat                                                ', N'                    ', N'REPORT    ', N'SELECT b.dfunc,b.grel,b.acfpair,a.lxcat,b.report,r.descr,count(*),MIN(b.lemma),MAX(b.lemma),count(distinct b.lemma)FROM gnt a,gnt b,report r WHERE r.report=b.report AND a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.grel>'' '' AND b.lemma in (sele lemma FROM lexeme WHERE wstyp=''W'') GROUP BY b.dfunc,b.grel,b.acfpair,a.lxcat,b.report,r.descr into cursor distrib_of_wstyp_by_report_lxcat', N'There are 12 lexeme that are WS-type (lexeme.wstyp=W)

They have 19 reports (19 constructions) that fall in four kinds:
1. conjunctive (SCONJ) 42%
2. adjectival (WSCJ) 2%
3. adverbial with WS complement (WSC) 31%
4. adverbial without WS complement WST 25%
	where the apparent complement already has a natural grammatical relation
	and the WS adds a semantic nuance (about, asif) and modifies the apparent complement
	and the WS word is terminal (transparent to the syntax).', 95, 42, N'd', 5, 19, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'dualuk_view                                                                     ', N'DUALUK              ', N'          ', N'SELECT a.filnam,a.colnam,c.uk1ukcoln,b.filnam as pfilnam,b.ukcols,b.ukwhere,c.uk1uk,c.uk1dualuk from ukcolnam a,uk b,dualuk c WHERE a.uk1ukcoln=c.uk1ukcoln AND c.uk1uk=b.uk1uk INTO CURSOR dualuk_view', N'There is no pfilnam in dualuk.dbf. There two UK but they are both on the same single table.
This view adds nothing to the basic dualuk.dbf

', 96, 89, N'v', 5, 266, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'dusc_view                                                                       ', N'DUSC                ', N'          ', N'SELECT a.dusc,a.descr,a.lxcat,c.lxcatname,d.osc,a.dfunc,d.dfuncnam,a.usctyp,e.descr as ustypnam,a.cnt,a.pct FROM dusc a,lxcat c,dfunc d,usctyp e WHERE a.lxcat=c.lxcat AND a.dfunc=d.dfunc AND a.usctyp=e.usctyp ORDER BY a.roword INTO CURSOR dusc_view', NULL, 97, 58, N'v', 5, 23, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'dustyp_ptc                                                                      ', N'                    ', N'USCTYP    ', N'SELECT usctyp,ROUND(sum(cnt)/386.24,0) as ptc FROM dusc GROUP BY usctyp INTO CURSOR dustyp_ptc', NULL, 98, 58, N'd', 5, 5, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'eight_except_unless_reports                                                     ', N'GNT                 ', N'REPORT    ', N'SELECT hclass,* FROM gnt WHERE (report=''CEB'' OR report=''EXC'' OR semfunc$''EXCP ,UNLES'') AND class=''C'' ORDER BY report,hclass INTO CURSOR eight_except_unless_reports', NULL, 99, 42, N'v', 5, 45, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'elliptical_supply_percent_by_morphological_class                                ', N'                    ', N'CLASS     ', N'SELECT c.class,c.classname,count(*),ROUND(count(*)/7.88,1) as pct FROM gnt a,class c WHERE a.class=c.class AND a.periodcmpl=''P'' AND a.ellips>'' '' AND a.tgntnum=0 GROUP BY c.roword,c.class,c.classname INTO CURSOR elliptical_supply_percent_by_morphological_class', NULL, 100, 13, N'd', 15, 11, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'epithets_and_synonyms                                                           ', N'                    ', N'DPHRASE   ', N'SELECT a.lemma,a.dphrase,b.lemma as epithet,a.cnt,a.refid,''synonym'' as type FROM refnam a,refnam b WHERE a.refid=b.refid AND a.refid=a.lemid AND b.refid<>b.lemid union SELECT o.lemma,r.dphrase,IIF(a.lemma=''APO '',PADR(''AP ARCJS '',26) ,IIF(a.lemma=''ERCOMAI'',PADR(''ERCOMENOS'',26),a.lemma)) as epithet,count(*),MAX(a.gntnum),''epithet'' as type from gnt a,gnt o,refnam r WHERE r.lemid=o.gntnum AND a.refrel$''EPITH,SUBJE'' AND a.osrcptr=o.gntnum GROUP BY o.lemma,r.dphrase,a.lemma INTO CURSOR epithets_and_synonyms', NULL, 101, 84, N'u', 5, 102, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'fgclass_distrib                                                                 ', N'                    ', N'CLASS     ', N'SELECT a.fgclass,i.fgclassnam,b.lxcat,g.lxcatname,j.m4class,j.descr as h4classname,d.nomclass,f.nomclasnam,g.osc,u.oscname,f.openclose, i.pronominal,sum(a.cnt),sum(a.pct) FROM class a,lxclass b,gramclas c,tclass d,nomclass f,lxcat g, thraxclass h, osc u,fgclass i,m4class j WHERE h.m4class=j.m4class AND a.fgclass=i.fgclass AND c.tclass=d.tclass and d.nomclass=f.nomclass AND h.thraxclass=a.thraxclass AND u.osc=g.osc AND b.lxcat=g.lxcat AND a.lxclass=b.lxclass and b.gramclas=c.gramclas GROUP BY i.roword,a.fgclass,i.fgclassnam,b.lxcat,g.lxcatname,j.m4class,j.descr,d.nomclass,f.nomclasnam,g.osc,u.oscname,h.m4class,f.openclose,i.pronominal INTO CURSOR fgclass_distrib', NULL, 102, 13, N'd', 5, 10, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'filordtyp_distrib                                                               ', N'                    ', N'FILORDTYP ', N'SELECT f.filordtyp,c.vvtype,f.dens,COUNT(*),u.basicuk,MIN(c.filnam+c.colnam),MAX(c.filnam+c.filnam),y.descr FROM filnam f INNER JOIN fcolnam c ON c.colnam<>''ROWORD'' AND f.filnam=c.filnam AND f.filordcol=c.colnam LEFT OUTER JOIN filordtyp y ON y.filordtyp=f.filordtyp LEFT OUTER JOIN ukcolnam u ON u.filnam=c.filnam AND u.colnam=c.colnam GROUP BY y.roword,f.filordtyp,c.vvtype,f.dens,u.basicuk,y.descr INTO CURSOR filordtyp_distrib', N'SELECT f.filordtyp,c.vvtype,f.dens,COUNT(*),u.basicuk,MIN(c.filnam+c.colnam),MAX(c.filnam+c.filnam),y.descr FROM filnam f ;
	INNER JOIN fcolnam c ON c.colnam<>''ROWORD'' AND f.filnam=c.filnam AND f.filordcol=c.colnam  ;
	LEFT OUTER JOIN filordtyp y ON y.filordtyp=f.filordtyp;
	LEFT OUTER JOIN ukcolnam u ON u.filnam=c.filnam AND u.colnam=c.colnam GROUP BY y.roword,f.filordtyp,c.vvtype,f.dens,u.basicuk,y.descr;
	INTO CURSOR filordtyp_distrib
', 103, 91, N'd', 5, 20, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'finite_report_distrib                                                           ', N'                    ', N'REPORT    ', N'SELECT rephfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''f''  AND periodcmpl=''P'' GROUP BY rephfunc,acfpair,grel,report INTO CURSOR finite_report_distrib', NULL, 104, 42, N'd', 5, 60, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'five_use_comparison_attribute_synopsis                                          ', N'USCATTR5_SYNOPSIS   ', N'          ', N'SELECT a.*,b.lxcatname,d.dfuncnam,e.rephfuncnam,h.descr as dhcfuncnam from  uscattr5_synopsis a LEFT OUTER JOIN lxcat b ON a.lxcat=b.lxcat LEFT OUTER JOIN dfunc d ON a.dfunc=d.dfunc LEFT OUTER JOIN rephfunc e ON e.rephfunc=a.rephfunc LEFT OUTER JOIN dhcfunc h ON a.dhcfunc=h.dhcfunc INTO CURSOR five_use_comparison_attribute_synopsis                                          ', NULL, 105, 58, N'v', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'fragment_type_distrib                                                           ', N'                    ', N'REPORT    ', N'*SELECT ''depend'' as inddep,a.phras2,a.report,a.claustyp,a.class,cl.classname,a.mclauftyp,c.descr100 as fragtyp,count(*) FROM gnt a,codes c, class cl WHERE cl.class=a.class AND c.code=a.mclauftyp AND c.colnam=''MCLAUFTYP'' AND ''FRAG''$a.report+a.phras2 AND a.hdptr>0 GROUP BY a.phras2,a.report,a.claustyp,a.class,a.mclauftyp,c.descr100,cl.classname;
	UNION SELECT ''indep '' as inddep,a.phras2,a.report,a.claustyp,a.class,cl.classname,a.mclauftyp,c.descr100 as fragtyp,count(*) FROM gnt a, codes c,class cl WHERE cl.class=a.class AND c.code=a.mclauftyp AND c.colnam=''MCLAUFTYP'' AND ''FRAG''$a.report+a.phras2 AND a.hdptr=0 GROUP BY a.phras2,a.report,a.claustyp,a.class,a.mclauftyp,c.descr100,cl.classname INTO CURSOR fragment_type_distrib
', N'Fragments are the equivalent of main clauses that are not main clauses. They are either independent structures (hdptr=0 and report=ISCLA or phras2=IFRAG) or dependent discourse structures (hdptr>0 and report=DD, SUBJD or TCLEFT and phras2=FRAG). They all require main clause or fragment type to be filled out (declarative, interrogative, exclamatory).

Any independent structure that is not finite and not main is a fragment. There is one participle, no infinitives and a couple subordinator clauses (no other kind of subordinate clause), but the majority are non-verbs. Independent fragments are titles, salutations or extended discourse. Nominal (verbless) and elliptical clauses are not fragments; the verb is supplied. Some NT sentences are participial. These are normally considered nominal clauses, and the finite periphrastic helping verb EIMI is supplied. Some imperative type sentences are actually infinitives; the verb DEI is supplied for these to make them main clauses. Independent fragments are sentence fragments.

There are no indirect discourse fragments since they do not require main clauses.

Any dependent direct discourse structure (report=DD or report=SUBJD) is a dependent fragment if it is not main finite. However SUBJD is considered indirect if the subject is an infinitive; so it is not a fragment. Most dependent discourse fragments are non-verbs, but one is a subordinator clause.
(SELECT gnt
BROWSE LAST FOR report=''SUBJD'')
Any dependent marked by the quote article (report=AQ) is a direct discourse fragment. Besides DD and SUBJD, this includes TCLFT.

All independent fragments are units, but no dependent fragments are units; independent fragments are part of the unit of their verb matrix.
Call complements are considered direct discourse (filnam=DISC) but are not marked as fragments in phras2.
The distinction between the quote article (marks a fragment) and call complements (not fragment) is somewhat gray but at least it is objective.



SELECT a.bkchapvers,iif(a.hdptr=0,''indep '',''depend'' )as inddep,a.phras2,a.report,a.claustyp,a.class,cl.classname,a.mclauftyp,c.descr100 as fragtyp FROM gnt a,codes c, class cl WHERE cl.class=a.class AND c.code=a.mclauftyp AND c.colnam=''MCLAUFTYP'' AND ''FRAG''$a.report+a.phras2 order by a.gntnum2
', 106, 42, N'u', 30, 246, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'fragments_by_verse                                                              ', N'                    ', N'MCLAUFTYP ', N'SELECT a.bkchapvers,a.word,a.report,a.senp,iif(a.hdptr=0,''indep '',''depend'' )as inddep,a.phras2,a.claustyp,a.class,cl.classname,a.mclauftyp,c.descr100 as fragtyp FROM gnt a,codes c, class cl WHERE cl.class=a.class AND c.code=a.mclauftyp AND c.colnam=''MCLAUFTYP'' AND ''FRAG''$a.report+a.phras2 order by a.gntnum2 into cursor fragments_by_verse', NULL, 107, 81, N'v', 5, 250, N'P', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'generic_pronoun_report_distrib                                                  ', N'                    ', N'REPORT    ', N'SELECT r.adjtyp,a.rephfunc,a.acfpair,a.grel,a.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''o''  AND a.periodcmpl=''P'' GROUP BY r.adjtyp,a.rephfunc,a.acfpair,a.grel,a.report INTO CURSOR generic_pronoun_report_distrib', NULL, 108, 42, N'd', 5, 66, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'gntgc_class_lemma_changes_from_gramcord                                         ', N'GRAMCORD_CHANG      ', N'CLASS     ', N'SELECT b.lxclass,b.lemma,a.gramclas1,a.lemma1,COUNT(*) FROM gnt b,gc2 a WHERE NOT EMPTY(lemma1) AND a.lemma1<>b.lemma AND a.seq=b.seq GROUP BY b.lxclass,b.lemma,a.gramclas1,a.lemma1 INTO CURSOR gntgc_class_lemma_changes_from_gramcord', NULL, 109, 13, N'd', 5, 134, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'gramclas_view                                                                   ', N'GRAMCLAS            ', N'          ', N'SELECT a.gramclas,a.gclassname,b.nomclass,c.nomclasnam,c.openclose,c.inflected,a.tclass,c.osc FROM gramclas a,tclass b,nomclass c WHERE a.tclass=b.tclass and b.nomclass=c.nomclass INTO CURSOR gramclas_view ORDER BY a.roword', NULL, 110, 13, N'v', 5, 250, N'A', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'gramcord_accent_changes                                                         ', N'GRAMCORD_CHANG      ', N'          ', N'SELECT a.gntnum,a.ntword,b.word,b.gcacc,b.gcaccpos,b.fgacc1,b.cap,b.gcelision,b.diaerpos,b.* FROM gnt a,gc2 b,infl i WHERE a.ntword=i.mword AND a.seq=b.seq AND a.gntnum<200000 AND (SUBSTR(a.ntword,21,1)<>b.fgacc1 OR SUBSTR(a.ntword,22,1)<>b.gcaccpos OR SUBSTR(a.ntword,23,1)<>b.cap OR SUBSTR(a.ntword,24,1)<>b.gcaccpos2 OR a.ntword<>ALLTRIM(b.word)) AND EMPTY(crasis)  AND b.word<>''(CRASIS)''  INTO CURSOR gramcord_accent_changes', N'Most of these accent changes by GNT GC from Gramcord are merely changes back and forth from grave to accute or vice versa due to the addition or deletion of a comma by the editors between NA27 and NA27 revised. However, the change of APODIDOUN in RV22: 2 from perispomenon (TRS and NA before NA27rev) to oxytone (NA27rev).
This change is controversial. All accented ultima OUN in GNT are perispomemon because they are considered a kind of contract (this includes future liquid stems). No other accented ultima OUN is oxytone. The traditional perispomenon has a kind of absolute consistency.
However, APODIDOUN (neuter nominative) is the only non-contract OUN participle, so in some ways it is in a category by itself and cannot be exactly compared to the other OUN participles or other accented OUN inflections. DIDOUN does not occur in GNT in any other participial inflection with or without a prefix to compare to in TRS.
However, in the old and new system, DIDOUS (nominative masculine) is oxytone, not perispomenon, even though it appears contract. This is the reason that NA27rev changed it to oxytone (to be consistent with the masculine nominative participle of that simplex family of verbs and that conjugation/declension. I approve of the change. If DIDOUS is not counted as contract for accent purposes, DIDOUN should not be so counted either, (even though they are actually a kind of contract). GNOUS is oxytone, not counted as contract in nominative for accent purposes.

There are 37 diacritical changes, a few breathers but mostly grave-acute chanes as the punctuation editing changed between the edition received from Gramcord and the revised 27th edition.
Contract OUN is always perispomenon (and liquid stem like KRINWN), but so is nominative contract WN, whereas noncontract WN is always oxytone (except the liquid stem).
SELECT i.cacctyp,p.cjug,COUNT(*),MIN(p.mword+p.mlemma),MAX(p.mword+p.mlemma) FROM parsedinfl p,infl i WHERE i.mword=p.mword AND p.voic+p.numb+p.gend+p.case+p.mood=''ASMNP'' AND i.cacctyp$''PO'' GROUP BY p.cjug,i.cacctyp
SELECT i.cacctyp,p.cjug,COUNT(*),MIN(p.mword+p.mlemma),MAX(p.mword+p.mlemma) FROM parsedinfl p,infl i WHERE i.mword=p.mword AND p.voic+p.numb+p.gend+p.case+p.mood=''ASNNP'' AND i.cacctyp$''PO'' GROUP BY p.cjug,i.cacctyp

10Nov23 The NU appears to have the same perispomenon accent as the GRAMCORD. 
Apparently I was the one who made the accent change from NU, mistakenly to acute (a change to grave would have been regular).
I think the proper change would be to make the lemma APODIDOW.
SELECT a.gntnum,a.ntword,b.word,b.gcacc,b.gcaccpos,b.fgacc1,b.cap,b.gcelision,b.diaerpos,b.* FROM gnt a,gc2 b,infl i WHERE a.ntword=i.mword AND a.seq=b.seq ;
	AND a.gntnum<200000 AND (SUBSTR(a.ntword,21,1)<>b.fgacc1 OR SUBSTR(a.ntword,22,1)<>b.gcaccpos OR SUBSTR(a.ntword,23,1)<>b.cap OR SUBSTR(a.ntword,24,1)<>b.gcaccpos2 OR a.ntword<>ALLTRIM(b.word))  ;
	AND EMPTY(crasis)  AND b.word<>''(CRASIS)''  INTO CURSOR gramcord_accent_changes



', 111, 30, N'd', 5, 37, N'A', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'gramcord_chang_view                                                             ', N'GRAMCORD_CHANG      ', N'          ', N'SELECT a.bkchapvers,a.gntnum,b.seq,g.gcchang,c.descr100 as chfield,a.ntword,a.lemma,b.lemma1,a.class,b.gramclas1, a.pars7,b.pars71,g.comment as chjustif,g.errororig FROM gramcord_chang g,gnt a,gc2 b,codes c WHERE g.gntnum=a.gntnum AND a.seq=b.seq AND g.gcchang=c.code AND c.colnam=''GCCHANG'' into cursor gramcord_change_view', NULL, 112, 30, N'v', 5, 9814, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'gramcord_change_distrib                                                         ', N'GRAMCORD_CHANG      ', N'          ', N'SELECT g.gcchang,c.descr100,a.gramclas1,b.class,a.lemma1,b.lemma,count(*) FROM gnt b,gc2 a,gramcord_chang g,codes c WHERE c.colnam=''GCCHANG'' AND g.gcchang=c.code AND a.seq=b.seq AND b.gntnum=g.gntnum GROUP BY g.gcchang,c.descr100,a.gramclas1,b.class,a.lemma1,b.lemma INTO CURSOR gramcord_change_distrib', NULL, 113, 30, N'd', 5, 443, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'gramcord_pronoun_types                                                          ', N'GRAMCORD_CHANG      ', N'PRONTYP   ', N'SELECT g.prontyp1,c.descr100,g.prontyp2,d.descr100,count(*),g.lemma1 FROM gc2 g,codes c,codes d WHERE g.prontyp2=d.code AND d.colnam=''PRONTYP2'' AND g.prontyp1=c.code AND c.colnam=''PRONTYP1'' AND g.gramclas1=''O'' GROUP BY c.valord,g.prontyp1,c.descr100,g.prontyp2,d.descr100,g.lemma1 into cursor gramcord_pronoun_types', NULL, 114, 28, N'd', 5, 47, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'grandville_sharp                                                                ', N'                    ', N'PPTO      ', N'SELECT a.kaigrp,a.bkchapvers,a.senp,a.osrcptr,a.osrc,MIN(a.gntnum),MAX(a.gntnum),MAX(b.ppto),MIN(a.lemma),MAX(a.lemma) FROM gnt a,gnt b WHERE a.osrcptr=b.gntnum AND a.kaigrp>0 AND a.osrcptr>9 AND a.refrel<>''SUBJ'' AND NOT b.ppto$''iop'' AND a.kaigrp<>121766 GROUP BY a.kaigrp,a.osrcptr,a.osrc,a.bkchapvers,a.senp HAVING count(*)>1 AND count(distinct a.lemma)>1 INTO CURSOR grandville_sharp', NULL, 115, 84, N'd', 5, 22, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'grandville_sharp2                                                               ', N'                    ', N'PPTO      ', N'SELECT b.ppto,c.ppto,c.word,b.* from gnt a,gnt b,gnt c WHERE a.class=''A'' AND a.acfpair=''Js'' AND NOT EMPTY(a.distldep) AND b.gntnum=a.hdptr AND b.kaigrp>0 AND b.dfunc=''S'' AND SUBSTR(b.lemma,23,1)<>''U'' AND b.ppto$''pd''  AND c.kaigrp=b.kaigrp AND c.lemma<>b.lemma AND c.dfunc=''S'' INTO CURSOR grandville_sharp2', NULL, 116, 84, N'v', 5, 15, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'grel_by_dchfunc_distrib                                                         ', N'                    ', N'DFUNC     ', N'SELECT a.dfunc,r.rephfunc,a.acfpair,r.grel1,a.grel,g.roword,g.descr,count(*) FROM gnt a,report r,grel g WHERE a.periodcmpl=''P'' AND a.grel=g.grel AND a.report=r.report GROUP BY g.roword,a.dfunc,r.rephfunc,a.acfpair,r.grel1,a.grel,g.descr into cursor grel_by_rephfunc_distrib', NULL, 117, 46, N'd', 5, 89, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'grels_per_articular_phrase_modifier_type_position                               ', N'                    ', N'ART       ', N'SELECT a.aphmpos,a.aphmtyppos,a.descr as modifier,b.acfpair,b.grel,b.ord,gr.descr as greldescr,COUNT(*) FROM aphmtyppos a,report b,gnt g,gnt h,gnt r,grel gr WHERE b.grel=gr.grel AND h.gntnum=g.hdptr AND h.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''Js'' AND g.report=b.report AND a.aphmtyppos=b.aphmtyppos GROUP BY a.roword,gr.roword,a.aphmpos,a.aphmtyppos,a.descr,b.acfpair,b.grel,b.ord,gr.descr INTO CURSOR grels_per_articular_phrase_modifier_type_position', NULL, 118, 53, N'd', 10, 18, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'hcfuncset_view                                                                  ', N'HCFUNCSET           ', N'HCFUNCSET ', N'SELECT h.cnt,h.pct,h.hcfuncset,h.dhcfunc,h.nhcfunc,h.descr,h.usctyp,u.descr from hcfuncset h, usctyp u WHERE h.usctyp=u.usctyp INTO CURSOR hcfuncset_view', NULL, 119, 60, N'v', 5, 19, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'hcusc_view                                                                      ', N'HCUSC               ', N'          ', N'SELECT a.hcusc,a.descr,a.lxcat,c.lxcatname,c.osc,a.hcfuncset,a.usctyp,e.descr,a.cnt,a.pct FROM hcusc a,lxcat c,dhcfunc d,usctyp e WHERE a.lxcat=c.lxcat AND a.dhcfunc=d.dhcfunc AND a.usctyp=e.usctyp ORDER BY a.roword,d.roword INTO CURSOR hus_view', N'*counted from the head perspective, not the dependent perspective
(syntagma only double counted if two different kinds of head component function)
SELECT hus,count(distinct hdptr) as cnt,descr,hustyp FROM gnt a,hus b WHERE NOT a.hfunc$'' Fi'' AND periodcmpl=1 AND a.hfunc=b.hfunc AND a.hlxcat=b.lxcat GROUP BY b.roword,hus,descr,hustyp INTO CURSOR hus_view2
', 120, 58, N'v', 5, 32, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'hgrel_view                                                                      ', N'HGREL               ', N'          ', N'SELECT a.hgrel,a.grel,a.descr as hgrelnam,f.ac,LEFT(g.descr100,16) as acnam,b.acdfunc,f.descr, c.dfunc,d.dfuncnam,c.rephfunc,h.rephfuncnam,a.cnt from hgrel a,acfpair b,fpair c,dfunc d,rephfunc h,acdfunc f,codes g WHERE a.acfpair=b.acfpair AND b.fpair=c.fpair AND c.dfunc=d.dfunc AND c.rephfunc=h.rephfunc AND b.acfpair=f.acdfunc AND g.code=f.ac AND g.colnam=''AC '' ORDER BY a.roword3 INTO CURSOR hgrel_view', NULL, 121, 42, N'v', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'hierpair_view                                                                   ', N'HIERPAIR            ', N'          ', N'SELECT a.bkchapvers,a.gntnum,a.is,a.unit,a.rank,a.mvlev,a.gntnum2,a.hdptr,b.word,b.gntnum as subgntnum,b.gntnum2 as subgntnum2, b.rank as subrank,b.mvlev as sublev,b.unit as subunit,IIF(h.relrank>1,'' '',IIF(h.relrank=1,b.intimlev,''H'')) as intimlev, h.relrank,h.strucrn,s.hier, iif(h.gntnum=h.subgntnum,'' '',b.intimlev) as intimlev2 FROM gnt a,gnt b,hierpair h,strucstats s WHERE a.gntnum=h.gntnum AND b.gntnum=h.subgntnum AND a.gntnum=s.gntnum into cursor hierpair_view order by a.gntnum2,b.gntnum2', N'SELECT a.bkchapvers,a.gntnum,a.is,a.unit,a.rank,a.mvlev,a.gntnum2,a.hdptr,b.word,b.gntnum as subgntnum,b.gntnum2 as subgntnum2,;
	b.rank as subrank,b.mvlev as sublev,b.unit as subunit,IIF(h.relrank>1,'' '',IIF(h.relrank=1,b.intimlev,''H'')) as intimlev,;
	h.relrank,h.strucrn,s.hier, iif(h.gntnum=h.subgntnum,'' '',b.intimlev) as intimlev2 ;
	FROM gnt a,gnt b,hierpair h,strucstats s ;
	WHERE a.gntnum=h.gntnum AND b.gntnum=h.subgntnum AND a.gntnum2=s.gntnum2 ;
	into cursor hierpair_view order by a.gntnum2,b.gntnum2
', 122, 47, N'v', 5, 250, N'P', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'usctyp_ptc                                                                      ', N'                    ', N'USCTYP    ', N'SELECT usctyp,ROUND(sum(cnt)/386.24,0) as ptc FROM hcusc GROUP BY usctyp INTO CURSOR hcustyp_ptc', NULL, 123, 58, N'd', 5, 5, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'immediate_complementary_adjunct                                                 ', N'                    ', N'REPORT    ', N'SELECT acfpair,grel,report,semfunc,count(*),MIN(gntnum) FROM gnt WHERE NOT acfpair$''OV,Os,PV,RV,OP,Tb,TP'' AND gntnum in (sele gntnum FROM complementary WHERE complemtyp=''C'') GROUP BY acfpair,grel,report,semfunc INTO CURSOR immediate_complementary_adjunct', NULL, 124, 42, N'd', 5, 28, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'infin_by_grel                                                                   ', N'GNT                 ', N'          ', N'SELECT a.dfunc,a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/7.08,0) as pct,MIN(a.acfpair),MAX(a.acfpair) FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''n'' AND a.periodcmpl=''P''  GROUP BY g.roword,a.dfunc,a.grel,g.descr INTO CURSOR infin_by_grel', NULL, 125, 49, N'd', 5, 8, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'infin_report_distrib                                                            ', N'                    ', N'REPORT    ', N'SELECT rephfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''n''  AND periodcmpl=''P'' GROUP BY rephfunc,acfpair,grel,report INTO CURSOR infin_report_distrib', NULL, 126, 42, N'd', 5, 32, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'infinitive_per_mlemma                                                           ', N'                    ', N'PTCDOMAIN ', N'SELECT mlemma,count(*),ptcdomain,mword from parsedinfl WHERE class=''n'' AND stdm=''S'' GROUP BY mlemma,ptcdomain,mword INTO CURSOR infinitive_per_lemma', NULL, 127, 27, N'd', 5, 875, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'inflections_w_ambiguous_lexeme                                                  ', N'                    ', N'MLEMMA    ', N'SELECT mword,count(*),MIN(mlemma+mart),MAX(mlemma+mart) FROM parsedinfl WHERE cnt>0 HAVING count(distinct mlemma+mart)>1 GROUP BY mword INTO CURSOR inflections_w_ambiguous_lexeme', N'There are 17587 inflections (1Jan10)
57 (0.3%) are syntactic(ambiguous).
However, that 0.3% contains forms over 5% of the NT including AUTOS.
In a way, it seems that it would be better to fold the personal AUTOS in with the generic AUTOS as one class,
and eliminate most of the syntaxis rate. However, that is a mere trade-off. Giving AUTOS one class=o would cause the inversion rate to skyrocket. Most inversions would be from AUTOS. It would swamp the existing inversion rate.



SELECT DISTINCT iword,iprofil FROM inflection

SELECT DISTINCT iword,iprofil FROM inflection WHERE isyntmorph=''S''

**********old sql


SELECT b.iword,b.iprofil,b.lemma,b.lexart,b.parshdwd,count(*) FROM inflection a,gnt b WHERE a.isyntmorph=''S'' AND b.class>'' '' AND a.parshdwd=b.parshdwd AND a.lexart=b.lexart AND a.iword=b.iword AND a.iprofil=b.iprofil GROUP BY b.iword,b.iprofil,b.lemma,b.lexart,b.parshdwd 
', 128, 12, N'd', 5, 54, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'inherited_parentcolumn                                                          ', N'INHERITCOL          ', N'          ', N'SELECT DISTINCT b.cfilnam,a.pcolnam FROM pcfcolnam a INNER JOIN pcfcolnam b ON a.cfilnam=b.pfilnam AND a.pfilnam<>b.cfilnam LEFT OUTER JOIN pcfcolnam c ON a.pfilnam=c.pfilnam AND b.cfilnam=c.cfilnam LEFT OUTER JOIN fcolnam d ON b.cfilnam=d.filnam AND d.colnam=a.pcolnam WHERE ISNULL(c.pfilnam) AND ISNULL(d.colnam) INTO CURSOR inherited_parentcolumn                                                                              ', N'parentcolumns are columns that are inhereted from parent tables, but are not in the table itself.
There are probably a lot more ancestorcolnams.
The size of the distribution would be increased considerably by naming the parent table. This would show the chains. Then the sql could be expanded to include the grandparent column names.


sele b.colnam,a.* from pcfcolnam a inner join fcolnam b on a.pfilnam=b.filnam;
	inner join fcolnam c on a.cfilnam=c.filnam and b.colnam=c.colnam;
	left outer join pcfcolnam d on a.pfilnam=d.pfilnam and a.cfilnam=d.cfilnam and a.ccolnam=d.ccolnam;
	where isnul(d.pfilnam) into cursor temp67
	', 129, 100, N'v', 5, 0, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'intimlev_acdfunc_dependent_component_distrib                                    ', N'                    ', N'ACDFUNC   ', N'SELECT x.corelev,a.intimlev,x.descr,f.ac,r.acdfunc,f.descr,count(*) FROM gnt a,report r,intimlev x,acdfunc f WHERE a.report=r.report AND a.intimlev=x.intimlev AND hdptr>0 AND periodcmpl=''P'' AND r.acdfunc=f.acdfunc GROUP BY x.roword,x.corelev,a.intimlev,x.descr,f.ac,r.acdfunc,f.descr INTO CURSOR intimlev_acdfunc_dependent_component_distrib', NULL, 130, 71, N'd', 5, 250, N'P', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'kinds_of_absolute_accent_rules                                                  ', N'ACCRUL              ', N'          ', N'SELECT a1.accrul0,a0.descr,a.dfltreces,COUNT(*),SUM(a.inflcnt) as inflcnt,SUM(a.gntcnt) as gntcnt FROM accrul a,accrule a1,accrul0 a0 WHERE a1.accrule=a.accrule AND a1.accrul0=a0.accrul0 GROUP BY a1.accrul0,a.dfltreces,a0.descr INTO CURSOR kinds_of_absolute_accent_rules', NULL, 131, 115, N'd', 5, 22, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lemgov_opcase_distrib                                                           ', N'LEMGOV_OPCASE       ', N'          ', N'SELECT b.acfpair,b.grel,b.report,a.lemma,a.class,b.caseder,l.caseder,l.uk1lgovop,count(*),r.descr,l.distinctio from gnt a,gnt b,lemgov_opcase l,report r WHERE b.report=r.report AND b.acfpair=''OP'' AND a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.caseder=l.caseder GROUP BY r.roword3,b.acfpair,b.grel,b.report,a.lemma,a.class,b.caseder,l.caseder,l.uk1lgovop,r.descr,l.distinctio into cursor lemgov_opcase_distrib    
', NULL, 132, 12, N'd', 5, 117, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lemmas_requiring_or_licensing_adverbial_referencing                             ', N'                    ', N'REFADV    ', N'SELECT l.lemma,l.refadvsw,MIN(a.grel),MAX(a.grel),count(*),count(distinct a.grel) FROM lexeme l,gnt a WHERE l.refadvsw>''0'' AND a.lemma=l.lemma AND a.refadv>0 GROUP BY l.lemma,l.refadvsw INTO CURSOR lemmas_requiring_or_licensing_adverbial_referencing', NULL, 133, 70, N'd', 5, 4, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lemprofil_with_2_lexart                                                         ', N'LEXEME              ', N'          ', N'SELECT * from lexeme WHERE lemma in (SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1) ORDER BY lemma,lexart INTO CURSOR lemma_with_2_lexart', NULL, 134, 12, N'd', 5, 105, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lemrepsem_view                                                                  ', N'LEMREPSEM           ', N'          ', N'SELECT a.*,c.descr100 FROM lemrepsem a,codes c WHERE a.lrstyp=c.code AND c.colnam=''LRSTYP'' INTO CURSOR lemrepsem_view', NULL, 135, 55, N'v', 5, 1612, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lemvoic_distrib                                                                 ', N'                    ', N'VOIC      ', N'SELECT l.lemvoic,c.descr100,count(*),ROUND(count(*)/19.98, 0) as pct,sum(l.cnt),ROUND(sum(l.cnt)/289.23,0) as pct2,count(distinct lemma) FROM lexemev l,codes c WHERE c.code=l.lemvoic AND c.colnam=''LEMVOIC''  GROUP BY c.valord,l.lemvoic,c.descr100  into cursor lemvoic_distrib', NULL, 136, 17, N'd', 5, 12, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lexeme_view                                                                     ', N'LEXEME              ', N'          ', N'SELECT b.lxcat,a.* from lexeme a,lxclass b WHERE a.lxclass=b.lxclass INTO CURSOR lexeme_view ORDER BY a.lemma,a.lexart', NULL, 137, 12, N'v', 5, 6162, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lexemes_per_4_conjunctive_grel                                                  ', N'                    ', N'CONJTYP   ', N'SELECT a.grel,COUNT(*),a.lemma,l.conjtyp,c.descr,SUM(IIF(a.report=''QCONJ'',1,0)) as qconjcnt,ROUND(COUNT(*)/54.71,0) as pct,l.lxclass,l.lxmarkrtyp FROM gnt a,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND a.dfunc=''C'' AND a.periodcmpl=''P'' GROUP BY a.grel,a.lemma,l.conjtyp,c.descr,l.lxclass,l.lxmarkrtyp INTO CURSOR lexemes_per_4_conjunctive_grel', N'The four conjunctive grel are BOTH, K-coordinating, MCONJ-main, SCONJ-subordinator. 
There are 65 conjunctive lexemes (lexeme.conjtyp>'' '') and only 79 lexeme-grel breakdowns of the 65 per 4 major conjunctive categories.
Obviously the lexemes are highly correlated with function; otherwise there would by 65x3 plus BOTH instead of only 79 combos.

Conjtyp focuses mainly on the combinations of those 4 usages (plus qconj and adverbial) that the 65 may take.
Conjtyp groups similar lexemes into those major useage groups.

Although conjtyp is a lexical attribute that breaks down conjunctive potential of each potentially conjunctive lexeme, conjtyp is indirect and overinvested.
For a simpler, more straighforward, accurate picture of the lexical basis for the four main conjunctive functions,
	this direct correlation here between grel and lemma is simpler and more informative.
	
A glanse at this lexeme_grel correlation will tell as much as any conjtyp distribution except the adverbial usages of these 65 conjunctive lexemes.
Conjtyp is a lexical licensing attribute for conjunctives and  lxmarkertyp is not.
SELECT conjtyp,lxmarkrtyp,COUNT(*),MIN(lemma),MAX(lemma) FROM lexeme WHERE conjtyp>'' '' GROUP BY conjtyp,lxmarkrtyp

One of the strengths of conjtyp is that it differentiates between coordinating main and inferrential main in the outline, and no other attribute does that.

Here is the main two-level 6-category breakdown of conjunctives:
Main					coordinating/subordinating	conjunctive/adverbial
	coordinating		c								b
	inferrential			s								b
Subordinator	
	SCONJ			s								c
	QCONJ			s								c
Coordinating
	coordinating		c								c
	both				c								b
Notice the conceptual difficulty of this outline in that all the breakdowns are functional except the inferrential/coordinating main is pure lexical.	
	
And there is no easy way to produce this simple big picture outline by attributes.
The stumbling block is the coordinating/inferential divide on main conjunctives.
While conjtyp addresses that divide, it flubs the job by providing too much breakdown with 3 infderrential types.
SELECT SUM(IIF(l.conjtyp=''C'',1,0)) as coord,SUM(IIF(l.conjtyp=''C'',0,1)) as subord,COUNT(*) FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.grel=''MCONJ''

This grel-conjtyp correlation breaks conjunctives into 15 categories instead of 6
SELECT a.grel,l.conjtyp,COUNT(*),COUNT(distinct l.lemma),MIN(l.lemma),MAX(l.lemma) FROM gnt a,lexeme l WHERE a.lemma=l.lemma AND a.dfunc=''C'' AND periodcmpl=''P'' GROUP BY a.grel,l.conjtyp INTO CURSOR conjunctive_grel_conjtyp_correl

 	
', 138, 73, N'd', 5, 80, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lexemes_per_6_basic_conjunctives                                                ', N'                    ', N'CONJTYP   ', N'SELECT report as grel,''S'' as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE grel$''SCONJ'' AND periodcmpl=''P'' GROUP BY report,lemma UNION SELECT grel,IIF(grel=''S'',''S'',''C'') as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE grel$''BOTH ,K    '' AND periodcmpl=''P'' GROUP BY grel,lemma UNION SELECT grel,''C'' as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE periodcmpl=''P'' AND grel=''MCONJ'' AND lemma in (SELECT lemma FROM lexeme WHERE conjtyp$''CK'') GROUP BY grel,lemma UNION SELECT grel,''S'' as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE periodcmpl=''P'' AND grel=''MCONJ'' AND lemma in (SELECT lemma FROM lexeme WHERE NOT conjtyp$''CK'') GROUP BY grel,lemma INTO CURSOR lexemes_per_basic_6_conjunctives', N'SELECT report as grel,''S'' as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE grel$''SCONJ'' AND periodcmpl=''P'' GROUP BY report,lemma;
	UNION SELECT grel,IIF(grel=''S'',''S'',''C'') as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE grel$''BOTH ,K    '' AND periodcmpl=''P'' GROUP BY grel,lemma;
	UNION SELECT grel,''C'' as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE periodcmpl=''P'' AND grel=''MCONJ'' AND lemma in (SELECT lemma ;
		FROM lexeme WHERE conjtyp$''CK'') GROUP BY grel,lemma;
	UNION SELECT grel,''S'' as coord_subord,COUNT(*),ROUND(COUNT(*)/54.71,0) as pct,lemma FROM gnt WHERE periodcmpl=''P'' AND grel=''MCONJ'' AND lemma in (SELECT lemma ;
		FROM lexeme WHERE NOT conjtyp$''CK'') GROUP BY grel,lemma INTO CURSOR lexemes_per_basic_6_conjunctives


*here are 3 very good distributions to reverse explain conjtyp for basic conjunctives by lemma and grel2.
sele a.*,l.conjtyp,c.descr from lexemes_per_basic_6_conjunctives a,lexeme l,conjtyp c where a.lemma=l.lemma and l.conjtyp=c.conjtyp order by a.grel,c.roword,l.conjtyp,a.cnt desc,c.descr into cursor lexemes_with_conjtyp_per_basic_5_conjunctives

sele a.*,l.conjtyp,c.descr from lexemes_per_basic_6_conjunctives a,lexeme l,conjtyp c where a.lemma=l.lemma and l.conjtyp=c.conjtyp order by c.roword,a.grel,l.conjtyp,a.cnt desc,c.descr into cursor lexemes_per_basic_6_conjunctives_conjtyp_order

sele l.lemma,a.grel,a.cnt,a.pct,c.conjtyp,c.descr from lexemes_per_basic_6_conjunctives a,lexeme l,conjtyp c where a.lemma=l.lemma and l.conjtyp=c.conjtyp order by l.lemma,c.roword,a.grel,a.cnt desc,l.conjtyp,c.descr into cursor lexemes_per_basic_6_conjunctives_lemma_order
', 139, 73, N'u', 5, 80, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lexemes_per_basic_6_conjunctives_conjtyp_order                                  ', N'                    ', N'CONJTYP   ', N'sele a.coord_subord,l.conjtyp,c.descr,a.lemma,a.grel,a.cnt,a.pct,l.lxclass,lxmarkrtyp,LEFT(c2.descr100,70) as mdescr from lexemes_per_basic_6_conjunctives a,lexeme l,conjtyp c,codes c2 where c2.colnam=''LXMARKRTYP'' and l.lxmarkrtyp=c2.code and a.lemma=l.lemma and l.conjtyp=c.conjtyp order by c.roword,a.lemma,a.grel,l.conjtyp,a.cnt desc,c.descr,l.lxclass,l.lxmarkrtyp,c2.descr100 into cursor lexemes_per_basic_6_conjunctives_conjtyp_order', NULL, 140, 73, N'd', 70, 79, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lxcat_distrib                                                                   ', N'                    ', N'LXCAT     ', N'SELECT l.*,o.oscname from lxcat l,osc o WHERE l.osc=o.osc INTO CURSOR lxcat_distrib', NULL, 141, 13, N'v', 20, 6, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'lxclass_view                                                                    ', N'LXCLASS             ', N'CLASS     ', N'SELECT b.lxclass,b.lxclassnam,b.lxcat,g.lxcatname,b.gramclas,c.tclass, d.tclassname,d.nomclass,f.nomclasnam, g.osc,u.oscname,b.cnt,b.pct FROM lxclass b,gramclas c,tclass d,nomclass f,lxcat g, osc u WHERE c.tclass=d.tclass and d.nomclass=f.nomclass AND u.osc=g.osc AND b.lxcat=g.lxcat AND b.gramclas=c.gramclas INTO CURSOR lxclass_view ORDER BY b.roword', N'SELECT a.class,a.classname,a.lxclass,b.lxcat,g.lxcatname,g.inflected,b.gramclas,c.tclass,a.latclass,;
	a.thraxclass,d.nomclass,d.tclassname,f.nomclasnam,h.thclassnam,g.usctyp,u.usctypnam,a.cnt,a.pct ;
	FROM class a,lxclass b,gramclas c,tclass d,nomclass f,lxcat g, thraxclass h, usctyp u ;
	WHERE c.tclass=d.tclass and d.nomclass=f.nomclass AND h.thraxclass=a.thraxclass AND u.usctyp=g.usctyp;
	AND b.lxcat=g.lxcat AND a.lxclass=b.lxclass and b.gramclas=c.gramclas ;
	INTO CURSOR class_view ORDER BY a.roword', 142, 13, N'v', 5, 12, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'main_conjunctive_semfunc_lemma_distrib                                          ', N'GNT                 ', N'CONJTYP   ', N'SELECT l.conjtyp,c.descr,b.report,b.semfunc,b.lemma,count(*) FROM gnt a,gnt b,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND l.lemma=b.lemma AND b.dfunc=''C'' and NOT b.grel$''K    ,BOTH '' AND a.gntnum=b.hdptr and a.claustyp=''M'' GROUP BY l.conjtyp,c.descr,b.report,b.semfunc,b.lemma INTO CURSOR main_conjunctive_semfunc_lemma_distrib', N'Conjunctions are largely coordinating, subordinating and main clause.
Main conjunctions are either coording (same lexemes as above) or inferential (generally different lexemes from subordinating conjunctions=subordinators)

Main conjunctions relate their main clause back to a main clause in a previous sentence.
	(they should have octhanptr)
There are 17 main conjunction lemmas that are used in five ways (some in more than one way).
A.	coordinator (coordinating conjunction)
	1. cumulative (2)
	2. adverse (4)
	3. disjunctive (1)
B	inferential inferential that
	1. never serves as anything but a main conjunction 
	2. may also serve as an infinitival conjunction (1)
	3. may also serve as a participial conjunction (1)
	4. may also serve as a subordinator
	5. may also have other functions', 143, 73, N'd', 10, 23, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'mini_structyp                                                                   ', N'                    ', N'LXCAT     ', N'SELECT l.lxcat,c.lxcatname,l.acfpair,a.descr,count(*) from gnt l,lxcat c,acfpair a WHERE l.acfpair=a.acfpair AND l.lxcat=c.lxcat GROUP BY c.roword,a.roword,l.lxcat,l.acfpair,c.lxcatname,a.descr INTO CURSOR mini_lxstructyp
', N'BROWSE LAST FOR cnt>1000
Probably the first thing to classify when analyzing the GNT sentence is the set of  mini-structure types.
Here is a list of the 13 most common structures:

independent verbs

noun/pronoun subject
adjective/generic pronoun subject

noun/pronoun object of a verb
verb object of verb

noun/pronoun object of a preposition
adjective/generic pronoun OP

genitive or appositive
adjective/generic attributive

adverbial verb
PP modifying a verb adverbially
adverbial adverb

conjunction of a verb

', 144, 13, N'd', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'mlexemev_mscjug_verbtype                                                        ', N'MSMPL               ', N'MSCJUG    ', N'SELECT m.mslemma,m.mart,m.mlemma,s.mscjug,s.msvstemiw,v.* FROM mlexeme m,msmpl s,lexemev v WHERE m.lemma=v.lemma AND m.lexart=v.lexart AND m.mslemma=s.mslemma AND m.mart=s.mart ORDER BY v.lemma,v.lexart,m.mlemma INTO CURSOR mlexemev_mscjug_verbtype', N'This view is a simple extension of lexemev (with mlexeme breakdowns) with the mscjug and mscjug added. It is in lexeme.lemma order.
For example AFIJMI has two rows, AFIJMI and AFIW, with their corresponding mscjug and msvstemiw
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 145, 14, N'v', 5, 2122, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'mscjug_msvstemiw_presaordif86                                                   ', N'                    ', N'CJUG      ', N'SELECT p.mscjug,c.descr,p.msvstemiw,s.descr as stemtyp,p.presaordif,d.descr as dif,COUNT(distinct p.mlemma+p.mart) as mlemmacnt,SUM(p.cnt) as occur,MIN(p.mlemma),MAX(p.mlemma) FROM parsedinfl p,mscjug c,msvstemiw s,presaordif d WHERE p.presaordif=d.presaordif AND s.msvstemiw=p.msvstemiw AND c.mscjug=p.mscjug AND p.lxclass=''V'' GROUP BY c.roword,s.roword,d.roword,p.mscjug,c.descr,p.msvstemiw,p.presaordif,s.descr,d.descr INTO CURSOR mscjug_msvstemiw_presaordif86
', N'This is the cross reference of the three types of verb classification mscjug_msvstemiw_presaordif86

SELECT * FROM mscjug
*28
SELECT * FROM msvstemiw
*21
SELECT * FROM presaordif
*40
SELECT distinct mscjug,msvstemiw,presaordif FROM  parsedinfl WHERE lxclass=''V''
*86

SELECT p.mlemma,p.ppmslemma,p.mword,m.mscjug,m.descr,p.msvstemiw,p.presaordif,c.* FROM cjug c,parsedinfl p,mscjug m WHERE p.mscjug=m.mscjug AND c.cjug=p.cjug AND p.pplemml=''L'' AND m.miw=''M'' ORDER BY c.roword,p.ppmslemma,p.mword into cursor mipplemma
*291

', 146, 14, N'd', 5, 250, N'A', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'mslemma_per_mscjug                                                              ', N'                    ', N'CJUG      ', N'SELECT a.msvstemiw,a.mslemma,a.sslemma,l.descr,msvstemtyp,vssuffix,m.miw,m.descr,l.cjug1,l.cjug3 FROM parsedinfl a,msvstemiw l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.msvstemiw=l.msvstemiw AND a.mslemml=''L'' ORDER BY l.roword,a.mslemma,a.ppart INTO CURSOR mslemma_per_mscjug', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 147, 14, N'v', 5, 1021, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'msmpl_ppart                                                                     ', N'                    ', N'MSLEMMA   ', N'SELECT sslemma,mslemma,mart,ppart,ppmslemma,cjug,mscjug,msvstemiw,MAX(msvstemtyp) as msvstemtyp,MAX(ppstemtyp) as ppstemtyp,MAX(vssuffix) as vssuffix,sum(cnt+mstcnt) as cnt FROM parsedinfl WHERE lxclass=''V'' GROUP BY sslemma,mslemma,mart,ppart,cjug,ppmslemma,mscjug,msvstemiw INTO CURSOR msmpl_ppart', N'All ppmslemma (2 3rd principal part ppmslemma occur in two different sslemma: JLWSA in ALISKW and JLOW, JRGISA in ARGEW and ERGEW) 
This distribution shows the mslemma

This set of SQL''s below demonstrates that ppmslemma alone virtually determins sslemma,mslemma,mart,ppart
PPMSLEMMA only needs mart or mslemma only needs mart or sslemma or mslemma in 2 instances to discriminate.
Virtual UK=ppmslemma, UK=mslemma+ppart,  ppmslemma+mart, ppmslemma+sslemma, ppmslemma+mslemma
Conversely, this set of SQL''s demonstrates that ppmslemma is unique per mslemma,ppart

*SELECT mslemma,ppart,count(*) FROM msmpl_ppart GROUP BY mslemma,ppart HAVING count(*)>1
*SELECT ppmslemma,mart,count(*) FROM msmpl_ppart GROUP BY ppmslemma,mart HAVING count(*)>1
*SELECT ppmslemma,sslemma,count(*) FROM msmpl_ppart GROUP BY ppmslemma,sslemma HAVING count(*)>1
*SELECT ppmslemma,mslemma,count(*) FROM msmpl_ppart GROUP BY ppmslemma,mslemma HAVING count(*)>1

*SELECT ppmslemma,MAX(ppart),,min(ppart),count(*),MIN(sslemma),MAX(sslemma) FROM msmpl_ppart GROUP BY ppmslemma HAVING count(*)>1
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 148, 12, N'd', 5, 2465, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'msvstemiw_distrib                                                               ', N'                    ', N'MSVSTEMIW ', N'SELECT b.msvstemiw,b.descr,c.msvtyp,c.descr as msverbtyp,c.aoristtyp,c.sigmatic3,e.descr100,c.miw,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma) FROM parsedinfl a,msvstemiw b,msvtyp c,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=c.sigmatic3 AND a.msvstemiw=b.msvstemiw AND b.msvtyp=c.msvtyp GROUP BY b.roword,b.msvstemiw,c.msvtyp,c.aoristtyp,c.sigmatic3,b.descr,c.descr,e.descr100,c.miw INTO CURSOR msvstemiw_distrib', N'SELECT a.msvstemiw,l.descr,m.miw,m.msaoristyp,l.cjug1,l.cjug3,m.roottyp,count(*),sum(a.cnt),count(distinct a.mslemma),MIN(a.mslemma),MAX(a.mslemma) FROM parsedinfl a,msvstemiw l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.msvstemiw=l.msvstemiw AND a.lxclass=''V'' GROUP BY l.roword,a.msvstemiw,l.descr,m.roottyp,m.miw,m.msaoristyp,l.cjug1,l.cjug3 INTO CURSOR msvstemiw_distribFor overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 149, 16, N'd', 5, 21, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'msvstemiw_mscjug_distrib                                                        ', N'                    ', N'CJUG      ', N'SELECT a.msvstemiw,a.mscjug,l.descr,m.miw,m.aoristtyp,l.cjug1,l.cjug3,m.roottyp,count(*),sum(a.cnt),count(distinct a.mslemma),MIN(a.mslemma),MAX(a.mslemma) FROM parsedinfl a,msvstemiw l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.msvstemiw=l.msvstemiw AND a.lxclass=''V'' GROUP BY l.roword,a.msvstemiw,a.mscjug,l.descr,m.roottyp,m.miw,m.aoristtyp,l.cjug1,l.cjug3 INTO CURSOR msvstemiw_distrib', N'SELECT a.msvstemiw,a.mscjug,l.descr,m.roottyp,count(*),sum(a.cnt),count(distinct a.mslemma),MIN(a.mslemma),MAX(a.mslemma) FROM parsedinfl a,msvstemiw l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.msvstemiw=l.msvstemiw AND a.lxclass=''V'' GROUP BY l.roword,a.msvstemiw,a.mscjug,l.descr,m.roottyp INTO CURSOR msvstemiw_mscjug_distribFor overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 150, 14, N'd', 5, 47, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'msvstemiw_msvstemiw3_presaordif                                                 ', N'                    ', N'MSVSTEMIW ', N'SELECT a.msvstemiw,a.msvstemiw,a.presaordif,count(*),MIN(a.ppmslemma+ppmslemma3),l.descr from presaordifs a,presaordif b,msvstemiw l WHERE a.msvstemiw=l.msvstemiw AND a.presaordif=b.presaordif group BY l.roword,a.msvstemiw,a.msvstemiw3,a.presaordif,l.descr INTO CURSOR msvstemiw_msvstemiw3_presaordif', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 151, 16, N'd', 5, 75, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'msvstemiw_presaordif                                                            ', N'                    ', N'MSVSTEMIW ', N'SELECT a.msvstemiw,a.presaordif,count(*),MIN(a.ppmslemma+ppmslemma3),l.descr from presaordifs a,presaordif b,msvstemiw l WHERE a.msvstemiw=l.msvstemiw AND mslemma=mslemma3 AND a.presaordif=b.presaordif group BY l.roword,a.msvstemiw,a.presaordif,l.descr INTO CURSOR msvstemiw_presaordif', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 152, 16, N'd', 5, 47, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'msvstemiw_presaordif_per_msmpl                                                  ', N'                    ', N'MSVSTEMIW ', N'SELECT a.msvstemiw,l.descr,a.pstem3,p.descr100 as aordescr,a.pstem1,LEFT(c.descr100,80) as presdescr,count(*),count(distinct mslemma),MIN(mslemma),MAX(mslemma) FROM parsedinfl a,msvstemiw l,codes p,codes c WHERE c.colnam=''PSTEM1'' AND c.code=a.pstem1 AND a.pstem3=p.code and p.colnam=''PSTEM3'' AND a.msvstemiw=l.msvstemiw AND NOT EMPTY(a.pstem1) GROUP BY l.roword,a.msvstemiw,a.pstem3,a.pstem1,l.descr,p.descr100,c.descr100 INTO CURSOR msvstemiw_presaordif_per_msmpl', N'This msvstemiw-presaordif distribution per msmpl is a superset of the similar distrib (msvstemiw_presaordif ) which is also per msmpl but confined to msmpl in which both ppart1/3 occur, and which is therefore a subset of this one. Therefore, this one is better (more complete)

UK=msvstemiw-pstem3-pstem1For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.


*old sql before 22Jul18 when pstem3.dbf was changed to codes', 153, 16, N'd', 5, 59, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'negative_conjunctive_construction                                               ', N'                    ', N'NEGJUNCT  ', N'SELECT b.cnstnum,c.descr as negative_conjunctive_construction,a.acfpair,a.report,count(distinct kaigrp),a.negjunct,MIN(kaigrp),MAX(kaigrp),r.descr as reportname  from gnt a,cnstpart5 b, cnstmast c,report r where a.report=r.report AND b.cnstnum=c.cnstnum AND a.kaigrp>0 AND a.report<>''K'' AND a.report<>''BOTH'' AND a.gntnum=b.gntnum AND c.cnsttyp=''N'' GROUP BY b.cnstnum,c.descr,a.acfpair,a.report,a.negjunct,r.descr INTO cursor negative_conjunctive_construction', N'25Mar18 I do not immediately understand the scope of this view and it appears inferior to cnstoutlin.dbf
', 154, 52, N'd', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'negative_grel_by_dfunc_lxcat                                                    ', N'GNT                 ', N'NEGMO     ', N'SELECT dfunc,grel,COUNT(*),lxcat FROM gnt WHERE negmo>'' '' AND hdptr>0 GROUP BY dfunc,grel,lxcat INTO CURSOR negative_grel_by_dfunc_lxcat
', N'25Mar18 see sqlnum=1924
', 155, 52, N'd', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'negative_lemma_view2                                                            ', N'                    ', N'NEGMO     ', N'SELECT negmo,acfpair,lemma,lxclass,count(*) FROM gnt WHERE negmo>'' '' group BY negmo,acfpair,lxclass,lemma INTO CURSOR negative_lemma_view2', NULL, 156, 52, N'd', 5, 89, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'nonstandard_reason_distrib                                                      ', N'                    ', N'NSTREAS   ', N'SELECT p.stdm,p.nstreas,r.descr,count(*) from gnt a,parsedinfl p,nstreas r WHERE p.nstreas=r.nstreas AND a.ntword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma AND p.nstreas>'' '' GROUP BY r.roword,p.stdm,p.nstreas,r.descr into cursor nonstandard_reason_distrib', N'17Dec13
The discribution was originally called interesting_contextual_variants.
However, there are no interesting contextual variants. There are 12 kinds of contextual variants (see nstreas.stdm=C), and they are all ordinary.
SELECT a.*,b.descr from nstword a,nstreas b WHERE a.nstreas1=b.nstreas AND b.contextual=''N'' AND not nstreas1$''NS'' ORDER BY nstreas1 into cursor interesting_contextual_variants
Fixed up it would be
SELECT a.*,b.descr from nstwords a,nstreas b WHERE a.nstreas=b.nstreas AND b.stdm=''C'' AND not a.nstreas$''NS'' ORDER BY a.nstreas into cursor interesting_contextual_variants
But this so long as to be meaningless.
So I just did a distribution of variants by nstreas, like the row for into=NSTREAS in cnt.cnt


see CWORD
Remember that standardization is an alternate process to conjugation/declension/lematization/sublematization and to the exception classification (augexcep,backexcep,termexcep) and seconding classification (secaug,secptrunk,secjug) for verbs mostly.
', 157, 10, N'd', 5, 30, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'noun_report_distrib                                                             ', N'                    ', N'REPORT    ', N'SELECT rephfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''N''  AND periodcmpl=''P'' GROUP BY rephfunc,acfpair,grel,report INTO CURSOR noun_report_distrib', NULL, 158, 42, N'd', 5, 106, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'number_agreement_exceptions_by_class                                            ', N'                    ', N'CLASS     ', N'SELECT a.numbexcep,c.descr100,a.class,count(*) FROM gnt a,codes c WHERE c.code=a.numbexcep AND c.colnam=''NUMBEXCEP'' GROUP BY a.numbexcep,a.class,c.descr100 INTO CURSOR number_agreement_exceptions_by_class', NULL, 159, 13, N'd', 5, 38, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'object_complement_distrib                                                       ', N'                    ', N'REPORT    ', N'SELECT b.grel as partn_grel,b.report as partn_report,a.acfpair,a.grel,a.report,count(*),round(count(*)/2.64,1) as pct,r.descr,s.descr as partn_descr FROM gnt a,gnt b,report r,report s WHERE a.report=r.report AND b.report=s.report AND a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY r.roword3,s.roword3,a.acfpair,a.grel,a.report,b.grel,b.report,r.descr,s.descr INTO CURSOR object_complement_distrib', N'The VP that takes an object complement (OC) is an elliptical equivalent of the same VP with the infinitive EIMI supplied.
	The DO in the OC construction becomes the infinitival subject in the EIMI-supplied VP.
	And the OC in the OC construction becomes the predicate complent of the link infinitive in the EIMI-supplied construction.
He considered him a threat=he considered him to be a threat.
All substantival and adjectival OC (currently 255 at 25% completed) could be eliminated and converted by supplying the infinitive EIMI.


There are 11 OC reports in 3 grel (3acfpair) with 6 partners forming 19 OC-partner relation pairs.
SELECT acfpair,grel,* from report WHERE grel=''OC'' ORDER BY roword3
SELECT b.grel as partn_grel,b.report as partn_report,a.acfpair,a.grel,a.report,count(*),round(count(*)/2.64,1) as pct,r.descr,s.descr as partn_descr FROM gnt a,gnt b,report r,report s WHERE a.report=r.report AND b.report=s.report AND a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY r.roword3,s.roword3,a.acfpair,a.grel,a.report,b.grel,b.report,r.descr,s.descr INTO CURSOR ocdistrib1

All OC reports have an OC partner (like a distal parent) pointed to by octhanptr. The parterns are B-B, DO-DO, DO-DOP,DO-DOSUN, GO, ID-DOIDN.
Surprisingly OCJP (adjectival participial) is the most frequent OC with 39%.
Two thirds are either OCJP or the plain vinilla substantival DO-OC.



Some oc-partner pairs look peculiar because of attraction in the partner but not in the OC. Here is a breakdown by case.
SELECT b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case,count(*),MIN(b.gntnum) FROM gnt a,gnt b WHERE a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case INTO CURSOR ocdistrib2_wcase

SELECT b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case,count(*),MIN(b.gntnum) FROM gnt a,gnt b WHERE a.grel=''OC'' AND a.octhanptr=b.gntnum GROUP BY a.grel,a.report,a.caseder,b.grel,b.report,b.caseder,a.case INTO CURSOR ocdistrib1_wcase


', 160, 42, N'd', 5, 21, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'parallel_vvUK                                                                   ', N'                    ', N'VVTYPE    ', N'SELECT a.filnam,a.colnam,b.colnam as colnam2,a.vvtype as vvtype1,b.vvtype as vvtype2,x.basicuk,y.basicuk as basicuk2,x.uknum,y.uknum as uknum2 from fcolnam a INNER JOIN fcolnam b ON a.filnam=b.filnam AND a.colnam<>b.colnam AND a.vvtype$''PSTU'' AND b.vvtype$''PSTU'' INNER JOIN ukcolnam x ON a.fcolnum=x.fcolnum AND x.compord=0 INNER JOIN ukcolnam y ON b.fcolnum=y.fcolnum AND y.compord=0 AND x.uknum<y.uknum ORDER BY a.filnam,x.uknum INTO CURSOR parallel_vvUK', N'Parallel_vvUK, parallel valid value UK''s, the set of all relations between two different valid values UK''s on the same table, suplements dualuk, which is a relation between a 1-col UK and a multi-col UK on the same file. Note that valid value UK''s are always single column. Also note that there are also reusable UK''s on tables, Reusable UK''s are not valid value UK''s and do not appear in this view. Valid value UK''s are valid for the whole GNTGC system, but reusable UK''s are valid only for the particular table. There are 166 reusable UK''s (ROWORD and DESCR) (SELECT * from fcolnam WHERE vvtype=''R'' AND filuk=''U'').

SELECT a.filnam,a.colnam,b.colnam as colnam2,a.vvtype as vvtype1,b.vvtype as vvtype2,x.basicuk,y.basicuk as basicuk2,x.uknum,y.uknum as uknum2 from fcolnam a ;
	INNER JOIN fcolnam b ON a.filnam=b.filnam AND a.colnam<>b.colnam;
	AND a.vvtype$''PSTU'' AND b.vvtype$''PSTU'';
	INNER JOIN ukcolnam x ON a.fcolnum=x.fcolnum AND x.compord=0;
	INNER JOIN ukcolnam y ON b.fcolnum=y.fcolnum AND y.compord=0 AND x.uknum<y.uknum;
	ORDER BY a.filnam,x.uknum INTO CURSOR parallel_vvUK', 162, 94, N'v', 5, 34, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'particip_by_grel                                                                ', N'GNT                 ', N'          ', N'SELECT a.dfunc,a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/20.36,0) as pct,MIN(a.acfpair),MAX(a.acfpair) FROM gnt a,grel g WHERE a.grel=g.grel AND a.class=''p'' AND a.periodcmpl=''P''  GROUP BY g.roword,a.dfunc,a.grel,g.descr INTO CURSOR particip_by_grel', NULL, 163, 49, N'd', 5, 246, N'P', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'participial_report_distrib                                                      ', N'                    ', N'REPORT    ', N'SELECT a.rephfunc,a.dfunc,a.acfpair,a.grel,a.report,r.descr,count(*) FROM gnt a,report r WHERE a.class=''p'' AND a.report=r.report AND a.periodcmpl=''P'' GROUP BY r.roword3,a.rephfunc,a.dfunc,a.acfpair,a.grel,a.report,r.descr INTO CURSOR participial_report_distrib', NULL, 164, 42, N'd', 5, 69, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'particular_noun_sslemma_termin                                                  ', N'                    ', N'TERMIN    ', N'SELECT m.mslemma,m.mart,m.mscjug,m.msvstemiw,MIN(p.mword) as mword,MIN(p.ptrunk) as ptrunk,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,sum(p.cnt) from msmpl m INNER JOIN mscjug_termin t ON m.mscjug=t.mscjug LEFT OUTER JOIN parsedinfl p ON p.sslemma=''ISTJMI '' AND p.pars7=t.pars7 AND t.mscjug=p.mscjug AND t.termin=p.termin WHERE m.sslemma=''BASILEUS '' GROUP BY m.mslemma,m.mart,m.mscjug,m.msvstemiw,t.parsord,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,t.cnt INTO CURSOR particular_noun_sslemma_termin', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 165, 32, N'd', 5, 0, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'particular_sslemma_inflection_list                                              ', N'                    ', N'SSLEMMA   ', N'SELECT ppart,class,ptrunk,ppvstem,root,cjug,cnt,* from parsedinfl where sslemma=''KLAIW               1D    ''  ORDER BY mslemma,parsord into cursor typical_sslemma_inflection_paradigm', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 166, 12, N'v', 5, 26, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'particular_verb_sslemma_termin                                                  ', N'                    ', N'SSLEMMA   ', N'SELECT m.mslemma,m.mart,m.mscjug,m.msvstemiw,MIN(p.mword) as mword,MIN(p.ptrunk) as ptrunk,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,sum(p.cnt) from msmpl m INNER JOIN mscjug_termin t ON m.mscjug=t.mscjug LEFT OUTER JOIN parsedinfl p ON p.sslemma=''ISTJMI '' AND p.pars7=t.pars7 AND t.mscjug=p.mscjug AND t.termin=p.termin WHERE m.sslemma=''ISTJMI '' GROUP BY m.mslemma,m.mart,m.mscjug,m.msvstemiw,t.parsord,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,t.cnt INTO CURSOR particular_verb_sslemma_termin', N'verb paradigmFor overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 167, 12, N'd', 5, 697, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pascw_occurring_inflections                                                     ', N'                    ', N'PARSORD   ', N'SELECT b.mword,b.trunk,b.pars7,b.stdm,a.pars7clasm,a.pars7tv,a.pars7pn,a.pars7gc from pars7 a,parsedinfl b where b.lemma=''PASCW'' AND  a.pars7=b.pars7 ORDER BY b.parsord into cursor pascw', N'Obviously this is a inflection occurrence paradigm that can be used for any verb', 168, 19, N'v', 5, 23, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pct_ambiguity_in_syntactical_lexemes                                            ', N'                    ', N'NTWORD    ', N'SELECT ntword,count(*),MIN(lemma+lexart+lxclass),MAX(lemma+lexart+lxclass) FROM gnt WHERE ntword>'' '' AND lemma<>''AUTOS '' GROUP BY ntword HAVING count(distinct lemma+lexart)>1 INTO CURSOR pct_ambiguity_in_syntactical_lexemes', N'Obsolete sql prior to the morphological interface:
SELECT b.lemma,b.lexart,count(*),sum(iif(a.isyntmorph=''S'',1,0)) as syntcnt, round (sum(iif(a.isyntmorph=''S'',1,0))*100/count(*),0) as pct FROM lexeme l,inflection a,gnt b WHERE b.class>'' '' AND a.parshdwd=b.parshdwd AND a.lexart=b.lexart AND a.iword=b.iword AND a.iprofil=b.iprofil and l.lemma=b.lemma and l.lexart=b.lexart and l.lsyntmorph=''S'' GROUP BY b.lemma,b.lexart  INTO CURSOR pct_ambiguity_in_syntactical_lexemes 


Syntactical lexemes are ones that have inflections that also belong to other lexemes,
and so they need context to identify the lexeme, not mere inflectional morphology.
Sometimes only a small percent of the inflections are ambiguous.


Some of these syntactical lexemes can be cleared off by combining the lexemes.
AGE
IERON
IOUDAIA
OYIA
PISIDIA 
PLATEIA
IDE

(QEMELION  could become a parshdwd)

would take out 16 of the 57.
*********

There are 5471 (1.4%) lexemes and only 76 are syntactical (having some ambiguous inflections) but they contain 11% of the occurrances.
In a way, it seems that it would be better to fold the personal AUTOS in with the generic AUTOS as one class,
and eliminate much of the syntaxis rate. However, that is a mere trade-off. Giving AUTOS one class=o would cause the inversion rate to skyrocket. Most inversions would be from AUTOS. It would swamp the existing inversion rate.
', 169, 10, N'd', 5, 34, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pct_of_lxclass_with_dep                                                         ', N'                    ', N'CLASS     ', N'SELECT l.lxclass,l.lxclassnam,l.pct as pct_of_lxclass,l.lxcat,sum(IIF(a.depcnt>0,1,0)) as syntagma_cnt,count(*),ROUND(sum(100*IIF(a.depcnt>0,1,0))/count(*),1) as syntagma_pct FROM gnt a,lxclass l WHERE a.lxclass=l.lxclass AND periodcmpl=''P''  GROUP BY l.roword,l.lxclass,l.lxclassnam,l.lxcat,l.pct into cursor percent_of_syntagmas_per_lxclass', N'Conclusion: the percent of lxclass with dependents is a clear, if not significant, discriminator of organizer classes from standard and conjunctive categories.

Verbs and prepositions have a 96-100% rate of dependents.
Improper prepositions only have an 85% rate of dependents.
(This reflects their ambiguous status, in the prepositional camp in modern systems and in the adverbial standard camp in classical systems)
Nouns are the swing class with 76%. All the rest are down at 0%-33%.

*****************************obsolete program below do do the same thing



*SELECT l.class,l.classname,l.pct as pct_of_class,sum(IIF(a.depcnt>0,1,0)) as syntagma_cnt,count(*),ROUND(sum(100*IIF(a.depcnt>0,1,0))/count(*),1) as syntagma_pct FROM gnt a,class l WHERE a.class=l.class AND periodcmpl=''P''  GROUP BY l.roword,l.class,l.classname,l.pct into cursor percent_of_syntagmas_per_class

*article syntagmas
*SELECT a.word,a.dfunc,a.report,b.word,b.dfunc,b.grel,b.report,a.bkchapvers,b.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.class=''A'' AND a.periodcmpl=''P''

*number of dependents by lxclass in completed sentences
**SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

*number of dependents by lxclass in completed sentences
**SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' and gntnum in (sele hdptr from gnt) GROUP BY lxclass INTO CURSOR cntlxclassdep

SELECT ROUND(a.cnt*100/b.cnt,0) as pct,c.*,e.lxcat,e.cattyp FROM cntlxclassdep a,cntlxclass b,lxclass c,cat e WHERE c.lxcat=e.lxcat AND a.lxclass=c.lxclass AND **a.lxclass=b.lxclass  ORDER BY c.roword INTO cursor pct_of_lxclass_with_dep

', 170, 13, N'd', 5, 12, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pct_of_lxclass_with_modif                                                       ', N'                    ', N'CLASS     ', N'*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt where periodcmpl=''P'' AND class>'' '' and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''M'' ) GROUP BY lxclass INTO CURSOR cntlxclassmod

SELECT ROUND(a.cnt*100/b.cnt,0) as pct,c.*,d.cat,e.cattyp FROM cntlxclassmod a,cntlxclass b,lxclass c,lxclass10 d,cat e WHERE d.cat=e.cat AND c.lxclass10=d.lxclass10 AND a.lxclass=c.lxclass AND a.lxclass=b.lxclass  ORDER BY c.roword INTO cursor pct_of_lxclass_with_mod
', N'Modifiers are special to nouns. 72% of nouns have modifiers.
Adjectives, Generic pronouns and participles also sometimes have articles and a few other modifiers.
Other classes are substantivized by modifiers at low levels.
see distrib.dbf under modifiers



', 171, 13, N'd', 5, 246, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pct_of_lxclass_with_obj                                                         ', N'                    ', N'CLASS     ', N'*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt where periodcmpl=''P'' AND class>'' '' and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''O'' ) GROUP BY lxclass INTO CURSOR cntlxclassobj

SELECT ROUND(a.cnt*100/b.cnt,0) as pct,c.*,e.lxcat,e.cattyp FROM cntlxclassobj a,cntlxclass b,lxclass c,cat e WHERE c.lxcat=e.lxcat AND a.lxclass=c.lxclass AND a.lxclass=b.lxclass  ORDER BY c.roword INTO cursor pct_of_lxclass_with_dep', N'taking objects is the main discriminator between organizer use comparison words and the other two use comparison types (standard and conjunctive).

(dependent, a.gntnum=b.hdptr, with b.report.spart=M)

 ', 172, 13, N'd', 5, 246, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pct_of_lxclass_with_obj_and_mod                                                 ', N'                    ', N'CLASS     ', N'*number of dependents by class in completed sentences
SELECT count(*),lxclass,class from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass,class INTO CURSOR cntclass

*number of dependents by class in completed sentences
SELECT count(*),lxclass,class from gnt where periodcmpl=''P'' AND class>'' '' and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''M'' ) and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''O'' ) GROUP BY lxclass,class INTO CURSOR cntclassacdfunc

SELECT x.class,ROUND(a.cnt*100/b.cnt,0) as pct,c.*,d.cat,e.cattyp FROM class x,cntclassacdfunc a,cntclass b,lxclass c,lxclass10 d,cat e WHERE d.cat=e.cat AND c.lxclass10=d.lxclass10 AND a.lxclass=c.lxclass AND a.class=b.class  AND a.class=x.class ORDER BY x.roword INTO cursor pct_of_lxclass_with_mod_and_obj
', N'The only classes that take both modifiers and objects are
p preposition (12%)
n infinitive (6%)
P preposition (5%)
M imporper preposition (2%)
', 173, 13, N'd', 5, 246, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pct_voice_per_verbtype                                                          ', N'                    ', N'VOIC      ', N'SELECT v.verbtype1,l.verbtype,count(*),v.descr,ROUND(sum(IIF(a.voic=''M'',1,0))*100/count(*),0) as mid,ROUND(sum(IIF(a.voic=''P'',1,0))*100/count(*),0) as pas from gnt a INNER JOIN lexemev l on a.lemma=l.lemma LEFT OUTER JOIN verbtype v ON l.verbtype=v.verbtype GROUP BY v.roword,v.verbtype1,l.verbtype,v.descr into cursor pct_voice_per_verbtype', NULL, 174, 17, N'd', 5, 13, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'percent_completed_chapters                                                      ', N'                    ', N'PERIODCMPL', N'*Note that there are 5802 periods but 5810 period-chapters, so 8 periods strattle chapters.
*So there is not a 1-1 relation between chapters and periods.
*There IS a 1-1 relation between chapters and ISN''s, but the number of ISN''s per chapter is unknown for uncompleted chapters.
SELECT a.bk,a.chap,count(*),sum(iif(b.periodcmpl=''P'',1,0)) as cnt,round(sum(iif(b.periodcmpl=''P'',1,0))*100/count(*),0) as pct FROM chapperiod a,period b WHERE a.bk=b.bk AND a.period=b.period GROUP BY a.bk,a.chap into cursor percent_completed_chapters
', NULL, 175, 56, N'd', 5, 246, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'personal_pronoun_report_distrib                                                 ', N'                    ', N'REPORT    ', N'SELECT r.adjtyp,a.rephfunc,a.acfpair,a.grel,a.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''O''  AND a.periodcmpl=''P'' GROUP BY r.adjtyp,a.rephfunc,a.acfpair,a.grel,a.report INTO CURSOR personal_pronoun_report_distrib', NULL, 176, 42, N'd', 5, 44, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'overlap_between_clitics_and_postpositives                                       ', N'                    ', N'CLITIC    ', N'SELECT l.postpos,l.lclitictyp,l.lemma,c.descr100,l.cnt FROM lexeme l LEFT OUTER JOIN codes c ON c.code=l.lclitictyp AND c.colnam=''LCLITICTYP'' WHERE l.postpos=''P'' OR NOT EMPTY(l.lclitictyp) ORDER BY l.postpos,c.valord,l.lemma INTO CURSOR overlap_between_clitics_and_postpositives', N'SELECT l.postpos,l.lclitictyp,l.lemma,c.descr100,l.cnt FROM lexeme l ;
	LEFT OUTER JOIN codes c ON c.code=l.lclitictyp AND c.colnam=''LCLITICTYP'';
	WHERE l.postpos=''P'' OR NOT EMPTY(l.lclitictyp) ORDER BY l.postpos,c.valord,l.lemma;
	INTO CURSOR overlap_between_clitics_and_postpositives
', 177, 116, N'd', 25, 24, N'A', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pp_match_prepositional_prefix                                                   ', N'                    ', N'SPREP     ', N'SELECT a.ntword,s.sprep,s.sprep1,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND a.lxclass=''V'' AND b.class=''P'' INNER JOIN lexeme l ON l.lemma=a.lemma and l.lexart=a.lexart INNER JOIN lxprefix x on x.lxprefix=l.lxprefix INNER JOIN slxprefix s ON x.slxprefix=s.slxprefix AND (b.lemma=s.sprep OR b.lemma=s.sprep1) ORDER BY s.sprep,s.sprep1,a.lemma,a.gntnum2 INTO CURSOR pp_match_prepositional_prefix', N'SELECT a.ntword,s.sprep,s.sprep1,b.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND a.lxclass=''V'' AND b.class=''P'' ;
	INNER JOIN lexeme l ON l.lemma=a.lemma and l.lexart=a.lexart INNER JOIN lxprefix x on x.lxprefix=l.lxprefix;
	INNER JOIN slxprefix s ON x.slxprefix=s.slxprefix AND (b.lemma=s.sprep OR b.lemma=s.sprep1);
	ORDER BY s.sprep,s.sprep1,a.lemma,a.gntnum2 INTO CURSOR pp_match_prepositional_prefix
', 178, 23, N'v', 5, 176, N'P', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ppart4_with_second_perfect_distrib_by_ssmpl                                     ', N'                    ', N'SECPERF4  ', N'SELECT sum(cnt),sslemma,ppmslemma,MAX(secperf4),ROUND(sum(cnt)/9.6,0) as pct FROM parsedinfl WHERE ppart=''4'' GROUP BY sslemma,ppmslemma into cursor ppart4_with_second_perfect_distrib_by_ssmpl', N'The second perfect active simplex (lacking the K) is marked parsedinfl.secperf4=P on the ppart simplex (ppslemml=''L'') of ppart=4.
80% of verb occurrences are ppart=1/3, and only 3% are ppart=4. The majority of these are second perfect (largely because the half of perfect are OIDA or ESTJ (ESTJIA-ESTWS), which is essentially a separate verb simplex from ISTJMI).

SELECT sum(cnt),sslemma,ppmslemma,MAX(secperf4),ROUND(sum(cnt)/9.6,0) as pct FROM parsedinfl WHERE ppart=''4'' GROUP BY sslemma,ppmslemma into cursor ppart4_with_second_perfect_distrib_by_ssmpl

see colnam=SECPERF4 and studies.dbf
', 179, 10, N'd', 5, 96, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ppart_synopsis                                                                  ', N'                    ', N'PPART     ', N'SELECT a.tens,b.indicdescr,a.voic,c.vdescr,a.ppart,b.aspect,a.iparadigm,a.descr,a.ptcdomain,a.aug FROM tvppart a,tens b,voic c WHERE a.tens=b.tens AND a.voic=c.voic ORDER BY b.roword,a.voic INTO CURSOR ppart_synopsis', NULL, 180, 38, N'v', 5, 18, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ppslemma_per_msvstemiw                                                          ', N'                    ', N'MSVSTEMIW ', N'SELECT a.msvstemiw,a.mslemma,a.ppart,a.ppmslemma,a.sslemma,l.descr,a.cjug,msvstemtyp,ppstemtyp,ppvstem,ptrunk,vssuffix,m.miw,m.descr FROM parsedinfl a,msvstemiw l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.msvstemiw=l.msvstemiw AND a.ppslemml=''L'' ORDER BY l.roword,a.mslemma,a.ppart INTO CURSOR ppmslemma_per_msvstemiw', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 181, 16, N'v', 5, 2465, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'predtyp2_distrib                                                                ', N'                    ', N'PREDTYP2  ', N'SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,c.descr,q.preddescr,p.acdfunc FROM gnt a, predtyp2 p,predtyp q,adjcomp c WHERE c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,c.descr,q.preddescr,p.acdfunc INTO CURSOR predtyp2_distrib', N'SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,q.predtyp,q.fthruord,c.descr,q.preddescr FROM gnt a, predtyp2 p,predtyp q,adjcomp c WHERE c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,q.predtyp,q.fthruord,c.descr,q.preddescr INTO CURSOR predtyp2_distrib2

This adds the basic fthruord and predtyp codes

*******
SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,c.descr as acdescr,q.preddescr,p.acdfunc,d.descr as acddescr FROM gnt a, predtyp2 p,predtyp q,adjcomp c,acdfunc d WHERE p.acdfunc=d.acdfunc AND c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,c.descr,q.preddescr,p.acdfunc,d.descr INTO CURSOR predtyp2_distrib

This adds the adfunc descr', 182, 48, N'd', 5, 56, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'prepositional_adverb_adjective_conjunction_pronoun                              ', N'                    ', N'ACFPAIR   ', N'SELECT a.word,a.report,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND NOT a.class$''MP'' INTO cursor prepositional_adverb_adjective_conjunction_pronoun', NULL, 183, 69, N'v', 5, 193, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'presaordif_msvstemiw                                                            ', N'                    ', N'MSVSTEMIW ', N'SELECT a.presaordif,a.msvstemiw,count(*),MIN(a.ppmslemma+ppmslemma3),b.descr from presaordifs a,presaordif b WHERE mslemma=mslemma3 AND a.presaordif=b.presaordif group BY b.roword,a.presaordif,a.msvstemiw,b.descr INTO CURSOR presaordif_msvstemiw', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 184, 16, N'd', 5, 47, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'presaordif_msvstemiw_msvstemiw3                                                 ', N'                    ', N'MSVSTEMIW ', N'SELECT a.presaordif,a.msvstemiw,a.msvstemiw3,count(*),MIN(a.ppmslemma+ppmslemma3),b.descr from presaordifs a,presaordif b WHERE a.presaordif=b.presaordif group BY b.roword,a.presaordif,a.msvstemiw,a.msvstemiw3,b.descr INTO CURSOR presaordif_msvstemiw_msvstemiw3', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 185, 16, N'd', 5, 75, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'prime_alternate_mlemmas                                                         ', N'                    ', N'MLEMMA    ', N'SELECT lxclass,sum(IIF(mlemma=lemma,0,1)) as altcnt,count(*) FROM parsedinfl WHERE mlemml=''L'' GROUP BY lxclass INTO CURSOR prime_alternate_mlemmas', NULL, 186, 12, N'd', 5, 12, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'prime_alternate_simplexes                                                       ', N'                    ', N'SSLEMMA   ', N'SELECT lxclass,sum(IIF(mslemma=sslemma,0,1)) as altcnt,count(*) FROM parsedinfl WHERE mslemml=''L'' GROUP BY lxclass INTO CURSOR prime_alternate_simplexes', N'see term.comment under suppletives for SQL views of the 3 kinds of simplex suppletives (root, declensional and alternate).
The most famous suppletives are the 7 supplexes (see term.dbf) that are verbs.
The 12 root simplexes are also given in lexeme.ssupplex =S (semantic suppetives)
	for each of the lexemes in the 12 simplex suppletives (althoughg parsedinfl.ssupplex does not exist)
There was also a mssupplex in mlexeme and mssmpl for morphological suppletives (by root)
	but was is a useless 4th kind of suppletive because it was a mere subset of ssupplet.
	', 187, 12, N'd', 5, 12, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'principal_parts_of_the_simplex_family                                           ', N'                    ', N'PTRUNK    ', N'SELECT ppmlemma,ppart,tens,voic,ptrunk,cnt from parsedinfl WHERE sslemma=''KALEW '' AND mword=ppmlemma ORDER BY parsord into cursor principal_parts_of_the_simplex_family', NULL, 188, 34, N'v', 5, 31, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'pronoun_types                                                                   ', N'                    ', N'PRONTYP   ', N'SELECT l.lxclass,l.prontyp,a.descr100,l.lexart,l.lemma,sum(l.cnt) FROM codes a, lexeme l WHERE a.code=l.prontyp AND a.colnam=''PRONTYP '' GROUP BY a.valord,l.prontyp,l.lexord,l.lemma,a.descr100,l.lxclass,l.lexart into cursor pronoun_types', N'SELECT p.class,p.parsclass,MIN(p.pers),MAX(pers),c.descr100,l.prontyp,p.lexart,p.lemma,sum(p.cnt) FROM parsedinfl p INNER JOIN lexeme l ON  p.lemma=l.lemma AND p.lexart=l.lexart AND p.lxclass=l.lxclass AND p.cnt>0 AND p.class$''Oo'' INNER JOIN codes c ON l.prontyp=c.code AND c.colnam=''PRONTYP '' GROUP BY c.valord,c.descr100,l.prontyp,p.parsclass,l.lexord,p.lemma,p.lexart,p.class 

(this is a variant involving parsclass)', 189, 28, N'd', 5, 31, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'prwtos_with_motion                                                              ', N'                    ', N'ACFPAIR   ', N'SELECT a.word,a.class,b.case,b.acfpair,b.pars7,b.art,b.* FROM gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND b.lemma=''PRWTOS '' AND a.lemma=l.lemma AND l.verbtype=''m'' INTO CURSOR prwtos_with_motion', N'Verbs of motion may take PRWTOS as a predicate complement or adverbially as a predicate adjunct, besides having it as the articular subject.
This is already more subtle than English "first" can handle.
But the accusative/nominative distinction between PRWTOS and PRWTON is not quite as simple as expected. It is more subtle.', 190, 69, N'd', 5, 7, N'A', N'gntnum', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ptcmlexeme_ptcdomain_order_in_msmpl                                             ', N'PTCMLEXEME          ', N'          ', N'SELECT mslemma,mart,sslemma,mslemma<>sslemma as secondary FROM msmpl WHERE .t. INTO CURSOR temp1
SELECT s.sslemma,m.mslemma,a.* FROM ptcmlexeme a,mlexeme m,temp1 s WHERE a.mlemma=m.mlemma AND a.mart=m.mart AND s.mslemma=m.mslemma ORDER BY s.sslemma,s.secondary,s.mslemma,s.mart,a.ptcdomain,a.mlemma into cursor ptcmlexeme_ptcdomain_order_in_msmpl', N'The point here is to group all the participle heads within a single msmpl-ptcdomain (with various prefixes) together to see the termination pattern.
Note that these are first outlined in sslemma order with the primary mslemma (=sslemma) first.
', 191, 27, N'p', 5, 2017, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'qmarkbeforeperiod                                                               ', N'                    ', N'WORD      ', N'SELECT a.* FROM gnt a,gnt b WHERE a.word='';'' AND b.word=''.'' AND a.senp=b.senp AND a.senrn<b.senrn INTO CURSOR qmarkbeforeperiod
', N'Question mark inside a sentence that ends with a period.
(There are lots of  question marks inside sentences that end with a question mark, that are also called inner question marks. No longer true. see next sql.)
', 192, 114, N'd', 5, 250, N'P', N'gntnum', True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'rcase_distrib                                                                   ', N'                    ', N'RCASE     ', N'SELECT r.rcase,COUNT(*),ROUND(COUNT(*)/447.23,0) as pct_occur,ROUND(COUNT(distinct a.report)/4.12,0) as ptc_report,rr.rcasedescr FROM gnt a,report r LEFT OUTER JOIN rcase rr ON r.rcase=rr.rcase WHERE a.report=r.report AND a.periodcmpl=''P'' GROUP BY rr.roword,r.rcase,rr.rcasedescr INTO CURSOR rcase_distrib
', NULL, 193, 18, N'd', 5, 250, N'P', NULL, False);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'refrel_distrib                                                                  ', N'                    ', N'REFREL    ', N'SELECT r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip,count(*) FROM gnt a, refrel r, srcclass s WHERE a.srcclass=s.srcclass AND a.refrel=r.refrel GROUP BY r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip union SELECT r.stage,a.anaclass,'' '' as srcclass,a.erel,r.descrip,count(*) FROM gnt a, erel r, srcclass s WHERE a.anaclass=s.srcclass AND a.erel=r.erel GROUP BY r.stage,a.anaclass,a.erel,r.descrip into cursor refrel_distrib', N'SELECT r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip,count(*) FROM gnt a, refrel r, srcclass s WHERE a.srcclass=s.srcclass AND a.refrel=r.refrel GROUP BY r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip;
	union SELECT r.stage,a.anaclass,'' '' as srcclass,a.erel,r.descrip,count(*) FROM gnt a, erel r, srcclass s WHERE a.anaclass=s.srcclass AND a.erel=r.erel GROUP BY r.stage,a.anaclass,a.erel,r.descrip into cursor refrel_distrib', 194, 84, N'd', 5, 36, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'relation_between_pars_type_and_pars_class                                       ', N'CLASS               ', N'CLASS     ', N'SELECT c.class,c.classname,c.parstyp,pt.descr,p7.parsclass,cd.descr100,COUNT(*) FROM class c INNER JOIN parsedinfl p ON p.class=c.class LEFT OUTER JOIN pars7 p7 ON p.pars7=p7.pars7 LEFT OUTER JOIN codes cd ON cd.colnam=''PARSCLASS  '' AND cd.code=p7.parsclass LEFT OUTER JOIN parstyp pt ON pt.parstyp=c.parstyp GROUP BY c.roword,c.class,c.parstyp,p7.parsclass,cd.descr100,pt.descr,classname INTO CURSOR relation_between_pars_type_and_pars_class', N'SELECT c.class,c.classname,c.parstyp,pt.descr,p7.parsclass,cd.descr100,COUNT(*) FROM class c INNER JOIN parsedinfl p ON p.class=c.class ;
	LEFT OUTER JOIN pars7 p7 ON p.pars7=p7.pars7 ;
	LEFT OUTER JOIN codes cd ON cd.colnam=''PARSCLASS  '' AND cd.code=p7.parsclass;
	LEFT OUTER JOIN parstyp pt ON pt.parstyp=c.parstyp;
	GROUP BY c.roword,c.class,c.parstyp,p7.parsclass,cd.descr100,pt.descr,classname;
	INTO CURSOR relation_between_pars_type_and_pars_class
pars type is the parsing type name (attribute of class)
pars class is the display format of the parsing  (attribute of pars7)
The view is actually bidirectional and complete (parstyp->parsclass and parsclass->parstyp), but the unparsed classes lack pars7.parsclass.
This relation could equally have been formed on the back of gnt.dbf instead of parsedinfl.dbf (the 2 tables with class and pars7)
', 195, 13, N'd', 5, 15, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'rephfunc_view                                                                   ', N'REPHFUNC            ', N'REPHFUNC  ', N'SELECT rephfunc,rephfuncnm,cnt,pct from rephfunc ORDER BY roword into cursor rephfunc_view', N'Note that the distribution is of all head-dependent pairs.
If instead we only want counts of head  components, regardless of the dependent count, then:

SELECT hfunc,count(distinct hdptr) FROM gnt WHERE NOT hfunc$'' Fi'' AND periodcmpl=1 GROUP BY hfunc

Note that in this distribution a head will be counted once or twice depending on the number of distinct head component functions.
', 196, 60, N'v', 5, 246, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'repors_requiring_or_licensing_adverbial_referencing                             ', N'                    ', N'REFADV    ', N'SELECT a.grel,a.report,r.descr,r.refadvsw,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.refadv>0 GROUP BY a.grel,a.report,r.descr,r.refadvsw INTO CURSOR repors_requiring_or_licensing_adverbial_referencing', NULL, 197, 70, N'd', 5, 32, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'report_by_acfpair_hgrel_decladv                                                 ', N'                    ', N'ACFPAIR   ', N'SELECT r.roword3,r.acfpair,r.hgrel,r.report,r.decladv,count(*),SPACE(30) as decladvnam FROM report r,gnt a WHERE a.report=r.report AND a.periodcmpl=''P'' AND EMPTY(r.decladv) GROUP BY r.roword3,r.acfpair,r.hgrel,r.report,r.decladv UNION SELECT r.roword3,r.acfpair,r.hgrel,r.report,r.decladv,count(*),LEFT(descr,30) as decladvnam FROM report r,gnt a,codes c WHERE c.colnam=''DECLADV'' AND r.decladv=code AND a.report=r.report AND a.periodcmpl=''P'' GROUP BY r.roword3,r.acfpair,r.hgrel,r.report,r.decladv,descr into cursor report_by_acfpair_hgrel_decladv', N'1-row per report an ordering of report with pct.

SELECT MIN(cnt),MAX(cnt),avg(cnt) FROM tempx
The big 10 reports are used over 1000 times each.

sql''s prior to 29Aug12


SELECT r.fpair,r.hgrel,r.acdfunc,r.report,r.decladv,count(*) FROM report r,gnt a WHERE a.report=r.report AND a.periodcmpl=1 GROUP BY r.roword3,r.fpair,r.decladv,r.hgrel,r.acdfunc,r.report into cursor report_pct_by_fpair_decladv_acdfunc_hgrel

SELECT r.acfpair,r.hgrel,r.report,r.decladv,count(*) FROM report r,gnt a WHERE a.report=r.report AND a.periodcmpl=1 GROUP BY r.roword3,r.acfpair,r.hgrel,r.report,r.decladv into cursor report_by_acfpair_dhgrel_decladv', 198, 69, N'd', 5, 413, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'report_distrib_of_grel_neg                                                      ', N'GNT                 ', N'INTERROG  ', N'SELECT b.report,a.lxcat,b.interrog,COUNT(*),MIN(a.class),MAX(a.class),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.grel=''NEG '' GROUP BY b.interrog,a.lxcat,b.report into cursor report_distrib_of_grel_neg
', N'25Mar18 see sqlnum=1924
', 199, 51, N'd', 5, 250, N'D', N'interrog,lxcat,report', True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'report_distribution_of_EI_EAN_AN                                                ', N'GNT                 ', N'          ', N'SELECT a.acfpair,a.grel,a.report,a.hclass,r.descr,COUNT(*),MIN(a.lemma),MAX(a.lemma) FROM gnt a,report r WHERE a.hdptr>0 AND a.report=r.report AND a.report>'' '' AND LEFT(a.lemma,4)$''EI   ,EAN ,AN  '' GROUP BY a.grel,a.acfpair,a.report,a.hclass,r.descr into cursor report_distribution_of_EI_EAN_AN', N'SELECT a.acfpair,a.grel,a.report,a.hclass,r.descr,COUNT(*),MIN(a.lemma),MAX(a.lemma) FROM gnt a,report r WHERE a.hdptr>0 AND a.report=r.report AND a.report>'' '' AND LEFT(a.lemma,4)$''EI   ,EAN ,AN  '' GROUP BY a.grel,a.acfpair,a.report,a.hclass,r.descr into 
report_distribution_of_EI_EAN_AN
There are 13 licensed reports
1. Adverbial
	A.	BEI							interrogative EI 7
	B	C2FAC						contrary to fact AN 4
	C	reverse negative construction (RNC)
		1	CEBV,CEBJ,CEBS	adverbial if not EI MJ in RNC 25
		2	OTHRW				otherwise	EI DE MJ RNC 8
		3	EXCPE,EXCEP		except EI/EAN MJ (INA) RNC 5
	D	EVERP/B/K/O				ever (AN/EAN) 55
2. Subordinator SCONJ			if  218, including semfunc=2SEIF

*OTHRW is the only RNC report that directly connects the negative with EI.
SELECT e.* FROM gnt e,gnt m WHERE e.gntnum=m.hdptr AND LEFT(e.lemma,4)$''EI  EAN ,AN  '' AND m.negmo>'' ''
', 200, 49, N'd', 5, 18, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'reports_per_articular_phrase_modifier_type_position                             ', N'                    ', N'ART       ', N'SELECT a.aphmpos,a.aphmtyppos,a.descr as modifier,b.acfpair,b.grel,b.report,b.ord,b.descr as repdescr,COUNT(*) FROM aphmtyppos a,report b,gnt g,gnt h,gnt r WHERE h.gntnum=g.hdptr AND h.gntnum=r.hdptr AND r.class=''A'' AND r.acfpair=''Js'' AND g.report=b.report AND a.aphmtyppos=b.aphmtyppos GROUP BY a.roword,b.roword3,a.aphmpos,a.aphmtyppos,a.descr,b.acfpair,b.grel,b.report,b.ord,b.descr INTO CURSOR reports_per_articular_phrase_modifier_type_position', NULL, 201, 53, N'd', 5, 55, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'reports_requiring_predicate_complement_justificati                              ', N'                    ', N'REPORT    ', N'SELECT a.hclass,a.acfpair,a.grel,a.report,r.descr,r.slinkv,l.verbtype,a.caseder,r.rcase,r.artic,r.reqpnsjust,count(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,report r,gnt v,lexemev l  WHERE v.gntnum=a.hdptr AND v.lemma=l.lemma AND v.lexart=l.lexart AND a.pnsjust>'' '' AND a.report=r.report AND a.hdptr>0 GROUP BY a.hclass,a.acfpair,a.grel,a.report,r.descr,r.slinkv,a.caseder,r.rcase,l.verbtype,r.artic,r.reqpnsjust INTO CURSOR reports_requiring_predicate_complement_justification', N'This distribution shows the 7 reports that require predicate complement justification. It shows the requirements for the 7 reports (see policy.dbf)', 202, 42, N'd', 5, 11, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'reverse_negative_ei_mj_coordinate_constructions_by_structure                    ', N'                    ', N'NEGJUNCT  ', N'SELECT e.kaigrp,b.bkchapvers,b.word,b.lemma,b.gntnum,b.hdptr,b.report,b.semfunc,b.kaigrp,b.asynd,b.negjunct from gnt a,gnt b,gnt e,hierpair h where e.asynd=''E'' AND a.gntnum=e.hdptr AND a.gntnum=h.gntnum AND b.gntnum=h.subgntnum order by b.gntnum2 INTO CURSOR reverse_negative_ei_mj_coordinate_constructions_by_structure', NULL, 203, 52, N'v', 5, 250, N'D', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'selfjoin_view                                                                   ', N'COLNAM              ', N'VVSOURCFIL', N'SELECT acoltype,vvsourcfil,colnam,vvpalias FROM colnam where NOT EMPTY(vvsourcfil) AND vvsourcfil=vvpafilnam ORDER BY vvsourcfil,colnam INTO CURSOR selfjoin_view', NULL, 204, 89, N'v', 5, 37, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'semantic_funcitons_of_prepositions                                              ', N'                    ', N'SEMFUNC   ', N'SELECT a.lemma,a.semfunc,s.semdescr,count(*) FROM gnt a LEFT OUTER JOIN semfunc s ON a.semfunc=s.semfunc WHERE a.class=''P'' AND a.report>'' '' AND a.hdptr>0 GROUP BY a.lemma,a.semfunc,s.semdescr into cursor semantic_funcitons_of_prepositions', NULL, 205, 55, N'd', 5, 191, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'senp_with_inner_qmark                                                           ', N'                    ', N'SENPQ     ', N'SELECT senpq,senp,min(bkchapvers) FROM gnt WHERE senpq<>senp GROUP BY senpq,senp INTO CURSOR senp_with_inner_qmark', NULL, 206, 56, N'd', 5, 7, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'sentence_view_by_book_chapter_verse                                             ', N'SENP                ', N'SENP      ', N'SELECT b.book,s.*,p.periodcmpl,p.cmpl1stdat,p.refcmpl FROM senp s,period p,book b WHERE s.period=p.period AND b.bk=p.bk ORDER BY s.senp into cursor sentence_view_by_book_chapter_verse', NULL, 207, 56, N'v', 5, 6752, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'sentences_with_advrbial_referencing                                             ', N'                    ', N'REFADV    ', N'SELECT a.lemma,a.senp as senpa,a.gntnum as gntnuma,b.gntnum,b.senp FROM gnt a,gnt b WHERE a.gntnum=b.refadv INTO CURSOR temp1
SELECT senp FROM temp1 UNION sele senpa FROM temp1 INTO CURSOR temp2
SELECT c.gntnuma,c.lemma,a.* from gnt a INNER JOIN temp2 b ON a.senp=b.senp LEFT OUTER JOIN temp1 c ON a.gntnum=c.gntnum WHERE NOT ISNULL(b.senp) ORDER BY a.gntnum3 INTO CURSOR sentences_with_advrbial_referencing', NULL, 208, 70, N'p', 5, 16521, N'R', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'seven_deponent_and_occurrence_distrib                                           ', N'                    ', N'LEMVOIC   ', N'SELECT l.lemvoic,c.descr100 as lemma_voice,l.lemvoic2,cc.descr100 as occurrences,count(*) as cnt_occur,ROUND(count(*)/289.23,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma) FROM gnt a,lexemev l,verbtype v,codes c,codes cc WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC '' AND cc.code=lemvoic2 AND cc.colnam=''LEMVOIC2'' and l.verbtype=v.verbtype GROUP BY c.valord,cc.valord,l.lemvoic,l.lemvoic2,c.descr100,cc.descr100 INTO CURSOR seven_deponent_and_occurrence_distrib', NULL, 209, 17, N'd', 6, 20, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'seven_deponent_distrib                                                          ', N'                    ', N'LEMVOIC   ', N'SELECT l.lemvoic,c.descr100,count(*) as cnt_occur,ROUND(count(*)/289.23,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC '' and l.verbtype=v.verbtype GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR seven_deponent_distrib', NULL, 210, 17, N'd', 5, 7, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'simplex_voic_distrib                                                            ', N'                    ', N'VOIC      ', N'SELECT l.lemvoic,c.descr100,ROUND(count(distinct l.sslemma),0) as pct,MIN(l.sslemma),MAX(l.sslemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.sslemma=l.sslemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.sslemma=l.lemma GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR simplex_voic_distrib', NULL, 211, 17, N'd', 5, 10, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'simplex_voic_distrib_pct                                                        ', N'                    ', N'VOIC      ', N'SELECT l.lemvoic,c.descr100,ROUND(count(distinct l.sslemma)/9.69,0) as pct,MIN(l.sslemma),MAX(l.sslemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.sslemma=l.sslemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.sslemma=l.lemma GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR simplex_voic_distrib_pct', NULL, 212, 17, N'd', 5, 10, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'sj_modifiers_of_class_fn_are_shell                                              ', N'GNT                 ', N'CLASS     ', N'SELECT r.intimlev,i.descr,i.corelev,a.hclass,a.acfpair,a.* FROM gnt a,repsemfunc r,intimlev i WHERE r.intimlev=i.intimlev and a.report=r.report AND a.semfunc=r.semfunc AND a.hclass$''fn'' AND a.acfpair$''Js,Zs'' AND a.grel<>''A'' INTO CURSOR sj_modifiers_of_class_fn_are_shell', N'Substantival and attributive modifiers of finite verbs or infinitives are shell components.
', 213, 13, N'd', 5, 3, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ssmpl_decl_example                                                              ', N'MSMPL               ', N'SUBDECL   ', N'SELECT m.mslemma,m.mart,m.mlemma,p.mword,m.mlxdecl,t.subdecl,t.gend,t.numb,t.case,t.termin,p.stdm,p.nstreas,p.trunk from msmpl s INNER JOIN mlexeme m ON s.mslemma=m.mslemma AND s.mart=m.mart INNER JOIN subdecl3g_termin t ON t.subdecl3g=m.mlxdecl LEFT OUTER JOIN parsedinfl p ON m.mlemma=p.mlemma AND m.mart=p.mart AND t.gend=p.gend AND t.numb=p.numb AND t.case=p.case WHERE s.sslemma=''AGAQOS '' ORDER BY m.mslemma,m.mart,m.mlemma,t.roword3 INTO CURSOR ssmpl_decl_example', N'SELECT m.mslemma,m.mart,m.mlemma,p.mword,m.mlxdecl,t.subdecl,t.gend,t.numb,t.case,t.termin,p.stdm,p.nstreas,p.trunk from msmpl s ;
	INNER JOIN mlexeme m ON s.mslemma=m.mslemma AND s.mart=m.mart ;
	INNER JOIN subdecl3g_termin t ON t.subdecl3g=m.mlxdecl ;
	LEFT OUTER JOIN parsedinfl p ON m.mlemma=p.mlemma AND m.mart=p.mart AND t.gend=p.gend AND t.numb=p.numb AND t.case=p.case ;
	WHERE s.sslemma=''AGAQOS '' ORDER BY m.mslemma,m.mart,m.mlemma,t.roword3 ;
	INTO CURSOR ssmpl_decl_example', 214, 15, N'v', 5, 88, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ssmpl_synopsis_of_particular_sslemma                                            ', N'                    ', N'SSLEMMA   ', N'SELECT sslemma,ssart,ppart,mslemma,lemma,mlemma,ppmslemma,ppmlemma,root,ptrunk,mscjug,count(*) FROM parsedinfl WHERE sslemma=''ORAW '' GROUP BY sslemma,ssart,ppart,mslemma,lemma,mlemma,ppmslemma,ppmlemma,root,ptrunk,mscjug INTO CURSOR ssmpl_synopsis_of_particular_sslemma', N'This sql is an example of one particular verb simplex.
(It could be addapted to do all verbs as follows
	SELECT sslemma,ssart,ppart,mslemma,lemma,mlemma,ppmslemma,ppmlemma,root,ptrunk,mscjug,count(*) FROM parsedinfl WHERE lxclass=''V'' GROUP BY sslemma,ssart,ppart,mslemma,lemma,mlemma,ppmslemma,ppmlemma,root,ptrunk,mscjug INTO CURSOR ssmpl_synopsis

A simplex synopsis lists the principal parts (1st pers sgl) in principal part order of each lexeme and mlexeme of a simplex family (which the operator supplies manually in the sql).

variant
SELECT sslemma,mslemma,ppart,ppmslemma,ppmlemma,root,MAX(ppvstem) as ppvstem,ptrunk,sum(cnt) as cnt,MAX(mword) as mword,msvstemiw FROM parsedinfl where sslemma=''IJMI   '' GROUP BY sslemma,mslemma,ppart,ppmslemma,ppmlemma,root,ptrunk,msvstemiw
For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 215, 12, N'd', 5, 20, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ssmpl_wth_2plus_lexeme                                                          ', N'                    ', N'SSLEMMA   ', N'SELECT * from lexeme WHERE lxclass<>''V'' AND sslemma-ssart in (SELECT sslemma-ssart FROM lexeme GROUP BY sslemma,ssart HAVING count(*)>1) ORDER BY sslemma,ssart,lemma INTO CURSOR sslemma_wth_2plus_lemma_lexdif', N'29Aug12 slemprofil.dbf is now obsolete and files does not show that it was replaced.
It was used to group comparative/superlative/positive (and possibly other lexeme groupings)
lexeme.cmpr shows comparative and superlative,
but its colnam.comment does not reveal how the three lexemes are grouped into a superlexeme
', 216, 12, N'd', 5, 1784, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'stdm_distrib                                                                    ', N'                    ', N'STDM      ', N'SELECT b.stdm,a.descr,sum(b.cnt) ntoccurrences,sum(b.mstcnt) stoccurrences,count(*) as inflections FROM stdm a,parsedinfl b WHERE a.stdm=b.stdm GROUP BY b.stdm,a.descr INTO CURSOR stdm_distrib', NULL, 217, 10, N'd', 5, 6, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'structure_interrupter_patterns_and_reasons                                      ', N'                    ', N'SGAPJUST  ', N'SELECT s.sgapjust,j.sgaptyp,j.sctrtyp,c.descr100,count(*),s.sctpattern,p.interrupt from strucstats s,sgapjust j,codes c,sctpattern p WHERE s.sctpattern=p.sctpattern AND j.sctrtyp=c.code AND c.colnam=''SCTRTYP'' AND s.sgapjust=j.sgapjust GROUP BY s.sctpattern,j.sctrtyp,s.sgapjust,j.sgaptyp,c.descr100,p.interrupt INTO CURSOR structure_interrupter_patterns_and_reasons', NULL, 218, 45, N'd', 10, 54, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'subdecl3g_class_gend_view                                                       ', N'SUBDECL3G_CLASSGEND ', N'SUBDECL   ', N'SELECT a.subdecl3g,a.descr,a.decllist,b.class,b.gend,d.decl,e.subdecl,d.descr FROM subdecl3g a,subdecl3g_classgend b,class c,gend g,subdecl d,subdecl3gn e WHERE d.subdecl=e.subdecl AND b.gend=e.gend AND a.subdecl3g=e.subdecl3g AND b.gend=g.gend AND a.subdecl3g=b.subdecl3g AND b.class=c.class ORDER BY a.roword,c.roword,g.roword INTO CURSOR subdecl3g_class_gend_view', N'This subdecl3g table view for declensional lexemes gives the mdecl-subdecl3g-subdecl for each class-gend
Its UK is subdecl3g-class-gend.
subdecl3g is the declension for the declensional mlexemes (class=NOoJA) and participial domain (ptcdomain).
In other words, if you know the class-gend and the subdecl3g, it gives the subdecl.
Then if you know the case, that gives you the termin.
subdecl3g is called mslxdecl if class=NOoJA.

', 219, 15, N'v', 5, 105, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'subdeclension_by_class_distrib                                                  ', N'                    ', N'SUBDECL   ', N'SELECT p.subdecl,s.descr,p.class,c.classname,sum(p.cnt),count(distinct p.lemma),MIN(lemma),MAX(lemma) FROM parsedinfl p,class c,subdecl s WHERE p.subdecl=s.subdecl AND p.class=c.class AND p.decl>'' '' GROUP BY s.roword,p.subdecl,s.descr,c.roword,p.class,c.classname INTO CURSOR subdeclension_by_class_distrib', NULL, 220, 15, N'd', 5, 74, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'subfilnum_view                                                                  ', N'SUBFILNUM           ', N'          ', N'SELECT s.*,c.descr100 FROM subfilnum s,filnam f,codes c WHERE f.filnam=s.filnam AND f.filtyp=c.code AND c.colnam=''FILTYP'' ORDER BY c.valord,s.import DESC INTO CURSOR subfilnum_view', NULL, 221, 88, N'v', 5, 250, N'S', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'substantival_gramrel_distrib                                                    ', N'                    ', N'REPORT    ', N'SELECT r.roword3,a.acfpair,f.descr,r.hgrel,a.report,count(*),r.descr FROM gnt a,report r,acfpair f  WHERE a.acfpair=f.acfpair AND a.report=r.report AND a.dfunc=''S'' GROUP BY f.roword,r.roword3,a.acfpair,f.descr,r.hgrel,a.report,r.descr INTO CURSOR substantival_gramrel_distrib', NULL, 222, 42, N'd', 5, 150, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'substantival_grel                                                               ', N'                    ', N'GREL      ', N'SELECT a.dfunc,r.rephfunc,a.acfpair,r.grel1,a.grel,g.roword,g.descr,count(*) FROM gnt a,report r,grel g WHERE a.periodcmpl=''P'' AND a.grel=g.grel AND a.dfunc=''S'' AND a.report=r.report GROUP BY g.roword,a.dfunc,r.rephfunc,a.acfpair,r.grel1,a.grel,g.descr into cursor substantival_grel', N'although adverbial and conjunctive grammatical relations (grel) often have unspecified hfunc, substantival grammatical relaitons all fall under particular acdfunc-hfunc, which are ordered consistently and naturally.
', 223, 42, N'd', 5, 23, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'suppletive                                                                      ', N'                    ', N'SSUPPLET  ', N'SELECT l.sslxclass,m.sslemma,m.ssart,m.mslemma,m.mart,m.mstrunk,m.msupplet,l.ssupplet,m.mscjug,c.descr as conjugation,m.msvstemiw,m.cnt,s.descr as stemiw FROM msmpl m INNER JOIN ssmpl l ON m.sslemma=l.sslemma AND l.ssart=m.ssart AND (m.msupplet=''S'' OR l.ssupplet=''S'') LEFT OUTER JOIN mscjug c ON c.mscjug=m.mscjug LEFT OUTER JOIN msvstemiw s ON s.msvstemiw=m.msvstemiw ORDER BY l.sslxclass,m.sslemma,m.ssart,m.mslemma INTO CURSOR suppletive', N'SELECT l.sslxclass,m.sslemma,m.ssart,m.mslemma,m.mart,m.mstrunk,m.msupplet,l.ssupplet,m.mscjug,c.descr as conjugation,m.msvstemiw,m.cnt,s.descr as stemiw FROM msmpl m ;
	INNER JOIN ssmpl l ON m.sslemma=l.sslemma AND l.ssart=m.ssart AND (m.msupplet=''S'' OR l.ssupplet=''S'') ;
	LEFT OUTER JOIN mscjug c ON c.mscjug=m.mscjug ;
	LEFT OUTER JOIN msvstemiw s ON s.msvstemiw=m.msvstemiw ;
	ORDER BY l.sslxclass,m.sslemma,m.ssart,m.mslemma INTO CURSOR suppletive
', 224, 16, N'v', 5, 32, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'ten_kinds_of_interrogative_main_clauses_or_fragments                            ', N'                    ', N'QSTRUCTYP ', N'SELECT q.qstructyp,a.mclauftyp,a.claustyp,q.descr,a.fragment,COUNT(*) FROM gnt a,qmarkimarker b,qstructyp q WHERE b.qstructyp=q.qstructyp AND a.gntnum=b.mgntnum GROUP BY q.roword,q.qstructyp,a.mclauftyp,a.claustyp,q.descr,a.fragment INTO CURSOR ten_kinds_of_interrogative_main_clauses_or_fragments', N'SELECT a.claustyp,ccc.descr,c.vptyp,cc.descr100,a.mclauftyp,ct.descr100 as declar_interrog,COUNT(*),;
	ROUND(COUNT(*)/89.46,0) as pct,a.fragment,MIN(a.gntnum),MAX(a.gntnum) FROM gnt a ;
	INNER JOIN vpfcord b ON a.vpfcord=b.vpfcord;
	INNER JOIN vpfcs c ON b.vpfcs=c.vpfcs;
	INNER JOIN codes cc ON c.vptyp=cc.code AND cc.colnam=''VPTYP'' ;
	LEFT OUTER JOIN claustyp ccc ON a.claustyp=ccc.claustyp;
	LEFT OUTER JOIN codes ct ON a.mclauftyp=ct.code AND ct.colnam=''MCLAUFTYP'';
	LEFT OUTER JOIN codes f ON a.fragment=f.code and f.code$''DI'';
	GROUP BY cc.valord,c.vptyp,cc.descr100,a.claustyp,ccc.descr,a.mclauftyp,a.fragment,ct.descr100 INTO CURSOR VP_the_seven_verb_phrase_types
*18
', 225, 45, N'd', 5, 10, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'thraxclass_view                                                                 ', N'THRAXCLASS          ', N'CLASS     ', N'SELECT a.thraxclass,a.thclassnam,a.nomclass,b.openclose,b.inflected,b.osc,a.decld,a.cjugv from thraxclass a,nomclass b WHERE a.nomclass=b.nomclass ORDER BY a.roword INTO CURSOR thraxclass_view', N'For overview of verb conjugation and stem classifications, see correl_3verb_classif.comment.', 226, 13, N'v', 5, 250, N'A', NULL, True);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'tis_distrib                                                                     ', N'                    ', N'LEMMA     ', N'SELECT a.lemma,a.interrog,a.iacctyp,i.cacctyp,i.accent,a.dfunc,count(*),MIN(report),MAX(report),MIN(a.ntword),MAX(a.ntword) FROM gnt a,infl i WHERE a.ntword=i.mword AND lemma=''TIS'' AND dfunc>'' '' GROUP BY a.lemma,a.interrog,a.iacctyp,i.cacctyp,i.accent,a.dfunc into cursor tis_distrib', NULL, 227, 12, N'd', 5, 15, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'toc_of_grammatical_relations_per_class                                          ', N'                    ', N'CLASS     ', N'SELECT n.class,n.acfpair,n.grel,n.report,count(*),ROUND(count(*)/418.02,0) as pct FROM gnt n,class c,report r where n.report=r.report AND n.class=c.class AND n.class>'' '' AND n.periodcmpl=''P'' GROUP BY c.roword,n.class,r.roword3,n.acfpair,n.grel,n.report INTO CURSOR toc_of_grammatical_relations_per_class', NULL, 228, 13, N'd', 5, 670, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'transitive_case_grel_verbtype_predtyp_correlation                               ', N'                    ', N'VERBTYPE  ', N'SELECT b.case,b.grel,l.verbtype,r.predtyp,count(*) ,round(count(*)/35.04,0) as ptc FROM gnt a,gnt b,report r,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.report=r.report AND b.grel$''DO   ,GO   ,DATOB'' AND b.case=b.caseder AND b.report<>''PRTVG'' AND verbtype<>''M''  AND b.case>'' '' GROUP BY b.case,b.grel,l.verbtype,r.predtyp into cursor transitive_case_grel_verbtype_predtyp_correlation', NULL, 229, 57, N'd', 5, 5, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'transitive_complement_distrib                                                   ', N'                    ', N'VERBTYPE  ', N'SELECT a.lemma,b.hclass,b.class,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report in (SELECT report from report WHERE acfpair=''Tb'') GROUP BY a.lemma,b.hclass,b.class,b.report INTO CURSOR transitive_complement_distrib', NULL, 230, 57, N'd', 5, 11, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'transitive_grandfil                                                             ', N'                    ', N'VERBTYPE  ', N'SELECT DISTINCT a.pfilnam,b.pfilnam,b.cfilnam FROM pcfcolnam a INNER JOIN pcfcolnam b ON a.cfilnam=b.pfilnam AND a.pfilnam<>b.cfilnam LEFT OUTER JOIN pcfcolnam c ON a.pfilnam=c.pfilnam AND b.cfilnam=c.cfilnam WHERE ISNULL(c.pfilnam) INTO CURSOR transitive_grandfil', N'a grandfile of a grandchildfile (pcfcolnam.cfilnam) is the parent file (pcfcolnam.pfilnam) of a parent fil.
Of course they are all transitive.
But a nonparent grandfile is a grandfile that is not also a parent file, which often happens with redundant columns.
Surprisingly there is a huge number of nonparent grandfiles (over 3000).
This is important because every column in the grandfile is inherited by the grandchildfile and is a property of it.
(Is this inheritance claim true/verified? I have severe doubts. 29Jun20 I am working on the redundant inherited colnam proect. see log of that date.)

A common reason is composit keys like fpair=dfunc+hfunc.
The grandparent columns are properties of the parent files by pcfcolnam.dbf.
But those columns are not seen in pcfcolnam as parent collnam/filnam of the grandchildfile.
hfunc and dfunc are nonparent grandparents of threecat.dbf because of the way it is constructed.


Many of these grandfiles are potentially useful.
For example independent structure has 65 different grandfiles.

Other grandfile relations are commically convoluted.
For example accent is a grandfil of book through lemid which refers to the author of the book. It is the reason that the author''s name (which may be any case) happens to be formed in the particular occurrence that was chosen as the source reference for the author. Naturally the author inherits 20 different incidental attribute/properties from that occurrence that have nothing to do with the author.
SELECT DISTINCT a.pfilnam,a.pcolnam,b.pfilnam as pfilnam2,b.cfilnam,b.ccolnam,a.uknum,b.uknum as uknum2 FROM pcfcolnam a INNER JOIN pcfcolnam b ON a.cfilnam=b.pfilnam AND a.pfilnam<>b.cfilnam LEFT OUTER JOIN pcfcolnam c ON a.pfilnam=c.pfilnam AND b.cfilnam=c.cfilnam WHERE NOT ISNULL(c.pfilnam) INTO CURSOR transitive_grandfil



', 231, 57, N'v', 5, 0, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'transitive_object_distrib_by_grel                                               ', N'                    ', N'VERBTYPE  ', N'SELECT a.grel,g.descr,COUNT(*),ROUND(COUNT(*)/56.6,0) as pct FROM gnt a,grel g WHERE a.grel=g.grel AND a.acfpair=''OV'' AND a.grel<>''IO'' GROUP BY g.roword,a.grel,g.descr INTO CURSOR transitive_object_distrib_by_grel', NULL, 232, 57, N'd', 5, 6, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'transitive_object_report_per_verbtype                                           ', N'                    ', N'VERBTYPE  ', N'SELECT v.verbtype1,v.verbtype,v.descr,b.grel,b.report,r.rcase,COUNT(*),MIN(b.gntnum),MAX(b.gntnum),COUNT(distinct a.lemma),MIN(l.lemma),MAX(l.lemma) FROM verbtype v,lexemev l,gnt a,gnt b,report r WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND v.verbtype=l.verbtype AND a.gntnum=b.hdptr AND b.acfpair=''OV'' AND b.grel<>''IO'' AND b.report=r.report GROUP BY v.roword,v.verbtype1,v.verbtype,v.descr,b.grel,b.report,r.rcase INTO CURSOR transitive_object_report_per_verbtype', NULL, 233, 57, N'd', 5, 52, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'truepass_lemvoic_verbtype1                                                      ', N'                    ', N'VOIC      ', N'SELECT a.voic,a.truepass,l.lemvoic,v.verbtype1,COUNT(*),c.descr100 FROM gnt a,lexemev l,verbtype v,codes c WHERE l.lemvoic=c.code AND c.colnam=''LEMVOIC '' AND a.lxclass=''V'' AND a.lemma=l.lemma AND a.lexart=l.lexart AND l.verbtype=v.verbtype GROUP BY a.voic,a.truepass,l.lemvoic,v.verbtype1,c.descr100 INTO CURSOR truepass_lemvoic_verbtype1', NULL, 234, 17, N'd', 5, 27, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'twelve_disciples                                                                ', N'GNT                 ', N'          ', N'SELECT b.refid,b.dphrase,a.* from gnt a,refnam b WHERE a.gntnum=b.lemid and ''discipl''$dphrase INTO CURSOR twelve_disciples', N'SELECT osrcptr,lemma,count(*) FROM gnt WHERE osrcptr in (sele refid FROM refnam where ''discipl''$dphrase) AND SUBSTR(lemma,23)=''U'' GROUP BY osrcptr,lemma into cursor twelve_disciples2
SELECT * FROM gnt WHERE osrcptr in (sele refid FROM refnam where ''discipl''$dphrase) AND SUBSTR(lemma,23)=''U'' ORDER BY gntnum INTO CURSOR twelve_disciples3', 235, 49, N'v', 10, 17, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'uspair2                                                                         ', N'                    ', N'DFUNC     ', N'SELECT a.lxcat,a.dfunc,c.rephfunc as hcfunc,count(*) FROM gnt a,lxcat b,gnt c,dfunc d,rephfunc e WHERE c.rephfunc=e.rephfunc AND a.gntnum=c.hdptr AND a.dfunc=d.dfunc AND a.report>'' '' AND a.fragment<>''E'' AND c.fragment<>''E'' AND a.lxcat=b.lxcat GROUP BY b.roword,d.roword,e.roword,a.lxcat,a.dfunc,c.rephfunc INTO CURSOR uspair2', N'uspair is quite different from uscpair.
uspair.dbf was formerly associated with policy on order of conversion, linkage and nondefault head component function.  But this former association is not categorically rejected. See codpoloutlin under nondefault functions.
26Mar17 This is a miserable cursor. I do not know why it might be still useful.
I do not know what hcfunc might mean.

', 236, 46, N'd', 5, 41, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'verbtype_by_predtyp2                                                            ', N'                    ', N'VERBTYPE  ', N'SELECT v.verbtype1,l.verbtype,a.predtyp2,v.descr,count(*) ,round(count(*)/155.31,0) as ptc,p.descr FROM gnt a,gnt b,lexemev l,verbtype v,predtyp2 p WHERE l.verbtype=v.verbtype AND a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND a.predtyp2=p.predtyp2 GROUP BY v.roword,v.verbtype1,l.verbtype,a.predtyp2,v.descr,p.descr into cursor verbtype_by_predtyp2', N'Note that an intransitive verb type may not have a transitive predicate type, but a transitive verb type may have an intransitive predicate type because the complement is understood (elliptical).

SELECT v.verbtype1,l.verbtype,r.predtyp,v.descr,count(*) ,round(count(*)/155.31,0) as ptc,p.preddescr FROM gnt a,gnt b,report r,lexemev l,verbtype v,predtyp p WHERE l.verbtype>'' '' AND l.verbtype=v.verbtype AND a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.report=r.report AND r.predtyp=p.predtyp GROUP BY v.roword,p.fthruord,v.verbtype1,l.verbtype,r.predtyp,v.descr,p.preddescr into cursor predtyp_by_verbtype_from_report

Note that predtyp2 is better than predtype because half of the reports lack predtyp.

SELECT count(*)  FROM gnt g WHERE periodcmpl=''P'' AND lxclass=''V'' into cursor temp1
*9003

*This gives the right proportions by restricting to completed sentences
SELECT v.verbtype,v.descr,g.predtyp2,count(*),ROUND(count(*)*100/c.cnt,0) as pct,p.descr FROM verbtype v,gnt g,lexemev l,predtyp2 p,temp1 c ;
	WHERE g.predtyp2=p.predtyp2 AND g.periodcmpl=''P'' AND g.lemma=l.lemma AND g.lexart=l.lexart AND l.verbtype=v.verbtype group BY v.roword,v.verbtype,v.descr,g.predtyp2,p.descr,c.cnt

Note that although verbtype is largely a parent of predtyp2, the relation is many-to-many.
', 237, 57, N'd', 5, 172, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'voice_vs_lemma_voice                                                            ', N'                    ', N'VOIC      ', N'SELECT a.voic,l.lemvoic,a.truepass,count(*) as cnt_occur,ROUND(count(*)/289.22,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma),c.descr100 FROM gnt a INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart INNER JOIN verbtype v ON l.verbtype=v.verbtype INNER JOIN codes c ON c.code=l.lemvoic AND c.colnam=''LEMVOIC'' GROUP BY a.voic,l.lemvoic,a.truepass,c.descr100 INTO CURSOR voice_vs_lemma_voice', N' 74% of verb occurrences are active, most coming from active lexemes, but 4% coming from the active occurrences of semideponents ERCOMAI/GINOMAI.
Semideponents are split half and half, 3.8% active and 3.4% middle and 0.2% passive.
Middle voice occurrences are only 1/3 true middle (from active lexemes). They are split 3 ways, 1/3 (4.1%) from middle deponents, 13 (4.1% true middle) from active lexemes and 1/3 (3.4%) from the semideponents mainly ERCOMAI.
Passive voice occurrences are mostly true passive (11% from active lexems and 1% from middle deponents) and only 2% from passive deponents. ', 238, 17, N'd', 5, 28, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'vvpalias_selfjoin                                                               ', N'                    ', N'VVPALIAS  ', N'SELECT b.filnam,a.colnam,b.fcolnum,a.vvpalias FROM colnam a,fcolnam b WHERE a.colnam=b.colnam AND a.vvpafilnam=b.filnam AND a.vvpalias>'' ''  INTO CURSOR vvpalias_selfjoin', N'This table of selfjoins supplements the fkey1col.dbf by adding the selfjoin FK table relations to the other-join FK parent-child table-table relations in fkey1col.dbf.
All of the wwrel selfjoins (wwreltyp=1) are in vvpalias_selfjoin, but are only a proper subset of vvpalias_selfjoin.cursor,
	which contains other selfjoins besides word-word.
	
', 239, 97, N'v', 5, 39, N'p', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'vvtype_filuk_distrib                                                            ', N'                    ', N'VVTYPE    ', N'SELECT f.vvtype,f.filuk,v.descr,count(*),c.descr100 FROM fcolnam f,vvtype v,codes c WHERE f.filuk=c.code AND c.colnam=''FILUK'' AND v.vvtype=f.vvtype AND (f.filuk$''SPU'' OR NOT v.vvtype$''CMDNR'') GROUP BY v.roword,f.vvtype,f.filuk,v.descr,c.descr100 into cursor vvtype_filuk_distrib', NULL, 240, 94, N'd', 5, 25, N'S', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'the5prepositional_prefix_constructions                                          ', N'                    ', N'PREPPRFX  ', N'SELECT g.PREPPRFX,COUNT(*),c.descr100 FROM gnt g,codes c WHERE c.code=g.PREPPRFX AND c.colnam=''PREPPRFX'' GROUP BY g.PREPPRFX,descr100 into cursor the5prepositional_prefix_constructions', N'SELECT g.PREPPRFX,COUNT(*),c.descr100 FROM gnt g,codes c WHERE c.code=g.PREPPRFX AND c.colnam=''PREPPRFX'' GROUP BY g.PREPPRFX,descr100
*the 5 preositional prefix constructions
', 241, 43, N'd', 5, 5, N'P', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'negreltyp2_distrib                                                              ', N'NEGREL              ', N'          ', N'SELECT n.negreltyp2,c.descr100,n.negreltyp,nn.descr,COUNT(*) FROM negrel n,negreltyp nn,codes c WHERE c.colnam=''NEGRELTYP2'' AND c.code=n.negreltyp2 AND n.negreltyp=nn.negreltyp GROUP BY c.valord,n.negreltyp2,n.negreltyp,nn.descr,c.descr100 INTO CURSOR negreltyp2_distrib', N'SELECT n.negreltyp2,c.descr100,n.negreltyp,nn.descr,COUNT(*) ;
	FROM negrel n,negreltyp nn,codes c WHERE c.colnam=''NEGRELTYP2'' AND c.code=n.negreltyp2 AND n.negreltyp=nn.negreltyp ;
	GROUP BY c.valord,n.negreltyp2,n.negreltyp,nn.descr,c.descr100 INTO CURSOR negreltyp2_distrib


', 242, 52, N'd', 5, 25, N'D', N'negreltyp2,negreltyp', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'negrel_distrib                                                                  ', N'NEGREL              ', N'          ', N'SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.t. as samnegd,COUNT(*) FROM negrel a,negrel b WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd=b.neghd group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2 UNION SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.f. as samnegd,COUNT(*) FROM negrel a,negrel b WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd<>b.neghd group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2 INTO CURSOR negrel_distrib', N'SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.t. as samnegd,COUNT(*) FROM negrel a,negrel b;
	WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd=b.neghd;
	group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2;
	UNION SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.f. as samnegd,COUNT(*) FROM negrel a,negrel b;
	WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd<>b.neghd;
	group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2 INTO CURSOR negrel_distrib
', 243, 52, N'u', 5, 22, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'negrel_distrib2                                                                 ', N'NEGREL              ', N'          ', N'SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.t. as samnegd,b.negextra,COUNT(*) FROM negrel a,negrel b WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd=b.neghd group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2,b.negextra UNION SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.f. as samnegd,b.negextra,COUNT(*) FROM negrel a,negrel b WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd<>b.neghd group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2,b.negextra INTO CURSOR negrel_distrib2', N'SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.t. as samnegd,b.negextra,COUNT(*) FROM negrel a,negrel b;
	WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd=b.neghd;
	group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2,b.negextra;
	UNION SELECT a.negreltyp,b.negreltyp,a.negreltyp2,b.negreltyp2,.f. as samnegd,b.negextra,COUNT(*) FROM negrel a,negrel b;
	WHERE a.gntnum=b.gntnum AND a.negreltyp$''123'' AND NOT b.negreltyp$''123'' AND a.neghd<>b.neghd;
	group by a.negreltyp,a.negreltyp2,b.negreltyp,b.negreltyp2,b.negextra INTO CURSOR negrel_distrib
', 244, 52, N'u', 5, 25, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'subdecl3g_decl_xref                                                             ', N'SUBDECL             ', N'DECL      ', N'SELECT g.subdecl3g,g2.descr,g2.subdecls,g.subdecl,s.decl,g.cnt,g.gend,g2.classes FROM subdecl3gn g,subdecl3g g2,subdecl s,gend d WHERE d.gend=g.gend AND g2.subdecl3g=g.subdecl3g AND s.subdecl=g.subdecl GROUP BY g.subdecl3g,g2.descr,g2.subdecls,d.roword,g.subdecl,s.decl,g.gend,g2.classes,g.cnt into cursor subdecl3g_decl_xref
', N'decl is FK and parent of subdecl. Intuitively it seems like decl should be a parent of all decl tables, especially of the 4 subdecl aggregations (subdecl3g, subdecl3gp, mlxdecl, mslxdecl), but it is not because neither decl nor subdecl is FK in any of the 4 declensional aggregation tables.
decl is parent of subdecl but not of subdecl3g (which is essentially subecl3gp and mlxdecl and mslxdecl).
but if subdecl is broken down into subdecl-gend in subdecl3gn (with UK subdecl3g-gend, which is a child of subdecl3g, not a parent) then subddecl3gn bridges to subdecl as and then to decl because subdecl3g does have subdecl as FK as do parsedinfl, subdecl3g_termin and subdecl_termin.
subdecl3gn is not in the chain of aggregations. 
decl is not an ancestor of any of the declensional tables except those that contain gend like the subdecl_termin tables,
	but not of any of the aggregations except the 0 aggregation (subdecl).
That is why this view is called an xref.

SELECT subdecl3gp,t.subdecl3g,subdecls,numb,gend,case,termin,termexcep,ptcdomain,COUNT(*),MAX(mword+mlemma),MIN(class),MAX(class),subdecl FROM tempdbf1 t,subdecl3g s WHERE s.subdecl3g=t.subdecl3g AND accrul00=5 GROUP BY subdecl3gp,t.subdecl3g,subdecls,parsord,numb,gend,case,termin,gend,termexcep,subdecl,ptcdomain into cursor subdecl3gp_termin
*686
note that the real SUBDECL3G_TERMIN  is only 478
SELECT subdecl3gp,t.subdecl3g,subdecls,numb,gend,case,termin,termexcep,ptcdomain,COUNT(*),MAX(mword+mlemma),MIN(class),MAX(class),subdecl FROM tempdbf1 t,subdecl3g s WHERE s.subdecl3g=t.subdecl3g AND accrul00=5 AND termexcep='' '' GROUP BY subdecl3gp,t.subdecl3g,subdecls,parsord,numb,gend,case,termin,gend,termexcep,subdecl,ptcdomain
*657 a little of the extra is termexcep

SELECT subdecl3gp,t.subdecl3g,subdecls,termin,ptcdomain,COUNT(*),MAX(mword+mlemma),MIN(class),MAX(class),subdecl FROM tempdbf1 t,subdecl3g s WHERE s.subdecl3g=t.subdecl3g AND accrul00=5 AND termexcep='' '' GROUP BY subdecl3gp,t.subdecl3g,subdecls,parsord,termin,subdecl,ptcdomain
*657 gend,numb case are along for the ride

', 245, 15, N'd', 5, 15, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'finite_verbs_with_OU_termination                                                ', N'PARSEDINFL          ', N'TERMIN    ', N'SELECT p.ppart,p.tens,p.voic,p.mood,p.numb,p.pars7,p.pers,pr.class,pr.termin,pr.mscjug,pr.cjug,miwtyp,COUNT(*),MIN(mword+mlemma),MAX(mword+mlemma) FROM cjug_termin c INNER JOIN pars7 p ON p.pars7=c.pars7 INNER join parsedinfl pr ON c.pars7=pr.pars7 AND pr.class=''f'' AND PR.termin=''ou- '' AND pr.class=''f'' INNER JOIN cjug cj ON pr.cjug=cj.cjug GROUP BY p.parsord,p.ppart,p.tens,p.voic,p.mood,p.numb,p.pers,p.pars7,pr.class,pr.termin,pr.cjug,pr.mscjug,miwtyp into cursor finite_verbs_with_OU_termination ', N'SELECT p.ppart,p.tens,p.voic,p.mood,p.numb,p.pars7,p.pers,pr.class,pr.termin,pr.mscjug,pr.cjug,miwtyp,;
	COUNT(*),MIN(mword+mlemma),MAX(mword+mlemma) FROM cjug_termin c ;
	INNER JOIN pars7 p ON p.pars7=c.pars7 ;
	INNER join parsedinfl pr ON c.pars7=pr.pars7 AND pr.class=''f'' AND PR.termin=''ou- '' AND pr.class=''f'' ;
	INNER JOIN cjug cj ON pr.cjug=cj.cjug;
	GROUP BY p.parsord,p.ppart,p.tens,p.voic,p.mood,p.numb,p.pers,p.pars7,pr.class,pr.termin,pr.cjug,pr.mscjug,miwtyp into cursor finite_verbs_with_OU_termination 

OU is a thematic second person singular termination (for ppart=1 or for second (or MI) aorist
Thematic terminations have O or E which vary within conjugation.
All finite verbs ending in OU are 2nd person singular inicative or imperative
Active
	present imperative (42)	DIDOU, KOINOU: 		DIDWMI simplex or O contract
	imperfect (234)			EDIDOU, JXIOU: 		DIDWMI simplex or O contract
Middle Passive
	middle/passive present imperative (190,140)	all W verbs except KAQOU
	middle imperfect (2): 				JRCOU from ERCOMAI (there is no other pars=IMI2S except JSQA which has no aorist )
	middle aorist indicative or imperative (9, 12):	EGENOU, ETIQOU; EPILABOU; PARAQOU 2nd aorist or MI verbs
Mostly active present imperative (42) or  active imperfect (234) or middle/passive present imperative (330), but not MP imperfect except JRCOU

SELECT pr.voic,pr.tens,pr.mood,COUNT(*),sum(pr.cnt),COUNT(distinct pr.mslemma),MIN(miwtyp+mword+mslemma),;
	MAX(miwtyp+mword+mslemma),MIN(pr.cjug),MAX(pr.cjug) FROM cjug_termin c ;
	INNER JOIN pars7 p ON p.pars7=c.pars7 ;
	INNER join parsedinfl pr ON c.pars7=pr.pars7 AND pr.class=''f'' AND PR.termin=''ou- '' AND pr.class=''f'' ;
	INNER JOIN cjug cj ON pr.cjug=cj.cjug;
	GROUP BY pr.voic,pr.tens,pr.mood
voic tens mood count inflections count occurrances)
A	I	I	78	234	EDIDOU from DIDOMI or O contract
A	P	M	21	42		DIDOU from DIDOMI or O contract
M	A	I	6	9		EGENOU or ETIQOU  2nd aorist or MI verbs
M	A	M	12	12		EPILABOU or PARAQOU 2nd aroist or MI verbs
M	I	I	2	2		JRCOU from ERCOMAI
M	P	M	75	190	all W verbs except KAQOU
P	P	M	28	140	all W verbs', 246, 32, N'd', 5, 18, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'terminations_of_2terminal_declension                                            ', N'SUBDECL3G_TERMIN    ', N'          ', N'SELECT * FROM subdecl3g_termin WHERE subdecl3g=''UM'' into cursor SELECT * FROM subdecl3g_termin WHERE subdecl3g=''UM''  into cursor terminations_of_2terminal_declension 
', N'The SQL in comment shows the particular selection of mlxdecl for class=NJOoA (not p) for any such mlxdecl
	by simply selecting the mlxdecl=subdecl3g from subdecl3g_termin,
but this sql has more precision because it mixes MF because it is mlxdecl=UM is 2-terminal (class=JOo and M=F) and gives examples
SELECT ''MF'' as gends,lcacctyp,class,numb,c.roword as caseord,t.case,termin,termexcep,COUNT(*),SUM(t.cnt),MIN(mword),cacctyp,ult FROM tempdbf1 t,case c ;
	WHERE mlxdecl=''UM'' AND c.case=t.case AND gend$''MF'';
	GROUP BY class,lcacctyp,numb,c.roword,t.case,termin,termexcep,cacctyp,ult;
	UNION SELECT ''N '' as gends,lcacctyp,class,numb,c.roword as caseord,t.case,termin,termexcep,COUNT(*),SUM(t.cnt),MIN(mword),cacctyp,ult FROM tempdbf1 t,case c ;
	WHERE mlxdecl=''UM'' AND c.case=t.case AND gend$''N'';
	GROUP BY class,lcacctyp,numb,c.roword,t.case,termin,termexcep,cacctyp,ult INTO CURSOR terminations_of_2terminal_declension
Note that UM is the only adjective declension for nom=JS but this declension can be used for proper names from this adjective
and there are 3 different noun declensions in JS
SELECT mlxdecl,class,COUNT(*),MIN(mword),MAX(mword) FROM parsedinfl WHERE mlemml=''L'' AND ''JS ''$mword AND case>'' '' GROUP BY mlxdecl,class
1T EUAGGELISTJS
NJ APELLJS
OM ADELFOTJS', 247, 15, N'u', 5, 24, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'verbs_whose_voice_GC_changed_inthe_project_to_elim_MP_verbs                     ', N'GRAMCORD_CHANG      ', N'VOIC      ', N'SELECT sslemma,lemma,COUNT(*),voic FROM gnt b,gc2 a,gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum AND g.gcchang=''P'' AND lxclass=''V'' AND SUBSTR(pars71,2,1)<>voic GROUP BY sslemma,lemma,voic INTO CURSOR verbs_whose_voice_GC_changed_inthe_project_to_elim_MP_verbs
', N'SELECT sslemma,lemma,COUNT(*),voic FROM gnt b,gc2 a,gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum AND g.gcchang=''P'' AND lxclass=''V'' AND SUBSTR(pars71,2,1)<>voic GROUP BY sslemma,lemma,voic INTO CURSOR verbs_whose_voice_GC_changed_inthe_project_to_elim_MP_verbs

In MP imperfect and perfect (ppart=5) the endings for the MP inflections are the same and are classified syntactically rather than morphologically by gramcord.
Even though middle is active and passive is passive, these verbs are frequently intransive or possibly deponents any way,
and it simplifies the morphology (especially the deponent morphology like poreuomai simplex family) to change the minority voice to the majority voice.

The following SQLs shows which verbs exactly were altered (simplified in voic) and that it was primarily a deponent project on 14 sslemmas.
	and that it was an extensive set of changes involving 217 inflections.
SELECT sslemma,lemma,COUNT(*),voic FROM gnt b,gc2 a,gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum AND g.gcchang=''P'' AND lxclass=''V'' AND SUBSTR(pars71,2,1)<>voic GROUP BY sslemma,lemma,voic INTO CURSOR temp10

SELECT a.sslemma,a.lemvoic,c.descr100,b.cnt,a.* FROM lexemev a,temp10 b,codes c WHERE c.colnam=''LEMVOIC '' AND c.code=a.lemvoic AND a.lemma=b.lemma ORDER BY a.lemvoic,a.lemma INTO CURSOR temp11

8Feb23 I was doing a transitivity projject on sslemma=iSTJMI and confirmed that my voice stats were the original gramcord stats because i hadn''t changed any ISTJMI voices.
Interestingly Gramcord had already sorted out that mess accidently since ISTJMI lacks ppart=5 and virtually imperfect, since that is where all the problems lie.


This SQL shows that virtually all the changes were to ppart=1 not ppart=5
SELECT ppart,SUM(cnto) FROM parsedinfl WHERE voic$''MP'' AND cnto>0 AND lxclass=''V'' GROUP BY ppart
*this SQL shows that there are 2829 MP in ppart=1 but only 703 in ppart=5', 248, 17, N'd', 5, 22, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'artic_anarthrous_distrib_of_substantival_nouns_by_adjunct_complement            ', N'GNT                 ', N'          ', N'SELECT a.acfpair,''a'' as art, ROUND(COUNT(*)/148.47,0),COUNT(*),a.descr FROM gnt g,acfpair a WHERE a.acfpair=g.acfpair AND class=''N'' AND dfunc=''S'' AND NOT EMPTY(art) GROUP BY a.acfpair,a.descr UNION SELECT a.acfpair,'' '' as art, ROUND(COUNT(*)/148.47,0),COUNT(*),a.descr FROM gnt g,acfpair a WHERE a.acfpair=g.acfpair AND class=''N'' AND dfunc=''S'' AND EMPTY(art) GROUP BY a.acfpair,a.descr INTO CURSOR artic_anarthrous_distrib_of_substantival_nouns_by_adjunct_complement', N'SELECT a.acfpair,''a'' as art, ROUND(COUNT(*)/148.47,0),COUNT(*),a.descr FROM gnt g,acfpair a;
	WHERE a.acfpair=g.acfpair AND class=''N'' AND dfunc=''S'' AND NOT EMPTY(art) GROUP BY a.acfpair,a.descr;
	UNION SELECT a.acfpair,'' '' as art, ROUND(COUNT(*)/148.47,0),COUNT(*),a.descr FROM gnt g,acfpair a;
	WHERE a.acfpair=g.acfpair AND class=''N'' AND dfunc=''S'' AND EMPTY(art) GROUP BY a.acfpair,a.descr;
	INTO CURSOR artic_anarthrous_distrib_of_substantival_nouns_by_adjunct_complement

Conclusions:
1 OP and substantivantiva modifiers (gen/app) are about neutral between articular/anarthrous
2 verb obj and subj are articular 2 to 1. Surprisingly not much difference.
3 predicate complemnts and vocatives are mostly anarthrous, not surprisingly.

SELECT * FROM gnt WHERE acfpair>'' ''
*72861
SELECT * FROM gnt WHERE acfpair>'' '' AND class+dfunc=''NS''
*14847 huge sample size
', 249, 53, N'd', 5, 14, N'D', N'acfpair,art kind of (t/f)', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjfunc_conjtyp_correl                                                         ', N'GNT                 ', N'CONJTYP   ', N'SELECT dfunc,conjfunc,COUNT(*),c.descr100,cc.conjtyp1,l.conjtyp,cc.descr,MIN(gntnum),MAX(gntnum),MIN(grel),MAX(grel),cc.conjfuncs FROM gnt g INNER JOIN lexeme l ;
	ON l.lemma=g.lemma INNER JOIN conjtyp cc ON cc.conjtyp=l.conjtyp LEFT OUTER JOIN codes c ON c.colnam=''CONJFUNC'' AND c.code=g.conjfunc;
	WHERE (dfunc=''C'' OR l.conjtyp>'' '' AND dfunc>'' '');
	GROUP BY dfunc,conjfunc,c.descr100,cc.conjtyp1,l.conjtyp,cc.descr,cc.conjfuncs into cursor conjfunc_conjtyp_correl
', N'SELECT dfunc,conjfunc,COUNT(*),c.descr100,cc.conjtyp1,l.conjtyp,cc.descr,MIN(gntnum),MAX(gntnum),MIN(grel),MAX(grel),cc.conjfuncs FROM gnt g INNER JOIN lexeme l ;
	ON l.lemma=g.lemma INNER JOIN conjtyp cc ON cc.conjtyp=l.conjtyp LEFT OUTER JOIN codes c ON c.colnam=''CONJFUNC'' AND c.code=g.conjfunc;
	WHERE (dfunc=''C'' OR l.conjtyp>'' '' AND dfunc>'' '');
	GROUP BY dfunc,conjfunc,c.descr100,cc.conjtyp1,l.conjtyp,cc.descr,cc.conjfuncs into cursor conjfunc_conjtyp_correl
', 250, 73, N'd', 5, 25, N'D', N'DFUNC,CONJTYP', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'conjfunc_3determinants                                                          ', N'GNT                 ', N'CONJFUNC  ', N'SELECT a.dfunc,a.grel,a.conjfunc,c.conjtyp1,c.conjtyp,a.semfunc,COUNT(*),c.descr,cc.descr100,COUNT(distinct l.lemma),MIN(l.lemma),MAX(l.lemma),c.conjfuncs FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma INNER JOIN conjtyp c ON c.conjtyp=l.conjtyp INNER JOIN codes cc ON cc.colnam=''CONJFUNC'' AND cc.code=a.conjfunc WHERE a.dfunc=''C'' GROUP BY a.dfunc,a.grel,c.conjtyp1,c.conjtyp,c.conjfuncs,c.descr,a.semfunc,a.conjfunc,cc.descr100 into cursor conjfunc_3determinants', N'SELECT a.dfunc,a.grel,a.conjfunc,c.conjtyp1,c.conjtyp,a.semfunc,COUNT(*),c.descr,cc.descr100,COUNT(distinct l.lemma),MIN(l.lemma),MAX(l.lemma),c.conjfuncs ;
	FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma INNER JOIN conjtyp c ON c.conjtyp=l.conjtyp INNER JOIN codes cc ON cc.colnam=''CONJFUNC'' AND cc.code=a.conjfunc ; 
	WHERE a.dfunc=''C'' GROUP BY a.dfunc,a.grel,c.conjtyp1,c.conjtyp,c.conjfuncs,c.descr,a.semfunc,a.conjfunc,cc.descr100 into cursor conjfunc_3determinants

These 3 determinants, gnt.grel,gnt.semfunc,lexeme.conjtyp are used by the syntxsql1 autopopulation routine to autopopulate gnt.conjfunc for all dfunc=C (scope)', 251, 73, N'd', 5, 54, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'the8articular_types_ofevery_gntword_by_dfunc                                    ', N'GNT                 ', N'ARTICULAR ', N'SELECT g.articular,g.dfunc,g.ART,g.ARTP,COUNT(*),g.periodcmpl,MIN(g.GNTNUM),a.descr FROM gnt g LEFT OUTER JOIN articular a ON a.art=g.art AND a.artp=g.artp  GROUP BY g.articular,g.dfunc,g.periodcmpl,g.ART,g.ARTp,a.descr into cursor the8articular_types_ofevery_gntword_by_dfunc', N'SELECT g.articular,g.dfunc,g.ART,g.ARTP,COUNT(*),g.periodcmpl,MIN(g.GNTNUM),a.descr FROM gnt g ;
	LEFT OUTER JOIN articular a ON a.art=g.art AND a.artp=g.artp  GROUP BY g.articular,g.dfunc,g.periodcmpl,g.ART,g.ARTp,a.descr
', 252, 53, N'd', 5, 33, N'A', N'UK=articular
UK2=art+artp', NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'correlate_casexcep_w_casedernum                                                 ', N'GNT                 ', N'CASEXCEP  ', N'SELECT c.casexctyp,cd.descr100,g.casexcep,COUNT(*),casedernum,c.descr,MIN(g.ntword),MIN(g.gntnum) FROM gnt g,casexcep c,codes cd WHERE cd.code=c.casexctyp AND cd.colnam=''CASEXCTYP'' AND c.casexcep=g.casexcep AND g.casexcep>'' '' GROUP BY c.roword,c.casexctyp,g.casexcep,casedernum,c.descr,cd.descr100 INTO CURSOR correlate_casexcep_w_casedernum', N'SELECT c.casexctyp,cd.descr100,g.casexcep,COUNT(*),casedernum,c.descr,MIN(g.ntword),MIN(g.gntnum) FROM gnt g,casexcep c,codes cd ;
	WHERE cd.code=c.casexctyp AND cd.colnam=''CASEXCTYP'' AND c.casexcep=g.casexcep AND g.casexcep>'' '';
	GROUP BY c.roword,c.casexctyp,g.casexcep,casedernum,c.descr,cd.descr100 INTO CURSOR correlate_casexcep_w_casedernum
	
There are 11 case exceptions and 10 derived case methods,
but all the exceptions occur on only 4 of the methods 
2 thirds of reports have rcase>'' '' where all caseder and casexcep occur. casexcep do not occur where rcase='' ''. rcase is the head driver of the caseder,casedernum,casexcep system.
The first 2 are autopopulated by syntxsql1.prg and casexcep is manually posted to satisfy the syntxsql1 constraints.
SELECT * FROM gnt WHERE report>'' ''
*72861
SELECT * FROM gnt WHERE report>'' '' AND casexcep>'' ''
*250
SELECT casexcep,COUNT(*) FROM gnt GROUP BY casexcep
WAIT WINDOW 183/2.5
Only 0.3% of coded report occurrences in GNT have casexcep, and 75% of those are casexcep=V where the nominative is used as the vocative, which most would not even count as an exception since it is the norm.
', 253, 18, N'd', 5, 14, N'D', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'rcase_by_casedernum_casexcep                                                    ', N'GNT                 ', N'RCASE     ', N'SELECT bkchapvers,fragment,rcase,b.case,b.caseder,b.casedernum,b.casexcep, b.gntnum,IIF(b.fragment=''D'',''D'','' '') as ddfrag, ;
	IIF(b.case='' '',''R '',IIF(b.case=b.caseder,''='',''N'')) as eq FROM gnt b,report r;
	WHERE b.report=r.report AND r.rcase>'' '' INTO CURSOR temp1
*55700
SELECT r.roword,a.rcase,a.casedernum,case,caseder,a.casexcep,eq,ddfrag,rcasedescr,casedescr,descr,COUNT(*),MIN(gntnum) ;
	FROM temp1 a INNER JOIN rcase r ON  a.rcase=r.rcase INNER JOIN casedernum n ON n.casedernum=a.casedernum ;
	LEFT OUTER JOIN casexcep x ON x.casexcep=a.casexcep;
	GROUP BY r.roword,a.rcase,a.casedernum,case,caseder,a.casexcep,rcasedescr,casedescr,eq,ddfrag,descr INTO CURSOR rcase_by_casedernum_casexcep
', N'This table, rcase_by_casedernum_casexcep, correlates rcase,case,caseder,casedernum,casexcep and discourse fragment for all declensional reports (rcase>'' '')
SELECT c.roword,r.rcase,c.rcasedescr,b.casedernum,d.casedescr,b.casedrctyp,b.casexcep,cd.descr100,COUNT(*),x.descr ;
	FROM gnt b INNER JOIN report r ON r.report=b.report AND r.rcase>'' '' INNER JOIN  rcase c ON r.rcase=c.rcase;
	INNER JOIN casedernum d ON d.casedernum=b.casedernum INNER JOIN codes cd ON cd.code=b.casedrctyp AND cd.colnam=''CASEDRCTYP'';
	LEFT OUTER JOIN casexcep x ON x.casexcep=b.casexcep ;
	GROUP BY c.roword,r.rcase,b.casedernum,cd.valord,b.casedrctyp,b.casexcep,c.rcasedescr,d.casedescr,cd.descr100,x.descr;
	into cursor rcase_by_casedernum_casexcep 
*43
For the big picture of report rcase method, along with casedernum method, of autopopulating caseder, the functional case of the declensional report,
	see colnam.comment under colnam=RCASE and CASEDER.
2 thirds of reports and gnt occurrances (all dfunc=S/J and somee dfunc=B and no dfunc=C) are declensional in function.
All declensional class must take a declensional report but 13% of declensional reports are nondeclensional by class.
A basic constraint is that all occurrence where case<>caseder are either direct discourse fragments or have casexcep coded. sqlnum=665.

An important constraint on the GC caseder (functional case) system is that if case<>caseder
	then it must be a direct discourse fragment or have gnt.casexcep coded to identify the kind of exception such as solecism or attraction.
select rcase_by_casedernum_casexcep
BROWSE LAST FOR casdrctyp$''Xxa''
see sqlnum=665
There are 51066 normal words (=), 4371 assignments (A) and 263 exceptions (xaXD) 
There are  4 different kinds of exceptions casedrctyp=xaXD. (only 53 of these are contradictions (casedrctyp=XD)
casedrctyp=D is a contradiction (case<>caseder) but not an exception because both case and caseder are true in a different sense.


**********former program before gnt.casedrctyp was introduced to simplify it from 80 to 43 rows

SELECT bkchapvers,fragment,rcase,b.case,b.caseder,b.casedernum,b.casexcep, b.gntnum,IIF(b.fragment=''D'',''D'','' '') as ddfrag, ;
	IIF(b.case='' '',''R '',IIF(b.case=b.caseder,''='',''N'')) as eq FROM gnt b,report r;
	WHERE b.report=r.report AND r.rcase>'' '' INTO CURSOR temp1
*55700
SELECT r.roword,a.rcase,a.casedernum,case,caseder,a.casexcep,eq,ddfrag,rcasedescr,casedescr,descr,COUNT(*),MIN(gntnum) ;
	FROM temp1 a INNER JOIN rcase r ON  a.rcase=r.rcase INNER JOIN casedernum n ON n.casedernum=a.casedernum ;
	LEFT OUTER JOIN casexcep x ON x.casexcep=a.casexcep;
	GROUP BY r.roword,a.rcase,a.casedernum,case,caseder,a.casexcep,rcasedescr,casedescr,eq,ddfrag,descr INTO CURSOR rcase_by_casedernum_casexcep
*80

***********************************

It has 80 rows divided into 3 groups
SELECT eq,SUM(cnt),COUNT(*) FROM rcase_by_casedernum_casexcep GROUP BY eq
1	caseder=case  case matches expected case														5127 occurrences 43 rows
2	caseder assigned from rcase/casedernum for non declensional class but declensional report 	4272,23
3	caseder<>case case different from expected case (either ddfrag or casexcep)					53,14

', 254, 18, N'p', 40, 80, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'enclinktyp_xref_2accrul2                                                        ', N'ENCLINKTYP          ', N'ENCLINKTYP', N'SELECT a.accsect,a.accrul2,a.descr,c.iacctypduo,c.enclinktyp,e.descr,b.accsect,COUNT(*),s.descr, MIN(STR(d.accrul2,2)+d.iacctypduo+d.caraptyp3),COUNT(distinct d.accrul2) FROM accrul2 a INNER JOIN carap c ON c.accrul2=a.accrul2 INNER JOIN enclinktyp e ON e.enclinktyp=c.enclinktyp INNER JOIN carap d ON c.gntnum+1=d.gntnum INNER JOIN accrul2 b ON b.accrul2=d.accrul2 INNER JOIN accsect s ON s.accsect=b.accsect GROUP BY c.enclinktyp,a.accsect,b.accsect,a.accrul2,a.descr,c.iacctypduo,e.descr,s.descr INTO CURSOR enclinktyp_xref_2accrul2', N'8Apr24
Enclitic links are all carap (contexual accent rule adjacent pairs) with iacctyp=e/E as second member 
	(even though accrul2 themselves are all named after the first member)
	and therefore carap.enclinktyp must be normalized to carap (GNT extension for accrul2) and cannot be elevated to accrul2 itself.
	
SELECT a.accsect,a.accrul2,a.descr,c.iacctypduo,c.enclinktyp,e.descr,b.accsect,COUNT(*),s.descr,;
	MIN(STR(d.accrul2,2)+d.iacctypduo+d.caraptyp3),COUNT(distinct d.accrul2) FROM accrul2 a INNER JOIN carap c ON c.accrul2=a.accrul2 ;
	INNER JOIN enclinktyp e ON e.enclinktyp=c.enclinktyp INNER JOIN carap d ON c.gntnum+1=d.gntnum ;
	INNER JOIN accrul2 b ON b.accrul2=d.accrul2 INNER JOIN accsect s ON s.accsect=b.accsect;
	GROUP BY c.enclinktyp,a.accsect,b.accsect,a.accrul2,a.descr,c.iacctypduo,e.descr,s.descr INTO CURSOR enclinktyp_xref_2accrul2
This sql shows the carap enclitic links from the perspective of the second (enclitic) member 
	(instead of the ordinary way from the first member), as given in carap.enclinktyp.
It shows that each of the 16 enclinktyp has one iacctypduo and 1 accsect of the enclitic 
	(encllinktyp is grouped by accsect in accsect order, encllinktyp # are deliberately chosen that way)
	and 1 accrul2 on the first member (excep that  enclinktyp=16 has accrul=1 or 2 for the first member)
Enclitic links are all extremely regular and orderly.
This view table includes the enclitic accsect, which is lacking in the enclinktyp.dbf master but could be put there.
', 255, 116, N'd', 20, 17, N'A', NULL, NULL);

INSERT INTO [view] ([VIEW], [FILNAM], [COLNAM], [COMMENT], [COMMENT2], [VIEWID], [FCNUM], [DISTRIBTYP], [IMPORT], [CNT], [VIEWSCOPE], [VIEWUK], [OBSOLESC]) VALUES (N'kaiwcjug                                                                        ', N'PARSEDINFL          ', N'PPMSLEMMA ', N'SELECT ptrunk,ppmslemma,mslemma,lemma,tens,voic,mood,ppart,mword,cjug,pars7,lemmaid,cnt FROM parsedinfl WHERE sslemma=''KAIW '' ORDER BY ppart,mslemma,parsord,mlemma INTO CURSOR kaiwcjug', N'SELECT ptrunk,ppmslemma,mslemma,lemma,tens,voic,mood,ppart,mword,cjug,pars7,lemmaid,cnt FROM parsedinfl ;
	WHERE sslemma=''KAIW '' ORDER BY ppart,mslemma,parsord,mlemma INTO CURSOR kaiwcjug
The KAIW simplex has 3 lemmas KAIW (6), EKKAIW (1), KATAKAIW (2). It has a perfect regular first aorist thematic omega present conjugation in 20 occurrences but has a second 6th principal part EKAJN for 4 passive future-aorist (these 4 are stem irregularities, not conjugation ending irregularities)
KAIW 6 principal part lemmas and 5 prinipal parts (2 for ppart=6 requiring 2 mslemma; KAIW and EKAJN), 
	no middle voice and no middle-passive active (ppart=4) and no variant mslemma<>sslemma except EKAJN.
The middle-passive future and aorist share the same regular sigmatic pp stem KAUS.
The EKAJN and EPAIJN (from PAUW) passive 2nd aorist (and future) occurrence are phonetically exceptional 
	in being the only verbs with the AJ vowel sylable juxtaposion.
	They have rhyming open roots KA and PA but lengthened in the 1st pp stem, but lengthened by a different semivowel.
It is so singular that the juxtaposition has survived into modern Greek in this verb.
KLAIW, PAIW, PTAIW also occur in GNT. These verbs show the AU ablaut in the 2nd and 5th principal parts but lack any 6th principal parts.
PTAIW retains AIS in aorist
EPAJN and EKAJN are the the only open 2nd aorist 6th priciple parts besies EFUJN an ERRUNJ (from REW). 
Most such passive 2nd aorist 6th pp stems are closed or capped because Greek tries to avoid run-on syllables (no intervening consonants or semivowels) unlessed the stem is capped with EU, OU or contract vowels.

The simplex pricipal parts are
1 KAIW
2 KAUSW
3 EKAUSA
5 KEKAUMAI
6a EKAUQJN
6b EKAJN
', 256, NULL, N'd', 5, 33, N' ', N'MWORD=UK but not order', NULL);

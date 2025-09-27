INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'avg_dep_per_lxclass                               ', N'average number of dependents per lxclass in completed sentences                                     ', N'SELECT l.lxclass,l.lxclassnam,l.pct as pct_of_lxclass,l.lxcat,sum(a.depcnt) as dep_cnt,count(*),ROUND(sum(a.depcnt)/count(*),3) as avg_dep_per_lxclass FROM gnt a,lxclass l WHERE a.lxclass=l.lxclass AND periodcmpl=''P''  GROUP BY l.roword,l.lxclass,l.lxclassnam,l.lxcat,l.pct into cursor avg_dep_per_lxclass', N'Conclusion:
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
*number of head words by lxclass in completed periods
**SELECT count(*),a.lxclass from gnt a,gnt b WHERE a.periodcmpl=''P'' AND a.class>'' '' AND a.gntnum=b.hdptr GROUP BY a.lxclass INTO CURSOR cntlxclassdep

*number of words by lxclass in completed sentences
**SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

', N'd', 1);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pct_of_lxclass_with_dep                           ', N'percent of syntagmas per lexical class                                                              ', N'SELECT l.lxclass,l.lxclassnam,l.pct as pct_of_lxclass,l.lxcat,sum(IIF(a.depcnt>0,1,0)) as syntagma_cnt,count(*),ROUND(sum(100*IIF(a.depcnt>0,1,0))/count(*),1) as syntagma_pct FROM gnt a,lxclass l WHERE a.lxclass=l.lxclass AND periodcmpl=''P''  GROUP BY l.roword,l.lxclass,l.lxclassnam,l.lxcat,l.pct into cursor percent_of_syntagmas_per_lxclass', N'Conclusion: the percent of lxclass with dependents is a clear, if not significant, discriminator of organizer classes from standard and conjunctive categories.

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

', N'd', 2);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pct_of_lxclass_with_obj                           ', N'percent of lxclass with objects                                                                     ', N'*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt where periodcmpl=''P'' AND class>'' '' and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''O'' ) GROUP BY lxclass INTO CURSOR cntlxclassobj

SELECT ROUND(a.cnt*100/b.cnt,0) as pct,c.*,e.lxcat,e.cattyp FROM cntlxclassobj a,cntlxclass b,lxclass c,cat e WHERE c.lxcat=e.lxcat AND a.lxclass=c.lxclass AND a.lxclass=b.lxclass  ORDER BY c.roword INTO cursor pct_of_lxclass_with_dep', N'taking objects is the main discriminator between organizer use comparison words and the other two use comparison types (standard and conjunctive).

(dependent, a.gntnum=b.hdptr, with b.report.spart=M)

 ', N'd', 3);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pct_of_lxclass_with_modif                         ', N'percent of lxclass with modifiers                                                                   ', N'*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass INTO CURSOR cntlxclass

*number of dependents by lxclass in completed sentences
SELECT count(*),lxclass from gnt where periodcmpl=''P'' AND class>'' '' and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''M'' ) GROUP BY lxclass INTO CURSOR cntlxclassmod

SELECT ROUND(a.cnt*100/b.cnt,0) as pct,c.*,d.cat,e.cattyp FROM cntlxclassmod a,cntlxclass b,lxclass c,lxclass10 d,cat e WHERE d.cat=e.cat AND c.lxclass10=d.lxclass10 AND a.lxclass=c.lxclass AND a.lxclass=b.lxclass  ORDER BY c.roword INTO cursor pct_of_lxclass_with_mod
', N'Modifiers are special to nouns. 72% of nouns have modifiers.
Adjectives, Generic pronouns and participles also sometimes have articles and a few other modifiers.
Other classes are substantivized by modifiers at low levels.
see distrib.dbf under modifiers



', N'd', 4);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pct_of_lxclass_with_obj_and_mod                   ', N'percent of lxclass with both objects and modifiers                                                  ', N'*number of dependents by class in completed sentences
SELECT count(*),lxclass,class from gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY lxclass,class INTO CURSOR cntclass

*number of dependents by class in completed sentences
SELECT count(*),lxclass,class from gnt where periodcmpl=''P'' AND class>'' '' and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''M'' ) and gntnum in (SELECT a.hdptr from gnt a,report r WHERE  a.report=r.report AND r.acdfunc=''O'' ) GROUP BY lxclass,class INTO CURSOR cntclassacdfunc

SELECT x.class,ROUND(a.cnt*100/b.cnt,0) as pct,c.*,d.cat,e.cattyp FROM class x,cntclassacdfunc a,cntclass b,lxclass c,lxclass10 d,cat e WHERE d.cat=e.cat AND c.lxclass10=d.lxclass10 AND a.lxclass=c.lxclass AND a.class=b.class  AND a.class=x.class ORDER BY x.roword INTO cursor pct_of_lxclass_with_mod_and_obj
', N'The only classes that take both modifiers and objects are
p preposition (12%)
n infinitive (6%)
P preposition (5%)
M imporper preposition (2%)
', N'd', 5);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lemprofil_with_2_lexart                           ', N'lemprofil_with_2_lexart                                                                             ', N'SELECT * from lexeme WHERE lemma in (SELECT lemma FROM lexeme GROUP BY lemma HAVING count(*)>1) ORDER BY lemma,lexart INTO CURSOR lemma_with_2_lexart', NULL, N'd', 6);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ssmpl_wth_2plus_lexeme                            ', N'slemprofil-lexdif with 2 or more lemprofil-lexdif                                                   ', N'SELECT * from lexeme WHERE lxclass<>''V'' AND sslemma-ssart in (SELECT sslemma-ssart FROM lexeme GROUP BY sslemma,ssart HAVING count(*)>1) ORDER BY sslemma,ssart,lemma INTO CURSOR sslemma_wth_2plus_lemma_lexdif', N'29Aug12 slemprofil.dbf is now obsolete and files does not show that it was replaced.
It was used to group comparative/superlative/positive (and possibly other lexeme groupings)
lexeme.cmpr shows comparative and superlative,
but its colnam.comment does not reveal how the three lexemes are grouped into a superlexeme
', N'd', 7);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'inflections_w_ambiguous_lexeme                    ', N'syntactical inflections require syntax to identify their lexeme uniquely                            ', N'SELECT mword,count(*),MIN(mlemma+mart),MAX(mlemma+mart) FROM parsedinfl WHERE cnt>0 HAVING count(distinct mlemma+mart)>1 GROUP BY mword INTO CURSOR inflections_w_ambiguous_lexeme', N'There are 17587 inflections (1Jan10)
57 (0.3%) are syntactic(ambiguous).
However, that 0.3% contains forms over 5% of the NT including AUTOS.
In a way, it seems that it would be better to fold the personal AUTOS in with the generic AUTOS as one class,
and eliminate most of the syntaxis rate. However, that is a mere trade-off. Giving AUTOS one class=o would cause the inversion rate to skyrocket. Most inversions would be from AUTOS. It would swamp the existing inversion rate.



SELECT DISTINCT iword,iprofil FROM inflection

SELECT DISTINCT iword,iprofil FROM inflection WHERE isyntmorph=''S''

**********old sql


SELECT b.iword,b.iprofil,b.lemma,b.lexart,b.parshdwd,count(*) FROM inflection a,gnt b WHERE a.isyntmorph=''S'' AND b.class>'' '' AND a.parshdwd=b.parshdwd AND a.lexart=b.lexart AND a.iword=b.iword AND a.iprofil=b.iprofil GROUP BY b.iword,b.iprofil,b.lemma,b.lexart,b.parshdwd 
', N'd', 8);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pct_ambiguity_in_syntactical_lexemes              ', N'pct_ambiguity_in_syntactical_lexemes                                                                ', N'SELECT ntword,count(*),MIN(lemma+lexart+lxclass),MAX(lemma+lexart+lxclass) FROM gnt WHERE ntword>'' '' AND lemma<>''AUTOS '' GROUP BY ntword HAVING count(distinct lemma+lexart)>1 INTO CURSOR pct_ambiguity_in_syntactical_lexemes', N'Obsolete sql prior to the morphological interface:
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
', N'd', 9);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ihustyp_ptc                                       ', N'nondefault rate=8%                                                                                  ', N'SELECT usctyp,ROUND(sum(cnt)/386.24,0) as ptc FROM hcusc GROUP BY usctyp INTO CURSOR hcustyp_ptc', NULL, N'd', 10);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'dustyp_ptc                                        ', N'replacement_rate=9%                                                                                 ', N'SELECT usctyp,ROUND(sum(cnt)/386.24,0) as ptc FROM dusc GROUP BY usctyp INTO CURSOR dustyp_ptc', NULL, N'd', 11);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'report_by_acfpair_hgrel_decladv                   ', N'report_by_acfpair_hgrel_decladv                                                                     ', N'SELECT r.roword3,r.acfpair,r.hgrel,r.report,r.decladv,count(*),SPACE(30) as decladvnam FROM report r,gnt a WHERE a.report=r.report AND a.periodcmpl=''P'' AND EMPTY(r.decladv) GROUP BY r.roword3,r.acfpair,r.hgrel,r.report,r.decladv UNION SELECT r.roword3,r.acfpair,r.hgrel,r.report,r.decladv,count(*),LEFT(descr,30) as decladvnam FROM report r,gnt a,codes c WHERE c.colnam=''DECLADV'' AND r.decladv=code AND a.report=r.report AND a.periodcmpl=''P'' GROUP BY r.roword3,r.acfpair,r.hgrel,r.report,r.decladv,descr into cursor report_by_acfpair_hgrel_decladv', N'1-row per report an ordering of report with pct.

SELECT MIN(cnt),MAX(cnt),avg(cnt) FROM tempx
The big 10 reports are used over 1000 times each.

sql''s prior to 29Aug12


SELECT r.fpair,r.hgrel,r.acdfunc,r.report,r.decladv,count(*) FROM report r,gnt a WHERE a.report=r.report AND a.periodcmpl=1 GROUP BY r.roword3,r.fpair,r.decladv,r.hgrel,r.acdfunc,r.report into cursor report_pct_by_fpair_decladv_acdfunc_hgrel

SELECT r.acfpair,r.hgrel,r.report,r.decladv,count(*) FROM report r,gnt a WHERE a.report=r.report AND a.periodcmpl=1 GROUP BY r.roword3,r.acfpair,r.hgrel,r.report,r.decladv into cursor report_by_acfpair_dhgrel_decladv', N'd', 12);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pct_voice_per_verbtype                            ', N'pct_voice_per_verbtype                                                                              ', N'SELECT v.verbtype1,l.verbtype,count(*),v.descr,ROUND(sum(IIF(a.voic=''M'',1,0))*100/count(*),0) as mid,ROUND(sum(IIF(a.voic=''P'',1,0))*100/count(*),0) as pas from gnt a INNER JOIN lexemev l on a.lemma=l.lemma LEFT OUTER JOIN verbtype v ON l.verbtype=v.verbtype GROUP BY v.roword,v.verbtype1,l.verbtype,v.descr into cursor pct_voice_per_verbtype', NULL, N'd', 13);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'acdfunc_fpair                                     ', N'acdfunc_fpair                                                                                       ', N'SELECT r.acdfunc,s.descr,a.fpair,f.rdescr,count(*),ROUND(count(*)/406.8,1) as pct,count(distinct r.report),MIN(r.report),MAX(r.report)  FROM gnt a INNER JOIN report r ON a.report=r.report LEFT OUTER JOIN acdfunc s ON r.acdfunc=s.acdfunc LEFT OUTER JOIN fpair f ON a.fpair=f.fpair WHERE a.periodcmpl=''P'' AND a.class>'' '' GROUP BY s.roword,f.roword,f.roword,r.acdfunc,s.descr,a.fpair,f.rdescr INTO CURSOR acdfunc_fpair', N'Here is a variant of the 22 frel-spart
SELECT a.frel,r.spart,f.rdescr,s.mdescr,count(*),ROUND(count(*)/406.8,1) as pct,count(distinct r.report),MIN(r.report),MAX(r.report) FROM gnt a,report r,frel f,spart s WHERE a.report=r.report AND a.periodcmpl=1 AND a.tgntnum=0 AND a.ellips='' '' AND r.frel=f.frel AND r.spart=s.spart GROUP BY f.roword,a.frel,s.roword,r.spart,f.rdescr,s.mdescr
', N'd', 14);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'correlate_negmorul_with_cnstnumpart_mv2           ', N'correlate_negmorul_with_cnstnumpart_mv2                                                             ', N'SELECT c.negmorul,c.cnstnum,c.cnstpart,d.mv2neg,count(*) from gnt a,cnstpart5 b,cnstpmast c,mv2neg5 d WHERE a.negptr>0 AND a.gntnum=b.gntnum AND c.cnstnum=b.cnstnum AND c.cnstpart=b.cnstpart AND c.negmorul>'' '' and a.gntnum=d.gntnum GROUP BY c.negmorul,c.cnstnum,c.cnstpart,d.mv2neg INTO CURSOR correlate_negmorul_with_cnstnumpart_mv2', NULL, N'd', 15);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'completed_chapters                                ', N'completed_chapters                                                                                  ', N'SELECT a.bkchap,MIN(c.periodcmpl),MAX(periodcmpl) FROM chapsen a,senp b,period c WHERE a.senp=b.senp AND b.period=c.period GROUP BY c.bk,a.bkchap HAVING MIN(c.periodcmpl)=''P'' into cursor completed_chapters', N'Old sql
SELECT b.bk,b.chap FROM gnt a,chap b WHERE a.class>'' '' and LEFT(a.bkchapvers,4)=b.chap GROUP BY b.bk,b.chap HAVING MIN(a.periodcmpl)=1  AND MIN(a.refcmpl)=1 into cursor completed_chapters', N'd', 16);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'percent_completed_chapters                        ', N'percent_completed_chapters                                                                          ', N'*Note that there are 5802 periods but 5810 period-chapters, so 8 periods strattle chapters.
*So there is not a 1-1 relation between chapters and periods.
*There IS a 1-1 relation between chapters and ISN''s, but the number of ISN''s per chapter is unknown for uncompleted chapters.
SELECT a.bk,a.chap,count(*),sum(b.periodcmpl),round(sum(b.periodcmpl)*100/count(*),0) as pct FROM chapperiod a,period b WHERE a.bk=b.bk AND a.period=b.period GROUP BY a.bk,a.chap into cursor percent_completed_chapters
', NULL, N'd', 17);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'attraction                                        ', N'attraction                                                                                          ', N'SELECT * FROM gnt WHERE caseder>'' '' AND lemma=''OS '' AND caseder<>case INTO CURSOR attraction', N'SELECT * from gnt a,exapproved b WHERE a.gntnum=b.gntnum AND INLIST(b.sqlnum,90,435) AND a.phras2=''RP'' INTO CURSOR attraction
*The first sql is a little broader, containing some periodcmpl=0.', N'c', 18);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'nonstandard_reason_distrib                        ', N'nonstandard_reason_distrib                                                                          ', N'SELECT p.stdm,p.nstreas,r.descr,count(*) from gnt a,parsedinfl p,nstreas r WHERE p.nstreas=r.nstreas AND a.ntword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma AND p.nstreas>'' '' GROUP BY r.roword,p.stdm,p.nstreas,r.descr into cursor nonstandard_reason_distrib', N'17Dec13
The discribution was originally called interesting_contextual_variants.
However, there are no interesting contextual variants. There are 12 kinds of contextual variants (see nstreas.stdm=C), and they are all ordinary.
SELECT a.*,b.descr from nstword a,nstreas b WHERE a.nstreas1=b.nstreas AND b.contextual=''N'' AND not nstreas1$''NS'' ORDER BY nstreas1 into cursor interesting_contextual_variants
Fixed up it would be
SELECT a.*,b.descr from nstwords a,nstreas b WHERE a.nstreas=b.nstreas AND b.stdm=''C'' AND not a.nstreas$''NS'' ORDER BY a.nstreas into cursor interesting_contextual_variants
But this so long as to be meaningless.
So I just did a distribution of variants by nstreas, like the row for into=NSTREAS in cnt.cnt


see CWORD
Remember that standardization is an alternate process to conjugation/declension/lematization/sublematization and to the exception classification (augexcep,backexcep,termexcep) and seconding classification (secaug,secptrunk,secjug) for verbs mostly.
', N'd', 19);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'distrib_lemma_termin_cjug_pars7                   ', N'distrib_lemma_termin_cjug_pars7                                                                     ', N'SELECT stdm,ppart,pars7,termin,MIN(cjug),MAX(cjug),count(distinct cjug),count(*),MIN(mword),MAX(mword) FROM PARSEDINFL WHERE LXCLASS=''V'' AND ''2''$lemmaid AND cjug<>''y'' GROUP BY ppart,PARS7,stdm,termin union SELECT stdm,ppart,pars7,termin,MIN(cjug),MAX(cjug),count(distinct cjug),count(*),MIN(mword),MAX(mword) FROM PARSEDINFL WHERE LXCLASS=''V'' AND ''2''$lemmaid AND cjug=''y'' GROUP BY ppart,PARS7,stdm,termin INTO CURSOR distrib_lemma_termin_cjug_pars7', N'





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
	INTO CURSOR distrib_lemma_termin_cjug_pars7', N'd', 20);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'substantival_grel                                 ', N'substantival_grel                                                                                   ', N'SELECT a.dfunc,r.dchfunc,a.acfpair,r.grel1,a.grel,g.roword,g.descr,count(*) FROM gnt a,report r,grel g WHERE a.periodcmpl=''P'' AND a.grel=g.grel AND a.dfunc=''S'' AND a.report=r.report GROUP BY g.roword,a.dfunc,r.dchfunc,a.acfpair,r.grel1,a.grel,g.descr into cursor substantival_grel', N'although adverbial and conjunctive grammatical relations (grel) often have unspecified hfunc, substantival grammatical relaitons all fall under particular acdfunc-hfunc, which are ordered consistently and naturally.
', N'd', 21);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'grel_by_dchfunc_distrib                           ', N'grel_by_dchfunc_distrib                                                                             ', N'SELECT a.dfunc,r.dchfunc,a.acfpair,r.grel1,a.grel,g.roword,g.descr,count(*) FROM gnt a,report r,grel g WHERE a.periodcmpl=''P'' AND a.grel=g.grel AND a.report=r.report GROUP BY g.roword,a.dfunc,r.dchfunc,a.acfpair,r.grel1,a.grel,g.descr into cursor grel_by_dchfunc_distrib', NULL, N'd', 22);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'articular_syntagma_type_position                  ', N'articular_syntagma_type_position                                                                    ', N'SELECT a.asmpos,a.asmtyp,t.descr,a.asmtyppos,a.descr,count(*),ROUND(count(*)/91.63,0) as pct FROM asmtyppos a,gnt b,asmtyp t WHERE a.asmtyp=t.asmtyp AND a.asmtyppos=b.asmtyppos AND periodcmpl=''P'' GROUP BY a.asmpos,a.roword,a.asmtyp,t.descr,a.asmtyppos,a.descr into cursor articular_syntagma_type_position', NULL, N'd', 23);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'intimlev_acdfunc_dependent_component_distrib      ', N'intimlev_acdfunc_dependent_component_distrib                                                        ', N'SELECT x.corelev,a.intimlev,x.descr,f.ac,r.acdfunc,f.descr,count(*) FROM gnt a,report r,intimlev x,acdfunc f WHERE a.report=r.report AND a.intimlev=x.intimlev AND hdptr>0 AND periodcmpl=''P'' AND r.acdfunc=f.acdfunc GROUP BY x.roword,x.corelev,a.intimlev,x.descr,f.ac,r.acdfunc,f.descr INTO CURSOR intimlev_acdfunc_dependent_component_distrib', NULL, N'd', 24);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'determiner_view                                   ', N'determiner_view                                                                                     ', N'SELECT lxclass,determ,pronadj,predpos,count(*),MIN(lemma),MAX(lemma) FROM lexeme WHERE (determ>'' '' OR lxclass=''o'' OR NOT EMPTY(pronadj)) GROUP BY lxclass,determ,pronadj,predpos into cursor determiner_view', NULL, N'd', 25);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'conjugations                                      ', N'conjugations                                                                                        ', N'SELECT b.lxcjug,a.descr,MAX(b.mlemma) mlexeme_example,count(distinct b.mlemma+b.mart) as mlexeme_cnt,sum(b.cnt) as occurrence_cnt,count(*) as inflection_cnt FROM lxcjug a,parsedinfl b WHERE a.lxcjug=b.lxcjug AND lxclass=''V'' GROUP BY a.roword,b.lxcjug,a.descr into cursor conjugations', NULL, N'd', 26);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'stdm_distrib                                      ', N'distribution of inflection types per stdm                                                           ', N'SELECT b.stdm,a.descr,sum(b.cnt) ntoccurrences,sum(b.mstcnt) stoccurrences,count(*) as inflections FROM stdm a,parsedinfl b WHERE a.stdm=b.stdm GROUP BY b.stdm,a.descr INTO CURSOR stdm_distrib', NULL, N'd', 27);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'head_verbs_of_complementary_adverbl_infinitives   ', N'head_verbs_of_complementary_adverbl_infinitives                                                     ', N'SELECT a.*,r.acfpair,r.descr,r.grel from lxrepdtrm a,report r,repset s WHERE a.repset=r.report AND a.repset=s.repset AND INLIST(s.lxdtrmtyp,20,22) ORDER BY a.repset,a.lemma into cursor head_verbs_of_complementary_adverbl_infinitives', N'23Dec15
The following sql shows that this distribution is incomplete and does not make sense.
This is the only distrib with lxrepdtrm.
I want to get rid of lxrepdtrm and replace it with hlemrepsem/lemrepsem because repset is a confusing dangling concept.
So since this row of distrib is useless, it can be deleted.

SELECT dfunc,acfpair,grel,count(*) FROM gnt WHERE class=''n'' AND hclass$''fnp'' AND grel>'' '' GROUP BY dfunc,acfpair,grel
', N'c', 28);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'transitive_case_grel_verbtype_predtyp_correlation ', N'transitive_case_grel_verbtype_predtyp_correlation                                                   ', N'SELECT b.case,b.grel,l.verbtype,r.predtyp,count(*) ,round(count(*)/35.04,0) as ptc FROM gnt a,gnt b,report r,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.report=r.report AND b.grel$''DO   ,GO   ,DATOB'' AND b.case=b.caseder AND b.report<>''PRTVG'' AND verbtype<>''M''  AND b.case>'' '' GROUP BY b.case,b.grel,l.verbtype,r.predtyp into cursor transitive_case_grel_verbtype_predtyp_correlation', NULL, N'd', 29);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'toc_of_grammatical_relations_per_class            ', N'toc_of_grammatical_relations_per_class                                                              ', N'SELECT n.class,n.acfpair,n.grel,n.report,count(*),ROUND(count(*)/418.02,0) as pct FROM gnt n,class c,report r where n.report=r.report AND n.class=c.class AND n.class>'' '' AND n.periodcmpl=''P'' GROUP BY c.roword,n.class,r.roword3,n.acfpair,n.grel,n.report INTO CURSOR toc_of_grammatical_relations_per_class', NULL, N'd', 30);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'predtyp2_distrib                                  ', N'predtyp2_distrib                                                                                    ', N'SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,c.descr,q.preddescr,p.acdfunc FROM gnt a, predtyp2 p,predtyp q,adjcomp c WHERE c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,c.descr,q.preddescr,p.acdfunc INTO CURSOR predtyp2_distrib', N'SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,q.predtyp,q.fthruord,c.descr,q.preddescr FROM gnt a, predtyp2 p,predtyp q,adjcomp c WHERE c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,q.predtyp,q.fthruord,c.descr,q.preddescr INTO CURSOR predtyp2_distrib2

This adds the basic fthruord and predtyp codes

*******
SELECT a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,count(*),ROUND(count(*)/82.84,0) as pct,c.descr as acdescr,q.preddescr,p.acdfunc,d.descr as acddescr FROM gnt a, predtyp2 p,predtyp q,adjcomp c,acdfunc d WHERE p.acdfunc=d.acdfunc AND c.adjcomp=q.adjcomp AND p.predtyp=q.predtyp AND a.predtyp2=p.predtyp2 AND a.predtyp2>0 GROUP BY a.predtyp2,p.linkv,c.transin,p.truepass,q.adjcomp,c.descr,q.preddescr,p.acdfunc,d.descr INTO CURSOR predtyp2_distrib

This adds the adfunc descr', N'd', 31);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'distrib_acfpair_grel                              ', N'distrib_acfpair_grel                                                                                ', N'SELECT a.acfpair,a.grel,g.descr,count(*) FROM gnt a,grel g,acfpair f WHERE a.acfpair=f.acfpair AND a.grel=g.grel AND periodcmpl=''P'' GROUP BY f.roword,g.roword,a.acfpair,a.grel,g.descr INTO CURSOR distrib_acfpair_grel', N'SELECT a.acfpair,a.grel,g.descr,count(*) FROM gnt a,grel g WHERE a.grel=g.grel AND periodcmpl=1 GROUP BY g.roword,a.acfpair,a.grel,g.descr INTO CURSOR distrib_acfpair_grel
an interesting order variant
', N'd', 32);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'correlate_adjcomp_with_acdfunc                    ', N'correlate_adjcomp_with_acdfunc                                                                      ', N'SELECT r.acdfunc,q.adjcomp,count(*),MIN(b.gntnum) from gnt a,gnt b,predtyp2 p,predtyp q,report r WHERE a.chiefpd=b.gntnum AND b.report=r.report AND a.predtyp2=p.predtyp2 AND p.predtyp=q.predtyp GROUP BY r.acdfunc,q.adjcomp into cursor correlate_adjcomp_with_acdfunc', NULL, N'd', 33);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'tis_distrib                                       ', N'tis_distrib                                                                                         ', N'SELECT a.lemma,a.interrog,a.clitic,i.cacctyp,i.accent,a.dfunc,count(*),MIN(report),MAX(report) FROM gnt a,infl i WHERE a.ntword=i.mword AND lemma=''TIS'' AND dfunc>'' '' GROUP BY a.lemma,a.interrog,a.clitic,i.cacctyp,i.accent,a.dfunc into cursor tis_distrib', NULL, N'd', 34);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'oxytone_grave_and_second_accent                   ', N'oxytone_grave_and_second_accent                                                                     ', N'SELECT a.accrul2,c.descr100,count(*) FROM gnt a,codes c WHERE a.accrul2=c.code AND c.colnam=''ACCRUL2'' GROUP BY c.valord,a.accrul2,c.descr100 into cursor oxytone_grave_and_second_accent', N'*previous sql prior to 17Dec13
SELECT a.accrul2,a.accent,a.cacctyp,count(*),b.descr,MIN(gntnum) FROM tempdbf1e a,accrul2 b WHERE a.accrul2=b.accrul2 AND a.class>'' '' GROUP BY a.accrul2,a.accent,a.cacctyp,b.descr INTO CURSOR oxytone_grave_and_second_accent', N'd', 35);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'special_condition_clitics                         ', N'special_condition_clitics                                                                           ', N'SELECT a.lemma,a.ntword,a.clitic,a.accrul,b.descr,count(*) FROM gnt a,accrul b WHERE a.accrul=b.accrul AND INLIST(a.accrul,84,85,86,88) GROUP BY a.lemma,a.ntword,a.clitic,a.accrul,b.descr into cursor special_condition_clitics', N'What are nonclitics and clitics (enclitics or proclitics) and the associated nonclitic, paroxytone ESTIN?
The 38 clitics in 17 lemmas are listed by lemma-stword in clitics.dbf, along with whether they are enclitic or proclitic.
Each mlexeme-stword represents one mlexeme-pars7.
Each mlexeme-stword may have several lemma-ntword, nonstandard variants.
Some mlexeme are entirely clitic, but O, EIMI,FJMI,SU are partly clitic and partly not.
Usually, if the standard word is a clitic, all nonstandard variants are clitics.
EMOU,EMOI,EME are nonclitic variants of MOU,MOI,ME, but these belong to a different mlexeme.
Paroxytone ESTIN is the associated nonstandard variant of oxytone ESTIN.
It is the only mlexeme-pars7 that is partly enclitc and partly nonclitic.
Both forms of the stword are in the enclitic system but paroxytone ESTIN is popularly considered nonclitic.

What are special condition clitics?
They are clitics that take accents for reasons beyond the universal reasons.

What are the universal reasons that clitics take accents?
Rule=83 enclitic follows a punctuation and is oxytone.
Rule=83 ESTIN follows the punctuation and is paroxytone.
Rule=82 disyllabic enclitics has the ultima accent if preceded by proparoxytone
			except that rarely ESTIN may be made paroxytone by the editor.
Rule=81 enclitic or proclitic is oxytone accute if the following word is enclitic and not disabled by special conditions

So again, what are special conditions that cause special condition clitics to take the accents?
Rule=84 





*************obsolete documentation and sql prior to 29Mar13
when the distrib was called ambiguous_clitic_rules   
SELECT a.cliticrul,a.lemma,a.clitic,c.descr,count(*) FROM gnt a,cliticrul c WHERE a.cliticrul=c.cliticrul  GROUP BY c.roword,a.cliticrul,a.lemma,a.clitic,c.descr into cursor ambiguous_clitic_rules




The real rules are 51,52,53,54 (the specially nonclitic occurrences of the 10 ambiguous standard inflections. Rules 5 and 6 are just the unambiguous ones. 1,2,3,4 are just the enclitic defaults for the ambiguous ones.
91,92,94 are the editor emphasis.
11,14 are the irregular ones, where the editor did not emphasize them as nonclitic, even though the rules 51-54 do.

See more info in cliticrul.prg
', N'd', 36);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'nonattribute_resolution_of_report_determination   ', N'nonattribute_resolution_of_report_determination                                                     ', N'SELECT r.represol,r.represol2,a.case,a.caseder,s.rcase,s.descr,r.descr,a.acfpair,r.acfpair,count(*) FROM gnt a,represol2 r,represol s WHERE r.represol=s.represol AND a.represol2=r.represol2 GROUP BY r.roword,r.represol,r.represol2,a.case,a.caseder,s.rcase,a.acfpair,s.descr,r.acfpair,r.descr INTO CURSOR nonattribute_resolution_of_report_determination', N'The (obscure but critical) purpose of  gnt.represol2
The purpose of represol2 is for repderiv.prg only (report derivation). And the purpose of repderiv.prg is not to derive the reports originally. It only runs through them to see if it agrees with the reports that were already determined by the coder before in conformity with the constraints in syntxsql.dbf by syntx1/2.prg. The purpose of repderiv is to prove that most reports COULD be derived programmatically for FGEGNT attributes supplemented by represol2. It is a secondary method of confirming that report is systematically derivable, not arbitrary. And it ties the licensing factors to the functional result (report) to show how syntax is lexically licensed, not arbitrary coding choices.  The derivation process and licensing were invented long after the reports were invented and posted to gnt.dbf, but it bolstered the level of objectivity of the reports. So it increased their creditibility, consistency and defensibility and thus the quality of FGEGNT beyond the level already supplied by constraints in syntxsql.dbf. Since the hdptr and functional report are the very heart of the entire FGEGNT syntax, the value of confirmation by repderiv.prg  and licensing should not  be underrated. And oddly, the flimsy little, hard-to-understand-why represol2 is a sine qua non of that repderiv.prg report confirmation/derivaiton process.

GNT.REPRESOL2 represents the answers to the coding of 2.5% of the reports that cannot be derived programmatically by repderiv.prg. Represol2>0 is a parallel to report and so apparently unnecessary and circular. Most reports can be determined programmatically without represol2 from attributes like dfunc,hfunc,dclass,hclass, the lexical licensing tables like lxrepdtrm.dbf, lexemev.verbtype, etc. However, if 2.5% of the words are coded directly with a cheating factor represol2 (more or less directly telling the repderiv.prg the answer) then repderiv.prg can parley that small bit of info into the derivation/determination of all reports. This is because the 2.5% of gnt.dbf represents the exceptions, whereas the uncoded (represol2=0) part is assumed to have the default. So probably about 10% of the reports could not be exactly derived from attributes (that to not assume report circularly) without the assist of represol. Although there are 30 some different types of direct report identification (represol2), this distribution shows that 80% of the direct answers (represol2) fall into one of four kinds
1. morphological genitive following morphological genitive is appositive instead of functional genitive.
2. nominative is call or predicate nominative, not subject
3. caseless subject of a verb, not some other grammatical report
4. accusative subject of an infinitive, not DO.

Note that the direct report determinations (represol2) are arranged by represol by case and acfpair, first case=N,G,D,A, then declensional appositives and locatives, then verbs then undeclined. And this outline order/organization is enforced by represol2.roword.

', N'd', 37);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'pronoun_types                                     ', N'pronoun_types                                                                                       ', N'SELECT l.lxclass,l.prontyp,a.descr100,l.lexart,l.lemma,sum(l.cnt) FROM codes a, lexeme l WHERE a.code=l.prontyp AND a.colnam=''PRONTYP '' GROUP BY a.valord,l.prontyp,l.lexord,l.lemma,a.descr100,l.lxclass,l.lexart into cursor pronoun_types', N'SELECT p.class,p.parsclass,MIN(p.pers),MAX(pers),c.descr100,l.prontyp,p.lexart,p.lemma,sum(p.cnt) FROM parsedinfl p INNER JOIN lexeme l ON  p.lemma=l.lemma AND p.lexart=l.lexart AND p.lxclass=l.lxclass AND p.cnt>0 AND p.class$''Oo'' INNER JOIN codes c ON l.prontyp=c.code AND c.colnam=''PRONTYP '' GROUP BY c.valord,c.descr100,l.prontyp,p.parsclass,l.lexord,p.lemma,p.lexart,p.class 

(this is a variant involving parsclass)', N'd', 38);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'adjtyp_by_asmtyppos                               ', N'adjtyp_by_asmtyppos                                                                                 ', N'SELECT r.adjtyp,j.descr,a.acfpair,r.asmtyppos,p.descr,MIN(a.gntnum),count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt h INNER JOIN gnt a ON h.gntnum=a.hdptr AND a.periodcmpl=''P''INNER JOIN report r ON a.report=r.report INNER JOIN adjtyp j ON  r.adjtyp=j.adjtyp LEFT OUTER JOIN asmtyppos p ON a.asmtyppos=p.asmtyppos GROUP BY j.roword,r.adjtyp,j.descr,a.acfpair,r.asmtyppos,p.descr into cursor adjtyp_by_predpos', N'This is a variant with grel

SELECT r.adjtyp,j.descr,a.acfpair,a.grel,a.asmtyppos,p.descr,MIN(a.gntnum),count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt h INNER JOIN gnt a ON h.gntnum=a.hdptr AND a.periodcmpl=1INNER JOIN report r ON a.report=r.report INNER JOIN adjtyp j ON  r.adjtyp=j.adjtyp LEFT OUTER JOIN asmtyppos p ON a.asmtyppos=p.asmtyppos GROUP BY j.roword,r.adjtyp,j.descr,a.acfpair,a.grel,a.asmtyppos,p.descr into cursor adjtyp_by_predpos
', N'd', 39);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'reports_requiring_predicate_complement_justificati', N'reports_requiring_predicate_complement_justification                                                ', N'SELECT a.hclass,a.acfpair,a.grel,a.report,r.descr,r.slinkv,l.verbtype,a.caseder,r.rcase,r.artic,r.reqpnsjust,count(*),MIN(a.gntnum),MAX(a.gntnum) FROM gnt a,report r,gnt v,lexemev l  WHERE v.gntnum=a.hdptr AND v.lemma=l.lemma AND v.lexart=l.lexart AND a.pnsjust>'' '' AND a.report=r.report AND a.hdptr>0 GROUP BY a.hclass,a.acfpair,a.grel,a.report,r.descr,r.slinkv,a.caseder,r.rcase,l.verbtype,r.artic,r.reqpnsjust INTO CURSOR reports_requiring_predicate_complement_justification', N'This distribution shows the 7 reports that require predicate complement justification. It shows the requirements for the 7 reports (see policy.dbf)', N'd', 40);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'gramcord_pronoun_types                            ', N'gramcord_pronoun_types                                                                              ', N'SELECT g.prontyp1,c.descr100,g.prontyp2,d.descr100,count(*),g.lemma1 FROM gc2 g,codes c,codes d WHERE g.prontyp2=d.code AND d.colnam=''PRONTYP2'' AND g.prontyp1=c.code AND c.colnam=''PRONTYP1'' AND g.gramclas1=''O'' GROUP BY c.valord,g.prontyp1,c.descr100,g.prontyp2,d.descr100,g.lemma1 into cursor gramcord_pronoun_types', NULL, N'd', 41);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'uspair2                                           ', N'uspair2                                                                                             ', N'SELECT a.lxcat,a.dfunc,c.dchfunc as hcfunc,count(*) FROM gnt a,lxcat b,gnt c,dfunc d,dchfunc e WHERE c.dchfunc=e.dchfunc AND a.gntnum=c.hdptr AND a.dfunc=d.dfunc AND a.report>'' '' AND a.fragment<>''E'' AND c.fragment<>''E'' AND a.lxcat=b.lxcat GROUP BY b.roword,d.roword,e.roword,a.lxcat,a.dfunc,c.dchfunc INTO CURSOR uspair2', N'uspair is quite different from uscpair.
uspair.dbf was formerly associated with policy on order of conversion, linkage and nondefault head function.  But this former association is not categorically rejected. See codpoloutlin under nondefault functions.
26Mar17 This is a miserable cursor. I do not know why it might be still useful.
I do not know what hcfunc might mean.

', N'd', 42);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lemgov_opcase_distrib                             ', N'lemgov_opcase_distrib                                                                               ', N'SELECT b.acfpair,b.grel,b.report,a.lemma,a.class,b.caseder,l.caseder,l.uk1lgovop,count(*),r.descr,l.distinctio from gnt a,gnt b,lemgov_opcase l,report r WHERE b.report=r.report AND b.acfpair=''OP'' AND a.lemma=l.lemma AND a.gntnum=b.hdptr AND b.caseder=l.caseder GROUP BY r.roword3,b.acfpair,b.grel,b.report,a.lemma,a.class,b.caseder,l.caseder,l.uk1lgovop,r.descr,l.distinctio into cursor lemgov_opcase_distrib    
', NULL, N'd', 43);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ssmpl_synopsis_of_particular_sslemma              ', N'ssmpl_synopsis                                                                                      ', N'SELECT sslemma,ssart,ppart,mslemma,lemma,mlemma,ppslemma,pplemma,root,ptrunk,lxcjug,count(*) FROM parsedinfl WHERE sslemma=''ORAW '' GROUP BY sslemma,ssart,ppart,mslemma,lemma,mlemma,ppslemma,pplemma,root,ptrunk,lxcjug INTO CURSOR ssmpl_synopsis_of_particular_sslemma', N'This sql is an example of one particular verb simplex.
(It could be addapted to do all verbs as follows
	SELECT sslemma,ssart,ppart,mslemma,lemma,mlemma,ppslemma,pplemma,root,ptrunk,lxcjug,count(*) FROM parsedinfl WHERE lxclass=''V'' GROUP BY sslemma,ssart,ppart,mslemma,lemma,mlemma,ppslemma,pplemma,root,ptrunk,lxcjug INTO CURSOR ssmpl_synopsis

A simplex synopsis lists the principal parts (1st pers sgl) in principal part order of each lexeme and mlexeme of a simplex family (which the operator supplies manually in the sql).

variant
SELECT sslemma,mslemma,ppart,ppslemma,pplemma,root,MAX(ppvstem) as ppvstem,ptrunk,sum(cnt) as cnt,MAX(mword) as mword,lxcjug2 FROM parsedinfl where sslemma=''IJMI   '' GROUP BY sslemma,mslemma,ppart,ppslemma,pplemma,root,ptrunk,lxcjug2
', N'd', 44);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'vvtype_filuk_distrib                              ', N'vvtype_filuk_distrib                                                                                ', N'SELECT f.vvtype,f.filuk,v.descr,count(*),c.descr100 FROM fcolnam f,vvtype v,codes c WHERE f.filuk=c.code AND c.colnam=''FILUK'' AND v.vvtype=f.vvtype AND (f.filuk$''SPU'' OR NOT v.vvtype$''CMDNR'') GROUP BY v.roword,f.vvtype,f.filuk,v.descr,c.descr100 into cursor vvtype_filuk_distrib', NULL, N'd', 45);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'filtyp_distrib                                    ', N'filtyp_distrib                                                                                      ', N'SELECT a.filtyp,b.descr100,count(*) FROM filnam a,codes b WHERE a.filtyp=b.code AND b.colnam=''FILTYP '' GROUP BY b.valord,a.filtyp,b.descr100 INTO CURSOR filtyp_distrib', NULL, N'd', 46);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'verbtype_by_predtyp2                              ', N'verbtype_by_predtyp2                                                                                ', N'SELECT v.verbtype1,l.verbtype,a.predtyp2,v.descr,count(*) ,round(count(*)/155.31,0) as ptc,p.descr FROM gnt a,gnt b,lexemev l,verbtype v,predtyp2 p WHERE l.verbtype=v.verbtype AND a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND a.predtyp2=p.predtyp2 GROUP BY v.roword,v.verbtype1,l.verbtype,a.predtyp2,v.descr,p.descr into cursor verbtype_by_predtyp2', N'Note that an intransitive verb type may not have a transitive predicate type, but a transitive verb type may have an intransitive predicate type because the complement is understood (elliptical).

SELECT v.verbtype1,l.verbtype,r.predtyp,v.descr,count(*) ,round(count(*)/155.31,0) as ptc,p.preddescr FROM gnt a,gnt b,report r,lexemev l,verbtype v,predtyp p WHERE l.verbtype>'' '' AND l.verbtype=v.verbtype AND a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.report=r.report AND r.predtyp=p.predtyp GROUP BY v.roword,p.fthruord,v.verbtype1,l.verbtype,r.predtyp,v.descr,p.preddescr into cursor predtyp_by_verbtype_from_report

Note that predtyp2 is better than predtype because half of the reports lack predtyp.

*This gives the right proportions by restricting to completed sentences
SELECT v.verbtype,v.descr,g.predtyp2,count(*),ROUND(count(*)/84.59,0) as pct,p.descr FROM verbtype v,gnt g,lexemev l,predtyp2 p WHERE g.predtyp2=p.predtyp2 AND g.periodcmpl=''P'' AND g.lemma=l.lemma AND g.lexart=l.lexart AND l.verbtype=v.verbtype group BY v.roword,v.verbtype,v.descr,g.predtyp2,p.descr
', N'd', 47);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'deponent_verbtype_lemvoic_distrib                 ', N'deponent_verbtype_lemvoic_distrib                                                                   ', N'SELECT v.verbtype1,l.lemvoic,l.verbtype,count(*),sum(l.cnt),v.descr,c.descr100 FROM lexemev l,verbtype v,codes c WHERE c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.lemvoic$''PMSa'' GROUP BY v.roword,v.verbtype1,l.verbtype,l.lemvoic,v.descr,c.descr100 INTO CURSOR deponent_verbtype_lemvoic_distrib', N'deponent is a subcategory/breakdown of lemvoic. Both are lemma deponent attributes.
SELECT v.verbtype1,l.lemvoic,l.deponent,count(*),MIN(l.lemma),MAX(l.lemma),sum(l.cnt),c.descr100,d.descr FROM lexemev l,verbtype v,codes c,deponent d WHERE l.deponent=d.deponent AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.lemvoic$''PMSa'' GROUP BY v.verbtype1,c.valord,l.lemvoic,l.deponent,c.descr100,d.descr INTO CURSOR deponent_verbtype_lemvoic_distrib2', N'd', 48);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'distrib_by_dfunc_acfpair_grel                     ', N'distrib_by_dfunc_acfpair_grel                                                                       ', N'SELECT d.dfuncnam as dfunc,count(*),ROUND(count(*)/426.41,0) as pct,r.descr as gramrel FROM gnt g,acfpair a,grel r,dfunc d WHERE g.dfunc=d.dfunc AND g.periodcmpl=''P'' AND g.grel=r.grel AND a.acfpair=g.acfpair AND g.dfunc>'' '' GROUP BY d.roword,g.dfunc,d.dfuncnam,a.roword,r.roword,g.acfpair,g.grel,a.descr,r.descr HAVING ROUND(count(*)/426.41,0)>0 INTO CURSOR distrib_by_dfunc_acfpair_grel', N'For a comprehensible view,
BROWSE LAST FOR pct>0
and shove aside 
SELECT d.dfuncnam as dfunc,count(*),ROUND(count(*)/426.41,0) as pct,r.descr as gramrel FROM gnt g,acfpair a,grel r,dfunc d WHERE g.dfunc=d.dfunc AND g.periodcmpl=''P'' AND g.grel=r.grel AND a.acfpair=g.acfpair AND g.dfunc>'' '' GROUP BY d.roword,g.dfunc,d.dfuncnam,a.roword,r.roword,g.acfpair,g.grel,a.descr,r.descr HAVING ROUND(count(*)/426.41,0)>0 INTO CURSOR distrib_by_dfunc_acfpair_grel
', N'd', 49);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'substantival_gramrel_distrib                      ', N'substantival_gramrel_distrib                                                                        ', N'SELECT r.roword3,a.acfpair,f.descr,r.hgrel,a.report,count(*),r.descr FROM gnt a,report r,acfpair f  WHERE a.acfpair=f.acfpair AND a.report=r.report AND a.dfunc=''S'' GROUP BY f.roword,r.roword3,a.acfpair,f.descr,r.hgrel,a.report,r.descr INTO CURSOR substantival_gramrel_distrib', NULL, N'd', 50);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'conjunctive_distrib_by_lemma                      ', N'conjunctive_distrib_by_lemma                                                                        ', N'SELECT a.grel,c.descr,a.lemma,l.conjtyp,count(*),a.semfunc FROM gnt a,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND a.dfunc=''C'' GROUP BY a.grel,c.roword,c.descr,l.conjtyp,a.lemma,a.semfunc INTO CURSOR conjunctive_distrib_by_lemma', NULL, N'd', 51);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'infin_report_distrib                              ', N'infin_report_distrib                                                                                ', N'SELECT dchfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''n''  AND periodcmpl=''P'' GROUP BY dchfunc,acfpair,grel,report INTO CURSOR infin_report_distrib', NULL, N'd', 52);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'participial_report_distrib                        ', N'participial_report_distrib                                                                          ', N'SELECT dchfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''p''  AND periodcmpl=''P'' GROUP BY dchfunc,acfpair,grel,report INTO CURSOR participial_report_distrib', NULL, N'd', 53);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'finite_report_distrib                             ', N'finite_report_distrib                                                                               ', N'SELECT dchfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''f''  AND periodcmpl=''P'' GROUP BY dchfunc,acfpair,grel,report INTO CURSOR finite_report_distrib', NULL, N'd', 54);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'conjunction_report_distrib                        ', N'conjunction_report_distrib                                                                          ', N'SELECT dchfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''C''  AND periodcmpl=''P'' GROUP BY dchfunc,acfpair,grel,report INTO CURSOR conjunction_report_distrib', NULL, N'd', 55);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'noun_report_distrib                               ', N'noun_report_distrib                                                                                 ', N'SELECT dchfunc,acfpair,grel,report,count(*) FROM gnt WHERE class=''N''  AND periodcmpl=''P'' GROUP BY dchfunc,acfpair,grel,report INTO CURSOR noun_report_distrib', NULL, N'd', 56);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'adjective_report_distrib                          ', N'adjective_report_distrib                                                                            ', N'SELECT r.adjtyp,j.descr,a.dchfunc,a.acfpair,a.grel,a.report,r.descr,count(*) FROM gnt a INNER JOIN report r ON a.report=r.report LEFT OUTER JOIN adjtyp j ON j.adjtyp=r.adjtyp WHERE a.class=''J''  AND a.periodcmpl=''P'' GROUP BY r.roword3,j.descr,r.adjtyp,a.dchfunc,a.acfpair,a.grel,a.report,r.descr INTO CURSOR adjective_report_distrib', NULL, N'd', 57);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'adverb_report_distrib                             ', N'adverb_report_distrib                                                                               ', N'SELECT a.dchfunc,a.acfpair,a.grel,a.report,count(*),class FROM gnt a,report r WHERE a.report=r.report AND a.class$''BIT''  AND a.periodcmpl=''P'' GROUP BY a.dchfunc,a.acfpair,a.grel,a.report,class INTO CURSOR adverb_report_distrib', N'
', N'd', 58);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'generic_pronoun_report_distrib                    ', N'generic_pronoun_report_distrib                                                                      ', N'SELECT r.adjtyp,a.dchfunc,a.acfpair,a.grel,a.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''o''  AND a.periodcmpl=''P'' GROUP BY r.adjtyp,a.dchfunc,a.acfpair,a.grel,a.report INTO CURSOR generic_pronoun_report_distrib', NULL, N'd', 59);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'personal_pronoun_report_distrib                   ', N'personal_pronoun_report_distrib                                                                     ', N'SELECT r.adjtyp,a.dchfunc,a.acfpair,a.grel,a.report,count(*) FROM gnt a,report r WHERE a.report=r.report AND a.class=''O''  AND a.periodcmpl=''P'' GROUP BY r.adjtyp,a.dchfunc,a.acfpair,a.grel,a.report INTO CURSOR personal_pronoun_report_distrib', NULL, N'd', 60);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'advtype_report_distrib                            ', N'advtype_report_distrib                                                                              ', N'SELECT a.advtype1,c.descr100 as gen_advtype1,a.advtype,a.descr as advtype_descr,g.acfpair,g.grel,g.report,count(*),MIN(g.semfunc),MAX(g.semfunc),count(distinct g.semfunc) FROM advtype a,codes c,gnt g,repsemfunc r,report s WHERE g.report=r.report AND g.report=s.report AND g.semfunc=r.semfunc AND a.advtype=r.advtype AND a.advtype1=c.code AND c.colnam=''ADVTYPE1'' GROUP BY a.roword,s.roword3,a.advtype1,c.descr100,a.advtype,a.descr,g.acfpair,g.grel,g.report INTO CURSOR advtype_report_distrib', N'At this time 23Oct15, this distribution is defective because advtype=1/2 are not normalized.
The recent advtyp (based on report-semfunc) is a big advancement over mere acdfunc in bringing order to the sprawling set of 182 adverbial (dfunc=B) reports.
', N'd', 61);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'transitive_complement_distrib                     ', N'transitive_complement_distrib                                                                       ', N'SELECT a.lemma,b.hclass,b.class,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report in (SELECT report from report WHERE acfpair=''Tb'') GROUP BY a.lemma,b.hclass,b.class,b.report INTO CURSOR transitive_complement_distrib', NULL, N'd', 62);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'gramcord_change_distrib                           ', N'gramcord_change_distrib                                                                             ', N'SELECT g.gcchang,c.descr100,a.gramclas1,b.class,a.lemma1,b.lemma,count(*) FROM gnt b,gc2 a,gramcord_chang g,codes c WHERE c.colnam=''GCCHANG'' AND g.gcchang=c.code AND a.seq=b.seq AND b.gntnum=g.gntnum GROUP BY g.gcchang,c.descr100,a.gramclas1,b.class,a.lemma1,b.lemma INTO CURSOR gramcord_change_distrib', NULL, N'd', 63);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'conjtyp_lemma_distrib                             ', N'conjtyp_lemma_distrib                                                                               ', N'SELECT l.conjtyp,c.descr,a.lemma,a.class,count(*),MIN(a.report),MAX(a.report),count(distinct a.report) FROM gnt a,lexeme l,conjtyp c WHERE a.report>'' '' AND l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND l.conjtyp>'' '' GROUP BY c.roword,l.conjtyp,c.descr,a.lemma,a.class INTO CURSOR conjtyp_lemma_distrib', N'lemma is UK of this distribution (not lemma-lexart). conjtyp.roword orders the rows of the distribution.
', N'd', 64);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'discours_distrib                                  ', N'discours_distrib                                                                                    ', N'SELECT a.disctyp,a.disctyp2,d.descr,b.grel,b.report,r.descr as reportname,count(*) FROM discstruhd a,gnt b,disctyp2 d,report r WHERE b.report=r.report AND a.disctyp2=d.disctyp2 AND b.gntnum=a.discstruhd group by a.disctyp,a.disctyp2,d.descr,b.grel,b.report,r.descr INTO CURSOR discours_distrib', N'For a full display of discourse, including the whole context sentence, please run disc.prg
', N'd', 65);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'dative_verbtype_correlation                       ', N'dative_verbtype_correlation                                                                         ', N'SELECT b.acfpair,b.grel,b.report,b.class,l.verbtype,count(*),MIN(b.gntnum) FROM gnt a,gnt b,lexemev l WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.gntnum=b.hdptr AND b.case=''D'' AND b.acfpair$''BV,OV'' AND NOT ''FRAG''$b.phras2 GROUP BY b.acfpair,b.grel,b.report,b.class,l.verbtype INTO CURSOR dative_verbtype_correlation', NULL, N'd', 66);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'objects_by_verbtype_distrib                       ', N'objects_by_verbtype_distrib                                                                         ', N'SELECT l.verbtype,v.descr,obja,objd,objg,objio,count(*),MIN(lemma),MAX(l.lemma) FROM lexemev l,verbtype v WHERE l.verbtype=v.verbtype AND l.cnt>0 GROUP BY v.roword,l.verbtype,v.descr,obja,objd,objg,objio INTO CURSOR objects_by_verbtype_distrib', N'Notice that 
	all verbtype=d have objd=D and all objd are verbtype=d.
	all verbtype=t,M,G have obja
	all verbtype=g,G have objg
	all verbtype but n,h,d take objio sometimes
	but verbtype=m is not exactly based on having the object MDEST, but if objio=I the actual object is MDEST.
5Jan16
', N'd', 67);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'main_conjunctive_semfunc_lemma_distrib            ', N'main_conjunctive_semfunc_lemma_distrib                                                              ', N'SELECT l.conjtyp,c.descr,b.report,b.semfunc,b.lemma,count(*) FROM gnt a,gnt b,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND l.lemma=b.lemma AND b.dfunc=''C'' and NOT b.grel$''K    ,BOTH '' AND a.gntnum=b.hdptr and a.claustyp=''M'' GROUP BY l.conjtyp,c.descr,b.report,b.semfunc,b.lemma INTO CURSOR main_conjunctive_semfunc_lemma_distrib', N'Main conjunctions relate their main clause back to a main clause in a previous sentence.
	(they should have restrptr)
There are 17 main conjunction lemmas that are used in five ways (some in more than one way).
A.	coordinator (coordinating conjunction)
	1. cumulative (2)
	2. adverse (4)
	3. disjunctive (1)
B	inferential illative that
	1. never serves as anything but a main conjunction 
	2. may also serve as an infinitival conjunction (1)
	3. may also serve as a participial conjunction (1)
	4. may also serve as a subordinator
	5. may also have other functions', N'd', 68);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'coordinating_conjunction_lemma14_distrib          ', N'coordinating_conjunction_lemma14_distrib                                                            ', N'SELECT lemma,count(*),sum(IIF(dfunc=''B'',1,0)) as b,sum(IIF(report=''MCONJ'',1,0)) as mconj,sum(IIF(grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not grel$''K    ,BOTH ,MCONJ'' AND report=''SCONJ'',1,0)) as sconj FROM gnt WHERE lemma in (sele lemma FROM lexeme WHERE conjtyp$''CX'' ) GROUP BY lemma INTO CURSOR coordinating_conjunction_lemma14_distrib', NULL, N'd', 69);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lxcjug2_distrib                                   ', N'lxcjug2_distrib                                                                                     ', N'SELECT a.lxcjug2,l.descr,m.miw,m.msaoristyp,l.cjug1,l.cjug3,m.roottyp,count(*),sum(a.cnt),count(distinct a.mslemma),MIN(a.mslemma),MAX(a.mslemma) FROM parsedinfl a,lxcjug2 l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.lxcjug2=l.lxcjug2 AND a.lxclass=''V'' GROUP BY l.roword,a.lxcjug2,l.descr,m.roottyp,m.miw,m.msaoristyp,l.cjug1,l.cjug3 INTO CURSOR lxcjug2_distrib', NULL, N'd', 70);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lxcjug2_lxcjug_distrib                            ', N'lxcjug2_lxcjug_distrib                                                                              ', N'SELECT a.lxcjug2,a.lxcjug,l.descr,m.miw,m.msaoristyp,l.cjug1,l.cjug3,m.roottyp,count(*),sum(a.cnt),count(distinct a.mslemma),MIN(a.mslemma),MAX(a.mslemma) FROM parsedinfl a,lxcjug2 l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.lxcjug2=l.lxcjug2 AND a.lxclass=''V'' GROUP BY l.roword,a.lxcjug2,a.lxcjug,l.descr,m.roottyp,m.miw,m.msaoristyp,l.cjug1,l.cjug3 INTO CURSOR lxcjug2_distrib', N'SELECT a.lxcjug2,a.lxcjug,l.descr,m.roottyp,count(*),sum(a.cnt),count(distinct a.mslemma),MIN(a.mslemma),MAX(a.mslemma) FROM parsedinfl a,lxcjug2 l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.lxcjug2=l.lxcjug2 AND a.lxclass=''V'' GROUP BY l.roword,a.lxcjug2,a.lxcjug,l.descr,m.roottyp INTO CURSOR lxcjug2_lxcjug_distrib', N'd', 71);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'particular_verb_sslemma_termin                    ', N'particular_verb_sslemma_termin                                                                      ', N'SELECT m.mslemma,m.mart,m.lxcjug,m.lxcjug2,MIN(p.mword) as mword,MIN(p.ptrunk) as ptrunk,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,sum(p.cnt) from msmpl m INNER JOIN lxcjug_termin t ON m.lxcjug=t.lxcjug LEFT OUTER JOIN parsedinfl p ON p.sslemma=''ISTJMI '' AND p.pars7=t.pars7 AND t.lxcjug=p.lxcjug AND t.termin=p.termin WHERE m.sslemma=''ISTJMI '' GROUP BY m.mslemma,m.mart,m.lxcjug,m.lxcjug2,t.parsord,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,t.cnt INTO CURSOR particular_verb_sslemma_termin', N'verb paradigm', N'd', 72);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'particular_noun_sslemma_termin                    ', N'particular_noun_sslemma_termin                                                                      ', N'SELECT m.mslemma,m.mart,m.lxcjug,m.lxcjug2,MIN(p.mword) as mword,MIN(p.ptrunk) as ptrunk,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,sum(p.cnt) from msmpl m INNER JOIN lxcjug_termin t ON m.lxcjug=t.lxcjug LEFT OUTER JOIN parsedinfl p ON p.sslemma=''ISTJMI '' AND p.pars7=t.pars7 AND t.lxcjug=p.lxcjug AND t.termin=p.termin WHERE m.sslemma=''ISTJMI '' GROUP BY m.mslemma,m.mart,m.lxcjug,m.lxcjug2,t.parsord,t.pars7,p.ppart,t.back,t.termin,t.termexcep,t.subdecl,t.cnt INTO CURSOR particular_noun_sslemma_termin', NULL, N'd', 73);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'complete_conjtyp_lemma_distrib_grid               ', N'complete_conjtyp_lemma_distrib                                                                      ', N'SELECT l.conjtyp,c.descr,a.lemma,count(*),sum(IIF(a.dfunc=''B'',1,0)) as b,sum(IIF(a.report=''MCONJ'',1,0)) as mconj,sum(IIF(a.grel$''K    ,BOTH '',1,0)) as coord,sum(IIF(not a.grel$''K    ,BOTH ,MCONJ'' AND a.report=''SCONJ'',1,0)) as sconj,sum(IIF(report=''QCONJ'',1,0)) as qconj,sum(IIF(hdptr>0,1,0)) as hdptrcnt FROM gnt a,lexeme l,conjtyp c WHERE l.conjtyp=c.conjtyp AND a.lemma=l.lemma AND l.conjtyp>'' ''  GROUP BY c.roword,l.conjtyp,c.descr,a.lemma INTO CURSOR complete_conjtyp_lemma_distrib_grid', NULL, N'd', 74);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'semantic_funcitons_of_prepositions                ', N'semantic_funcitons_of_prepositions                                                                  ', N'SELECT a.lemma,a.semfunc,s.semdescr,count(*) FROM gnt a LEFT OUTER JOIN semfunc s ON a.semfunc=s.semfunc WHERE a.class=''P'' AND a.report>'' '' AND a.hdptr>0 GROUP BY a.lemma,a.semfunc,s.semdescr into cursor semantic_funcitons_of_prepositions', NULL, N'd', 75);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'msmpl_ppart                                       ', N'msmpl_ppart                                                                                         ', N'SELECT sslemma,mslemma,mart,ppart,ppslemma,cjug,lxcjug,lxcjug2,MAX(vstemtyp) as vstemtyp,MAX(ppstemtyp) as ppstemtyp,MAX(vssuffix) as vssuffix,sum(cnt+mstcnt) as cnt FROM parsedinfl WHERE lxclass=''V'' GROUP BY sslemma,mslemma,mart,ppart,cjug,ppslemma,lxcjug,lxcjug2 INTO CURSOR msmpl_ppart', N'All ppslemma (2 3rd principal part ppslemma occur in two different sslemma: JLWSA in ALISKW and JLOW, JRGISA in ARGEW and ERGEW) 
This distribution shows the mslemma

This set of SQL''s below demonstrates that ppslemma alone virtually determins sslemma,mslemma,mart,ppart
PPSLEMMA only needs mart or mslemma only needs mart or sslemma or mslemma in 2 instances to discriminate.
Virtual UK=ppslemma, UK=mslemma+ppart,  ppslemma+mart, ppslemma+sslemma, ppslemma+mslemma
Conversely, this set of SQL''s demonstrates that ppslemma is unique per mslemma,ppart

*SELECT mslemma,ppart,count(*) FROM msmpl_ppart GROUP BY mslemma,ppart HAVING count(*)>1
*SELECT ppslemma,mart,count(*) FROM msmpl_ppart GROUP BY ppslemma,mart HAVING count(*)>1
*SELECT ppslemma,sslemma,count(*) FROM msmpl_ppart GROUP BY ppslemma,sslemma HAVING count(*)>1
*SELECT ppslemma,mslemma,count(*) FROM msmpl_ppart GROUP BY ppslemma,mslemma HAVING count(*)>1

*SELECT ppslemma,MAX(ppart),,min(ppart),count(*),MIN(sslemma),MAX(sslemma) FROM msmpl_ppart GROUP BY ppslemma HAVING count(*)>1
', N'd', 76);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'correlate_second_aorist_in_ppart3_with_ppart6     ', N'correlate_second_aorist_in_ppart3_with_ppart6                                                       ', N'SELECT b.secaor6,b.cjug,m.msaoristyp,p.descr as descr_ppart3,count(*),count(distinct b.sslemma),MIN(b.lxcjug2+b.mslemma+b.ppslemma),MAX(b.lxcjug2+b.mslemma+b.ppslemma) FROM parsedinfl b,lxcjug2 c,msvtyp m,msaoristyp p WHERE b.ppslemml=''L'' AND m.msaoristyp=p.msaoristyp AND c.msvtyp=m.msvtyp AND b.lxcjug2=c.lxcjug2 AND b.ppart=''6'' AND tens=''A'' GROUP BY b.secaor6,b.cjug,m.msaoristyp,p.descr INTO CURSOR correlate_second_aorist_in_ppart3_with_ppart6', N'The conclusion is that every msmpl is first, second or third aorist if it tolerates aorists.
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
On ppart3 AORIST3TYP is either first, second or third depending on lxcjug2. It is a termination attribute dependent on the three types of lxcjug2.cjug3. 
On ppart6 parsedinfl.SECAOR6 is a ptrunk (stem) attribute for ppart, not a termination attribute. ', N'd', 77);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'prime_alternate_simplexes                         ', N'prime_alternate_simplexes                                                                           ', N'SELECT lxclass,sum(IIF(mslemma=sslemma,0,1)) as altcnt,count(*) FROM parsedinfl WHERE mslemml=''L'' GROUP BY lxclass INTO CURSOR prime_alternate_simplexes', NULL, N'd', 78);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'prime_alternate_mlemmas                           ', N'prime_alternate_mlemmas                                                                             ', N'SELECT lxclass,sum(IIF(mlemma=lemma,0,1)) as altcnt,count(*) FROM parsedinfl WHERE mlemml=''L'' GROUP BY lxclass INTO CURSOR prime_alternate_mlemmas', NULL, N'd', 79);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'mslemma_per_lxcjug                                ', N'mslemma_per_lxcjug                                                                                  ', N'SELECT a.lxcjug2,a.mslemma,a.sslemma,l.descr,vstemtyp,vssuffix,sigmataor,m.miw,m.msaoristyp,m.descr,l.cjug1,l.cjug3 FROM parsedinfl a,lxcjug2 l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.lxcjug2=l.lxcjug2 AND a.mslemml=''L'' ORDER BY l.roword,a.mslemma,a.ppart INTO CURSOR mslemma_per_lxcjug', NULL, N'c', 80);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ppslemma_per_lxcjug2                              ', N'ppslemma_per_lxcjug2                                                                                ', N'SELECT a.lxcjug2,a.mslemma,a.ppart,a.ppslemma,a.sslemma,l.descr,a.cjug,vstemtyp,ppstemtyp,ppvstem,ptrunk,vssuffix,sigmataor,m.miw,m.msaoristyp,m.descr FROM parsedinfl a,lxcjug2 l,msvtyp m WHERE l.msvtyp=m.msvtyp AND a.lxcjug2=l.lxcjug2 AND a.ppslemml=''L'' ORDER BY l.roword,a.mslemma,a.ppart INTO CURSOR ppslemma_per_lxcjug2', NULL, N'c', 81);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'big_7_verb_type_mi_w_aorist_1_3                   ', N'big_7_verb_type_mi_w_aorist_1_3                                                                     ', N'SELECT a.aoristtyp,a.miw,c.descr100 as aorist_type,d.descr100 as W_mi_verb,count(*),MIN(a.lxcjug),MAX(a.lxcjug),count(distinct a.lxcjug),MIN(b.mslemma),MAX(b.mslemma) FROM lxcjug a INNER join parsedinfl b on a.lxcjug=b.lxcjug AND b.mslemml=''L'' INNER JOIN codes c ON a.aoristtyp=c.code AND c.colnam=''AORISTTYP'' INNER JOIN codes d ON a.miw=d.code AND d.colnam=''MIW '' GROUP BY a.aoristtyp,a.miw,c.descr100,d.descr100  INTO CURSOR big_7_verb_type_mi_w_aorist_1_3', N'SELECT a.aoristtyp,a.miw,c.descr100 as aorist_type,d.descr100 as W_mi_verb,count(*),MIN(a.lxcjug),MAX(a.lxcjug),count(distinct a.lxcjug),MIN(b.mslemma),MAX(b.mslemma) FROM lxcjug a INNER join parsedinfl b on a.lxcjug=b.lxcjug AND b.mslemml=''L'' INNER JOIN codes c ON a.aoristtyp=c.code AND c.colnam=''AORISTTYP'' INNER JOIN codes d ON a.miw=d.code AND d.colnam=''MIW '' GROUP BY a.aoristtyp,a.miw,c.descr100,d.descr100  INTO CURSOR big_four_by_two_verb_type2
', N'd', 82);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'big_7_verb_type_aorist_1_3_by_sigmatic3           ', N'big_7_verb_type_aorist_1_3_by_sigmatic3                                                             ', N'SELECT d.msaoristyp,d.aoristtyp,d.sigmatic3,d.descr,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma),e.descr100 FROM parsedinfl a,lxcjug2 b,msvtyp c,msaoristyp d,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=d.sigmatic3 AND a.lxcjug2=b.lxcjug2 AND b.msvtyp=c.msvtyp AND d.msaoristyp=c.msaoristyp GROUP BY d.msaoristyp,d.aoristtyp,d.sigmatic3,d.descr,e.descr100 INTO CURSOR big_7_verb_type_aorist_1_3_by_sigmatic3', NULL, N'd', 83);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'aoristtyp_sigmatic_thematic_distrib               ', N'aoristtyp_sigmatic_thematic_distrib                                                                 ', N'SELECT n.aoristtyp,b.ppart,sigmatic3,c.descr100,b.cjug,k.thematic,count(*),MIN(a.lxcjug2),MAX(a.lxcjug2),count(distinct a.lxcjug2),MIN(b.mslemma),MAX(b.mslemma),d.descr100 as thematics FROM lxcjug2 a INNER join parsedinfl b on a.lxcjug2=b.lxcjug2 AND b.mslemml=''L'' INNER JOIN msvtyp m ON a.msvtyp=m.msvtyp INNER JOIN msaoristyp n ON n.msaoristyp=m.msaoristyp INNER JOIN cjug k ON b.cjug=k.cjug INNER JOIN codes d ON d.code=k.thematic AND d.colnam=''THEMATIC'' LEFT OUTER JOIN codes c ON n.aoristtyp=c.code AND c.colnam=''AORISTTYP'' GROUP BY c.valord,n.aoristtyp,b.ppart,k.roword,b.cjug,k.thematic,sigmatic3,c.descr100,d.descr100 INTO CURSOR aoristtyp_sigmatic_thematic_distrib', N'SELECT a.miw,a.aoristtyp,a.aorist3typ,c.descr100,count(*),MIN(a.lxcjug2),MAX(a.lxcjug2),count(distinct a.lxcjug2),MIN(b.mslemma),MAX(b.mslemma) FROM lxcjug2 a INNER join parsedinfl b on a.lxcjug2=b.lxcjug2 AND b.mslemml=''L'' LEFT OUTER JOIN codes c ON a.aorist3typ=c.code AND c.colnam=''AORIST3TYP'' GROUP BY a.aoristtyp,c.valord,a.miw,a.aorist3typ,c.descr100 INTO CURSOR aorist3typ_distrib', N'd', 84);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'mini_structyp                                     ', N'mini_structyp                                                                                       ', N'SELECT l.lxcat,l.acfpair,c.lxcatname,a.descr,count(*) from gnt l,lxcat c,acfpair a WHERE l.acfpair=a.acfpair AND l.lxcat=c.lxcat GROUP BY c.roword,a.roword,l.lxcat,l.acfpair,c.lxcatname,a.descr INTO CURSOR mini_lxstructyp', N'BROWSE LAST FOR cnt>1000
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

', N'd', 85);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lemvoic_distrib                                   ', N'lemvoic_distrib                                                                                     ', N'SELECT l.lemvoic,c.descr100,count(*),ROUND(count(*)/19.98, 0) as pct,sum(l.cnt),ROUND(sum(l.cnt)/289.23,0) as pct2,count(distinct lemma) FROM lexemev l,codes c WHERE c.code=l.lemvoic AND c.colnam=''LEMVOIC''  GROUP BY c.valord,l.lemvoic,c.descr100  into cursor lemvoic_distrib', NULL, N'd', 87);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'voice_vs_lemma_voice                              ', N'voice_vs_lemma_voice                                                                                ', N'SELECT a.voic,l.lemvoic,a.truepass,count(*) as cnt_occur,ROUND(count(*)/289.22,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma),c.descr100 FROM gnt a INNER JOIN lexemev l ON a.lemma=l.lemma AND a.lexart=l.lexart INNER JOIN verbtype v ON l.verbtype=v.verbtype INNER JOIN codes c ON c.code=l.lemvoic AND c.colnam=''LEMVOIC'' GROUP BY a.voic,l.lemvoic,a.truepass,c.descr100 INTO CURSOR voice_vs_lemma_voice', N' 74% of verb occurrences are active, most coming from active lexemes, but 4% coming from the active occurrences of semideponents ERCOMAI/GINOMAI.
Semideponents are split half and half, 3.8% active and 3.4% middle and 0.2% passive.
Middle voice occurrences are only 1/3 true middle (from active lexemes). They are split 3 ways, 1/3 (4.1%) from middle deponents, 13 (4.1% true middle) from active lexemes and 1/3 (3.4%) from the semideponents mainly ERCOMAI.
Passive voice occurrences are mostly true passive (11% from active lexems and 1% from middle deponents) and only 2% from passive deponents. ', N'd', 88);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'deponent_verbtype_lemvoic_distrib3                ', N'deponent_verbtype_lemvoic_distrib3                                                                  ', N'SELECT a.voic,v.verbtype1,l.lemvoic,l.deponent,count(*) as cnt_occur,ROUND(count(*)/43.32,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma),c.descr100,d.descr FROM gnt a,lexemev l,verbtype v,codes c,deponent d WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND l.deponent=d.deponent AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.lemvoic$''PMSa'' GROUP BY a.voic,v.verbtype1,c.valord,l.lemvoic,l.deponent,c.descr100,d.descr INTO CURSOR deponent_verbtype_lemvoic_distrib3', NULL, N'd', 89);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'particular_sslemma_inflection_list                ', N'particular_sslemma_inflection_list                                                                  ', N'SELECT ppart,class,ptrunk,ppvstem,root,cjug,cnt,* from parsedinfl where sslemma=''KLAIW               1D    ''  ORDER BY mslemma,parsord into cursor typical_sslemma_inflection_paradigm', NULL, N'c', 90);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ocdistrib                                         ', N'ocdistrib                                                                                           ', N'SELECT b.grel as partn_grel,b.report as partn_report,a.acfpair,a.grel,a.report,count(*),round(count(*)/2.64,1) as pct,r.descr,s.descr as partn_descr FROM gnt a,gnt b,report r,report s WHERE a.report=r.report AND b.report=s.report AND a.grel=''OC'' AND a.restrptr=b.gntnum GROUP BY r.roword3,s.roword3,a.acfpair,a.grel,a.report,b.grel,b.report,r.descr,s.descr INTO CURSOR ocdistrib', N'The VP that takes an object complement (OC) is an elliptical equivalent of the same VP with the infinitive EIMI supplied.
	The DO in the OC construction becomes the infinitival subject in the EIMI-supplied VP.
	And the OC in the OC construction becomes the predicate complent of the link infinitive in the EIMI-supplied construction.
He considered him a threat=he considered him to be a threat.
All substantival and adjectival OC (currently 255 at 25% completed) could be eliminated and converted by supplying the infinitive EIMI.


There are 11 OC reports in 3 grel (3acfpair) with 6 partners forming 19 OC-partner relation pairs.
SELECT acfpair,grel,* from report WHERE grel=''OC'' ORDER BY roword3
SELECT b.grel as partn_grel,b.report as partn_report,a.acfpair,a.grel,a.report,count(*),round(count(*)/2.64,1) as pct,r.descr,s.descr as partn_descr FROM gnt a,gnt b,report r,report s WHERE a.report=r.report AND b.report=s.report AND a.grel=''OC'' AND a.restrptr=b.gntnum GROUP BY r.roword3,s.roword3,a.acfpair,a.grel,a.report,b.grel,b.report,r.descr,s.descr INTO CURSOR ocdistrib1

All OC reports have an OC partner (like a distal parent) pointed to by restrptr. The parterns are B-B, DO-DO, DO-DOP,DO-DOSUN, GO, ID-DOIDN.
Surprisingly OCJP (adjectival participial) is the most frequent OC with 39%.
Two thirds are either OCJP or the plain vinilla substantival DO-OC.



Some oc-partner pairs look peculiar because of attraction in the partner but not in the OC. Here is a breakdown by case.
SELECT b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case,count(*),MIN(b.gntnum) FROM gnt a,gnt b WHERE a.grel=''OC'' AND a.restrptr=b.gntnum GROUP BY b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case INTO CURSOR ocdistrib2_wcase

SELECT b.grel,b.report,a.grel,a.report,a.caseder,b.caseder,a.case,count(*),MIN(b.gntnum) FROM gnt a,gnt b WHERE a.grel=''OC'' AND a.restrptr=b.gntnum GROUP BY a.grel,a.report,a.caseder,b.grel,b.report,b.caseder,a.case INTO CURSOR ocdistrib1_wcase


', N'd', 91);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'big_13_verb_type_mi_w_sigmatic_aoristtyp_1_3      ', N'big_13_verb_type_mi_w_sigmatic_aoristtyp_1_3                                                        ', N'SELECT c.msvtyp,d.aoristtyp,d.sigmatic3,c.descr,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma),e.descr100 FROM parsedinfl a,lxcjug2 b,msvtyp c,msaoristyp d,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=d.sigmatic3 AND a.lxcjug2=b.lxcjug2 AND b.msvtyp=c.msvtyp AND d.msaoristyp=c.msaoristyp GROUP BY c.msvtyp,d.aoristtyp,d.sigmatic3,c.descr,e.descr100 INTO CURSOR big_13_verb_type_mi_w_sigmatic_aoristtyp_1_3', N'Ancestral parent-child lines: 
gnt->parsedinfl=msmpl->lxcjug2 (20) ->msvtyp (13)->msaoristyp (7)->codes.aoristtyp(4)/codes.sigmatics3(4)
	[factors 2,3]
msmpl->lxcjug2 (20) ->msvtyp (13)->miw(3) [factor 1]
The 3 main verb type classification factors are
1. MI-W (codes.MIW=M-W-H) (3) msvtyp.miw
2. aorist (codes.AORISTTYP=0-1-2-3) (4),msaoristyp.aoristtyp
3. sigmatic3 (code.SIGMATIC3=S-L-A-0) (4) msaoristyp.sigmatic3
(besides lxcjug2,lxcjug, and lexical lexemev.verbtype,verbtype1 and occurence gnt.predtyp2).
Combining factors 1&3 or 1&2 make two different big 7 verb types, (see two big_7_verb_type distributions above),
	combining factors 2&3 makes a big 9 verb types below
	(SELECT c.miw,d.sigmatic3,count(*),count(distinct a.sslemma),MIN(a.sslemma),MAX(a.sslemma),e.descr100 FROM parsedinfl a,lxcjug2 b,msvtyp c,msaoristyp d,codes e WHERE e.colnam=''SIGMATIC3'' AND e.code=d.sigmatic3 AND a.lxcjug2=b.lxcjug2 AND b.msvtyp=c.msvtyp AND d.msaoristyp=c.msaoristyp GROUP BY c.miw,d.sigmatic3,e.descr100)
	but combining all three factors makes the big 13 verb types as in msvtyp.dbf (this distribution).
	

', N'd', 92);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'simplex_voic_distrib                              ', N'simplex_voic_distrib                                                                                ', N'SELECT l.lemvoic,c.descr100,ROUND(count(distinct l.sslemma),0) as pct,MIN(l.sslemma),MAX(l.sslemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.sslemma=l.sslemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.sslemma=l.lemma GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR simplex_voic_distrib', NULL, N'd', 93);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'simplex_voic_distrib_pct                          ', N'simplex_voic_distrib_pct                                                                            ', N'SELECT l.lemvoic,c.descr100,ROUND(count(distinct l.sslemma)/9.69,0) as pct,MIN(l.sslemma),MAX(l.sslemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.sslemma=l.sslemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype AND l.sslemma=l.lemma GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR simplex_voic_distrib_pct', NULL, N'd', 94);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'five_deponent_distrib                             ', N'five_deponent_distrib                                                                               ', N'SELECT l.lemvoic,c.descr100,count(*) as cnt_occur,ROUND(count(*)/289.23,1) as pct,count(distinct l.lemma+l.lexart) as cnt_lem,MIN(l.lemma),MAX(l.lemma) FROM gnt a,lexemev l,verbtype v,codes c WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND c.code=l.lemvoic AND c.colnam=''LEMVOIC'' and l.verbtype=v.verbtype GROUP BY c.valord,l.lemvoic,c.descr100 INTO CURSOR five_deponent_distrib', NULL, N'd', 95);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'adjunct_complemental                              ', N'adjunct_complemental                                                                                ', N'SELECT acfpair,grel,report,semfunc,count(*),MIN(gntnum) FROM gnt WHERE NOT acfpair$''OV,Os,PV,RV,OP,Tb,TP'' AND gntnum in (sele gntnum FROM complementary WHERE complemtyp=''C'') GROUP BY acfpair,grel,report,semfunc INTO CURSOR adjunct_complemental', NULL, N'd', 96);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'complemtyp_by_grel_distrib                        ', N'complemtyp_by_grel_distrib                                                                          ', N'SELECT l.complemtyp,a.dfunc,a.acfpair,a.grel,count(*) FROM gnt a,complementary l WHERE a.gntnum=l.gntnum GROUP BY l.complemtyp,a.dfunc,a.acfpair,a.grel into cursor complemtyp_by_grel_distrib', NULL, N'd', 97);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'op_complemental_distrib                           ', N'op_complemental_distrib                                                                             ', N'SELECT l.complemtyp,a.dfunc as opdfunc,p.dfunc as pdfunc,p.class as opclass,MIN(p.lemma) as minplemma,MAX(p.lemma) as maxplemma,count(distinct p.lemma) as dcnt_plemma,a.acfpair as opacfpair,p.acfpair as pacfpair,p.grel as pgrel,p.report as preport,p.semfunc as psemfunc,count(*) FROM gnt a,complementary l,gnt p WHERE p.gntnum=a.hdptr AND a.gntnum=l.gntnum AND complemtyp$''O'' GROUP BY l.complemtyp,a.dfunc,p.dfunc,p.class,a.acfpair,p.acfpair,p.grel,p.report,p.semfunc INTO CURSOR op_complemental_distrib', NULL, N'd', 98);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ablaut_ppart_456                                  ', N'ablaut_ppart_456                                                                                    ', N'SELECT mslemma,secaor6,count(*),MIN(ppart),MAX(ppart),MIN(ppslemma),MAX(ppslemma) FROM parsedinfl WHERE ablaut>'' '' GROUP BY mslemma,secaor6 INTO CURSOR ablaut_ppart_456', NULL, N'd', 99);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'ppart4_with_second_perfect_distrib_by_ssmpl       ', N'ppart4_with_second_perfect_distrib_by_ssmpl                                                         ', N'SELECT sum(cnt),sslemma,ppslemma,MAX(secperf4),ROUND(sum(cnt)/9.6,0) as pct FROM parsedinfl WHERE ppart=''4'' GROUP BY sslemma,ppslemma into cursor ppart4_with_second_perfect_distrib_by_ssmpl', N'The second perfect active simplex (lacking the K) is marked parsedinfl.secperf4=P on the ppart simplex (ppslemml=''L'') of ppart=4.
80% of verb occurrences are ppart=1/3, and only 3% are ppart=4. The majority of these are second perfect (largely because the half of perfect are OIDA or ESTJ (ESTJIA-ESTWS), which is essentially a separate verb simplex from ISTJMI).

SELECT sum(cnt),sslemma,ppslemma,MAX(secperf4),ROUND(sum(cnt)/9.6,0) as pct FROM parsedinfl WHERE ppart=''4'' GROUP BY sslemma,ppslemma into cursor ppart4_with_second_perfect_distrib_by_ssmpl

see colnam=SECPERF4 and studies.dbf
', N'd', 100);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'presaordif_lxcjug2                                ', N'presaordif_lxcjug2                                                                                  ', N'SELECT a.presaordif,a.lxcjug2,count(*),MIN(a.ppslemma+ppslemma3),b.descr from presaordifs a,presaordif b WHERE mslemma=mslemma3 AND a.presaordif=b.presaordif group BY b.roword,a.presaordif,a.lxcjug2,b.descr INTO CURSOR presaordif_lxcjug2', NULL, N'd', 101);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'presaordif_lxcjug2_lxcjug23                       ', N'presaordif_lxcjug2_lxcjug23                                                                         ', N'SELECT a.presaordif,a.lxcjug2,a.lxcjug23,count(*),MIN(a.ppslemma+ppslemma3),b.descr from presaordifs a,presaordif b WHERE a.presaordif=b.presaordif group BY b.roword,a.presaordif,a.lxcjug2,a.lxcjug23,b.descr INTO CURSOR presaordif_lxcjug2_lxcjug23', NULL, N'd', 102);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lxcjug2_presaordif                                ', N'lxcjug2_presaordif                                                                                  ', N'SELECT a.lxcjug2,a.presaordif,count(*),MIN(a.ppslemma+ppslemma3),l.descr from presaordifs a,presaordif b,lxcjug2 l WHERE a.lxcjug2=l.lxcjug2 AND mslemma=mslemma3 AND a.presaordif=b.presaordif group BY l.roword,a.lxcjug2,a.presaordif,l.descr INTO CURSOR lxcjug2_presaordif', NULL, N'd', 103);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lxcjug2_lxcjug23_presaordif                       ', N'lxcjug2_lxcjug23_presaordif                                                                         ', N'SELECT a.lxcjug2,a.lxcjug2,a.presaordif,count(*),MIN(a.ppslemma+ppslemma3),l.descr from presaordifs a,presaordif b,lxcjug2 l WHERE a.lxcjug2=l.lxcjug2 AND a.presaordif=b.presaordif group BY l.roword,a.lxcjug2,a.lxcjug23,a.presaordif,l.descr INTO CURSOR lxcjug2_lxcjug23_presaordif', NULL, N'd', 104);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'lxcjug2_presaordif_per_msmpl                      ', N'lxcjug2_presaordif_per_msmpl                                                                        ', N'SELECT a.lxcjug2,a.pstem3,p.msaoristyp,a.pstem1,count(*),count(distinct mslemma),l.descr,p.descr as aordescr,LEFT(c.descr100,80) as presdescr,MIN(mslemma),MAX(mslemma) FROM parsedinfl a,lxcjug2 l,pstem3 p,codes c WHERE c.colnam=''PSTEM1'' AND c.code=a.pstem1 AND a.pstem3=p.pstem3 AND a.lxcjug2=l.lxcjug2 AND NOT EMPTY(a.pstem1) GROUP BY l.roword,a.lxcjug2,a.pstem3,p.msaoristyp,a.pstem1,l.descr,p.descr,c.descr100 INTO CURSOR lxcjug2_presaordif_per_msmpl', N'This lxcjug2-presaordif distribution per msmpl is a superset of the similar distrib (lxcjug2_presaordif ) which is also per msmpl but confined to msmpl in which both ppart1/3 occur, and which is therefore a subset of this one. Therefore, this one is better (more complete)', N'd', 105);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'fgclass_distrib                                   ', N'fgclass_distrib                                                                                     ', N'SELECT a.fgclass,i.fgclassnam,b.lxcat,g.lxcatname,j.m4class,j.descr as h4classname,d.nomclass,f.nomclasnam,g.osc,u.oscname,f.openclose, i.pronominal,sum(a.cnt),sum(a.pct) FROM class a,lxclass b,gramclas c,tclass d,nomclass f,lxcat g, thraxclass h, osc u,fgclass i,m4class j WHERE h.m4class=j.m4class AND a.fgclass=i.fgclass AND c.tclass=d.tclass and d.nomclass=f.nomclass AND h.thraxclass=a.thraxclass AND u.osc=g.osc AND b.lxcat=g.lxcat AND a.lxclass=b.lxclass and b.gramclas=c.gramclas GROUP BY i.roword,a.fgclass,i.fgclassnam,b.lxcat,g.lxcatname,j.m4class,j.descr,d.nomclass,f.nomclasnam,g.osc,u.oscname,h.m4class,f.openclose,i.pronominal INTO CURSOR fgclass_distrib', NULL, N'd', 106);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'anclin_seg_types_by_termini_reasons               ', N'anclin_seg_types_by_termini_reasons                                                                 ', N'SELECT a.dscntminus,d.descr100,a.anctminus,c.descr100,count(*) from anclin a,codes d,codes c WHERE a.dscntminus=d.code AND d.colnam=''DSCNTMINUS'' AND a.anctminus=c.code AND c.colnam=''ANCTMINUS'' GROUP BY a.dscntminus,a.anctminus,d.descr100,c.descr100 INTO CURSOR anclin_seg_types_by_termini_reasons', NULL, N'd', 107);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'distrib_of_wstyp_by_report_lxcat                  ', N'distrib_of_wstyp_by_report_lxcat                                                                    ', N'SELECT b.dfunc,b.grel,b.acfpair,a.lxcat,b.report,r.descr,count(*),MIN(b.lemma),MAX(b.lemma),count(distinct b.lemma)FROM gnt a,gnt b,report r WHERE r.report=b.report AND a.gntnum=b.hdptr AND b.periodcmpl=''P'' AND b.grel>'' '' AND b.lemma in (sele lemma FROM lexeme WHERE wstyp=''W'') GROUP BY b.dfunc,b.grel,b.acfpair,a.lxcat,b.report,r.descr into cursor distrib_of_wstyp_by_report_lxcat', N'There are 12 lexeme that are WS-type (lexeme.wstyp=W)

They have 19 reports (19 constructions) that fall in four kinds:
1. conjunctive (SCONJ) 42%
2. adjectival (WSCJ) 2%
3. adverbial with WS complement (WSC) 31%
4. adverbial without WS complement WST 25%
	where the apparent complement already has a natural grammatical relation
	and the WS adds a semantic nuance (about, asif) and modifies the apparent complement
	and the WS word is terminal (transparent to the syntax).', N'd', 108);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'declension_by_class_distrib                       ', N'declension_by_class_distrib                                                                         ', N'SELECT p.decl,d.ddescr,p.class,c.classname,sum(p.cnt),count(distinct p.lemma),MIN(lemma),MAX(lemma) FROM parsedinfl p,class c,decl d WHERE p.decl=d.decl AND p.class=c.class AND p.decl>'' '' GROUP BY d.roword,p.decl,d.ddescr,c.roword,p.class,c.classname INTO CURSOR declension_by_class_distrib', N'declension is a family of subdeclensions.
subdeclension has one termination per parsing.
Most classes (A,J,O,o,p) have more than one declension/subdeclension per lexeme.
Nouns usually have only one declension/subdeclension, but  even they often have more than one.
SELECT lemma,lexart,lxclass,count(distinct subdecl) FROM parsedinfl WHERE subdecl>'' '' GROUP BY lemma,lexart,lxclass INTO CURSOR temp1
SELECT lxclass,dcnt_subdecl,count(*) FROM temp1 GROUP BY lxclass,dcnt_subdecl INTO CURSOR temp2

', N'd', 109);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'subdeclension_by_class_distrib                    ', N'subdeclension_by_class_distrib                                                                      ', N'SELECT p.subdecl,s.descr,p.class,c.classname,sum(p.cnt),count(distinct p.lemma),MIN(lemma),MAX(lemma) FROM parsedinfl p,class c,subdecl s WHERE p.subdecl=s.subdecl AND p.class=c.class AND p.decl>'' '' GROUP BY s.roword,p.subdecl,s.descr,c.roword,p.class,c.classname INTO CURSOR subdeclension_by_class_distrib', NULL, N'd', 110);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'codeselfid_codetyp_distrib                        ', N'codeselfid_codetyp_distrib                                                                          ', N'SELECT c.codeselfid,LEFT(c1.descr100,40) as codetyp,c.attrnam,c2.descr100,count(*),ROUND(count(*)/11.28,0) as pct FROM colnam c,codes c1,codes c2 WHERE c1.colnam=''CODESELFID'' AND c2.colnam=''ATTRNAM '' AND c.codeselfid=c1.code AND c.attrnam=c2.code GROUP BY c1.valord,c2.valord,c.codeselfid,c.attrnam,c1.descr100,c2.descr100 INTO CURSOR codeselfid_codetyp_distrib', NULL, N'd', 111);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'distrib_lxcat_by_dfunc                            ', N'distrib_lxcat_by_dfunc                                                                              ', N'SELECT d.dfunc,d.dfuncnam,a.lxcat,l.lxcatname,count(*),ROUND(count(*)/433.94,0) as pct,MIN(a.lemma),MAX(a.lemma),count(distinct a.lemma) FROM gnt a,lxcat l,dfunc d WHERE a.dfunc=d.dfunc AND a.lxcat=l.lxcat AND periodcmpl=''P'' GROUP BY d.roword,l.roword,a.lxcat,l.lxcatname,d.dfunc,d.dfuncnam HAVING count(*)/433.94>.4 INTO CURSOR distrib_lxcat_by_dfunc', NULL, N'd', 112);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'compare_thraxclass_with_m4class_pronominal        ', N'compare_thraxclass_with morphological class/pronominal                                              ', N'SELECT f.m4class,m.descr as label,f.pronominal,t.thraxclass,t.thclassnam,MIN(f.fgclass) as fgclass1,MAX(f.fgclass) as fgclass2,MIN(f.fgclassnam)as name1,MAX(f.fgclassnam) as name2,MIN(f.lxcat),MAX(f.lxcat),count(*) FROM class c,fgclass f,thraxclass t,gnt g, m4class m WHERE g.class=c.class AND c.fgclass=f.fgclass AND c.thraxclass=t.thraxclass AND m.m4class=f.m4class GROUP BY t.roword,f.m4class,f.pronominal,t.thraxclass,t.thclassnam,m.descr into cursor compare_thraxclass_with_m4class_pronominal', NULL, N'd', 113);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'adjunct_complement_distrib                        ', N'adjunct_complement_distrib                                                                          ', N'SELECT a.ac,count(*),ROUND(count(*)/433.94,0) as pct,LEFT(c.descr100,20) as adjunct_complement FROM acdfunc a, report r, gnt g,codes c WHERE a.ac=c.code AND c.colnam=''AC '' AND g.periodcmpl=''P'' AND g.report=r.report AND a.acdfunc=r.acdfunc GROUP BY c.valord,a.ac,c.descr100 INTO CURSOR adjunct_complement_distrib', NULL, N'd', 114);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'conjtyp_distrib                                   ', N'conjtyp_distrib                                                                                     ', N'SELECT l.conjtyp,c.descr,count(*),ROUND(count(*)/53.97,0) as pct,count(distinct g.lemma),MIN(g.lemma),MAX(g.lemma) FROM gnt g,lexeme l,conjtyp c WHERE c.conjtyp=l.conjtyp AND g.dfunc=''C'' AND g.lemma=l.lemma AND periodcmpl=''P'' GROUP BY c.roword,l.conjtyp,c.descr INTO CURSOR conjtyp_distrib', NULL, N'd', 115);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'refrel_distrib                                    ', N'refrel_distrib                                                                                      ', N'SELECT r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip,count(*) FROM gnt a, refrel r, srcclass s WHERE a.srcclass=s.srcclass AND a.refrel=r.refrel GROUP BY r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip union SELECT r.stage,a.anaclass,'' '' as srcclass,a.erel,r.descrip,count(*) FROM gnt a, erel r, srcclass s WHERE a.anaclass=s.srcclass AND a.erel=r.erel GROUP BY r.stage,a.anaclass,a.erel,r.descrip into cursor refrel_distrib', N'SELECT r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip,count(*) FROM gnt a, refrel r, srcclass s WHERE a.srcclass=s.srcclass AND a.refrel=r.refrel GROUP BY r.stage,a.anaclass,a.srcclass,a.refrel,r.descrip;
	union SELECT r.stage,a.anaclass,'' '' as srcclass,a.erel,r.descrip,count(*) FROM gnt a, erel r, srcclass s WHERE a.anaclass=s.srcclass AND a.erel=r.erel GROUP BY r.stage,a.anaclass,a.erel,r.descrip into cursor refrel_distrib', N'd', 116);

INSERT INTO [distrib] ([DISTRIB], [DISTNAME], [COMMENT], [COMMENT2], [DISTRIBTYP], [PRK1DIST]) VALUES (N'disc_view                                         ', N'disc_view                                                                                           ', N'SELECT a.disctyp,a.disctyp2,b.*,d.descr from disc b,discstruhd a,disctyp2 d WHERE a.discstruhd=b.discstruhd and d.disctyp2=a.disctyp2 INTO CURSOR disc2
SELECT a.bkchapvers,a.word,a.report,a.gntnum,a.hdptr,d.discexpres as q1,d.disctyp2,d.descr,e.discexpres as q2,e.disctyp2 as disctyp3,e.descr as descr3,f.discexpres as q3,f.disctyp2 as disctyp4,f.descr as descr4,g.discexpres as q4,g.disctyp2 as disctyp5,g.descr as descr5 FROM gnt a LEFT OUTER JOIN disc2 d ON d.disclev=1 AND a.gntnum=d.gntnum LEFT OUTER JOIN disc2 e ON e.disclev=2 AND a.gntnum=e.gntnum LEFT OUTER JOIN disc2 f ON f.disclev=3 AND a.gntnum=f.gntnum LEFT OUTER JOIN disc2 g ON g.disclev=4 AND a.gntnum=g.gntnum ORDER BY a.rn INTO CURSOR disc_view', NULL, N'p', 117);

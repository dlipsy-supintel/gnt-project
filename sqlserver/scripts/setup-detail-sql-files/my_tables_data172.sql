INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (1, N'conjunctive-conjunct-reports (constructions)                                    ', N'2010-02-26', N'Constructions (cnstmast.dbf, fruit of syntax) were first begun Sep2009, but with a long prior basis.
They have become the 6th internal pillar area of the DR syntax,  besides 1.) hierarchal grammatical  relations 2007 (structure,reports,functional categories,lexical categories: heart of syntax), 2.) rules/constraints 2007 (syntxsql.dbf,everse.prg), 3.) referencing May2008 (refrel) 4.) discourse Jan2009 (discourstrack), 5.) lexical/lexeme/simplex/class/category/morphology/inflection Sep2009, 7.) RDB Nov09 (system, data dictionary) 
There are (Sep10) 70 constructions (50 regen, 32 negative constructions). There will be hundreds. It will be the most conspicuous user part of the DR system and the basis for organizing the electronic syntax book (along with the charts and sectioning).


called kaib in syntprojlog.rtf
In spring 2010 or earlier I worked hard to separate out the conjunct adverbs (report.sconjunct=Y for certain reports) for certain constructions). I developed an elaborate set of them, especially centering on negative elliptical conjunction constructions.
However I began to dislike the difficult complexity more and more.
Finally 27Jul2010 I decided to complete the divorce. The constructions are good. But they do not need special reports. The reports can be simplified, and also divorced from the hfunc, so that they transfer out of the standard hierarchy (losing frel altogether) and transfer to the conjunctive web as dfunc=c, the other branch of the conjunctive web.
This change was part of the kai simplification project

*the end of the kaib project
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

Now I am tired of the clutter of reports whose different purposes is unclear. I have embarked on the kai simplification project (actually now for all coordinating adverbials). I am ripping out (consolidating) excess coordinating adverbial reports left and right. This part of the kai simplification project is to destroy report.sconjunct, the very project I labored long and hard at. I am quite motivated to protect my investment, if I could find any reason. But I can''t find any at all. (The construction correlation is just mushy crossover interference with no substantial reason itself). And the imperative to simplify if possible overrides. Unnecessary complexity is not just a possibly interesting optional secondary feature. It is an enemy.  It grows like weeds. Soon it ruins the garden. Even though the little weeds are cute by themselves to some eye in their proper environment in their own unique multicultural way, they disrespect the higher order, which has much more value than they do individually.

Of course the nagging fear is that there is some real reason and that after I rip the sconjunct out, I will remember/discover what the reason is and want the sconjunct back and regret my rashness.  But waiting Oct09-Jul10 is not rashness.

One good thing survives from the kaib project: all KAI point their supatr foreward!
', N'RESTRPTR, NEGPTR, REFADV, SCONJUNCT, CONSTRUCTIONS
(related are adverbial conjuncitons. see syntproj 4Mar10 elim ALSEV February 26, 2010)
1. eliminate octhanptr-secrtyp and bring it under constructions, somehow. (partly by transferring to refadv)
	(but you have not even considered the puny hinterland of r2report and secondary reports before wrecking this!)
	[It has now totally escaped me why I wanted to wipe out these secondary relations,
	[other than they seemed vaguely too complex 
	[17Jun17 I moved some octhanptr to refadv and the rest of r2report.dbf (and secrtyp)  I eliminated as grel=OC]
2. eliminate negptr and bring it under constructions, somehow.
3. on ALSEV transfer the octhanptr to refadv
4. eliminate refadv and bring it under reference somehow (which has visual tracking)
	(report.refadvsw, conjunctv)
5. sort out the sconjunct, which reports require hdwd.kaigrp>0




*required refadv is for ALS- and BAPP only.
SELECT a.lemma,r.report,r.rlemma,count(*) FROM gnt a,report r WHERE refadvsw>'' '' AND a.report=r.report GROUP BY a.lemma,r.report,r.rlemma

*this shows that REFADV and CNSTNUM are independent of eachother (a, b, a and b, neither)
SELECT a.lemma,r.report,r.rlemma,count(*),MAX(a.gntnum),c.cnstnum FROM gnt a,report r,cnstpart5 c WHERE refadvsw>'' '' AND a.report=r.report  AND a.gntnum=c.gntnum GROUP BY a.lemma,r.report,r.rlemma,c.cnstnum

However it is also apparently true that the cnstnum+refadv overrides the sconjunct
SELECT a.lemma,r.report,r.rlemma,count(*),MAX(a.gntnum),c.cnstnum FROM gnt a,report r,cnstpart5 c WHERE refadvsw>'' '' AND a.report=r.report  AND a.gntnum=c.gntnum AND a.hdptr in (sele gntnum FROM gnt WHERE kaigrp>0) GROUP BY a.lemma,r.report,r.rlemma,c.cnstnum
');

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (2, N'verbtype (lexeme project)                                                       ', N'2010-04-12', N'2012 verbtype is simplified to 11 (only 2 crossovers G/M) (other potential crossovers identified with semfunc=DATOB)
Apr-Jun10 Verbtyp. Verbtyp was switched to verbtype 1Jun10.
The verbtype was completed (for the lexeme). and advscale was added.
1Jun10 the verbtyp system (now verbtypo) was abandoned and the verbtype system was introduced.
verbtype is lexeme-based.
predtyp is occurrance-based
', N'all lexemev.verbtyp>'' '' for the whole NT
This is a very ambitious project given that I only have 20% coded.
To do it, I examine each lemma and code one or more gnt.DO/IO/DATOB for each lemma 
(in uncompleted sentences usually).
Note that since some results are accidental due to the lack of examples,
I have provided a verbtyp2, which is supposed to represent the actual type of the verb, or possibly the dominant type.

');

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (3, N'lexical class (category/function) lexeme                                        ', N'2009-04-01', N'The lexical class project was started in 2009 based on Trask''s idea that form class (lexical category) has superseded the mushy concept of class.
Late in 2009, but starting in July, the pronoun was broken into two classes, generic and personal, to accommodate the need to have an exclusive default function per class, given that a substantival lexeme/class/lexical category could never function adjectivally.
The class project was one of my largest.
', N'1. Each lexeme should have only one class (class should not vary with syntax usage as KAI does in GRAMCORD).
2. Each class should have only one functional category.
Many lemmas were changed, combined or divided and their classes were changed from Gramcord to DR syntax.
(see gramcord_change.dbf)
As a complement to the lexical class project, the categories and functions were fully developed.
Lexical class project is complete for the entire NT. It is not affected by syntax completedness.
');

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (4, N'RDB                                                                             ', N'2009-09-01', N'The RDB with filnam,colnam,fcolnam,uk,fkey (and later ukcolnam)  was started in 2009. Valid values project was started 2011 with codes, validval.prg and many tables and programs now obsolete. In 2013 I introduced a more rigorous coltyp2 and aliases and revived validval.prg. Dec 2013 I introduced pcfcolnam.dbf and redund.dbf for foreign keys and I proposed eliminating fkey.  I worked on many revisions of foreign keys and parent-child file relations in 2012-2014.
In 2014 I introduced a more complete and rigorous system for 1-column foreign keys (fkey1col all parent-child relations must have one) and gramtags and ancestral lines and inherited columns and for a basic UK (every table must have one, even if it was not parent or child) and redundant columns.
Apr15 I provided a crucial definition of the multi-column FK and their corresponding mcol parent UK in dualfkeym.dbf so that dualfkey2.prg could auto-update the child foreign keys when the parent keys were changed so that the foreign key relations would be maintained and not molder.
In Jun20 I created a new redundant inherited column system for inheritcol.inhertyp and fcolnam.inheredund.
Feb 21 I revamped the description of the RDB (see syntxovervw.dbf under RDB 2)

', N'Each file in filnam has one or more unique keys (in UK.dbf enforced by UK.prg)
Each foreign key (fkey.dbf) is enforced (fkey.prg).
Data dictionary (colnam.dbf) is enforced and the columns in the files are tracks (fcolnam.dbf).
Valid values of each column are enforced (fkey.dbf, colvalxx.dbf, fkey.prg)
Documentation is extensive for each program, file, column.
Derivation and changes from Gramcord is strictly enforced
(gcvers3.dbf, gramcord_change.dbf)
The relation of the full DR syntax system and the directory files is tracked (and automated)
(files.dbf, files.prg, dbfcol.dbf, dbfcol.prg, dbfcols.dbf, dbfcols.prg)
Comment tracking exists in memos.dbf.
Program tracking (for global search) is in prgtxt.dbf and prgtxt.prg.
In order to relieve the pressure to put redundant colums from parent tables in child files, views.dbf shows the full picture.
RDB is not affected by completedness.
');

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (5, N'morphological derivation (inflectional interface)                               ', N'2010-01-01', N'The morphological interface (between the semantic lexeme/simplix and its underlying morphology) is a set of tables that deals primarily with conjugations, declensions and simplexes, based on class/lxclass, standardized inflections and pars7 and the trunk system of morpheme analysis.
The main morphological/inflectional interface project was started about Jan 2010 and earlier (although the trunk-ptrunk-termin system was divised around 2001). It was extensively revised Jan 2011 to accommodate utf8 (the utf8 project) and strengthen it. At that time the morphological simplex (msmpl) was added with its lemma and the morphological lexical lemma was added and the difference between semantic and morphological tables was made consistent, and lexeme was subordinated to ssmpl, the semantic simplex.
In March 2011 came the third wave of the morphological interface. The inflections in parsedinfl were generalized to all lemmas (not just the gnt NT occurrences, and broken in 3 levels of parsedinfl. And much of the morphological data and utf8 was removed from from gnt. And the lexeme hierarchy became permanent parent tables, no longer extracted from gnt. Many of the lexeme generalizations/groupings like comparatives and upper case were combined into lemprofil2. (although the extraction was revived).
In Oct2012 a significant reorganization took place in the inflectional interface when the definition of the standard inflection was simplified to make only one standard inflection per mlexeme-pars7, and one standard termin per cjug-pars7 or per mscjug-pars7, and one standard termin per subdecl-numb-case or per mlxdecl-gend-numb-case. The parsedinfl rowtype (stnst) was completely reorganized and much of the stnst and termexcep were derived from nstword and nstreas. Secjug was elininated in favor of the dwarf mlexemes so that mscjug could become accurate in mlexeme and mslexeme, not merely most frequent.
In 2014 stnst was replaced by stdm/stdl and 2015 stnst was eliminated from the system.
In 2016 the msvstemiw stem system was introduced and completely revised for verbs and is beautiful finally and well validated and attributed. See decision tree in colnam.comment for colnam.colnam=MSVSTEMIW.
The suppletive system was greatly simplified. The alternates and all morphological lexemes where given one root to make them more morphological.




', N'1. simplexes (and standardized prepositional prefix)
2. inflections (including accent standardizations and classes)
3. conjugations and declensions.
4. standardized inflections
5. principal parts
6. heads participles, and all declensional and conjugational heads, both for lexeme and simplex
modeling of the relations between the declension
The morphological project has been fully completed for the entire NT.
It is independent of syntax completedness.
');

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (7, N'relative clause classification                                                  ', N'2010-05-15', N'Earlier I had started a paper on the OTO inverted PP
	as a scholarly introduction of my system to Gramcord.
But it was controversial (and lacked foundation in lexical class)
	so I conceived a less controversial one that would use the results of my system.
see proc.dbf and rcclassif1.prg', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (8, N'advscale and complementary PP EIS/PROS/EPI                                      ', N'2010-06-01', NULL, NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (9, N'predtype chiefpd (complement definition) sprart                                 ', N'2010-06-09', N'27Jul2010 note that predtyp.prg was replaced by chiefpd.prg
which operated on predtyp that are strictly determined by grammatical relation (report)
The two concepts of complement were resolved by definition.
gnt.chiefpd identivies the broader concept of predicate complement.
	while report.acdfunc=O/M identifies the narrower concept of complement.
	
********older
predtype (occurrance) -verbtype (lexeme) is perhaps the most important integrative overview of DR syntax.
claustyp (the finite precursor of predtyp) was started Apr08 
a few months later it was changed to predtyp
predtyp continued with heavy programming until Jul09
At  that time it was suspended for the lexical class, RDB and morphological/inflectional interface.
Apr-Jun10 Verbtyp. Verbtyp was switched to verbtype 1Jun10.
The verbtype was completed (for the lexeme). and advscale was added.
Finally almost a year later predtyp (for the occurrance) was resumed 9Jun10.
At 9Jun10, predtyp(prg/dbf) was not yet integrated into the GNTGC RDB.
General Fall-through order
1. link verb with predicate complement
2. transitive verb with OC
3. transitive verb with DO but no OC
4. transitive/intransitive/link with IO but no DO
5. transitive/intransitive/link with adverb (adjunct)
6. transitive/intransitive/link bare

Beyond having an accusative DO, apparently the definitions of transitive are stretchy:
										lexemev.verbtype	gcverst.predtyp (occurrance)
discourse/infinitival object.	N					Y
dative/genitive/prefix objects.			Y					N
retained object/dop					
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (10, N'adverbial conjunctive web. upfunc=c                                             ', N'2010-07-27', N'The conjunctive web (formerly dfunc=C) was expanded to coordinating adverbials (dfunc=c)
First the EVER project. Then report=ALSEV (as part of kai simplification).', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (11, N'the five use comparison attributes                                              ', N'2010-07-27', N'May14 I redid the 24 tables of the five use comparison attributes (see syntxovervw.) most of the old terminology like internal/external, conversion order, linkage and categories has been replaced.

Terminology below all obsolete.
three functional links (now the 5 categories)       
               
I brought order to the whole subject of functional links.
See definition.
The three functional links (cat, dfunc, hfunc) in their chains and sequences, are at the very heart of DR syntax.  This systematic distinction between the three, and their sets, (relation, use, linkage, sets) is perhaps the most unique distinctive of the DR syntax system.  It is probably fair to say that no other system makes the consistent distinction between these three links as foundational as DR syntax.  It is also fair to say that the DR syntax will be confusing unless the student learns the definition and elementary use of the three functional links.


Nov11
This idea is now renamed to the 5 categories (see cat.dbf) {probably hfunc,dfunc/acdfunc,lxcat,ihfunc,ihfunc2: basically the components of lxstructype}
(1) lexical category lxcat=SJVPBC
functional category SJVPBC
	(2) dependent function (dfunc)
	head component function
		(3) external (downplayed)
		(4) internal 1 (ihfunc)
		(5) internal 2 (ihfunc2)
where the grammatical relation contains the head and dependent functions.
(see project 10, 13 and 28)', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (12, N'kai simplification                                                              ', N'2010-07-27', N'10Dec19 KAI simplification restarted. See projloglab and studies. reqkaigrp was redone.


1AUG2010 KAI simplification completed. 
1. Adverbial
	ALSEV		203		(head-unspecified Bx)
	ALSF		132		(head_specified BV)
2. coordinating conunctive
	BOTH		13
	K			1986
3. main conjunctive
	MCONJ	427
4. subordinating conjunctive (eliminated Oct11)
	SCONJ	2

SELECT report,fpair,count(*) FROM gnt WHERE lemma=''KAI '' AND report>'' '' GROUP BY report,fpair

I reduced all adverbial KAI to two reports (ALSF fpair=BV, ALSEV dfunc=c) except a few conjunct adverbs. report.sconjunctv=Y. [I actually started this project with the EVER simplification project, also involving getting rid of secrtyp=1, the trinary conjunctive secondary relation.] When I completed the non-conjunct part of the KAI adverbs, then I expanded KAI simplification to the conjunct adverbs (report.sconjunct=Y) and to all the other coordinating adverbs besides KAI (bconjunctv>'' '', which were much less than KAI).  I began reversing projnum=1.
Extended to be called sconjt destruction project.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (13, N'head-unspecified relations                                                      ', N'2010-07-29', N'xhfunc=x
get rid of dfunc=c for adverbial or coordinating adverbial (change it to Bx) 
	but keep cx for EVER only (AN/EAN) because it is second tier down in the conjunctive web.
introduce fpair=Cx,Bx, ix (where x=unspecified hfunc)
head-unpecified project formerly called hfunc mitigation project
x=unspecified hfunc.
********************************************
*********************So the plan is now:
1 Keep the intimlev (standard hierarchy-conjunctive web) intact as is 
2 add the conjunctive particular dfunc=c, and make the conjunctive web 2-tier hierarchical (EVER project)
3 extend the fpair to head-unspecified (Cx,Bx,cx,ix) with the unspecified hfunc
4 extend the head-unspecified relations into the standard hierarchy (the conjunctive web is all head-unspecified).
	adverbial relations will be both head-specified and head-unspecified
	conjunctive/particular will be only head-unspecified
	substantival/adjectival will be head-specified
********************************************
********************************************
head-unspecified fpair project is an extension of the sconjunct destruction project [an extension of the kai simplification project]

Sep19 Neither acfpair nor fpair have ever had the head specifier (rephfunc) removed and the "plan" was never implemented, fortunately.', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (14, N'negative simplification                                                         ', N'2010-08-01', N'28Aug17 the 2017 negative cnstnum revision is largely completed
half of the negative reports are eliminated
all negatives with negptr>0 have constructions (42 of them)
They are the basis of the revised constructions in preparation for the MVP with Ian.
the are all
a following negmorul=1 with mvptr
b following negmorul=1 with mv2ptr (cnstnum=211-217)
c following negmorul=O/M fixed.
d mvptr=0 and periodcmpl='' '' (negmorul=X)
sqlnum=1800,1801 are added and backed up by validations in cnst.prg

21Jul12 started negderiv.prg (start over)
a project to derive the 32 negative constructions from scratch directly from negmo/hdptr/lexeme etc, bypassing report/repderiv and all existing cnstprg/cnstsql.
The first construction is 60-61 OU MJ (hopefully the easiest)
I also started to redo es_negative_constructions_overview_intro.odt from scratch.
I used outlining (including polytonic Greek), but was unsuccessful in implementing the I A 1 a numbering system.



4May12 In attempting repderiv.prg with reports NECBV,NEBV,NEG,BFNEG I hit an apparently irreducable brick wall of circularity. It appears that with verbal negatives I started in the middle with the existing arbitrary reports and the constructions followed. But there is no consistent basis for the four reports themselves in the first place. It is built on sand.


21Sep10. I am consolidating NECBS/NECBJ/NECBB into NECB, a head-unspecified relation with fpair=Bx.

8Sep10. I completed the mv2neg.dbf project that justifies all instances of negptr<>mvptr.
It includes regensql for every mv2neg.
It includes the mv2neg5.prg that autogenerates mv2neg5.dbf.
Getting rid of the mush out of negptr paves the way to firm up negatives for the outlines project (ebook TOC).

21Sep10 I added the double negative constructions (expanded the follower negmorul)

23Aug10 I removed the negtyp (negmast, negreplem) and all their UK/FKEY/syntxsql,filnam/colnam/fcolnam
after making sure that all the gnt.negmo are in some construction with cnstpmast.negmorul>'' '' and that those all have regen programs. It is a milestone. The negtyp system had been a feature of my syntax system since the beginning in 2007.

18Aug10 I have succeded in producing regensql/prg for several of the negative constructions. I am working on cnstnum=7,11 now (the biggest badest one). I succeded with negjunct.prg so far but not the regen.

9Aug10 I have been working on negative simplification for a week steadily. I have been focusing on reforming cnstmast and rel2 to accommodate negatives. So far I have made many changes and sql''s, but overall the project has proven intractable. Somehow it seems more intractable than the kai simplification.
I put gnt.negmo in RDB and negptr (got rid of negmo=m/o and negptr=0).
I am considering subsuming rel2 under cnstmast and getting rid of rel2 altogether (it is bad to have different kinds of support files, with some words in one and some in the other).
Even though DR grammar is about relations and rel2 is binary and cnstpart5 is not, cnstpart5 is more RDB because it operates as an extension of gnt, focusing on more attributes of one word, whereas rel2 is not normalized because of the two slots=2 different words.

2-row construction A-A and A-B seems klutzier than simple 1-row A-B binary relation, but the attribution and SQL for the 2-row construction is superior.

see syntxprojlog Thursday, August 05, 2010

25Sep09 I planned to shift the NEB/NECB system into constructions.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (15, N'construction simplification                                                     ', N'2010-08-10', N'The construction simplification project first grew out of the negative simplification project when I decided to put all negatives in constructions. 
The main thrust of the original construction simplification project is
1. create valid relations within constructions [inherent in cnstpart-cnstpart2]
2. transfer all rel2/rel5 to constructions and eliminate rel2/rel5 [completed 23Aug10]
3. create a standard system of lead parts  for every construction [completed by 23Aug10]
	(including a lead part in every cnstnum-cnstgrp, except some special binary relations)
4. create regen to autogen all constructions programmatically from triggers in gnt.dbf [23Aug10 2/3 done]
5. provide a basis for a construction outline/index

In the beginning I recongnized that DR that Syntax/Grammar was about two things: word sets and binary hierarchical relations, and that the relations were just specialized word sets. I focused on structure sets, which consisted entirely of hierarchical relations, or at least were generated by such relations.  Having the same superior (e.g. sibs, kaisibs) is a simple relation within sets. I asigned absolute addresses to words (gntnum) in the NT. I also assigned relative member addresses (ID) each word word in the section or isn (sect-sectrn), which may be used as the the unique member identifier within any verbal unit also. 

The new element in the in DR syntax introduced by the construction simplification project is to have a UNIQUE PART ID for each WORD in every construction, not just for each substructure (remember that constructions initially contained mostly terminal words, but there is no reason for the construction not to contain a structure head without containing the head''s dependents, the way a structure must do). The new point here is that with each construction member uniquely defined, there is an automatic (unordered except by roword) relation between every (random) pair of members of the construction. The process has already automated the proliferation of relations that the DR system was vaguely groping after in grelation.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (16, N'construction outlines                                                           ', N'2010-08-12', N'Build an exhaustive outline/classification/index of the constructions for
mid Dec 2010 I started to write outlev.dbf/prg (and outlin.dbf) (for work with Lyle)
I realized that all my internal work is useless without an organization that actually works in a utf8 interface

KAI
Negative
WS
the article
the relative clause
comparatives (than, gen)
infinitival types
participial types
predicate types
uses of the preposition
architecture/gaps
structure parts
object complements


I started a new TOC system 5Sep2011. see project
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (17, N'class up/dn function (eliminate category) rescinded                             ', N'2010-09-04', N'May14 The current system for head-dependent pair with its grammatical relation is described in uscpair (lxcat-dfunc-hfunc-hlxcat).
See syntxovervw under the five use comparison attributes and their 24 tables.

**************** all obsolete below

29Nov12 The current system for head-dependent pair with its grammatical relation is the three categories (lxcat, dfunc, hfunc) where head component function breaks into hfunc and ihfunc. The hierarchical chain is lxcat-hfunc-dfunc-lxcat-hfunc-dfunc-lxcat-etc)


2Nov2011
The new schema is lexical class->lexical category->abstract functional category->actual (dependent/head) functions
(see 1Nov11 for terminology reform and the 7 main terms
lexical/functional category, grammatical relation containing dependent/head component function, internal/external head component function)


*******initial project, not carried out
[I have decided to eliminate category and replace it with two class functions: control and dependency, the prototypes for syntactical up and down function. (See syntprojlog 3-5Sep2010.)]

[initially I put these columns in class.dbf, gnt.dbf, everse.prg and syntxsql.dbf, but then removed them]

********The upshot of this project is the addition of 3 theoretical columns: class.pronominal, cat.catdfunc/cathfunc,
(class pronominal function, categorical (dependency/control) function, which are also (default) class/lexeme functions.
These are theoretical attributes, not used in the syntxsql.dbf or programs, but adding an important clarification to the development of functions into functional categories. (see colnam.comment under colnam=catdfunc).

Category (cat) has been retained as the main attribute column because it summarizes the functional identity and properly groups the class/lxclass. However, cat has been subordinated under dfunc/hfunc, bringing lexical and functional categories into closer association. These are now "parent/child relations". However categorical functions catdfunc/cathfunc are not actually subordinate to syntactical functions dfunc/hfunc as the foreign key structure might imply. It is merely that they use the same names, so dfunc.dbf/hfunc.dbf are the master lookup/decode tables for cat.catdfunc/cathfunc.  The actual subordination runs in the opposite direction. Category function is the original default function that syntactical function usually adopts, but may vary from.

The very massive changes that I originally contemplated for this project did not happen. I put in a bunch of changes in syntxsql, and then removed them all when I discovered that the 4 functional links were more complicated and harder to use and understand then the 3 functional links, not easier as I had thought.

Even though I backed out of a very major project (cat was in 48 columns and over a thousand comment fields), the project has some substantial theoretical gains. 

1.) The definition of category (=head component function for organizer categories and =dependency function for the standard/conjunctive categories has been strengthened.
2.) The categories have been tied formally into functions by the connection between categorical functions and syntactical functions (see fkey.dbf under cfilnam.fkeycol=cat.catdfunc/cathfunc)
3.) The understanding that categorical and syntactical functions are merely contrasted by lexical permanence and variation in occurrance, not by functional direction (control/dependency) the way (syntactic) function and category differ.
4.) The restitution of the intuitive and helpful idea of default/original/prototype/inherent function to category (via its newfound catdfunc/cathfunc), which had been banned because category is not a kind of function and so could not be characterized as a default function, back when I was clinging to relational direction as the main distinction between category and (syntactic) function, back when categorical/class/lexical function did not exist yet. 
5.) Function (dfunc/hfunc) has been clarified instead to be syntactical function, because now it is contrasted with categorical function. Now the old difference is not really between category and function. The difference is simpler.  It is between syntactical function (variable with occurrence) and categorical/class/lexical function (invariant).
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (18, N'unicode/UTF8                                                                    ', N'2010-10-11', N'I had my interview with Lyle Brower 1Oct2010. He accepted utf8 unicode.
My first task was UTF8.

Unicode/UTF8 first are mentioned in downloads in my oldest entry in syntprojlog.rtf 7Aug07.
The use of notepad and the polytonic keyboard are the first enteries in the log.
I programmed in utf8 (whword.prg).
The discoveries (FoxPro does not do unicode).
Dec08 I wrote parseutf8 to  import UTF8 RM 1 from somewhere to gnt.dbf
At that time I started the utf8code table, containing many monotonic but very few polytonic.

I resumed UTF8 Jun09, Jan10


Starting in october 2010
The first project from me was to supply wordu
I successfully created utf8m and utf8p tables and wrote wordu.prg to create utf8 wordu for all NT words.
I successfully created wordu2.prg to transfer UTF8 words from logos into gnt.dbf
	so that I could compare my table-driven wordu to the actual wordu2 from Logos.
I believe this project is finally completed after 4 years.
Although other tasks could be built on this basis.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (19, N'sectioning (units)                                                              ', N'2010-10-11', N'Sectioning was started probably about 1996 with the purchase of Heavenword.
(I have saved an example of sectioning from 2001) see directory rhematic_sectioning.

The ideas for DR Grammar developed simultaneously with sectioning, although the sectioning project came first. The first syntax project and the first regular sectioning files are from 2004. They go hand in hand, although the 2004 syntax project did not produce any sectioning output.  I created at least 80 chapters of sectioning files manually without any connection to DR grammar or FoxPro or unicode.  The rules evolved and refined somewhat. Visual experiments were performed.

Jun06 I wrote some very detailed and good explanations of sectioning, before I started DR syntax (sectioning.rtf, sectioning2.rtf) The concepts and rules are mostly all there and still intact.

The 2007 syntax project (the present DR syntax system) could not originally produce sectioning because of the unicode obstacle in FoxPro.

I wrote  the sectline.prg 23Nov08. It produced the sectioning instructions. It was very long and sophisticated, but so terribly documented that I do not know how to use it now.

1Oct2010 I had my interview with Lyle Brower and sectioning is my second project after UTF8.
Now I need to do what I did Nov08 for real, with documented understanding and UTF8 wordu, portable into SQL server.
Mid October 2010 I produced a good sectioning UTF8 file of the NT (20% completed) readable in notepad/OpenOffice.
sectline.prg/sectlinout.prg. 
The hardest aspect was the line calculation for the divisions. That logic was done 2 years ago. But the continuation line logic was also very hard. I did it this month. 

June2011 I changed many of the rules for sectioning, particularly adding color, highlighting, and especially the two-verb line if one is terminal. I wrote an extencive ebook section on sectioning that is central to the whole DR syntax ebook.

Late 2011 I changed the terminology. section->unit. division->section.


10Mar14 SEMANTIC PARALLELISM I changed the sectioning standards to allow verbless colored lines (1)
	and (2) the double verb line if the terminal unit was a subject/complement
	and no other terminal subject/complement unit existed
	even though other adjunct subordinate units existed.
This radically new standard was implemented in Jude and James.
The previous standard was that one or two verbs must occur in every line.
Two could and occur if one unit was termal and the head unit had only one subordinate unit (and the pair was not excessively long).
The indentation level of the verbless line is dictated by parallelism only because the home line is immediately apparent.
The standards of clarity of the unit that each section or detachment belongs to are not compromised at all.
The purpose of the verbless line is to reduce artificiality and to enable poetic parallelism of the natural phrases.
It introduces an articstic element that enhances the flow and acceptability of sectioning.
Parallelism subordinates technical units and their sections under a more natural governance of natural semantic structure.
Some people might consider the semantic structure more important than the syntactical structure
	and reject the subordination of semantic structure to syntactical structure.
But such people would find no objection if both were preserved and they could consider the syntactical structure subordinate to the semantic.
This is a win-win modification of unnecessary rigidity. No syntactical sacrifice occurs.

This radical new poetic policy will free up many colored detachments from their foreign entanglement.
Although it will create more lines and more gangliness
	the trade-off will be more than offset by the gain of poetic parallelism (a highly desirable feature in itself).
The normal indent level of the colored verbless line detachment will equal the home line indent level, particularly if the detachments are introductory.
However parallel subordinate detachments, particularly detachments that are conjuncts of parallel subordinate units, will go on the parallel indentent level.
But verbless lines will not be used for postpositive interruptions. 
Isolated postpositives will normally be the only embedded foreign detachments: colored detachment lines will regularly consist of isolated words.




', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (20, N'interface with Lyle Brower                                                      ', N'2010-10-11', N'Monday, December 06, 2010
*I have come to a momentous decision about the interface project with Lyle Brower. The development project (input) for the other 75% of the uncompleted NT was a mistake at this stage. Sure, conceptually the development could focus on hdptr and report. But actually, the heart of my coding system is the integrated constraint with syntxsql.
I have contracted with Lyle for sectioning and diagramming first (output). But that is only 2% of interface output. Output is the feedback for input. The right order of system development is output first. None of my internal labor/system is of any use without an output interface. And it MUST be in utf8! (This points to the conversion from FoxPro to SQL Server/Visual Basic.) It is horrible to contemplate the years of reworking everything and the massive program relearning.


Oct 1, 2010 I interviewed with Lyle Brower to program the DR syntx interface,
or at least to start the programming so Pete and I can continue it.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (21, N'HTML from FoxPro                                                                ', N'2010-10-20', N'For a long time (years) I had believed that FoxPro should output the HTML code since Bryan told me that the project should be browser based.  About Jan 2009 I enroled in HTML class temporarily. This week (10/20/10) after I had successfully completed sectline/sectlinout prg and produced good utf8 NT sectioning in notepad, I began a search for a person to code me an HTML example of the Greek sectioning that I could copy in FoxPro, instead of the placeholder formatting codes that I put in the program temporarily.  I began to pursue 3 persons to do this HTML sample code (besides Pastor).
1. Ian Clemens'' friend (name unknown)
2. Andrew Duggan 610 357 7353 Website consult for OPC $50 per hour, duggan.1@opc.com
3. Dennis Pipper at LCC (I phoned a request for an HTML student for 1 day).

However I had already contracted with Lyle to write the HTML output (I think in VB, using the dbf''s)
Then Pete talked me into abandoning the the attempt, that I have been totally focused on for the last 2 days, to produce HTML out of FoxPro. His reason is that Lyle will write a much more complex, integrated, interactive HTML.
So now, instead, my focus is turning to HTML book writers like wordsmith.

Pete had 3 successes with OpenOffice as the HTMLwriter today (10/22/10)
1. he got the global tabs to work in OpenOffice (indenting is critical to the entire sectioning)
2. with the new version of OpenOffice, the tabs actually stay in the HTML, and they actually indent.
	(how many spaces is not known).
3. he got it to produce WYSIWYG unicode HTML, not the substitute numbers and greek letter names that is the default.
Then I learned how to edit HTML in OpenOffice
I learned about the <PRE> HTML command that preserves my formatting and prevents wraparound.
(and its relation to <DIR>)

1Nov10 I wrote chaptout.prg to produce a chapter view of the NT with head/report subscripts
(views=diagram, sectioning, chapter) I learned about the 2 kinds of font directives in HTML.


', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (22, N'SQL Server                                                                      ', N'2010-12-16', N'12/16/10
I downloaded SQL Server R2 Express because of utf8.
Lyle had originally wanted me to convert to SQL Server and visual basic because they did utf8 and FoxPro does not, but I refused because of the years-long investment in FoxPro, so he worked on the two HTML outputs (sectioning and diagrams) in Visual Basic from FoxPro using .NET to create the generators for those two outputs. But this month, I realized that I need utf8 in many memos and many other columns. So I want to convert to SQL Server/Visual Basic anyway. At this time I have not learned anything about SQL Server.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (23, N'ebook                                                                           ', N'2011-05-30', N'19Jul2011 for an overview of the present state of the ebook, and especially the ccfcc.dbf system for relating the FoxPro comment columns to the ebook odt files and ultimately to the organized HTML ebook, see nextcc.prg

I downloaded kompoz with Pete''s help to store the ebook sections with TOC.

', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (24, N'WS                                                                              ', N'2011-08-01', N'WS is the most complex word in the NT (from my perspective)
Goal: code report for all WS in NT and track them in WSTRACK.dbf maintained by WSTRACK.prg
Goal: develop an exhaustive system of decision tree for WS (and its 6 related words)
	WSEI WSEIPER KAQWS,KAQAPER, see WSTRACK.DBF
Goal: develop an exhaustive system of constructions, subconstructions, classifications, indexing, searches
Goal: clear ebook sections for all WS (descriptive)
Goal: clear ebook sections for internal coding and identification of all WS.
Goal: clear set of policies for WS decisions.
This WS system is to be the model for the ebook DR syntax centered on constructions, first of many.
It is a huge project involving some 748 words, many elliptical, 400+ done with reports (many not completed periods), but many of those needing verification
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (25, N'structure types                                                                 ', N'2011-05-01', N'structure type is the highest level typing of the structure as a whole.
as of 17Aug2011 it is well started, but not completed.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (26, N'distributive constructions ebook TOC                                            ', N'2011-09-05', N'The distributive constructions provide a small pilot project for TOC (table of content) 
	and organizing the constructions and their ebook sections.
There are 4 distributive methods: EKASTOS, ANA, KATA, DUO-DUO
Aug 11 I started the ebook sections for the four constructions (but they are far from completed) while working on the WS project
created the anakatatrack.dbf/prg. completed the construction classification=outline
1Sep11 I completed the reports for all NT occurrences (even the ones in uncompleted sentences)
(but not all occurrences of KATA, only the distributive ones, which are few)
4Sep11 I completed the 9 distributive constructions and one non-distributive ANA construciton.
5Sep11 I started on TOC for constructions by lemmas

ebook parts:
	constructions (cnstxx.dbf/prg/sql)
	TOC of construction parts/ verse by lemma, report, lemma-report,  (also TOC the constructions by sentence/verse/clause)
	construction outline (to be developed)
	ebook sections on the constructions/lemmas/reports
	ebook verse notes
	sentence sectioning
	sentence diagrams
	master page for each construction
	definitions
	master page for each sentence (with construction lists)
	
navigation
	
28Sep12
A serious development detour has prevented this initiation (see filnam.comment for colnam=OUTLEV) from progressing for almost 2 years. After creating the apparently solid and complete 32 negative constructions and the present outlin-TOC system to display the negative outline, the report derivation project discovered that the negative reports were arbitrary and way too complex and not objective and not a valid system for deriving negative reports. It was the worst disaster in the report derivation project. As a result, the negative reports had to be simplified and objectified for programmatic derivation based on objective conditions in gnt and report. The result of that was that the construction derivation programs were destroyed (and have not yet been revived). Not only were they destroyed, but the kinds of constructions and the outline itself needs to be redone. That is after the valid values project and the huge suspended semfunc project are completed. Until those steps are completed and the negative constructions are reconstituted and organized, the TOC-outlin project cannot even be restarted. (Jan14 The semfunc project is completed and the valid values project is in full course.)

Oct13 the outline project was revived under tocoutlin.dbf, outdescr.dbf, outline.prg. The test attribute for the outline was gnt.pnsjust. However, pnsjust was revised Jan14.

', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (27, N'ebook TOC                                                                       ', N'2011-12-10', N'TOCOUTLIN (5 tables and 5 programs) was started Jan14. See description under syntxovervw. The system actually generates the indented TOC outline and connects the row entries to simple constructions, const via tocoutlin.const and constgntnum.dbf. The TOC outline is manipulated using the keyboard function keys. It is much more integrated and user-friendly that the TOCPRG/TOCIDEA system, which can be transferred over to TOCOUTLIN and become obsolete. Tocoutlin incorporates some serious navigation prototypes using function keys. It is the interface for GNTGC that should integrate it all.

TOCPRG was started Oct11. These are programs generating tables of contents for instances of the classifications.
TOCDIM was started. The TOC''s are not just stray parts of the system. They are a major feature of the whole DR Syntax, especially its interface. They are now conceived as the main indepspnsible key to unlocking the content. They are starting to be born and take form, very late in life for DR syntax.
They are the substitution for the queries that I had imagined could unlock the power of DR syntax content,especially for reserachers. That was a pipe dream.
The content cannto be unlocked that way, by user-formed queries. It will remain hidden forever if only accessible by queries. The Logos 3/4 experiment with the OpenText beautiful syntax query system proved that specatularly when Logos 4 dumped it unceremoniously without a peep, obviously based on feedback from disilusioned users who found that the query builder reality did not begin to match the insufferable adverting hype of Morice Proctor.  There was nothing wrong with the query system itself, and the graphics programming was spectacular. The problem was not in primarily the query interface, although even if the query system had been spectacular, the concept is too hard for most non-programmers. The two problems with Logos 3 query were first in the clutzy, overly complex model that OpenText divised (they failed to grasp the fatality of not striving to simplify and pare down the basic model) and secondly the horrible quality control of the junky rush to publish. The coding was unpredictable and inconsistent and so the pattern feature of the graphic query could not pick up all the instances without a bunch of OR''s and trial and error. It was so bad as to be useless for most. I could hardly master it.
In contrast, DR syntax users will have vast arrays of TOC''s to guide them to the content of DR syntax.  Huge quantities of detail is not a violation of the requirement for basic model simplicity, as long is there is a guide through the maze. So the proper construction of the TOC''s is the key to accessibility and the user friendly interface.  Without the key to open the contents, the treasure remains burried. De non apparentibus et non existentibus ratio eadem est. (not appearing and not existing is the same thing). I cannot overstate how vast the TOC system will and should be.

The TOC system is very exacting and demanding. The attempt to implement it (bringing the content to light) has already caused major reevaluations of classification systems such functional relations, acfpair, the syntagma type. 


', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (28, N'resolution of head-unspecified reports                                          ', N'2011-01-10', N'See syntxprojlog.rtf 11/11/11
This project, "completed" mid November, involves resolving the unspecified potential head component function (report xhfunc=x) of the grammatical relation (report) into the "actual" head component function (and corresponding fpair) to be specified hfunc=sjVPb in gnt (while leaving the gnt.report conforming to the report.hfuncr, not hfunc.). The purpose of this is to be natural and simple because hfunc=Cx/Bx obviously do have a natural specified hfunc usually, and why hide it and complicate the simple fpair theoretical picture of grammatical relations? Although this is a resolution of sorts, in general it has the feeling of being unresolved.


', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (29, N'creation of xhfunc for grel/acdfunc                                             ', N'2011-11-11', N'see syntprojlog 11/11/11
the goal is to create a new grel (and grel1/grel2 hierarchy) that are independent of hfunc,
	to replace report, which will be relegated to a basement operation level.
The grel will accomplish the same unspecified generalization as the xhfunc=x was intended to do.
(I want to reduce the number of grel considerably, and also to eliminate reports from fragments).
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (30, N'create RDB constraints on the semfunc system                                    ', N'2011-10-30', N'Oct11 I started a project to put semfunc in a RDB (called gnt.report2 with its master report2.dbf since the early days of the project).  This was a messy, often unconstrained, confusing sprall of notes and semantic hints. The goals of the project are to create its tables semfunc and repsemfunc (the xref), and to complete semfunc for all dfunc=B or report=GEN and some other reports as yet undetermined, and to properly constrain all the rest.  I have written RDB constraints on semfunc, although syntactical constraints are minimized because a main difference between report and semfunc is the presence or lack of syntactical constraints, because semantics are not constrained syntactically.
By 4Dec11 I have populated all adverbials except 700 circumstantials.

This project was interrupted 1Dec11 by reportderiv.prg and has not been revived as of 1Mar12
A large amount of work was done on semfunc in late 2012 and 15 sqlnum use it, but as of 8Aug13 it was still ragged (see syntprojlog).

This project was resumed Jul/Aug13 and simplified to the point where most semfunc are required/prohibited by report.reqsemfunc=R/blank.
Only 4 exceptions occur reports with reqsemfunc=r with mixed empty and nonempty occurrences of semfunc. For the reasons for these four, see colnam.comment under colnam.colnam=REQSEMFUNC. The semfunc system is now finally considered "finished" and "under control".






', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (31, N'programmatic derivation of reports from determinants (repderiv.prg)             ', N'2012-01-01', N'*Dec18 I started the rrepder modular system of report derivation. As of Sep19 it is 2/3 done.
*17Jun17 I started report decision tree (rtree, and organiz and term and codpol and the hit-miss syntxsql) to bring report derivation up from the programmatic basement up into the light of policy and user (and my) awareness and comprehensibility.

*2015 I started a report derivation preplacement system repderiv based on dfunc/hlemrepsem/lemrepsem/repsemfunc.
It is massive and only completed for one acfpair.

see repderiv.prg/repderiv2.prg
*8 major programmatic inputs: (triggers, determinants, coded column attribute signals)
*gnt.dfunc,class,gntnum2(order),hdptr,art,artp,octhanptr
*lexeme.predpos
*3 minor inputs: (triggers, determinants, signals)
*gnt.lemma-lexart
*report.relintim, (report=AQ)
*many lexical determinants from lexeme/lexemev/lxrepdtrm
*programmaticly autogenerated/determined output: reporta,(aphmtypposa)

*by 22Jan2012 101 of the 412 reports completed. Slow but very useful.

(interlude Feb12 while the supporting hfuncderiv.dbf subsystem was being developed to regularize and constrain the assignment of hfunc)
subproject completed 1Mar12. hfuncderiv.prg was parallel. both replaced by hfuncderiv2.dbf with different set of determinants
8Aug12 the entire hfuncderiv1/2 systems were removed and replaced with the nondefault function policy with the 3 exceptions of sqlnum=1243-1246
16Aug12 a parallel system of hfuncderiv3.dbf was developed, better than the previous ones.
Both repderiv and hfuncderiv are imperfect/incomplete requiring circular gnt.represol2 and gnt.hfuncresol to complete them. Their main purpose is standardization by policy, not total programmatic derivation as Cascadia claims, even though Leedy is much better than Cascadia)

create lxrepdtrm.dbf/lxdtrmtyp.dbf
*by 24Mar2012 267 of the 438 reports are completed
23May12 all reports completed for the first time.
NECBV was simplified, which will cause havoc among the constructions,
	which, unfortunately, started in the middle and were built on a sandy foundation of arbitrary reports, not programmically validated objective reports.
', N'Programmatically autogenerate report and aphmtyppos (as a backup confirmation, not in everse.prg)
from syntactical triggers/determinants
Verify that each report has a unique set of determinants and is not redundant or overlapping.
Provide the decision tree for selecting the report during the coding step.
Provide the makings for actual programmatic autogeneration in everse.prg and particularly in reportmenu.prg.
Provide a solid organizational basis for TOC outline and the ebook sections.

The reporttree.prg is the proof that the intuitive concept stage has matured into the objective tested stage of syntax.


');

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (32, N'discourse                                                                       ', N'2012-04-14', N'Apr17 Apparently around Apr15 I revamped the whole discource system with disc.prg and disc.dbf and discstruhd.dbf and disctyp2.dbf and simplified the output (from disc.prg)

In August 12 I finally made the painful decision to ax the whole discourse control verbs as determinants of the DD/ID difference and establish lxdtrmtyp=21 as a mere undifferentiated set of discourse control verbs (at least undifferentiated in terms of DD/ID). (for justification see files.comment under filnam=RDISCOURS)


I tidied up the discourse system somewhat after learning more about it from repderiv.prg 13Apr12.
gnt.discours is now a comprehensive discourse identifier for discourse expression heads (not discourse control words, the second superior)

persalt->ipersalt, perschng->ipers
done: I provided persalt-perschng for every report=DD with claustyp=SCLAU (27 of them). I added rdiscours to report.dbf. I one-time populated gnt.discours for all discourse heads. It is now a simple discourse attribute. I added some discourese sqlnum. I updated the syntxovervw.dbf (but am not finished). I changed about 10 reports from DD to ID. I removed the represol2=61 from these.
*not done: I still need to clear out the persalt-perschng where the report<>DD or claustyp<>SCLAU, or find out if they have a valid reason for existing.
I am running everse, then I will run repderiv. Then I will update repderiv.prg so that 61 is not needed and remove it from the system, using the perschng switch instead. Consider removing perschng because perschng=I might be redundant. discours might also be somewhat redundant with qdi1/2/3
I need to explore the discourstrack.dbf thoroughly. What are all those codes, and what is the use of it really?

', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (33, N'accent                                                                          ', N'2013-04-01', N'Each occurrence in the NT receives gnt.accrul and gnt.accrul2, with master lookup table accrul.dbf and codes.code for colnam=''ACCRUL2''', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (34, N'valid values                                                                    ', N'2013-05-01', N'9Jun20
I have started a new project fcolnam.emptyname for the label of each of the empty rows in gnt for fcolnam.emptyval=E for filnam=GNTNUM.
Since is will make all the empty columns in gnt have a valid value, it will offload some of the pressure to supply the valid values for all of the columns.
By including blanks as valid values in all of these columns of GNT, splits the valid value validation into 2 areas
	1. the valid values of the nonblank values against vvsourcfil/codes/logical or vvtype=N for nonreusable.
	2. which rows may/must have blanks (scope)
It gets rid of the confusion over whether the blanks are valid values.
see colnam.gntscope and temp240.prg

Probably it should be extended to all blanks, but there are a thousand more of them now unlabeled, about a third.

1Jul15 I did a major reorganization of the types for valid val (vvtype,coltyp2,acoltype) primarily in colnam and fcolnam.

12Dec13 I totally rewrote the Gramcord interface, including gramcord_change and got rid of a bunch of bad and redundant gnt columns that had been lurking in there causing confusion since 2007.


This valid values project is a continuation of RDB (uk.prg, fkey.prg) with validval.prg, started fall 12, and continuing with more automation May 13. May 13 it is in a state of disruption. Much of fkey.dbf is disrupted (all of the codes rows are irrelevent). validval2.prg has been started with more automation. More structure was added to the validval system with coltyp2.dbf and its properties and syntxsql (1261-1273, 1357,58,79,82,83,88,91,92,93,1449,1452)

Jun13: A huge new subproject of valid values is scope (scope.prg) using vvempty.dbf to define the conditions under which columns may be empty. It has a long way to go and is already flushing out many hidden errors lurking in the system.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (35, N'gramtag                                                                         ', N'2014-03-17', N'Gramtag (grammatical tags) is a generalization for syntactical constructions (syntactical tags) and morphological tags. Morphological tags and some constructions are based on attribute-values of values in codes or the master files with single column prime key (coltyp2=VL/prime key) that are less than 6 bytes and ancestors of GNT. Other constructions are more complex and not defined by a single attribute (colnam).
The GCUI idea is that the user can select a sentence, structure or word and see all the gramtags and then access all the other instances of that gramtag, or he can start with the gramtags in their TOC outline and sequence through the instances.
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (36, N'normalization of gnt.dbf rows and columns                                       ', N'2015-03-09', N'The RDB project was started in 2009 and continues. It focuses on constraints to enforce UKs, FKs and valid values. It is quite nonnormalized due to efficiency of the constraints.
The Normalization project was started in 2014 and abandoned in 2016 as half-done and impossible to complete due to efficiencies. GNT1 is not even in the halfin system. In March 2018 it was even identified that it is virtually impossible to even supply a clear identification of redundancy, the heart of normalization.


*normalized gnt was virtually abandoned by 2016 due to excessive complexity and time chewed up in constant adjustment.
It is more efficient to backcreate the normalized gnt when needed for delivery to other potential reviewers
	than to bog the development down with it.

started Jan 14, resumed 3Sep15.
see gnt1/gntnum3/gntrowsource RDB     in syntxovervw.dbf
Motivation for the gnt.dbf RDB project.
Gnt.dbf is nonnormalized, having word rows and punctuation rows, and many inherited columns. Since it is the very center of GNTGC, it complicates RDB, and would not be appreciated by others as a distribution system.


Goals of the gnt.dbf RDB project
1 convertability from the nonnormalized dbf to two normalized systems for delivery outside GNTGC. 
2. convertability from the normalized into the nonnormalized, so that gnt.dbf is reduced to the status of a temporary table.
3. maintenance programming for the nonnormalized gnt.dbf via syntxsql1/2.prg, and maintenance of the synchronized gnt1/gntnum3 equivalents.

Defects of the current development in syntxsql1.dbf
1 it is complex and undocumented and seemingly circular and has no operational instructions for when errors are detected.
2. it seems confused, seemingly starting from gnt1
3. the derivation process was very aggressive and included columns that are derived programmatically, not inherited. 
	rowsourc=D confuses inheritance and inherit
4. there seems to be some unexpressed pretending going on in the order of derivation, 
	as if the inputs to the syntxsql1 derivation could be converted from the current gnt input to gnt1/gntnum3 input.
	I don''t see why such alternative input should not be possible, but it is now murky and should be clarified.


Tentative proposal for correction
The first point to establish is the column contents of the proposed gnt1.dbf. Maybe the derivation differences between calculation and inheritence are unclear, but the normalization differences are simple. If the column is already in the system under a parent name, it is inherited. If it is not otherwise inherited, it is calculated, even if the programming is simple, and needs to be retained in gnt1. So start by restoring a bunch of columns to gnt1.
The second point is to establish reliable bidirectional conversion routines. Then gnt can be both the development system and the actual internal normalization system, as always, and conceptually the temporary and derived system, while gnt1/gntnum3 can be the conceptual normalization system and the conceptual distribution system (or at least one of them).
Third, get rid of the miserable dual input maintenance system where columns are missing or mismatched between gnt and gnt1, or rows are mismatched between gnt and gntnum3. Get rid of gnt1 as the non-derived column definer. Get rid of the parallel validations and error routines. Actually I do not mind parallel maintenance of gntrowsource.dbf. It is good documentation. But most of gnt1/gntnum3 programming should just be eradicated and conceptual gnt1/gntnum3 should be reverted to very simple automatic extractions from gnt, which is still the working and development gnt for GNTGC. In other words, basically there is no third step except eradication of the current gnt1/gntnum3 circular programming and consistency validation with gnt. Look at it this way. If we wanted to switch over to a more normalized system, we could start with gnt1/gntnum3 and feed them into the conversion to then process development changes in the old format in syntxsql1/2 and then reconvert them. Remember, the main syntxsql.dbf is operational and only operates on gnt, not gnt1/gntnum3.
Change the name of gntnum3
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (37, N'hit-miss syntxsql validation, flexible outlines and the user interface          ', N'2017-06-27', N'17Jun17
I have started a total revision of the fundamental syntxsql.dbf. The output of syntxsql1/2.prg using syntxsql.dbf will include the addresses of both all the hits and all the misses in a logical field sqlerr=T/F. It will do away with the old exapproved system of burried exceptions. The key idea is that all the approved exceptions must be systematically coded so that a simple interface can be built with F-keys to see all the coded hits (coding policy or syntax examples) or all the exceptions to the general rule by type. The goal is to bring all the coding policies and syntax rules embodied in syntxsql.dbf up to the light of organized day for students to learn and access.

I have introduced four new flexible outline using a new flexible outline technicque called hier: organiz, term, rtree, codpol.

The first one, organiz, has the ambitious goal of organizing all files, columns, views, syntxsql, coding policies, terms, documentation and resources into an organizational outline. It is far from finished but substantially under way. When more advanced, it will be followed up with a drill-down capability that allows the indexes, policies etc to be displayed and then provides a transition to study the sentences and structures that illustrate the general info.

The second one, term, completely rearanged my definitions. It is also a work in progress but substantially under way.
The third one is report decision tree (rtree). This is a flexible otline of all reports and provides a framework to hang the distinctions on. All the reports are in and organized but the tree distinctions are barely begun.

The fourth one is coding policy (codpol) interfaced with syntxsql. This is a complete remake of the codpoloutline that I had before. Which was a complete remake of a previous rule interface I origninally had between syntxsql and rules, which was abandoned due to overcomplexity long ago.

The commonality of these four outlinins is the purpose and the technique, called hier. The outline entries are numbered with a key in the main table. The hier table has three elements: 1.) head key,  2.) dependent key, 3.) one-letter order code. These are very flexible and rearrangable and reorderable and insertable and can be broken down with additional group headers and can be duplicated in more than one place under different headers (semi-hierarchical, not strictly hierarchical).

', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (38, N'modular report derivation                                                       ', N'2018-12-06', N'modular report derivation system
(see projnum=31 for the previous now abandoned report derivation system.

1. PAST HISTORY
This is a vaste job, one that I have spent years on at least twice before and abandoned.
I actually completed it twice (repderiv.prg and repderiv.dbf) and finally abandoned both efforts because the attributes were not grammatical tags of GNT (not inheritible by ancestry).
Then I started the project again with repderiv3.prg two years ago but found it hard and let it trail off.
There are also numerous report decision tree parts of it in report_decision_tree, codpol, syntxsql, various comments for grel, report, acfpair.
This is the beginning of the new, modularized repderiv system, that has so many massive but now junked predesessors.
A difference between this system and the previous ones, besides the modularity located at the report level, 
	is the flexibility of assumptions (given input for the derivation).
Like past repderiv3, the licencing relies on hlemrepsem.

2. COLUMNs and PRGs of the modular report derivation system
The modular report derivation system (rrepder) consists of rrepder.prg, report.rrepder, report.rrepdersem=T/F, report.rrepdersql and lexemev.disclem=T/F

3. The main givens/assumptions/inputs/determinants are lexico-syntactical and licensing
	a. class, lxcat, dfunc, lemma, (lexeme, lexemev and their attributes like verbtype, etc) and morphological attributes like parsing, case, truepass
	b. hdptr, hclass, hlxcat (which together with dfunc largely determines fpair, which helps determine acfpair),h.dfunc h.lemma, and morphological attributes like parsing, truepass
	c hlemrepsem where the head lexically licenses the report.

The rrepdersql are divided into those that are lexico-syntactically derived (report.rrepdersem=.F.) and those that need semantic help (report.rrepdersem=.T.).
This more flexible system (which aims at reducing the of semantic derivations and the extent of the semantic inputs)
	differs from the previous systems based on a list of coder-determined decisions/interventions (i.e.semantic) exceptions 
	which I strove to minimize.

5Nov19 The majority of the rrepder project is completed. All the report.rrepdersql for all grel except B and part of BSUBS. 32 of the 58 grel.grelsql.', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (39, N'relative intimacy                                                               ', N'2019-10-09', N'10Sep19
Relative intimacy (repsemfunc.relintim) was a breakdown of intimacy level (intimlev), which is an ordering of repsemfunc.report-semfunc by intimacy along the lines of subject-predicate, complement-adjunct with complementary adjunct between, restrictive-nonrestrictive.
It was developed years ago in GNT and had an elaborate system of overrides which became hopelessly confused so that it was removed from gnt to report then to repsemfunc, losing the override. Now relintim is removed from there too.
see also syntprojloglab and syntxsqlobs.dbf

*****doc copied from syntxovervw
Relintim is a breakdown of intimlev in complementary adjunct and restrictive adjunct (intimlev=A-R).
Otherwise, each intimlev has one intimlev.
Intim is a breakdown of ac modifier. (intimlev=ARNWPB for ac=M)
Otherwise each intimlev has one ac.

ac	intimlev	relintim
i	H			11
S	S			10
V	V			9
L	L			8
M	A			7
M	A			6
M	R			5 close restricted
M	R			4
M	N			3
M	W			2
M	P			2
M	B			2
C	C			1

Originally the gnt.relintim had a default (per repsemfunc?)
but could be moderately overridden by the coder.
Problems;
1. gnt.relintim attribute is gone/lost, both content and attribute container.
This is an incomprehensible decision. Just dumb.
If the lower level is not preserved, why have it at all?
Either it needs to be restored or relintim should be dropped.
(Suggestion 1&2: dump relintim and dump the discressionary manual override and develop a separate ovrride attribute if it becomes necessary)
2. The relintim.dbf table is gone, giving the intimlev parent relation.
This is so dumb. The relation is supposedly buried in repsemfunc,
	but is all messed up. It needs the relintim.dbf constraint  if it is to be used.
3. The manual overrides are completely lost and irrecoverable
	and were probably of little value in the first place. The lack of manual override separate reserve was so dumb.
	There was never a preserve attributes for the override to keep up with changes in the intimlev system.
	I spent weeks trying to preserve the alleged precious manual interventions to intimlev/relintim, in vain.
	High level clarity could have saved a lot of low lever waste.
Suggestion 3: If the two recommendations are adopted, we can normalize intimlev off from gnt onto repsemfunc alone as an inherited attribute.
SELECT a.intimlev,i.descr,a.relintim,COUNT(*),i.roword FROM repsemfunc a,intimlev i WHERE a.intimlev=i.intimlev GROUP BY i.roword,a.intimlev,a.relintim,i.descr INTO CURSOR relintim_within_intimlev.

SELECT i.ac,d.ac,r.acfpair,rr.* FROM report r,acfpair a,acdfunc d,repsemfunc rr,intimlev i WHERE rr.intimlev=i.intimlev AND r.report=rr.report AND a.acfpair=r.acfpair AND a.acdfunc=d.acdfunc 
BROWSE LAST FOR ac_a<>ac_b

Suggestion 4: sync the modifier variants (intimlev=A/R/N) with the new complementary adjunct system.
I see that considerable good work is already done in this area and that complementary adjuncts are definied by repsemfunc.intemlev=A, and that they are approximately subtyped by prepositional (mediated) or immediate by repsemfunc.ca=M/C for intimlev=A.
SELECT b.ca,a.class,COUNT(*),MIN(a.report),MIN(a.gntnum) FROM gnt a,repsemfunc b WHERE a.report=b.report AND a.semfunc=b.semfunc GROUP BY b.ca,a.class
', NULL);

INSERT INTO [projects] ([PROJNUM], [PROJECT], [ENTRYDATE], [COMMENT], [PROJGOALS]) VALUES (40, N'definitions in term.dbf                                                         ', N'2019-05-11', N'definitions in term.dbf
5Nov19

1. term.dbf
SELECT * FROM term
*there are 393 terms
SELECT * FROM term WHERE EMPTY(comment)
*66 of these terms still lack definitions (incomplete)
In order to understand many definitions they must be put in their setting (outline) and so some "definitions" become explanatory articles.


2. dterm.dbf eliminated. rows moved to term or articles moved to syntxarticles.dbf
An older system (dterm.dbf UK=dtid) are even more articlelike definitions.
Some of these dterm articles are parent to terms (foreign key dtid), about 19,
	but others are free floating without specific ties to term.dbf.
I think the idea is to get rid of dterm (incomplete).

3. termoutlin.dbf
The terms are set in an outline setting (a kind of thesaurus organization) by prg=term.prg
	which produces termoutlin from term.dbf, dterm.dbf and tidhier.dbf
SELECT * FROM term WHERE tid in (SELECT tid2 FROM tidhier)
About half of the terms (definitions) have been set in the term outline (incomplete).

4. Many terms are well defined in GC but have not been entered in term.dbf and need to be added (incomplete)
', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CLASS               ', N'ROWORD    ', N'SELECT a.* from class a,lxclass b WHERE a.lxclass=b.lxclass ORDER BY b.roword,a.class INTO dbf tempdbf1', N'Surprisingly, the class.roword is very important to me.

Inflected
	Standard
		Substantival (declensional)
			N
			O
		Adjectival (generic pronomina generic nomina, declensional)
			o
			A
			J
	Organizer
		Verb (conjugational)
			p	(verbal adjective still declensional)
			n	(verbal noun
			f	(personal verb)
Uninflected
	Organizer
		Preposition
			P
			M
	Standard
		Adverbial
			B
			I
			T
	Conjugational
			C
			
	********************
	Ideal Criteria for order:

1. *Put all inflected together and all uninflected together, 3-3  SJV-PBC
2. *Put the declensional together and the conjugational together, then the both and the neither, 2-4 SJ
3. *Put the conjunctive web separate from the standard web, 1-5 SJVPB-C
4. *Put the organizers together, 2-4; put the standard together, 3-2-1 VP
5. *Put P and B together to accommodate the flexible class=M, 2-4 PB
6. *Put V and J together since participles are the swing class between declension and conjugation
	and participles are adjectival, 2-4 JV

The only order that matches these criteria is SJVPBC or CBPVJS, the latter being conspicuously inferior from a priority perspective.
', 0, 2, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXCLASS             ', N'ROWORD    ', NULL, N'Surprisingly, the lxclass.roword is very important to me.

Inflected
	Standard
		Substantival (declensional)
			N
			O
		Adjectival (generic pronomina generic nomina, declensional)
			o
			A
			J
	Organizer
		Verb (conjugational)
			V (class=p, verbal adjective still declensional)
			V (class=n, verbal noun
			V (class=f, personal verb)
Uninflected
	Organizer
		Preposition
			P
			M
	Standard
		Adverbial
			B
			I
			T
	Conjugational
			C


************
Ideal Criteria for order:

1. *Put all inflected together and all uninflected together, 3-3  SJV-PBC
2. *Put the declensional together and the conjugational together, then the both and the neither, 2-4 SJ
3. *Put the conjunctive web separate from the standard web, 1-5 SJVPB-C
4. *Put the organizers together, 2-4; put the standard together, 3-2-1 VP
5. *Put P and B together to accommodate the flexible class=M, 2-4 PB
6. *Put V and J together since participles are the swing class between declension and conjugation
	and participles are adjectival, 2-4 JV

The only order that matches these criteria is SJVPBC or CBPVJS, the latter being conspicuously inferior from a priority perspective.
', 0, 2, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMCLAS            ', N'ROWORD    ', N'SELECT a.* FROM gramclas a,lxclass  b WHERE a.gramclas=b.lxclass ORDER BY b.roword into dbf tempdbf1', N'see lxclass', 0, 2, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NOMCLASS            ', N'ROWORD    ', N'SELECT a.* from nomclass a,lxclass b WHERE a.nomclass=b.lxclass ORDER BY b.roword into dbf tempdbf1', N'see lxclass', 0, 2, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'THRAXCLASS          ', N'ROWORD    ', N'SELECT a.* from thraxclass a LEFT OUTER JOIN class b ON a.thraxclass=b.class ORDER BY b.roword INTO dbf tempdbf1', N'see lxclass', 0, 2, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXCAT               ', N'ROWORD    ', N'SELECT a.* from lxcat a,rephfunc b WHERE a.lxcat=UPPER(b.rephfunc) ORDER BY b.roword INTO dbf tempdbf1', NULL, 0, 1, 4, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'INTIMLEV            ', N'ROWORD    ', NULL, N'intimlev gives the relative intimacy ratings between the head component and the dependent components of the syntagma.
The first row is the head itself
Next come the subject, complements, restrictive adjuncts and non-restrictive adjuncts in the structure core in increating relintim order.
Last come the shell components (supplement, wholestrucutre, coordinating adverb) and conjunctions, all rated above 70.
Unlike the core components, the shell components are mixed in their relative intimacy and so the roword is arbitrary.
', 0, 20, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPHFUNC            ', N'ROWORD    ', N'SELECT b.* from rephfunc b,osc a WHERE a.osc=b.osc ORDER BY a.roword,b.cnt DESC INTO dbf tempdbf1', N'The order for (head or dependent) function is the same as the order for lexical category
	because FG syntax is founded on the comparison of the invariant lexical category of the lexeme
	with the variable function of the occurrence.
	
Ideal Criteria for order:

1. *Put all inflected together and all uninflected together, 3-3  SJV-PBC
2. *Put the declensional together and the conjugational together, then the both and the neither, 2-4 SJ
3. *Put the conjunctive web separate from the standard web, 1-5 SJVPB-C
4. *Put the organizers together, 2-4; put the standard together, 3-2-1 VP
5. *Put P and B together to accommodate the flexible class=M, 2-4 PB
6. *Put V and J together since participles are the swing class between declension and conjugation
	and participles are adjectival, 2-4 JV

The only order that matches these criteria is SJVPBC or CBPVJS, the latter being conspicuously inferior from a priority perspective.
', 0, 1, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DFUNC               ', N'ROWORD    ', N'SELECT a.* from dfunc a,rephfunc b WHERE UPPER(a.dfunc)=UPPER(b.rephfunc) ORDER BY b.roword INTO dbf tempdbf1
', N'see cat
', 0, 1, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'HCUSC               ', N'ROWORD    ', N'SELECT a.* FROM hcusc a,lxcat l,hcfuncset h,usctyp u WHERE a.usctyp=u.usctyp AND a.lxcat=l.lxcat AND a.hcfuncset=h.hcfuncset ORDER BY u.roword,l.roword,h.roword INTO dbf tempdbf1', NULL, 0, 10, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DUSC                ', N'ROWORD    ', N'SELECT a.* FROM dusc a,usctyp b,lxcat c,dfunc d WHERE a.usctyp=b.usctyp AND a.lxcat=c.lxcat AND a.dfunc=d.dfunc ORDER BY b.roword,c.roword,d.roword INTO dbf tempdbf1', N'see cat', 0, 10, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GEND                ', N'ROWORD    ', NULL, N'see lxclass', 0, 8, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LATCLASS            ', N'ROWORD    ', N'SELECT a.* from latclass a LEFT OUTER JOIN class b ON a.latclass=b.class ORDER BY b.roword INTO dbf tempdbf1', N'see lxclass', 0, 2, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TCLASS              ', N'ROWORD    ', N'SELECT a.* from tclass a,lxclass b WHERE a.tclass=b.lxclass ORDER BY b.roword into dbf tempdbf1', N'The standard DR order for functional or lexical categories is SJVPBC.
The goal of the order is to keep like categories in contiguous blocks.

There are 4 important partitions of lexical categories/functions, containing 8 group/blocks of like categories.

3 INFLECTIONAL groups (morphological)
1a SJV=inflected
1a1	SJ=declined
1a2	V=conjugated
1b PBC=uninflected

2 HYPOTACTIC-PARATACTIC divides
2a SJVPB=standard hierarchy (hypotactic) (standard dependent function, not head function)
2b C=conjunctive web (hypotactic and paratactic)

3 MAJOR SYNTAGMAS
3a	S-head	(with SJ modifiers)			SJ
3b	V-head		(with SJB dependents)		VSJB
3c	P-head	(with S objects)				PS
(although SbstP is more common than VP, verbal syntagmas are more common than substantival syntagmas)

3 FUNCTIONAL groups
4a VP=organizer functions (head only)
4b SJB=standard functions (dependent and head)
4c conjunctive (dependent only)

It is impossible to order the categories so that standard functions and organizer functions, groups 4a and 4b, are both contiguous if groups 1 and 2 are preserved intact (uninterrupted).

There are only two orders (and their inverses) that keep partitions 1 and 2 
1 SJVPBC preserves 4a but not 4b (also JSVPBC)	keeps organizers together, but not standard categories
2 VSJBPC preserves 4b but not 4a					keeps standard categories together, but not organizers

3 BSJVPC 												keeps standard and organizer categories together but not uninflected
4 PVSJBC
5 VPSJBC												keeps standard and organizer categories together but not uninflected or infl
6 SJBVPC												keeps standard and organizer categories together but not uninflected or infl

(later: I settle on order 5: VPSJBC)
I have always used order 1, but order 2 is just as good. Even though order 3 and 4 preserve more groups, I do not favor putting the minor categories before the major ones. No one starts the lists with anything but S/V.  Still, after reviewing them side by side, at this moment I favor order 5 over the order I have always used, because I love the three main syntagmas and have a strong preference for putting V first. I am torn because I want to emphasize that lexical category in Greek is morphological, not merely functional, in order to correct the main error imposed by English grammarians on Greek. I just cannot do both. Partition 1 takes precedence. Therefore I reject 3-6 absolutely. But order 2 is very tempting with V first. In favor of the established DR order 1, putting PB on the verb side is more natural than splitting them.




Original Thrax order NVOPBCpA
http://www1.cs.columbia.edu/~julia/jmchapters/ch5.pdf
eight parts-of-speech: noun, verb, pronoun, preposition, adverb, conjunction, participle, and participle, article.
The original Thrax order does not group like categories in any real way at all, and I have never used it.
It does not even associate the most basic morphological inflected/unflected divide.

There is no convential order to the traditional 8 parts of speach (and their six categories)
(three different sites, three different orders)

http://www.englishclub.com/grammar/parts-of-speech_1.htm
http://www.writingcentre.uottawa.ca/hypergrammar/partsp.html
Traditional grammar classifies words based on eight parts of speech: the verb, the noun, the pronoun, the adjective, the adverb, the preposition, the conjunction, and the interjection.
VSJBPC

http://grammar.ccc.commnet.edu/grammar/definitions.htm
The eight parts of speech � verbs, nouns, pronouns, adverbs, adjectives, prepositions, conjunctions, and interjections
VSBJPC

http://languagearts.pppst.com/partsofspeech.html
http://eslus.com/LESSONS/GRAMMAR/POS/pos.htm
http://www.gamequarium.com/partsofspeech.html
http://www.enchantedlearning.com/grammar/partsofspeech/
SVJBPC

http://owl.english.purdue.edu/owl/resource/730/1/
SJVBCP

http://web2.uvcs.uvic.ca/elc/studyzone/330/grammar/parts.htm
SVJBCP

Many sites leave some off, like conjunctions or prepositions
some are alphabetical.
The only consistent part is that they usually start with nouns or verbs.

Most sites make the false categorical claim that prts of speach are about how the word is used. This is not true. Sloppy modern thinkers think that something is true if it is often true but not always. A pronoun is a pronoun regardless of whether it is substantival or attributive.

', 0, 2, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSVSTEMIW           ', N'ROWORD    ', NULL, NULL, 0, 10, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FPAIR               ', N'ROWORD    ', N'SELECT a.* from fpair a,dfunc d,rephfunc h WHERE a.dfunc=d.dfunc AND a.rephfunc=h.rephfunc ORDER BY d.roword,h.roword INTO dbf tempdbf1', NULL, 0, 1, 4, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPORT              ', N'ROWORD3   ', N'SELECT a.* from report a,rtreeoutlin b WHERE a.report=b.report ORDER BY b.rord INTO dbf tempdbf1', N'Family/ancestral line: rtreeoutlin/report, hgrel, grel, grel1, acdfunc-xhfunc
Unfortunately the order of rtreeoutlin and hence report is complex.
report,grel,grel1 order derive  from rtreeoutlin, but hgrel is in grel-acfpair order, as are rtreeoutlin and report.
The order of rtreeoutlin is technically determined  by RTREENUM, but generally controled by ACPAIR.

GREL-GREL1 are ordered by the order of ACDFUNC-XHFUNC rather than by ACFPAIR since 7 of the 36 grel1 are  head-unspecified.
Head-unspecified means multi-rephfunc, i.e. that the grel has more than one acfpair/rephfunc.
They do not inherit acfpair, and it is impossible to so order them.
GREL1 is broken into 9 ACDFUNC, and the first 7 are in  ACFPAIR (REPHFUNC within ACDFUNC) order, (i.e. head specified) 
	but the last two (adverbial/cunjunctive) are mixed betweeen some head-specified and some head-unspecified,
	and thus are not all in acfpair order.
(acdfunc  is  in dfunc  order and all members of this family, fpair,acfpair,grel1,grel,hgrel,report,rtreeoutlin, are in acdfunc order.)
Even though the sequence RTREEOUTLIN-REPORT-HGREL is head specified  and thus could be ordered by  ACFPAIR,FPAIR, 
	and originally report-hgrel were so ordered,
	these files also are ordered instead by ACDFUNC-XHFUNC so  that  they will be in the user-friendly GREL-GREL1 order instead.
If they were ordered by the intuitive (and possible) acfpair-grel order, they would not be in grel order.
However, more specifically, RTREEOUTLIN-REPORT-HGREL are ordered by GREL-ACFPAIR
	and in fact GREL-ACFPAIR is the UK of HGREL.
This order GREL-ACFPAIR is not imposed on  them (HGREL) automatically by their original ACDFUNC-XHFUNC order 
	but deliberately by RTREEHIER, the  primary original orderer, after ACDFUNC-XHFUNC, of the whole family.
However, it should be noted that even though the order of REPORT-HGREL is GREL-ACFPAIR, the first  50 (of 90) HGREL (i.e. 86%) are in ACFPAIR order anyway.
Likewise the first 50 GREL out of 61 are in ACFPAIR order since ACFPAIR is intrinsically their parent  even though it is not technically so marked since acfpair is  not a parent of the other 11  grel.
The conclusion is that ACFPAIR dominates GREL and the entire family even though technically GREL orders the family first. ACFPAIR orders 86% of GREL/GREL1 where acfair does not exist, but takes second place to GREL in the other 14% of REPORT-HGREL to represent the 11 head-unspecified GREL grouped together.
SELECT r.acfpair,r.grel,MIN(g.roword) as  roword FROM report r,acfpair a,grel g WHERE r.acfpair=a.acfpair AND r.grel=g.grel GROUP BY a.roword,g.roword,r.acfpair,r.grel INTO CURSOR temp21
BROWSE LAST FOR roword<>RECNO()

	





Report is head-function specified and its order (roword) could be derived from acfpair order (based on acdfunc and rephfunc orders) but is not.
It does keep all reports within grel together.
It is in rtreeoutlin order, which is nearly in acfpair order up through subject, vocative, complement and much of modifiers except  the adverbs and conjunctions,
	which have multiple acfpair per grel for 8 grel.




new report.roword3 autopopulate routine using rtreeoutlin.dbf (17Jul17)
SELECT report FROM rtreeoutlin WHERE NOT EMPTY(report) INTO CURSOR temp1
SELECT report,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON report TAG id
SELECT report
SET RELATION TO report INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
dfunc=ii,S,J in acfpair order (since grel=acfpair)
dfunc=B,C grouped by GREL ignoring/mixing rephfunc (the second component of acfpair)


*old program
SELECT r.* from report r,hgrel h WHERE h.hgrel=r.hgrel ORDER BY h.roword3,r.cnt DESC INTO dbf tempdbf1
REPLACE ALL roword3 WITH RECNO()
INDEX ON report TAG report
SELECT report
SET RELATION TO report INTO tempdbf1
REPLACE ALL roword3 WITH tempdbf1.roword3
', 0, 7, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CASEXCEP            ', N'ROWORD    ', N'SELECT * FROM casexcep ORDER BY casexctyp,casexcep INTO dbf tempdbf1', NULL, 0, 8, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ACDFUNC             ', N'ROWORD    ', N'SELECT a.* from acdfunc a,dfunc b,codes c WHERE a.dfunc=b.dfunc AND a.ac=c.code AND c.colnam=''AC '' ORDER BY c.valord,b.roword,a.acdfunc INTO dbf tempdbf1', N'he order is first in adjunct-complement order (as given in codes.colnam=AC):
	i-S-V-L-M-C.
This order is logical since independent always comes first (most dominant) and conjunctive last.
Inbetween the complements are more important than adjuncts.
And subject and vocative are (like complements) substantival satellites of the verb and go with it.

Then the three complements (O-L-R) and the three modifiers (Z-J-B) are ordered by importance in the standard order.
********************************************************Ordering policy for grel.dbf
grel.roword is ordered first in grel1 order and second in decreasing frequency.
grel1 is ordered first in acdfunc and second in hfunc generally, but is complex because some hfunc are unspecified and two acdfunc are exceptional.

The ordering policy for the grammatical relation is very important because it determines the TOC (table of content) order by which they are accessed by the reader. The overview is critical. Their order needs to be predictable, orderly and principled.  Although functional grammar is natural grammar, modern minimalist grammarians are hostile to it generally. For this reason, it is most probable that current readers have never before seen a complete, detailed, ordered TOC of grammatical relations. While many of the details will be immediately intuitive to them, some will be completely new and possibly outlandish. And the organization as a whole will be unfamiliar because modern/postmodern (20th century) thought confuses volume of detail for thoroughness and generally prefers breezy intuition over rigorous exhaustive systematic classification of the whole. In contrast, my method is the one that generally characterized earlier objective science. Every observed phenomenon in the topic needs to fit somewhere in an orderly classification of the whole based on an orderly familiarity of degrees of similarity and difference. We vigorously champeon well-supported positions against half-baked ones, but we refuse to champion positions beyond the extent that the observations will bear. We are quite capable of switching if shown better evidence.

Note that grel1 is not programmatically ordered.


SELECT a.* from grel a,grel1 b WHERE a.grel1=b.grel1 ORDER BY b.roword,a.cnt DESC INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON grel TAG grel
SELECT grel
SET RELATION TO grel INTO tempdbf1
REPLACE ALL roword WITH tempdbf1.roword

********************************************************Ordering policy for GREL1

GREL1 is first ordered by acdfunc.
Viewers might at first object to putting adjectival complement grel1=RV before substantival modifier Zs because it violates the functional (pair) order where all substantivals precede all adjectivals. However, in the adjunct-complement functional system, all complements precede all adjuncts, so the adjectival complement precedes the substantival modifier (adjunct).

GREL1 is second generally ordered by xhfunc for substantival (except that exceptional LP is put last in the substantival complements and exceptional Os is put last among the objects) and adjectival.
All 17 of these have specified head functions (xhfunc=hfunc).

GREL1 is second ordered by descending frequency for the 16 adverbial and conjunctive relations.
8 adverbial and one conjunctive grel1 have unspecified head function.

GREL1 cannot be ordered programmatically because it is ordered by not-coded grouping.
For example DO is the first objects, then discourse and finite substantival complements, because they are like DO.
Then IOGO is the last object of a verb because it is not accusative, conceptually.
*********************************************************program to regenerate hgrel.roword once acfpair.roword and report.roword3 are set.
SELECT a.roword,b.hgrel,MIN(roword3) as ro1,MAX(roword3) as ro2 FROM acfpair a,report b WHERE a.acfpair=b.acfpair GROUP BY a.roword,b.hgrel INTO CURSOR temp1
SELECT * from temp1 INTO CURSOR temp2 ORDER by roword,ro1
SELECT *,RECNO() as roword2 FROM temp2 INTO CURSOR temp3
index on hgrel tag hgrel
SELECT a.* from temp3 a,temp3 b WHERE a.roword2+1=b.roword2 AND a.ro2+1<>b.ro1 INTO CURSOR error1
sele hgrel
SET RELATION TO hgrel INTO temp3
REPLACE ALL roword3 WITH temp3.roword2

1. acfpair.roword
2. report.roword3 (based on grel.ord)********J13Nov2011 the report.acdfunc column was formerly report.acdfunc

The structure parts are arranged to group structure parts logically.

Structure part type										Headword of the structure part
Independent main finite verb (I)			verb	preposition	substantive	adverb		adjective
	subject								(S)
	vocative								(V)
	predicate (if head is a verb)
		complement
			object							(O)		(O)
			pred complement of link verb	(R)
		modifier
			adverbial (adjunct)			(B)										(B)			(B)
			modifier of a substantive								(M)
conjunction								(C)		(C)				(C)				(C)			(C)

The structure part (or sentence part) system of role classification is a compatible alternative to the functional relation system of role classification. Traditionally in grammar it is called the (subject)-complement-adjunct system, focused on the parts of the sentence associated with the verb. The finite verb takes a subject (vocative is an occasional specialized second person address form of the noun) and a predicate. The predicate is divided into complement (essential) and adjunct (less essential).Reportcc.cnt departs from the usual distribution policy of only counting entities in completed sentences (in order to preserve the natural proportions of distributions and not skew the distribution with programmatly completed individual coding in uncompleted sentences). Instead reportcc.cnt reflects all coding in gnt, in completed and uncompleted sentences, because such a large number of reportcc rows do not occur in any completed sentence. This has the advantage of helping to identify how many reports are coded for the sparse reports. It has the disadvantage of spoiling the proportions of the cnt distribution. However the distribution is not particularly significant usually anyway due to the large number of rows. (See cnt.cntprg for intofil=REPORTCC). 1Sep12.
�routine to autopopulate grel1.xhfunc
SELECT r.grel1,count(*),MIN(a.hfunc) as xhfunc,count(distinct a.hfunc) FROM gnt a,report r, grel1 g WHERE r.grel1=g.grel1 and  a.report=r.report AND a.hfunc>'' ''  GROUP BY g.roword,r.grel1 into cursor temp1
INDEX ON grel1 TAG grel1
SELECT grel1
SET RELATION TO grel1 INTO temp1
REPLACE ALL xhfunc WITH IIF(temp1.dcnt_hfunc=1,temp1.xhfunc,''x'')
c,''x'')
sxhfunc is the same as hfunc with the addition of the unspecified hfunc.
Logically, xhfunc is ordered like hfunc.
2Acfpair is probably the most important generalization of grammatical relations/functions, which is at the heart of FG.
Acfpair is simply the combination of acdfunc and hfunc.
Logically, acfpair is ordered first in acdfunc order and second in hfunc order. See fcolnam.colnam=ROWORD for those two filnam.
�routine to autopopulate acdfunc.xhfunc
SELECT r.acdfunc,count(*),MIN(a.hfunc) as xhfunc,count(distinct a.hfunc) FROM gnt a,report r, acdfunc g WHERE r.acdfunc=g.acdfunc and  a.report=r.report AND a.hfunc>'' ''  GROUP BY g.roword,r.acdfunc into cursor temp1
INDEX ON acdfunc TAG acdfunc
SELECT acdfunc
SET RELATION TO acdfunc INTO temp1
REPLACE ALL xhfunc WITH IIF(temp1.dcnt_hfunc=1,temp1.xhfunc,''x'')
c,''x'')
The article comes first as the predominant modifier of the articular syntagma.
Next come the attributives (attributive position, predicate position, anarthrous organizer)
	as the second most frequent modifiers.
Next come the substantivals (genitive, appositive, epexegetical) as the third most frequent modifier type.
Last come the adverbial modifiers as the least frequent.
Note that adverbial modifiers of articular syntagmas with organizer heads are not counted as articular syntagma modifiers
	because they lack the substantival head function, 
	even though the component is a modifier and the structure dependent function is substantival.
Of course objects, complements  and conjunctives as components of the articular syntagma are not counted
	since they are not modifiers.asmtyp.roword follows the order of the 11 typ-pos of asmtyppos.dbf
These may be either with or without an adverbial modifier, which is the least significant modifier in the articular syntagma.


asmtyp.roword is regenerated with the following program:

SELECT *,SPACE(12) as ord FROM astyp INTO dbf tempdbf1

SELECT asmtyppos
SET ORDER TO roword

SCAN FOR roword<12
kasmtyppos=asmtyppos
i=roword
SELECT tempdbf1

replace ord WITH ALLTRIM(ord)+CHR(i+64) FOR kasmtyppos$astyp
*replace ord WITH STUFF(ord,i,i,CHR(i+63)) FOR kasmtyppos$astyp
SELECT asmtyppos
ENDSCAN
SELECT tempdbf1
replace ord WITH LEFT(ord,11)+''L'' FOR ''B''$astyp
SELECT astyp,ord FROM tempdbf1 INTO CURSOR temp1 ORDER BY ord WHERE .t.

SELECT astyp,RECNO() as roword FROM temp1 INTO CURSOR temp2
INDEX ON astyp TAG astyp
SELECT astyp
SET RELATION TO astyp INTO temp2
replace ALL roword WITH temp2.rowordWastyp1 and astyp2, as generalizations of astyp naturally follow the astyp order, q.v.
�astyp1 and astyp2, as generalizations of astyp naturally follow the astyp order, q.v.


SELECT astyp2,MIN(roword) as mnroword FROM astyp GROUP BY astyp2 INTO CURSOR temp1
SELECT * from temp1 ORDER BY mnroword INTO CURSOR temp2
SELECT astyp2,RECNO() as roword FROM temp2 INTO CURSOR temp3
INDEX ON astyp2 TAG astyp2
SELECT astyp2
SET RELATION TO astyp2 INTO temp3
REPLACE ALL roword WITH temp3.roword
�The main divisions of adjective type are predicate, articular attributive and anarthrous attributive.
Within the articular attributive, the 6 adjective types logically follow the sequential position order of the 6 attributive articular syntagma types.Asmtyppos has two natural row orders: asmpos and asmtyp. They are both the right order.
Therefore, the physical order of the rows of asmtyppos.dbf follows asmpos, which is ordinal and self-documenting.
But the roword of asmtyppos.dbf follows asmtyp, as described below.
The table may be set to display either order. 

In the asmtyp order, the article comes first as the predominant modifier of the articular syntagma.
Next come the attributives (attributive position, predicate position, anarthrous organizer)
	as the second most frequent modifiers.
Next come the substantivals (genitive, appositive, epexegetical) as the third most frequent modifier type.
Last come the adverbial modifiers as the least frequent.
Note that adverbial modifiers of articular syntagmas with organizer heads are not counted as articular syntagma modifiers
	because they lack the substantival head function, 
	even though the component is a modifier and the structure dependent function is substantival.
Of course objects, complements  and conjunctives as components of the articular syntagma are not counted
	since they are not modifiers.
	
SELECT b.asmtyppos,b.hfunc,b.acfpair,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.periodcmpl=1 AND a.astyp>'' '' GROUP BY b.asmtyppos,b.hfunc,b.acfpair


�SELECT * from attrsjust ORDER BY attrsjust1 desc,auto ,attrsjust INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON attrsjust TAG attrsjust
SELECT attrsjust
SET RELATION TO attrsjust INTO tempdbf1
REPLACE ALL roword WITH tempdbf1.roword
!For an overview of the The 7 ancestral lines and the 10 containment sets of the GNT word address, see syntxoverview 20Mar14. Although the traditional 3-part and FGEGNT 5-part word addressing systems are simple, there are coding segments and a complex interaction between the two systems.
�SELECT 0
USE fcolnam
SET ORDER TO ID   && FILNAM+COLNAM
SELECT grelation
SET RELATION TO filnam+colnam INTO fcolnam
REPLACE ALL fcolnum WITH fcolnam.fcolnum
�sele b.* from subdecl b,decl a where a.decl=b.decl order by a.roword,b.subdecl into dbf tempdbf1
replace all roword with recno()
sele * from tempdbf1 into dbf subdecl

�cattyp.cnt is a count for the cattyp of the lxcat.
In the cattyp.cnt and cattyp.pct the values are 0 for cattyp=independent, and this seems at first to be an error.
However it is intentional.
The important fact is that cattyp is a parent for lxcat, hfunc and dfunc.
cattyp.dbf needs to contain the row value cattyp=independent for hfunc and dfunc, but lxcat can never be independent.

�It would seem that all files should have some rows and thus filnam.cnt>0.
However some temporary files like exweed or ukerr might be empty simetimes.0SELECT p.* from pars7 p LEFT OUTER JOIN mood m ON SUBSTR(p.pars7,3,1)=m.mood ORDER BY p.parsclass,m.roword,p.parsord INTO CURSOR temp1
SELECT *,RECNO() as roword2 FROM temp1 INTO CURSOR temp4
index on pars7 tag pars7
select pars7
set relation to pars7 into temp4
replace all roword3 with temp4.roword2

How does roword3 differ from parsord?
parsord orders by ppart within parsclass (better by ptrunk to emphasize ppart),
but roword3 orders by mood within parsclass (all the finite verbs of a particular mood together), (better for emphasizing mood).
�clitics rows are ordered naturally first by clitic=E/P
next by lxclass
next by lemma
last by parsing order within lexeme
I did it manually 27Sep12 without a routine.

****routine 15Sep12 for populating lexeme.mslxdecl and lexeme.mslxdecl2
SELECT p.lemma,p.lexart,p.mslxdecl,count(*) FROM gnt a,parsedinfl p WHERE a.stword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma AND p.stdm=''S'' AND p.lemma+p.lexart in (SELECT lemma+lexart FROM mlexeme GROUP BY lemma,lexart HAVING count(distinct mslxdecl)>1) GROUP BY p.lemma,p.lexart,p.mslxdecl into cursor temp1

SELECT lemma,lexart,min(STR(cnt,5)+mslxdecl) as mslxdecl2 FROM temp1 GROUP BY lemma,lexart INTO CURSOR temp2
INDEX ON lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp2
REPLACE mslxdecl2 WITH RIGHT(temp2.mslxdecl2,2) FOR temp2.lemma>'' ''

SELECT lemma,lexart,MIN(mslxdecl) as mslxdecl FROM mlexeme GROUP BY lemma,lexart HAVING count(distinct mslxdecl)=1 ;
	UNION SELECT lemma,lexart,mslxdecl from temp1 WHERE NOT lemma+lexart+mslxdecl in (sele lemma+lexart+RIGHT(mslxdecl2,2) FROM temp2) INTO CURSOR temp3
INDEX ON lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp3
REPLACE mslxdecl WITH temp3.mslxdecl FOR temp3.lemma>'' ''


�LEXEME.MSLXDECL is the primary MSLXDECL (=MLXDECL for lxclass=NOoAJ) for lexeme.lemma+lexart,
even though 30 lexemes have a second MSLXDECL (all mslxdecl found in mlexeme.dbf).
�SELECT a.nstreas,b.roword FROM nstreas a,stdm b WHERE a.stdm=b.stdm ORDER BY b.roword,a.nstreas INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON nstreas TAG nstreas
SELECT nstreas
SET RELATION TO nstreas INTO tempdbf1
REPLACE ALL roword WITH tempdbf1.roword


*older/obsolete
SET ORDER TO FTHRUORD   && CHRTRAN(stdm,"RCMI","2345")+NSTREAS
SET ORDER TO FTHRUORD   && STR(stdmORD,1)+NSTREAS
x=1
scan
	replace roword with x
	x=x+1
endscan
|In a way it seems that stdm=D sould be lower case d grouped/ordered with all the rest of the kinds of parsed inflections (stdm) in parsedinfl with stdm.cnt=0 that do not occur in that parsed inflection.
However, the thinking is that there are two methods of determining occurrence, ntword and stword, and that the stdm=D rows actually do occur and would have stdm.cnt>0 if the method of count in gnt and parsedinfl and stdm were by stword rather than by ntword, as actually programmed. Another way of viewing this is that there should be two occurrence counts, one for each definition of occurrence, either by ntword or stword.
�parsedinfl.nstreas is a redundant column from parent table nstreas.dbf for nonstandard inflections
	because there is a round-about mediated way to relate it to its "partent" attribute nstword.nstreas.

It was autopopulated 30Oct12 with the following routine.

sele d.nstreas,d.termexcep,c.termexcep,c.* from nstword a,gnt b,parsedinfl c,nstreas d where a.nstreas=d.nstreas AND a.nstword=b.ntword AND a.stword=b.stword AND a.nstword=c.mword AND b.pars7=c.pars7 AND b.sslemma=c.sslemma AND d.stdm=c.stdm into cursor temp1
SELECT DISTINCT mword,pars7,mlemma,mart,nstreas_a as nstreas FROM temp1 INTO CURSOR temp2
INDEX ON mword+pars7+mlemma+mart TAG id
SELECT parsedinfl
SET RELATION TO mword+pars7+mlemma+mart INTO temp2
REPLACE nstreas WITH temp2.nstreas FOR temp2.mword>'' ''

During the project to redefine standard (inflection and termin), the nstreas.dbf reconstructed so as to determine (via gnt and nstword) both stdm and termexcep for parsedinfl.  nstreas was also originally on subdecl_termin and mscjug_termin and cjug_termin, and parsedinfl.nstreas would have been the vehicle/method for distributing nstreas out to those tables. However, It was determined that they were conflicted (see dbfcols.comment under mscjug_termin.nstreas), so nstreas was removed from those tables, because nstreas was too broad for just termin (cjug/subdecl).  However, nstreas was left on parsedinfl redundantly because the method to convey it (or relate it) to nstreas is complex (involving 4 tables).


Autopopulation routine 3Jan13
SELECT semfunc,MIN(dfunc) as dfunc,count(*) FROM gnt WHERE semfunc>'' '' GROUP BY semfunc HAVING count(distinct dfunc)=1 INTO CURSOR temp1
INDEX ON semfunc TAG semfunc
SELECT semfunc
SET RELATION TO semfunc INTO temp1
REPLACE ALL dfunc WITH temp1.dfunc
0Diacrit6 is the last 6 bytes of mword (and its aliases) in the 20-6 format. It is part of the system of using Roman characters in FoxPro for the real UTF8 Greek characters.
mword=word+diacrit6, the 26 byte inflection format. Diacrit6 is a redefines of 6 diacritical indicators from gramcord (see redefines.dbf).
There are actually 9 diacritical indicators from gramcord (see halfway diacrit_xref.dbf),
	and 10 diacritical indicators in FGEGNT (see halfway diacrit_xref.dbf) (see colnam.colnam=HALFWAY)
But 1 of the Gramcord indicators packs 2 FGEGNT indicators.
And 3 of the indicators are burried in the word part of the 26 byte inflection format.
This second packing using lower case, without explicit indicators, is possible because dieresis only occurs with i/u and iota subscript only occurs with a/j/w.
�is.gntnum indicates the head (hdptr=0 and periodcmpl=1) of each independent structure in is.dbf
	i.e. it is the specific independent structure identifier, a primary key of is.dbf in addition to the primary key (is.is), the ordinal UK.
	
added 22Aug13
There is a debate about whether this should be GNTNUM2 to match stucstats, or GNTNUM for the permanent number. The reason the permanent number is possibly not too important in is.dbf is that it is recreated every run of syntxsql1.prg

Note that on this date isn was collapsed into is, and gntnum was added to the table to lend an element of permancy and continuity to gnt.is, since the actual gnt.is changes whenever a new period is coded.

�added 22Aug13
There is a debate about whether this should be GNTNUM2 to match stucstats, or GNTNUM for the permanent number. The reason the permanent number is possibly not too important unit is.dbf is that it is recreated every run of syntxsql1.prg
#SELECT a.* from grelation a,reltyp b WHERE a.reltyp=b.reltyp ORDER BY b.roword,a.syst,a.colnam,a.filnam INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
index on filnam+colnam tag id
select grelation
set relation to filnam+colnam into tempdbf1
replace all roword with tempdbf1.roword
�
*The ideal below was abandoned Mar14 in favor of cattyp order:
	VPSJBC with organizers first and standard second and conjunctive last.
This order emphasizes the functional/syntactical over the morphological aspect
	with the stunning fact that organizers have no inherent dependent function
	and hence are qualitatively different from standard and conjunctive categories.
It prepares students of functional grammar to organize verbs and prepositions as head components of VP/PP.

Ideal Criteria for order of lexical and functions:

1. *Put all inflected together and all uninflected together, 3-3  SJV-PBC
2. *Put the declensional together and the conjugational together, then the both and the neither, 2-4 SJ
3. *Put the conjunctive web separate from the standard web, 1-5 SJVPB-C
4. *Put the organizers together, 2-4; put the standard together, 3-2-1 VP
5. *Put P and B together to accommodate the flexible class=M, 2-4 PB
6. *Put V and J together since participles are the swing class between declension and conjugation
	and participles are adjectival, 2-4 JV

The only order that matches these criteria is SJVPBC or CBPVJS, the latter being conspicuously inferior from a priority perspective.

pective.

!SELECT a.* from lxacdfunc a,lxcat b,acfpair c WHERE a.lxcat=b.lxcat AND a.acfpair=c.acfpair ORDER BY b.roword,c.roword INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON roword TAG roword
INDEX ON lxcat+acfpair TAG lxacdfunc
SELECT * from tempdbf1 INTO dbf lxacdfunc
REINDEX

BROWSE LAST
INDEX ON�SELECT dhcfunc+nhcfunc as hcfuncset,dhcfunc,nhcfunc,00 as roword,count(*) FROM gnt WHERE report>'' '' GROUP BY hcfuncset,dhcfunc,nhcfunc INTO CURSOR temp1
SELECT IIF(nhcfunc>'' '',IIF(dhcfunc=''-'',''N'',''2'' ),IIF(dhcfunc$''FT'',dhcfunc,''D'')) as usctyp,* from temp1 INTO CURSOR temp2
SELECT a.usctyp,a.hcfuncset,a.dhcfunc,a.nhcfunc,00 as roword FROM temp2 a INNER JOIN dhcfunc d ON a.dhcfunc=d.dhcfunc INNER JOIN usctyp b ON a.usctyp=b.usctyp LEFT OUTER JOIN codes c ON c.colnam=''NHCFUNC'' AND a.nhcfunc=c.code ORDER BY b.roword,d.roword,c.valord,a.usctyp,a.hcfuncset,a.dhcfunc,a.nhcfunc INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON hcfuncset TAG id
SELECT hcfuncset
SET RELATION TO hcfuncset INTO tempdbf1
REPLACE ALL ROWORD with tempdbf1.roword	dependent change of use  (relation between upfunc and cat)          

This colnam/filnam was merged into usctyp 28Apr14



each dustyp is the name of a subset of the relations between the cat and dfunc of a word in its dependency relation.
every possible combination of cat-dfunc occurs in dus.dbf.
The relation between the lexical category, which corresponds to a funciton, and the occurrance function goes to the heart of the FGEGNT system.  It shows how the occurrances function in ways that correspond to or differ from their function


19Nov09 it was normalized up from gnt.dbf to dus.dbf, where it does not need to be autopopulated.

Z=standardized	  	VS,VB,VJ,PS,PB,PJ 
D=standard default	SS,BB,JJ,AA
R=replacement		BS,JS,AS SB,AB SJ,BJ CB

dustyp cannot go on report.dbf because it is not a property of report.
(some reports have 2 or 3 dustyp due to the complexity of their rclass)
(but none of the wholestruc=Y reports are multi-dustyp)


*this is all obsolete now because normalization removed dustyp from gnt.dbf
*upusetype is available to gnt as a parent table based on a relate through dfunc and cat and would be redundant on the child table
*************the initial routine to autopopulate the column now obsolete.
8Aug09 I added the autopopulate maintence routine for upusetype into syntxsql1.prg
*1 the 23 upcat-dfunc combinations
SELECT upcat,dfunc,count(*) FROM gnt WHERE upcat$''ABCJPSV'' AND dfunc$''ABCJS'';
	GROUP BY upcat,dfunc into cursor temp1



*23 translations into upusetype
*SELECT *,SUBSTR(''SSSSSSZZZZRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) as upusetype FROM temp1 into cursor temp2

SELECT *,SUBSTR(''ZZZZZZSSSSRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) as upusetype FROM temp1 into cursor temp2
sele * from temp2 order by upusetype,upcat,dfunc into cursor temp3


REPLACE upusetype with '''' for upusetype>'' '' and not (upcat$''ABCJPSV'' AND dfunc$''ABCJS'')
REPLACE upusetype with SUBSTR(''ZZZZZZSSSSRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) for upcat$''ABCJPSV'' AND dfunc$''ABCJS''

*test 23 upusetype-upcat-dfunc combinations now in gnt.
SELECT upusetype,upcat,dfunc,count(*) FROM gnt WHERE upusetype>'' ''GROUP BY upusetype,upcat,dfunc UNION sele upusetype,upcat,dfunc,cnt from temp3

(11Jun09 I swapped S and Z and the names"standardized" and "standard default")

***************
Note that the proper dnusetype of any word is always stored in its dependency row. The dnusetype stored in a word''s row is its head dnusetype.
The individual grammatical relation (in the standard hierarchy, the proximal hierarchy) consists of  3 essential elements, possibly 4 other attributes of the first 2:
1 gntnum	the dependent word ID
2 hdptr		the head ID
3 report	the grammatical relation that the dependent word has toward the head
4 lxcat		the dependent word lexical category
5 dfunc	the dependent word function toward the head
7 hfunc	the head function that the head has toward the dependent.
(Of course all attributes of both words, such as their classes, and of the report are potentially part of the relationship)

So the upusetype is the relation between the cat and dfunc, and the dnusetype is the relation between the dncat and the hfunc.  Particularly note that the dncat is an inherent, immutable property of the head, but the hfunc is neither a property of the head lexeme nor even of the head occurance. That varies both with the occurrance and with the dependent.

It is a relation between the function of a word occurrance and the category (default function) of the lxclass of the word''s lexeme.
An adjective used as an adverb or noun has the category adjectival, and the occurrance function adverbial, substantival.
These are inversions, nondefault replacement uses, because a different standard occurrance function replaces the standard default function of the class.
�SELECT a.lxstructyp FROM lxstructyp a INNER JOIN lxcat b ON a.lxcat=b.lxcat INNER JOIN acfpair c ON a.acfpair=c.acfpair INNER JOIN hcfuncset d ON a.hcfuncset=d.hcfuncset  GROUP BY b.roword,c.roword,d.roword,a.lxstructyp INTO CURSOR temp1
SELECT lxstructyp,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON lxstructyp TAG lxstructyp
SELECT lxstructyp
SET RELATION TO lxstructyp INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
nSELECT a.uscpair from uscpair a,lxcat b,lxcat c,fpair f WHERE a.lxcat=b.lxcat AND a.hlxcat=c.lxcat AND a.fpair=f.fpair group BY b.roword,c.roword,f.roword,a.uscpair INTO CURSOR temp1

SELECT *,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON uscpair TAG uscpair
SELECT uscpair
SET RELATION TO uscpair INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
!SELECT c.colnam,b.filnam,b.ukcols,b.uknum,b.ukwhere,b.uk1uk,c.fcolnum,c.uk1ukcoln FROM uk a,uk b,ukcolnam c WHERE c.compord=0 and a.filnam=c.filnam and b.filnam=c.filnam and a.uknum=c.uknum and b.cnt>1 AND EMPTY(a.ukwhere) AND b.redundkey<>''R'' ORDER BY c.colnam,b.filnam  INTO dbf dualuk

SELECT *,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON uscpair TAG uscpair
SELECT uscpair
SET RELATION TO uscpair INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
!SELECT c.colnam,b.filnam,b.ukcols,b.uknum,b.ukwhere,b.uk1uk,c.fcolnum,c.uk1ukcoln FROM uk a,uk b,ukcolnam c WHERE c.comp', 0, 1, 5, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GREL                ', N'ROWORD    ', N'SELECT grel,MIN(rord) as roword3 FROM rtreeoutlin WHERE grel>'' '' GROUP BY grel INTO CURSOR temp1
SELECT a.* from grel a,temp1 b WHERE a.grel=b.grel ORDER BY b.roword3 INTO dbf tempdbf1', NULL, 0, 7, 2, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GREL1               ', N'ROWORD    ', N'SELECT a.grel1,MIN(b.rord) as roword FROM grel a,rtreeoutlin b WHERE a.grel=b.grel AND report>'' '' GROUP BY a.grel1 INTO CURSOR temp1
SELECT a.* FROM grel1 a,temp1 b WHERE a.grel1=b.grel1 ORDER BY b.roword INTO dbf tempdbf1', N'cdfunc.
Viewers might at first object to putting adjectival complement grel1=RV before substantival modifier Zs because it violates the functional (pair) order where all substantivals precede all adjectivals. However, in the adjunct-complement functional system, all complements precede all adjuncts, so the adjectival complement precedes the substantival modifier (adjunct).

GREL1 is second generally ordered by xhfunc for substantival (except that exceptional LP is put last in the substantival complements and exceptional Os is put last among the objects) and adjectival.
All 17 of these have specified head functions (xhfunc=hfunc).

GREL1 is second ordered by descending frequency for the 16 adverbial and conjunctive relations.
8 adverbial and one conjunctive grel1 have unspecified head function.

GREL1 cannot be ordered programmatically because it is ordered by not-coded grouping.
For example DO is the first objects, then discourse and finite substantival complements, because they are like DO.
Then IOGO is the last object of a verb because it is not accusative, conceptually.
v*program to regenerate hgrel.roword once acfpair.roword and report.roword3 are set.
SELECT a.roword,b.hgrel,MIN(roword3) as ro1,MAX(roword3) as ro2 FROM acfpair a,report b WHERE a.acfpair=b.acfpair GROUP BY a.roword,b.hgrel INTO CURSOR temp1
SELECT * from temp1 INTO CURSOR temp2 ORDER by roword,ro1
SELECT *,RECNO() as roword2 FROM temp2 INTO CURSOR temp3
index on hgrel tag hgrel
SELECT a.* from temp3 a,temp3 b WHERE a.roword2+1=b.roword2 AND a.ro2+1<>b.ro1 INTO CURSOR error1
sele hgrel
SET RELATION TO hgrel INTO temp3
REPLACE ALL roword3 WITH temp3.roword2

1. acfpair.roword
2. report.roword3 (based on grel.ord)J13Nov2011 the report.acdfunc column was formerly report.acdfunc

The structure parts are arranged to group structure parts logically.

Structure part type										Headword of the structure part
Independent main finite verb (I)			verb	preposition	substantive	adverb		adjective
	subject								(S)
	vocative								(V)
	predicate (if head is a verb)
		complement
			object							(O)		(O)
			pred complement of link verb	(R)
		modifier
			adverbial (adjunct)			(B)										(B)			(B)
			modifier of a substantive								(M)
conjunction								(C)		(C)				(C)				(C)			(C)

The structure part (or sentence part) system of role classification is a compatible alternative to the functional relation system of role classification. Traditionally in grammar it is called the (subject)-complement-adjunct system, focused on the parts of the sentence associated with the verb. The finite verb takes a subject (vocative is an occasional specialized second person address form of the noun) and a predicate. The predicate is divided into complement (essential) and adjunct (less essential).Reportcc.cnt departs from the usual distribution policy of only counting entities in completed sentences (in order to preserve the natural proportions of distributions and not skew the distribution with programmatly completed individual coding in uncompleted sentences). Instead reportcc.cnt reflects all coding in gnt, in completed and uncompleted sentences, because such a large number of reportcc rows do not occur in any completed sentence. This has the advantage of helping to identify how many reports are coded for the sparse reports. It has the disadvantage of spoiling the proportions of the cnt distribution. However the distribution is not particularly significant usually anyway due to the large number of rows. (See cnt.cntprg for intofil=REPORTCC). 1Sep12.
�routine to autopopulate grel1.xhfunc
SELECT r.grel1,count(*),MIN(a.hfunc) as xhfunc,count(distinct a.hfunc) FROM gnt a,report r, grel1 g WHERE r.grel1=g.grel1 and  a.report=r.report AND a.hfunc>'' ''  GROUP BY g.roword,r.grel1 into cursor temp1
INDEX ON grel1 TAG grel1
SELECT grel1
SET RELATION TO grel1 INTO temp1
REPLACE ALL xhfunc WITH IIF(temp1.dcnt_hfunc=1,temp1.xhfunc,''x'')
c,''x'')
sxhfunc is the same as hfunc with the addition of the unspecified hfunc.
Logically, xhfunc is ordered like hfunc.
2Acfpair is probably the most important generalization of grammatical relations/functions, which is at the heart of FG.
Acfpair is simply the combination of acdfunc and hfunc.
Logically, acfpair is ordered first in acdfunc order and second in hfunc order. See fcolnam.colnam=ROWORD for those two filnam.
�routine to autopopulate acdfunc.xhfunc
SELECT r.acdfunc,count(*),MIN(a.hfunc) as xhfunc,count(distinct a.hfunc) FROM gnt a,report r, acdfunc g WHERE r.acdfunc=g.acdfunc and  a.report=r.report AND a.hfunc>'' ''  GROUP BY g.roword,r.acdfunc into cursor temp1
INDEX ON acdfunc TAG acdfunc
SELECT acdfunc
SET RELATION TO acdfunc INTO temp1
REPLACE ALL xhfunc WITH IIF(temp1.dcnt_hfunc=1,temp1.xhfunc,''x'')
c,''x'')
The article comes first as the predominant modifier of the articular syntagma.
Next come the attributives (attributive position, predicate position, anarthrous organizer)
	as the second most frequent modifiers.
Next come the substantivals (genitive, appositive, epexegetical) as the third most frequent modifier type.
Last come the adverbial modifiers as the least frequent.
Note that adverbial modifiers of articular syntagmas with organizer heads are not counted as articular syntagma modifiers
	because they lack the substantival head function, 
	even though the component is a modifier and the structure dependent function is substantival.
Of course objects, complements  and conjunctives as components of the articular syntagma are not counted
	since they are not modifiers.asmtyp.roword follows the order of the 11 typ-pos of asmtyppos.dbf
These may be either with or without an adverbial modifier, which is the least significant modifier in the articular syntagma.


asmtyp.roword is regenerated with the following program:

SELECT *,SPACE(12) as ord FROM astyp INTO dbf tempdbf1

SELECT asmtyppos
SET ORDER TO roword

SCAN FOR roword<12
kasmtyppos=asmtyppos
i=roword
SELECT tempdbf1

replace ord WITH ALLTRIM(ord)+CHR(i+64) FOR kasmtyppos$astyp
*replace ord WITH STUFF(ord,i,i,CHR(i+63)) FOR kasmtyppos$astyp
SELECT asmtyppos
ENDSCAN
SELECT tempdbf1
replace ord WITH LEFT(ord,11)+''L'' FOR ''B''$astyp
SELECT astyp,ord FROM tempdbf1 INTO CURSOR temp1 ORDER BY ord WHERE .t.

SELECT astyp,RECNO() as roword FROM temp1 INTO CURSOR temp2
INDEX ON astyp TAG astyp
SELECT astyp
SET RELATION TO astyp INTO temp2
replace ALL roword WITH temp2.rowordWastyp1 and astyp2, as generalizations of astyp naturally follow the astyp order, q.v.
�astyp1 and astyp2, as generalizations of astyp naturally follow the astyp order, q.v.


SELECT astyp2,MIN(roword) as mnroword FROM astyp GROUP BY astyp2 INTO CURSOR temp1
SELECT * from temp1 ORDER BY mnroword INTO CURSOR temp2
SELECT astyp2,RECNO() as roword FROM temp2 INTO CURSOR temp3
INDEX ON astyp2 TAG astyp2
SELECT astyp2
SET RELATION TO astyp2 INTO temp3
REPLACE ALL roword WITH temp3.roword
�The main divisions of adjective type are predicate, articular attributive and anarthrous attributive.
Within the articular attributive, the 6 adjective types logically follow the sequential position order of the 6 attributive articular syntagma types.Asmtyppos has two natural row orders: asmpos and asmtyp. They are both the right order.
Therefore, the physical order of the rows of asmtyppos.dbf follows asmpos, which is ordinal and self-documenting.
But the roword of asmtyppos.dbf follows asmtyp, as described below.
The table may be set to display either order. 

In the asmtyp order, the article comes first as the predominant modifier of the articular syntagma.
Next come the attributives (attributive position, predicate position, anarthrous organizer)
	as the second most frequent modifiers.
Next come the substantivals (genitive, appositive, epexegetical) as the third most frequent modifier type.
Last come the adverbial modifiers as the least frequent.
Note that adverbial modifiers of articular syntagmas with organizer heads are not counted as articular syntagma modifiers
	because they lack the substantival head function, 
	even though the component is a modifier and the structure dependent function is substantival.
Of course objects, complements  and conjunctives as components of the articular syntagma are not counted
	since they are not modifiers.
	
SELECT b.asmtyppos,b.hfunc,b.acfpair,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.periodcmpl=1 AND a.astyp>'' '' GROUP BY b.asmtyppos,b.hfunc,b.acfpair


�SELECT * from attrsjust ORDER BY attrsjust1 desc,auto ,attrsjust INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON attrsjust TAG attrsjust
SELECT attrsjust
SET RELATION TO attrsjust INTO tempdbf1
REPLACE ALL roword WITH tempdbf1.roword
!For an overview of the The 7 ancestral lines and the 10 containment sets of the GNT word address, see syntxoverview 20Mar14. Although the traditional 3-part and FGEGNT 5-part word addressing systems are simple, there are coding segments and a complex interaction between the two systems.
�SELECT 0
USE fcolnam
SET ORDER TO ID   && FILNAM+COLNAM
SELECT grelation
SET RELATION TO filnam+colnam INTO fcolnam
REPLACE ALL fcolnum WITH fcolnam.fcolnum
�sele b.* from subdecl b,decl a where a.decl=b.decl order by a.roword,b.subdecl into dbf tempdbf1
replace all roword with recno()
sele * from tempdbf1 into dbf subdecl

�cattyp.cnt is a count for the cattyp of the lxcat.
In the cattyp.cnt and cattyp.pct the values are 0 for cattyp=independent, and this seems at first to be an error.
However it is intentional.
The important fact is that cattyp is a parent for lxcat, hfunc and dfunc.
cattyp.dbf needs to contain the row value cattyp=independent for hfunc and dfunc, but lxcat can never be independent.

�It would seem that all files should have some rows and thus filnam.cnt>0.
However some temporary files like exweed or ukerr might be empty simetimes.0SELECT p.* from pars7 p LEFT OUTER JOIN mood m ON SUBSTR(p.pars7,3,1)=m.mood ORDER BY p.parsclass,m.roword,p.parsord INTO CURSOR temp1
SELECT *,RECNO() as roword2 FROM temp1 INTO CURSOR temp4
index on pars7 tag pars7
select pars7
set relation to pars7 into temp4
replace all roword3 with temp4.roword2

How does roword3 differ from parsord?
parsord orders by ppart within parsclass (better by ptrunk to emphasize ppart),
but roword3 orders by mood within parsclass (all the finite verbs of a particular mood together), (better for emphasizing mood).
�clitics rows are ordered naturally first by clitic=E/P
next by lxclass
next by lemma
last by parsing order within lexeme
I did it manually 27Sep12 without a routine.

****routine 15Sep12 for populating lexeme.mslxdecl and lexeme.mslxdecl2
SELECT p.lemma,p.lexart,p.mslxdecl,count(*) FROM gnt a,parsedinfl p WHERE a.stword=p.mword AND a.pars7=p.pars7 AND a.sslemma=p.sslemma AND p.stdm=''S'' AND p.lemma+p.lexart in (SELECT lemma+lexart FROM mlexeme GROUP BY lemma,lexart HAVING count(distinct mslxdecl)>1) GROUP BY p.lemma,p.lexart,p.mslxdecl into cursor temp1

SELECT lemma,lexart,min(STR(cnt,5)+mslxdecl) as mslxdecl2 FROM temp1 GROUP BY lemma,lexart INTO CURSOR temp2
INDEX ON lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp2
REPLACE mslxdecl2 WITH RIGHT(temp2.mslxdecl2,2) FOR temp2.lemma>'' ''

SELECT lemma,lexart,MIN(mslxdecl) as mslxdecl FROM mlexeme GROUP BY lemma,lexart HAVING count(distinct mslxdecl)=1 ;
	UNION SELECT lemma,lexart,mslxdecl from temp1 WHERE NOT lemma+lexart+mslxdecl in (sele lemma+lexart+RIGHT(mslxdecl2,2) FROM temp2) INTO CURSOR temp3
INDEX ON lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp3
REPLACE mslxdecl WITH temp3.mslxdecl FOR temp3.lemma>'' ''


�LEXEME.MSLXDECL is the primary MSLXDECL (=MLXDECL for lxclass=NOoAJ) for lexeme.lemma+lexart,
even though 30 lexemes have a second MSLXDECL (all mslxdecl found in mlexeme.dbf).
�SELECT a.nstreas,b.roword FROM nstreas a,stdm b WHERE a.stdm=b.stdm ORDER BY b.roword,a.nstreas INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON nstreas TAG nstreas
SELECT nstreas
SET RELATION TO nstreas INTO tempdbf1
REPLACE ALL roword WITH tempdbf1.roword


*older/obsolete
SET ORDER TO FTHRUORD   && CHRTRAN(stdm,"RCMI","2345")+NSTREAS
SET ORDER TO FTHRUORD   && STR(stdmORD,1)+NSTREAS
x=1
scan
	replace roword with x
	x=x+1
endscan
|In a way it seems that stdm=D sould be lower case d grouped/ordered with all the rest of the kinds of parsed inflections (stdm) in parsedinfl with stdm.cnt=0 that do not occur in that parsed inflection.
However, the thinking is that there are two methods of determining occurrence, ntword and stword, and that the stdm=D rows actually do occur and would have stdm.cnt>0 if the method of count in gnt and parsedinfl and stdm were by stword rather than by ntword, as actually programmed. Another way of viewing this is that there should be two occurrence counts, one for each definition of occurrence, either by ntword or stword.
�parsedinfl.nstreas is a redundant column from parent table nstreas.dbf for nonstandard inflections
	because there is a round-about mediated way to relate it to its "partent" attribute nstword.nstreas.

It was autopopulated 30Oct12 with the following routine.

sele d.nstreas,d.termexcep,c.termexcep,c.* from nstword a,gnt b,parsedinfl c,nstreas d where a.nstreas=d.nstreas AND a.nstword=b.ntword AND a.stword=b.stword AND a.nstword=c.mword AND b.pars7=c.pars7 AND b.sslemma=c.sslemma AND d.stdm=c.stdm into cursor temp1
SELECT DISTINCT mword,pars7,mlemma,mart,nstreas_a as nstreas FROM temp1 INTO CURSOR temp2
INDEX ON mword+pars7+mlemma+mart TAG id
SELECT parsedinfl
SET RELATION TO mword+pars7+mlemma+mart INTO temp2
REPLACE nstreas WITH temp2.nstreas FOR temp2.mword>'' ''

During the project to redefine standard (inflection and termin), the nstreas.dbf reconstructed so as to determine (via gnt and nstword) both stdm and termexcep for parsedinfl.  nstreas was also originally on subdecl_termin and mscjug_termin and cjug_termin, and parsedinfl.nstreas would have been the vehicle/method for distributing nstreas out to those tables. However, It was determined that they were conflicted (see dbfcols.comment under mscjug_termin.nstreas), so nstreas was removed from those tables, because nstreas was too broad for just termin (cjug/subdecl).  However, nstreas was left on parsedinfl redundantly because the method to convey it (or relate it) to nstreas is complex (involving 4 tables).


Autopopulation routine 3Jan13
SELECT semfunc,MIN(dfunc) as dfunc,count(*) FROM gnt WHERE semfunc>'' '' GROUP BY semfunc HAVING count(distinct dfunc)=1 INTO CURSOR temp1
INDEX ON semfunc TAG semfunc
SELECT semfunc
SET RELATION TO semfunc INTO temp1
REPLACE ALL dfunc WITH temp1.dfunc
0Diacrit6 is the last 6 bytes of mword (and its aliases) in the 20-6 format. It is part of the system of using Roman characters in FoxPro for the real UTF8 Greek characters.
mword=word+diacrit6, the 26 byte inflection format. Diacrit6 is a redefines of 6 diacritical indicators from gramcord (see redefines.dbf).
There are actually 9 diacritical indicators from gramcord (see halfway diacrit_xref.dbf),
	and 10 diacritical indicators in FGEGNT (see halfway diacrit_xref.dbf) (see colnam.colnam=HALFWAY)
But 1 of the Gramcord indicators packs 2 FGEGNT indicators.
And 3 of the indicators are burried in the word part of the 26 byte inflection format.
This second packing using lower case, without explicit indicators, is possible because dieresis only occurs with i/u and iota subscript only occurs with a/j/w.
�is.gntnum indicates the head (hdptr=0 and periodcmpl=1) of each independent structure in is.dbf
	i.e. it is the specific independent structure identifier, a prime key of is.dbf in addition to the prime key (is.is), the ordinal UK.
	
added 22Aug13
There is a debate about whether this should be GNTNUM2 to match stucstats, or GNTNUM for the permanent number. The reason the permanent number is possibly not too important in is.dbf is that it is recreated every run of syntxsql1.prg

Note that on this date isn was collapsed into is, and gntnum was added to the table to lend an element of permancy and continuity to gnt.is, since the actual gnt.is changes whenever a new period is coded.

�added 22Aug13
There is a debate about whether this should be GNTNUM2 to match stucstats, or GNTNUM for the permanent number. The reason the permanent number is possibly not too important unit is.dbf is that it is recreated every run of syntxsql1.prg
#SELECT a.* from grelation a,reltyp b WHERE a.reltyp=b.reltyp ORDER BY b.roword,a.syst,a.colnam,a.filnam INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
index on filnam+colnam tag id
select grelation
set relation to filnam+colnam into tempdbf1
replace all roword with tempdbf1.roword
�
*The ideal below was abandoned Mar14 in favor of cattyp order:
	VPSJBC with organizers first and standard second and conjunctive last.
This order emphasizes the functional/syntactical over the morphological aspect
	with the stunning fact that organizers have no inherent dependent function
	and hence are qualitatively different from standard and conjunctive categories.
It prepares students of functional grammar to organize verbs and prepositions as head components of VP/PP.

Ideal Criteria for order of lexical and functions:

1. *Put all inflected together and all uninflected together, 3-3  SJV-PBC
2. *Put the declensional together and the conjugational together, then the both and the neither, 2-4 SJ
3. *Put the conjunctive web separate from the standard web, 1-5 SJVPB-C
4. *Put the organizers together, 2-4; put the standard together, 3-2-1 VP
5. *Put P and B together to accommodate the flexible class=M, 2-4 PB
6. *Put V and J together since participles are the swing class between declension and conjugation
	and participles are adjectival, 2-4 JV

The only order that matches these criteria is SJVPBC or CBPVJS, the latter being conspicuously inferior from a priority perspective.

pective.

!SELECT a.* from lxacdfunc a,lxcat b,acfpair c WHERE a.lxcat=b.lxcat AND a.acfpair=c.acfpair ORDER BY b.roword,c.roword INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON roword TAG roword
INDEX ON lxcat+acfpair TAG lxacdfunc
SELECT * from tempdbf1 INTO dbf lxacdfunc
REINDEX

BROWSE LAST
INDEX ON�SELECT dhcfunc+nhcfunc as hcfuncset,dhcfunc,nhcfunc,00 as roword,count(*) FROM gnt WHERE report>'' '' GROUP BY hcfuncset,dhcfunc,nhcfunc INTO CURSOR temp1
SELECT IIF(nhcfunc>'' '',IIF(dhcfunc=''-'',''N'',''2'' ),IIF(dhcfunc$''FT'',dhcfunc,''D'')) as usctyp,* from temp1 INTO CURSOR temp2
SELECT a.usctyp,a.hcfuncset,a.dhcfunc,a.nhcfunc,00 as roword FROM temp2 a INNER JOIN dhcfunc d ON a.dhcfunc=d.dhcfunc INNER JOIN usctyp b ON a.usctyp=b.usctyp LEFT OUTER JOIN codes c ON c.colnam=''NHCFUNC'' AND a.nhcfunc=c.code ORDER BY b.roword,d.roword,c.valord,a.usctyp,a.hcfuncset,a.dhcfunc,a.nhcfunc INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON hcfuncset TAG id
SELECT hcfuncset
SET RELATION TO hcfuncset INTO tempdbf1
REPLACE ALL ROWORD with tempdbf1.roword	dependent change of use  (relation between upfunc and cat)          

This colnam/filnam was merged into usctyp 28Apr14



each dustyp is the name of a subset of the relations between the cat and dfunc of a word in its dependency relation.
every possible combination of cat-dfunc occurs in dus.dbf.
The relation between the lexical category, which corresponds to a funciton, and the occurrance function goes to the heart of the FGEGNT system.  It shows how the occurrances function in ways that correspond to or differ from their function


19Nov09 it was normalized up from gnt.dbf to dus.dbf, where it does not need to be autopopulated.

Z=standardized	  	VS,VB,VJ,PS,PB,PJ 
D=standard default	SS,BB,JJ,AA
R=replacement		BS,JS,AS SB,AB SJ,BJ CB

dustyp cannot go on report.dbf because it is not a property of report.
(some reports have 2 or 3 dustyp due to the complexity of their rclass)
(but none of the wholestruc=Y reports are multi-dustyp)


*this is all obsolete now because normalization removed dustyp from gnt.dbf
*upusetype is available to gnt as a parent table based on a relate through dfunc and cat and would be redundant on the child table
*************the initial routine to autopopulate the column now obsolete.
8Aug09 I added the autopopulate maintence routine for upusetype into syntxsql1.prg
*1 the 23 upcat-dfunc combinations
SELECT upcat,dfunc,count(*) FROM gnt WHERE upcat$''ABCJPSV'' AND dfunc$''ABCJS'';
	GROUP BY upcat,dfunc into cursor temp1



*23 translations into upusetype
*SELECT *,SUBSTR(''SSSSSSZZZZRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) as upusetype FROM temp1 into cursor temp2

SELECT *,SUBSTR(''ZZZZZZSSSSRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) as upusetype FROM temp1 into cursor temp2
sele * from temp2 order by upusetype,upcat,dfunc into cursor temp3


REPLACE upusetype with '''' for upusetype>'' '' and not (upcat$''ABCJPSV'' AND dfunc$''ABCJS'')
REPLACE upusetype with SUBSTR(''ZZZZZZSSSSRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) for upcat$''ABCJPSV'' AND dfunc$''ABCJS''

*test 23 upusetype-upcat-dfunc combinations now in gnt.
SELECT upusetype,upcat,dfunc,count(*) FROM gnt WHERE upusetype>'' ''GROUP BY upusetype,upcat,dfunc UNION sele upusetype,upcat,dfunc,cnt from temp3

(11Jun09 I swapped S and Z and the names"standardized" and "standard default")

***************
Note that the proper dnusetype of any word is always stored in its dependency row. The dnusetype stored in a word''s row is its head dnusetype.
The individual grammatical relation (in the standard hierarchy, the proximal hierarchy) consists of  3 essential elements, possibly 4 other attributes of the first 2:
1 gntnum	the dependent word ID
2 hdptr		the head ID
3 report	the grammatical relation that the dependent word has toward the head
4 lxcat		the dependent word lexical category
5 dfunc	the dependent word function toward the head
7 hfunc	the head function that the head has toward the dependent.
(Of course all attributes of both words, such as their classes, and of the report are potentially part of the relationship)

So the upusetype is the relation between the cat and dfunc, and the dnusetype is the relation between the dncat and the hfunc.  Particularly note that the dncat is an inherent, immutable property of the head, but the hfunc is neither a property of the head lexeme nor even of the head occurance. That varies both with the occurrance and with the dependent.

It is a relation between the function of a word occurrance and the category (default function) of the lxclass of the word''s lexeme.
An adjective used as an adverb or noun has the category adjectival, and the occurrance function adverbial, substantival.
These are inversions, nondefault replacement uses, because a different standard occurrance function replaces the standard default function of the class.
�SELECT a.lxstructyp FROM lxstructyp a INNER JOIN lxcat b ON a.lxcat=b.lxcat INNER JOIN acfpair c ON a.acfpair=c.acfpair INNER JOIN hcfuncset d ON a.hcfuncset=d.hcfuncset  GROUP BY b.roword,c.roword,d.roword,a.lxstructyp INTO CURSOR temp1
SELECT lxstructyp,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON lxstructyp TAG lxstructyp
SELECT lxstructyp
SET RELATION TO lxstructyp INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
nSELECT a.uscpair from uscpair a,lxcat b,lxcat c,fpair f WHERE a.lxcat=b.lxcat AND a.hlxcat=c.lxcat AND a.fpair=f.fpair group BY b.roword,c.roword,f.roword,a.uscpair INTO CURSOR temp1

SELECT *,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON uscpair TAG uscpair
SELECT uscpair
SET RELATION TO uscpair INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
!SELECT c.colnam,b.filnam,b.ukcols,b.uknum,b.ukwhere,b.uk1uk,c.fcolnum,c.uk1ukcoln FROM uk a,uk b,ukcolnam c WHERE c.compord=0 and a.filnam=c.filnam and b.filnam=c.filnam and a.uknum=c.uknum and b.cnt>1 AND EMPTY(a.ukwhere) AND b.redundkey<>''R'' ORDER BY c.colnam,b.filnam  INTO dbf dualuk

SELECT *,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON uscpair TAG uscpair
SELECT uscpair
SET RELATION TO uscpair INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
!SELECT c.colnam,b.filnam,b.ukcols,b.uknum,b.ukwhere,b.uk1uk,c.fcolnum,c.uk1ukcoln FROM uk a,uk b,ukcolnam c WHERE c.comp', 0, 7, 2, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'HGREL               ', N'ROWORD3   ', N'SELECT h.* FROM hgrel h,acfpair a,grel g WHERE h.acfpair=a.acfpair AND h.grel=g.grel ORDER BY g.roword,a.roword INTO dbf tempdbf1', N'SELECT r.ACFPAIR,r.GREL,r.HGREL FROM REPORT r,acfpair a,grel g WHERE a.acfpair=r.acfpair  AND r.grel=g.grel GROUP BY a.roword,g.roword,r.ACFPAIR,r.GREL,r.HGREL INTO CURSOR temp1
sele *,recno() as roword3 from temp1 into cursor temp2
index on acfpair+grel tag id
select hgrel
set relation to acfpair+grel into temp2
replace all roword3 with temp2.roword3

', 0, 7, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'XHFUNC              ', N'ROWORD    ', N'SELECT * from xhfunc WHERE NOT xhfunc in (sele rephfunc FROM rephfunc) ORDER BY xhfunc INTO dbf tempdbf1a
SELECT a.* from xhfunc a INNER JOIN rephfunc b ON b.rephfunc=a.xhfunc ORDER BY b.roword INTO dbf tempdbf1
APPEND FROM tempdbf1a', NULL, 0, 1, 3, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ACFPAIR             ', N'ROWORD    ', N'SELECT a.* FROM acfpair a,acdfunc b,rephfunc c where a.acdfunc=b.acdfunc AND a.rephfunc=c.rephfunc ORDER BY b.roword,c.roword INTO dbf tempdbf1', NULL, 0, 1, 6, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ASMTYP              ', N'ROWORD    ', NULL, N'There are seven articular syntagma types (asmtyp) divided into three adjunct-complement dependent functions
	J attributive, the most common
	Z substantivizers, the second most common
	B adverbial, the least common
Alternatively they could be divided into the standard dfunc: J,S,B.
These are ordered by kind rather than in position order.
The acdfunc are in descending frequency order, not acdfunc.
The asmtyp are in descending frequency order within acdfunc.

So even though report.physord=.T., meaning that the order is imposed by the table creater by physical order, not derived,
	nevertheless, there is a simple objective order derivation by the two frequencies, cnt:
SELECT acdfunc,sum(cnt) as cnt FROM asmtyp GROUP BY acdfunc INTO CURSOR temp1
SELECT a.* from asmtyp a,temp1 b WHERE a.acdfunc=b.acdfunc ORDER BY b.cnt DESC, a.cnt DESC INTO CURSOR tempdbf1
', 0, 5, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ASTYP               ', N'ROWORD    ', N'SELECT * from astyp ORDER BY asmposstr,astyp1 INTO dbf tempdbf1', N'SELECT astyp
SET ORDER TO ID   && ASMPOSSTR+ASTYP
x=0
scan
	x=x+1
	replace roword with x
endscan


*old roword below
*asmtyp.roword is regenerated with the following program:

SELECT *,SPACE(12) as ord FROM astyp INTO dbf tempdbf1

SELECT asmtyppos
SET ORDER TO roword

SCAN FOR roword<12
kasmtyppos=asmtyppos
i=roword
SELECT tempdbf1

replace ord WITH ALLTRIM(ord)+CHR(i+64) FOR kasmtyppos$astyp
*replace ord WITH STUFF(ord,i,i,CHR(i+63)) FOR kasmtyppos$astyp
SELECT asmtyppos
ENDSCAN
SELECT tempdbf1
replace ord WITH LEFT(ord,11)+''L'' FOR ''B''$astyp
SELECT astyp,ord FROM tempdbf1 INTO CURSOR temp1 ORDER BY ord WHERE .t.

SELECT astyp,RECNO() as roword FROM temp1 INTO CURSOR temp2
INDEX ON astyp TAG astyp
SELECT astyp
SET RELATION TO astyp INTO temp2
replace ALL roword WITH temp2.roword', 0, 5, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ASTYP1              ', N'ROWORD    ', NULL, NULL, 0, 5, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ADJTYP              ', N'ROWORD    ', NULL, N'The adjtyp outline first divides adjectives into predicate (2) and attributive (5)
The attributives are divided into articlular and anarthrous;
	articular have predicate position, article and attributive position;
	anarthrous organizers  of an articular head fall between. ', 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ASMTYPPOS           ', N'ROWORD    ', N'SELECT a.* from asmtyppos a,asmtyp b WHERE a.asmtyp=b.asmtyp ORDER BY b.roword,asmpos INTO dbf tempdbf1', NULL, 0, 6, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DECL                ', N'ROWORD    ', NULL, NULL, 0, 11, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL3GP          ', N'ROWORD    ', N'SELECT * FROM decl INTO dbf tempdbf1a
REPLACE roword WITH 10 FOR roword=9
REPLACE roword WITH 9 FOR roword=8
APPEND BLANK
REPLACE decl WITH ''p'',roword WITH 8
SELECT b.* FROM tempdbf1a a,subdecl3gp b WHERE b.subdecl3gp=a.decl ORDER BY a.roword,b.cnt desc into dbf tempdbf1', N'Although roword is technically original, only 2 positions (44,45 for the 2 participial class declensions) are manual.
The rest (the other 45) come straight from subdecl3g.', 0, 11, 3, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PTCDOMAIN           ', N'ROWORD    ', N'SELECT p.* FROM ptcdomain p,tens t WHERE p.tens=t.tens ORDER BY p.ppart,t.roword,p.ptcdomain into dbf tempdbf1', NULL, 0, 8, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FRCLAUSTYP          ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRELATION           ', N'ROWORD    ', N'SELECT a.* FROM grelation a,reltyp r WHERE a.reltyp=r.reltyp ORDER BY r.roword,a.syst,a.colnam INTO dbf tempdbf1', NULL, 0, 21, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RELTYP              ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SVCORD              ', N'ROWORD    ', N'SELECT svcord,CHRTRAN(svcord,''SVC'',''123'') as svcord2 FROM svcord INTO CURSOR temp1
SELECT a.* FROM svcord a,temp1 b WHERE a.svcord=b.svcord ORDER BY b.svcord2 INTO dbf tempdbf1', NULL, 0, 21, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CLITICS             ', N'ROWORD    ', N'SELECT a.mstword,a.clitic,a.lemma,p.lxclass,MIN(p.parsord) as parsord FROM clitics a,parsedinfl p WHERE a.mstword=p.mword AND a.lemma=p.lemma AND p.stdm=''S'' GROUP BY a.mstword,a.clitic,a.lemma,p.lxclass INTO CURSOR temp1
SELECT a.* FROM clitics a,temp1 b,lxclass c where a.mstword=b.mstword AND b.lxclass=c.lxclass ORDER BY b.clitic,c.roword,b.lemma,b.parsord into dbf tempdbf1', N'The enclitics then proclitics
	lxclass order
		lemma
			parsing order
', 0, 21, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NSTREAS             ', N'ROWORD    ', N'SELECT a.* FROM nstreas a,stdm s WHERE a.stdm=s.stdm ORDER BY s.roword,a.cnt desc into dbf tempdbf1', NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CJUG                ', N'ROWORD    ', NULL, NULL, 0, 14, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSCJUG              ', N'ROWORD    ', NULL, NULL, 0, 14, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXACFPAIR           ', N'ROWORD    ', N'SELECT x.* FROM lxacfpair x,lxcat l,acfpair a WHERE x.lxcat=l.lxcat AND x.acfpair=a.acfpair ORDER BY l.roword,a.roword INTO dbf tempdbf1', N'cat=b.lxcat AND a.acfpair=c.acfpair ORDER BY b.roword,c.roword INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON roword TAG roword
INDEX ON lxcat+acfpair TAG lxacdfunc
SELECT * from tempdbf1 INTO dbf lxacdfunc
REINDEX

BROWSE LAST
INDEX ON�SELECT dhcfunc+nhcfunc as hcfuncset,dhcfunc,nhcfunc,00 as roword,count(*) FROM gnt WHERE report>'' '' GROUP BY hcfuncset,dhcfunc,nhcfunc INTO CURSOR temp1
SELECT IIF(nhcfunc>'' '',IIF(dhcfunc=''-'',''N'',''2'' ),IIF(dhcfunc$''FT'',dhcfunc,''D'')) as usctyp,* from temp1 INTO CURSOR temp2
SELECT a.usctyp,a.hcfuncset,a.dhcfunc,a.nhcfunc,00 as roword FROM temp2 a INNER JOIN dhcfunc d ON a.dhcfunc=d.dhcfunc INNER JOIN usctyp b ON a.usctyp=b.usctyp LEFT OUTER JOIN codes c ON c.colnam=''NHCFUNC'' AND a.nhcfunc=c.code ORDER BY b.roword,d.roword,c.valord,a.usctyp,a.hcfuncset,a.dhcfunc,a.nhcfunc INTO dbf tempdbf1
REPLACE ALL roword WITH RECNO()
INDEX ON hcfuncset TAG id
SELECT hcfuncset
SET RELATION TO hcfuncset INTO tempdbf1
REPLACE ALL ROWORD with tempdbf1.roword	dependent change of use  (relation between upfunc and cat)          

This colnam/filnam was merged into usctyp 28Apr14



each dustyp is the name of a subset of the relations between the cat and dfunc of a word in its dependency relation.
every possible combination of cat-dfunc occurs in dus.dbf.
The relation between the lexical category, which corresponds to a funciton, and the occurrance function goes to the heart of the FGEGNT system.  It shows how the occurrances function in ways that correspond to or differ from their function


19Nov09 it was normalized up from gnt.dbf to dus.dbf, where it does not need to be autopopulated.

Z=standardized	  	VS,VB,VJ,PS,PB,PJ 
D=standard default	SS,BB,JJ,AA
R=replacement		BS,JS,AS SB,AB SJ,BJ CB

dustyp cannot go on report.dbf because it is not a property of report.
(some reports have 2 or 3 dustyp due to the complexity of their rclass)
(but none of the wholestruc=Y reports are multi-dustyp)


*this is all obsolete now because normalization removed dustyp from gnt.dbf
*upusetype is available to gnt as a parent table based on a relate through dfunc and cat and would be redundant on the child table
*************the initial routine to autopopulate the column now obsolete.
8Aug09 I added the autopopulate maintence routine for upusetype into syntxsql1.prg
*1 the 23 upcat-dfunc combinations
SELECT upcat,dfunc,count(*) FROM gnt WHERE upcat$''ABCJPSV'' AND dfunc$''ABCJS'';
	GROUP BY upcat,dfunc into cursor temp1



*23 translations into upusetype
*SELECT *,SUBSTR(''SSSSSSZZZZRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) as upusetype FROM temp1 into cursor temp2

SELECT *,SUBSTR(''ZZZZZZSSSSRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) as upusetype FROM temp1 into cursor temp2
sele * from temp2 order by upusetype,upcat,dfunc into cursor temp3


REPLACE upusetype with '''' for upusetype>'' '' and not (upcat$''ABCJPSV'' AND dfunc$''ABCJS'')
REPLACE upusetype with SUBSTR(''ZZZZZZSSSSRRRRRRRRRRCCC'',(AT(upcat+dfunc,''VS,VB,VJ,PS,PB,PJ,SS,BB,JJ,AA,BS,JS,AS,SB,JB,AB,CB,SJ,BJ,CJ,BC,CC,JC'')-1)/3+1,1 ) for upcat$''ABCJPSV'' AND dfunc$''ABCJS''

*test 23 upusetype-upcat-dfunc combinations now in gnt.
SELECT upusetype,upcat,dfunc,count(*) FROM gnt WHERE upusetype>'' ''GROUP BY upusetype,upcat,dfunc UNION sele upusetype,upcat,dfunc,cnt from temp3

(11Jun09 I swapped S and Z and the names"standardized" and "standard default")

***************
Note that the proper dnusetype of any word is always stored in its dependency row. The dnusetype stored in a word''s row is its head dnusetype.
The individual grammatical relation (in the standard hierarchy, the proximal hierarchy) consists of  3 essential elements, possibly 4 other attributes of the first 2:
1 gntnum	the dependent word ID
2 hdptr		the head ID
3 report	the grammatical relation that the dependent word has toward the head
4 lxcat		the dependent word lexical category
5 dfunc	the dependent word function toward the head
7 hfunc	the head function that the head has toward the dependent.
(Of course all attributes of both words, such as their classes, and of the report are potentially part of the relationship)

So the upusetype is the relation between the cat and dfunc, and the dnusetype is the relation between the dncat and the hfunc.  Particularly note that the dncat is an inherent, immutable property of the head, but the hfunc is neither a property of the head lexeme nor even of the head occurance. That varies both with the occurrance and with the dependent.

It is a relation between the function of a word occurrance and the category (default function) of the lxclass of the word''s lexeme.
An adjective used as an adverb or noun has the category adjectival, and the occurrance function adverbial, substantival.
These are inversions, nondefault replacement uses, because a different standard occurrance function replaces the standard default function of the class.
�SELECT a.lxstructyp FROM lxstructyp a INNER JOIN lxcat b ON a.lxcat=b.lxcat INNER JOIN acfpair c ON a.acfpair=c.acfpair INNER JOIN hcfuncset d ON a.hcfuncset=d.hcfuncset  GROUP BY b.roword,c.roword,d.roword,a.lxstructyp INTO CURSOR temp1
SELECT lxstructyp,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON lxstructyp TAG lxstructyp
SELECT lxstructyp
SET RELATION TO lxstructyp INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
nSELECT a.uscpair from uscpair a,lxcat b,lxcat c,fpair f WHERE a.lxcat=b.lxcat AND a.hlxcat=c.lxcat AND a.fpair=f.fpair group BY b.roword,c.roword,f.roword,a.uscpair INTO CURSOR temp1

SELECT *,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON uscpair TAG uscpair
SELECT uscpair
SET RELATION TO uscpair INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
!SELECT c.colnam,b.filnam,b.ukcols,b.uknum,b.ukwhere,b.uk1uk,c.fcolnum,c.uk1ukcoln FROM uk a,uk b,ukcolnam c WHERE c.compord=0 and a.filnam=c.filnam and b.filnam=c.filnam and a.uknum=c.uknum and b.cnt>1 AND EMPTY(a.ukwhere) AND b.redundkey<>''R'' ORDER BY c.colnam,b.filnam  INTO dbf dualuk

SELECT *,RECNO() as roword3 FROM temp1 INTO CURSOR temp2
INDEX ON uscpair TAG uscpair
SELECT uscpair
SET RELATION TO uscpair INTO temp2
REPLACE ALL roword3 WITH temp2.roword3
!SELECT c.colnam,b.filnam,b.ukcols,b.uknum,b.ukwhere,b.uk1uk,c.fcolnum,c.uk1ukcoln FROM uk a,uk b,ukcolnam c WHERE c.comp', 0, 1, 7, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VERBTYPE            ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ADJCOMP             ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ATTRSJUST           ', N'ROWORD    ', N'SELECT * FROM attrsjust ORDER BY attrsjust1,violat desc,cnt desc,attrsjust into dbf tempdbf1', N'*roword is ordered by cnt desceding within dfunc
SELECT attrsjust,dfunc,count(*) FROM gnt WHERE attrsjust>'' '' GROUP BY attrsjust,dfunc INTO CURSOR temp1

SELECT * from temp1 ORDER BY dfunc,cnt DESC INTO CURSOR temp2

SELECT *,RECNO() as roword from temp2 INTO CURSOR temp3

SELECT attrsjust
SELECT *,RECNO() as roword from temp2 INTO CURSOR temp3
INDEX ON attrsjust TAG attrsjust
SELECT attrsjust
SET RELATION TO attrsjust INTO temp3
REPLACE ALL roword WITH temp3.roword
', 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SRCCLASS            ', N'ROWORD    ', NULL, NULL, 0, 4, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PPT                 ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CORELEV             ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TENS                ', N'ROWORD    ', N'SELECT a.* FROM tens a,codes b WHERE a.aspect=b.code AND b.colnam=''ASPECT'' ORDER BY b.valord,a.primhist desc into dbf tempdbf1', NULL, 0, 8, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REFREL              ', N'ROWORD    ', N'SELECT a.* FROM refrel a,srcclass b,srcclass c WHERE a.anaclass=b.srcclass AND a.srcclass=c.srcclass ORDER BY a.stage,b.roword,c.roword,a.cnt desc INTO dbf tempdbf1', NULL, 0, 12, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MOOD                ', N'ROWORD    ', N'SELECT a.* FROM mood a,class c  WHERE a.class=c.class ORDER BY c.roword,a.cnt desc into dbf tempdbf1', NULL, 0, 8, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPRESOL2           ', N'ROWORD    ', N'SELECT a.* FROM represol2 a LEFT OUTER JOIN acfpair b ON a.acfpair=b.acfpair ORDER BY a.represol,b.roword,a.represol2 into dbf tempdbf1', NULL, 0, 1, 7, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PNSJUST             ', N'ROWORD    ', NULL, N'This is an important table maybe used by . 4Jun18 I do not know the reason for roword but left it as is.
', 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CURMODE             ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL             ', N'ROWORD    ', N'SELECT a.* from subdecl a,decl b WHERE a.decl=b.decl ORDER BY b.roword,a.subdecl INTO dbf tempdbf1', NULL, 0, 11, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXSTRUCTYP          ', N'ROWORD3   ', N'SELECT a.* FROM lxstructyp  a INNER JOIN lxcat b ON a.lxcat=b.lxcat INNER JOIN acfpair c ON a.acfpair=c.acfpair INNER JOIN dhcfunc d ON a.dhcfunc=d.dhcfunc LEFT OUTER JOIN codes e ON a.nhcfunc=e.code AND e.colnam=''NHCFUNC'' ORDER BY b.roword,c.roword,d.roword,e.valord INTO dbf tempdbf1', NULL, 0, 1, 7, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DHCFUNC             ', N'ROWORD    ', N'SELECT * from dhcfunc WHERE NOT dhcfunc in (sele rephfunc FROM rephfunc) ORDER BY dhcfunc INTO dbf tempdbf1a
SELECT a.* from dhcfunc a INNER JOIN rephfunc b ON b.rephfunc=a.dhcfunc ORDER BY b.roword INTO dbf tempdbf1
APPEND FROM tempdbf1a', NULL, 0, 1, 3, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'HCFUNCSET           ', N'ROWORD    ', N'SELECT h.* from hcfuncset h INNER JOIN dhcfunc d ON h.dhcfunc=d.dhcfunc INNER JOIN usctyp b ON h.usctyp=b.usctyp LEFT OUTER JOIN codes c ON c.colnam=''NHCFUNC'' AND h.nhcfunc=c.code ORDER BY b.roword,d.roword,c.valord INTO dbf tempdbf1', NULL, 0, 1, 4, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'HUSC                ', N'ROWORD    ', N'SELECT a.* FROM husc a inner join usctyp b on a.usctyp=b.usctyp inner join rephfunc d on  a.rephfunc=d.rephfunc left outer join lxcat c on a.hlxcat=c.lxcat  ORDER BY b.roword,c.roword,d.roword INTO dbf tempdbf1', NULL, 0, 10, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'USCPAIR             ', N'ROWORD3   ', N'SELECT u.* FROM uscpair u,lxcat l,dfunc d,rephfunc r,lxcat h WHERE u.lxcat=l.lxcat AND u.dfunc=d.dfunc AND u.rephfunc=r.rephfunc AND u.hlxcat=h.lxcat ORDER BY l.roword,h.roword,d.roword,r.roword INTO dbf tempdbf1', NULL, 0, 10, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'USCTYP              ', N'ROWORD    ', NULL, NULL, 0, 1, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'AUGMENT             ', N'UK1AUG    ', N'SELECT * FROM augment ORDER BY aug1,augexcep,aug2 into dbf tempdbf1', NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL3G_TERMIN    ', N'ROWORD3   ', N'SELECT a.* from subdecl3g_termin a INNER JOIN subdecl3g b on a.subdecl3g=b.subdecl3g INNER JOIN case c ON a.case=c.case LEFT OUTER JOIN gend g ON a.gend=g.gend ORDER BY b.roword,g.roword,a.numb desc,c.roword INTO dbf tempdbf1', NULL, 0, 11, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL3GN          ', N'ROWORD    ', N'SELECT a.* from subdecl3gn a INNER JOIN subdecl3g b ON a.subdecl3g=b.subdecl3g LEFT OUTER JOIN gend g ON a.gend=g.gend ORDER BY b.roword,g.roword INTO dbf tempdbf1', NULL, 0, 11, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL3G_CLASSGEND ', N'ROWORD3   ', N'SELECT a.* from subdecl3g_classgend a INNER JOIN subdecl3g b ON a.subdecl3g=b.subdecl3g INNER JOIN class c ON a.class=c.class LEFT OUTER JOIN gend g ON a.gend=g.gend ORDER BY a.roword3,c.roword,g.roword INTO dbf tempdbf1', NULL, 0, 11, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL3G           ', N'ROWORD    ', N'SELECT b.* FROM decl a,subdecl3g b WHERE b.subdecl3g=a.decl ORDER BY a.roword,b.cnt desc into dbf tempdbf1', NULL, 0, 11, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'COLTYPE             ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VVTYPE              ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VVACOLTYPE          ', N'ROWORD    ', N'SELECT x.* FROM vvacoltype x INNER JOIN  vvtype v ON x.vvtype=v.vvtype LEFT OUTER JOIN codes a ON x.acoltype=a.code AND a.colnam=''ACOLTYPE'' ORDER BY v.roword,a.valord into dbf tempdbf1', NULL, 0, 21, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FKEY1TYP            ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MCTYPMOOD           ', N'ROWORD    ', N'SELECT a.* FROM mctypmood a,mood m,codes c WHERE a.mood=m.mood AND a.mclauftyp=c.code AND c.colnam=''MCLAUFTYP'' ORDER BY c.valord,m.roword INTO dbf tempdbf1', NULL, 0, 8, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CLAUREP             ', N'ROWORD    ', N'SELECT a.* FROM claurep a,claustyp c,report r WHERE a.claustyp=c.claustyp AND a.report=r.report ORDER BY c.roword,r.roword3 INTO dbf tempdbf1', NULL, 0, 7, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CLAUSTYP            ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'QSTRUCTYP           ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'M4CLASS             ', N'ROWORD    ', NULL, NULL, 0, 3, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TENSMOOD            ', N'ROWORD    ', N'SELECT a.* from tensmood a,tens t,mood m WHERE a.tens=t.tens AND a.mood=m.mood ORDER BY t.roword,m.roword INTO dbf tempdbf1', NULL, 0, 8, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CASE                ', N'ROWORD    ', NULL, NULL, 0, 8, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PUNCTSTR            ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ADVTYPE             ', N'ROWORD    ', N'SELECT a.* FROM advtype a,codes  c WHERE a.advtype1=c.code AND c.colnam=''ADVTYPE1'' ORDER BY c.valord,a.cnt DESC INTO dbf tempdbf1', NULL, 0, 9, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DEPONENT            ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CONJTYP             ', N'ROWORD    ', N'SELECT *,UPPER(conjtyp) as uconjtyp FROM conjtyp INTO CURSOR temp1
SELECT a.* FROM conjtyp a,codes b,temp1 c where a.conjtyp=c.conjtyp AND a.conjtyp1=b.code AND b.colnam=''CONJTYP1'' ORDER BY b.valord,c.uconjtyp,a.conjtyp into dbf tempdbf1', NULL, 0, 21, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DISCTYP2            ', N'ROWORD    ', N'SELECT * FROM disctyp2 ORDER by disctyp,cnt desc into dbf tempdbf1', NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSVTYP              ', N'ROWORD    ', N'SELECT a.* FROM msvtyp a,codes c1,codes c2,codes c3 WHERE a.aoristtyp=c1.code AND c1.colnam=''AORISTTYP '' AND a.sigmatic3=c2.code AND c2.colnam=''SIGMATIC3'' AND a.miw=c3.code AND c3.colnam=''MIW '' ORDER BY c1.valord,c2.valord,c3.valord INTO dbf tempdbf1', NULL, 0, 21, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STDL                ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FGCLASS             ', N'ROWORD    ', N'SELECT a.* FROM FGCLASS a,class b WHERE a.fgclass=b.class ORDER BY b.roword INTO dbf tempdbf1', NULL, 0, 2, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MJSTRUCTYP          ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PRESAORDIF          ', N'ROWORD    ', N'SELECT a.* FROM presaordif a,codes c,pstem3 p where a.pstem1=c.code AND c.colnam=''PSTEM1'' AND a.pstem3=p.pstem3 ORDER BY p.roword,c.valord INTO dbf tempdbf1', NULL, 0, 21, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSVSTEMTYP          ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PPSTEMTYP           ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STRUCTYP            ', N'ROWORD3   ', N'SELECT a.* FROM structyp a,class c,lxstructyp l where a.class=c.class AND a.lxstructyp=l.lxstructyp ORDER BY c.roword,l.roword3 INTO dbf tempdbf1', NULL, 0, 1, 6, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTOUTLIN          ', N'ROWORD3   ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RTREEOUTLIN         ', N'RORD      ', NULL, NULL, 0, 7, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OSC                 ', N'ROWORD    ', NULL, N'REPLACE all roword WITH RECNO()', 0, 1, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'POLICY              ', N'PRK1POL   ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'POLICYIDEA          ', N'PRK1POLID ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PROC                ', N'PRK1PROC  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EXAMPLE             ', N'PRK1EXMPL ', N'SELECT a.* FROM example a,bkchapvers b,bkchap c WHERE a.bkchapvers=b.bkchapvers AND b.bkchap=c.bkchap ORDER BY c.bk,b.bkchapvers into dbf tempdbf1
', NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FINDINDX            ', N'PRK1FNDX  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMSOURC_CRITIQ    ', N'PRK1ISSU  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'INTERFACE           ', N'PRK1IFACE ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STUDIES2            ', N'PRK1STUD2 ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SYNTXARTICLES       ', N'PRK1STXA  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TERM_COMPARISON     ', N'PRK1TRMC  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTIDEA            ', N'PRK1CNSTI ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EBOOKIDEA           ', N'PRK1EBOOK ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMSOURC_DEF       ', N'PRK1GSDEF ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'INTERNETDEFINITIONS ', N'PRK1IDEF  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MULTISUBCOLDEF      ', N'PRK1MSCD  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SETTING_OPTION_IDEAS', N'PRK1SOI   ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCIDEA             ', N'PRK1TOCI  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCPRGS             ', N'PRK1TOCP  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UTF8OMEGA2          ', N'GCLET     ', NULL, N'UTF8CODE has a number of UKs and none of them match roword.
The origin of roword is not remembered. UTF8CODE is organized into 13 diacritical groups of the alphabed, each ordered alphabetically, but it is not remembered what ordered the 13 groups (brow last for gclet=''A'')
', 0, 21, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ANCLINS             ', N'PRK1ANCLIN', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTLEM             ', N'PRK1CNSTL ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTPREPORT         ', N'PRK1CNSTR ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTPREPORT2        ', N'PRK1CNSTR2', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CODES               ', N'PRK1CODES ', N'select * from codes order by COLNAM,valord,CODE into dbf tempdbf1', NULL, NULL, 9, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CORRESP             ', N'PRK1CORSP ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DBFCOLS             ', N'PRK1DBFC  ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DEPHDPAIRS          ', N'PRK1DEPHD ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EPAGE               ', N'PRK1EPAGE ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMCORD_CHANG      ', N'PRK1GCCH  ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMSOURC_OVER      ', N'PRK1GCOV  ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMTAGGNTNUM       ', N'PRK1GCNUM ', NULL, NULL, 2, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'HIERPAIR            ', N'PRK1HIERP ', NULL, NULL, 5, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'INHERITCOL          ', N'PRK1INHER ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEEDY               ', N'PRK1LEED  ', N'SELECT a.* FROM leedy a,bkchapvers b,bkchap c WHERE a.bkchapvers=b.bkchapvers AND b.bkchap=c.bkchap ORDER BY c.bk,b.bkchapvers,a.leedy_issu into dbf tempdbf1
', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEMMA_ALIAS         ', N'PRK1LEMAL ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LOGOSOT             ', N'PRK1LOGOST', N'SELECT a.* FROM logosot a left outer join bkchapvers b on a.bkchapvers=b.bkchapvers left outer join bkchap c on b.bkchap=c.bkchap ORDER BY c.bk,b.bkchapvers,a.descrip into dbf tempdbf1', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXREPDTRM           ', N'PRK1LXREPD', N'SELECT * FROM lxrepdtrm ORDER BY lemma,repset INTO dbf tempdbf1', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NOTES               ', N'PRK1NOTES ', N'SELECT n.* FROM notes n,bkchapvers b,bkchap c WHERE n.bkchapvers=b.bkchapvers AND n.bkchapvers=b.bkchapvers AND b.bkchap=c.bkchap ORDER BY c.bk,b.bkchapvers,n.ndescr into dbf tempdbf1

', NULL, 0, 21, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OTO_OC              ', N'PRK1OTO   ', N'SELECT a.* FROM oto_oc a,bkchapvers b,bkchap c WHERE a.bkchapvers=b.bkchapvers AND b.bkchap=c.bkchap ORDER BY c.bk,b.bkchapvers,a.otofunc into dbf tempdbf1
', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RDT                 ', N'PRK1RDT   ', NULL, NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REDEFINES           ', N'PRK1DEDEF ', NULL, NULL, 2, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPORTCNSTNUM       ', N'PRK1RCNST ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STRUCBLOC           ', N'PRK1SBLOC ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBSYSTFCOLNAM      ', N'PRK1SBFC  ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCFCOLGRAMTAG      ', N'PRK1TOCGT ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCPAIR             ', N'PRK1TOCPR ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCPATH             ', N'PRK1TOCPTH', NULL, NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OTHERELS            ', N'PRK1TRANSV', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'USCATTR5_SYNOPSIS   ', N'PRK1SYNOPS', N'SELECT u.* FROM USCATTR5_SYNOPSIS u LEFT OUTER JOIN dhcfunc d ON u.dhcfunc=d.dhcfunc ORDER BY d.roword INTO dbf tempdbf1', NULL, 0, 10, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'WSTAT5              ', N'PRK1WS5   ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'JUSTREAS_XREF       ', N'PRK1JUST  ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CODPOLSQLNUM        ', N'PRK1CPOLSQ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DUALFKEYM           ', N'PRK12FK   ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ILLUSTRATIONS       ', N'PRK1ILLUS ', N'SELECT a.* FROM illustrations a,bkchapvers b,bkchap c WHERE a.bkchapvers=b.bkchapvers AND b.bkchap=c.bkchap ORDER BY c.bk,b.bkchapvers into dbf tempdbf1
', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CONSTPGNTNUM        ', N'PRK1CONST ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'COMPLEMENTARY       ', N'PRK1COMPL ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LARG_ALTJUST        ', N'PRK1LALTJ ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MJSTRUCTYP_LXCLASS  ', N'PRK1MJSP  ', N'SELECT distinct lxclass,CHRTRAN(lxclass,''VPA '',''1234'') as roword from mjstructyp_lxclass into cursor temp1
SELECT a.* FROM mjstructyp_lxclass a INNER JOIN acdfunc b on a.acdfunc=b.acdfunc INNER JOIN temp1 l on a.lxclass=l.lxclass ORDER BY b.roword,l.roword into dbf tempdbf1', NULL, 0, 22, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PRESAORDIFS         ', N'PRK1PADS  ', N'SELECT *,sslemma=mslemma as sslemml FROM presaordifs INTO CURSOR temp1
SELECT a.* FROM presaordifs a,presaordif b,temp1 c WHERE a.presaordif=b.presaordif and a.mslemma=c.mslemma and a.mslemma3=c.mslemma3 ORDER BY b.roword,a.sslemma,c.sslemml desc,a.mslemma,a.mslemma3 INTO dbf tempdbf1
', NULL, 0, 21, 4, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ATTRLABEL           ', N'PRK1ALABEL', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ORGANIZ2            ', N'PRK1ORGNZ2', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ORGANIZHIER         ', N'PRK1ORGNZH', NULL, NULL, 3, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TIDHIER             ', N'PRK1TID   ', NULL, NULL, 3, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTHIER            ', N'PRK1CNSTRH', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTPART5           ', N'PRK1CNST5 ', N'SELECT a.* FROM cnstpart5 a,gnt g WHERE a.gntnum=g.gntnum ORDER BY a.cnstnum,a.cnstgrp,g.gntnum2 into dbf tempdbf1', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTROW_CNSTNUM     ', N'PRK1CNSTRO', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TVPPART             ', N'ROWORD    ', N'SELECT a.* FROM tvppart a,tens t WHERE a.tens=t.tens ORDER BY t.roword,a.voic into dbf tempdbf1
', NULL, 0, 8, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ACCTYPS             ', N'ROWORD    ', NULL, NULL, NULL, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ANCPIVOT            ', N'ROWORD    ', NULL, N'Roword gives the order of the most frequent pivots in the ancestral sublines.', NULL, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BKCHAPVERS          ', N'PRK1BCV   ', N'SELECT a.* FROM bkchap b,bkchapvers a WHERE a.bkchap=b.bkchap ORDER BY b.bk,a.bkchapvers INTO dbf tempdbf1', NULL, NULL, 21, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STDM                ', N'ROWORD    ', NULL, NULL, NULL, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EXAPPROVED          ', N'PRK1EXAP  ', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CORREL_3VERB_CLASSIF', N'PRK1C3VC  ', N'SELECT a.* FROM correl_3verb_classif a,msvstemiw b,presaordif c,mscjug d WHERE a.msvstemiw=b.msvstemiw AND a.presaordif=c.presaordif AND a.mscjug=d.mscjug ORDER BY b.roword,c.roword,d.roword into dbf tempdbf1', NULL, NULL, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ABBREV              ', N'ROWORD3   ', N'SELECT *,UPPER(abbrev) as uabbrev FROM abbrev INTO CURSOR temp1
SELECT a.* FROM abbrev a,temp1 b WHERE a.abbrev=b.abbrev ORDER BY b.uabbrev INTO dbf tempdbf1', NULL, 0, 21, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ARTIC               ', N'ARTIC     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ASMPOS              ', N'ASMPOS    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ATTRSCALE           ', N'ATTRSCALE ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BKCHAP              ', N'ROWORD3   ', N'sele * from bkchap order by bk,bkchap into dbf tempdbf1', NULL, 0, 21, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BTYPE               ', N'BTYPE     ', NULL, NULL, 0, 11, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CASEDERNUM          ', N'CASEDERNUM', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CCFCC               ', N'CC        ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CCNEXT              ', N'CC        ', NULL, NULL, 0, 23, 1, N'v', False);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTMAST            ', N'CNSTNUM   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTRULES           ', N'CNSTRULE  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTTRIGGR          ', N'CNSTTRIGGR', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNT                 ', N'INTOFIL   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CODPOLOUTLIN        ', N'CORD      ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'COLNAM              ', N'COLNAM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ELJUST              ', N'ROWORD    ', NULL, NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EREL                ', N'ROWORD    ', N'SELECT a.* FROM erel a,srcclass b WHERE a.anaclass=b.srcclass ORDER BY a.stage,b.roword,a.PCTinGCVER desc INTO dbf tempdbf1', NULL, 0, 12, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EXRUL               ', N'EXRUL     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FILNAM              ', N'FILNAM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FOXPROGREEKKEY      ', N'ASCIINUM  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GC2                 ', N'WDPUNCNUMO', NULL, NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GNT                 ', N'RN        ', NULL, N'Although RN and GNTNUM3 are both 1-col UKs for GNT.DBF and GNTNUM is also the primary UK,
	gnt.dbf does not have any natural order and never had a physical order beyond gntnum=200000
	because rows are often added for ellipsis and also sometimes deleted
	and these are just added at the end
	and reordering the huge table everytime this happens seems excessive.
And creating a rowordx is beyond the limits of any such roword.
Nevertheless, in the interest of systematic policy on physical order, I will choose gnt.rn 
	with the understanding that the roword reorder process is not excessively long.
	', 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'INFL                ', N'MWORD     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'IS                  ', N'IS        ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'KERNELS             ', N'KGNTNUM   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEXART              ', N'ROWORD    ', N'SELECT a.* FROM lexart a,mart b WHERE a.lexart=b.mart ORDER BY b.roword INTO dbf tempdbf1', NULL, 0, 22, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LOGOSNAERR          ', N'GNTNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXDTRMTYP           ', N'LXDTRMTYP ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MART                ', N'ROWORD    ', NULL, NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MEMOS               ', N'MEMONUM   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NEGMORUL            ', N'NEGMORUL  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OUTLAB              ', N'OUTLAB    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OUTLEV              ', N'OUTLEVUK  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PAIRNUM             ', N'PAIRNUM   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PARS7               ', N'PARSORD   ', NULL, N'pars7.dbf was ordered very carefully in a physical row order that I had worked hard at (but did not have a roword).
However, there was no way to reproduce it by SQL and attributes, and I do not think it was really better than PARSORD, which is by parsclass.
So I abandoned the traditional order in the roword project Jun18 and put it in parsord order.
', 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PARTTYP             ', N'PARTTYP   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PERIOD              ', N'PERIOD    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PHRAS2              ', N'PHRAS2    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'COMPARSUP           ', N'COMPARSUP ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PREDTYP             ', N'FTHRUORD  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PRG                 ', N'PRG       ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PROJECTS            ', N'PROJNUM   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PTCMLEXEME          ', N'PTCMLEMMA ', NULL, N'Note that originally ptcmlexeme was in ptcmlemma order within ptcmslemma (to keep the morphological simplex family together).
But in the roword project Jun18 it was noted that there was no roword5 in ptcmlexeme to indicate that secret order, because mere ptcmlemma was UK of the table (produced by morphchain.prg). This could have been fixed for roword.dbf by adding roword5 to ptcmlexeme. However, the original order ptcmslemma,ptcmlemma was a compromise anyway. So the real, desirable order was put in view.dbf and the compromise order ptcmslemma-ptcmlemma, was abandoned altoghether and the autogeneration order in morphchain was changed to simple ptcmlemma, the UK anyway.
', 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RCASE               ', N'RCASE     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REFNAM              ', N'ROWORD3   ', N'sele * from refnam order by lemma,dphrase into dbf tempdbf1', NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPDATES            ', N'PRK1REPD  ', N'SELECT * FROM repdates ORDER BY repdat,gntnum INTO dbf tempdbf1', N'Even though the date is not part of the UK, the file is put in cmpl1stdat order first before gntnum because that is the way syntxsql1.prg adds rows to the table.
', 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPRESOL            ', N'REPRESOL  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REP_DECISION_TREE   ', N'RDTID     ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RULES               ', N'RULENUM   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SCLAUSTYP           ', N'SCLAUSTYP ', NULL, NULL, 0, 22, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SEMFUNC             ', N'SEMFUNC   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SENP                ', N'SENP      ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SGAPJUST            ', N'ROWORD    ', N'SELECT * FROM sgapjust ORDER BY sctrtyp,cnt desc into dbf tempdbf1
', NULL, 0, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SOURCE              ', N'SOURCE    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STRUCSTATS          ', N'GNTNUM2   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'STUDIES             ', N'STUDYNUM  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SYNTXOVERVW         ', N'OVERNUM   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SYNTXSQL            ', N'SQLNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UNIT                ', N'UNIT      ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UTF8INDX            ', N'UTF8FILNAM', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VERBTYP             ', N'LEMMA     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VOIC                ', N'VOIC      ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'WELLKNOWNWORDS      ', N'GNTNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'WSTRACK             ', N'GNTNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NAMESEARCH          ', N'NAMEKEY   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPSET              ', N'REPSET    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PREDTYP2            ', N'PREDTYP2  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ACCRUL              ', N'ACCRUL    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NUACIRREG           ', N'NUACIRREG ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'NUACC_CLITIRREG     ', N'GNTNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TYP                 ', N'TYP       ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DIACRIT6            ', N'DIACRIT6  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCDIM1             ', N'TOCDIM1   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEMMA               ', N'LEMMA     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'POSTCOMP            ', N'POSTCOMP  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CALLSET             ', N'CALLSET   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DREL                ', N'DREL      ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SCTPATTERN          ', N'SCTPATTERN', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LOTYP               ', N'LOTYP     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CLS                 ', N'CLS       ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TRUNK               ', N'TRUNK     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXSUFFIX            ', N'LXSUFFIX  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SLXPREFIX           ', N'SLXPREFIX ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TERMIN              ', N'TERMIN    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEMMAID             ', N'LEMMAID   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ROOT                ', N'ROOT      ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'POSITIVE            ', N'POSITIVE  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTPART            ', N'CNSTPART  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEMMA1              ', N'LEMMA1    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GNTSTRU             ', N'COLORD    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REFID               ', N'REFID     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VVPALIAS            ', N'VVPALIAS  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GCLET               ', N'GCLET     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ISUBPOS             ', N'ISUBPOS   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FGACC               ', N'FGACC     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCFCOLSQL          ', N'COLNAM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCSTAT             ', N'CURMODE   ', NULL, NULL, 0, 23, 1, N'v', False);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCFIND             ', N'TOCFIND   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMTAG             ', N'GRAMTAG   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TMPFILNAM           ', N'TMPFILNAM ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCMENU             ', N'TOCMENUNUM', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GRAMTAG_ATTRIB      ', N'COLNAM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'GNTROWSOURCE        ', N'COLNAM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SECT                ', N'SECT      ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBSYST             ', N'SUBSYST   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PARS71              ', N'ROWORD3   ', N'SELECT a.* FROM pars71 a LEFT OUTER JOIN tens t ON a.tens=t.tens left OUTER JOIN mood m ON a.mood=m.mood left OUTER JOIN gend g ON a.gend=g.gend left OUTER JOIN case c on a.case=c.case ORDER BY t.roword,a.voic,m.roword,a.pers,a.numb desc,g.roword,c.roword INTO dbf tempdbf1', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FKEY1COL            ', N'FKEY1COL  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ACCLEMMAS           ', N'MWORD     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ISCOMPON            ', N'ISCOMPON  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'JUSTTYP             ', N'JUSTTYP   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'JUSTREAS            ', N'JUSTREAS  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DISC                ', N'DISCNUM   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DISCSTRUHD          ', N'DISCSTRUHD', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSCJUGPPRT          ', N'ROWORD3   ', N'SELECT a.* FROM mscjugpprt a,mscjug m,cjug c WHERE a.mscjug=m.mscjug AND a.cjug=c.cjug ORDER BY m.roword,c.ppart INTO dbf tempdbf1', NULL, 0, 14, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSTWORD             ', N'MSTWORD   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBFILNUM           ', N'SUBFILNUM ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SPREP               ', N'SPREP     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LXPREFIX            ', N'LXPREFIX  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PREFIX              ', N'PREFIX    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ANCLIN              ', N'ANCLIN    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MOODJUST            ', N'MOODJUST  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CONST               ', N'CONST     ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CONSTTYPP           ', N'CONSTTYPP ', NULL, N'Even though consttypp.dbf already has a 1-col basic UK, prk1constp is added to indicate the physical order.
Normally this physical order would be recorded in roword (since the file only has 19 rows).
However tables with colnam=ROWORDx have roword.uknum=0.
The line between PRK1 and ROWORD is defined but somewhat tricky occasionally.
Usually it is merely that PRK1 has no other basic 1-col UK but ROWORD does have such a basic uk.

', 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EAN                 ', N'ROWORD    ', N'SELECT * FROM ean ORDER BY mood,claustyp,lemma,gntnum INTO dbf tempdbf1', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CCONSTP             ', N'CCONSTP   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'IMARKERXR           ', N'IMARKERXR ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'QMARKIMARKER        ', N'MGNTNUM   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'QMARKXR             ', N'QMARKXR   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBORDMOOD          ', N'LEMMA     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'QMARK               ', N'QMARK     ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBORDMOODEXCEP     ', N'ROWORD    ', N'SELECT * FROM subordmoodexcep ORDER BY lemma,gntnum INTO dbf tempdbf1', NULL, 0, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CONSTTYP            ', N'CONSTTYP  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'IMARKER             ', N'IMARKER   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CODPOL              ', N'CODPOLNUM ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PPVSTEM             ', N'PPVSTEM   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SROOTNUM            ', N'SROOTNUM  ', N'SELECT * FROM srootnum ORDER BY root1,root,sslemma,ssart INTO dbf tempdbf1', NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'EXREPDERIV          ', N'GNTNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ORGANIZ             ', N'TOPICNUM  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TENSMOODS           ', N'TENSMOODS ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TENSES              ', N'TENSES    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MJPOTE              ', N'GNTNUM    ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OSRC                ', N'OSRC      ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OOPATH              ', N'OOPATHNUM ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'OPENOFFICE_FILES    ', N'OOFILNUM  ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CODPOLHIER          ', N'CODPOLNUM2', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SQLTYP              ', N'SQLTYP    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SQLTYP2             ', N'SQLTYP2   ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RTREE               ', N'RTREENUM  ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'RTREEHIER           ', N'PRK1RTREE ', NULL, NULL, 2, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ORGANIZOUTLIN       ', N'OONUM     ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TERMOUTLIN          ', N'ORDFACTOR ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTROWS            ', N'CNSTROW   ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SCR                 ', N'SCRNUM    ', NULL, NULL, 0, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BOOK                ', N'BK        ', NULL, NULL, NULL, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DRGOALS             ', N'GOALNUM   ', NULL, NULL, NULL, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DTERM               ', N'DTID      ', NULL, N'dtid is a completely arbitrary historical non-dense numeric UK
It is left in this delapidated state 8Jun18 because the table still needs a uk (and it is a FK) it is slated for elinination anyway.
', NULL, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'WSTAT               ', N'WSTATNUM  ', NULL, NULL, NULL, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TERM                ', N'ROWORD3   ', N'SELECT term,UPPER(term) as uterm FROM term INTO CURSOR temp1
SELECT a.* FROM term a,temp1 b WHERE a.term=b.term ORDER BY b.uterm INTO dbf tempdbf1', NULL, NULL, 21, 1, N'p', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'TOCOUTLIN           ', N'ROWORD3   ', NULL, NULL, NULL, 21, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UTF8                ', N'UTF8      ', NULL, NULL, NULL, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UTF8M               ', N'UTF8M     ', NULL, NULL, NULL, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UTF8P               ', N'UTF8P     ', NULL, NULL, NULL, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VVEMPTY             ', N'FCOLNUM   ', NULL, NULL, NULL, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ORGANIZN            ', N'PRK1ORGNZN', NULL, NULL, 1, 22, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MAINTUK1            ', N'UK1COLNAM ', NULL, NULL, 0, 23, 1, N'v', NULL);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'ASCTYP              ', N'UK1ASCTYP ', N'SELECT a.* FROM asctyp a INNER JOIN acfpair a2 on a.acfpair=a2.acfpair LEFT OUTER JOIN asmtyppos a3 ON a.asmtyppos=a3.asmtyppos ORDER BY a2.roword,a3.roword INTO dbf tempdbf1', NULL, NULL, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'AUGTRUNK            ', N'UK1AUGT   ', N'sele * from augtrunk order by ppmlemma,ppart,trunk,aug,aug1,aug2,augexcep,secaug,trunkexcep,mlemma,mart into dbf tempdbf1', NULL, NULL, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BACKS               ', N'UK1BACKS  ', NULL, NULL, 1, 11, 2, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BACK_SUBDECL3G      ', N'UK1BAKDECL', N'SELECT a.* FROM back_subdecl3g a,subdecl3gn s,backs b,case c,class cl WHERE a.class=cl.class AND a.case=c.case AND a.btype=b.btype AND a.backdomain=b.backdomain AND a.subdecl3g=s.subdecl3g AND a.gend=s.gend ORDER BY s.roword,a.numb desc,c.roword,b.uk1backs,cl.roword INTO dbf tempdbf1', NULL, NULL, 11, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'BTYPESUBDECL3G      ', N'UK1BTYPDCL', NULL, NULL, 1, 11, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CHIEFPP             ', N'UK1CHPP   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CJUG_TERMIN         ', N'UK1CJUGT  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'CNSTPMAST           ', N'UK1CNSTP  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPHFUNCDERIV3      ', N'UK1DERIV3 ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DIACRIT_XREF        ', N'UK1DIAC   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DUALFKEY            ', N'UK1DUALFK ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'DUALUK              ', N'UK1DUALUK ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'HLEMREPSEM          ', N'UK1HLRS   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEXEME              ', N'UK1LEX    ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEXEMEV             ', N'UK1LEXV   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEMGOV_OPCASE       ', N'UK1LGOVOP ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'LEMREPSEM           ', N'UK1LRS    ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MLEXEME             ', N'UK1MLEX   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSCJUG_TERMIN       ', N'UK1MSCJUGT', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSLXDECL_MLXDECL    ', N'UK1MSLXMLX', NULL, NULL, 1, 11, 4, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'MSMPL               ', N'UK1MSMPL  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PARSEDINFL          ', N'UK1PI     ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PREDPOS_LEM_ADJTYP  ', N'UK1PPLA   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PPSMPL              ', N'UK1PPSMPL ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PPMLEXEME           ', N'UK1PPSUB  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PREFIXES            ', N'UK1PREFX  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'PTCSMPL             ', N'UK1PTCSMPL', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPORTCC            ', N'UK1REPCC  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'REPSEMFUNC          ', N'UK1REPSEM ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SSMPL               ', N'UK1SSMPL  ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'SUBDECL_TERMIN      ', N'UK1SUBDT  ', N'SELECT a.* FROM subdecl_termin a,subdecl s,case c WHERE a.subdecl=s.subdecl AND a.case=c.case ORDER BY s.roword,a.numb desc,c.roword INTO dbf tempdbf1', NULL, NULL, 11, 3, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UK                  ', N'UK1UK     ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'UKCOLNAM            ', N'UK1UKCOLN ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'FCOLNAM             ', N'FCOLNUM   ', NULL, NULL, 1, 23, 1, N'v', True);

INSERT INTO [roword] ([FILNAM], [COLNAM], [COMMENT], [COMMENT2], [UKNUM], [ROCHAIN], [ROLINK], [DISTRIBTYP], [DENS]) VALUES (N'VIEW                ', N'VIEWID    ', NULL, NULL, 1, 23, 1, N'v', True);

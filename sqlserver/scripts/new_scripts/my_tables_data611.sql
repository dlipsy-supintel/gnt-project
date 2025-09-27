INSERT INTO [mv2neg] ([MV2NEG], [DESCR], [COMMENT], [REGENSQL], [MV2NEGORD], [SQLNUM]) VALUES (N'I', N'negptr is elliptical mvptr in another isn because real mvptr is IFRAG nonverb.  ', N'This is a sufficient condition.
If the negative does not have a matrix verb (mvptr points to a non-verb) because it is in an independent fragment (phras2=IFRAG)
	then if it does have a negptr, that negptr must necessarily point to an (eliptical) verb from a different isn.
(This is the second reason why negptr<>mvptr and the row must be in negjust).



****************
MOROVER cnstnum=12 (report=MOROV on MONON) (OU MONON DE ALLA KAI) is an IFRAG isn with a  negative that has hdptr.lxclass<>V and in fact mvptr.lxclass<>V.
So instead, the negptr points to the finite verb of the conjunct independent clause.
It is the exceptionally exceptional OTHER REASON for negjust5.dbf besides the 2nd mvptr.


A second exception (negmorul) of negjust=I
NEGJUST=I is an exception to another rule that negjust5.dbf (negptr<>mvptr) must  not have a fixed cnstpmast.negmorul=MO.
sele c.cnstnum,c.cnstpart,c.negmorul,a.gntnum,a.negmo from negjust5 a,cnstpart5 b,cnstpmast c where a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart AND c.negmorul$''MO'' into cursor temp1

Note that there may be other negatives with mvptr=IFRAG, but their negptr=0, not elliptical inanother ISN.

', N'SELECT b.phras2,a.* from gnt a,gnt b WHERE a.negptr>0 AND a.mvptr=b.gntnum AND b.lxclass<>''V'' INTO CURSOR tempout', 5, NULL);

INSERT INTO [mv2neg] ([MV2NEG], [DESCR], [COMMENT], [REGENSQL], [MV2NEGORD], [SQLNUM]) VALUES (N'i', N'NEG immiately before finite 2nd mvptr                                           ', N'This is a sufficient condition.
If 
	1. the negative has a verbid matrix verb
	2. but immediately precedes the control verb (which is usually but not always finite) of the verbid
		then negptr points to the control verb, not the matrix verb.
There are several reasons why the control verb would not be the matrix verb. NEC is one. (This is not arbitrary, it is necessary). Another reason is that the negative might be substantival and coding policy is for the dependents of some verb-verbid constructions to depend on the verbid rather than the control verb. Basically the policy is that all dependents of the verb-verbid pair depend on the verbid except the subject and the particular negative.

see sqlnum=825 (and sqlnum=819)
', N'sele c.* from gnt a,gnt b,gnt c where a.gntnum=b.mvptr AND b.gntnum=c.mvptr AND c.negptr>0 AND b.class<>''f'' AND a.class=''f'' AND a.gntnum2=c.gntnum2+1 into cursor tempout', 3, NULL);

INSERT INTO [mv2neg] ([MV2NEG], [DESCR], [COMMENT], [REGENSQL], [MV2NEGORD], [SQLNUM]) VALUES (N'S', N'NEC_has_participle_hdwd_dfunc=SJ                                                ', N'This is a sufficient condition. 
If the negative has a matrix verb that is a substantival or adjectival participle and the participle''s head is its matrix verb,
	then the negptr points to the matrix/control verb of the participle.
See syntxsql.sqlnum=812 and 826
', N'sele c.gntnum,c.negptr,c.negmo,a.mood,b.mood,d.cnstnum,e.negmorul,c.report from gnt a,gnt b,gnt c,cnstpart5 d,cnstpmast e where c.report=''NEC'' AND b.gntnum=c.mvptr AND b.class$''p'' AND b.dfunc$''JS'' AND a.gntnum=b.hdptr AND a.lxclass=''V'' AND c.gntnum=d.gntnum AND d.cnstnum=e.cnstnum AND d.cnstpart=e.cnstpart AND NOT e.negmorul$''OM'' into cursor tempout', 4, NULL);

INSERT INTO [mv2neg] ([MV2NEG], [DESCR], [COMMENT], [REGENSQL], [MV2NEGORD], [SQLNUM]) VALUES (N'K', N'neg conjunctions/conjuncts in isn all need same negptr, even in diff kaigrp     ', N'This is a sufficient condition of a complex kind, depending on negptr<>mvptr in the row.

All negative conjunctions and conjuncts of a isn must have the same negmo and negptr (sqlnum=829), whether in the same kaigrp or different.
(A psychological rule on linguistic simplification rather than a strict grammatical necessity)
These all happen to be OUTE.
The specific is that some of the conjuncts are verbal and some nonverbal. So naturally if the negative conjunction of the nonverbal conjuncts have the normal negptr=mvptr, then the negative conjunction of the verbal conjunct must have negptr=2nd mvptr in order to comply with the requirement that they both need the same negptr. It is inescapable. This sql assumes that sqlnum=829 has already been enforced and caused the discrepency of negptr=1st and 2nd mvptr among the members and conjunctions of kaigrp. It is merely detecting it, not assuming a coder choice.

Note that it seems improper to involve negptr in the where-clause of the sql when constructing the test conditions for identifying the population of words that meet the conditions. It seems circular to use the EXISTING CODED negptr<>mvptr condition to determine the negjust5 set that SHOULD HAVE the negptr<>mvptr. Well, negjust=K is not actually doing the original determination of a 2nd mvptr set, as the other negjust.regensql do. Instead it is identifying the REASON that a certain set of them was already forced into being. (It might not be the only reason.) So while negjust=K is not an independent test, it is a legimate identification of the REASON for inclusion in NEGJUST (i.e. for negptr<>mvptr).

', N'SELECT DISTINCT a.gntnum,a.negmo,b.negmo from gnt a,gnt b WHERE a.kaigrp*a.negptr>0 AND b.kaigrp*b.negptr>0 AND a.isn=b.isn AND b.negptr=b.mvptr AND a.negptr<>a.mvptr INTO CURSOR tempout', 6, NULL);

INSERT INTO [mv2neg] ([MV2NEG], [DESCR], [COMMENT], [REGENSQL], [MV2NEGORD], [SQLNUM]) VALUES (N'x', N'negative of infinitival subject of EXESTIN has negptr pointing to EXESTIN,2nd mv', N'This is an optional condition, not a sufficient one.
Negatives that meet this condition may point the negptr to the 1st mvptr or the 2nd mvptr.

The negative of an infinitival subject MAY modify the infinitive or the matrix verb of the infinitive.
(Not to do it is lawful. It is not lawful to do it.)
(For no one to do it is lawful. It is not lawful for anyone to do it.)
For the particle OU/MJ, the control verb option requires the particle to immediately precede the control verb.
But for OUDENA this is not usually desirable.
This condition is not like the preceding ones, which provided a necessary condition. This condition is merely sufficient.
It is a speaker option.
Consider the following set where both possibilities occur.
SELECT v.word,IIF(a.negptr=a.mvptr,1,2),IIF(v.mood=''I'',''O'',''M'') as negmo2,IIF(b.mood=''I'',''O'',''M'') as negmo1,a.negmo,IIF(a.gntnum2+1=v.gntnum2,''I'',''N'') as b4v,a.* from gnt a,gnt b,gnt v WHERE a.negptr>0 AND b.class=''n'' AND b.report=''SUBJ'' AND a.mvptr=b.gntnum AND v.gntnum=b.hdptr AND NOT a.gntnum in (sele d.gntnum FROM cnstpart5 d,cnstpmast e WHERE d.cnstnum=e.cnstnum AND d.cnstpart=e.cnstpart AND e.negmorul$''MO'') INTO CURSOR tempout


SELECT a.gntnum2,v.gntnum2,a.* from gnt a,gnt v WHERE a.mvptr=v.gntnum AND a.gntnum2>v.gntnum2 AND LEFT(a.lemma,6)$''OUDEIS ,MJDEIS '' AND a.report<>''SUBJ'' AND NOT EMPTY(a.report) and NOT a.period in (sele b.period FROM gnt b WHERE b.negmo>'' '' AND b.class=''T'')

Note that probably sufficient additional conditions could be piled on to restrict it to a necessary condition. (for example the control verb EXISTIN).
However this method is illegitimate (gerrymandering) if it has few hits because it is just adventitious to the limited sample and not actually representative of the population. Also note that currently (8Sep10) it only applies to an elliptically supplied word (OUDENA) and so is a rule not applying to the actual NT, yet, but it will.
Since the contition is only a sufficient condition and not a necessary one, the sql is "contaminated" by using negptr in the where clause. This would be circular for a necessary condition, but is not for a sufficient one.



This particular justification is complex.
1. it now (8Sep10) only applies to an elliptical OUDENA (but I believe it will apply to more)
2. I first considered restricting it it is probably gerrymandered because it s


SELECT c.* from gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND b.class=''n'' AND b.report=''SUBJ'' AND a.lemma=''EXESTIN    '' AND b.gntnum=c.mvptr AND c.negptr>0 AND c.negptr=b.mvptr AND NOT c.gntnum in (sele d.gntnum FROM cnstpart5 d,cnstpmast e WHERE d.cnstnum=e.cnstnum AND d.cnstpart=e.cnstpart AND e.negmorul$''OM'') into cursor temp1
INDEX ON gntnum TAG gntnum
SELECT negjust5
SET RELATION TO gntnum INTO temp1
BROWSE LAST FOR temp1.gntnum>0

see syntxsql=830 for the constraint for negjust=x
', N'SELECT v.word,IIF(a.negptr=a.mvptr,1,2),IIF(v.mood=''I'',''O'',''M'') as negmo2,IIF(b.mood=''I'',''O'',''M'') as negmo1,a.negmo,IIF(a.gntnum2+1=v.gntnum2,''I'',''N'') as b4v,a.* from gnt a,gnt b,gnt v WHERE a.negptr>0 AND b.class=''n'' AND b.report=''SUBJ'' AND a.mvptr=b.gntnum AND v.gntnum=b.hdptr AND NOT a.gntnum in (sele d.gntnum FROM cnstpart5 d,cnstpmast e WHERE d.cnstnum=e.cnstnum AND d.cnstpart=e.cnstpart AND e.negmorul$''MO'') AND a.negptr=b.mvptr INTO CURSOR tempout', 7, NULL);

INSERT INTO [mv2neg] ([MV2NEG], [DESCR], [COMMENT], [REGENSQL], [MV2NEGORD], [SQLNUM]) VALUES (N'P', N'periphrastic infinitive (report=PERIF/PERFN)                                    ', NULL, N'sele c.* from gnt a,gnt b,mv2neg5 c where a.gntnum=c.gntnum AND a.negptr=b.gntnum AND NOT a.negmo+b.mood$''OI,MS,MO,MM,MP,MN'' into cursor temp1', 2, 0);

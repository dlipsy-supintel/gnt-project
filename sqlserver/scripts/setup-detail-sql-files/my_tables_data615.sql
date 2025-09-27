INSERT INTO [negmorul] ([NEGMORUL], [SQLNUM], [DESCR], [COMMENT]) VALUES (N'1', 783, N'negmo=O if mood cue verb (negptr) mood=I. negmo=M if mood cue verb mood<>I.     ', N'Negmorul=1 indicates that the negative mood matches the mood of the negative mood cue verb (negrel.neghd for negreltyp$123)

Note that if the construction part in conspmast has negmorul=1, that rule can be invalidated in 783 if it is overridden by a construction part with negmo rule MOX.
26Mar20 No fixed/absolute negmorul=OM can ever be overriden by anything. Negmorul=1 can be overridden by OMX, and negmorul=X is optional, but negmorul=OM are neither optional nor overridable.
out of date SELECT negmorul,COUNT(*),ROUND(COUNT(*)/12.07,0) FROM negrel WHERE negreltyp$''123'' GROUP BY negmorul
negmorul
1	86% general rule (sqlnum=783)
M	8% absolute rule (sqlnum=778)
O	5% absolute rule (sqlnum=778)
X	2% optional override to negmorul=1

SELECT a.* from gnt a WHERE a.negmo>'' '' AND a.periodcmpl=1
1056 negatives in completed sentences.
SELECT a.* from gnt a,cnstpart5 b,cnstpmast c WHERE a.negmo>'' '' AND a.periodcmpl=1;
	AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart
*1056 have 1335 occurrences in cnstpart5.

SELECT DISTINCT a.gntnum from gnt a,cnstpart5 b,cnstpmast c WHERE a.negmo>'' '' AND a.periodcmpl=1;
	AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart AND c.negallsom=''A''
*only 1047 of the 1056 negatives occure in a construction that requires some part to be always negative.

SELECT a.gntnum,MIN(c.negmorul),MAX(c.negmorul) from gnt a,cnstpart5 b,cnstpmast c WHERE a.negmo>'' '' AND a.periodcmpl=1;
	AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart;
	group by a.gntnum having count(distinct c.negmorul)>1
*126 (12% of the negative words have both negmorul=1 and negmorul=MOF, which take precedence)

SELECT a.gntnum,MIN(c.negmorul),MAX(c.negmorul) from gnt a,cnstpart5 b,cnstpmast c WHERE a.negmo>'' '' AND a.periodcmpl=1;
	AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart;
	group by a.gntnum having count(distinct c.negmorul)>2
*only one of the 126 has three different negative mood rules: 
RV 7:16 where construction 100 has rule 1 (which is overridden) and constructions 60 and 73 have rules M and F, which both require negmo=O, and do not clash.


SELECT a.gntnum,MIN(c.negmorul),MAX(c.negmorul) from gnt a,cnstpart5 b,cnstpmast c WHERE a.negmo>'' '' AND a.periodcmpl=1;
	AND a.gntnum=b.gntnum AND b.cnstnum=c.cnstnum AND b.cnstpart=c.cnstpart AND c.negallsom=''A'';
	group by a.gntnum having count(distinct c.negmorul)>1
*62. note that only 62 all-negative construction parts (negallsom=A), or 6% of negatives, have an MOF override on rule 1.

**Although the dual rule and the override (at 12%) is conceptually necessary for completeness, it needs to be put into its tiny perspective.
**conclusion: 6 of the negmorul=1 exceptions are explained by the dual negmorul override, but 14 of them are explained by the intent of the writer to violate the general rule for legitimate reasons.

*here is a list of all negative words with dual negmorul:
sele d.negmorul,f.negmorul,count(*),min(b.gntnum),max(b.gntnum) ;
	from gnt b,cnstpart5 c,cnstpmast d,cnstpart5 e,cnstpmast f ;	
	where b.gntnum=c.gntnum ;
	AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart ;
	AND b.gntnum=e.gntnum ;
	AND e.cnstnum=f.cnstnum AND e.cnstpart=f.cnstpart ;
	AND d.negmorul>'' '' and d.negmorul<f.negmorul;
	group by d.negmorul,f.negmorul
These are the dual negmoruls and their frequencies
1F 137
1M	18
1O	12
FO	1
Running sqlnum=783 with and without the override shows that the exceptions to negmorul=1 are reduced from 20 to 14 by adding the override. 
So only 20 of the potential 167 conflicts are actual conflicts, because both of the negmorul happen to require the same negmo 85% of the time.
And of those 20 conflicts, only 6 of them are explained away by the dual negmorul precedence, and 14 are due the the two exrul="H('', factual and supplemental, 
	because the negative mood rule was not absolute anyway, even in the construction parts that normally expect it.
	
	
	******how are the applicable negative mood rules rules distributed per negative word, resolving the duals in favor of negmorul=MOF over negmorul=1?
	sele d.negmorul,count(*);
	from gnt b,cnstpart5 c,cnstpmast d;	
	where b.gntnum=c.gntnum ;
	AND c.cnstnum=d.cnstnum AND c.cnstpart=d.cnstpart ;
	AND d.negmorul>'' '' and periodcmpl=1 and b.negmo>'' '';
	group by d.negmorul
1 850 (but remove the 126, so 724)	69%-
2 6			1%-
F 104		10%-
M 143		14%-
O 80		8%-

*how "general" is negative mood rule 1 ?
answer: it is a  98% rule in the 70% of negatives construction parts where it applies.
	(only 14 intentional actual exceptions, exapproved.exrul, to 724 construction parts where it applies effectively).
');

INSERT INTO [negmorul] ([NEGMORUL], [SQLNUM], [DESCR], [COMMENT]) VALUES (N'M', 778, N'invariant negmo=M always for this construction part regardless of mood cue verb ', NULL);

INSERT INTO [negmorul] ([NEGMORUL], [SQLNUM], [DESCR], [COMMENT]) VALUES (N'O', 778, N'invariant negmo=O always for this construction part regardless of mood cue verb ', NULL);

INSERT INTO [negmorul] ([NEGMORUL], [SQLNUM], [DESCR], [COMMENT]) VALUES (N'X', NULL, N'classical: OU is the negative of a fact; MJ is the negative of will or thought  ', N'OU ONTA is what does not exist.
MJ ONDA is what is regarded as not existing.
');

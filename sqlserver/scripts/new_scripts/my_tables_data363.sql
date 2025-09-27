INSERT INTO [cnstn0] ([CNSTN0], [DESCR], [COMMENT]) VALUES (1, N'EI/EAN-MJ/MJTI/MJN/OU: 1 cnstgrp per negseg-colonseg-is-senp                    ', N'Section 1 of cnstn is for EI/EAN-neg cnstn, 1  per senp-negseg.
SELECT cnstn0,COUNT(distinct m.cnstn*10000+cnstgrp),COUNT(*) FROM tempdbf1 t INNER  JOIN cnstnp p ON p.cnstnp=t.cnstnp INNER JOIN cnstn m  ON m.cnstn=p.cnstn GROUP BY cnstn0
*3 Currently 1Sep24 there are # negative constructions
section 1 176 EI/EAN MJ/OUK
section 2 29 OU MONON ALL/DE
section 3 2 unfinished

SELECT e.report,e.ntword,e.hdptr,e.is,e.gntnum as egntnum,m.* FROM gnt e ;
	INNER JOIN gnt m ON m.negmo>'' ''  AND e.hdptr=m.hdptr AND (e.gntnum+1=m.gntnum OR m.hdptr>0 AND m.hdptr=e.hdptr) AND  LEFT(e.lemma,4)$''EI  ,EAN '';
	INNER JOIN gnt os ON os.gntnum+1=e.gntnum AND NOT LEFT(os.lemma,5)$''OS   ,OSOS ,OSTIS'';
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=m.gntnum WHERE ISNULL(t.gntnum)
*0 proof that all adjacent EI/EAN-neg or with the same hdptr are captured in tempdbf1=cnstn5 (omits cnstn=1, 14 occur)
SELECT e.report,e.ntword,e.hdptr,e.is,e.gntnum as egntnum,m.* FROM gnt e ;
	INNER JOIN gnt m ON m.negmo>'' ''  AND e.hdptr=m.hdptr AND (e.gntnum+1=m.gntnum OR m.hdptr>0 AND m.hdptr=e.hdptr) AND  LEFT(e.lemma,4)$''EI  ,EAN '';
	INNER JOIN gnt os ON os.gntnum+1=e.gntnum AND NOT LEFT(os.lemma,5)$''OS   ,OSOS ,OSTIS'';
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=m.gntnum WHERE NOT ISNULL(t.gntnum)
*170
SELECT p.*,g.* FROM cnstnp p INNER JOIN tempdbf1 t ON t.cnstnp=p.cnstnp INNER JOIN gnt g ON g.gntnum=t.gntnum WHERE eineg AND g.hdptr=0 ORDER BY cnstn into cursor stillnohdptr

*43 e-n pairs lack the hdptr on the neg


SELECT e.periodcmpl,e.periodcmpl,e.senrn-m.senrn,e.report,m.report,e.hdptr>0 AND e.hdptr=m.hdptr,m.senp,m.gntnum as mgntnum,m.ntword,e.* FROM gnt e ;
	INNER JOIN gnt m ON m.negmo>'' '' AND LEFT(e.lemma,4)$''EI  ,EAN '' ;
	and e.senp=m.senp and e.is=m.is and e.colonseg=m.colonseg and e.negseg=m.negseg and e.isrn<m.isrn AND m.class$''JT'' AND e.report<>''EVER'';
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=m.gntnum WHERE ISNULL(t.gntnum) INTO CURSOR temp72
*72 there are 72 potential neg after EI/EAN in the same negseg (not counting e.report=EVER) but they are all periodcmpl=P and e.hdptr<>m.hdptr
	so they are NOT EI-NEG constructions (section 1) and are excluded by the adjacent and non adjacent cnstn=9, 11, 20, 22 conditions.
	Note that all such potential uncompleted EI separate MJ sequences are removed from cnstn=11,9 by judicious posting of negseg.
	Therefore GNT  sentence completion will not alter the negative constructions of section 1, which are complete for all GNT completed or not.
	This is a sophistocated filter to catch all potential candidates and sort them all correctly even without hdptr. The negseg tool is critical for this goal.
	Each negseg has max 1 cnstn and max 1 cnstgrp with neg.class=J/T and no other neg with class=J/T in the negseg.
	
SELECT senp,negseg,colonseg,COUNT(distinct cnstgrp),MAX(cnstn),COUNT(*) FROM tempdbf1 t ;
	INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.negmo>'' '' INNER JOIN cnstnp p ON t.cnstnp=p.cnstnp GROUP BY senp,negseg,colonseg;
	into cursor cnstn0_1distrib

SELECT senp,is,colonseg,negseg,COUNT(*) FROM gnt g WHERE negmo>'' ''  GROUP BY senp,is,colonseg,negseg
*2470 GNT is divided into 2470 negative segments (negseg)
SELECT interrog,class,periodcmpl,COUNT(*),COUNT(distinct cnstgrp),SUM(IIF(report>'' '',1,0)) as repcnt FROM tempdbf1 t  ;
	INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.negmo>'' '' GROUP BY interrog,class,periodcmpl INTO CURSOR dist1

SELECT g.senp,g.periodcmpl,* FROM gnt g INNER JOIN cnstn0_1distrib d ON d.senp=g.senp AND d.colonseg=g.colonseg AND d.negseg=g.negseg AND d.max_cnstn<>1;
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=g.gntnum WHERE negmo>'' '' AND class$''JT'' AND report<>''DD'' AND ISNULL(t.gntnum)
*15
It can be seen  that sometimes a negseg will contain more than one cnstn-cnstgrp
And that in a few of these section 1 negseg there are a  few neg with clas=T/J in the same negseg after the  identified EI MJ negative construction,
	and that although these could be cordoned off by posting additional negseg  breaks, this is not necessary for keeping the standards.
	


SELECT senp,is,colonseg,negseg,COUNT(*),COUNT(DISTINCT cnstgrp),MAX(p.cnstn),MAX(c.descr) ;
	FROM gnt g INNER  JOIN tempdbf1 t ON t.gntnum=g.gntnum ;
	INNER JOIN cnstnp p ON  p.cnstnp=t.cnstnp ;
	INNER JOIN cnstn c ON c.cnstn=p.cnstn WHERE negmo>'' '' GROUP BY senp,is,colonseg,negseg
172 negseg in GNT have negatives and each negseg has only 1 negative construction of section 1 type (EI MJ) 
BROWSE LAST FOR dcnt_cnstgrp>1
*0 Proof that there is only one negative construction of type 1 per negseg


SELECT e.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '' 
*142 EI MJ (but note that 2 are excluded as OS EAN - MJ and 3 are excluded from section 1a by negseg

MT26:42 has both EI OU and EAN MJ in the same independent clause.
*make it its own negative construction cnstn=19. solved properly.

SELECT e.senp,COUNT(*),e.periodcmpl FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '' GROUP BY e.senp,e.periodcmpl HAVING COUNT(*)>1 into CURSOR temp51
*6 uncompleted senp with 2 EI MJ each (although one of them is EI OUK EI MJ.
index on senp tag senp
SELECT temp6
SET RELATION TO senp INTO temp51
BROWSE LAST FOR temp51.senp>0
LK10:22 is an exception with 2 EI MJ per IS. is a visually observe senp with 2 EI MJ. So there is 1 in the gnt
solved with 2 negseg

SELECT p.*,e.* FROM tempdbf1 t,gnt e,cnstnp p,cnstn c ;
	WHERE t.cnstnp=p.cnstnp AND p.cnstn=c.cnstn AND c.cnstn0=1 and t.gntnum=e.gntnum AND (e.lemma=''EI '' OR e.lemma=''EAN '') INTO CURSOR temp1
*59
SELECT senp FROM temp1 GROUP BY senp HAVING COUNT(*)>1
*0 Rule 1 of EI MJ There is only 1 EI MJ per senp (so there is only 1 per IS independent clause0 
SELECT * FROM temp1 WHERE hdptr>0
*44 
SELECT * FROM temp1 WHERE periodcmpl=''P''
*44

*I changed sqlnum=1646 comment 
sele gnt

I changed gnt 2C13: 5 because I wanted to change all 3 EI MJTI (vulgate =nisi) to Unles.
REPLACE senp WITH 5308 FOR senpq=5309
REPLACE is WITH 2258 FOR is=2259
I changed the reports for the now subordinator and the now subordinate clause verb

I tested all 8 senpq sqlnum constraints and they still all work

SELECT x.kaigrp,h.senrn,o.senrn,e.is,o.gntnum as ogntnum,o.ntword,e.gntnum as egntnum,m.* FROM gnt e ;
	INNER JOIN gnt m ON m.ntword=''MJ''  AND e.hdptr=m.hdptr AND e.gntnum+1=m.gntnum ;
	INNER JOIN gnt o ON o.is=m.is AND o.senp=m.senp AND o.negmo>'' '' AND o.class=''T'' AND o.senrn<m.senrn;
	LEFT OUTER JOIN gnt o2 ON o2.is=m.is AND o2.senp=m.senp AND o2.negmo>'' '' AND o2.class$''JT'' AND o2.senrn<m.senrn AND o2.gntnum<>o.gntnum;
	LEFT OUTER JOIN gnt h ON h.lemma=''INA '' AND h.senp=m.senp AND h.senrn<m.senrn ;
	LEFT OUTER JOIN gnt x ON x.gntnum=m.hdptr ;
	WHERE ISNULL(o2.gntnum) AND LEFT(e.lemma,4)$''EI  ,EAN '' AND ISNULL(h.gntnum) AND (ISNULL(x.gntnum) OR x.kaigrp=0) INTO CURSOR temp1
*33 this is the proposed replacement for old cnstn=9
I thought that I would add 2C13: 5 after the changes but it still failed to add. Investigate why.
* had to change the final senrn. Then it caught it.

SELECT x.kaigrp,h.senrn,o.senrn,e.is,o.gntnum as ogntnum,o.ntword,e.gntnum as egntnum,m.* FROM gnt e ;
	INNER JOIN gnt m ON m.ntword=''MJ''  AND e.hdptr=m.hdptr AND e.gntnum+1=m.gntnum ;
	INNER JOIN gnt o ON o.is=m.is AND o.senp=m.senp AND o.negmo>'' '' AND o.class=''T'' AND o.senrn<m.senrn;
	LEFT OUTER JOIN gnt o2 ON o2.is=m.is AND o2.senp=m.senp AND o2.negmo>'' '' AND o2.class$''JT'' AND o2.senrn<m.senrn AND o2.gntnum<>o.gntnum;
	LEFT OUTER JOIN gnt h ON h.lemma=''INA '' AND h.senp=m.senp AND h.senrn<m.senrn ;
	LEFT OUTER JOIN gnt x ON x.gntnum=m.hdptr ;
	WHERE ISNULL(o2.gntnum) AND LEFT(e.lemma,4)$''EI  ,EAN '' AND ISNULL(h.gntnum) AND NOT ISNULL(x.gntnum) and x.kaigrp>0 INTO CURSOR temp2
*5 this is the proposed replacement for old cnstn=10

SELECT e.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '' INTO CURSOR temp142
SELECT n.senrn-m.senrn,e.senp,e.negseg,e.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '' ;
	LEFT OUTER JOIN gnt n ON n.negmo>'' '' AND n.senp=m.senp AND n.negseg=m.negseg AND n.gntnum<>m.gntnum AND n.class$''TJ'' AND n.report<>''DD '';
	LEFT OUTER JOIN tempdbf1 t ON t.gntnum=m.gntnum;
	WHERE NOT ISNULL(n.gntnum) AND ISNULL(t.gntnum)
*0

***********The interrog policy for cnstn0=1 EI MJ SECTION (initially it appears that the interrogs should be included in cnstn=2-19)
Rules
1. only apply to negseg and colonseg
2. excludes OS EAN (ever) before MJ
3. section 1a (EAN MJ + other neg) needs some other neg with class=TJ (except a couple class=C OUDE) or interrog TIS
4. section 1a includes any interrogative QNEG negatives (there are about 5 of them)
5. section 1a also includes cnstn=1 EI DE MJ where EI MJ is not adjacent
6. only includes EI/EAN MJ/MJTI/MJN/OU
SELECT distinct cnstgrp FROM tempdbf1
SELECT cnstn,COUNT(distinct cnstgrp) FROM cnstnp p INNER JOIN tempdbf1 t ON t.cnstnp=p.cnstnp GROUP BY cnstn
*14 of the cnstgrp are cnstn=1 EI DE MJ GE (Not regular EI MJ) 
SELECT e.senp,e.negseg,e.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' ''
*143 EI-MJ/OU in GNT
SELECT e.senp,e.negseg,e.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '' AND m.class$''BC''
*0  none is class=B/C
SELECT e.senp,e.negseg,m.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '' AND m.interrog=''I''
*2 The only 2 MJ of the 143 that are interrogative are MJTI (one of the EI MJTI is NOT interrogative)

SELECT distinct cnstgrp FROM tempdbf1
*63 EI MJ or negative constructions completed in cnstn=1-19
*This means that 49 EI MJ constructions have been completed in cnstn=2-19

SELECT p.cnstn,p.descr, t.*,g.* FROM tempdbf1 t INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.interrog=''I'' INNER JOIN cnstnp p ON p.cnstnp=t.cnstnp
*5 cnstgrp of the 49 EI MJ cnstgrp (all with cnstn=7) have interrogative negatives
SELECT * FROM gnt WHERE negmo>'' '' AND interrog=''I''
*.217 There a total of 217 interrogative negatives in GNT (interrogative project completed GNT-wide not for completed only)
So I am at a tiping point with the EI MJ section 1 in which 63 are completed (with 5 interro) and 80 are not complete (presumably bare EI MJ).
How many EI MJ (of the 142) have other negatives in the senp?
SELECT m.negseg,n.negseg,n.ntword,n.report,os.ntword,e.senp,e.negseg,m.* FROM gnt e INNER JOIN gnt m ON e.gntnum+1=m.gntnum AND left(e.lemma,4)$''EI  ,EAN '' AND m.negmo>'' '';
	left outer join tempdbf1 t on t.gntnum=m.gntnum ;
	LEFT OUTER JOIN gnt os ON os.gntnum+1=e.gntnum ;
	LEFT OUTER JOIN gnt n ON n.senp=m.senp AND n.negseg=m.negseg AND n.negmo>'' '' AND n.gntnum<>m.gntnum;
	where isnull(t.gntnum) INTO cursor temp70
*5 senp have other negatives and could theoretically be included in cnstnum=1-19
2 of them are excluded by report=''DD'' OUCI because the direct discourse isolates the DD from the discourse control envelope.
2 of them are excluded by negseg/colonseg because they are OS EI MJ where the EI MJ are NOT a focused pair because EI modifies OS as EVER
1 of them has EI DE MJ as the other negative and is excluded by negseg because EI DE MJ and EI are 2 separate isloated constructions
	where the second one semantically exegetes the Otherwise construction.
So then the question becomes
	if interrog is to be included in the EI MJ cnstn=1-19 and not in the 20,21
	as it definitely appears appropriate (concentrated in cnstn=7),
	then why does interrog/QNEG appear as a weed-out condition in 8 of the 18 cnstn???
SELECT cnstn
BROWSE LAST FOR ''interrog''$cnstnsql OR ''QNEG''$cnstnsql
11, 12,13,14,16 good. now there is no QNEG and the only 5 interrog go with TIS (to include or exclude) not with negative.
So by altering the SQL and posting some negseg
	 I have succeeded in divorcing section 1a (EIMJ with other neg or TIS) from being conditional on interrogative negative)
So 5 interrogative will be included in section 1a and the other 212 will not.

	
	
SELECT interrog,class,periodcmpl,COUNT(*),COUNT(distinct cnstgrp),SUM(IIF(report>'' '',1,0)) as repcnt FROM tempdbf1 t  INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.negmo>'' '' GROUP BY interrog,class,periodcmpl INTO CURSOR dist1

***********
SELECT e.periodcmpl,e.ntword,* FROM cnstnp p INNER JOIN tempdbf1 t ON t.cnstnp=p.cnstnp ;
	INNER JOIN gnt e ON e.gntnum=t.gntnum WHERE negallsom=''P'' AND p.cnstnp<63 AND e.periodcmpl=''P''
*71 distinct completed cnstgrp negative constructions in section 1 KAIGRP not counting EI DE MJ GE cnstn=1 (
SELECT e.ntword,p.*,e.* FROM cnstnp p INNER JOIN tempdbf1 t ON t.cnstnp=p.cnstnp ;
	INNER JOIN gnt e ON e.gntnum=t.gntnum LEFT OUTER JOIN gnt m ON m.hdptr=e.hdptr AND m.negmo>'' '';
	WHERE negallsom=''P'' AND p.cnstnp<63 AND e.periodcmpl=''P'' AND ISNULL(m.gntnum) AND p.cnstnp>1
*0 This is proof of the section 1 coding policy that every completed EI/EAN has a hdptr that = m.hdptr where m is the EI-MJ paired negative,
	regardless of whether it os negmo=M/O or whether the pair is adjacent or not.
	
16Aug24
Then I realized that there were variants in the cnstnp.revneg, most negatives being reversed,
	including some cnstn with 2 (both or all 3) revneg being reversed
	showing the essential only similarity of the 3 revneg constructions (OUK EI MJ, TIS EI MJ, OU MONON ALLA)
		and EI MJ oath, but the simple EI MJ is still iffy just because the negation like EI DE MJ GE is a weak negative,
	and some with 1 revneg and with 1 non revneg (e.g.  cnstn=7)
	This kind of suttle negative nuance is new to me, something I have never thought of in the 20 years since starting to study these revneg distinctive idioms.
TODOr [see below. the hypothesis is rejected and must be amended]. I have a hypothesis to test as a possible discriminator rule:
The violations/exceptions where the initial conjunct negative retains its negative force (negjunct=N) and is not reversed have 2 conjuncts that are both not pronominal.

1. first see if adjective negatives (which are inherently pronominal type rather than articular or nouns) follow the proposed rule
SELECT n.*,g.periodcmpl,g.kairn,h.kairn,c.cnstn,p.descr,p.revneg,p.cnstkai,t.*,g.* FROM tempdbf1 t INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.negmo>'' '' AND g.class=''J'' ;
	INNER JOIN cnstnp p ON p.cnstnp=t.cnstnp INNER JOIN cnstn c ON c.cnstn=p.cnstn ;
	LEFT outer JOIN gnt h ON h.gntnum=g.hdptr LEFT OUTER JOIN negreln n ON n.gntnum=g.gntnum ORDER BY p.cnstnp INTO CURSOR temp47
*47 there are 47 negative adjectives, 45 in section 1 (the 2 in section 3 are not revneg) and they are all cnstnp.revneg=.t., whether conjunct or not, 
	thus following the proposed rule that non-conjuncts or initial pronomial conjuncts are (double) revneg=.t. and do not keep their original negjunct=N status.
SELECT * FROM tempdbf1 t INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.negmo>'' '' AND g.class=''J''
*47 There are only 47 adjectival negatives in the cnstn5 so far, showing that the proposed simple rule applies to adjective negatives in revneg constructions section 1/2.

2. particle negatives cannot be conjuncts unless they are DD/ NO/ PNJ. They are adverbial/adjectival. They may modify a conjunct head
	But if the head of the particle negative is not a conjunct, that occurrence does not impact the proposed non revneg rule. 
	We only need to test negatives with conjunct heads.  (we do not need to test negative particles that negate non conjuncts.)
	Question: do we need to test negatives in section 1 that negate conjuncts (negreln.negreltyp=upper)? I think I will test both.
SELECT nh.kaigrp,nh.class,nh.art,nh.ntword,nh.dfunc,n.*,g.hclass,g.periodcmpl,g.kairn,h.kairn,c.cnstn,p.descr,p.revneg,p.cnstkai,t.*,g.* FROM tempdbf1 t INNER JOIN gnt g ON g.gntnum=t.gntnum AND g.negmo>'' '' AND g.class=''T'' ;
	INNER JOIN cnstnp p ON p.cnstnp=t.cnstnp INNER JOIN cnstn c ON c.cnstn=p.cnstn ;
	LEFT outer JOIN gnt h ON h.gntnum=g.hdptr LEFT OUTER JOIN negreln n ON n.gntnum=g.gntnum ;
	LEFT OUTER JOIN gnt nh ON nh.gntnum=n.neghd WHERE g.report>'' ''and NOT p.revneg ORDER BY p.cnstnp
*20 Here are the 20 test cases that are in section 1 but not revneg
2 of them are in cnstn=9 INA MJ EI MJ OU which naturally do not expect reveg even if it negates a conjunct.
4 of them are in cnstn=15 TIS EI MJ OU double negative which must thus be revneg=.f. intentionally. These have pronominal subjects anyway even if they are conjuncts.
2 of them are in cnstn=17 EI MJ OU double negative expecting revneg=.f.
1 of them is in cnstn=20 OU of EI OU EAN MJ contrary to fact naturally expecting revneg=.f. 
The other 11 are cnstn=7/8 OUK EI MJ except/unless
5 of the 8s (OUK of OUK EI MJ unless) negate indep verbs conjuncts and thus follow the rule (the head is a conjunct but not pronominal and so revneg=.f.
	because the polarity of 2 real conjuncts is contrasted (at least the first conjunct according to negreln).
1 of the 8s lacks any conjunct head (hdptr or neghd) and so is exempt from the rule (the rule fails to force it to be revneg)
	The proposed rule is that unlest it has a non pronominal head conjunct it defaults to revneg=.f. (i.e. the default is .t.)
	So we see that 7351 apparently violates the proposed rule and is without mitigating circumstances like cnstn=15/17 MJ OU double neg or cnstn=20 contrary to fact.
2 of the 7s have noun conjunct heads (according to both cnstgrp and negreln) and so follow the rule.
but 3 of the 7s have pronominal conjunct head of the negative, but have revneg=.f. anyway to keep the conjunct polarity contrast, thus violating the rule (cnstn=7)
So these 4 exceptions ruine the proposed rule??
	
cnstn=7
senp
302	O the reason there is a contrast in polarity of the conjuncts in LK 6:4 is OUS refers to David''s men but IERIES are different.
340	N
479	N
1813	o This is also a 2-revneg only construction and is mis coded
6588 	INA MJ TIS. This is a 2-revneg only occurrence and is mis coded (wrong cntn) TODO the SQL for cnstnn=7 needs redoing

SELECT n.cnstn,p.cnstnp,cnstgrp,senp,negseg,COUNT(*),g.gntnum,p.descr,MIN(negreltyp+STR(neghd,6)),MAX(negreltyp+STR(neghd,6)),cnstnleadp FROM cnstnp p INNER JOIN tempdbf1 t ON p.cnstnp=t.cnstnp INNER JOIN gnt g ON g.gntnum=t.gntnum;
	INNER JOIN cnstn n ON n.cnstn=p.cnstn LEFT OUTER JOIN negreln nr ON nr.gntnum=t.gntnum WHERE INLIST(n.cnstn0,1,2);
	group by g.rn,n.cnstn,p.cnstnp,cnstgrp,senp,negseg,g.gntnum,p.descr,g.ntword,cnstnleadp INTO dbf revnegcnstn
*529 cnstnp-cnstgrp in sections 1,2 of cnstn5.dbf
SELECT senp,negseg FROM revnegcnstn GROUP BY senp,negseg HAVING COUNT(distinct cnstn)>1
*0 this shows that each senp-negseg has max 1 revneg cnstn in sections cnstn0=1,2 which is tidy since senp-negseg are segments in a partition of GNT

SELECT * FROM tempdbf1 t INNER JOIN gnt g ON g.gntnum=t.gntnum AND negmo>'' ''
*327
SELECT * FROM tempdbf1 t INNER JOIN gnt g ON g.gntnum=t.gntnum AND negmo>'' '' INNER JOIN negreln n ON n.gntnum=t.gntnum AND n.negreltyp<>''D''
*327 This proves that every revneg negative has a corresponding negreln.dbf. Complete.



');

INSERT INTO [cnstn0] ([CNSTN0], [DESCR], [COMMENT]) VALUES (2, N'OUK ALLA                                                                        ', N'I have  139 initial negated conjuncts followed by ALLA on a later conjunct (there are no negative initial conjuncts except DD or NO/FRAG
SELECT h.kairn-i.kairn,n.* FROM gnt i INNER JOIN gnt n ON n.negmo>'' '' AND i.gntnum=n.hdptr AND n.interrog='' '' ;
	LEFT OUTER JOIN gnt a ON a.lemma=''ALLA '' AND a.kaigrp=i.kaigrp INNER JOIN gnt h ON h.gntnum=a.hdptr AND a.kaigrp=h.kaigrp ;
	WHERE i.kaigrp>0 AND i.kaigrp=i.gntnum AND i.negmo='' '' AND NOT ISNULL(a.gntnum) INTO CURSOR temp1
*139

SELECT n.hdptr FROM gnt i INNER JOIN gnt n ON n.negmo>'' '' AND i.gntnum=n.hdptr AND n.interrog='' '' ;
	LEFT OUTER JOIN gnt a ON a.lemma=''ALLA '' AND a.kaigrp=i.kaigrp INNER JOIN gnt h ON h.gntnum=a.hdptr AND a.kaigrp=h.kaigrp ;
	WHERE i.kaigrp>0 AND i.kaigrp=i.gntnum AND i.negmo='' '' AND NOT ISNULL(a.gntnum) GROUP BY n.hdptr HAVING COUNT(*)>1
*3 of them have duplicate negatives

*So we have to sort out 1P 5: 2 that is in this class but has 3 ALLAs ad 2 MJDEs. 
BROWSE LAST FOR senp=6198 AND ( negmo>'' '' OR lemma=''ALLA '' OR gntnum=140757)
');

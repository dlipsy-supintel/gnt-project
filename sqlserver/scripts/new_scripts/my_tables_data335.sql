INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (17, 1, N'substantive structure names                                                     ', N'
*postpositives
*excluding AN/EAN
SELECT * from gnt WHERE periodcmpl=1 AND lemma in (sele lemma FROM lexeme where postpos=''P'')
1294

SELECT lemma,class,gntnum,hdptr,report FROM gnt WHERE periodcmpl>0 and (lemma=''AN '' or lemma=''EAN '' or lemma in (sele lemma FROM lexeme WHERE postpos=''P'')) INTO CURSOR temp1
1369

SELECT 0 as typ,a.class,a.lemma,MIN(b.strucrn),MAX(b.strucrn),avg(b.strucrn),count(*),MIN(b.gntnum) FROM temp1 a,hierpair b;
	WHERE a.hdptr=b.gntnum AND a.gntnum=b.subgntnum AND b.relrank=1 AND (not LEFT(lemma,4)$''AN  ,EAN '' OR report=''EVER'') GROUP BY a.class,a.lemma;
union SELECT 1 as typ,a.class,a.lemma,MIN(b.strucrn),MAX(b.strucrn),avg(b.strucrn),count(*),MIN(b.gntnum) FROM temp1 a,hierpair b;
	WHERE a.hdptr=b.gntnum AND a.gntnum=b.subgntnum AND b.relrank=1 AND (LEFT(lemma,4)$''AN  ,EAN '' AND NOT report=''EVER'') GROUP BY a.class,a.lemma;
	INTO CURSOR postpos_distrib

SELECT b.strucrn,a.* FROM temp1 a,lexeme c,hierpair b WHERE a.gntnum=b.subgntnum AND b.relrank=1 AND a.lemma=c.lemma AND c.postpos=''P'' INTO CURSOR temp2


*1249
sele a.* from strucblock a  where gntnum in (sele gntnum from 
*gnt skeleton with postpositive and strucrn.
SELECT a.bkchapvers,a.word,a.lemma,a.class,a.hdptr,a.gntnum,a.gntnum2,a.isn,b.postpos,c.strucrn,c.relrank FROM gnt a,lexeme b,hierpair c ;
	WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.periodcmpl=1 AND a.class>'' '' ;
	and a.hdptr=c.gntnum and a.gntnum=c.subgntnum and c.relrank=1 INTO CURSOR temp1 ORDER BY a.gntnum2
*38127
*	
SELECT x.gntnum,b.word,a.* from temp1 a,temp1 b, strucbloc x, strucbloc y WHERE a.gntnum2=x.subgntnum2 AND b.gntnum2=y.subgntnum2 AND b.postpos=''P'';
	AND x.gntnum=b.hdptr AND a.gntnum<>b.hdptr AND x.gntnum=y.gntnum AND x.sctrtyp$''sg'' AND a.gntnum2<b.gntnum2
');

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (17, 2, N'substantive-substantivized-substantival distinctions                            ', N'Technical notes.
Virtually every word (over 99%) is in a VP if the nominal clause is considered to be headed by an elliptical verb eimi. About 50% of dependent words are in NP and about 30% of dependent words are in PP.  

sele count (distinct b.gntnum) from gnt a,gnt b,hierpair h where a.gntnum=h.gntnum and b.gntnum =h.subgntnum into cursor temp1
*40987
SELECT * from gnt WHERE class>'' '' AND periodcmpl=1
*40987






***junk below

SELECT b.gntnum from gnt  a,WHERE class>'' '' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum)
sele count (distinct b.gntnum) from gnt a.gnt b.hierpair h where a.rencum=h.gntnum and b.gntnum =h.subrencum and into cursor temp1


SELECT count(*),round(count(*)/409.87,0) as pct from gnt WHERE class>'' '' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.lxclass=''V'')
*40896 100%
SELECT count(*),round(count(*)/409.87,0) as pct from gnt WHERE class>'' '' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.lxclass=''P'')
*12418 30%
SELECT count(*),round(count(*)/409.87,0) as pct from gnt WHERE class>'' '' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.lxclass=''N'')
*20039 49% are NP
SELECT count(*),round(count(*)/409.87,0) as pct from gnt WHERE class>'' '' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.cat=''S'')
22260 54% are SbvP
SELECT count(*),round(count(*)/409.87,0) as pct from gnt WHERE class>'' '' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND (b.cat=''S'' OR dfunc=''S''))
30343 74% are substantive or substantival

************

SELECT * from gnt WHERE class>'' '' AND dfunc<>''C'' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum)
*35891 completed dependents
SELECT * from gnt WHERE class>'' '' AND dfunc<>''C'' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.lxclass=''V'')
*35818 completed verb dependents
SELECT * from gnt WHERE class>'' '' AND dfunc<>''C'' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.lxclass=''N'')
*19046
SELECT * from gnt WHERE class>'' '' AND dfunc<>''C'' AND gntnum in;
	(sele a.subgntnum FROM hierpair a,gnt b WHERE a.gntnum=b.gntnum AND b.lxclass=''P'')
*11916
?19046/358.91
');

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (86, 3, N'unity of all conjunctions                                                       ', NULL);

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (86, 4, N'f86WS                                                                           ', N'#=i reran, result: search for what ellipsis I supplied to make WS into SCONJ
SELECT a.fpair,a.claustyp,a.ellips,count(*),MIN(a.gntnum) FROM gnt a,gnt b WHERE b.word=''WS '' AND b.report=''SCONJ'' AND b.periodcmpl=1 AND a.gntnum=b.hdptr GROUP BY a.fpair,a.claustyp,a.ellips
');

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (17, 5, N'lemmas and lexemes                                                              ', N'
5458 lexemes
sele * from lexeme

17527 standardized inflections in the NT?
SELECT * from infl WHERE stnst=''S''


2632 nonstandard and contextual inflections in the NT
SELECT * from infl WHERE stnst=''C''

standard inflections per class
N=9
O=8 (not counting voice, but there are not many of them)
oAJ=16:	M=8, F=8 more (because gen pl has the accent sometimes), N=1 more (plural is like feminine sometimes)
finite verb
	indic: 6 pers-numb x 2 voic per pres-imperf-perf-plus and 3 voic per aor and and fut =6x(2x4+3x2)=84indic
	subj/opt: 6 pers-numb x 2 voic per pres + 3 voic per aor=2x6x5=60
	imper: 4 pers x 2 voic per pres and perf+ 3 voic per aor = 4x7=28
	infin: 2 voic per pres-perf + 3 voic per aor+fut=2x2+3x2=10
	participles: 17 per passive pres,fut,aor, perf, plus 17 per middle aor-fut middle, plus 17 per active for 4 tenses 17*10=170
170+84+60+28+10=352

				
*          690560 potential standard forms	for inflected lexemes
SELECT sum(IIF(lxclass=''V'',352,iif(lxclass=''N'',9,iif(lxclass=''O'',8,17)))) FROM lexeme WHERE lxclass$''NOoAJV''

(690560+350)/5458=260 average inflections per word

Parsing factors per verb
finite 6 tens*6 pers-numb*3 voic=3*36
opt/subj 3tens*6persnumb*3voic=3*18
imper 3tens*4persnumb*3voic=3*12
infin=4tens*3voic=3*4
participle=3tens*3voic*3gend*2numb*4case
total distinct potential standardzed parsed forms=3*(36+18+12+4+72)=426


');

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (92, 6, N'default and nondefault head component functions                                 ', N'


sele hdptr,count(*) from gnt where hfunc$''VPsjb'' and periodcmpl=1 and hdptr>0 group by hdptr into cursor temp1
*18720 completed words with standard/organizer hfunc (excluding head-unspecified for the conjunctive web)

sele dnclass,hdptr,count(*),MIN(bkchapvers) from gnt where hfunc$''VPsjb'' and periodcmpl=1 group by dnclass,hdptr having count(distinct hfunc)>1 into cursor temp2
*771 less than 5% are dual hfunc


81 anarthrous dual functions
sele dnclass,hdptr,count(*),MIN(bkchapvers) from gnt where hfunc$''VPsjb'' and periodcmpl=1 and not hdptr in (sele hdptr from gnt where class=''A'' and dfunc=''J'') group by dnclass,hdptr having count(distinct hfunc)>1 into cursor temp2



junk below
SELECT hdptr,MIN(hfunc) as hfunc1,MAX(hfunc) as hfunc2,MIN(report) as report1,MAX(report) as report2 FROM gnt WHERE hfunc<>''x'' GROUP BY hdptr HAVING count(distinct hfunc)>1 AND MIN(hfunc)>'' '' INTO CURSOR temp10

SELECT hfunc1,hfunc2,count(*),MIN(hdptr),MAX(hdptr),MIN(report1),MAX(report2) FROM temp10 WHERE NOT hdptr in (sele gntnum FROM gnt WHERE phras2=''IFRAG'') GROUP BY hfunc1,hfunc2 into cursor dual_hfunc1



SELECT hdptr,MIN(hfunc) as hfunc1,MIN(dncat) as dncat,MAX(hfunc) as hfunc2,MIN(report) as report1,MAX(report) as report2 ;
	FROM gnt WHERE hfunc<>''x''  and periodcmpl=1 and not hdptr in (sele gntnum from gnt where ''FRAG''$phras2);
	GROUP BY hdptr HAVING count(distinct hfunc)>1 AND MIN(hfunc)>'' '' INTO CURSOR temp10
*767
BROWSE LAST FOR dncat<>UPPER(hfunc1)
');

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (50, 7, N'ANA                                                                             ', NULL);

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (50, 8, N'KATA                                                                            ', NULL);

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (50, 9, N'EKASTOS                                                                         ', NULL);

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (92, 10, N'sentence                                                                        ', NULL);

INSERT INTO [ccfcc] ([CCF], [CC], [DESCR], [COMMENT]) VALUES (28, 11, N'SENP sentence                                                                   ', NULL);

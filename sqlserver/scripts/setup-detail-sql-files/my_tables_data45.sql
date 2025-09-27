INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ACCRUL2   ', N'CARAP               ', N'ACCRUL2             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ACCSECT   ', N'CARAP               ', N'ACCSECT             ', N'SELECT r.accsect,COUNT(*) FROM accrul2 r,carap c WHERE r.accrul2=c.accrul2 GROUP BY r.accsect INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ACDFUNC   ', N'GNT                 ', N'ACDFUNC             ', N'SELECT acdfunc,count(*) FROM gnt a,report r WHERE r.report=a.report AND periodcmpl=''P'' GROUP BY acdfunc INTO CURSOR temp1', NULL, NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ACFPAIR   ', N'GNT                 ', N'ACFPAIR             ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ADJCOMP   ', N'GNT                 ', N'ADJCOMP             ', N'SELECT a.adjcomp,count(*) FROM predtyp a,predtyp2 b,gnt c WHERE c.predtyp2=b.predtyp2 AND a.predtyp=b.predtyp GROUP BY a.adjcomp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ADJTYP    ', N'GNT                 ', N'ADJTYP              ', N'SELECT r.adjtyp,count(*) FROM gnt a,report r WHERE r.report=a.report AND a.periodcmpl=''P'' AND r.adjtyp>'' '' GROUP BY r.adjtyp INTO CURSOR TEMP1', NULL, NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ADVTYPE   ', N'GNT                 ', N'ADVTYPE             ', N'SELECT a.advtype,count(*) FROM gnt g,repsemfunc r,advtype a WHERE g.report=r.report AND g.semfunc=r.semfunc AND g.dfunc=''B'' AND r.advtype=a.advtype GROUP BY a.advtype INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'APHMTYP   ', N'GNT                 ', N'APHMTYP             ', N'SELECT a.aphmtyp,COUNT(*) FROM aphmtyppos a,gnt g WHERE a.aphmtyppos=g.aphmtyppos GROUP BY a.aphmtyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'APHMTYPPOS', N'GNT                 ', N'APHMTYPPOS          ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'APHTYP    ', N'GNT                 ', N'APHTYP              ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ARTIC     ', N'REPORT              ', N'ARTIC               ', NULL, NULL, True, N'A', N'r', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ARTICULAR ', N'GNT                 ', N'ARTICULAR           ', N'SELECT a.articular,g.art,g.artp,COUNT(*) FROM gnt g,articular a WHERE a.art=g.art AND a.artp=g.artp AND (g.dfunc=''S'' OR g.art$''A2a'') AND g.periodcmpl=''P'' GROUP BY a.articular,g.art,g.artp INTO CURSOR temp1', NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ATTRSCALE ', N'GNT                 ', N'ATTRSCALE           ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ATTRSJUST ', N'GNT                 ', N'ATTRSJUST           ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'AUGMENT             ', NULL, N'*Standard CNT (morphologically standard cnt)
SELECT aug1,aug2,augexcep,count(*) FROM gnt a,parsedinfl b GROUP BY aug1,aug2,augexcep ;
	WHERE NOT EMPTY(aug1) AND a.ntword=b.mword AND a.pars7=b.pars7 AND a.lemma=b.lemma AND b.stdm=''S'' INTO CURSOR temp1
INDEX ON aug1+aug2+augexcep TAG id
SELECT augment
SET RELATION TO aug1+aug2+augexcep INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0

*note that the cnt for aug2=JI in JIDEI               1AU    is 0 because it does not occur as a standard word and the cnt is for standard words
*(you need to decide which you are counting and cannot count them both with one CNT).
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'BITRANS_REPORTS     ', NULL, N'SELECT a.report,b.report as btreport,COUNT(*),00 as prk1btr FROM gnt a,gnt b,report r ;
	WHERE a.hdptr>0 AND a.hdptr=b.hdptr AND a.acfpair=''OV'' AND b.acfpair=''OV'' AND (a.kaigrp=0 OR a.kaigrp<>b.kaigrp) AND a.report=r.report;
	AND a.report<>b.report and a.report<>''IO'' AND b.report<>''IO'' GROUP BY r.roword3,a.report,b.report INTO CURSOR temp1
index on report+btreport tag id
sele bitrans_reports  
set relation to report+btreport into temp1
replace all cnt with temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'BTYPE     ', N'GNT                 ', N'BTYPE               ', NULL, N'*(morphologically standard cnt)

SELECT b.btype,count(*),count(distinct mlemma+mart) as cnt_mlemma from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND btype>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY b.btype INTO CURSOR temp1
INDEX ON btype TAG btype
SELECT btype
SET RELATION TO btype INTO TEMP1
replace ALL cnt WITH temp1.cnt FOR temp1.cnt>0
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'BTYPE2    ', N'PARSEDINFL          ', N'BTYPE2              ', NULL, NULL, True, N'A', N'i', N'btype2,cnt counts the number of parsed inflections having this particular btype2');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'BTYPESUBDECL3G      ', NULL, N'*(morphologically standard cnt)

SELECT subdecl3g,btype,count(*) from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND btype>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY subdecl3g,btype INTO CURSOR temp1
INDEX ON subdecl3g+btype TAG id
SELECT  btypesubdecl3g
SET RELATION TO subdecl3g+btype INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CALLSET   ', N'SYNTXSQL            ', N'CALLSET             ', NULL, NULL, True, N'A', N's', N'the number of syntxsql.sqlnum in this call set');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CASE      ', N'GNT                 ', N'CASE                ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CASEDERNUM', N'GNT                 ', N'CASEDERNUM          ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CASEXCEP  ', N'GNT                 ', N'CASEXCEP            ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'CHIEFPP             ', NULL, N'SELECT a.lemma,b.lemma as plemma,count(*) FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr LEFT OUTER JOIN chiefpp c on a.lemma=c.lemma AND b.lemma=c.plemma WHERE NOT ISNULL(c.plemma) GROUP BY a.lemma,b.lemma INTO CURSOR temp1
index on lemma+plemma tag id
SELECT chiefpp
SET RELATION TO lemma+plemma INTO temp1
REPLACE ALL cnt WITH temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CJUG      ', N'GNT                 ', N'CJUG                ', NULL, N'*CJUG (morphologically standard cnt)
SELECT b.cjug,count(*),count(distinct mlemma+mart) as cnt_mlemma from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND cjug>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY b.cjug INTO CURSOR temp1
INDEX ON cjug TAG cjug
SELECT cjug
SET RELATION TO cjug INTO TEMP1
replace ALL cnt WITH temp1.cnt FOR temp1.cnt>0
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'CJUG_TERMIN         ', NULL, N'*(morphologically standard cnt)

*SELECT cjug,b.pars7,termin,count(*) from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND cjug>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY cjug,b.pars7,termin INTO CURSOR temp1
SELECT cjug,b.pars7,termin,count(*) from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND cjug>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma  GROUP BY cjug,b.pars7,termin INTO CURSOR temp1
*note that cjug,pars7,termexcep is the UK to this file for standard inflections, without termin but cjug,pars7,termin is UK of cjug_termin
INDEX ON cjug+pars7+termin TAG id
SELECT  cjug_termin
SET RELATION TO cjug+pars7+termin  INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CLASS     ', N'GNT                 ', N'CLASS               ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CLAUREP   ', N'GNT                 ', N'CLAUREP             ', NULL, N'SELECT claustyp,report,count(*) from gnt where not empty(claustyp) and not empty(report) and class=''f'' group by claustyp,report into cursor temp1
index on claustyp+report tag id
sele claurep
set rela to claustyp+report into temp1
replace all cnt with temp1.cnt
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CLAUSTYP  ', N'GNT                 ', N'CLAUSTYP            ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CLS       ', N'PARSEDINFL          ', N'CLS                 ', N'SELECT cls,sum(cnt) as cnt FROM parsedinfl GROUP BY cls INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CNSTNUM   ', N'CNSTPART5           ', N'CNSTMAST            ', N'SELECT c.cnstnum,count(distinct c.cnstgrp) as cnt FROM gnt a,cnstpart5 c WHERE a.periodcmpl=''P'' AND a.gntnum=c.gntnum GROUP BY c.cnstnum INTO CURSOR temp1', NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CNSTPART  ', N'CNSTPART5           ', N'CNSTPART            ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'CNSTPART5           ', N'CNSTPMAST           ', NULL, N'SELECT c.cnstnum,c.cnstpart,count(distinct c.cnstgrp) as cnt FROM gnt a,cnstpart5 c WHERE a.periodcmpl=''P'' AND a.gntnum=c.gntnum GROUP BY c.cnstnum,c.cnstpart INTO CURSOR temp1
INDEX ON str(cnstnum,3)+cnstpart tag id
SELECT cnstpmast
SET RELATION TO str(cnstnum,3)+cnstpart INTO temp1
replace cnt with temp1.cnt FOR temp1.cnstnum>0', NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'CNSTPART5           ', N'CNSTPREPORT         ', NULL, N'SELECT c.cnstnum,c.cnstpart,a.report,count(distinct c.cnstgrp) as cnt FROM gnt a,cnstpart5 c,cnstpmast d WHERE a.periodcmpl=''P'' AND a.gntnum=c.gntnum and c.cnstnum=d.cnstnum and c.cnstpart=d.cnstpart and d.altreport=''A'' GROUP BY c.cnstnum,c.cnstpart,a.report INTO CURSOR temp1
INDEX ON str(cnstnum,3)+cnstpart+report tag id
SELECT cnstpreport
SET RELATION TO str(cnstnum,3)+cnstpart+report INTO temp1
replace cnt with temp1.cnt FOR temp1.report>'' ''
', NULL, N'C', N'g', N'How many conspart5 occurrences ');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'CNSTPART5           ', N'CNSTPREPORT2        ', NULL, N'SELECT c.cnstnum,c.cnstpart,a.report,count(distinct c.cnstgrp) as cnt FROM gnt a,cnstpart5 c,cnstpmast d WHERE a.periodcmpl=''P'' AND a.gntnum=c.gntnum and c.cnstnum=d.cnstnum and c.cnstpart=d.cnstpart and d.altreport=''A'' GROUP BY c.cnstnum,c.cnstpart,a.report INTO CURSOR temp1
INDEX ON str(cnstnum,3)+cnstpart+report tag id
SELECT cnstpreport2
SET RELATION TO str(cnstnum,3)+cnstpart+report INTO temp1
replace cnt with temp1.cnt FOR temp1.report>'' ''
', NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'COLNAM    ', N'FCOLNAM             ', N'COLNAM              ', NULL, N'SELECT colnam,count(*) FROM fcolnam GROUP BY colnam INTO CURSOR temp1
INDEX ON colnam TAG colnam
SELECT colnam
SET RELATION TO colnam INTO temp1
replace all cnt with temp1.cnt
', True, N'A', N'f', N'the number of files each column has');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'COLTYP2   ', N'COLNAM              ', N'COLTYP2             ', NULL, NULL, True, N'A', N'c', N'The number of columns in each coltyp2');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CONJTYP   ', N'GNT                 ', N'CONJTYP             ', N'SELECT l.conjtyp,count(*) FROM gnt a,lexeme l WHERE l.conjtyp>'' '' AND a.lemma=l.lemma AND a.lexart=l.lexart GROUP BY l.conjtyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CONSTTYP  ', N'GNT                 ', N'CONSTTYP            ', N'SELECT a.consttyp,count(*) FROM const a,constpgntnum b WHERE a.const=b.const GROUP BY a.consttyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'CORELEV   ', N'INTIMLEV            ', N'CORELEV             ', NULL, NULL, True, N'A', N'x', N'how many intimlev are in each of the 3 corlev?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'DECL      ', N'GNT                 ', N'DECL                ', NULL, N'*DECL (morphologically standard cnt)
SELECT b.decl,count(*),count(distinct mlemma+mart) as cnt_mlemma from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND decl>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' and b.cnt>0 GROUP BY b.decl INTO CURSOR temp1
INDEX ON DECL TAG DELC
SELECT decl
SET RELATION TO DECL INTO TEMP1
replace ALL cnt WITH temp1.cnt, cnt_mlemma WITH temp1.cnt_mlemma FOR temp1.cnt>0
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'DFUNC     ', N'GNT                 ', N'DFUNC               ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'DHCFUNC   ', N'GNT                 ', N'DHCFUNC             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'DIACRIT_XREF        ', NULL, N'SELECT ACCENT,    ACC1POS,   b.UPPER,     ACC2POS,   ELISION,   IOTASPOS1, IOTASPOS2, DIERPOS,   BREATHER,uk1diac,count(*)    FROM gnt a,infl b WHERE a.ntword=b.mword GROUP BY ACCENT,    ACC1POS,   b.UPPER,     ACC2POS,   ELISION,   IOTASPOS1, IOTASPOS2, DIERPOS,   BREATHER,uk1diac INTO CURSOR temp1

index on ACCENT+STR(ACC1POS,2)+UPPER+STR(ACC2POS,2)+STR(ELISION,1)+STR(IOTASPOS1,2)+STR(IOTASPOS2,2)+STR(DIERPOS,2)+BREATHER tag id
SELECT diacrit_xref
SET RELATION TO ACCENT+STR(ACC1POS,2)+UPPER+STR(ACC2POS,2)+STR(ELISION,1)+STR(IOTASPOS1,2)+STR(IOTASPOS2,2)+STR(DIERPOS,2)+BREATHER into temp1
replace all cnt with temp1.cnt
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'DISCTYP2  ', N'DISCSTRUHD          ', N'DISCTYP2            ', NULL, N'SELECT disctyp2,count(*) FROM discstruhd GROUP BY disctyp2 INTO CURSOR temp1
index on disctyp2 tag disctyp2
select disctyp2
set relation to disctyp2 into temp1
replace all cnt with temp1.cnt
', True, N'A', N'x', N'The number of discource structure heads with this discource type 2');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'DREL      ', N'REFNAM              ', N'DREL                ', NULL, NULL, True, N'A', N'x', N'The number of refnam rows per drel');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'DUSC      ', N'GNT                 ', N'DUSC                ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ELJUST    ', N'GNT                 ', N'ELJUST              ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'ENCLINKTYP', N'CARAP               ', N'ENCLINKTYP          ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'FILNAM              ', N'FILNAM              ', NULL, N'SELECT filnam,0000000 as cnt from filnam into dbf tempdbf1
scan
	kfilnam=alltrim(filnam)
	if  not used(kfilnam)
		use (kfilnam)  in 0
	endif
	x=reccount(kfilnam)
	sele tempdbf1
	replace cnt with x
endscan
index on filnam tag filnam
sele filnam
set relation to filnam into tempdbf1
replace all cnt with tempdbf1.cnt


', NULL, N'A', N'f', N'How many rows in each filnam.');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'FILORDTYP ', N'FILNAM              ', N'FILORDTYP           ', NULL, NULL, True, N'A', N'f', N'number of files (filnam) with this filorddyp');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'UK1FKR    ', N'FILNAM              ', N'FKR                 ', N'SELECT a.uk1fkr,b.cnt FROM fkr a,filnam b WHERE a.filnam=b.filnam INTO CURSOR temp1', NULL, NULL, N'A', N'f', N'This is a redundant count of the number of rows per filnam (inherited redundantly from filnam.dbf=fkr.filnam)');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'FPAIR     ', N'GNT                 ', N'FPAIR               ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'REPORT              ', N'FRCLAUSTYP          ', NULL, N'SELECT frclaustyp,sum(cnt) FROM report WHERE frclaustyp>'' '' GROUP BY frclaustyp INTO CURSOR temp1
INDEX ON frclaustyp TAG frclaustyp
SELECT frclaustyp
SET RELATION TO frclaustyp INTO temp1
REPLACE ALL cnt WITH temp1.sum_cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'GEND      ', N'GNT                 ', N'GEND                ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'GENDEXCEP ', N'GNT                 ', N'GENDEXCEP           ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'GREL      ', N'GNT                 ', N'GREL                ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'GREL1     ', N'GNT                 ', N'GREL1               ', N'SELECT r.grel1,count(*) FROM gnt a,report r WHERE r.report=a.report AND a.periodcmpl=''P'' GROUP BY r.grel1 INTO CURSOR TEMP1', NULL, NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'HCFUNCSET ', N'GNT                 ', N'HCFUNCSET           ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'HCUSC     ', N'GNT                 ', N'HCUSC               ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'HGREL     ', N'GNT                 ', N'HGREL               ', N'SELECT r.hgrel,count(*) FROM gnt a,report r WHERE r.report=a.report AND a.periodcmpl=''P'' AND r.hgrel>'' '' GROUP BY r.hgrel INTO CURSOR TEMP1', NULL, NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'HLEMREPSEM          ', NULL, N'SELECT a.lemma,b.report,b.semfunc,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report>'' '' GROUP BY a.lemma,b.report,b.semfunc INTO CURSOR temp1
INDEX ON lemma+report+semfunc TAG id
SELECT hlemrepsem
SET RELATION TO lemma+report+semfunc INTO temp1
REPLACE ALL cnt WITH temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'HUSC      ', N'GNT                 ', N'HUSC                ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'IACCTYP   ', N'GNT                 ', N'IACCTYP             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'IACCTYPDUO', N'CARAP               ', N'IACCTYPDUO          ', NULL, NULL, True, N'A', N'g', N'number of gnt occurrences with this iacctypduo (');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'INFL                ', NULL, N'SELECT ntword,count(*) FROM gnt WHERE class>'' '' GROUP BY ntword into cursor temp1
index on ntword tag id
SELECT INFL
SET RELATION TO mword into temp1
replace all cnt with temp1.cnt
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'INTIMLEV  ', N'GNT                 ', N'INTIMLEV            ', N'SELECT r.intimlev,COUNT(*) FROM repsemfunc r,gnt g WHERE g.periodcmpl=''P'' AND r.report=g.report AND r.semfunc=g.semfunc GROUP BY r.intimlev INTO CURSOR temp1', NULL, NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'IPACCTYPDU', N'IACCTYPDUO          ', N'IPACCTYPDU          ', N'SELECT ipacctypdu,SUM(cnt) as cnt FROM iacctypduo GROUP BY ipacctypdu INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'JUSTREAS  ', N'JUSTREAS_XREF       ', N'JUSTREAS            ', NULL, NULL, True, N'A', N'x', N'The number of JUSTREAS_XREF rows with this particular justreas');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'KAIREP    ', N'REPORT              ', N'KAIREP              ', N'SELECT r.kairep,COUNT(*),COUNT(distinct r.report) as reportcnt FROM gnt a,report r WHERE r.report=a.report AND r.kairep>'' '' AND a.kaigrp>0 GROUP BY r.kairep into cursor temp1', NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'LEMGOV_OPCASE       ', NULL, N'SELECT a.lemma,a.lexart,b.caseder,a.uk1lex,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' GROUP BY a.lemma,a.lexart,b.caseder,a.uk1lex INTO CURSOR temp1
INDEX ON lemma+lexart+caseder tag id
SELECT LEMGOV_OPCASE
SET RELATION TO  lemma+lexart+caseder INTO temp1
REPLACE ALL cnt WITH temp1.cnt

', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LEMMA1    ', N'GC2                 ', N'LEMMA1              ', NULL, NULL, True, N'A', N'x', N'how many rows in gc2.dbf have this particular GRAMTAG lemma?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LEMMAID   ', N'PARSEDINFL          ', N'LEMMAID             ', NULL, NULL, True, N'A', N'i', N'lemmaid.cnt counts the number of parsed inflections having this particular lemmaid');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'LEMREPSEM           ', NULL, N'SELECT lemma,report,semfunc,count(*) FROM gnt WHERE report>'' '' GROUP BY lemma,report,semfunc INTO CURSOR temp1
INDEX ON lemma+report+semfunc TAG id
SELECT lemrepsem
SET RELATION TO lemma+report+semfunc INTO temp1
REPLACE ALL cnt WITH temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LEXART    ', N'LEXEME              ', N'LEXART              ', NULL, NULL, True, N'A', N'x', N'How many lexemes in lexeme.dbf have this particular lexical article?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'LEXEME              ', NULL, N'SELECT lemma,lexart,count(*) FROM gnt WHERE class>'' '' GROUP BY lemma,lexart INTO CURSOR temp1
INDEX ON lemma+lexart tag id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp1
replace cnt with temp1.cnt FOR temp1.lemma>'' ''', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'LEXEMEV             ', NULL, N'SELECT lemma,lexart,count(*) FROM gnt WHERE class>'' '' GROUP BY lemma,lexart INTO CURSOR temp1
INDEX ON lemma+lexart tag id
SELECT lexemev
SET RELATION TO lemma+lexart INTO temp1
replace cnt with temp1.cnt FOR temp1.lemma>'' ''', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LOTYP     ', N'LOGOSOT             ', N'LOTYP               ', NULL, NULL, True, N'A', N'x', N'The number of logosot.dbf rows per lotyp');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LXACFPAIR ', N'GNT                 ', N'LXACFPAIR           ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LXCAT     ', N'GNT                 ', N'LXCAT               ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LXCLASS   ', N'GNT                 ', N'LXCLASS             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LXSTRUCTYP', N'GNT                 ', N'LXSTRUCTYP          ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'M4CLASS   ', N'GNT                 ', N'M4CLASS             ', NULL, N'SELECT m.m4class,count(*) FROM m4class m,thraxclass t,class c,gnt g WHERE t.m4class=m.m4class AND c.thraxclass=t.thraxclass AND c.class=g.class GROUP BY m.m4class INTO CURSOR temp1
INDEX ON m4class TAG m4class
SELECT m4class
SET RELATION TO m4class INTO temp1
REPLACE ALL cnt WITH temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MARKER    ', N'GNT                 ', N'MARKER              ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MART      ', N'MLEXEME             ', N'MART                ', NULL, NULL, True, N'A', N'x', N'How many mlexemes in mlexeme.dbf have this particular mlexeme article?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MCTYPMOOD ', N'GNT                 ', N'MCTYPMOOD           ', NULL, N'SELECT mclauftyp,mood,count(*) FROM gnt WHERE NOT EMPTY(mclauftyp) AND NOT EMPTY(mood) AND claustyp=''M'' GROUP BY mclauftyp,mood INTO CURSOR temp1
index on mclauftyp+mood tag id
SELECT mctypmood
SET RELATION TO mclauftyp+mood into temp1
replace all cnt with temp1.cnt
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MENCNST   ', N'MENSIGNED           ', N'MENCNST             ', NULL, NULL, True, N'A', N'g', N'How many mensigned words in gnt have each of the 8 men constructions?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MJSTRUCTYP', N'GNT                 ', N'MJSTRUCTYP          ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'MLEXEME             ', NULL, N'SELECT mlemma,mart,count(*) FROM gnt a,parsedinfl b WHERE a.ntword=b.mword AND a.pars7=b.pars7 AND a.sslemma=b.sslemma AND b.stdm$''SR2CI'' GROUP BY mlemma,mart into cursor temp1
INDEX ON mlemma+mart tag id
SELECT mlexeme
SET RELATION TO mlemma+mart INTO temp1
replace cnt with temp1.cnt FOR temp1.mlemma>'' ''', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MOOD      ', N'GNT                 ', N'MOOD                ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MSCJUG    ', N'GNT                 ', N'MSCJUG              ', N'SELECT mscjug,count(*) FROM gnt a,parsedinfl b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 AND a.ntword=b.mword AND b.lxclass=''V''  and tgntnum=0 and ellips='' '' GROUP BY mscjug INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MSCJUGPPRT', N'PARSEDINFL          ', N'MSCJUGPPRT          ', N'SELECT MSCJUGPPRT,sum(cnt) as cnt FROM parsedinfl WHERE NOT EMPTY(MSCJUGPPRT) GROUP BY MSCJUGPPRT  INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'MSCJUG_TERMIN       ', NULL, N'*(morphologically standard cnt)

SELECT mscjug,b.pars7,termin,count(*) from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND mscjug>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY mscjug,b.pars7,termin INTO CURSOR temp1
*note that mscjug,pars7,termexcep is the UK to this file for standard inflections, without termin but mscjug,pars7,termin is UK of mscjug_termin
INDEX ON mscjug+pars7+termin TAG id
SELECT  mscjug_termin
SET RELATION TO mscjug+pars7+termin  INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'PARSEDINFL          ', N'MSLXDECL_MLXDECL    ', NULL, N'SELECT a.mslxdecl,a.mlxdecl,e.descr,count(*),000 as uk1emslxdecl FROM parsedinfl a,mlxdecl e WHERE a.mlxdecl=e.mlxdecl AND a.class$''NOoAJ'' GROUP BY a.mslxdecl,a.mlxdecl,e.descr INTO cursor temp1
INDEX ON mslxdecl+mlxdecl tag id
SELECT mslxdecl_MLXDECL
SET RELATION TO mslxdecl+mlxdecl INTO temp1
REPLACE ALL cnt WITH temp1.cnt
', NULL, N'A', N'i', N'how many parsed inflections have this particular fslxdcl-mlxdcl?
');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'MSMPL               ', NULL, N'SELECT mslemma,mart,mslxdecl,count(*) FROM gnt a,parsedinfl b WHERE a.ntword=b.mword AND a.pars7=b.pars7 AND a.sslemma=b.sslemma AND b.stdm$''SR2CI'' GROUP BY mslemma,mart,mslxdecl into cursor temp1
INDEX ON mslemma+mart+mslxdecl tag id
SELECT msmpl
SET RELATION TO mslemma+mart+mslxdecl INTO temp1
replace cnt with temp1.cnt FOR temp1.mslemma>'' ''

*alternate cnt population from parsedinfl
*SELECT mslemma,mart,sum(b.cnt) AS cnt FROM parsedinfl b GROUP BY mslemma,mart INTO CURSOR temp1
*INDEX ON mslemma+mart TAG id
*SELECT msmpl
*SET RELATION TO mslemma+mart INTO temp1
*REPLACE ALL cnt WITH temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MSVSTEMIW ', N'GNT                 ', N'MSVSTEMIW           ', N'SELECT msvstemiw,count(*) FROM gnt a,parsedinfl b WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 AND a.ntword=b.mword AND b.lxclass=''V''  and tgntnum=0 and ellips='' '' GROUP BY msvstemiw INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MSVSTEMTYP', N'GNT                 ', N'MSVSTEMTYP          ', N'SELECT c.msvstemtyp,count(*) FROM gnt a,parsedinfl b,msmpl c WHERE a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 AND a.ntword=b.mword AND b.lxclass=''V''  and tgntnum=0 and ellips='' '' AND b.mslemma=c.mslemma AND b.mart=c.mart AND c.lxclass=''V''  GROUP BY c.msvstemtyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'MSVTYP    ', N'GNT                 ', N'MSVTYP              ', N'SELECT l.msvtyp,count(*) FROM gnt a,parsedinfl b,msvstemiw l WHERE l.msvstemiw=b.msvstemiw AND a.lemma=b.lemma AND a.lexart=b.lexart AND a.pars7=b.pars7 AND a.ntword=b.mword AND b.lxclass=''V''  and tgntnum=0 and ellips='' '' GROUP BY l.msvtyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'NEGRELTYP ', N'NEGREL              ', N'NEGRELTYP           ', NULL, NULL, True, N'A', N'x', N'how many neative relation rows in negrel have each negreltyp?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'NSTREAS   ', N'GNT                 ', N'NSTREAS             ', N'SELECT nstreas,count(*) from gnt a,parsedinfl b WHERE a.uk1pi=b.uk1pi AND NOT EMPTY(nstreas) GROUP BY nstreas INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'OSC       ', N'GNT                 ', N'OSC                 ', N'SELECT osc,count(*) FROM lxcat a,gnt b WHERE a.lxcat=b.lxcat GROUP BY osc INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PARS7     ', N'GNT                 ', N'PARS7               ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'PARSEDINFL          ', NULL, N'*new prg 29Sep14 in the second standard inflection simplification project
*this routine was rewritten 21Jun20 
*mstcnt counts the number of times this mstandard word occurs whether in the standard or variant form. (mstcnt=0 if stdm<>S)
SELECT ntword,pars7,lemma,lexart,count(*) FROM gnt WHERE class>'' '' GROUP BY ntword,pars7,lemma,lexart into cursor temp1
index on ntword+pars7+lemma+lexart tag id
SELECT PARSEDINFL
SET RELATION TO mword+pars7+lemma+lexart into temp1
replace all cnt with temp1.cnt

SELECT p.mstword,a.pars7,a.lemma,a.lexart,count(*) FROM gnt a,parsedinfl p WHERE a.class>'' '' AND a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND a.lexart=p.lexart GROUP BY p.mstword,a.pars7,a.lemma,a.lexart INTO CURSOR temp1
index on mstword+pars7+lemma+lexart tag id
SELECT PARSEDINFL
SET RELATION TO mword+pars7+lemma+lexart into temp1
replace all mstcnt with iif(stdm=''S'',temp1.cnt,0)

SELECT p.lstword,a.pars7,a.lemma,a.lexart,count(*) FROM gnt a,parsedinfl p WHERE a.class>'' '' AND a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND a.lexart=p.lexart GROUP BY p.lstword,a.pars7,a.lemma,a.lexart INTO CURSOR temp1
index on lstword+pars7+lemma+lexart tag id
SELECT PARSEDINFL
SET RELATION TO lstword+pars7+lemma+lexart into temp1
replace all lstcnt with iif(stdl=''S'',temp1.cnt,0)

', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PARSTYP   ', N'CLASS               ', N'PARSTYP             ', N'SELECT parstyp,SUM(cnt) as cnt FROM class GROUP BY parstyp INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PNSJUST   ', N'GNT                 ', N'PNSJUST             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'POSTCOMP  ', N'PARSEDINFL          ', N'POSTCOMP            ', N'SELECT postcomp,sum(cnt) as cnt FROM parsedinfl GROUP BY postcomp INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PPSTEMTYP ', N'GNT                 ', N'PPSTEMTYP           ', N'SELECT c.ppstemtyp,count(*) FROM gnt a,parsedinfl b,ppsmpl c WHERE a.lemma=b.lemma AND a.pars7=b.pars7 AND a.ntword=b.mword AND b.lxclass=''V''  and tgntnum=0 and ellips='' '' AND b.mslemma=c.mslemma AND b.ppart=c.ppart  GROUP BY c.ppstemtyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PPT       ', N'LEXEME              ', N'PPT                 ', NULL, N'SELECT ppt,count(*) FROM lexeme GROUP BY ppt INTO CURSOR temp1
INDEX ON ppt TAG ppt
SELECT ppt
SET RELATION TO ppt INTO temp1
REPLACE ALL cnt WITH temp1.cnt
', True, N'A', N'x', N'How many lexemes in  lexeme.dbf have this particular person-place-thing code?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'PREDPOS_LEM_ADJTYP  ', NULL, N'SELECT a.lemma,a.lexart,r.adjtyp,count(*) FROM gnt a,lexeme l,report r WHERE a.lemma=l.lemma AND a.lexart=l.lexart AND a.report=r.report AND l.predpos=''P'' AND a.dfunc=''J'' GROUP BY a.lemma,a.lexart,r.adjtyp INTO CURSOR temp1
INDEX ON lemma+lexart+adjtyp TAG id
SELECT PREDPOS_LEM_ADJTYP
SET RELATION TO lemma+lexart+adjtyp INTO temp1
REPLACE ALL cnt WITH temp1.cnt', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PREDTYP   ', N'GNT                 ', N'PREDTYP             ', N'SELECT a.predtyp,count(*) FROM predtyp a,predtyp2 b,gnt c WHERE c.predtyp2=b.predtyp2 AND a.predtyp=b.predtyp GROUP BY a.predtyp INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PREDTYP2  ', N'GNT                 ', N'PREDTYP2            ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PRESAORDIF', N'GNT                 ', N'PRESAORDIF          ', N'SELECT p.presaordif,count(*) from gnt a,parsedinfl p WHERE a.ntword=p.mword AND a.pars7=p.pars7 AND a.lemma=p.lemma AND a.lexart=p.lexart AND a.lxclass=''V'' GROUP BY p.presaordif INTO cursor temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'PTCDOMAIN           ', NULL, N'*(morphologically standard cnt)

SELECT b.ptcdomain,count(*) from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND ptcdomain>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY b.ptcdomain INTO CURSOR temp1
INDEX ON ptcdomain TAG ptcdomain
SELECT ptcdomain
SET RELATION TO ptcdomain INTO TEMP1
replace ALL cnt WITH temp1.cnt FOR temp1.cnt>0
', NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'PUNCTSTR  ', N'GNT                 ', N'PUNCTSTR            ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'QSTRUCTYP ', N'GNT                 ', N'QSTRUCTYP           ', N'SELECT b.qstructyp,COUNT(*) FROM gnt a,qmarkimarker b WHERE a.gntnum=b.mgntnum GROUP BY b.qstructyp into cursor temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'RCASE     ', N'REPORT              ', N'RCASE               ', NULL, NULL, True, N'A', N'r', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'REFID     ', N'GNT                 ', N'REFNAM              ', NULL, N'SELECT osrcptr,count(*) FROM gnt WHERE osrcptr>9 GROUP BY osrcptr INTO CURSOR temp1
INDEX ON osrcptr TAG osrcptr
SELECT refnam
SET RELATION TO refid INTO temp1
replace cnt with temp1.cnt FOR temp1.osrcptr>0
*Note that in this particular program, temp1 will hold many references that are not in refnam, but that is OK.
*Note that in refnam sometimes there are two or more rows (aliases) for the same person, but that is OK.
*Note that Adam refers to Christ (once) and so the name Adam has both references (refid) and Adam is not mixed up with Christ.
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'REFREL    ', N'GNT                 ', N'REFREL              ', N'SELECT refrel,count(*) FROM gnt WHERE refcmpl=''R'' AND refrel>'' '' GROUP BY refrel INTO CURSOR temp1', NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'REPHFUNC  ', N'GNT                 ', N'REPHFUNC            ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'REPORT    ', N'GNT                 ', N'REPORT              ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'REPORTCC            ', NULL, N'sele report,hclass as hclass,class as class,count(*) from gnt where NOT empty(hclass) AND fragment<>''E''  group by report,hclass,class into cursor temp1
INDEX ON report+class+hclass tag id
SELECT reportcc
SET RELATION TO report+class+hclass INTO temp1
replace cnt with temp1.cnt FOR temp1.report>'' ''', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'REPSEMFUNC          ', NULL, N'SELECT report,semfunc,count(*) FROM gnt WHERE report>'' '' AND (hdptr>0 OR periodcmpl=''P'') GROUP BY report,semfunc INTO CURSOR temp1
index ON report+semfunc tag id
SELECT REPSEMFUNC
set relation to report+semfunc into temp1
replace all cnt with temp1.cnt

', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SCLAUSTYP ', N'REPORT              ', N'SCLAUSTYP           ', NULL, NULL, True, N'A', N'r', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SCTPATTERN', N'STRUCSTATS          ', N'SCTPATTERN          ', NULL, NULL, True, N'A', N'x', N'how many comleted structures in strucstats have this particular sector pattern?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SEMFUNC   ', N'GNT                 ', N'SEMFUNC             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SGAPJUST  ', N'STRUCSTATS          ', N'SGAPJUST            ', NULL, NULL, True, N'A', N'x', N'The number of completed gapped structures with this structure gap type (justification)');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SRCCLASS  ', N'GNT                 ', N'SRCCLASS            ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SREL      ', N'REPSEMFUNC          ', N'SREL                ', NULL, NULL, True, N'A', N'x', N'How many report-semfunc combos as rows in repsemfunc belong to each of the srel (semantic relations)?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'STRUCTYP  ', N'GNT                 ', N'STRUCTYP            ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SUBDECL   ', N'GNT                 ', N'SUBDECL             ', N'SELECT subdecl,count(*),count(distinct mlemma+mart) as cnt_mlemma from gnt a,parsedinfl b WHERE a.class>'' '' AND decl>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY subdecl INTO CURSOR temp1', NULL, NULL, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SUBDECL3G ', N'GNT                 ', N'SUBDECL3G           ', NULL, N'*(morphologically standard cnt)

SELECT b.subdecl3g,count(*),count(distinct mlemma+mart) as cnt_mlemma from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND subdecl3g>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY b.subdecl3g INTO CURSOR temp1
INDEX ON subdecl3g TAG subdecl3g
SELECT subdecl3g
SET RELATION TO subdecl3g INTO TEMP1
replace ALL cnt WITH temp1.cnt FOR temp1.cnt>0
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'SUBDECL3GN          ', NULL, N'SELECT b.subdecl3g,b.gend,count(*),count(distinct mlemma+mart) as cnt_mlemma,sum(cnt) as cnt1 from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND decl>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' and b.cnt>0 GROUP BY b.subdecl3g,b.gend INTO CURSOR temp1
INDEX ON subdecl3g+gend TAG id
SELECT subdecl3gn
SET RELATION TO subdecl3g+gend INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SUBDECL3GP', N'PARSEDINFL          ', N'SUBDECL3GP          ', N'SELECT SUBDECL3GP,sum(cnt) as cnt FROM parsedinfl WHERE NOT EMPTY(SUBDECL3GP) GROUP BY SUBDECL3GP INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'SUBDECL3G_CLASSGEND ', NULL, N'*(morphologically standard cnt)

SELECT b.subdecl3g,a.class,a.gend,count(*) from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND subdecl3g>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND a.lexart=b.lexart GROUP BY b.subdecl3g,a.class,a.gend INTO CURSOR temp1
INDEX ON subdecl3g+class+gend TAG uk2
IF USED (''SUBDECL3G_CLASSGEND'')
	SELECT  subdecl3g_classgend
ELSE
	SELECT 0
	USE subdecl3g_classgend
ENDIF
SET ORDER TO uk2   && subdecl3g+CLASS+GEND
SET RELATION TO subdecl3g+class+gend INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'SUBDECL3G_TERMIN    ', NULL, N'*(morphologically standard cnt)

SELECT b.subdecl3g,b.gend,b.numb,b.case,count(*),count(distinct mlemma+mart) as cnt_mlemma from gnt a,parsedinfl b ;
	WHERE a.class>'' '' AND decl>'' '' AND a.ntword=b.mword AND a.pars7=b.pars7 ;
	AND a.lemma=b.lemma AND b.stdm=''S'' GROUP BY b.subdecl3g,b.gend,b.numb,b.case INTO CURSOR temp1
INDEX ON subdecl3g+gend+numb+case TAG id
SELECT subdecl3g_termin
SET RELATION TO subdecl3g+gend+numb+case INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0

', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'PARSEDINFL          ', N'SUBDECL_TERMIN      ', NULL, N'*count of parsed inflections having this subdecl-numb-case-termin
SELECT decl,subdecl,numb,case,termin,termexcep,cnt FROM parsedinfl WHERE decl>'' '' INTO CURSOR temp1
SELECT decl,subdecl,numb,case,termin,termexcep,sum(cnt) as cnt FROM temp1 GROUP BY decl,subdecl,numb,case,termin,termexcep INTO CURSOR temp2
INDEX ON subdecl+numb+case+termin tag id
select  SUBDECL_TERMIN
SET RELATION TO subdecl+numb+case+termin INTO temp2
replace all cnt with temp2.cnt', NULL, N'A', N'i', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'LEMMA     ', N'GNT                 ', N'SUBORDMOOD          ', NULL, N'SELECT b.lemma,a.mood,c.gntnum,c.subgntnum FROM gnt a,gnt b,corresp c WHERE a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND a.claustyp=''S'' AND b.report=''SCONJ'' and a.mood$''SI''  INTO CURSOR temp1
SELECT lemma,mood,count(*) FROM temp1 GROUP BY lemma,mood INTO CURSOR temp2
SELECT lemma,MIN(cnt) as excnt,MAX(cnt) as cnt,sum(cnt) as totcoded FROM temp2 GROUP BY lemma INTO CURSOR temp3
SELECT lemma,''I'' as mood,1 as totcoded,100 as pctrule,1 as cnt FROM gnt WHERE lemma=''KAQA '' into dbf tempdbf1a
SELECT a.*,round(a.cnt*100/a.totcoded,0) as pctrule,b.mood FROM temp3 a,temp2 b WHERE a.lemma=b.lemma AND a.cnt=b.cnt INTO dbf tempdbf1
append from tempdbf1a

index on lemma tag id
SELECT SUBORDMOOD
set relation to lemma into tempdbf1
replace all cnt with tempdbf1.cnt
', True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'SVCORD    ', N'GNT                 ', N'SVCORD              ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TENS      ', N'GNT                 ', N'TENS                ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TENSES    ', N'GNT                 ', N'TENSES              ', N'SELECT m.tenses,count(*) FROM mood m,gnt a WHERE a.mood=m.mood GROUP BY m.tenses INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TENSMOOD  ', N'GNT                 ', N'TENSMOOD            ', N'SELECT tens+mood as tensmood,count(*) FROM gnt WHERE tens>'' '' AND mood>'' '' GROUP BY tens,mood INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TENSMOODS ', N'GNT                 ', N'TENSMOODS           ', N'SELECT a.tensmoods,count(*) FROM tens a,gnt b WHERE a.tens=b.tens GROUP BY a.tensmoods into cursor temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TERMEXCEP ', N'PARSEDINFL          ', N'TERMEXCEP           ', NULL, NULL, True, N'A', N'i', N'termexcep.cnt counts the number of parsed inflections that have this exception');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TERMIN    ', N'PARSEDINFL          ', N'TERMIN              ', N'SELECT termin,sum(cnt) as cnt FROM parsedinfl GROUP BY termin INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TRUNK     ', N'PARSEDINFL          ', N'TRUNK               ', N'SELECT trunk,sum(cnt) as cnt FROM parsedinfl GROUP BY trunk INTO CURSOR temp1', NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GNT                 ', N'TVPPART             ', NULL, N'*Standard CNT
SELECT tens,voic,count(*) FROM gnt WHERE lxclass=''V'' GROUP BY tens,voic INTO CURSOR temp1
INDEX ON tens+voic TAG id
SELECT tvppart
SET RELATION TO tens+voic INTO TEMP1
replace ALL cnt WITH temp1.cnt  FOR temp1.cnt>0

*note that the cnt for five of the rows   is 0 because they do not occur as a standard word and the cnt is for standard words
*(you need to decide which you are counting and cannot count them both with one CNT).
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'TYP       ', N'GC2                 ', N'TYP                 ', NULL, NULL, True, N'A', N's', N'The number of original GRAMCORD.dbf rows per gramcord typ');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'COMPORD   ', N'UKCOLNAM            ', N'UK                  ', NULL, N'SELECT filnam,uknum,count(*) FROM ukcolnam GROUP BY filnam,uknum INTO CURSOR temp1
INDEX ON filnam+STR(uknum,5) TAG id
SELECT uk
SET RELATION TO filnam+STR(uknum,5) INTO temp1
REPLACE ALL cnt WITH temp1.cnt', True, N'A', N'c', N'the number of columns (compord) in this UK (identified by uknum) in this filnam');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'USCPAIR   ', N'GNT                 ', N'USCPAIR             ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'USCTYP    ', N'GNT                 ', N'USCTYP              ', NULL, N'SELECT a.usctyp,count(*) FROM dusc a,gnt b WHERE a.dusc=b.dusc GROUP BY a.usctyp UNION SELECT a.usctyp,count(*) FROM husc a,gnt b WHERE a.husc=b.husc GROUP BY a.usctyp UNION SELECT a.usctyp,count(*) FROM hcfuncset a,gnt b WHERE a.hcfuncset=b.hcfuncset AND a.usctyp$''T2'' GROUP BY a.usctyp INTO CURSOR temp1
SELECT usctyp,sum(cnt) as cnt FROM temp1 GROUP BY usctyp INTO CURSOR temp2
index on usctyp tag usctyp
SELECT usctyp
SET RELATION TO usctyp INTO temp2
REPLACE ALL cnt with temp2.cnt
', NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'VERBTYPE  ', N'GNT                 ', N'VERBTYPE            ', N'SELECT v.verbtype,count(*) FROM gnt n,lexemev v WHERE n.lemma=v.lemma AND n.lexart=v.lexart GROUP BY v.verbtype INTO CURSOR temp1', NULL, NULL, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'VOIC      ', N'GNT                 ', N'VOIC                ', NULL, NULL, True, N'C', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'VPFCORD   ', N'GNT                 ', N'VPFCORD             ', NULL, NULL, True, N'A', N'g', NULL);

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'VPFCS     ', N'VPFCORD             ', N'VPFCS               ', NULL, NULL, True, N'A', N'x', N'How many vpfcord.dbf rows have any particular master vpfcs?');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'VVTYPE    ', N'FCOLNAM             ', N'VVTYPE              ', NULL, N'*count the number of fcolnam rows per vvtype (not the number of gnt cells or colnam rows)
SELECT vvtype,count(*) FROM fcolnam GROUP BY vvtype INTO CURSOR temp1
INDEX ON vvtype TAG vvtype
SELECT vvtype
SET RELATION TO vvtype INTO temp1
REPLACE ALL cnt WITH temp1.cnt', True, N'A', N'x', N'The number of filnam-colnam per vvtype');

INSERT INTO [cnt] ([COLNAM], [FROMFIL], [INTOFIL], [WHOLESQL], [CNTPRG], [COLINFROM], [CNTALL], [CNTTYP], [COMMENT]) VALUES (N'          ', N'GCNEG               ', N'CNSTNUMM            ', NULL, NULL, NULL, N'A', N'g', NULL);

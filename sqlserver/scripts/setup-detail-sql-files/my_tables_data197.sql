INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'BKCHAP              ', N'BK        ', N'BOOK                ', N'SELECT b.* FROM bkchap a,bkchap b WHERE a.roword3+1=b.roword3 AND a.bk=b.bk AND NOT (LEFT(a.bkchap,2)=LEFT(b.bkchap,2) AND VAL(RIGHT(a.bkchap,2))+1=VAL(RIGHT(b.bkchap,2))) into cursor temp1', 38, 1, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'DUALUK              ', N'UK1UKCOLN ', N'UKCOLNAM            ', N'SELECT a.* FROM dualuk a LEFT OUTER JOIN ukcolnam u ON a.uk1ukcoln=u.uk1ukcoln AND a.filnam=u.filnam AND a.colnam=u.colnam AND u.compord=0 WHERE ISNULL(u.filnam) into cursor temp1', 192, 2, N'dualuk matches ukcoln on its primary 3-col UK as filnam+colnam. compord is lacking in the child dualuk.dbf but it is understood always to be 0.
So implicitly there is a dualfkey relation, but since the dualuk.compord is implicit, not explicit, dualfkey parent-child relation does not occur in dualfkey.dbf.
');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'FKEY1COL            ', N'UK1UKCOLN ', N'UKCOLNAM            ', N'SELECT a.* FROM fkey1col a LEFT OUTER JOIN ukcolnam u ON a.uk1ukcoln=u.uk1ukcoln AND a.pfilnam=u.filnam AND a.puk=u.colnam AND u.compord=0 WHERE ISNULL(u.filnam) into cursor temp1', 234, 3, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'BK        ', N'BOOK                ', N'SELECT a.bk,b.bk,b.* FROM gnt a,gnt b WHERE a.gntnum3+1=b.gntnum3 AND a.bk<>b.bk AND a.bk+1<>b.bk AND b.gntnum<400000 into cursor temp1', 263, 4, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'ISCOMPON  ', N'ISCOMPON            ', N'SELECT a.* FROM iscompon a WHERE NOT exist (SELECT b.is FROM gnt b WHERE a.is=b.is AND a.iscompon=b.iscompon AND a.hcgntnum=b.gntnum) into cursor temp1', 291, 5, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'SEN       ', N'SENP                ', N'SELECT b.* FROM gnt b LEFT OUTER JOIN senp a ON a.senp=b.senp AND a.sen=b.sen WHERE ISNULL(a.senp) INTO CURSOR temp1', 318, 6, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'UK1HLRS   ', N'HLEMREPSEM          ', N'sele a.lemma,b.report,b.semfunc,b.gntnum,l.uk1hlrs from gnt a INNER JOIN gnt b on a.gntnum=b.hdptr INNER JOIN report r ON r.report=b.report AND r.rl$''HB'' LEFT OUTER JOIN hlemrepsem l ON a.lemma=l.lemma AND b.report=l.report AND b.semfunc=l.semfunc and b.uk1hlrs=l.uk1hlrs where ISNULL(l.report) into cursor temp1', 328, 7, N'sele a.lemma,b.report,b.semfunc,b.gntnum,l.uk1hlrs from gnt a ;
	INNER JOIN gnt b on a.gntnum=b.hdptr ;
	INNER JOIN report r ON r.report=b.report AND r.rl$''HB'' ;
	LEFT OUTER JOIN hlemrepsem l ON a.lemma=l.lemma AND b.report=l.report AND b.semfunc=l.semfunc and b.uk1hlrs=l.uk1hlrs ;
	where ISNULL(l.report) into cursor temp1
sele a.lemma,b.report,b.semfunc,b.gntnum,l.uk1hlrs from gnt a INNER JOIN gnt b on a.gntnum=b.hdptr INNER JOIN report r ON r.report=b.report AND r.rl$''HB'' LEFT OUTER JOIN hlemrepsem l ON a.lemma=l.lemma AND b.report=l.report AND b.semfunc=l.semfunc where not ISNULL(l.report) into cursor temp1

INDEX on gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE ALL uk1hlrs WITH temp1.uk1hlrs
');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'UK1LGOVOP ', N'LEMGOV_OPCASE       ', N'SELECT b.ntword,b.report,a.* FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''OP'' and b.caseder>'' '' LEFT OUTER JOIN lemgov_opcase l ON a.lemma=l.lemma AND b.caseder=l.caseder AND b.uk1lgovop=l.uk1lgovop  WHERE ISNULL(l.caseder) AND a.report<>''BKAQN'' into cursor temp1', 330, 8, N'If error (reccount()>0 from temp1 sql in sglfksql)
	Make sure that sqlnum=1309 has errcnt=0 and that lemgov_opcase in uk.errcnt=0.
	The trigger for licensing in lemgov_opcase is gnt.acfpair=OP.
	
sele g.lemma,g.lexart,g.caseder,g.uk1lgovop,b.gntnum from gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''OP'' LEFT OUTER JOIN lemgov_opcase g ON a.lemma=g.lemma AND a.lexart=g.lexart AND g.caseder=b.caseder where not ISNULL(g.caseder) into cursor temp1
index on gntnum tag gntnum
select gnt
set relation to gntnum into temp1
replace all uk1lgovop with temp1.uk1lgovop');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'UK1PKG    ', N'PKAIGRP             ', N'SELECT a.uk1pkg,a.hdptr,r.kairep,a.senp,a.* FROM gnt a INNER JOIN report r ON a.report=r.report AND r.kairep>'' '' AND a.uk1pkg>0 LEFT OUTER JOIN pkaigrp p ON r.kairep=p.kairep AND (a.hdptr=p.hdptr OR a.hdptr=p.hdptr2) AND a.senp=p.senp AND a.uk1pkg=p.uk1pkg WHERE ISNULL(p.hdptr) INTO CURSOR temp1', 333, 9, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'UK1PPLA   ', N'PREDPOS_LEM_ADJTYP  ', N'sele a.* from gnt a INNER JOIN lexeme l ON  a.lemma=l.lemma AND a.lexart=l.lexart AND l.predpos=''P'' AND a.dfunc=''J''inner join report r on a.report=r.report LEFT OUTER JOIN predpos_lem_adjtyp j ON j.lemma=a.lemma AND j.lexart=a.lexart AND j.adjtyp=r.adjtyp where not ISNULL(j.adjtyp) and  a.uk1ppla<>j.uk1ppla into cursor temp1', 334, 10, N'*First make sure that sqlnum=1258 is error-free
sele a.gntnum,j.uk1ppla from gnt a INNER JOIN lexeme l ON  a.lemma=l.lemma AND a.lexart=l.lexart AND l.predpos=''P'' AND a.dfunc=''J''inner join report r on a.report=r.report LEFT OUTER JOIN predpos_lem_adjtyp j ON j.lemma=a.lemma AND j.lexart=a.lexart AND j.adjtyp=r.adjtyp where not ISNULL(j.adjtyp) and not ''X''$a.report into cursor temp1

index on gntnum tag gntnum
select gnt
set relation to gntnum into temp1
replace all uk1ppla with temp1.uk1ppla');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'GNT                 ', N'UNIT      ', N'UNIT                ', N'SELECT a.* FROM gnt a LEFT OUTER JOIN gnt b ON a.unit=b.unit AND a.is=b.is WHERE a.unit>0 AND ISNULL(b.unit)  into cursor temp1', 338, 11, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'KAIGRP              ', N'UK1PKG    ', N'PKAIGRP             ', N'SELECT a.* FROM kaigrp a WHERE NOT exist(SELECT b.kaigrp FROM pconjunct b,pkaigrp c WHERE a.uk1pkg=b.uk1pkg AND a.uk1pkg=c.uk1pkg AND a.kaigrp=b.kaigrp AND b.kairep=c.kairep AND b.hdptr=c.hdptr AND b.hdptr2=c.hdptr2 AND b.senp=c.senp) into cursor temp1', 406, 12, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'LEXEME              ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM lexeme l WHERE NOT exist (SELECT p.mlemma FROM parsedinfl p WHERE l.lemma=p.lemma AND p.lexart=l.lexart AND p.uk1pi=l.uk1pi AND p.lemml=''L'') into cursor temp1', 442, 13, N'SELECT l.lemma,l.lexart,p.uk1pi FROM lexeme l,parsedinfl p WHERE l.lemma=p.lemma AND l.lexart=p.lexart AND p.lemml=''L'' INTO CURSOR temp1
INDEX on lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1pi WITH temp1.uk1pi');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'MLEXEME             ', N'UK1BTYPDCL', N'BTYPESUBDECL3G      ', N'SELECT a.* FROM mlexeme a INNER JOIN msmpl m ON a.mslemma=m.mslemma AND a.mart=m.mart LEFT OUTER JOIN btypesubdecl3g b on a.uk1btypdcl=b.uk1btypdcl AND b.btype=m.dbtype AND b.subdecl3g=a.mlxdecl WHERE NOT EMPTY(a.uk1btypdcl) AND ISNULL(b.btype) into cursor temp1', 498, 14, N'mlexeme actually does have a dualfkey relation to btypesubdecl3g on condition of not empty(uk1btypdecl), i.e. case>'' '',
	as shown in sglfkey.sglfksql, but both of the foreign keys are generalization aliases,  even an alias of a inherited grandparent m-col UK, 
	and the parent-child relation does not occur in the simplified dualfkey.dbf ');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'MLEXEME             ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM mlexeme l WHERE NOT exist (SELECT p.mlemma FROM parsedinfl p WHERE l.mlemma=p.mlemma AND p.mart=l.mart AND p.uk1pi=l.uk1pi AND p.mlemml=''L'') into cursor temp1', 501, 15, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'MSMPL               ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM msmpl l WHERE NOT exist (SELECT p.mslemma FROM parsedinfl p WHERE l.mslemma=p.mslemma AND p.mart=l.mart AND p.uk1pi=l.uk1pi AND p.mslemml=''L'') into cursor temp1', 532, 16, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PPMLEXEME           ', N'UK1LEXV   ', N'LEXEMEV             ', N'SELECT a.* FROM ppmlexeme a LEFT OUTER JOIN mlexeme b ON a.uk1mlex=b.uk1mlex AND a.mlemma=b.mlemma AND a.mart=b.mart left outer join lexemev c on b.uk1lex=c.uk1lex and b.lemma=c.lemma and b.lexart=c.lexart WHERE ISNULL(b.uk1mlex) or isnul(c.uk1lex) or a.uk1lexv<>c.uk1lexv into cursor temp1', 681, 17, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PPMLEXEME           ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM ppmlexeme l WHERE NOT exist (SELECT p.ppmlemma FROM parsedinfl p WHERE l.ppmlemma=p.ppmlemma AND p.mart=l.mart AND p.uk1pi=l.uk1pi AND p.pplemml=''L'') into cursor temp1', 683, 18, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PPMLEXEME           ', N'UK1PPSMPL ', N'PPSMPL              ', N'SELECT a.* FROM ppmlexeme a LEFT OUTER JOIN ppsmpl m ON a.ppmslemma=m.ppmslemma AND a.uk1ppsmpl=m.uk1ppsmpl WHERE ISNULL(m.ppmslemma) into cursor temp1', 684, 19, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PPSMPL              ', N'UK1MSMPL  ', N'MSMPL               ', N'SELECT a.* FROM ppsmpl a LEFT OUTER JOIN msmpl m ON a.mslemma=m.mslemma AND a.uk1msmpl=m.uk1msmpl WHERE ISNULL(m.mslemma) INTO CURSOR TEMP1', 692, 20, N'It is natural to see ppsmpl having a dual FK relation with msmpl on uk1msmpl and mslemma both.
However this does not occur in dualfkey because the second relation is not multi-col.
Even if dual 1-col relations did occur in dualfkey, the mslemma UK on mssmpl is conditional (lxclass<>''N'')
It is true that this condition is met in ppsmpl, but conditional relations do not lead to a validation in dualfkey-dualfkey2.');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PPSMPL              ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM ppsmpl l WHERE NOT exist (SELECT p.ppmlemma FROM parsedinfl p WHERE l.ppmslemma=p.ppmslemma AND p.mslemma=l.mslemma AND p.uk1pi=l.uk1pi AND p.ppslemml=''L'') into cursor temp1', 693, 21, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PTCMLEXEME          ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM ptcmlexeme l WHERE NOT exist (SELECT p.ptcmslemma FROM parsedinfl p WHERE l.ptcmlemma=p.ptcmlemma AND p.uk1pi=l.uk1pi AND p.ptclemml=''L'') into cursor temp1', 727, 22, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PTCMLEXEME          ', N'UK1PTCSMPL', N'PTCSMPL             ', N'SELECT a.* FROM ptcmlexeme a LEFT OUTER JOIN ptcsmpl m ON a.ptcmslemma=m.ptcmslemma AND a.uk1ptcsmpl=m.uk1ptcsmpl WHERE ISNULL(m.ptcmslemma) into cursor temp1', 729, 23, N'It is natural to see ptcmlexeme having a dual FK relation with ptcsmpl on uk1ptcsmpl and ptcmslemma both.
However this does not occur in dualfkey because the second relation is not multi-col.
Even if dual 1-col relations did occur in dualfkey, the ptcmslemma UK on mssmpl is conditional (lxclass<>''N'')
It is true that this condition is met in ptcsmpl, but conditional relations do not lead to a validation in dualfkey-dualfkey2.

SELECT b.ptcmlemma,a.uk1ptcsmpl FROM ptcsmpl a,ptcmlexeme b,parsedinfl p WHERE a.ptcmslemma=b.ptcmslemma AND p.ptclemml=''L'' AND p.ptcmlemma=b.ptcmlemma AND p.cjug=a.cjug INTO CURSOR temp1
INDEX ON ptcmlemma TAG ptcmlemma
SELECT ptcmlexeme
SET RELATION TO ptcmlemma INTO temp1
REPLACE ALL uk1ptcsmpl WITH temp1.uk1ptcsmpl');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PTCSMPL             ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM ptcsmpl l WHERE NOT exist (SELECT p.ptcmslemma FROM parsedinfl p WHERE l.ptcmslemma=p.ptcmslemma AND p.btype=l.btype AND p.uk1pi=l.uk1pi AND p.ptcslemml=''L'') into cursor temp1', 739, 24, N'It is natural to see ptcsmpl having a dual FK relation with ppsmpl on uk1ppsmpl and mslemma both.
However this does not occur in dualfkey because the second relation is not multi-col.
Even if dual 1-col relations did occur in dualfkey, the mslemma UK on mssmpl is conditional (lxclass<>''N'')
It is true that this condition is met in ptcsmpl, but conditional relations do not lead to a validation in dualfkey-dualfkey2.');

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'PTCSMPL             ', N'UK1PPSMPL ', N'PPSMPL              ', N'SELECT a.* FROM ptcsmpl a LEFT OUTER JOIN ppsmpl m ON a.ppmslemma=m.ppmslemma and a.cjug=m.cjug and a.ppart=m.ppart AND a.uk1ppsmpl=m.uk1ppsmpl WHERE ISNULL(m.mslemma) into cursor temp1', 740, 25, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'SSMPL               ', N'UK1PI     ', N'PARSEDINFL          ', N'SELECT l.* FROM ssmpl l WHERE NOT exist (SELECT p.sslemma FROM parsedinfl p WHERE l.sslemma=p.sslemma AND p.ssart=l.ssart AND p.uk1pi=l.uk1pi AND p.sslemml=''L'') into cursor temp1', 844, 26, NULL);

INSERT INTO [sglfkey] ([FILNAM], [FK], [PFILNAM], [SGLFKSQL], [FKEY1COL], [PRK1SGLFK], [COMMENT]) VALUES (N'WSTAT5              ', N'WSTATNUM  ', N'WSTAT               ', N'SELECT a.* FROM unit a WHERE NOT exist (SELECT g.unit FROM gnt g WHERE a.unit=g.unit AND a.is=g.is) into cursor temp1', 975, 27, NULL);

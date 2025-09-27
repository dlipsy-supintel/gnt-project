INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (1, N'EGENETO with infinitive subject                                                 ', N'EGENETO with main clause subject has a temporal phrase immediately following EGENETO and preceding the subject. The AdvP is usually  EN with the infinitival OP, but may be a OTE clause. The EGENETO construction with the infinitive subject  also usually has a temporal clause, usually in EN with the infinitive, but not as a requirement.', N'SELECT a.gntnum,b.gntnum as gntnum2,c.gntnum as gntnum3 FROM gnt a INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.class=''n'' LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND c.dfunc=''B'' WHERE a.word=''EGENETO '' into cursor temp1

sele distinct gntnum from temp1 into cursor temp2
SELECT 1 as consttyp,001 as relconst,RECNO() as constgrp,1 as constp,gntnum FROM temp2 INTO CURSOR temp3
SELECT * from temp3 union SELECT 1 as consttyp,001 as relconst,a.constgrp,2 as constp,b.gntnum2 as gntnum FROM temp3 a,temp1 b WHERE a.gntnum=b.gntnum union SELECT 1 as consttyp,001 as relconst,a.constgrp,3 as constp,b.gntnum3 as gntnum FROM temp3 a,temp1 b WHERE a.gntnum=b.gntnum and not isnul(b.gntnum3) INTO dbf tempdbf1a
', N'          ', 20);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (2, N'EGENETO with adverbial EN and infinitive OP or OTE, and main clause subject.    ', NULL, N'SELECT a.gntnum,b.gntnum as gntnum2,x.gntnum as gntnum3 from gnt a,gnt b,gnt x WHERE  a.word=''EGENETO'' AND a.gntnum=b.hdptr AND b.report=''SUBJ'' AND b.class=''f'' AND a.gntnum+1=x.gntnum AND LEFT(x.lemma,3)$''EN ,OTE'' AND b.report=''SUBJ1'' INTO CURSOR temp1
sele distinct gntnum from temp1 into cursor temp2
SELECT 2 as consttyp,001 as relconst,RECNO() as constgrp,1 as constp,gntnum FROM temp2 INTO CURSOR temp3
SELECT * from temp3 union SELECT 2 as consttyp,001 as relconst,a.constgrp,2 as constp,b.gntnum2 as gntnum FROM temp3 a,temp1 b WHERE a.gntnum=b.gntnum union SELECT 2 as consttyp,001 as relconst,a.constgrp,3 as constp,b.gntnum3 as gntnum FROM temp3 a,temp1 b WHERE a.gntnum=b.gntnum INTO dbf tempdbf1a', N'          ', 11);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (3, N'OU MJ SUBJUNCTIVE                                                               ', NULL, N'SELECT 3 as consttyp,001 as relconst,000 as constgrp,b.gntnum as gntnumo,c.gntnum as gntnumm,a.* from gnt a,gnt b,gnt c  WHERE a.mood=''S'' AND a.gntnum=b.hdptr AND a.gntnum=c.hdptr AND b.negmo=''O'' AND c.negmo=''M'' AND b.gntnum+1=c.gntnum INTO dbf tempdbf1b
REPLACE ALL constgrp with recno()
SELECT consttyp,relconst,constgrp,1 as constp,gntnum FROM tempdbf1b;
	UNION SELECT consttyp,relconst,constgrp,2 as constp,gntnumo as gntnum FROM tempdbf1b;
	UNION SELECT consttyp,relconst,constgrp,3 as constp,gntnumm as gntnum FROM tempdbf1b;
	INTO dbf tempdbf1a
', N'          ', 33);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (4, N'mood                                                                            ', NULL, N'SELECT 4 as consttyp,a.roword as relconst,00000 as constgrp,1 as constp,b.gntnum FROM gnt b,mood a WHERE a.mood=b.mood AND b.report>'' '' ORDER BY a.roword,b.gntnum INTO dbf tempdbf1a
*initial absolute constgrp within consttyp
REPLACE ALL constgrp WITH RECNO() &&one consgrp per verb
*separate them into the 6 moods
sele relconst,min(constgrp) as constgrp from tempdbf1a group by relconst into cursor temp1
INDEX ON relconst TAG relconst
sele tempdbf1a 
SET RELATION TO  relconst INTO temp1
REPLACE ALL constgrp WITH constgrp+1-temp1.constgrp && relativize the constgrp within consttyp-relconst=const
*create the value-based const labels for the 6 moods
SELECT 4 as consttyp,roword+00000 as relconst,PADR(mdesc,80) as partdesc FROM mood INTO dbf tempdbf1e
sele * from tempdbf1e into dbf tempdbf1f
', N'MOOD      ', 8971);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (5, N'clauses with adverbial AN/EAN                                                   ', NULL, N'SELECT 5 as consttyp,0001 as relconst,00000 as constgrp,b.gntnum as eangntnum,a.gntnum from gnt a INNER JOIN gnt b ON (b.lemma=''AN '' OR b.lemma=''EAN '') AND a.periodcmpl=''P'' AND a.gntnum=b.mcptr ORDER BY a.gntnum INTO dbf tempdbf1b
replace all constgrp with RECNO()
SELECT consttyp,relconst,constgrp,1 as constp,gntnum FROM tempdbf1b ;
	UNION SELECT consttyp,relconst,constgrp,2 as constp,eangntnum as gntnum FROM tempdbf1b;
	INTO dbf tempdbf1a

return

SELECT 5 as consttyp,0001 as relconst,00000 as constgrp,IIF(ISNULL(c.lemma),SPACE(26),c.lemma) as lemma,b.report as ereport,IIF(ISNULL(c.gntnum),000000,c.gntnum) as subgntnum,b.gntnum as eangntnum,a.gntnum,a.mood,a.claustyp,a.mclauftyp,a.acfpair,a.grel,a.report from gnt a INNER JOIN gnt b ON (b.lemma=''AN '' OR b.lemma=''EAN '') AND a.periodcmpl=''P'' AND a.gntnum=b.mcptr ;
	LEFT OUTER JOIN gnt c ON a.gntnum=c.hdptr AND c.report=''SCONJ'' AND b.gntnum<>c.gntnum INTO CURSOR temp1
SELECT consttyp,relconst,constgrp,0001 as constp,gntnum from temp1 where claustyp=''S'' and empty(lemma) and ereport=''SCONJ'' order by gntnum into dbf tempdbf1b
replace all constgrp with RECNO()
SELECT a.consttyp,a.relconst,a.constgrp,0002 as constp,b.eangntnum as gntnum from tempdbf1b a,temp1 b where a.gntnum=b.gntnum;
	union select * from tempdbf1b into dbf tempdbf1a', N'          ', 252);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (6, N'subordinator clauses                                                            ', N'scope: gnt.claustyp=''S''', N'SELECT a.gntnum,b.lemma,b.gntnum as sgntnum FROM gnt a,gnt b,corresp c WHERE a.claustyp=''S'' AND a.gntnum=c.gntnum AND c.subgntnum=b.gntnum AND b.report=''SCONJ'' AND b.phras2<>''RESUM'' INTO CURSOR temp1
sele distinct lemma from temp1 into cursor temp2
sele lemma,recno() as relconst from temp2 into cursor temp3
sele 6 as consttyp,a.relconst,1 as constp,b.gntnum  from temp3 a,temp1 b where a.lemma=b.lemma order by a.relconst,b.gntnum into cursor temp4
sele *,recno() as constgrp from temp4 into cursor temp4
sele consttyp,relconst,constgrp,constp,gntnum from temp4;
	union sele a.consttyp,a.relconst,a.constgrp,2 as constp,b.sgntnum from temp4 a,temp1 b where a.gntnum=b.gntnum;
	into dbf tempdbf1a
SELECT 6 as consttyp,relconst,PADR(lemma,80) as partdesc FROM temp3 INTO dbf tempdbf1e
SELECT tempdbf1f
APPEND FROM tempdbf1e



return

*This program uses temp1 from the previous EAN program consttyp=5
SELECT consttyp,relconst,constgrp,0001 as constp,gntnum from temp1 where ereport<>''SCONJ'' order by gntnum into dbf tempdbf1b
replace all constgrp with RECNO()
SELECT a.consttyp,a.relconst,a.constgrp,0002 as constp,b.eangntnum as gntnum from tempdbf1b a,temp1 b where a.gntnum=b.gntnum;
	a.consttyp,a.relconst,a.constgrp,0003 as constp,b.eangntnum as gntnum from tempdbf1b a,temp1 b where a.gntnum=b.gntnum;
	union select * from tempdbf1b into dbf tempdbf1a', N'          ', 2560);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (7, N'clause type                                                                     ', NULL, N'SELECT 7 as consttyp,a.roword as relconst,00000 as constgrp,1 as constp,b.gntnum FROM gnt b,claustyp a WHERE a.claustyp=b.claustyp AND b.report>'' '' ORDER BY a.roword,b.gntnum INTO dbf tempdbf1a
*initial absolute constgrp within consttyp
REPLACE ALL constgrp WITH RECNO() &&one consgrp per verb
*separate them into the 4 claustyps
sele relconst,min(constgrp) as constgrp from tempdbf1a group by relconst into cursor temp1
INDEX ON relconst TAG relconst
sele tempdbf1a 
SET RELATION TO  relconst INTO temp1
REPLACE ALL constgrp WITH constgrp+1-temp1.constgrp && relativize the constgrp within consttyp-relconst=const
*create the value-based const labels for the 6 claustyps
SELECT 7 as consttyp,roword as relconst,PADR(descr,80) as partdesc FROM claustyp INTO dbf tempdbf1e
SELECT tempdbf1f
APPEND FROM tempdbf1e
', N'CLAUSTYP  ', 5834);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (8, N'report                                                                          ', NULL, N'SELECT 8 as consttyp,r.roword3 as relconst,b.gntnum,b.hdptr FROM gnt b,report r WHERE r.report=b.report AND b.periodcmpl=''P'' ORDER BY r.roword3,b.gntnum INTO cursor temp1
sele consttyp,relconst,recno() as constgrp,1 as constp,gntnum from temp1 into dbf tempdbf1b
sele relconst,min(constgrp) as constgrp from tempdbf1b group by relconst into cursor temp2
INDEX ON relconst TAG relconst
sele tempdbf1b
SET RELATION TO  relconst INTO temp2
REPLACE ALL constgrp WITH constgrp+1-temp2.constgrp && relativize the constgrp within consttyp-relconst=const
sele * from tempdbf1b;
	union sele a.consttyp,a.relconst,b.constgrp,2 as constp,a.hdptr as gntnum from temp1 a,tempdbf1b b;
	where a.gntnum=b.gntnum and a.hdptr>0 into dbf tempdbf1a
*create the value-based const labels for the 6 moods
SELECT 8 as consttyp,roword3 as relconst,descr as partdesc FROM report INTO dbf tempdbf1e
sele tempdbf1f
append from tempdbf1e
', N'REPORT    ', 82124);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (9, N'class                                                                           ', NULL, N'SELECT 9 as consttyp,a.roword as relconst,00000 as constgrp,1 as constp,b.gntnum FROM gnt b,class a WHERE a.class=b.class AND periodcmpl=''P'' ORDER BY a.roword,b.gntnum INTO dbf tempdbf1a
*initial absolute constgrp within consttyp
REPLACE ALL constgrp WITH RECNO() &&one consgrp per verb
*separate them into the 14 classses
sele relconst,min(constgrp) as constgrp from tempdbf1a group by relconst into cursor temp1
INDEX ON relconst TAG relconst
sele tempdbf1a 
SET RELATION TO  relconst INTO temp1
REPLACE ALL constgrp WITH constgrp+1-temp1.constgrp && relativize the constgrp within consttyp-relconst=const
*create the value-based const labels for the 14 classses
SELECT 9 as consttyp,roword+00000 as relconst,padr(classname,80) as partdesc FROM class INTO dbf tempdbf1e
sele tempdbf1f
append from tempdbf1e
', N'CLASS     ', 42641);

INSERT INTO [consttyp] ([CONSTTYP], [DESCR], [COMMENT], [CONSTPRG], [COLNAM], [CNT]) VALUES (10, N'interrogative word                                                              ', NULL, N'SELECT 10 as consttyp,00001 as relconst,00000 as constgrp,1 as constp,b.gntnum FROM gnt b,imarkerxr a WHERE a.mgntnum=b.gntnum AND periodcmpl=''P'' ORDER BY b.gntnum INTO dbf tempdbf1a
*initial absolute constgrp within consttyp
REPLACE ALL constgrp WITH RECNO() &&one consgrp per verb
*separate them into the 14 classses
sele relconst,min(constgrp) as constgrp from tempdbf1a group by relconst into cursor temp1
INDEX ON relconst TAG relconst
sele tempdbf1a 
SET RELATION TO  relconst INTO temp1
REPLACE ALL constgrp WITH constgrp+1-temp1.constgrp && relativize the constgrp within consttyp-relconst=const
*create the value-based const labels for the 14 classses
SELECT 9 as consttyp,roword+00000 as relconst,padr(classname,80) as partdesc FROM class INTO dbf tempdbf1e
sele tempdbf1f
append from tempdbf1e
', N'          ', 263);

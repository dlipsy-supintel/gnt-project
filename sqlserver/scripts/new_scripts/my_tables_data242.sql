INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'CHIEFPD   ', N'GNTNUM    ', N'          ', N'1', 1, 976, N'SELECT c.word,c.report,c.acfpair,b.acfpair,p.acdfunc,a.predtyp2,a.* FROM gnt a INNER JOIN report r ON r.report=a.report ;
	LEFT OUTER JOIN predtyp2 p ON a.predtyp2=p.predtyp2;
	LEFT OUTER JOIN gnt b ON a.chiefpd=b.gntnum;
	LEFT OUTER JOIN gnt c on a.gntnum=c.hdptr and not LEFT(c.acfpair,1)$''VSC'' AND RIGHT(c.acfpair,1)=''V'';
	WHERE a.periodcmpl=''P'' AND a.lxcat=''V'' AND not isnul(c.gntnum) AND (ISNULL(b.gntnum) OR NOT ISNULL(b.gntnum) AND b.acfpair<>p.acdfunc)
Any verb in a completed sentence should have chiefpd>0 pointing to a dependent, unless there is no predicate,
	and the acdfunc of the dependent should match the licenced acdfunc of the predtyp2.
', N'SELECT c.word,c.report,c.acfpair,b.acfpair,p.acdfunc,a.predtyp2,a.* FROM gnt a INNER JOIN report r ON r.report=a.report LEFT OUTER JOIN predtyp2 p ON a.predtyp2=p.predtyp2 LEFT OUTER JOIN gnt b ON a.chiefpd=b.gntnum LEFT OUTER JOIN gnt c on a.gntnum=c.hdptr and not LEFT(c.acfpair,1)$''VSC'' AND RIGHT(c.acfpair,1)=''V'' WHERE a.periodcmpl=''P'' AND a.lxcat=''V'' AND not isnul(c.gntnum) AND (ISNULL(b.gntnum) OR NOT ISNULL(b.gntnum) AND b.acfpair<>p.acdfunc) into cursor temp2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'EMOS      ', N'GNTNUM    ', N'          ', N'1', 2, 996, N'SELECT b.emos,a.class,a.dfunc,a.word,l.pronadj,b.refcmpl,b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.emos AND b.emos>9 AND b.lemma=l.lemma AND l.pronadj=''p'' AND b.report>'' '' AND b.class=''J'' AND (a.dfunc<>''S'' AND a.class<>''N'')
If emos>0 it is a personal adjective (if refcmpl=R it must be nonzero).
If emos>9 it must refer to a substantival source.', N'SELECT b.emos,a.class,a.dfunc,a.word,l.pronadj,b.refcmpl,b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.emos AND b.emos>9 AND b.lemma=l.lemma AND l.pronadj=''p'' AND b.report>'' '' AND b.class=''J'' AND (a.dfunc<>''S'' AND a.class<>''N'') into cursor temp2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'EPTR      ', N'GNTNUM    ', N'          ', N'1', 3, 997, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'EQPTR     ', N'GNTNUM    ', N'          ', N'1', 4, 998, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'EQPTR2    ', N'GNTNUM    ', N'          ', N'1', 5, 999, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'HDPTR     ', N'GNTNUM    ', N'          ', N'1', 6, 1016, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'KAIGRP    ', N'GNTNUM    ', N'          ', N'1', 7, 1028, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'MCPTR     ', N'GNTNUM    ', N'          ', N'1', 8, 1039, N'SELECT a.* FROM gnt a WHERE kaigrp>0 AND dfunc<>''C'' AND NOT exist(SELECT b.gntnum FROM gnt b WHERE a.kaigrp=b.kaigrp AND b.kaigrp=b.gntnum AND b.kairn=1)
The kaigrp of a conjunct must point to the first conjunct in the coordinate construction.', N'SELECT a.* FROM gnt a WHERE kaigrp>0 AND dfunc<>''C'' AND NOT exist(SELECT b.gntnum FROM gnt b WHERE a.kaigrp=b.kaigrp AND b.kaigrp=b.gntnum AND b.kairn=1) into cursor temp2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'MFPTR     ', N'GNTNUM    ', N'          ', N'1', 9, 1040, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'MVPTR     ', N'GNTNUM    ', N'          ', N'1', 10, 1045, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'OCTHANPTR ', N'GNTNUM    ', N'          ', N'1', 11, 1051, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'OGNTNUM   ', N'GNTNUM    ', N'          ', N'1', 12, 1052, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'OSRCPTR   ', N'GNTNUM    ', N'          ', N'1', 13, 1055, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'POINT2    ', N'GNTNUM    ', N'          ', N'1', 14, 1061, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'POINT3    ', N'GNTNUM    ', N'          ', N'1', 15, 1062, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'REFADV    ', N'GNTNUM    ', N'          ', N'1', 16, 1070, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'RPTR      ', N'GNTNUM    ', N'          ', N'1', 17, 1077, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'SRCPTR    ', N'GNTNUM    ', N'          ', N'1', 18, 1088, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'SRCPTR2   ', N'GNTNUM    ', N'          ', N'1', 19, 1089, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'TGNTNUM   ', N'GNTNUM    ', N'          ', N'1', 20, 1095, N'SELECT * FROM gnt WHERE gntnum>400000 AND class>'' '' AND NOT tgntnum in (SELECT gntnum FROM gnt WHERE gntnum<200000)
The transformation rows must point back to a real row.', N'SELECT * FROM gnt WHERE gntnum>400000 AND class>'' '' AND NOT tgntnum in (SELECT gntnum FROM gnt WHERE gntnum<200000) into cursor temp2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'CNSTPART5           ', N'GNTNUM    ', N'CNSTGRP   ', N'CNSTNUM   ', N'2', 21, 424, N'SELECT CNSTGRP,GNTNUM,CNSTNUM,COUNT(*) FROM CNSTPART5 GROUP BY CNSTGRP,GNTNUM,CNSTNUM HAVING COUNT(*)>1 INTO CURSOR TEMP1', N'SELECT CNSTGRP,GNTNUM,CNSTNUM FROM CNSTPART5 GROUP BY CNSTGRP,GNTNUM,CNSTNUM HAVING COUNT(*)>1 union SELECT CNSTGRP,GNTNUM,CNSTNUM FROM CNSTPART5 where not gntnum in (sele gntnum from gnt) INTO CURSOR TEMP2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'CORRESP             ', N'SUBGNTNUM ', N'GNTNUM    ', N'          ', N'2', 22, 608, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'DISC                ', N'GNTNUM    ', N'DISCEXPRES', N'DISCSTRUHD', N'2', 23, 679, N'SELECT b.eqptr,b.eqptr2,d.* FROM disc d LEFT OUTER JOIN gnt a ON d.discexpres=a.gntnum LEFT OUTER JOIN gnt b ON d.discstruhd=b.gntnum;
	LEFT OUTER JOIN gnt c ON d.gntnum=c.gntnum;
	WHERE ISNULL(a.gntnum) OR ISNULL(b.gntnum) OR ISNULL(c.gntnum) OR a.senp=b.senp AND a.gntnum<>b.hdptr OR a.senp<>b.senp AND b.eqptr<>d.discexpres AND b.eqptr2<>d.discexpres
The disc.dbf row must have gnt matches on all three word columns.
If the discourse expression is in the same sentence as the discourse structure head
	then it is internal and must be the head of the discourse structure.
If the discourse expression is in a diffferent sentence from the discourse structure head
	then it is extended and that head (in b) must have eqptr or eqptr2 pointing to the discourse expression.
That is how extended discourse gets connected to its discourse expression (control word).', N'SELECT b.eqptr,b.eqptr2,d.* FROM disc d LEFT OUTER JOIN gnt a ON d.discexpres=a.gntnum LEFT OUTER JOIN gnt b ON d.discstruhd=b.gntnum LEFT OUTER JOIN gnt c ON d.gntnum=c.gntnum WHERE ISNULL(a.gntnum) OR ISNULL(b.gntnum) OR ISNULL(c.gntnum) OR a.senp=b.senp AND a.gntnum<>b.hdptr OR a.senp<>b.senp AND b.eqptr<>d.discexpres AND b.eqptr2<>d.discexpres into cursor temp2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'EAN                 ', N'SUBGNTNUM ', N'EANGNTNUM ', N'GNTNUM    ', N'2', 24, 735, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'HIERPAIR            ', N'SUBGNTNUM ', N'GNTNUM    ', N'          ', N'2', 25, 1232, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'HIERPAIR            ', N'SUBGNTNUM2', N'GNTNUM2   ', N'          ', N'2', 26, 1233, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'IMARKERXR           ', N'IMARKER   ', N'MGNTNUM   ', N'          ', N'2', 27, 1271, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'MENSIGNED           ', N'MENSIGNED ', N'MENSIGN   ', N'MENGRP    ', N'2', 28, 1612, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'NEGREL              ', N'NEGHD     ', N'GNTNUM    ', N'          ', N'2', 29, 1749, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'OTHERELS            ', N'SUBGNTNUM ', N'GNTNUM    ', N'          ', N'2', 30, 1830, N'7Sep19
Although the use of otherels.dbf is very diminished, it is critical for the report in distal corresp.dbf
Only the 10 rows with othereltyp=D are used.
', NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'QMARKXR             ', N'QMARK     ', N'MGNTNUM   ', N'          ', N'2', 31, 2203, N'SELECT a.* FROM qmarkxr a,gnt b,gnt c WHERE a.qmark=b.gntnum AND a.mgntnum=c.gntnum AND b.senp<>c.senp INTO CURSOR temp2
The qmark is usually in the mgntnum marker structure, but not always or even in the same independent structure, but it must be in the same sentence.
', N'SELECT a.* FROM qmarkxr a,gnt b,gnt c WHERE a.qmark=b.gntnum AND a.mgntnum=c.gntnum AND b.senp<>c.senp INTO CURSOR temp2');

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'REFNAM              ', N'DPTR      ', N'REFID     ', N'          ', N'2', 32, 2231, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'REFNAM              ', N'DPTR2     ', N'REFID     ', N'          ', N'2', 33, 2232, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'REFNAM              ', N'REFID     ', N'LEMID     ', N'          ', N'2', 34, 2244, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'STRUCBLOC           ', N'SUBGNTNUM ', N'GNTNUM    ', N'          ', N'2', 35, 2511, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'STRUCBLOC           ', N'SUBGNTNUM2', N'GNTNUM2   ', N'          ', N'2', 36, 2512, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'STRUCSTATS          ', N'MNREC2    ', N'GNTNUM2   ', N'          ', N'2', 37, 2515, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'STRUCSTATS          ', N'MXREC2    ', N'GNTNUM2   ', N'          ', N'2', 38, 2516, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'SUBORDMOODEXCEP     ', N'SUBGNTNUM ', N'GNTNUM    ', N'          ', N'2', 39, 2619, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'VPFCOMPON_XREF      ', N'DC1GNTNUM ', N'GNTNUM    ', N'          ', N'2', 40, 2953, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'ISRN      ', N'IS        ', N'          ', N'3', 41, 1026, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'KAIRN     ', N'KAIGRP    ', N'          ', N'3', 42, 1029, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'SENRN     ', N'SENP      ', N'          ', N'3', 43, 1084, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'SIBRN     ', N'HDPTR     ', N'          ', N'3', 44, 1086, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'GNT                 ', N'UNITRN    ', N'UNIT      ', N'          ', N'3', 45, 1111, NULL, NULL);

INSERT INTO [wwrel] ([FILNAM], [COLNAM], [GRPCOLNAM], [PCOLNAM], [WWRELTYP], [ROWORD], [FCOLNUM], [COMMENT], [WWRELSQL]) VALUES (N'HIERPAIR            ', N'STRUCRN   ', N'GNTNUM    ', N'          ', N'3', 46, 1231, NULL, NULL);

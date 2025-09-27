INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'FCOLNUM   ', NULL, N'SELECT fcolnam
SET ORDER TO fcolnam
kfcolnum=0
SCAN
	kfcolnum=kfcolnum+1
	replace fcolnum with kfcolnum
ENDSCAN
SELECT ukcolnam
SET RELATION TO filnam+colnam INTO fcolnam
REPLACE ALL fcolnum WITH fcolnam.fcolnum

SELECT vvempty
SET RELATION TO filnam+colnam INTO fcolnam
REPLACE ALL fcolnum WITH fcolnam.fcolnum

SELECT subsystfcolnam
SET RELATION TO filnam+colnam INTO fcolnam
REPLACE ALL fcolnum WITH fcolnam.fcolnum

SELECT nonnorm
SET RELATION TO filnam+colnam INTO fcolnam
REPLACE ALL fcolnum WITH fcolnam.fcolnum
', N'FILNAM,COLNAM    ', N'FILNAM+COLNAM', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'SUBDECL3GN', NULL, N'SELECT subdecl3gn
SET ORDER TO ID   && SUBDECL3G+GEND

SELECT subdecl3g_CLASSGEND
SET RELATION TO subdecl3g+gend INTO subdecl3gn
REPLACE ALL subdecl3gn WITH subdecl3gn.subdecl3gn
*REPLACE subdecl3gn WITH subdecl3gn.subdecl3gn FOR not subdecl3gn.subdecl3gn>0

SELECT subdecl3g_termin
SET RELATION TO subdecl3g+gend INTO subdecl3gn
REPLACE ALL subdecl3gn WITH subdecl3gn.subdecl3gn
*REPLACE subdecl3gn WITH subdecl3gn.subdecl3gn FOR subdecl3gn.subdecl3gn>0

SELECT parsedinfl
SET RELATION TO subdecl3g+gend INTO subdecl3gn
REPLACE ALL subdecl3gn WITH subdecl3gn.subdecl3gn
', N'SUBDECL3G,GEND      ', N'SUBDECL3G+GEND', 2);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'SUBDECL3GT', NULL, N'*BROWSE LAST FOR colnam=''SUBDECL '' or colnam=''TERMIN '' OR colnam=''NUMB'' OR colnam=''CASE ''


SELECT subdecl3g_termin
SET ORDER TO ID1   && SUBDECL3G+GEND+NUMB+CASE

SELECT parsedinfl
SET relation TO subdecl3g+GEND+NUMB+CASE into subdecl3g_termin
REPLACE ALL subdecl3gt with subdecl3g_termin.subdecl3gt

', N'SUBDECL3G,GEND,NUMB,CASE      ', N'SUBDECL3G+GEND+NUMB+CASE', 2);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'SUBDECLCG ', NULL, N'*SELECT DISTINCT gend,0 as roword FROM mlxdeclgnd INTO dbf tempdbf1
*replace roword with 1 for gend=''M''
*replace roword with 2 for gend=''F''
*replace roword with 3 for gend=''N''
*SELECT b.mlxdecl,b.class,b.gend FROM mlxdecl a,mlxdecl_classgend b, class c,tempdbf1 g WHERE a.mlxdecl=b.mlxdecl and b.class=c.class AND b.gend=g.gend ;
	ORDER BY a.roword,c.roword,g.roword INTO CURSOR temp1
*SELECT *,RECNO() as mlxdeclcg FROM temp1 INTO CURSOR temp2
*INDEX ON mlxdecl+class+gend TAG id
*SELECT mlxdecl_classgend
*SET RELATION TO mlxdecl+class+gend INTO temp2
*REPLACE ALL mlxdeclcg WITH temp2.mlxdeclcg

*INDEX ON mlxdecl+class+gend TAG id

SELECT subdecl3g_classgend
SET ORDER TO UK1   && SUBDECL3G+CLASS+GEND

sele parsedinfl
SET RELATION TO subdecl3g+class+gend INTO subdecl3g_classgend
REPLACE ALL subdeclcg with subdecl3g_classgend.subdeclcg

', N'SUBDECL3G,CLASS,GEND      ', N'SUBDECL3G+CLASS+GEND', 2);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1AUG    ', NULL, N'SELECT augment
SET ORDER TO augment   && AUG1+AUG2
knum=1
SCAN
	replace uk1aug WITH knum
	knum=knum+1
ENDSCAN

SELECT parsedinfl
SET RELATION TO aug1+aug2 INTO augment
REPLACE ALL uk1aug WITH augment.uk1aug
', N'AUG1,AUG2      ', N'AUG1+AUG2', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1AUGT   ', NULL, NULL, N'PPMLEMMA,TRUNK,AUG,MART      ', N'PPMLEMMA+TRUNK+AUG+MART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1BTYPDCL', NULL, N'*entire routine redone from scratch 11Sep16 when weeded cjug_termin was shortened/recreated to reflect parsedinfl as complete child
SELECT btypesubdecl3g
SET ORDER TO UK1   && BTYPE+SUBDECL3G

*all 6 child tables show up in fcolnam; five of them (but not mlexeme) show up in dualfkey
SELECT btype
SET RELATION TO btype+subdecl3g INTO btypesubdecl3g
REPLACE ALL uk1btypdcl WITH btypesubdecl3g.uk1btypdcl

SELECT cjug_termin
SET RELATION TO btype+subdecl3g INTO btypesubdecl3g
REPLACE ALL uk1btypdcl WITH btypesubdecl3g.uk1btypdcl

SELECt parsedinfl
SET RELATION TO btype+subdecl3g INTO btypesubdecl3g
REPLACE ALL uk1btypdcl WITH btypesubdecl3g.uk1btypdcl

SELECT ptcsmpl
SET RELATION TO btype+subdecl3g INTO btypesubdecl3g
REPLACE ALL uk1btypdcl WITH btypesubdecl3g.uk1btypdcl

SELECT mlexeme
SET RELATION TO btype+subdecl3g INTO btypesubdecl3g
REPLACE ALL uk1btypdcl WITH btypesubdecl3g.uk1btypdcl

SELECT back_subdecl3g
SET RELATION TO btype+subdecl3g INTO btypesubdecl3g
REPLACE ALL uk1btypdcl WITH btypesubdecl3g.uk1btypdcl

*What uk1btypdcl represents in mlexeme is hard to grasp since btype is not in mlexeme nor is subdecl3g.
*Mlexeme.mlxdecl represents subdecl3g, andthe inherited msmpl.dbtype represents btype.
*Most btype are in participles but msmpl.dbtype is only for class=NJo, not for V.
*The question is whether uk1btypdcl should not be normalized at msmpl instead.
*It appears that since mlxdecl differs from mslxdecl, it could be "normalized" at either level.
*The normal sequence for populating mlexeme.uk1btypdcl, rather than the parent dependent routine below,
	is to first populate parsedinfl.uk1btypdcl with this routine in maintuk1.dbf
	and then run morphchain to recreate mlexeme.dbf.

*The method is to chery-pick the parsedinfl row to select the uk1btypdcl.
SELECT b.* from mlexeme b,msmpl a, btypesubdecl3g c ;
	WHERE b.mlxdecl=c.subdecl3g AND a.dbtype=c.btype AND a.mslemma=b.mslemma AND a.mart=b.mart AND a.dbtype>'' '' ;
	INTO CURSOR temp1
INDEX ON mlemma+mart TAG id
SELECT MLEXEME
SET RELATION TO mlemma+mart into temp1
REPLACE ALL uk1btypdcl WITH temp1.uk1btypdcl


', N'BTYPE,SUBDECL3G ', N'BTYPE+SUBDECL3G', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1CJUGT  ', NULL, N'SELE CJUG_TERMIN
SET ORDER TO CJUGTERMIN   && CJUG+PARS7+TERMIN

SELE MSCJUG_TERMIN
SET RELATION TO cjug+pars7+termin INTO cjug_termin
*REPLACE ALL uk1cjugt WITH cjug_termin.uk1cjugt FOR cjug_termin.uk1cjugt>0
REPLACE ALL uk1cjugt WITH cjug_termin.uk1cjugt

SELE PARSEDINFL
SET RELATION TO cjug+pars7+termin INTO cjug_termin
*REPLACE ALL uk1cjugt WITH cjug_termin.uk1cjugt FOR cjug_termin.uk1cjugt>0
REPLACE ALL uk1cjugt WITH cjug_termin.uk1cjugt

', N'CJUG,PARS7,TERMIN    ', N'CJUG+PARS7+TERMIN', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1CNSTP  ', NULL, N'sele cnstpmast
SET ORDER TO CNSTPMAST   && STR(CNSTNUM,3)+CNSTPART
knum=1
SCAN
	replace uk1cnstp WITH knum
	knum=knum+1
ENDSCAN

if used (''cnstpart5'')
	sele cnstpart5
else
	sele 0
	use cnstpart5
endif
SELECT cnstpart5
SET RELATION TO STR(CNSTNUM,3)+CNSTPART INTO cnstpmast
REPLACE ALL uk1cnstp WITH cnstpmast.uk1cnstp

if used (''cnstlem'')
	sele cnstlem
else
	sele 0
	use cnstlem
endif
SELECT cnstlem
SET RELATION TO STR(CNSTNUM,3)+CNSTPART INTO cnstpmast
REPLACE ALL uk1cnstp WITH cnstpmast.uk1cnstp

if used (''cnstpreport'')
	sele cnstpreport
else
	sele 0
	use cnstpreport
endif
SELECT cnstpreport
SET RELATION TO STR(CNSTNUM,3)+CNSTPART INTO cnstpmast
REPLACE ALL uk1cnstp WITH cnstpmast.uk1cnstp

if used (''cnstrules'')
	sele cnstrules
else
	sele 0
	use cnstrules
endif
SELECT cnstrules
SET RELATION TO STR(CNSTNUM,3)+CNSTPART INTO cnstpmast
REPLACE ALL uk1cnstp WITH cnstpmast.uk1cnstp

if used (''cnstpreport2'')
	sele cnstpreport2
else
	sele 0
	use cnstpreport2
endif
SELECT CNSTPREPORT2
SET RELATION TO STR(CNSTNUM,3)+CNSTPART INTO cnstpmast
REPLACE ALL uk1cnstp WITH cnstpmast.uk1cnstp
', N'CNSTNUM,CNSTPART  ', N'STR(CNSTNUM,3)+CNSTPART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1DIAC   ', NULL, N'IF USED(''diacrit_xref'')
	SELECT diacrit_xref
ELSE
	SELECT 0
	USE diacrit_xref
ENDIF
SET ORDER TO ID   && ACCENT+STR(ACC1POS,2)+UPPER+STR(ACC2POS,2)+STR(ELISION,1)+STR(IOTASPOS1,2)+STR(IOTASPOS2,2)+STR(DIERPOS,2)+BREATHER
SELECT infl

SET RELATION TO ACCENT+STR(ACC1POS,2)+UPPER+STR(ACC2POS,2)+STR(ELISION,1);
	+STR(IOTASPOS1,2)+STR(IOTASPOS2,2)+STR(DIERPOS,2)+BREATHER ;
	INTO diacrit_xref
replace ALL uk1diac WITH diacrit_xref.uk1diac

SET ORDER TO ID2   && FGACC+GCACCPOS+CAP+GCACCPOS2+GCELISION+ISUBPOS+ISUBPOS2+DIAERPOS+BREATHER

*index on FGACC+GCACCPOS+CAP+GCACCPOS2+GCELISION+ISUBPOS+ISUBPOS2+DIAERPOS+BREATHER   tag id2
sele gc2
set relation to FGACC1+GCACCPOS+CAP+GCACCPOS2+GCELISION+ISUBPOS+ISUBPOS2+DIAERPOS+BREATHER  into diacrit_xref
REPLACE ALL uk1diac with diacrit_xref.uk1diac

', N'ACCENT,ACC1POS,UPPER,ACC2POS,ELISION,IOTASPOS1,IOTASPOS2,DIERPOS,BREATHER  ', N'ACCENT+STR(ACC1POS,2)+UPPER+STR(ACC2POS,2)+STR(ELISION,1)+STR(IOTASPOS1,2)+STR(IOTASPOS2,2)+STR(DIERPOS,2)+BREATHER', 2);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1DUALFK ', N'*SELECT * FROM dualfkey order BY filnam,fk,pfilnam,puk,ukcols INTO dbf tempdbf1
', NULL, N'FKEY1COL,UK1DUALUK ', N'STR(FKEY1COL,4)+STR(UK1DUALUK,3)', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1DUALUK ', NULL, NULL, N'FILNAM,COLNAM,UKCOLS    ', N'FILNAM+COLNAM+UKCOLS', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1HLRS   ', NULL, N'SELECT * from hlemrepsem ORDER BY lemma,report,semfunc INTO dbf tempdbf1
REPLACE ALL uk1hlrs WITH RECNO()
SELECT * from tempdbf1 INTO dbf hlemrepsem
INDEX ON report+semfunc+lemma TAG id

*SELECT gnt
*SET RELATION TO REPORT+SEMFUNC+LEMMA INTO hlemrepsem
*REPLACE ALL uk1hlrs WITH hlemrepsem.uk1hlrs

*correct routine to repopulate gnt.uk1hlrs once syntxsql.sqlnum=1632 is error-free

sele a.lemma,b.report,b.semfunc,b.gntnum,l.uk1hlrs from gnt a INNER JOIN gnt b on a.gntnum=b.hdptr INNER JOIN report r ON r.report=b.report AND r.rl$''HB'' LEFT OUTER JOIN hlemrepsem l ON a.lemma=l.lemma AND b.report=l.report AND b.semfunc=l.semfunc where not ISNULL(l.report) into cursor temp1

INDEX on gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE ALL uk1hlrs WITH temp1.uk1hlrs
', N'report,semfunc,lemma', N'report+semfunc+lemma', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1LEX    ', NULL, N'SELECT * from parsedinfl where lxclass=''V'' and not empty(lemma) and not lemma+lexart in (sele lemma+lexart from lexemev) into cursor error1
IF RECCOUNT()>0
	wait window ''lemma in parsedinfl missing from lexemev'' nowait
	return
ENDIF

SELECT * from lexemev where not lemma+lexart in (sele lemma+lexart from parsedinfl WHERE lxclass=''V'') into cursor error1
IF RECCOUNT()>0
	wait window ''lemma in lexemev missing from parsedinfl'' nowait
	return
ENDIF

SELECT * from lexeme where not lemma+lexart in (sele lemma+lexart from parsedinfl) into cursor error3
IF RECCOUNT()>0
	wait window ''lemma in lexeme missing from parsedinfl'' nowait
	return
ENDIF

SELECT * from parsedinfl where not empty(lemma) and not lemma+lexart in (sele lemma+lexart from lexeme) into cursor error4
IF RECCOUNT()>0
	wait window ''lemma in parsedinfl missing from lexeme'' nowait
	return
ENDIF

SELECT * from gnt where lemma>'' '' AND not lemma+lexart in (sele lemma+lexart from parsedinfl) into cursor error5
IF RECCOUNT()>0
	wait window ''lemma in gnt missing from parsedinfl'' nowait
	return
ENDIF

*lexeme
SELECT lemma,lexart FROM lexeme ORDER BY lemma,lexart INTO CURSOR temp2
SELECT *,recno() as uk1lex from temp2 into cursor temp1
INDEX ON lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex

*gnt

INDEX ON lemma+lexart TAG lexeme
SELECT gnt
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex
INDEX ON uk1lex tag uk1lex

*parsedinfl
SELE PARSEDINFL    
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex

*lexemev
sele LEXEMEV   
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex

*lxrepdtrm
SELECT * from lxrepdtrm where lemma>'' '' AND not lemma+lexart in (sele lemma+lexart from parsedinfl) into cursor error6
IF RECCOUNT()>0
	wait window ''lemma in lxrepdtrm missing from parsedinfl'' nowait
	return
ENDIF
SELE LXREPDTRM           
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex

SELE PREDPOS_LEM_ADJTYP  
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex

SELECT LEMGOV_OPCASE       
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex

SELECT * from refnam where lemma>'' '' AND not lemma+lexart in (sele lemma+lexart from parsedinfl) into cursor error7
IF RECCOUNT()>0
	wait window ''lemma in refnam missing from parsedinfl'' nowait
	return
ENDIF
SELECT REFNAM
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1lex WITH temp1.uk1lex
', N'LEMMA,LEXART    ', N'LEMMA+LEXART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1LEXV   ', NULL, N'SELECT lexemev
SET ORDER TO LEXEMEV   && LEMMA+LEXART
x=1
scan
	replace uk1lexv with x
	x=x+1
endscan


*SELECT * from lexemev ORDER BY lemma,lexart INTO dbf tempdbf1
*SELECT * from tempdbf1 INTO dbf lexemev
*INDEX ON lemma tag lemma
*INDEX ON lemma+lexart TAG lexemev

*REPLACE ALL uk1lexv WITH RECNO()
*SET order TO lexemev
SET ORDER TO LEXEMEV   && LEMMA+LEXART
SELECT parsedinfl
SET RELATION TO lemma+lexart into lexemev
REPLACE ALL uk1lexv WITH lexemev.uk1lexv FOR lexemev.uk1lexv>0
', N'LEMMA,LEXART    ', N'LEMMA+LEXART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1LGOVOP ', NULL, N'*lemgov_caseder.uk1lgovop goes on the governing head in gnt, not on the complement.
SELECT a.lemma,b.caseder,b.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND b.caseder>'' ''  INTO CURSOR temp1
*10387
*redone 10Jun20
SELECT a.lemma,b.caseder,b.gntnum,l.uk1lgovop FROM gnt a,gnt b,lemgov_opcase l;
	WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND b.caseder>'' ''  ;
	and a.lemma=l.lemma and b.caseder=l.caseder INTO CURSOR temp1
*10387
INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE ALL uk1lgovop with temp1.uk1lgovop

*return

SELECT distinct a.lemma,b.caseder,a.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND b.caseder>'' ''  INTO CURSOR temp1
SELECT * from temp1 WHERE NOT lemma+caseder in (sele lemma+caseder FROM lemgov_opcase) into cursor add_row
if reccount()>0
	wait window ''Add Row''
	return
endif
SELECT lemma,caseder,count(*) FROM temp1 GROUP BY lemma,caseder INTO CURSOR temp2
SELECT *,RECNO() as uk1lgovop FROM temp2 INTO CURSOR temp3
INDEX ON lemma+caseder TAG  id
SELECT lemgov_opcase
SET RELATION TO lemma+caseder INTO temp3
REPLACE ALL uk1lgovop with temp3.uk1lgovop, cnt with temp3.cnt

*this routine puts uk1govop on the governing word, not on the acfpair=OP
SELECT a.*,b.uk1lgovop from temp1 a,lemgov_opcase b where a.lemma=b.lemma and a.caseder=b.caseder into cursor temp4
SELECT .*,b.uk1lgovop from temp1 a,lemgov_opcase b where a.lemma=b.lemma and a.caseder=b.caseder into cursor temp4

INDEX ON gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp4
REPLACE ALL uk1lgovop with temp4.uk1lgovop


*********Should gnt.uk1lgovop go on the governing word or on the governed complement? 
*********The governing word as given in the master LEMGOV_OPCASE.LEMMA.
*********While it is true that each governing lexeme may take more than one complement, the cases of those complements are always the same (sqlnum=1525).
*SELECT a.lemma,b.caseder,b.gntnum,a.gntnum as gntnum1 FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND b.caseder>'' ''  INTO CURSOR temp1
*SELECT gntnum1 FROM temp1 GROUP BY gntnum1 HAVING count(distinct caseder)>1

*SELECT a.gntnum FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.acfpair=''OP'' AND b.caseder>'' ''  group by a.gntnum having count(distinct b.caseder)>1 INTO CURSOR temp1
*SELECT gntnum1 FROM temp1 GROUP BY gntnum1 HAVING count(distinct caseder)>1
************here is the dualfkey validation (which could not be constructed programmatically in dualfkey.prg)
SELECT a.uk1lgovop,l.uk1lgovop,a.* from gnt a LEFT OUTER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''OP'';
	LEFT OUTER JOIN lemgov_opcase l ON a.lemma=l.lemma AND b.caseder=l.caseder AND a.uk1lgovop=l.uk1lgovop;
	WHERE NOT ISNULL(b.gntnum) AND ISNULL(l.caseder)
', N'LEMMA,LEXART,CASEDER   ', N'LEMMA+LEXART+CASEDER', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1LRS    ', NULL, N'SELECT lemrepsem
SET ORDER TO LEMREPSEM   && LEMMA+REPORT+SEMFUNC
knum=1
SCAN
	replace uk1lrs WITH knum
	knum=knum+1
ENDSCAN

SELECT gnt
SET RELATION TO LEMMA+REPORT+SEMFUNC INTO lemrepsem
REPLACE ALL uk1lrs WITH lemrepsem.uk1lrs
', N'LEMMA,REPORT,SEMFUNC   ', N'LEMMA+REPORT+SEMFUNC', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1MLEX   ', NULL, NULL, N'MLEMMA,MART      ', N'MLEMMA+MART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1MSCJUGT', NULL, N'SELECT mscjug_termin
UK=MSCJUG+PARS7+TERMIN
*INDEX ON MSCJUG+PARS7+TERMIN TAG MSCJUGT

sele parsedinfl
SET RELATION TO MSCJUG+PARS7+TERMIN  INTO mscjug_termin
REPLACE uk1mscjugt WITH mscjug_termin.uk1mscjugt FOR mscjug_termin.uk1mscjugt>0
', N'MSCJUG,PARS7,TERMIN    ', N'MSCJUG+PARS7+TERMIN', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1MSLXMLX', NULL, N'IF USED (''MSLXDECL_MLXDECL'')
	SELECT mslxdecl_mlxdecl
	SET ORDER TO ID
ELSE
	USE mslxdecl_mlxdecl in 0 ORDER id
ENDIF
SELECT parsedinfl
SET RELATION TO mslxdecl+mlxdecl INTO mslxdecl_mlxdecl
REPLACE ALL uk1mslxmlx WITH mslxdecl_mlxdecl.uk1mslxmlx
', N'MSLXDECL,MLXDECL   ', N'MSLXDECL+MLXDECL', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1MSMPL  ', NULL, NULL, N'MSLEMMA,MART      ', N'MSLEMMA+MART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PI     ', NULL, N'*parsedinfl.uk1pi
SELECT DISTINCT mword,pars7,lemma,lexart FROM parsedinfl INTO CURSOR temp1
SELECT *,RECNO() as uk1pi FROM temp1 INTO CURSOR temp2
INDEX ON mword+pars7+lemma+lexart TAG id
SELECT parsedinfl
SET RELATION to mword+pars7+lemma+lexart INTO temp2
REPLACE ALL uk1pi WITH temp2.uk1pi FOR temp2.uk1pi>0
INDEX ON uk1pi TAG uk1pi
INDEX ON mword+pars7+lemma+lexart TAG parsedinfl
INDEX ON mword+pars7+mlemma+mart TAG uk27


*gnt.uk1pi
SELECT PARSEDINFL
SET ORDER TO PARSEDINFL   && MWORD+PARS7+LEMMA+LEXART
SELECT gnt
SET RELATION TO ntword+pars7+lemma+lexart INTO parsedinfl
REPLACE uk1pi WITH parsedinfl.uk1pi FOR NOT EMPTY(parsedinfl.mword)

*lexeme.uk1pi
*SELECT a.lemma,a.lexart,b.uk1pi from lexeme a,parsedinfl b WHERE a.lemma=b.mword AND b.mword=b.lemma AND b.lemml=''L'' AND a.lexart=b.lexart INTO CURSOR temp1

SELECT lemma,lexart,uk1pi from parsedinfl where lemml=''L'' into cursor temp1
INDEX ON lemma+lexart TAG id
SELECT lexeme
SET RELATION TO lemma+lexart INTO temp1
REPLACE ALL uk1pi WITH temp1.uk1pi

*morphchain.prg for the other 8
', N'MWORD,PARS7,LEMMA,LEXART    ', N'MWORD+PARS7+LEMMA+LEXART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PKG    ', NULL, N'this UK1PKG in PKAIGRP is autopopulated and does not need maintenance', NULL, NULL, 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PPLA   ', NULL, N'SELECT a.lemma,a.lexart,r.adjtyp,gntnum,a.acfpair,a.grel,a.report;
	FROM gnt a,report r,predpos_lem_adjtyp p ;
	WHERE a.lemma=p.lemma AND a.lexart=p.lexart AND r.adjtyp=p.adjtyp AND a.report=r.report AND r.adjtyp>'' '' ;
	INTO CURSOR temp1
	
SELECT lemma,lexart,adjtyp,count(*) FROM temp1 GROUP BY lemma,lexart,adjtyp INTO CURSOR temp2
SELECT *,RECNO() as uk1ppla FROM temp2 WHERE .t. INTO CURSOR temp3

INDEX ON lemma+lexart+adjtyp TAG id
SELECT predpos_lem_adjtyp
SET RELATION TO lemma+lexart+adjtyp INTO temp3
REPLACE ALL uk1ppla WITH temp3.uk1ppla

SELECT a.*,b.uk1ppla FROM temp1 a,temp3 b WHERE a.lemma=b.lemma AND a.adjtyp=b.adjtyp INTO CURSOR temp4
INDEX ON gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp4
REPLACE ALL uk1ppla WITH temp4.uk1ppla

**************************from valid predpos_lem_adjtyp (could/should be syntxsql1.prg autopopulate routine)
SELECT a.lemma,a.lexart,r.adjtyp,gntnum,a.acfpair,a.grel,a.report,p.uk1ppla;
	FROM gnt a,report r,predpos_lem_adjtyp p,lexeme l ;
	WHERE a.lemma=p.lemma AND a.lemma=l.lemma AND l.predpos=''P'' AND r.adjtyp=p.adjtyp AND a.report=r.report ;
	INTO CURSOR temp1
INDEX on gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE uk1ppla WITH 0 FOR uk1ppla>0 AND EMPTY(temp1.report)
REPLACE uk1ppla WITH temp1.uk1ppla FOR NOT EMPTY(temp1.report)
', N'LEMMA,LEXART,ADJTYP    ', N'LEMMA+LEXART+ADJTYP', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PPSMPL ', NULL, NULL, N'PPMSLEMMA,MSLEMMA   ', N'PPMSLEMMA+MSLEMMA', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PPSUB  ', NULL, NULL, N'PPMLEMMA,MART      ', N'PPMLEMMA+MART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PTC    ', NULL, N'This UK1PTC  in PTCMLEXEME is autopopulated and does not need maintence', NULL, NULL, 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1PTCSMPL', NULL, NULL, N'PTCMSLEMMA,BTYPE     ', N'PTCMSLEMMA+BTYPE', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1REPCC  ', NULL, N'SELECT DISTINCT report,hclass,class FROM reportcc INTO CURSOR temp11
SELECT *,RECNO() as uk1repcc from temp11 INTO CURSOR temp12
INDEX ON  report+hclass+class TAG id

SELECT REPORTCC
SET RELATION TO report+hclass+class INTO temp12
REPLACE ALL uk1repcc WITH temp12.uk1repcc

SELECT GNT
SET RELATION TO report+hclass+class INTO temp12
REPLACE ALL uk1repcc WITH temp12.uk1repcc

SELECT GNT
SET RELATION TO report+hclass+class INTO reportcc
REPLACE ALL uk1repcc WITH reportcc.uk1repcc
', N'REPORT,HCLASS,CLASS     ', N'REPORT+HCLASS+CLASS', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1REPSEM ', NULL, N'sele report,semfunc from repsemfunc order by report,semfunc into cursor temp1
sele *,recno() as uk1repsem from temp1 into cursor temp2
index ON report+semfunc TAG id
sele repsemfunc
set relation to report+semfunc into temp2
replace all uk1repsem with temp2.uk1repsem
set order to repsemfunc

sele gnt
set relation to report+semfunc into repsemfunc
replace all uk1repsem with  repsemfunc.uk1repsem

IF USED(''lemrepsem'')
	SELECT lemrepsem
ELSE
	SELECT 0
	USE lemrepsem
ENDIF
set relation to report+semfunc INTO repsemfunc
REPLACE all uk1repsem WITH repsemfunc.uk1repsem 

IF USED(''hlemrepsem'')
	SELECT hlemrepsem
ELSE
	SELECT 0
	USE hlemrepsem
ENDIF
set relation to report+semfunc INTO repsemfunc
REPLACE all uk1repsem WITH repsemfunc.uk1repsem 
', N'REPORT,SEMFUNC   ', N'REPORT+SEMFUNC', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1SSMPL  ', NULL, N'SELECT ssmpl
SET ORDER TO SSMPL   && SSLEMMA+SSART
SELECT gnt
SET RELATION TO sslemma+ssart INTO ssmpl
REPLACE ALL uk1ssmpl WITH ssmpl.uk1ssmpl
SELECT lexeme
SET RELATION TO sslemma+ssart INTO ssmpl
REPLACE ALL uk1ssmpl WITH ssmpl.uk1ssmpl
SELECT parsedinfl
SET RELATION TO sslemma+ssart INTO ssmpl
REPLACE ALL uk1ssmpl WITH ssmpl.uk1ssmpl
', N'SSLEMMA,SSART     ', N'SSLEMMA+SSART', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1SUBDT  ', NULL, N'IF NOT USED(''subdecl_termin'')
	use subdecl_termin in 0
ENDIF
SELECT a.decl,a.subdecl,a.numb,a.case,a.termin,a.termexcep,a.cnt,CHRTRAN(a.numb,''SP'',''12'') as numbord,;
	CHRTRAN(a.case,''NGDAV'',''12345'') as casord,e.roword as subdeclord from parsedinfl a,subdecl e ;
	where e.subdecl=a.subdecl AND a.class$''NOoJAp'' into cursor temp1
SELECT decl,subdecl,numb,case,termexcep,termin FROM temp1  ;
	GROUP BY subdeclord,numbord,casord,decl,subdecl,numb,case,termexcep,termin INTO cursor temp2
*critique: uk1subdt is in logical display order for subdecl3g, numb, case and alpha order for termin
*esthetically the exceptional inflections would ideally go after the standard inflections, but there are at most 2 exceptions and they are adjacent to the standard.
sele *,recno() as uk1subdt from temp2 into cursor temp3
INDEX ON SUBDECL+NUMB+CASE+TERMIN tag id &&This is the primary component alpha order
SELECT subdecl_termin
SET RELATION TO SUBDECL+NUMB+CASE+TERMIN into temp3
REPLACE ALL uk1subdt with temp3.uk1subdt

*************
SELECT subdecl_termin
SET ORDER TO UK1  && SUBDECL+NUMB+CASE+TERMIN

SELECT PARSEDINFL
SET RELATION  TO subdecl+numb+case+termin into subdecl_termin
REPLACE ALL uk1subdt WITH subdecl_termin.uk1subdt

*sele * from subdecl_termin where empty(termexcep) into cursor temp3
*index on subdecl+numb+case tag id


SELECT subdecl3g_termin
SET RELATION to subdecl+numb+case+termin INTO subdecl_termin
REPLACE ALL uk1subdt WITH subdecl_termin.uk1subdt

SELECT BTERMINDET
SET RELATION to subdecl+numb+case+termin INTO subdecl_termin
REPLACE ALL uk1subdt WITH subdecl_termin.uk1subdt
', N'IF NOT USED(''subdecl_termin'')
	use subdecl_termin in 0
ENDIF
SELECT a.decl,a.subdecl,a.numb,a.case,a.termin,a.termexcep,a.cnt,CHRTRAN(a.numb,''SP'',''12'') as numbord,CHRTRAN(a.case,''NGDAV'',''12345'') as casord,e.roword as subdeclord from parsedinfl a,subdecl e where e.subdecl=a.subdecl AND a.class$''NOoJAp'' into cursor temp1
SELECT decl,subdecl,numb,case,termin,termexcep FROM temp1  GROUP BY subdeclord,numbord,casord,decl,subdecl,numb,case,termin,termexcep INTO cursor temp2
sele *,recno() as uk1subdt from temp2 into cursor temp3
INDEX ON SUBDECL+NUMB+CASE+TERMIN tag id
SELECT subdecl_termin
SET RELATION TO SUBDECL+NUMB+CASE+TERMIN into temp3
REPLACE ALL uk1subdt with temp3.uk1subdt', N'SUBDECL+NUMB+CASE+TERMIN', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1UK     ', NULL, N'SELECT uk
SET ORDER TO uk
kuk1uk=0
SCAN
	kuk1uk=kuk1uk+1
	replace uk1uk with kuk1uk
ENDSCAN
INDEX ON filnam+STR(uknum,3) TAG uk

if used(''UKCOLNAM'')
	sele ukcolnam
else
	sele 0
	use ukcolnam
endif
SELECT ukcolnam
SET RELATION TO filnam+STR(uknum,3) INTO uk
REPLACE ALL uk1uk WITH uk.uk1uk

if used(''FKEY'')
	sele Fkey
else
	sele 0
	use fkey
endif
SELECT fkey
SET RELATION TO pfilnam+STR(uknum,3) INTO uk
REPLACE ALL uk1uk WITH uk.uk1uk

', N'FILNAM,UKNUM     ', N'FILNAM+STR(UKNUM,3)', 1);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1UKCOLN ', NULL, N'SELECT ukcolnam
SET ORDER TO UKCOLNAM   && filnam+STR(uknum,2)+STR(compord,1)
knum=1
SCAN
	replace uk1ukcoln WITH knum
	knum=knum+1
ENDSCAN

SELECT fkey
SET RELATION TO  pfilnam+STR(uknum,2)+STR(compord,1) into ukcolnam
REPLACE ALL uk1ukcoln WITH ukcolnam.uk1ukcoln
', N'FILNAM,UKNUM,COMPORD   ', N'FILNAM+STR(UKNUM,3)+STR(COMPORD,1)', 2);

INSERT INTO [maintuk1] ([UK1COLNAM], [UK1SQL], [COMMENT], [UKORD], [UKINDX], [UKNUM]) VALUES (N'UK1LOPCRS ', NULL, N'SELECT a.gntnum,a.lemma,a.report,v.verbtype,b.case,a.semfunc,a.class,l2.uk1lopcrs FROM gnt a ;
	INNER JOIN gnt b ON a.gntnum=b.hdptr AND b.acfpair=''OP'' and b.case>'' '' AND b.casexcep='' '' ;
	INNER JOIN gnt h ON a.hdptr=h.gntnum AND h.class$''fnp'' INNER JOIN lexemev v ON v.lemma=h.lemma ;
	LEFT OUTER JOIN lemopcaserepsem2 l2 ON l2.lemma=a.lemma AND l2.report=a.report AND l2.semfunc=a.semfunc;
	AND l2.verbtype=v.verbtype AND l2.case=b.case WHERE a.semfunc>'' '';
	group BY a.gntnum,a.lemma,a.report,v.verbtype,b.case,a.semfunc,a.class,l2.uk1lopcrs INTO CURSOR temp1
INDEX on gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE ALL uk1lopcrs WITH temp1.uk1lopcrs
', NULL, NULL, 2);

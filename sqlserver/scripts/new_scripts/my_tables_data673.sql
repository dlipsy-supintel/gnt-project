INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ACCRUL2             ', N'autopopulate contextual acchain.dbf and carap.dbf with accrul2                  ', N'This program really does not have maintenance since contextual accents only apply to the original NU GNT words, which are unchanging.
The tables that it produces, acchain, acclink, likewise are fixed and do not need to be recreated,
	although if accrul2 were rerun  for some reason, perhaps adjustments to the rules, it would not hurt.
	(I did rerun it 24Apr24 and verified that it still produced the 2 output tables identically.)
*accrul2.prg
*completed 13Nov20 for the new 2020 accent rule system
*purpose: autogenerate acchain and acclink including accrul2, the contextual accent rule.

*Input gnt,infl,accrul2
*Output: acchain,acclink
*intermediate table: tempdbf1a.dbf

*Operation description.
*The program creates a composit tempdbf1a.dbf with all of the original words of GNT and populates tempdbf1a.accrul2d.
*Then it creates acchain.dbf and acclink.dbf.
*tempdbf1/accrul2.accrul2d is a temporary column 1-1 with accrul but not in the right order.
*It might be better to create a half-in correspondence table to eliminate the operational accrul2d from the system.
*For many years I attempted to populate gnt.accrul2 with SQLs,
*But finally I used a sequential loop through GNT with sequential logic 
*	for the purpose of creating the accent links and chains (and isolated words)
*	even prior to populating the accrul2 at all, to guide that derivation.
*The entire theory of links and chains was new to the 2020 accent rule system.
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'AGREE               ', N'produce agreepairs                                                              ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ANCLINS             ', N'create ancestral lines (anclins.dbf)                                            ', N'This program was largely rewritten Feb18', N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'AUTOFIL             ', N'autofill hdptr/report/unit for rows having autopt>'' '' (obsolete?)               ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'AUTOOSRCPTR         ', N'autopopulate osrcptr, osrcclass,drel,eclass etc (2nd in ref series)             ', N'Jul2010 probably obsolete.
*autoosrcptr.prg
*June 2008

*Purpose: populate gnt original reference colums:
*	olemma, osrcptr, osrcclass,drel,dsrc,eclass,elemma,ilemma
*based on source chaining through srcptr.
*O is for original source (osrcptr-"orel"), 
*D is for original source extension transferred from refnam.drel (dptr-drel) or gnt.erel (eptr-erel)
*E is for the generic or pronomial extension in gnt.dbf (eptr-erel). 
*I is for the immediate source (srcptr-refrel)

*prerequisite: refclass.prg
*(see codesql for the sequence of referencing programs)
16. run refclass, autoosrcptr, refrel
', N'A');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CACCTYPS            ', N'validate accrul.cacctyps                                                        ', N'The purpose of cacctyps.prg is to resolve the accrul.cacctyps list of accent types for this subrule (18 of the 100 subrules have ambiguous unresolved lists). See studies.dbf on accent resolution for more info.', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CCNEXT              ', N'relate FoxPro comment columns to ebook odt files through ccfcc.dbf and to HTML  ', N'*ccnext.prg
*19Jul2011
*purpose, scann the cc (comment columns) in the filnam for cc values to find the next one to assign
*ccf and cc will identify an ebook section, first stored as a comment field in a dbf,
*then stored as an odt in the HTMLbook directory, 
*then stored as a section in the ebook writer (not yet determined, but kompoz has been downloaded.

*This program is yet unfinished.
*The next phase of the program is to read the filenames in the directory file names for the HTML odt files,
* and compare them with the ccfcc directory, or help maintain it.
*Also note that at this point in time, the ebook sections in the directory,
*although a big advancement over the comment columns, are not transferred 
*to an actual ebook writer storage place, and are not organized in any way yet in an real ebook
*with navigation and table of contents.
*They still remain isolated odt ebook sections (fragments) with no order or flow,
*and no HTML file(s) for the browser.



*BACKGROUND required to understand the system of relating ebook-sections to particular FoxPro memo fields.
*(Note that many ebook sections start with es and do not relate directly to any FoxPro memo field.)
*(Also the verse notes in that subdirectory of the ebook do not use the ccfcc number system??)
*The CC-FCC tracking system for relating filnam-cc_colnam-rownum to the ebookSection.odt through ccfcc.dbf
*xxx.CC is should be unique file-row number in filnam xxx, 
*	but may refer to more than one comment column if the file has more than one memo field
*	and they are both/all used.
*	Note that CC is a special permanent unique file-row number identifier, 
*	not recno(), not affected by deletes, not sequential at all.
*	The CC column occurs in numerous files.
*	Although CC is unique per filnam-rownam, over a range of tables, 
*		the CC value itself does not reveal the table or column.
*fcolnam.CCF is a unique filnam-colnam of the memo type, but may refer to multiple rows.
*	Note that CCF is a special permanent ID for the filnam-colnam,
*	not affected by constant alterations in the file or column structure in the normalized system.

*ccf and cc are both needed to identify the filnam-colnam-rownum combination
*	of a xxx.memofield/ebook-file/ccfcc-row.
*the naming convention in the ebook directory is fxxxryyyyy_EnglishName
*	which stands for filnam-colnam=xxx and row number=yyyyy.

*ccfcc is the tracking center that relates filnam-colnam-rownum to the ebook section
*	and stores the sql proof for the assertions therein.


*If the ccnext.cc is out of date or unmaintained, it can be restored from max(tempdbf2.cc)+1,
*	after running this program ccnext.prg.

*Input files: fcolnam, various files listed in fcolnam with ccf>0, ccfcc.dbf, ccnext.dbf
*Output files: tempdbf2.dbf and various consistency validation error messages and tables.
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CDX                 ', N'autopopulate uk.cdxexpr and ordlist and validate uk.cdx                         ', N'*part of the programatic enforcement of 2018 RDB integrity in preparation for the GC MVP file sharing with other experts.
CDX.prg synchronize CDX and the UK tags and expression. Include some cdx reconstruction.
ROWORD.prg	physical order of tables, will renumber ROWORD and PRK1, will reorder those tables (ROWORD.dbf UK=FILNAM)
VALIDVALQ.prg check the  validity of child values matching valid value source parent (including alias)
				(does not verify that the values are correct or consistent) Also DESCR
VALIDVALF.prg seems to duplicate validvalq but is more sensative to mistakes in colnam.dbf, particularly vvsourcfil and vvtype
CODES.prg check the validity of child values matching codes values. (also vvtype=N.
DUALFKEY2.prg check that the child tables match the parent values on both keys.
DENS.prg make sure that files with colnam.dens=.t. are dense. Also fix them  if not. Also fix the children.
REDEFINES.prg validate compound colnam concatenated from codes.

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CHANGPRGSTRING      ', N'change string x to y in all programs in prg                                     ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CHAPTOUT            ', N'output noninteracteve chapter view of NT with head pointers and reports         ', N'This program is part of a series of (probably temporary) prgrams to create HTML output from FoxPro by DKK Nov2010 during the user interface project.
For history, see the gc/htmlhist/htmlhist.dbf', N'I');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CHECKSECT1          ', N'4th program in preliminary autosyntaxcode system: check sect, report, hdptr obso', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CHIEFPD             ', N'autopopulate gnt predtyp,chiefpd (called by syntxsql1)                          ', N'*chiefpd.prg
*13Jul10
*on 25Oct13 this program was made a called subprogram of syntxsql1.prg so that it would be scheduled and avoid two syntxsql errors.

*purpose: autopopulate gnt.predtyp and chiefpd for all verbs in completed periods.
*This program has replaced/superceded predtyp.prg, which is now obsolete.
*
*Particularly the fallthrough logic criteria have been radically streamlined
*and reduced to report only, 
*bypassing category, unit, report2, class, voic, vt etc
*(except to the extent that report.solrclass>'' '' so class, etc are implicit in report)
*which were formerly used by predtyp.prg
*
*It is conceivable/likely that the current fallthrough logic/criteria
*	for determining gnt.predtype are temporary and unstable
*	and will undergo further evolution.

*One of the main reasons for establishing a new column (chiefpd)
*	and a new method for establishing gnt.predtyp
*	is to accommodate the second (competing) definition of complement
*	in which an adverbial predicate complement exists
*	as opposed to the grammatical report sistem of strict complement
*	in which complement and (adverbial) modifier (adjunct) are mutually exclusive.
', N'X');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CJUG_TERMIN         ', N'regenerate cjug_termin from parsedinfl.dbf                                      ', N'This program had not been used for a long time, but was revived Oct12 in the valid values project while the ', N'A');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNST                ', N'autogenerate cnstpart5.dbf (obsolescent)                                        ', N'cnst3.prg is reprogrammed after negptr/negcptr were eliminated from gnt and replaced with negrel.dbf APR20', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNST3               ', N'autogenerate cnstpart5.dbf                                                      ', N'cnst3.prg is reprogrammed cnst.prg after negptr/negcptr were eliminated from gnt and replaced with negrel.dbf APR20
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNSTF1              ', N'display the cnst function key menu                                              ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNSTOUTLIN          ', N'autogenerate cnstoutlin.dbf, cnstrows_cnstnum                                   ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNT                 ', N'utility to autopopulate distribution colnam=CNT for many tables from cnt.dbf    ', N'Unscheduled cnt.prg autopopulates many CNT columns in many tables using cnt.dbf.
Run cntincol.prg immediately after.

This table, created 29Aug12 for cnt.prg allows the distribution counts (colnam=CNT) in many tables to be updated at each (unscheduled) run of cnt.prg (q.v.)
The table contains three methods of updating:
1. cntprg program
2. cntsql sql to generate the distribution
3. standard default for simple distributions.
The purpose of the counts is to allow the entity UK to have a visible distribution (particularly for the views in view.com) so that the counts will not need to be generated on the fly by the distrib.dbf programs.
The followup run after cnt.prg is pct.prg (per cent), which updates the pct column values in tables containing both ptc and cnt.

', N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNTINCOL            ', N'utility to autopopulate distribution colnam=CNTINCOL/PCTINCOL for codes         ', N'This uitility CNTINCOL.prg should be run as needed with cnt.prg', N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CODES               ', N'validate that codes in files match master codes.code                            ', N'*part of the programatic enforcement of 2018 RDB integrity in preparation for the GC MVP file sharing with other experts.
CDX.prg synchronize CDX and the UK tags and expression. Include some cdx reconstruction.
ROWORD.prg	physical order of tables, will renumber ROWORD and PRK1, will reorder those tables (ROWORD.dbf UK=FILNAM)
VALIDVALQ.prg check the  validity of child values matching valid value source parent (including alias)
				(does not verify that the values are correct or consistent) Also DESCR
VALIDVALF.prg seems to duplicate validvalq but is more sensative to mistakes in colnam.dbf, particularly vvsourcfil and vvtype
CODES.prg check the validity of child values matching codes values. (also vvtype=N.
DUALFKEY2.prg check that the child tables match the parent values on both keys.
DENS.prg make sure that files with colnam.dens=.t. are dense. Also fix them  if not. Also fix the children.
REDEFINES.prg validate compound colnam concatenated from codes.

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CODESQL             ', N'a repertoire of sql''s and commands to copy to run at the command line obsol     ', NULL, N'H');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CODPOL              ', N'generate codpoloutlin                                                           ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'COLNAMREPORT        ', N'utility for valid values of files with colnam colnam, filnam or report or alias ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'COLTOTEMPTY         ', N'identify totally empty filnam-colnam                                            ', N'25Jun20
This is a tiny subset of the scope.prg for fcolnam.vvempty=E (which is only in the works),
	but it is diagnostic of drastic errors and should be run early in the valid values program sequence given in procs.dbf
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'COLTYP2             ', N'validate colnam.coltyp2                                                         ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CONSTPGNTNUM        ', N'create constgntnum                                                              ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CVAL                ', N'utility to facilitate name changes in the system (char string search in col val)', N'*cval.prg 
*23Jul2010
*purpose: create cval1.dbf, cval2.dbf for character string searches of column values, across filnam/colnam within the normalized DR syntax.



*input: colnam,fcolnam and all files in them.
*output: tempdbf1 (contains colnam/filnam/cnt where the search string is found)

*operational instructions:
*1. fill out search string
*2. set kupper toggle.

*Background-larger picture.
*How to perform a general character string search of the DR syntax system
*	and alter strings systematically, for normalized system maintenance.
*Note: I improve system names/terms very frequently (even originals from 2004).
*1. run prgtxt.prg. sele prgtxt
*	look for prg/txt files containing the string
*	a.	brow last for ''xxx''$fil
*	a.	brow last for ''XXX''$upper(fil)
*	b.	modi comm/modi file	REPEAT
*	c.	find xxx (ctrl-F)
*	d.	replace yyy
*2.	run memos.prg. sele memos
*	a.	brow last for ''xxx''$memofield
*	a.	brow last for ''XXX''$upper(memofield)
*	b.	use filnam	REPEAT
*	c.	brow last for ''xxx''$colnam
*	c.	brow last for ''XXX''$upper(colnam)
*	d.	replace colnam with strtran(colnam,''xxx'',''yyy'') for ''xxx''$colnam
*3.	run cval.prg. sele tempdbf1
*	particularly notice filnam.filnam,colnam.colnam,fcolnam.fcolnam,prg.prg
*	3a. filnam/prgnam
*		1. go into explorer and change filnam/prgnam directly
*		2. use filnam,fcolnam,uk,fkey,prg. change filnam/prg directly or globally
*	3b.	colnam
*		1. properties, modify, change colnam in table designer
*		2. use colnam.dbf,fcolnam,uk,fkey. change column names.
*	3c. other column values (e.g. codes.dbf)
*		1. use filnam
*		2. replace colnam with ''yyy'' for colnam=''xxx''
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CVAL2               ', N'utility to change column values from x to y in column z for all tables          ', N'*cval2.prg
*14Dec2011
*purpose: utility to change all values in all columns (kcolnam) in all tables 
*	from kval1 to kval2

*Input: fcolnam, tables
*Output: tables containing kval1 now contain kval2 in kcolnam
*		tempdbf1 is a report of the number of row changes that column in each table

*run requirements: manually update the three columns below
kcolnam=''REPORT'' && name of the column whose values are to be changed
kval1=''GEN2 '' && old value
kval2=''GEN2S'' && new value', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CVAL3               ', N'utility to change a string x to y in all memo columns of all GC tables          ', N'*cval3.prg
*12Sep13
*purpose: change some value in all memo columns to some other specific value

*Operational instructions for the program
*1. run memos.prg
*2. change kold and knew in this program
*3. run cval3.prg

*put the string (colnam) in lower case.
kold=''eldecl''
knew=''mlxdecl''

*this will also search for it if it is in upper case.
koldu=UPPER(basicuk)
knewu=UPPER(basic)

*an attempt is made to preserve the case of the column
*so the scan loop is run once for upper and then once for lower case matches.
SELECT DISTINCT filnam,colnam FROM memos WHERE kold $memofield INTO dbf tempdbf1a
SELECT DISTINCT filnam,colnam FROM memos WHERE koldu $memofield INTO dbf tempdbf1
SCAN
	kfilnam=ALLTRIM(filnam)
	kcolnam=ALLTRIM(colnam)
	IF USED(kfilnam)
		SELECT (kfilnam)
	ELSE
		SELECT 0
		USE (kfilnam)
	ENDIF
	REPLACE &kcolnam WITH STRTRAN(&kcolnam,koldu,knewu) FOR koldu$&kcolnam
	SELECT tempdbf1
ENDSCAN

SELECT tempdbf1a
SCAN
	kfilnam=ALLTRIM(filnam)
	kcolnam=ALLTRIM(colnam)
	IF USED(kfilnam)
		SELECT (kfilnam)
	ELSE
		SELECT 0
		USE (kfilnam)
	ENDIF
	REPLACE &kcolnam WITH STRTRAN(&kcolnam,kold,knew) FOR kold$&kcolnam
	SELECT tempdbf1a
ENDSCAN
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CVAL4               ', N'find char string (value) in a given column or its aliases across all tables     ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'DBFCOLS             ', N'induct dbf from files.dbf/dbfcol (systm=SYNTAX) in directory c:dkkenaga into GC ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'DBFCOMPAR           ', N'utility to compare two very similar dbfs to see what column differences exist   ', N'*dbfcompar.prg
*12Jul10
*purpose: compare columns of two (similar) files to see how they differ
*produce tempdbf4.dbf with a list of differences
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'DENS                ', N'make sure dense UKs are dense and children match                                ', N'*part of the programatic enforcement of 2018 RDB integrity in preparation for the GC MVP file sharing with other experts.
CDX.prg synchronize CDX and the UK tags and expression. Include some cdx reconstruction.
ROWORD.prg	physical order of tables, will renumber ROWORD and PRK1, will reorder those tables (ROWORD.dbf UK=FILNAM)
VALIDVALQ.prg check the  validity of child values matching valid value source parent (including alias)
				(does not verify that the values are correct or consistent) Also DESCR
VALIDVALF.prg seems to duplicate validvalq but is more sensative to mistakes in colnam.dbf, particularly vvsourcfil and vvtype
CODES.prg check the validity of child values matching codes values. (also vvtype=N.
DUALFKEY2.prg check that the child tables match the parent values on both keys.
DENS.prg make sure that files with colnam.dens=.t. are dense. Also fix them  if not. Also fix the children.
REDEFINES.prg validate compound colnam concatenated from codes.

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'DISC                ', N'create a discourse display                                                      ', N'This program is unscheduled and possibly obsolete since the disc system is displayed in view.dbf. 21Nov19.', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'DUALFKEY            ', N'match 1-col foreign key with m-col foreign fkey matching m-col parent UK        ', NULL, N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'DUALFKEY2           ', N'validate that parent/child values of all columns in both dualfkey match         ', N'dualfkey2.prg validate the majority of UK1 
SELECT * FROM dualfkey WHERE fk=''UK1''
*98
SELECT * FROM fcolnam WHERE colnam=''UK1'' AND vvtype$''sp'' INTO CURSOR temp1
*82
SELECT distinct filnam,fk,pfilnam FROM dualfkey WHERE fk=''UK1'' INTO CURSOR temp2
*69
SELECT * FROM temp1 WHERE NOT filnam+colnam in(SELECT filnam+fk FROM temp2) INTO CURSOR temp3
*13 left to validate
*8 of these are autogenerated by morphchain
*the other 5 are on gnt.

*part of the programatic enforcement of 2018 RDB integrity in preparation for the GC MVP file sharing with other experts.
CDX.prg synchronize CDX and the UK tags and expression. Include some cdx reconstruction.
ROWORD.prg	physical order of tables, will renumber ROWORD and PRK1, will reorder those tables (ROWORD.dbf UK=FILNAM)
VALIDVALQ.prg check the  validity of child values matching valid value source parent (including alias)
				(does not verify that the values are correct or consistent) Also DESCR
VALIDVALF.prg seems to duplicate validvalq but is more sensative to mistakes in colnam.dbf, particularly vvsourcfil and vvtype
CODES.prg check the validity of child values matching codes values. (also vvtype=N.
DUALFKEY2.prg check that the child tables match the parent values on both keys.
DENS.prg make sure that files with colnam.dens=.t. are dense. Also fix them  if not. Also fix the children.
REDEFINES.prg validate compound colnam concatenated from codes.

', N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ELLIPSBORROW        ', N'utility to copy one row in gnt into an added elliptical row after the cursor    ', N'the utility for supplying the ellipsis row in gnt.
(see also estin.prg for directly supplying the word ESTIN)

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ELLIPSTRANS         ', N'obsolete                                                                        ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'EMPTYVAL            ', N'utility to check that all filnam-colnam with fcolnam.emptyval=N are never empty ', N'This is a loop program.
Theoretically it should be part of fkey.prg, but is not constructed that way.
So it should be run after fkey.prg
', N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ESTIN               ', N'a utility to insert the elliptical word ESTIN after the cursor                  ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'EXWEED              ', N'utility to weed now unused rows from exapproved.dbf                             ', N'*exweed.prg
*rewritten from scratch 12Jun17
*purpose: weed exapproved.dbf. delete rows (sqlnum-gntnum) from exapproved.dbf that are not hits in syntxsql.dbf.
*This ignores syntxsql rows with empty(exgntnum1) (i.e. that are not supposed to have approved errors anyway.

*Input: syntxsql.dbf, exapproved.dbf
*output: delete marks in exapproved.

*Operating instructions:
*run exweed.prg
*sele exapproved
*brow last for deleted()
*PACK

*exweed executes wholesql for all sqlnum, temporary or permanent, whatever callset, syntxsql1/syntxsql2, sequentially.
*exweed only takes action if there are error/exception hits AND the precise sqlnum-gntnum hits are already in exapproved.
*Then it deletes those exact rows from exapproved and adds them to the new exweed.dbf
*At the end exweed.prk1exappr is changed to exweed.prk1exw to keep the rule that PRK1 may only occur in one table.

*26Jun17 Although proactively fixing the errors instead of passively flagging them is a good idea and should have been done years ago,
*	nevertheless, exapproved, exrule and exweed.dbf and exweed.prg are all slated for elimination soon
*	with the new hit-miss syntxsql.dbf

temporary table autogenerated by exweed.prg
This is the only table in the system with stat=temp.
It is erased  every run of exweed. 
Exweed.prg was changed from a warning program to an actual weeding program.
The result of one run of exweed.prg is that every row in exapproved that does not have a hit match is deleted from exapprived.dbf
	and moved over into exweed.dbf
	
Exweed.dbf is a copy of exapprived.dbf except that the one-col UK prk1exweed is changed to exweed.prkexw
', N'I');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FCNT                ', N'populate report.sfcnt,sncnt,spcnt,snvcnt,icnt,rfcnt,rncnt,rpcnt,rnvcnt obsol    ', N'*fcnt.prg
*purpose: populate report.sfcnt,sncnt,spcnt,snvcnt,icnt,rfcnt,rncnt,rpcnt,rnvcnt
*The purpose of the fields is to see how the frequency of the report, and an overview of how it is distributed.


*sfcnt,sncnt,spcnt,snvcnt,icnt
*	are counts of the head class of this report.
*	they should track with sclass.
*rfcnt,rncnt,rpcnt,rnvcnt
*	are counts of the class of this report.
*	they should track with rclass

*The same distribution is viewed from the perspective of rclass and sclass.
*sfcnt+sncnt+spcnt+snvcnt+icnt = rfcnt+rncnt+rpcnt+rnvcnt
	
*run this program to update the statistics on report (the report statistics are not continuously maintained).
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FCOLNAM             ', N'utility to find what tables & rows-per-table contain some value in some column  ', N'*fcolnam.prg
*28May10
*purpose: a utility to FIND what tables and rows-per-table
*	contain a certain value in a certain column.

*kcolnam=''REPORT''
*kcolval=''COMPF''

*1Nov12 see also namefind.prg/dbf
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FCORGANIZ           ', N'create the fcorganiz_outline                                                    ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FILLUNIT            ', N'3rd program in preliminary autosyntaxcode system: fill unit between start & end ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FILORD              ', N'physically order files                                                          ', N'Note that prg=sglfkey is a companion to filord.prg and dualfkey2.dbf/prg
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FKEY1COL            ', N'produce fkey1col.dbf                                                            ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'FKR                 ', N'regenerate fkr.dbf                                                              ', N'Sep23 rewritten. program to autogenerate fkr.dbf (foreign key relations) via 1-col FK into 1-col parent UK.', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'GCRUL               ', N'produce grammatical_rules.cursor                                                ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'GNTSTRU             ', N'utility to create gntstru.dbf to show the column order of the current gnt.dbf   ', N'*gntstru.prg
*12Sep13 (at the time the gnt.dbf name was changed)
*purpose: recreate the structure of gnt to see the location of columns
*This table: gntstru.dbf is created programmatically by gntstru.prg
*	because there is a large number of columns,
*	which are frequently addeded or deleted or rearranged
*	and thus not static for permanent reference.
*This program can be run at any time without damage.
*It should be rerun whenever gntstru.dbf is consulted.
*gntstru.dbf is visual and is not used by any constraint or program.

IF USED(''tempdbf1'')
	SELECT tempdbf1
	USE
ENDIF

IF USED(''GNT'')
	SELECT gnt
ELSE
	SELECT 0
	USE gnt
ENDIF

COPY STRUCTURE EXTENDED TO tempdbf1
SELECT 0
USE tempdbf1


SELECT LEFT(field_name,30) as colnam,field_type as coltyp,field_len as colwid,000 as colord FROM tempdbf1 INTO dbf gntstru
REPLACE ALL colord WITH RECNO()
', N'O');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'GRAMCORD_CHANG      ', N'validate Gramcord interface between gnt and gc2, and the changes                ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'GRAMTAGGNTNUM       ', N'generate gramtaggntnum, const. autopopulate tocoutlin.cnt.                      ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'GRELDER             ', N'modular grel and acfpair derivation from grel.grelsql and acfpair.acfpairder    ', N'*grelder.prg
*17Aug19
*propose: test the accuracy of grel.grelder and acfpair.acfpaider against gnt.

*Derivation is an SQL/prg test to test the exact knowledge of the necessary and sufficient standard determinants
*	of the functional GNT attributes, report, grel, acfpair.
*See colnam.comment under colnam=RREPDERSEM for the list of standard determinants
*	that need to be coded prior to the derivation.
*In about 1% of the report derivations, the standard determinants are insufficient
*	and need to be supplemented by coder input from justreas/justreas_xref.
*This is like cheating against the objective syntactical derivation from the standard determinants,
*	occasionally because they are not quite sufficent to decide all the values.
*Derivation falls short of autogeneration technically because the 3 functional attributes are already coded in GNT.
*However, it is set up to be a virtual autogeneration of the 3 attributes.
 
*grelder.prg is parallel to rrepder.prg which validates report.rrepdersql.
*Each report, grel, acfpair, has a necessary and sufficient condition/determinant SQL,
*	report.rrepdersql, grel.grelsql, acfpair.acfpairder.
*The determinants are in the WHERE or ON clause of the SQL.
*The programs rrepder.prg and grelder.prg have 3 scan loops to run through the three tables,
*	report.dbf, grel.dbf and acfpair.dbf,
*	to run the three sets of SQL/prg.
*Each SQL/prg produces a result cursor, temp1, of exclusive hits for the respective value.
*Two tests are then made against this result in gnt.dbf, the necessary and sufficient conditions.
*If the result cursor has missed some values in gnt or produced some false positives,
*	then the program, rrepdersql produces an error table and stops with an error message.
*The goal is to run through both tables successfully to the end without errors.
*That will tell that the syntactical determinants have been included in the SQL/prg
*	to derive all the respective gnt word occurrences 
*	with that particular report/grel/acfpair value, and only those words/rows/occurrences.

*Table of the system parts of the 3 levels of derivation/differentiation
*functional 		derivation	conditions			program
*attribute			SQL/prg		& differentiation 
*1. report.report	rrepdersql	rrepder				rrepder.prg	
*2. grel.grel		grelsql		comment2			grelder.prg
*3, acfpair.acfpair	acfpairder	comment2			grelder.prg

*Derivation vs differentiation.
*Besides the derivation SQL/prg which is run in the test, 
*	there is a human documentation memo field for each of the three functional attributes
*	that contains two valuable pieces of information and an additional differentiation distribution SQL
*1. Part 1 of the conditions and differentiation memo field: the conditions
*	This first part enumerates clearly all the necessary and sufficient conditions of each derivation SQL/prg.
*2. Part 2 of the conditions and differentiation memo field for grel/acfpair: the differentiation
*	There is no part 2 in rrepder because there is no lower level for differentiation.
*	Each comment2 in grel and rrepder starts part 2 with the label
*		"grel/acfpair=XXX Decision Tree".
*	The decision tree is the differentiation tree for the conditions/determinants
*		of each of the lower functional attribute value
*		within the higher functional attribute value
*		report within grel or grel within acfpair.
*	The set of decision trees in the two sets of comment2 in acfpair/grel
*		combine to provide a complete outline of the standard and justreas determinants
*		required to identify and differentiate each report (specific grammatical relation).
*	This second part contains a differentiation SQL that produces a cursor table 
*	whose rows are all are all the values of the lower functional attribute within this functional attribute,
* 	and whose colums are the lower functional value and the differentiating conditions 
*		whether values of standard attributes or exceptinal justreas
*		or sometimes other functional values to be excluded that have already been derived/determined elsewhere. 
*	The second part also contains a visual table for the viewer
*		that summarizes the differentiation SQL cursor rows
*		so that the viewer/reader can tell at a glance
*		what factors/determinants differentiate one lower functional values from eachother
*		within the higher functional value:
*		grel within acfpair, report within grel. 
*	Of course these differentiating conditions/factors/determinants already exist burried within the SQL/prg at the lower level,
*		but here all the conditions conditions are repeated together for comparison
*		within the higher level.

*Input: grel, acfpair, gnt, report, lexeme, lexemev,  hlemrepsem
*Output: error message at the first 
', N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'INFL                ', N'autopopulate infl.dbf and rederive derived columns of parsedinfl                ', NULL, N'M');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'INHERITCOL          ', N'autogenerate inheritcol.dbf (out of date)                                       ', N'The current file creation routine is in filnam.comment under filnam=INHERITCOL. This program is out of date. It could be studied for disposition.
', N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'INHERTYP            ', N'finish autopopulating inheritcol.inhertyp and populate fcolnam.inhertyp2, redund', N'30Jun20
INHERTYP.PRG
*purpose. finish autopopulating inheritcol.inhertyp=R/K/N/n and autopopulate fcolnam.inhertyp2=R/K/N

This program was written 29Jun20 to integrate inheritcol.inhertyp with fcolnam.inhertyp2 and get rid of redundcol.dbf and unify the redundant inherited colnam system.
The program sequence is a little tricky because
	first inheritcol.prg autogenerates inheritcol.dbf and STARTS inheritcol.inhertyp;
	then run inhertyp.prg to FINISH populating inheritcol.inhertyp and to populate fcolnam.inhertyp2 from it.
	', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'LEXEMEVSTATS        ', N'autopopulate lexemev.transitpct,tot,cnt,cmplcnt,pct from gnt.dbf                ', N'*lexemevstats.prg
*1Jun10
*purpose: autopopulate lexemev.transitpct,tot,cnt,cmplcnt,pct from gnt.dbf
*
*schedule: any time as often as desired.
*this program does not update any constraint columns. (2Dec12, not true any more)

', N'A');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'MEMOS               ', N'create memos.dbf for search of all memo columns                                 ', N'*memos.prg
*6Jan09
*purpose: create memos.dbf
*purpose of memos.dbf: to assemble all DR syntax memos in one file 
*	for a broad effective text search.
*note that memos is not an efficient program.
*It regenerates the entire memos.dbf from scratch each run.
*there are no manual or maintainable columns in memos.dbf
*
*input fcolnam,colnam, all files containing coltyp=M in the explicit DR system.

********
For complete instructions on DR system character string searches and systematic name/term alterations,
see prg.dbf under prg=CVAL
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'MODPRG2             ', N'produce gamenu0.dbf                                                             ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'MODRUL              ', N'validate modruloutlin                                                           ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'MORPHCHAIN          ', N'shell program to create tables of the morphological interface                   ', N'*morphchain.prg
*9Feb10
*purpose recreate the inflectional interface when a verb or its attribute changes
DO instanc
DO augtrunk
DO pparthdwd
DO ppproto
DO mlexeme
SELECT ssmpl,lexart,fclass,typ13lx FROM gnt WHERE class>'' ''GROUP BY ssmpl,lexart,fclass,typ13lx INTO dbf ssmpl
This very important program may be run at any time to create 
	ssmpl,msmpl,ppsmpl,ppmlexeme,augtrunk,ptcsmpl,ptcmlexeme,mlexeme.
It can be rerun at any time to recreate all these extracts without any danger,
	because there is no maintenance on any of these master tables.
Although technically they are all MASTERS and the child files should be validated against them,
	actually parsedinfl, which is technically the child file of them all,
	is the real source of them all. It is episodically updated by infl.prg, as changes or additions need to be introduced.
	', N'M');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'MWORDU              ', N'autogenerate inflmorph2.mword2 from the diacritical columns                     ', NULL, N'M');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ORDER1              ', N'redistribute temporary tocoutlin.order1, populates order2, order1, order2h, etc ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'OUTLIN              ', N'barely started outlining system to go with outlev.dbf                           ', N'*see filnam.comment under colnam=OUTLEV for a more complete overview of the TOC autogeneration system (in its infancy)
*outlin.prg
*15Dec2010
*purpose: autogenerate outlin.dbf sequentially from organization in outlev.dbf
*and then use outlin.dbf and outlab.dbf to autogenerate a TOC outline (at bottom, generically named tempdbf1.dbf)

*The rows of the autogenerated outline itself are an ordered mixture 
*	of outline lables (rows=line)
*	and of detail construction (cnstnum) labels (row=line).
*The program converts a logical outline with one row per detailed level
*	to a sequential outline with one row per presentation line, 
*	adding lines for the outline labels.	

*input: outlev.dbf
*output: outlin.dbf
*input2: outlin.dbf,outlab.dbf 
*output2: tempdbf1.dbf for the generic TOC
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PARS7               ', N'subroutine to enable variables like xg=gend: program access to subfields        ', N'This subroutine is called by syntxsql1 and fkey.
It enables substitution variables in programs or at the command line.
', N'2');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PARSEUTF8           ', N'convert a utf8.txt (temp4.txt) from a source like NESTLE-ALAND from LOGOS       ', N'*parseutf8.prg  (see second program utf8convert.prg at bottom)
*31Dec08
*Hopefully this space-to-CRLF program will become obsolete by completion of the UTF8convert process.
*Purpose: convert a utf8.txt (temp4.txt) from a source like NESTLE-ALAND from LOGOS
*	or other file into individual words (temp5.txt) then into tempdbf6.dbf for storage in gnt.wordu.
*	parse UTF8 text into dbf with one UTF8 word per row.
*Specifically: turn the spaces-between-words into line-feed-carriage-return
*	so that the words can be appended into a word dbf to load directly into gnt.wordu.
*The immediate challenge that causes the need for this word-splitting
* is that the word processors that handle Unicode polytonic Greek (wordpad and OpenOffice)
*	both lack a special character pick-list in the replace column of the global find-and-replace function.
*What we want to do is find all the spaces in the text 
*	(it is correctly assumed that exactly one space separates each word)
*	and replace them all with CR-LF.
*It is most probable that this program will be replaced with a programmatic feature
*	of some Hex Editor
*Today I downloaded a free copy of HDD HEX EDITOR NEO, but the global functions are not free.

*Second program, see bottom of this one below the RETURN
*UTF8CONVERT.prg
*purpose: convert gnt.word into gnt.wordu (UTF-8 for display output) using utf8code.dbf

*Note: Not only is it probable that the word-parser program will be replaced with the auto HEX editor
*	to insert the LF-CR, but it is probable that the whole process of transferring text from Unicode sources
*	will be entirely replaced with the UTF8convert process.
*Obviously a primary reason for this is that the elliptically supplied row words in gnt are not in the sources.

*What is the overview place of the two processes in this program (parse-from-source and UTF8convert)
*	inside the overall purpose of the display system of DR grammar.
*The task of programmatically generating display (txt) documents from FoxPro (and gnt.dbf)
*	is divided into two parts:
*1. IN:  loading the gnt.wordu with the proper UTF-8 representation of the word.
*2. OUT: programmatically generating the display txt documents using gnt.wordu.
*Both of these programs in this program fall in the IN category (1).


*prerequisites:
*1. copy a chapter from Logos Nestle into OpenOffice
*	However, this fails on the word-end apostrophe''s (elision)
*	they trun into a box. There were 4 in Rom 1.
*Warning: exclude the first verse number from the copy
*	so that the 3-byte excape sequence attaches to the first word of the chapter
*2. copy out of OpenOffice into notepad(It cannot be done in 1 step)
*3. save temp4.txt type=UTF8

*Dead ends:
*0. I have a UTF8 unicode NT, but it is WH and does not exactly match NU.

*A.append
*1a. SELECT * from wordu INTO dbf tempdbf1  &&char-bin field
*1b.APPEND FROM temp4.txt TYPE SDF
*This does not work because the rows do not break at spaces (between words)
*	and the text-deliminted append (with spaces) does not work for UTF8
*	and for the SDF, the carriage returns are 8 verses apart, 
*		too long to fit in any fixed field. they loose data.
*	and the variable length memo fields destroy the UTF8
*	and anyway you cannot append into a memo field.

*B.global search and replace of space with CR-LF
*2a. OpenOffice does not have a way to replace spaces with CR-LF (no reveal codes)
*2b. Word Perfect does have a way but it can''t handle UTF8
*2c. Wordpad and Notepad cannot replace with CR-LF

*C.
*FOPEN
*FPUTS
*FCLOSE
*I wrote a whole program using low level file handles.
*But the FPUTS() did not reproduce the UTF8 orignial.
*The output w

*D.
*free_hex_editor_neo.exe HHD
*this free prg would do individual pokes but not global search and replace.

*********************UTF8 escape sequence
*what I discovered!
* the escape sequence ''﻿'' (239,187,191)
*	needs to precede the first word on the page
*	in order for the UTF-8 to show in opentext.org.
*This is very bad because each word that starts a page needs the sequence?
*But the escape sequence cannot be prefixed to the field!
*REPLACE wordu WITH ''﻿''+wordu
*this command does not work at all. It just does not do anything.
* HEX ef bb bf
*this is the byte order mark BOM http://en.wikipedia.org/wiki/byte_order_mark
*"While UTF-8 does not have byte order issues, 
*	a BOM encoded in UTF-8 may nonetheless be encountered, 
*	though the Unicode standard does not recommend using it.
*The UTF-8 representation of the BOM is the byte sequence EF BB BF, 
*	which appears as the ISO-8859-1 characters ﻿ 
*	in most text editors and web browsers not prepared to handle UTF-8."
*[note dkk: although Unicode does not recommend using it,
*[the FoxPro copy SDF will not work without it.
*[and the OpenOffice and wordpad will not display UTF-8 unicode without it.

*The escape sequence is created in the original temp4.txt from wordpad when saved with typ=UTF-8. 
*I see it in HDD HEX EDITOR NEO.
*the character ef never recurs in temp4.txt.
*The escape sequence never occurs in the original OpenOffic document, in the copy or original nt.doc.
*They are not UTF-8
*The UTF-8 bit-pattern is completely different from the unicode nt.doc
*and from the logos nesle-aland
*because ce-b2 is the UTF-8 code for beta in temp4.txt (saved from wordpad).
*But ce-b2 never occurs in either nt.doc or logos unicode.
*the hex values from UTF-8 and the HDD HEX EDITOR have no resemblence 
*	to the 2-byte bit-patterns given by Babelmap.
*the hex values from the logos unicode as shown by the HDD HEX EDITOR
*also apparently have no close relation to the Babelmap unicode values.
*wordpad has three unicode save options: unicode, bigendian and UTF-8.
*Bigendian is like the values in Babelmap.
*Note that openOffice can read all 3 equally well and display them the same.
*I installed the polytonic greek keyboard (again 1Jan09).
*Notepad can display the regular codes, but not the polytonic (extended unicode).
*the unicode.com standards website says that there are seven implementations of unicode,
* UTF-8 being one of the 7, but they never show the UTF-8 tables. I do not find them anywhere on the web!!!
*I have had to generate the actual code tables in FoxPro by reverse engineering the wordpad output.
*see utf8code.dbf (just started, finished for the plane lower alphabet without any diacritics)
*Bizarrely I do not find anything about the escape sequences (3bytes for UTF-8, and 2 bytes for notepad 
*	unicode and bigendian.
*Note that in notepad UTF-8 the first character may be latin or UTF-8 Greek, 
*	but the 3-byte UTF-8 escape comes at the very first byte of the file either way.
*Why do I suspect that UTF-8 is better than standard bigendian or the default unicode?
*The reason is that regular 1-byte ascii have a 0-byte prefix on every letter.  They are changed to 2-byte.
*In contrast, the UTF-8 keeps the 1-byte ascii characters.
*Why is this important?
*When I programmatically generate the 1-column character-binary dbf containing both 2-byte Greek 
*	and 1-byte Latin characters, I think only the UTF-8 escape sequence will cause
*	the correct interpretation of the ascii characters in the word processor.
*Note that there is a WH Greek text that claims to be UTF-8,
*	and actually appears to have the UTF-8 type 2-byte codes in it,
*	but does not contain the 3-byte escape sequence,
*	and OpenOffice cannot display the Greek characters!
*	and no font change or clear formatting can save it. it just looks like fox-pro UTF-8.

************
*any of the 256 bytes can be built in a character field uniquely and retrieved
*SELECT 000 as start,'' '' as char,000 as back FROM gnt WHERE RECNO()<257 INTO dbf tempdbf1
*REPLACE ALL start WITH RECNO()-1
*REPLACE ALL char WITH CHR(start)
*REPLACE ALL back WITH ASC(char)
*BROWSE LAST FOR start<>back

*and these can be combined any way in the CHAR field, without the char-binary
*SELECT a.char as char1,b.char as char2,c.char as char3,a.char+b.char+c.char as chart from tempdbf1 a,tempdbf1 b,tempdbf1 c INTO dbf tempdbf3
*16777216=256**3
*SELECT count(distinct chart) FROM tempdbf3
*  16777216
******************************************************************************


*#*#*#*#*#*#*#*#*#*#
*Purpose of the word routine:
*convert temp4.txt from paragraph form (CR-LF every 8 verses or so)
*to temp5 with one row per word

*constant CR-LF
crlf=CHR(13)+CHR(10)

*make sure that the input file temp4 exists
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PCOLNAM             ', N'early version of validval (obsolete?)                                           ', N'*fcolnam.prg
*28May10
*purpose: a utility to FIND what tables and rows-per-table
*	contain a certain value in a certain column.
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PCT                 ', N'utility to autopopulate the percent colnam=PCT for many tables from CNT         ', NULL, N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PERIODCMPL          ', N'utility for a cursory completeness check after first coding a period before ever', N'Run this very simple utility first after completing the period coding.
It does not validate anything, just checks if the reports and hdptrs are filled out, so not to waste time with syntxsql1.prg.
Then run refcmpl and put 1 in one of the refcmpl rows for the period, after filling out the refrencing.

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PERIODSQL           ', N'run syntxsql.periodsql on syntxsql.dbf for callset<>noraliz for a single period ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PNSJUSTDERIV        ', N'utility to "derive" pnsjust from gnt.prg after grel=PCS is coded                ', N'See also related:
pnsjustderiv.prg
colnam.comment under colnam=PNSJUST
pnsjust.dbf
outline.prg, tocoutlin.dbf/outdescr.dbf
policy.dbf
gnt.tisjust
many syntxsql.wholesql where ''pnsjust''$wholesql', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'POKSECT1            ', N'1st program in preliminary autosyntaxcode system: poke start division           ', N'note 22Jan12
This was a half started system to revive automatic (programmatic) syntax coding
Since it was started, sect->unit and dif->sect.
These name changes have not yet been reflected in the autosyntaxcode system.

Clearly the idea was first to poke in the unit numbers (formerly section number)
and then try to automatimate the hdptr and report posting.
It is a very good idea and quite feasible.
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'POKSECT2            ', N'2nd program in preliminary autosyntaxcode system: poke end division             ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PREDPCT             ', N'autorefresh stats in pred.dbf (unscheduled)                                     ', N'*predpct.prg
*Nov2010
*prupose: autorefresh the percent columns in pred.dbf
*so that they can reflect an accurate distribution of predtyp (useful info)

The idea behind this program type is to make the master lookup tables into a storage location for the distribution of the keys so that this useful summary information is available for review by the user to see how this attribute is distributed (which are the important and infrequent values). This utility serves as a prototype for a number of other unmaintained stats in various master lookup tables (valid values) that should all be assembled into one program and rerun periodically to update the percentage fields to make them current and useful, although the percentages are more stabel with new coding than the counts.

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PRGTXT              ', N'regenerate prgtxt.dbf to search all memo fields of the system at once           ', N'*prgtxt.prg
*purpose: create prgtxt.dbf
*purpose: to search program texts because the windows XP text search is broken
*this program may be run at any time without prerequisites
* because prgtxt.dbf has no manually maintained columns,
* and because the prgtxt.dbf is not input to any program.
*example of command line search: 
* sele 0
* use prgtxt
* BROWSE LAST FOR ''DBFCOLIGNOR''$UPPER(fil)

********
For complete instructions on DR system character string searches and systematic name/term alterations,
see prg.dbf under prg=CVAL
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'QMARKIMARKER        ', N'create qmark and imarker                                                        ', NULL, N'X');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REDEFINES           ', N'verify that columns of 1-col compounds match concatenation of components        ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REFCLASS            ', N'autopopulate gnt.anaclass, gnt.srcclass (1st in ref series)                     ', N'*refclass.prg
*June 1, 08
*(refclass is a generic name,not a column name, for columns anaclass,srcclass,eclass), dclass=N invariant.
*purpose: autopopulate gnt.anaclass, gnt.srcclass
16. run refclass, autoosrcptr, refrel
', N'A');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REFCMPL             ', N'utility for a reference completeness check of individual GNT period with cursor ', N'*refcmpl.prg
*14May10
*purpose: check for completed sentences: a utility to run while coding the sentence
*before running the full sequence: syntxsql1,everse1,refrel
', N'2');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REFCMPL2            ', N'utility for a reference completeness check of GNT                               ', NULL, N'2');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REFMENU             ', N'coding utility to help pick refrel, similar to reportmenu                       ', N'*refmenu.prg
*4Aug08
*Purpose: utility to help code refrel by narrowing down the choices
*this is a kind of picklist menu for valid options for gnt.refrel/erel
*instructions: first complete srcptr or eptr
', N'C');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REFNAM              ', N'The main reference file of named individuals in the NT                          ', N'*autoosrcptr.prg
*June 2008

*Purpose: populate gnt original reference colums:
*	olemma, osrcptr, osrcclass,drel,dsrc,eclass,elemma,ilemma
*based on source chaining through srcptr.
*O is for original source (osrcptr-"orel"), 
*D is for original source extension transferred from refnam.drel (dptr-drel) or gnt.erel (eptr-erel)
*E is for the generic or pronomial extension in gnt.dbf (eptr-erel). 
*I is for the immediate source (srcptr-refrel)
', N'2');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REFREL              ', N'autopopulate osrcptr (3rd in ref series)                                        ', N'*refrel
*purpose: autopopulate osrcptr by chaining back thru srcptr to the original source.

*these sql validations for gnt.refrel against refrel.dbf (for referential relations)
* are like gnt.report against report.dbf (for grammatical/syntactical relations)
16. run refclass, autoosrcptr, refrel
', N'A');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REPORTMENU          ', N'a menu of available reports(based on reportcc.dbf and and criteria in report.dbf', NULL, N'C');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'REPORTMENU2         ', N'utility to autopopulate report on clicked gnt row (improved reportmenu) obsol?  ', N'This work, barely started is intended to incorporate the features of repderiv.prg into reportmenu to improve its accuracy.
uses table reportccdd.dbf
', N'C');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ROOT                ', N'validate root,srootnum in parsedinfl                                            ', N'12Jul18
validate root,srootnum in parsedinfl.
validate sroot match with parsedinfl.root/root2
update parsedinfl.root1
autogenerate srootnum.dbf
output tempdbf1a as potential input for root2.prg to update root/root2/srootnum/srootnum2 in parsedinfl
', N'L');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ROOT2               ', N'update root,srootnum from tempdbf1a produced by root.prg                        ', NULL, N'L');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'RREPDER             ', N'modular report derivation from report.rrepdersql                                ', N'see projects, syntxovervw under rrepder.prg', N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'RTREE               ', N'autogenerate report decision tree outline                                       ', N'Rtree.prg autogenerates rtreeoutlin.dbf from rtree.dbf and rtreehier.dbf
	input: rtree.dbf, rtreehier.dbf
	output: rtreeoutlin.
The report decision tree outline is flexible and can be altered or rearranged easily by changing the rtreehier rows. New outline headers can be added at will in rtree.dbf and added to rtreehier.dbf.
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SCRINIT             ', N'initiate the GCUI screen system (2017)                                          ', N'Run scrinit.prg to start the Grammatical Commentary User Interface (GCUI) screen system, a key-press driven menu system with outline menus.
Scrinit.prg itself is not event driven but runs in the ordinary way, executing the program commands sequentially.
But then after executing the first routine/procedure to display the key options available to the user,
	scrinit.prg waits patiently for a key  (f1/alt-key) to be pressed to explore the event driven GUCI screen system.
The keys are programmed by scrinit.prg to trigger the execution of routines/procedures/mini-programs stored in scrprocs.prg.
The navigation is directed by the user, but eventually GC will furnish guided study tours to lead the student through a preprogrammed series of steps.

Scrinit.prg creates a couple of key tables needed by SCR.dbf,
	initializes the alt keys and F1 by associating them with the scrprocs procedures that they will trigger,
	sets the procedure file to scrprocs.prg so that these routines will be recognized by FoxPro when the control keys are pressed
	runs the initial procedure, which merely displays the coltrol keys available to the GCUI user.
	
The main components of the GCUI after the scrinit.prg are
	1.	the scr.dbf main menu table with
		fromfilnam - the selected table that is the FoxPro focus that the user is viewing before making a new key selection
		procnam - the scrprocs.prg procedure that the event driven GCUI will probably perform when the key is pressed: UK of scr.dbf.
		', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SCRPROCS            ', N'procs for the screen system (2017)                                              ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SECTLINE            ', N'create division and word formatting signals (indent,boldital) for sectlinout.prg', N'1 sectline.prg
2 sectlinout.prg
3 copy sectlinout.dbf to temp sdv
4 OpenOffice format for margins, 9 point, and Palitino Linotype and save as HTML
5 in Neo, change |% to <>.
6 open the HTML in the browser
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SECTLINE2           ', N'create division and word formatting signals (indent,boldital) step 2            ', N'*sectline2.prg
*Nov 08
*purpose: autopopulate gnt.sectline (this field does not yet exist Dec 08)
*			the purpose is to produce sectioning text with the right indenting and formattinig code
*output: 	tempdbf1.lin (tempdbf1.linlev=indent level)
*			tempdbf2.arrow
*			sectline.wordu/fwordu

*this is a redo of sectline, but with consistent segment break logic for output (gntnum3=mxdgntnum3)
*a segment is continuous, like isn/senp. sect/unit/structure are not segments because they are gapped sometimes.
*breaks at division, line, sentence, chapter, verse start: mxdgntnum3,mxlgntnum3,mxcgntnum3,mxvgntnum3
*and the attributes should just go on all the words of the block, not merely on the end
*(isn,senp could be included)

*Definitions:
*sections are 
*	undivided (lin=sect and hed=1
*	divided. divisions are:
*		head divisions (lin=sect and hed=1) (the division that contains the verb)
*		detachments (hed=0). detachments are:
*			home detachments (lin=sect) [home detachment, foreign detachment, head division] 
*				(only 20% of detachments are home because they are usually sectored out by an intervening head division)
*			foreign detachments (lin<>sect). foreign detachments are:
*				superior (fdetach.lev<lin.lev) bold italics	(boldital)
*					1 level up (no brackets)					+1
*					2 levels up (square brackets)				+2
*				inferior (fdetach.lev>lin.lev) non-bold italics
*					1 level down (no brackets)					-1
*					2 levels down (square brackets)				-2
*				isolevel (fdetach.lev=lin.lev)
*					curly brackets.								+9

*def
*arrow (note that only ^ and v will be inserted at the end of the line)
*U=unambiguous: the head section is the only unrifted +1 level candidate
*X=level 0 section (no head section)
*^ resolve the ambiguity by looking back up-page at the nearest +1 level candidate for the head section.
*u=unambiguous: the head section is the nearest +1 level candidate and there is no candidate on the other side.
*v resolve the ambiguity by looking foreward down-page at the nearest +1 level candidate for the head section.

*Sectioning discoveries:
*27Nov08
*Originally, I had thought that indenting, bolding, italics, brackets and the page-up-down arrows could resolve
*the head-section and home-division connections completely, without resort to labeling and color,
*which could then be reserved for other important purposes, such as relations, referencing, discourse, etc.
*After a thorough attempt, it turns out that indenting of sections, bolding,italics and bracketing of detachments
*are insufficient to identify the head section or the head division in 100% of the sections,
*and that 100% identification would require additional relational mechanisms like color, lables or arrows.
*	I have discovered that at the 2% level, sectioning is a far more complex subject than I had imagined.
*This is due to the inherent complexity/richness of order syntax in Greek (tangling), not to theory.
*The sectioning "rules" are violated in several ways. The lateral head division (boldital=9) with the {} is a surprise.
*The isorift, skipping the obvious, closest head section, is also a surprise. It is different from the ordinary rift 
*where the the rift blocks the line-of-sight from dependent to head section, but is still identifiable
*because of its uniqueness.  The equidistant adjacent superior lines of the non-bold italics is also an absolute 
*ambiguity in a couple cases. This was a surprise to me because it is so rare that I had overlooked the two cases
*or never done the sectioning for those verses.
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SECTLINOUT          ', N'create utf8 HTML sectioning line file of NT for the browser                     ', N'1 sectline.prg
2 sectlinout.prg
3 copy sectlinout.dbf to temp sdv
4 OpenOffice format for margins, 9 point, and Palitino Linotype and save as HTML
5 in Neo, change |% to <>.
6 open the HTML in the browser
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SECTLINOUT2         ', N'create utf8 HTML sectioning line file of NT for the browser (logical lines)     ', N'This program is part of a series of (probably temporary) prgrams to create HTML output from FoxPro by DKK Nov2010 during the user interface project.
For history, see the gc/htmlhist/htmlhist.dbf', N'I');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SGLFKEY             ', N'execute FK validations in sglfkey.sglfksql                                      ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SHOWSTRUC           ', N'utility to show the members of structure of the clicked head (obs?)             ', N'obsolete? program does not function well now
*showstruc.prg

*system utility to show the members of structure of the clicked head
*showstruc.prg
*purpose show the members of the structure on which the cursor is placed.
*warning: even though the display is triggered from gnt.dbf,
*the display is taken from syntxsql1.dbf,
*so they will not match if gnt.dbf has been changed since the last run of syntxsql2.prg
', N'O');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SOLRCLASS           ', N'automaintain report.solrclass                                                   ', N'*solrclass.prg
*purpose: automaintain report.solrclass
*not scheduled. run anytime. not used in constraints?

SELECT report,max(class) as class FROM reportcc GROUP BY report HAVING count(distinct class)=1 INTO CURSOR temp1
INDEX ON report TAG report
SELECT report
SET RELATION TO report INTO temp1
REPLACE solrclass WITH temp1.class FOR solrclass<>temp1.class', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SYNTXSQL            ', N'The main subroutine to run syntxsql, called by everse.prg/everse2.prg           ', NULL, N'S');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SYNTXSQL1           ', N'The main validation table of gnt.dbf using constraints from syntxsql.dbf        ', NULL, N'1');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SYNTXSQL2           ', N'The 2nd main validation table of gnt.dbf using constraints from syntxsql.dbf    ', NULL, N'1');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SYNTXWHOLESQL       ', N'Utility to regenerate syntxsql.wholesql from the sql parts columns (for all rows', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TERM                ', N'produce termoutlin                                                              ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCALT1             ', N'alt_1                                                                           ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCALT2             ', N'alt_2                                                                           ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCALT3             ', N'alt_3                                                                           ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCALT4             ', N'alt_4                                                                           ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCCTRLF1           ', N'ctrl-f1 toggle to pick an attribute track                                       ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCCTRLF2           ', N'ctrl_f2                                                                         ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF1               ', N'f1 cursor down (same indent level)within the head block                         ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF10              ', N'f10 display construction list (verse only)                                      ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF11              ', N'f11 display GNT sentence from construction list (select construction head)      ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF2               ', N'f2 cursor up (same indentlevel) within the head block                           ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF3               ', N'f3 cursor down-right to the first dependent entry                               ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF4               ', N'f4 cursor up-left to the head(parent) entry                                     ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF5               ', N'f5 set select block in tocstat.dbf                                              ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF6               ', N'f6 clear select block and indent restriction in tocstat.dbf                     ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF7               ', N'f7 set indent restriction in tocstat.dbf                                        ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF8               ', N'f8 find test strings 1 in tocoutlin                                             ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCF9               ', N'f9 find test strings 2 in tocoutlin                                             ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCFCOLGRAMTAG      ', N'maintain tocfcolgramtag.prg                                                     ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCFKEY             ', N'initialize FOC navigation F-keys                                                ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCOUTLIN           ', N'autopopulate columns (indented outdescr,order2,order3) of tocoutlin.dbf         ', NULL, N'T');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCSHIFTF1          ', N'shift_f1                                                                        ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TOCSHIFTF2          ', N'shift_f2                                                                        ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TRANSFORM           ', N'create new transformation rows when adding a transformation                     ', N'*transform.prg
*purpose: alter the transformation row gntnums 

*prerequisite procedure: 
*1. create the transformation rows in gnt.dbf
*	(whole isn including row for final punct):
*SELECT * from gnt WHERE gntnum>=13277 AND gntnum<=13286 INTO dbf tempdbf1
*SELECT * from gnt WHERE isn=1314 OR isn=1313 INTO dbf tempdbf1
*SELECT gcvesr5
*APPEND FROM tempdbf1
*2. put a period at the final row word.
*
*3. REPLACE ALL tgntnum WITH  97638
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'TRANSFORM1          ', N'absorb a new inserted row into a gnt transformation isn.                        ', N'*transform1.prg
*27Aug09
*purpose: absorb a new inserted row into a gnt transformation isn. 
*Asign +1000 period number.

*Note that this is NOT an elliptical row! 
*Ellipsis is an expansion of the NT.
*Transformation is an alternate (expanded) representated to the NT.
*Ellipsis and transformation are different, alternate systems,
*	although in the simplest examples, they approach each other.

*The signal for the insert word is a changed insert verse
*This happens automatically with the scatter-insert
*Or it may be manually triggered by manually typing xxxx in the insert row verse.

*Note that there are under 1000 NU periods in the NT
*Adding 1000 to the period indicates that it is a transformation period.
*It is always necessary to add a full isn in a transformation set.
*However, if the original period has several isn''s,
*some but not all of them may be added to gnt.dbf as transformation isn''s.
*It does not matter that they all have the same new period number.
*This method of assigning new period numbers preserves unique period numbers
*	and the correspondence between the original and transformation isn.


*prerequisite
*1. BROWSE LAST FOR tgntnum= 13277 OR word=''EDWKA ''
*2. click on the desired pattern row to insert (add) 
*3. at command line: SCATTER memvar
*4. INSERT INTO gnt FROM memvar
*5. paste the tgntnum in gnt.tgntnum
*6. alter the rn to adjust the sequential position of the new row in the isn
*	(if order is set to rn, you should see the row snap into place)
*7. enter the tgntnum at the top of the program.
*8. run transform1
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'UK                  ', N'the main system program to enforce unique keys                                  ', NULL, N'Y');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'UKCOLS              ', N'utility to populate uk.ukcols after changes to ukcolnam                         ', NULL, N'N');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'UPDATSTATS          ', N'update statistical columns                                                      ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'UTF8INDXVAL         ', N'barely started ebook indexing program for file of that name                     ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'UTILCHAR2HEX        ', N'obsolete program with useful UTF8 character manipulation                        ', N'*utilchar2hex.prg
*3Sep2010
*Purpose, autogen colums of utf8code.dbf from utf8code.UTF8
*created especially for creating the utf8code table after meeting with Lyle Brouwer.
*the process involved comparing the generated code with the actual letter in gnt.wordu for RM 1.
 ', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'VALIDVALF           ', N'check vvsource                                                                  ', N'*part of the programatic enforcement of 2018 RDB integrity in preparation for the GC MVP file sharing with other experts.
CDX.prg synchronize CDX and the UK tags and expression. Include some cdx reconstruction.
ROWORD.prg	physical order of tables, will renumber ROWORD and PRK1, will reorder those tables (ROWORD.dbf UK=FILNAM)
VALIDVALQ.prg check the  validity of child values matching valid value source parent (including alias)
				(does not verify that the values are correct or consistent) Also DESCR
VALIDVALF.prg seems to duplicate validvalq but is more sensative to mistakes in colnam.dbf, particularly vvsourcfil and vvtype
CODES.prg check the validity of child values matching codes values. (also vvtype=N.
DUALFKEY2.prg check that the child tables match the parent values on both keys.
DENS.prg make sure that files with colnam.dens=.t. are dense. Also fix them  if not. Also fix the children.
REDEFINES.prg validate compound colnam concatenated from codes.

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'VALIDVALQ           ', N'important subset of validval                                                    ', N'*part of the programatic enforcement of 2018 RDB integrity in preparation for the GC MVP file sharing with other experts.
CDX.prg synchronize CDX and the UK tags and expression. Include some cdx reconstruction.
ROWORD.prg	physical order of tables, will renumber ROWORD and PRK1, will reorder those tables (ROWORD.dbf UK=FILNAM)
VALIDVALQ.prg check the  validity of child values matching valid value source parent (including alias)
				(does not verify that the values are correct or consistent) Also DESCR
VALIDVALF.prg seems to duplicate validvalq but is more sensative to mistakes in colnam.dbf, particularly vvsourcfil and vvtype
CODES.prg check the validity of child values matching codes values. (also vvtype=N.
DUALFKEY2.prg check that the child tables match the parent values on both keys.
DENS.prg make sure that files with colnam.dens=.t. are dense. Also fix them  if not. Also fix the children.
REDEFINES.prg validate compound colnam concatenated from codes.

', N'Y');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'VIEW1               ', N'test view.comment to see if programs in all rows still work                     ', N'view1.prg (I tried to call this view.prg, but prgtmp.txt FoxPro refused to allow that name with append memo).
test views in view.dbf to see if normalization or other name changes, column drops or shits, etc., might have rendered the view invalid (it will crash).

', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'VVSCOPE             ', N'valid values scope check for empty/nonempty                                     ', N'This program is replaced by temp413.prg which will be renamed to gntscope when it is finished. 17Feb24', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'VVTYPE_DERIV        ', N'validate vvtype                                                                 ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'WSTRACK             ', N'autoregenerate WSTRACK.dbf except for the comments (cary foreward)              ', N'
for info on the WS track project, see projects.dbf under WS.
', N'A');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'WWRELVAL            ', N'validate wwrel.dbf                                                              ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'VVALIAS             ', N'validate that alias chilren have alias parents                                  ', N'27Mar23
perform this utility with the other system file maintence utilities
It is possible that the alias validations are burried in  some other existing GC system validation utility, but I did not find it. ', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'PDESFILNAM          ', N'vaidate the colnam.pdesfilnam and the support inheritcol2/3/4                   ', N'*pdesfilnam.prg
*14May23
*purpose: vaidate the colnam.pdesfilnam and the support inheritcol2/3/4

*colnam.pdesfilnam (prime desendent filnam for this colnam mustbe the file it is in if pdeslev=1
SELECT * FROM colnam WHERE pdeslev=1 AND NOT vvtype$''CNL'' AND NOT vvsourcfil+colnam in ;
	(SELECT filnam+colnam FROM fcolnam) INTO CURSOR err0
IF RECCOUNT()>0
	WAIT WINDOW ''if pdeslev=1 and vvtype<>CNL, then pdesfilnam+colnam must be in fcolnam.dbf''
	RETURN
ENDIF

SELECT pcolnam,COUNT(*)  FROM inheritcol2  GROUP BY pcolnam HAVING COUNT(*)>1 INTO CURSOR temp0a
IF RECCOUNT()>0
	WAIT WINDOW ''pcolnam is UK of inheritcol2''
	RETURN
ENDIF

SELECT pcolnam,COUNT(*)  FROM inheritcol3  GROUP BY pcolnam HAVING COUNT(*)>1 INTO CURSOR temp0b
IF RECCOUNT()>0
	WAIT WINDOW ''pcolnam is UK of inheritcol3''
	RETURN
ENDIF
SELECT pcolnam,COUNT(*)  FROM inheritcol4  GROUP BY pcolnam HAVING COUNT(*)>1 INTO CURSOR temp0c
IF RECCOUNT()>0
	WAIT WINDOW ''pcolnam is UK of inheritcol4''
	RETURN
ENDIF

	
SELECT * FROM colnam WHERE pdesfilnam>'' '' AND pdeslev=1;
	AND NOT pdesfilnam+colnam in  (SELECT filnam+colnam FROM fcolnam ) INTO CURSOR err1
IF RECCOUNT()>0
	WAIT WINDOW ''colnam.pdeslef=1 must be a colnam in this filnam in fcolnam.dbf''
	RETURN
ENDIF
*SELECT distinct pdesfilnam FROM colnam WHERE pdeslev=1 INTO CURSOR temp1

*80 prime descendent filnam (that inherit but are not ancestorss

*SELECT distinct filnam FROM inheritcol2
*5
*SELECT distinct filnam FROM inheritcol3
*3
*SELECT distinct filnam FROM inheritcol4
*2

SELECT pfilnam FROM inheritcol2 UNION sele pfilnam FROM inheritcol3 ;
	UNION sele pfilnam FROM inheritcol4 UNION sele pfilnam2 FROM inheritcol3 ;
	UNION sele pfilnam2 FROM inheritcol4 UNION sele pfilnam3 FROM inheritcol4 INTO CURSOR pdesfilnam1
	
SELECT i.* FROM inheritcol2 i WHERE NOT exist (SELECT c.* FROM colnam c ;
	WHERE c.pdesfilnam=i.filnam AND i.pcolnam=c.colnam AND c.pdeslev=2) ORDER BY i.pcolnam INTO CURSOR err2
IF RECCOUNT()>0
	WAIT WINDOW ''inheritcol2 must exist in colnam.pdesfilnam as pdeslev=2''
	RETURN
ENDIF
	
SELECT * FROM colnam WHERE pdeslev=2 AND NOT pdesfilnam+colnam in ;
	(SELECT filnam +pcolnam from inheritcol2) INTO CURSOR err3
IF RECCOUNT()>0
	WAIT WINDOW ''colnam.pdesfilnam with pdeslev=2 must be in inheritcol2''
	RETURN
ENDIF
	
SELECT i.* FROM inheritcol3 i WHERE NOT exist (SELECT c.* FROM colnam c ;
	WHERE c.pdesfilnam=i.filnam AND i.pcolnam=c.colnam AND c.pdeslev=3) ORDER BY i.pcolnam INTO CURSOR err4
IF RECCOUNT()>0
	WAIT WINDOW ''inheritcol3 must exist in colnam.pdesfilnam as pdeslev=3''
	RETURN
ENDIF
	
SELECT * FROM colnam WHERE pdeslev=3 AND NOT pdesfilnam+colnam in ;
	(SELECT filnam +pcolnam from inheritcol3) INTO CURSOR err5
IF RECCOUNT()>0
	WAIT WINDOW ''colnam.pdesfilnam with pdeslev=3 must be in inheritcol3''
	RETURN
ENDIF

SELECT i.* FROM inheritcol4 i WHERE NOT exist (SELECT c.* FROM colnam c ;
	WHERE c.pdesfilnam=i.filnam AND i.pcolnam=c.colnam AND c.pdeslev=4) ORDER BY i.pcolnam INTO CURSOR err6
IF RECCOUNT()>0
	WAIT WINDOW ''inheritcol4 must exist in colnam.pdesfilnam as pdeslev=4''
	RETURN
ENDIF

SELECT * FROM colnam WHERE pdeslev=4 AND NOT pdesfilnam+colnam in ;
	(SELECT filnam +pcolnam from inheritcol4) INTO CURSOR err7
IF RECCOUNT()>0
	WAIT WINDOW ''colnam.pdesfilnam with pdeslev=4 must be in inheritcol4''
	RETURN
ENDIF

SELECT * FROM filnam WHERE filnam  in (SELECT pdesfilnam FROM colnam WHERE pdeslev=1);
	AND filnam in (SELECT pfilnam FROM pdesfilnam1) INTO CURSOR err8
IF RECCOUNT()>0
	WAIT WINDOW ''primary inheritor destination colnam.pdesfilnam may not also be ancestor in inheritcolx.dbf''
	RETURN
ENDIF
	
SELECT i.*,c.vvtype,c.* FROM inheritcol2 i,colnam c ;
	WHERE i.puk=c.colnam and NOT i.pfilnam+i.puk in (SELECT filnam+colnam FROM fcolnam WHERE filuk$''PU'' OR filnam=''UTF8INDX'') INTO CURSOR ERR9
IF RECCOUNT()>0
	WAIT WINDOW ''inheritcol2.puk must have fcolnam.filuk=P/U''
	RETURN
ENDIF

SELECT i.*,c.vvtype,c.* FROM inheritcol3 i,colnam c ;
	WHERE i.puk=c.colnam and NOT i.pfilnam+i.puk in (SELECT filnam+colnam FROM fcolnam WHERE filuk$''PU'') INTO CURSOR ERR10
IF RECCOUNT()>0
	WAIT WINDOW ''inheritcol3.puk must have fcolnam.filuk=P/U''
	RETURN
ENDIF

SELECT i.*,c.vvtype,c.* FROM inheritcol3 i,colnam c ;
	WHERE i.puk2=c.colnam and NOT i.pfilnam2+i.puk2 in (SELECT filnam+colnam FROM fcolnam WHERE filuk$''PU'') INTO CURSOR ERR11
IF RECCOUNT()>0
	WAIT WINDOW ''inheritcol3.puk2 must have fcolnam.filuk=P/U''
	RETURN
ENDIF
', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'ACCCLASS            ', N'populate parsedinfl with non contextual accent class accclass                   ', N'*4Jan24
Accclass.prg. Output parsedinfl.accclass, center of the non contextual accent system.
Input: parsedinfl,infl (see accclass accclasdet.dbf

Rerun schedule timing and triggers.
This unscheduled population utility accclass.prg is rerun whenever changes are made to parsedinfl/infl 
	particularly new inflections or diacritical changes,
	possibly even prompted by elliptical supply to GNT for syntax coding if the inflection was not already in parsedinfl (rare).
But any chanes to the accent determinants in parsedinfl/infl or clitic columns could require reruing accclass to change parsedinfl.accclass

How the program works
Accclass first produces an extesion of of parsedinfl, tempdbf1 with dozens of temporary accent attributes;
	but it lacks the populated accclass.
Many of these attributes remain burried in the tempory table tempdbf1, (which is input to the contextual accent system carap.prg)
	but some of them are extracted from tempdbf1 as parents or ancestors of accrul.dbf
	such as acccsect.isosyl and the 10 attributes of ddattrib.
After tempdbf1 is first created, it is altered to remove difficult paradigm lemmas that are ot nominative from the lemma section 4
	and transferred violently to section 5 (derived declensional).
Then the accclass.accclasql scan loop is run to finally produce tempdbf2bb and tempdbf3bb and tempdbf4bb
	which are used to triangulate, verify and possibly update parsedinfl.accclass and verify it independently against accclass.accrul and accrul.accrul.
	', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'NUMBEXCEP           ', N'autopopulate gnt.numbexcep                                                      ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'NEGRELN             ', N'autopopulate negreln.bf                                                         ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'CNSTN               ', N'autopopulate cnstn5                                                             ', NULL, N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'LABEL               ', N'autogenerate label.dbf                                                          ', N'can be run any time, should be run often.', N'U');

INSERT INTO [prg] ([PRG], [DESCR], [COMMENT], [PRGTYP]) VALUES (N'SENVAL4             ', N'validate gnt period-senp columns                                                ', N'4Oct24 see studies to fix the GNT physical order.', N'U');

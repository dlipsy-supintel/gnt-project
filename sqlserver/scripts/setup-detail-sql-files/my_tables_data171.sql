INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'all sqlnum in a code policy                                                     ', N'
Codpol/codpoloutlin.dbf (coding policies) organizes syntxsql.dbf into a logical/topical outline with groupings of policies/grammar rules.
Codpol is the method for organizing/outlining the absolute and general syntax and morphology and system rules enforced by the syntxsql constraints.
Coding policies and grammar rules blend in together and often end up being interchangeable.

This proc shows how to group or outline coding policies (codpol.codpolnum) and syntxsql.sqlnum into meaningful outlined subsets,
	for example for study of unresolved violations or exceptions.

First look in codpol or codpoloutline and find the general policy categore whose sqlnum you want to see,
then run the following sql replacing the correct codpolnum.

SELECT a.cord,a.lev,a.codpolnum,a.codpolnum2,a.poldescr,s.* FROM codpoloutlin b INNER JOIN codpoloutlin a ON a.cord=ALLTRIM(b.cord);
	LEFT OUTER JOIN codpolsqlnum c ON a.codpolnum2=c.codpolnum;
	LEFT OUTER JOIN syntxsql s ON s.sqlnum=c.sqlnum;
	WHERE b.codpolnum2=240 INTO dbf tempdbf1

When adding new codpol based on syntaxsql.sqlnum and the content of wholesql,
	use the following query to see the current presence of those sqlnum (or lack thereof) in codpol.
SELECT c.descr,a.codpolnum,s.* FROM syntxsql s LEFT OUTER JOIN codpolsqlnum a ON a.sqlnum=s.sqlnum LEFT OUTER JOIN codpol c ON a.codpolnum=c.codpolnum WHERE ''QCLAU''$s.wholesql
', 1);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'produce HTML from gnt via sectlinout.prg(DKK method wo. Brouwer generator)      ', N'run sectline.prg to get sectline.dbf
run sectlinout.prg to get sectlinout.dbf
COPY TO c:\dkkenaga\gc\temp\tempx2.txt FIELDS utf8str sdf
Open in OpenOffice 
Formast Palitino Linotype, font point 9, both margins
and save as HTML
In Neo, change |% to <>. save
click on file to launch browser

', 2);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'OpenText options                                                                ', N'tools -options (window) openoffice.writer, general
tools -optionts Openoffic.writer formatting aids tabs (puts arrows in)
tools-options load/save HTML compatibility character set from western->UTF8
', 3);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'chapout.prg                                                                     ', N'run chaptout. (produce temp5.txt, the utf8 with insrn, supisnrn,report and pseudo HTML |% for <>)
OpenOffice: open temp5.txt ctrl-A, Palitino Linotype, save as temp5.HTM, close the file
Neo (hex editor): open temp5.html, ctrl-R (replace |,ANSI latin 1, with <: replace % with >), (click on < of <PRE> at top, press delete 5 times, same with <\PRE> at bottom) SAVE, close the file
xp explorer (window-e)  double click on temp5.html to launch Mozilla,  view-page source, close Mozilla before recycling to edit


Note that without removing the <PRE></PRE> (preserve spaces and no wraparound, etc as is), the HTML source contains no font pt, but looks 9 point like in Open Office.
But when the <PRE> is removed in Neo, it looks like 11 point.

non-pt version [no font size in HTML]
<FONT FACE="Palatino Linotype, serif"><P>Matthew Chapter 1</P>

plain 11 pt version: [font size per paragraph]
<P><FONT FACE="Palatino Linotype, serif"><FONT SIZE=2 STYLE="font-size: 11pt">Matthew
Chapter 1</FONT></FONT></P>
<P><FONT FACE="Palatino Linotype, serif"><FONT SIZE=2 STYLE="font-size: 11pt"><B>1</B>
<SUP>1</SUP>?????? <SUB><FONT SIZE=1>TITLE0</FONT></SUB>
.....
<SUB>OCALL2</SUB>.</FONT></FONT></P>


run chaptout,OpenOffice (whole doc set at fontsize=10pt),Neo, Mozilla page source:  [HTML contains no 10pt]
<FONT FACE="Palatino Linotype, serif"><FONT SIZE=2><P>Matthew Chapter 1</P><P><B>1</B> <SUP>1</SUP>?????? <SUB>TITLE0</SUB>

run chaptout,OpenOffice (whole doc set at fontsize=10pt, change 3 reports to fontsize=7),Neo, Mozilla page source:  [HTML contains no 10pt and no FONT SIZE=2!]
<FONT FACE="Palatino Linotype, serif"><P>Matthew Chapter 1</P><P><B>1</B> <SUP>1</SUP>?????? <SUB><FONT SIZE=1>TITLE0</FONT></SUB>

<FONT FACE="Palatino Linotype, serif"><FONT SIZE=2><P>Matthew Chapter 1</P><P><B>1</B> <SUP>1</SUP>?????? <SUB>TITLE0</SUB>
</FONT></FONT>

<SUB><FONT SIZE=1>GEN  1</FONT></SUB>', 4);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'comment on file/directory                                                       ', N'right click on file
', 5);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'change or remove a column name from the system                                  ', N'See detailed instructions in cval.prg

also after running cval.prg:
SELECT proc
x=''procname''
BROWSE LAST FOR ''gnt''$&x
REPLACE &x WITH STRTRAN(&x,''gnt'',''gnt'') FOR ''gnt''$&x
(this programmatically changes contents of all rows in a column, even memos, without manual intervention, row by row.
It can save literally hours.
', 6);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'make temporary simplified sectline.dbf for Lyle                                 ', N'SELECT isn,div,gntnum3,sect,lin,bi1,bi2,mndgntnum3,mxdgntnum3,linlev,hed,punct,wordu,bkchapvers,word,chap,arrow,gntnum,hdptr,report,isnrn,supisnrn,class,ellips,bk,mnlgntnum3,mxlgntnum3,mxcgntnum3,mncgntnum3,mnvgntnum3,mxvgntnum3,transfv,senp,mnsgntnum3,mxsgntnum3 FROM sectline INTO dbf tempdbf2
', 7);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'inducting files from gc directory and files.dbf into filnam.dbf                 ', N'1. run files.prg to create files.dbf (this creates a table of all files in gnt with extension DBF,PRG,SCT,TXT (except file names=temp)
	(files are not automatically deleted. they have delstat=D. they may be manually deleted with delete/pack)
2. adjust the SYSTM,PROJ,STAT columns of files.dbf to gate the induction into dbfcols/filnam
3. delete any temporary/backup files etc that have files.delstat=''D'' and empty (comment: no historic value).
	(my current practice is just to delete everything with delstat=''D'')
4. run dbfcol.prg to create dbfcol.dbf (the columns of files.dbf) (no manual fields)
5. run debcols.prg. DELETE FOR delstat=''D'' AND EMPTY(comment) [remove unused and unhistoric columns form dbfcols.
	[however, if a column is being retired from colnam/fcolnam, then transfer the comment into dbfcols and save it for historic reasons]
6. select colnam: BROWSE last FOR delstat=''D'' 
	DELETE FOR delstat=''D'' , after confirming
	comment colnam columns for new entries
7. select fcolnam: BROWSE last FOR delstat=''D'' 
	DELETE FOR delstat=''D'' , after confirming
	comment colnam columns for new entries
8. add UK to UK.dbf
9. add constraints to fkey.dbf and valid values to colnamc1.dbf etc
10. run uk.prg
11. run fkey.prg


', 8);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'preparation for relative clause article                                         ', N'Started July2010, resumed 28Nov2010
see rcclassif1.prg and 2 OpenOffice odt documents on relative clauses.

Percentages for the 3x3 table of rc/rp functions:

SELECT a.dfunc,b.dfunc,MIN(STR(a.bk,2)+a.bkchapvers),MAX(STR(a.bk,2)+a.bkchapvers),count(*),ROUND(count(*)/5.92,1) as pct FROM gnt a,gnt b WHERE a.claustyp=''RCLAU'' AND a.rptr=b.gntnum GROUP BY a.dfunc,b.dfunc
SELECT a.dfunc,MIN(STR(a.bk,2)+a.bkchapvers),MAX(STR(a.bk,2)+a.bkchapvers),count(*),ROUND(count(*)/5.92,1) as pct FROM gnt a,gnt b WHERE a.claustyp=''RCLAU'' AND a.rptr=b.gntnum GROUP BY a.dfunc
SELECT b.dfunc,MIN(STR(a.bk,2)+a.bkchapvers),MAX(STR(a.bk,2)+a.bkchapvers),count(*),ROUND(count(*)/5.92,1) as pct FROM gnt a,gnt b WHERE a.claustyp=''RCLAU'' AND a.rptr=b.gntnum GROUP BY b.dfunc


Here is a good distribution of 26 kinds of relative clauses (within the basic 9 kinds)
SELECT a.dfunc,b.dfunc,a.fpair,b.fpair,count(*) FROM gnt a,gnt b WHERE a.claustyp =''RCLAU''  and a.phras2<>''RCOOR'' AND a.rptr=b.gntnum GROUP BY a.dfunc,b.dfunc,a.fpair,b.fpair


Apparently there are now 4 kinds of "incorporation"
APPF, APPIN,JORP,JRIN
and RP.dfunc=J (not real incorporation).

rcclassif1.prg creates rcclassif1.dbf
SELECT REPORT,COUNT(*) FROM GNT WHERE report$''APPF ,JORP JRIN APPIN'' GROUP BY REPORT
', 9);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'produce sectioning HTML from Brouwer generator                                  ', N'do sectline2 (to add new periods to sectline.dbf)
close sectline.dbf
run greek sectioning (exe) from start menu or desktop icons to run Lyle''s sectioning generator
pick a chapter. close generator.
go to c:temp in windows-E and double click on the chapter HTML generated by the sectioning generator to see the sectioning in the FireFox browser', 10);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'supplying ellipsis from coded link verb                                         ', N'put autopt=1 in the source row.
put cursor on row before the insersion.
run ellipsborrow.
change ellips=e remove point2

BROWSE LAST FOR ellips=''e'' AND ''ESMEN''$word
make row like other.
Remove coding for that row.
add eljust (=NOMNL)
', 11);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'changes to parsedinfl*                                                          ', N'1. add a new row to parsedinfl, possibly with scatter memvar, insert into parsedinfl from memvar.
	then make the changes in the newly inserted row to the columns from the left up to and inluding the lemmas (left of, up to cls).
	For the columns to change and the ones not to bother with, see documentation at the beginning of infl.prg.
2. If the change is in the sslemma, lemma, stword or mword/infl, perform the same change in gnt.dbf  and nstword.dbf
	(possibly also in lemmas2), lexeme, lexemev
	(possibly in gramcord_change)
	If a lemma row is added (especially by scatter memvar, insert from memvar), make sure the new lemml''s and stdm/stdl are right.
3. do infl.prg (validate visually and perform the copy at the end after the return)
4. modi comm infl. go to bottom of inst.prg: run manual overwrite of parsedinfl.dbf and infl.dbf at the command line.
5. mwordu.prg
6. BROWSE LAST FOR EMPTY(mwordu)
7. morphchain.dbf
8. the works, validating: syntxsql1.prg, uk, fkey

23Mar23 This order of operations prior  to morphchain fails because 
	morphchain is written with group involving several parsedinfl.uk1xxx
	which are populated circularly from extracts tables like mlexeme and ptcmlexeme.
So if these values in the extract parent tables start out wrong and then would get changed by the morphchain extract,
	then the morphchain validations kick in and stop its completion and the parent extract creation
	and their subsequent basic UK repopulation and the circular repopulation of their FK in parsedinf (there are about 13)
It took many hours to overcome this circularity.
I made a few changes to lexeme to synchronize it
then I used 3 uk1 from maintuk1 and repopulated the file key then reposted it back into parsed infl
	because some of the autopopulation SQLs in morphchain were causing duplicate rows in the new regenerated dbf.
then I manually posted uk1aug and finally morphchain ran through to the end.
then finally UK ran through.
', 12);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'change GRAMCORD attribute like parsing, lemma or class                          ', N'see filnam.filnam=GRAMCORD_CHANGE
There are two systems for recording change in gramcord_change.dbf: the lemma system and the other system:
1. lemma<>lemma1: lemma changes use lemma (for new gnt) and lemma1 (for original gcvers3=gc.dbf).
2. lemma1=blank: all other change fields use newval-oldval (for gnt and gcvers3).
lemma-lemma1 are only for chfield=lemma. lemma1 is redundant/unused for chfield<>lemma.
newval-oldval are unused for chfield=lemma.
gntnum and bkchapvers are always redundant fields.

Procedure to change values in one of the five columns
case change (gmorphtag)
1. initiate the gramcord rows (gntnum,bkchapvers,seq,lemma)
	for one row this is done with scatter memver (from gnt) and then insert into gramcord_change from memvar
	for multiple rows, select the rows into dbf tempdbf1, then append from tempdbf1 (into gramcord_change)
2. enter gmorphtag into chfield.
3. copy gnt.gmorphtag1 and paste it into gramcord_change.oldval
	(for group changes, just change gmorphtag1 name to oldval in tempdbf1 prior to appending)
4. copy gnt.gmorphtag and paste it into gramcord_change.newval,
	after changing the case value in gnt.gmorphtag.
	(for group changes, just change gmorphtag name to newval in tempdbf1 prior to appending)
5. enter the justification for the change in 
6. change the redundant columns in gnt: case, pars7, caseder, to reflect the new case value.
7. run infl.prg to update redundant pars7 in parsedinfl (or do it manually)

class change class from N to J
1. BROWSE LAST FOR lemma=''PAREPIDJMOS'' OR lemma=''SUNEKDJMOS'' [gnt]
2. change class,lxclass remove lexart
3. BROWSE LAST FOR lemma=''PAREPIDJMOS'' OR lemma=''SUNEKDJMOS'' [lexeme.dbf]
4. change lxclass, remove lexart, not sart,add lexeme.jsubst=S.
5. BROWSE LAST FOR lemma=''PAREPIDJMOS'' OR lemma=''SUNEKDJMOS'' [parsedinfl.dbf]
6. change mart,lexart, (not sart,sslxclass),class,lxclass. change mslxdecl from 2M to 1M (adjectival 2-terminal),substgend,
7. go to gramcord_chang and put in the change gntnum and gcchang=C and comment
8. enter the chjust (may be copied to all new rows.
9. run infl.prg to update class,lxclass in parsedinfl, sslxclass (or change them manually)
10. run morphchange to update the tables of the morphological interface.
	', 13);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'steps for reference completion                                                  ', NULL, 14);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'change column values from x to y in column z for all tables                     ', N'see cval2.prg
', 15);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'OpenOffice outlining                                                            ', N'I do not have notes on how to set outlining in OpenOffice,
but the es_men_de.odt is an ebook section in which I used 
Here is a url
http://wiki.services.openoffice.org/wiki/Documentation/OOoAuthors_User_Manual/Writer_Guide/Outline_numbering
', 16);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'diagram drawing in OpenOffice                                                   ', N'see the diagram in es_men_de.odt 
see tree1.odg/tree2.odg

1. open Apache Open Office, new document, draw
2. paste in text
3. draw top vertical over independent verb.
4. r-click on line
5. click on base bottom L
6. adjust starting point to somewhere even.
7. make other verticals and match Y-pos
8. Possible make vertical hiegth .2 times (most basic rank - relative rank) proportional.
9. draw diagonals
10. group them together. (then they can be coppied and stretched or squashed together.
11. copy (control-C) and control-V into the target esection in ubs8 Open Office odt document.
', 17);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'preliminary autosyntaxcode (obsolete)                                           ', N'This system is apparently obsolete (20Nov12) and is to be replaced by the autosyntxx.prg series
POKSECT1. Poke start section.
POKSECT2. Poke next section, if any.
FILLUNIT
CHECKSECT1
', 18);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'autosyntxx.prg series                                                           ', N'System did not get too far (see below)
autosyntuh (unit head)
autosynt1s (section)
autosynt0 (zero the sections and units back out and start over)
autosyntfill

Monday, November 19, 2012
*not done I am taking a break from morphology and switching tasks to autocoding (premature I know).
I started to write autosyntaxuh.prg
[21Nov12. How did that work out for you? What did you learn? Well, I wrote two or three autocode programs that put the proper temporary units and sections in gnt, supposedly as a guide for autocoding of reports and syntax. These were based on looking at sectioning of the Greek in open office. Results:
1. Using the programs is fairly laborious (I could streamline them, if necessary).
2. While the secioning is indispensible, the temporary units and sections would only be valuable if autocoding were successful, but
3. Autocoding is not successful, probably. It can do the easy stuff, but not the hard. 
	But reportmenu, repsemfunc, periodcmpl.prg, refcmpl.prg are sufficient to do the easy stuff.
4. As for the hard stuff, I did the two short periods and upped the kinds of errors by 44, starting from the already 80.
	It is devastating. No one would believe that the originator would make 44 kinds of errors in coding just 2 periods.
5. So what did I learn? My system is intricate and vaste, but very dark.
	There is little documentation to help with the multitude of difficulties identified by errsummar.
	I need to go back and build up much better how-to-fix documentation to shine light into all the dark corners.
	It is like my valid values project, which is shining light into dark corners.
', 19);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'coding a period in gnt*                                                         ', N'Steps (27Nov12)
1. create the sectioning text in odt (OpenOffice) by two-chapter.
2. senp: brow last for period=xxx, extend (concatenate) the senp over the senpq in any period with 2 question marks if necessary to concatenate
3. add any needed ellipsis rows
4. IMCLA/IFRAG: sele gnt; brow last for period=xxx; code the IMCLA''s for the period (topdown coding based on sectioning)
5. reportmenu-hdptr-report: code the hdptr''s of the top unit and run reportmenu on each, picking the best report to enter. Reportmenu is first based on reportcc.
	5.1 negptr
	5.2 rptr and phras2 for relative (or relative interrogative) pronouns and relative clauses
6. continue step 5 with all units, topdown
7. kaigrp,distlhd,distldep
8. claustyp,mclaustyp: brow last for period=xxx and lxclass=''V'', do all the claustyp and mclaustyp
9. semfunc: brow last for period=xxx and (report=''B'' or report=''GEN''), fill in semfunc (looking at repsemfunc)
10. periodcmpl: run periodcmpl and fix uncompleted items
11. code srcptr, refrel for class=f,o,O; 
12. for some row replace refcmpl with R, run refclass
13. run refcmpl. Keep running until fixed
14. run syntxsql1 (may vary callset=normaliz)
15. run syntxsql2, chiefpd
16. run refclass, autoosrcptr, refrel
17. run rrepder [run repderiv/repderiv2 occasionally if new report is added. (6Dec18 these programs are superseded by rrepder.prg)]

 ', 20);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'searching key words in documentation                                            ', N'Sources to search for key word lookup in documentation.
1 memo fields (comments) in normalized filnam.colnam (use memo.dbf from memos.prg)
2 programs or text files (use prgtxt.dbf from prgtxt.prg)
3 word values in columns (use namesearch.dbf from namesearch.prg)
4 OpenOffice odt files (use indexed search installed at windows toolbar.
5. value in a non-word column (use cval.prg)(see also cval2.prg)', 21);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'create utf8 document (for list of verb predtyp in first John for session)       ', N'At the bottom of temp121.prg is a copy statement into a temp2.txt from tempdbf1b.dbf with one field to perform.
Read it with notepad (apparently the escape sequence requirement is waved at this point).
Copy it with ctrl-A, ctrl-C into Open Office. (notes 19Feb13 after running temp121.prg


The utf8 escape sequence is 
* the escape sequence ''﻿'' (239,187,191)
', 22);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'code the accent syllable (virtual attribute infl.accsyl)                        ', N'SELECT mword,sylcnt,cacctyp,IIF(EMPTY(cacctyp),0,INT(sylcnt-VAL(CHRTRAN(cacctyp,''3CAOP'',''21100'')))) as accsyl FROM infl
', 23);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'relate the parsedinfl to its mlemma                                             ', N'SELECT j.sylcnt,j.cacctyp,p.* from parsedinfl p,infl i,parsedinfl l,infl j WHERE j.mword=l.mword AND p.mlemma=l.mlemma AND p.mart=l.mart AND l.mlemml=''L'' AND p.mword=i.mword AND p.class$''NOoAJ'' AND p.cnt>0 INTO CURSOR temp1


non-retentive declensional inflections
SELECT j.sylcnt,j.cacctyp,p.* from parsedinfl p,infl i,parsedinfl l,infl j WHERE j.mword=l.mword AND p.mlemma=l.mlemma AND p.mart=l.mart AND l.mlemml=''L'' AND p.mword=i.mword AND p.class$''NOoAJ'' AND p.cnt>0 and NOT EMPTY(i.cacctyp) and NOT EMPTY(j.cacctyp) AND i.sylcnt-VAL(CHRTRAN(i.cacctyp,''3CAOP'',''21100''))<j.sylcnt-VAL(CHRTRAN(j.cacctyp,''3CAOP'',''21100'')) INTO CURSOR temp2
', 24);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'normalize programs (and validation constraint programs)*                        ', N'1. run files.prg to create files.dbf (this creates a table of all files in gnt with extension DBF,PRG,SCT,TXT (except file names=temp)
	(files are not automatically deleted. they have delstat=D. they may be manually deleted with delete/pack)
2. adjust the SYSTM,PROJ,STAT columns of files.dbf to gate the induction into dbfcols/filnam
3. delete any temporary/backup files etc that have delstat=''D'' and empty (comment: no historic value).
	(my current practice is just to delete everything with delstat=''D'')
4. run dbfcol.prg to create dbfcol.dbf (the columns of files.dbf) (no manual fields)
5. run debcols.prg. DELETE FOR delstat=''D'' AND EMPTY(comment) [remove unused and unhistoric columns form dbfcols.
	[however, if a column is being retired from colnam/fcolnam, then transfer the comment into dbfcols and save it for historic reasons]
6. select colnam: BROWSE last FOR delstat=''D'' 
	DELETE FOR delstat=''D'' , after confirming
	comment colnam columns for new entries
7. select fcolnam: BROWSE last FOR delstat=''D'' 
	DELETE FOR delstat=''D'' , after confirming
	comment colnam columns for new entries
8. add UK to UK.dbf/UKCOLNAM.dbf (run ukcols)
9. add constraints to fkey.dbf and valid values to colnamc1.dbf etc
10. run uk.prg (uk1.prg)
colnamreport
cdx
redefines
numbexcep
coltotempty very slow
vvtype_deriv
emptyval (fkr uses it)
fkr very slow, temp410
(fkey1col)
inheritcol 
inhertyp very slow &&finish populating inheritcol.inhertype for inhertype=
vvtype_deriv
*filordval
dualfkey
dualfkey2
sglfkey
wwrelval
filord
gntscope

coltyp2 new 4Dec21 replacement not error detection.
emptyval.prg
validvalq
codes
dens
grelval

validvalf
cnt.prg
pct.prg
emptyval.prg
cntincol.prg
fcnt.prg
fkey1colvalid.prg
redund.prg (obsolete)
fkm.prg (program and file obsolete, half of sql''s don''t run) This program rewritten 4Dec21. Should be run before each fkey1col.

repderiv.prg [superceded by rrepder.prg, just started 6Dec18]
repderiv2.prg [superceded by rrepder.prg, just started 6Dec18]
negreln.prg
syntxsql1/2.prg (or parallel periodsql.prg)
vvscope
accrul.prg
accrul2.prg
DO refclass.prg
DO autoosrcptr.prg
DO refrel.prg
*DO discptr: (this autopopulation routine was obsoleted and incorporated into syntxsql2.prg 21Mar15 when discourse was normalized into disc/discstruhd.dbf)
negjunct.prg (7Oct18 it appears that negjunct.prg has been replaced by cnst.prg)
chiefpd.prg
qmarkimarker.prg


first coding help programs
reportmenu, refmenu, periodcmpl, refcmpl

periodcmpl
refcmpl

refclass.prg
autoosrcptr.prg
refrel.prg
discptr.prg
negjunct.prg
', 25);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'change filnam                                                                   ', N'CHANGE THE NAME OF AN EXISTING FILE TO A NEW NAME

*change the actual file name in the directory
*and in filnam.filnam
close the old table.
go to explorer and change the table name in the directory kenatad\gc
sele pcfilnam
change the old filnam to the new

*check for filnam in any programs or txt files
do prgtxt
BROWSE LAST FOR ''xpcfilrel''$fil
using find and replace, change all occurrences in the existing programs.
test the programs

*check for filnam in any memo fields, especially syntxsql.dbf
do memos
BROWSE LAST FOR ''xpcfilrel''$memofield
using find and replace, change all occurrences in the existing memo fields

*check for the filnam in any columns with coltyp=N
DO namesearch
BROWSE LAST FOR ''XPCFILREL''$UPPER(comment)

*change filnam in any regular colnam
do cval (after changing the name in the program)
go to each file and column and change the name
SELECT prg
BROWSE LAST FOR ''chang''$descr
consider more extensive change column value programs:
CVAL2,CVAL3,UKCOLS,CHANGPRGSTRING.prg

*run syntxsql1.prg and normalize programs to make sure everything is still in sync


', 26);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'backup                                                                          ', N'30Jun17

Using the newer online desktop, I transferred the 13Apr17 backup directory from the crucial thumb drive to the pomarks (which the laptop cannot read.)

In the ofline Foxpro desktyp, I copied gc syntx and f
', 27);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'cnst                                                                            ', NULL, 28);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'print/view utf8 mwordu                                                          ', N'May 2018
Microsoft has prevented FoxPro from displaying UTF8 for diacritical Koine Greek.
However UTF8 can be stored in character fields (infl.mwordu) in FoxPro dbfs. It just cannot be seen in FoxPro.
It is seen in OpenOffice. (It might be able to be seen in notepad in some circumstances with the escape sequence).
Eventually the app will be ported to a UTF8 capable platform like mysql in some capacity (if not development).
It should be noted that the inflection search and classification attributes (see colnam.comment for colnam=DIACRIT6) in the Roman diacritical and syllabic formats can be paralleled with UTF8 diacritical attributes from UTF8.dbf

Here is a routine to create an OpenOffice list of the UTF8 inflections from infl.mwordu:

SELECT mwordu FROM infl INTO dbf tempdbf1
LIST off nooptimize to mwordu.txt
Then open mwordu.txt with Open Office
At this time the desktop FoxPro was defective and was being developed on the Dell laptop which lacks OpenOffice.
So the file needed to transferred from the Dell laptop via thumb drive to the Mac Book Air to view/print from OpenOffice.
See also temp122.prg which creates a file with some UTF8.
', 29);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'view group of constructions from cnstoutlin                                     ', N'5Apr19 Method to view the negative constructions in GNT in their outline order by picking the group ordfactor (AA in this case) from cnstoutline 
SELECT a.cnstrdescr,a.ordfactor,a.cnstnum,c.cnstgrp,c.cnstpart,b.* FROM cnstoutlin a;
	LEFT OUTER JOIN cnstpart5 c ON a.cnstnum=c.cnstnum;
	LEFT OUTER JOIN gnt b ON b.gntnum=c.gntnum;
	WHERE a.ordfactor=''AA'' AND (b.negmo>'' '' OR ISNULL(c.cnstnum));
	ORDER BY a.ordfactor,c.cnstgrp,b.gntnum2 INTO CURSOR labeled_all_neg_cnst_outlin
', 30);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'maintain codpolsqlnum.primcodpol                                                ', NULL, 31);

INSERT INTO [proc] ([PROCNAME], [COMMENT], [PRK1PROC]) VALUES (N'initiate the Grammatical Commentary User Interface (GCUI) screen system         ', N'at the command line
do scrinit (qv)', 32);

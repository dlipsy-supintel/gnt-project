INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'HALFIN              ', N'Purpose of track.dbfcol (rows in files.dbf with systm=TRACK??) is to store and access comments about columns in dbfs within projects
dbfcols.dbf is the main manual/auto file with colnam for each column, plus colnam=blank for the file header
	comment is updated manually
	the rest of the fields are updated automatically from dbfcol.dbf and files by dbfcoladd.prg
	
dbfcol.dbf is a temporary created by dbfcol.prg from the directory,
	with exceptions from dbfcolignor.dbf

dbfcoladd.prg depends on prior runs of files.prg and dbfcol.prg

Hierarchy of the primary output(dbfcols.dbf):
	systm,proj,subproj,fildate,filnam -- originate from files.dbf, which is a directory subset with extended columns
	colnam,coltyp,colwid -- originate from dbfcol.dbf (rows added and columns maintained by dbfcoladd.prg)
	comment -- entered manually for the columns and files.
systm.dbf also contains systm+proj+subproj as a key.
It is a parent file (lookup file) for files.
But at the present time, the systm.dbf entries are an extract from files.dbf and there is no enforcement yet.

Note one conflict that should be resolved soon.
There are two places for file information: in the file.dbf and in dbfcols.dbf.
Maybe this is a mistake.

Another gaping hole at this time is additional project information
	that does not fall directly under the heading of a column.
	It should be in the form of a topic. I have done this before, but the column format is far from uniform.
	
	
	
	', N'1. do files.prg (auto update of files.dbf)  [maintain comment, systm,proj,subproj especially for .dbf]
2. do dbfcol.prg (auto recreate of dbfcol.dbf)  [no manual maintenance]
3. alter dbf/proj directly in dbfcoladd.prg
4. do dbfcols.prg (to update dbfcols.dbf)
5. update comments in dbfcols.dbf for columns [dictionary/info: the main purpose of the system]
6. maintain rows and comments in systm.dbf [highest level of system/project info]


');

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'BACK                ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'JOHNM               ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'GRAMCORD            ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'MORPHOLOGY          ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'NTEDITIONS          ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'SYNTAX2005          ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'SYNTAX              ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'TEXTCRIT            ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'TEMP                ', N'SYNTXSQL
Aim: largely replace programs.
Main program: SYNTXSQL.PRG
Main table: SYNTXSQL.DBF

This is an extremely ambitious subproject.
I want all the relevant sql''s in one searchable, comparable place.
So when I build, add, reprogram, change design, I have the whole picture and change systematically.
Currently, I have large numbers of overlapping programs that conflict, or are from different eras.

Challenges of the program:
1. which sql''s to run in which call (CALLSET is an extremely crude idea so far)
2. sequence the sql''s within the CALLSET.
	a. first sequence the INTO rows by ERRNUM1,ERRNUM2
	b. next use the INPUTREQ to sequence the SQL''s within ERRNUM1-ERRNUM2
3. errorsummar', N'There is no program for systm itself (entirely manual)
However, the systm,proj,subproj rows are master to files.dbf, which is master to dbfcols.dbf

*to see if the systm,proj,subproj fields coordinate :

SELECT  systm,proj,subproj from files WHERE NOT EMPTY(systm+proj+subproj) AND NOT systm+proj+subproj in;
	(sele systm+proj+subproj FROM systm);
union SELECT  systm,proj,subproj from dbfcols WHERE NOT EMPTY(systm+proj+subproj) AND NOT systm+proj+subproj in;
	(sele systm+proj+subproj FROM systm)
');

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'STUDY               ', N'The command file was captured aug 2007 to get the oldest list of sql
You can search the history of what you did.
Does the command file scroll off when it runs out of space? probably.
', NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'OTHER OLD           ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'UNICODE             ', NULL, NULL);

INSERT INTO [systm] ([SYSTM], [COMMENT], [RUNFLOW]) VALUES (N'SYNTAXOBS           ', NULL, NULL);

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (1, N'Verse List [F1]                                                                 ', NULL, N'altr', N'SCR                 ', N'VERSLIST            ', N'verslist            ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (2, N'GNT Verse                                                                       ', NULL, N'altr', N'VERSLIST            ', N'GNT                 ', N'showvers            ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (3, N'Function Key Menu [ALT-K]                                                       ', N'List of GNTGC control keys to navigate the GNTGC displays

F1			display the verse picklist

Alt K		display this list of control keys
Alt M		display the GNTGC main options menu
Alt R		display selected screen after selectecting a row from the screen with the mouse or up/down arrows
Alt A		display additional concurrent constructions, gramtags and reports window for the current verse
Alt	G		display gender accord rule menu 

Alt N		display the next screen if the screens are in a series
Alt B		display the previous screen
Alt H		display the history of screen visits
Alt S		search the labels for some input value
Alt F		display the list of filters and suboptions for this screen', N'altr', N'SCR                 ', N'SCRCTRLKEYS         ', N'altk                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (4, N'GNT GC Main Options Menu [ALT-M]                                                ', NULL, N'altr', N'SCR                 ', N'SCR                 ', N'altm                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (5, N'Construction Outline                                                            ', N'F3 displays cnstoutlin (The construction outline)', N'altr', N'SCR                 ', N'CNSTOUTLIN          ', N'scrcnstout          ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (6, N'Verse List (sentences) with Constructions                                       ', N'Verscnst is a cursor created by the F4 from GNT from a particular CNSTOUTLIN.roword3=cnsttyp row selection.
Verslist is screen cnstsnum=4. It shows a list of verses (senp) that contain  the cnsttyp (cnstoutlin.roword). It may be one particular construction or many.
	', N'altr', N'SCR                 ', N'VERSCNST            ', N'verscnst            ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (7, N'Resource Organization Outline                                                   ', N'if USED (''ORGANIZOUTLIN'')
	SELECT ORGANIZOUTLIN
ELSE
	SELECT 0
	USE ORGANIZOUTLIN
ENDIF
koutfil=''Resource Organization Outline''
BROWSE LAST TITLE (koutfil) nowait', N'altr', N'SCR                 ', N'ORGANIZOUTLIN       ', N'display_organiz     ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (8, N'Definitions                                                                     ', N'if USED (''TERMOUTLIN'')
	SELECT TERMOUTLIN
ELSE
	SELECT 0
	USE TERMOUTLIN
ENDIF
koutfil=''Terms''
BROWSE LAST TITLE (koutfil) nowait', N'altr', N'SCR                 ', N'TERMOUTLIN          ', N'definitions         ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (9, N'Report Decision Tree                                                            ', NULL, N'altr', N'SCR                 ', N'RTREEOUTLIN         ', N'display_rtree       ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (10, N'Coding Policy Outline                                                           ', NULL, N'altr', N'SCR                 ', N'CODPOLOUTLIN        ', N'display_codpol      ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (11, N'Verse List (sentence list) with Reports                                         ', NULL, N'altr', N'SCR                 ', N'VERSREP             ', N'versrep             ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (12, N'Screen Visit History                                                            ', NULL, N'altr', N'SCR                 ', N'SCRHIST             ', N'scrhist             ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (13, N'GNT Verse (Sentence) within a Construction Type                                 ', NULL, N'altr', N'CNSTOUTLIN          ', N'CNSTVERS            ', N'versespercnst       ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (14, N'Verse List with Construction Types                                              ', NULL, N'altr', N'CNSTVERS            ', N'CNSTGNT             ', N'gntpercnst          ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (15, N'Verse List (sentence list) for a particular Report                              ', NULL, N'altr', N'VERSREP             ', N'VERSREP2            ', N'repvers             ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (16, N'next gnt verse                                                                  ', NULL, N'altn', N'GNT                 ', N'GNT                 ', N'nextgnt             ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (17, N'next verse in cnstnum                                                           ', NULL, N'altn', N'CNSTGNT             ', N'CNSTGNT             ', N'nextvers            ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (18, N'previous gnt verse                                                              ', NULL, N'altb', N'GNT                 ', N'GNT                 ', N'backgnt             ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (19, N'previous verse in cnstnum                                                       ', NULL, N'altb', N'CNSTGNT             ', N'CNSTGNT             ', N'backvers            ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (20, N'Verse List (sentence) within a Construction Type                                ', NULL, N'altr', N'VERSCNST            ', N'CNSTVERS            ', N'versespercnst2      ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (21, N'GNT Verse containing a particular report                                        ', NULL, N'altr', N'VERSREP2            ', N'GNTREP              ', N'gntrep              ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (22, N'Filter Screen [ALT-F]                                                           ', NULL, N'altr', N'SCR                 ', N'SCRFILTER           ', N'altf                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (23, N'Gender Accord Rules Menus [ALT-G]                                               ', NULL, N'altg', N'SCR                 ', N'MODRULMENU          ', N'altg                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (24, N'Gender Accord Rule Menu                                                         ', NULL, N'altg', N'MODRULMENU          ', N'GAMENU1             ', N'altg                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (25, N'Gender Accord Rule SQLnum Menu                                                  ', NULL, N'altg', N'MODRULMENU          ', N'GAMENU1             ', N'altg                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (26, N'Gender Accord Rule Exception                                                    ', NULL, N'altg', N'MODRULMENU          ', N'GAMENU1             ', N'altg                ');

INSERT INTO [scr] ([SCRNUM], [DESCR], [COMMENT], [TRIG], [FROMFILNAM], [BASFILNAM], [PROCNAM]) VALUES (27, N'Gender Accord Rule SQLnum Exception Menu                                        ', NULL, N'altg', N'MODRULMENU          ', N'GAMENU1             ', N'altg                ');

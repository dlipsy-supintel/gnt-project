INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (1, 1, N'Function Key Menu (cnstfkmenu) [CTRL K]                                         ', N'Function Key 1	Display Function Key Menu (cnstmenu)
Function Key 2	Display Verse List for a particular Construction Type (cnstverse)
Function Key 3	Display NT Sentence or Independent Structure within a particular Construction Type (cnstgnt for a particular setnum)
Function Key 4	Display the NT Verse List with the Construction Types per Sentence or Independent Structure
', N'CNSTFKMENU          ', N'1       ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (2, 2, N'Button Selection Menu (cnstmenu) [function key 2]                               ', NULL, N'CNSTMENU            ', N'2       ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (3, 3, N'Construction Outline (cnstoutlin) [function key 3]                              ', N'F3 displays cnstoutlin (The construction outline)', N'CNSTOUTLIN          ', N'3       ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (4, 4, N'Verse List for a particular Construction Type (cnstverse) [function key4        ', N'Verscnst is a cursor created by the F4 from GNT from a particular CNSTOUTLIN.roword3=cnsttyp row selection.
Verslist is screen cnstsnum=4. It shows a list of verses (senp) that contain  the cnsttyp (cnstoutlin.roword). It may be one particular construction or many.
	', N'                    ', N'4       ', N'VERSCNST            ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (5, 5, N'NT Sentence within a Construction Type [function key 5]                         ', NULL, N'                    ', N'5       ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (6, 6, N'NT Verse List with Construction types [function key 6]                          ', NULL, N'                    ', N'6       ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (7, 7, N'Resource Organization Outline                                                   ', N'if USED (''ORGANIZOUTLIN'')
	SELECT ORGANIZOUTLIN
ELSE
	SELECT 0
	USE ORGANIZOUTLIN
ENDIF
koutfil=''Resource Organization Outline''
BROWSE LAST TITLE (koutfil) nowait', N'ORGANIZOUTLIN       ', N'        ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (8, 8, N'Definitions                                                                     ', N'if USED (''TERMOUTLIN'')
	SELECT TERMOUTLIN
ELSE
	SELECT 0
	USE TERMOUTLIN
ENDIF
koutfil=''Terms''
BROWSE LAST TITLE (koutfil) nowait', N'TERMOUTLIN          ', N'        ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (9, 9, N'Report Decision Tree                                                            ', NULL, N'RTREEOUTLIN         ', N'        ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (10, 10, N'Codeing Policy Outline                                                          ', NULL, N'CODPOLOUTLIN        ', N'        ', N'                    ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (11, 11, N'NT Verse List (sentence list) with reports                                      ', NULL, N'                    ', N'        ', N'SENPREP             ');

INSERT INTO [cnstmenu] ([CNSTSNUM], [ROWORD3], [DESCR], [COMMENT], [FILNAM], [FKEYNAM], [CURSORNAM]) VALUES (12, 12, N'NT Verse List (sentence list) per report                                        ', NULL, N'                    ', N'        ', N'REPSENP             ');

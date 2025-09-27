INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'd', N'divine name (may be Satan or an idol)                                           ', NULL, 1, 20);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'N', N'name of an individual human (never plural)                                      ', NULL, 2, 332);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'T', N'title of a human for an extended time                                           ', NULL, 3, 21);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'H', N'geographic person name like Egyptian                                            ', N'SELECT * FROM gnt WHERE ppto=''H'' AND upper=''U'' AND lemma<>''IOUDAIOS'' AND lemma  in (SELECT lemma FROM refnam)
*0
these people names are not in REFNAM except for IOUAIOS''
', 4, 53);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'P', N'unnamed person                                                                  ', N'added 19Dec12 to support new report=DO1 object of person for bitransitive verbs.
', 5, 156);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'G', N'group of people                                                                 ', NULL, 6, 2);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'p', N'place                                                                           ', N'SELECT * FROM gnt WHERE ppto=''p'' AND upper=''U'' AND NOT lemma in (SELECT lemma FROM refnam)
upper place names must be in REFNAM', 7, 211);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'i', N'immaterial (abstract) substantive                                               ', NULL, 8, 683);

INSERT INTO [ppt] ([PPT], [DESCR], [COMMENT], [ROWORD], [CNT]) VALUES (N'o', N'material object (including energy/light/dark)                                   ', NULL, 9, 237);

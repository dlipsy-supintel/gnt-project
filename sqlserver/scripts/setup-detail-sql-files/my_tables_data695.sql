INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (1, N'Original person, city, country with same-lemprofil copies, unique multioccurance.  refrel=MORIG     ', N'all occurrances of these names have the same origid');

INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (2, N'Original person, place, but more than one individual MARIA, homonym=H,multioccurance. refrel=MORIG  ', NULL);

INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (4, N'Original Single person, city, country (no copies) (no origid=recnum), singleoccurance. refrel=NINDV ', NULL);

INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (8, N'Name Synonyms of 1 or 2 or 4 refrel=MSYNN                                                           ', NULL);

INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (11, N'People group like AIGUPTIOS or FARISAIOS (upper case)                                               ', NULL);

INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (21, N'Never used as substantive. Qualifier of a City                                                      ', NULL);

INSERT INTO [refcode] ([REFCODE], [COMMENT], [COMMENT2]) VALUES (3, N'Original person,place but some instances of lemprofil are in refnam & some are not. refrel=MORIG    ', NULL);

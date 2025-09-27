INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'ACFPAIR   ', N'adjunct-complement functional pair, 2st level head-specified gramatical relation', NULL, N'ACFPAIR             ', N'ACFPAIR   ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'CLASS     ', N'morphological class (FGEGNT) below the lexical level                            ', NULL, N'CLASS               ', N'CLASS     ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'DFUNC     ', N'dependent function                                                              ', NULL, N'DFUNC               ', N'DFUNC     ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'FPAIR     ', N'dependent-head functional pair,1st level head-specified gramatical relations    ', NULL, N'FPAIR               ', N'FPAIR     ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'LXCLASS             ', N'GRAMCLAS  ', N'gramcord lexical class                                                          ', N'SELECT b.gramtag,a.gntnum2,a.gntnum,a.senp,a.bkchapvers FROM gnt a,tempdbf1 b,lxclass r WHERE a.periodcmpl=1 and a.lxclass=r.lxclass AND b.colnam=''GRAMCLAS '' AND r.gramclas=b.val1 ORDER BY b.gramtag,a.gntnum2 INTO dbf tempdbf1a
', N'GRAMCLAS            ', N'GRAMCLAS  ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'GREL      ', N'grammatical relation (2th level of non-head-specified grammatical relation)     ', NULL, N'GREL                ', N'GREL      ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'REPORT              ', N'GREL1     ', N'grammatical relation (1th level of non-head-specified grammatical relation)     ', N'SELECT b.gramtag,a.gntnum2,a.gntnum,a.senp,a.bkchapvers FROM gnt a,tempdbf1 b,report r WHERE a.periodcmpl=1 and a.report=r.report AND b.colnam=''GREL1 '' AND r.grel1=b.val1 ORDER BY b.gramtag,a.gntnum2 INTO dbf tempdbf1a', N'GREL1               ', N'GREL1     ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'LXCAT     ', N'lexical category (FGEGNT)                                                       ', NULL, N'LXCAT               ', N'LXCAT     ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'LXCLASS   ', N'lexical class (FGEGNT) below lexical category                                   ', NULL, N'LXCLASS             ', N'LXCLASS   ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'NOMCLASS            ', N'NOMCLASS  ', N'nominal class, highest level class from which all other classes are divided     ', N'SELECT b.gramtag,a.gntnum2,a.gntnum,a.senp,a.bkchapvers FROM gnt a,tempdbf1 b,lxclass r,gramclas g,tclass t  WHERE a.periodcmpl=1 and t.tclass=g.tclass and r.gramclas=g.gramclas and a.lxclass=r.lxclass AND b.colnam=''NOMCLASS'' AND b.val1=t.nomclass ORDER BY b.gramtag,a.gntnum2 INTO dbf tempdbf1a', N'NOMCLASS            ', N'NOMCLASS  ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'PNSJUST   ', N'reason for making this component a predicate complement rather than a subject   ', NULL, N'PNSJUST             ', N'PNSJUST   ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'REPHFUNC  ', N'alternate head component function for aclass-bclass-adfunc-bdfunc               ', NULL, N'REPHFUNC            ', N'REPHFUNC  ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'REPORT    ', N'report most detailed operational level of gramatical relation (4th level)       ', NULL, N'REPORT              ', N'REPORT    ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'TCLASS              ', N'TCLASS    ', N'traditional 8 classes found in dictionaries                                     ', N'SELECT b.gramtag,a.gntnum2,a.gntnum,a.senp,a.bkchapvers FROM gnt a,tempdbf1 b,lxclass r,gramclas g WHERE a.periodcmpl=1 and r.gramclas=g.gramclas and a.lxclass=r.lxclass AND b.colnam=''TCLASS'' AND b.val1=g.tclass ORDER BY b.gramtag,a.gntnum2 INTO dbf tempdbf1a', N'TCLASS              ', N'TCLASS    ');

INSERT INTO [tocfcolsql] ([FILNAM], [COLNAM], [DESCR], [TOCCNTSQL], [PFILNAM], [PCOLNAM]) VALUES (N'GNT                 ', N'TISJUST   ', N'reason interrogative TIS functions exceptionally as subject contrary to gen rule', NULL, N'CODES               ', N'TISJUST   ');

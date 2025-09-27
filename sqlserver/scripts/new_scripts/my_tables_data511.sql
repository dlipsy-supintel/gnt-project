INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (1, N'substantive lexemes (lxcat=S)                                                   ', N'Head function (b.hfunc) determinant policy 1 for substantives (a.lxcat=S): b.hfunc=s

', N'SELECT b.hfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''S'' AND not b.hfunc$''sF'' INTO CURSOR temp1', N'l', 0);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (6, N'conjunctive dependents (bdfunc=C)                                               ', N'Head function (b.hfunc) determinant policy 6 for conjunctive dependents (b.dfunc=C): match external dependent function (b.hfunc=a.dfunc) for all a.lxcat  except for a.lxcat=P, b.hfunc=b.

', N'SELECT b.hfunc,a.lxcat,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND b.dfunc=''C'' AND UPPER(b.hfunc)<>a.lxcat AND NOT b.hfunc+a.lxcat$''bP'' AND a.dfunc$''BSJC'' AND b.hfunc<>''F'' INTO CURSOR temp1', N'l', NULL);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (7, N'medial words with conjunctive dependent functions (adfunc=C)                    ', N'Head function (b.hfunc) determinant policy 7 for conjunctive dependents (a.dfunc=C): b.hfunc=c and a.dfunc=B (b.hfunc=a.dfunc)
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.dfunc=''C'' AND b.hfunc+b.dfunc<>''cB'' INTO CURSOR temp1', N'a', NULL);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (8, N'adjectival dependents (bdfunc=J)                                                ', N'Head function (b.hfunc) determinant policy 8 for adjectival dependents (a.dfunc=C): b.hfunc=s except for lxcat=V where hfunc=lxcat
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND b.dfunc=''J'' AND b.hfunc<>''s'' AND b.hfunc+a.lxcat<>''VV'' AND b.hfunc<>''F'' INTO CURSOR temp1', N'l', 4);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (9, N'conjunction (lxcat=C)                                                           ', N'Head function (b.hfunc) determinant policy 9 for conjunctions (a.lxcat=C): b.hfunc=a.dfunc=B
(note that it is rare for lxcat=C to be a head word)

', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''C'' AND UPPER(b.hfunc)<>a.dfunc INTO CURSOR TEMP1', N'a', NULL);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (10, N'adverb/preposition with adverbial dependent and adverbial dependent function    ', N'Head function (b.hfunc) determinant policy 10 for adverb/prepostion (a.lxcat=BP) and a.dfunc=BJ and b.dfunc=B: b.hfunc=b
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat$''BP'' AND a.dfunc$''JB'' AND b.dfunc=''B'' AND b.hfunc<>''b'' INTO CURSOR TEMP1', N'l', NULL);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (11, N'preposition with substantival dependent                                         ', N'Head function (b.hfunc) determinant policy 11 for prepostion (a.lxcat=P) with b.dfunc=S: b.hfunc=P normally, with 3 exceptions.

5.1.  b.dfunc=S	then b.hfunc=P normally (report=OP)
prepositions (a.lxcat=P) with all dependent function (a.dfunc=SJB) have a overwhelmingly prepositional head function (b.hfunc=s) (with their OP) (b.dfunc=S)
However prepositions (a.lxcat) with an adverbial dependent function (a.dfunc=B) may exceptionally have an adverbial head function (b.hfunc=b) with nominative complements (report=OPN. count=4) (b.dfunc=S).
Likewise articular prepositions (a.lxcat) with an substantival dependent function (a.dfunc=S) may exceptionally have an substantival head function (b.hfunc=s) with appositive/epexegetical modifiers (report=APPPR/EPEX. count=7. class=N/f respectively) (b.dfunc=S).
SELECT b.acfpair,a.dfunc,b.report,count(*) FROM gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr;
	AND b.dfunc=''S'' AND a.lxcat=''P'' AND a.dfunc$''BJS'' GROUP BY b.acfpair,a.dfunc,b.report
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat$''P'' AND b.dfunc=''S'' AND NOT b.hfunc$''PF'' AND NOT b.report+b.hfunc$''OPN  b,APPPRs,EPEX s'' INTO CURSOR TEMP1', N'l', 2);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (12, N'preposition with adverbial dependent and substantival dependant function        ', N'Head function (b.hfunc) determinant policy 12 for prepostion (a.lxcat=P) with b.dfunc=P and a.dfunc=S: b.hfunc=s=a.dfunc
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''P'' AND a.dfunc=''S'' AND b.dfunc=''B'' AND UPPER(b.hfunc)<>a.dfunc INTO CURSOR TEMP1', N'l', NULL);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (2, N'verb with report BFNEG                                                          ', N'Head function (b.hfunc) determinant policy 2 for verb (a.lxlass=f) with b.report=BFNAG then (b.dfunc=B and a.dfunc=B and b.hfunc=b
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''V'' AND a.dfunc=''B'' AND b.dfunc=''B'' AND b.report=''BFNEG'' and b.hfunc<>''b'' INTO CURSOR TEMP1
', N'a', 5);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (13, N'verb with verbal dependent                                                      ', N'Head function (b.hfunc) determinant policy 13 for verb (a.lxcat=V) with b.dfunc=''B'' and b.report<>BFNAG. then (a.dfunc=V=a.lxcat
', N'SELECT b.hfunc,a.lxcat,b.dfunc,b.cmplsen,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''V'' AND b.dfunc=''B'' AND b.report<>''BFNEG'' AND b.hfunc<>a.lxcat INTO CURSOR temp1
', N'l', 5);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (14, N'verb with gen-app-epex                                                          ', N'Head function (b.hfunc) determinant policy 14 for verb (a.lxcat=V) with b.grel$''GEN  ,APP  ,EPEX ''. then (b.hfunc=s)
This is not really a head function determinant policy. It is mearly a definition of those three grel.

', N'SELECT b.hfunc,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND b.grel$''GEN  ,APP  ,EPEX '' AND NOT b.hfunc$''sF'' INTO CURSOR temp1
SELECT b.hfunc,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''V'' AND a.dfunc=''S'' AND b.dfunc=''S'' AND b.grel$''GEN  ,APP  ,EPEX '' AND b.hfunc<>''s'' into cursor temp1
', N'a', 1);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (15, N'verb with substantival dependent not gen-app-epex                               ', N'Head function (b.hfunc) determinant policy 15 (complement of 14) for verb (a.lxcat=V) with a.dfunc=S and b.dfunc=S and not b.grel$''GEN  ,APP  ,EPEX ''. then (b.hfunc=V)
', N'SELECT b.hfunc,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''V'' AND a.dfunc=''S'' AND b.dfunc=''S'' AND NOT b.grel$''GEN  ,APP  ,EPEX '' AND b.hfunc<>a.lxcat into cursor temp1', N'l', 1);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (16, N'adverb with substantival dependent and substantival dependent function          ', NULL, N'SELECT b.hfunc,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''B'' AND a.dfunc=''S'' AND b.dfunc=''S'' AND b.grel<>''GENOB'' AND upper(b.hfunc)<>a.dfunc into cursor temp1', N'a', 1);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (17, N'adverb/adjective with object                                                    ', NULL, N'SELECT b.hfunc,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat$''JB'' AND b.dfunc=''S'' AND b.grel$''GENOB,OP   ,GCM  ''  AND b.hfunc<>''P'' into cursor temp1
', N'P', 2);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (18, N'adverb with WS complement                                                       ', NULL, N'SELECT b.hfunc,b.* from gcvers5 a,gcvers5 b WHERE a.recnum=b.suptr AND a.lxcat=''B'' AND b.dfunc=''S'' AND b.grel=''WS   ''  AND b.hfunc<>''b'' into cursor temp1
', N'l', 3);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (3, N'head with attributive modifier                                                  ', N'
do hfuncderiv
SELECT hfuncpol,count(*),sum(IIF(UPPER(hfunc)=lxcat,1,0)),cnt(*)-sum(IIF(UPPER(hfunc)=lxcat,1,0)) FROM tempdbf1 GROUP BY hfuncpol
It can be seen from this distribution that 91% of hfunc adopt the lxcat of the head (the main conversion order policy for report.hfunc)
Most of the exceptions to the lxcat conversion order rule are non-substantives with attributive modifiers (hfuncpol=3) or substantival substantivizers (acfpair=Zs, gen,app,epex, hfuncpol=19)

SELECT b.hfuncpol,count(*),sum(IIF(UPPER(b.hfunc)=b.lxcat,1,0)),cnt(*)-sum(IIF(UPPER(b.hfunc)=b.lxcat,1,0)) FROM tempdbf1 b GROUP BY b.hfuncpol
SELECT b.hfuncpol,a.convord,a.descr,a.hfuncset,count(*),sum(IIF(UPPER(b.hfunc)=b.lxcat,1,0)),cnt(*)-sum(IIF(UPPER(b.hfunc)=b.lxcat,1,0)) FROM tempdbf1 b,hfuncpol a WHERE a.hfuncpol=b.hfuncpol GROUP BY b.hfuncpol,a.descr,a.convord,a.hfuncset INTO CURSOR hfunc_convord
', NULL, N's', 4);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (19, N'head with substantival adjective not gen-op-gcm                                 ', N'
do hfuncderiv
SELECT hfuncpol,count(*),sum(IIF(UPPER(hfunc)=lxcat,1,0)),cnt(*)-sum(IIF(UPPER(hfunc)=lxcat,1,0)) FROM tempdbf1 GROUP BY hfuncpol
It can be seen from this distribution that 91% of hfunc adopt the lxcat of the head (the main conversion order policy for report.hfunc)
Most of the exceptions to the lxcat conversion order rule are non-substantives with attributive modifiers (hfuncpol=3) or substantival substantivizers (acfpair=Zs, gen,app,epex, hfuncpol=19)', NULL, N's', 2);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (20, N'adverbial adjective                                                             ', NULL, NULL, N'l', NULL);

INSERT INTO [hfuncpol] ([HFUNCPOL], [DESCR], [COMMENT], [WHOLESQL], [CONVORD], [HFUNCSET]) VALUES (21, N'prepositions                                                                    ', NULL, NULL, N'a', NULL);

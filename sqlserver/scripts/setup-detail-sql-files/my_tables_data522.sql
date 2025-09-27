INSERT INTO [ihustyp] ([IHUSTYP], [CNT], [IHUSTYPNAM], [CONVERSION], [COMMENT], [PCT]) VALUES (N'S', 6665, N'substantival        ', N'c', N'The hfunc policy is nondefault.
Three exceptions are permitted (see sqlnum=1243-1246)
1. nondefault hfunc=substantival if the dependent has acfpair=Js/Ss
2. nondefault hfunc=prepositional if the head has lxcat=B/J and the dependent is its object.
3. nondefault hfunc=adverbial if the head has lxcat=C and a.dfunc=B (to reduce nonterminal syntagmas in the conjunctive web)

SELECT a.class,a.lxcat,a.dfunc,b.class,b.lxcat,b.hfunc,b.dfunc,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lxcat=''C'' GROUP BY a.class,a.lxcat,a.dfunc,b.class,b.lxcat,b.hfunc,b.dfunc,b.report
', 57);

INSERT INTO [ihustyp] ([IHUSTYP], [CNT], [IHUSTYPNAM], [CONVERSION], [COMMENT], [PCT]) VALUES (N'D', 4962, N'default             ', N'n', NULL, 42);

INSERT INTO [ihustyp] ([IHUSTYP], [CNT], [IHUSTYPNAM], [CONVERSION], [COMMENT], [PCT]) VALUES (N'P', 79, N'prepositional       ', N'c', N'The hfunc policy is nondefault.
Three exceptions are permitted (see sqlnum=1243-1246)
1. nondefault hfunc=substantival if the dependent has acfpair=Js/Ss
2. nondefault hfunc=prepositional if the head has lxcat=B/J and the dependent is its object.
3. nondefault hfunc=adverbial if the head has lxcat=C and a.dfunc=B (to reduce nonterminal syntagmas in the conjunctive web)

SELECT a.class,a.lxcat,a.dfunc,b.class,b.lxcat,b.hfunc,b.dfunc,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lxcat=''C'' GROUP BY a.class,a.lxcat,a.dfunc,b.class,b.lxcat,b.hfunc,b.dfunc,b.report
', 1);

INSERT INTO [ihustyp] ([IHUSTYP], [CNT], [IHUSTYPNAM], [CONVERSION], [COMMENT], [PCT]) VALUES (N'B', 24, N'adverbial           ', N'c', N'The hfunc policy is nondefault.
Three exceptions are permitted (see sqlnum=1243-1246)
1. nondefault hfunc=substantival if the dependent has acfpair=Js/Ss
2. nondefault hfunc=prepositional if the head has lxcat=B/J and the dependent is its object.
3. nondefault hfunc=adverbial if the head has lxcat=C and a.dfunc=B (to reduce nonterminal syntagmas in the conjunctive web)

SELECT a.class,a.lxcat,a.dfunc,b.class,b.lxcat,b.hfunc,b.dfunc,b.report,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lxcat=''C'' GROUP BY a.class,a.lxcat,a.dfunc,b.class,b.lxcat,b.hfunc,b.dfunc,b.report
', 0);

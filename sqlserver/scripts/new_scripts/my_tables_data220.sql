INSERT INTO [tocidea] ([DESCR], [COMMENT], [PRK1TOCI]) VALUES (N'adjects with dependents, potential verbal/prepositional head function.frel=Sj   ', N'SELECT a.lemma,b.report,b.report2,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.fpair=''Sj'' GROUP BY a.lemma,b.report,b.report2
', 1);

INSERT INTO [tocidea] ([DESCR], [COMMENT], [PRK1TOCI]) VALUES (N'adverbs with dependents, potential verbal/prepositional head function.frel=Sb   ', N'SELECT a.lemma,b.report,b.report2,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.fpair=''Sb'' GROUP BY a.lemma,b.report,b.report2 INTO CURSOR temp1
', 2);

INSERT INTO [tocidea] ([DESCR], [COMMENT], [PRK1TOCI]) VALUES (N'standard inflections with two lemmas                                            ', N'SELECT mword,count(*),MIN(class+'' ''+lemma+pars7),MAX(class+'' ''+lemma+pars7) FROM parsedinfl WHERE stdm=''S'' GROUP BY mword HAVING count(distinct lemma)>1
', 3);

INSERT INTO [tocidea] ([DESCR], [COMMENT], [PRK1TOCI]) VALUES (N'inflections with two lemmas                                                     ', N'SELECT mword,count(*),MIN(class+'' ''+lemma+pars7),MAX(class+'' ''+lemma+pars7) FROM parsedinfl WHERE stdm$''NS'' GROUP BY mword HAVING count(distinct lemma)>1
*35

SELECT mword,count(*),MIN(class+'' ''+lemma+pars7),MAX(class+'' ''+lemma+pars7) FROM parsedinfl WHERE stdm$''NS'' GROUP BY mword HAVING count(distinct lemma+lexart)>1
*a variant giving 63 because of the two AUTOS.
', 4);

INSERT INTO [tocidea] ([DESCR], [COMMENT], [PRK1TOCI]) VALUES (N'adverbial by class                                                              ', N'see cat.comment under fcat=B', 5);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'C', N'1  ', N'complementary adverbial                                                         ', 1, 209, 2, N'All adverbial repsemfunc (report.dfunc=B) have advtype>'' '' (23) and no other repsemfunc rows have advtype>'' ''
	so that advtype>'' '' if and only if dfunc=B (adverbial).
	
Complementary adverbials are the adverbial subset of complementary adjuncts (along with the substantival and adjectival subsets).

Complementary adverbials in turn are partitioned by advtype into four subsets:
	1
	2
	A
	B
All advtype=1/2/A/B are complementary adverbials. (not quite, advtype=A has three intimlev).
Like complementary adjuncts in general, complementary adverbials may be immediate or mediated (repsemfunc.ca=C/M).
');

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'2', N'2  ', N'mediator to complementary OP                                                    ', 2, 19, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'B', N'L  ', N'where local                                                                     ', 3, 1867, 20, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'B', N'T  ', N'when temporal                                                                   ', 4, 1474, 15, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'B', N'R  ', N'why reason, purpose, cause, result                                              ', 5, 1208, 14, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'B', N'M  ', N'how manner                                                                      ', 6, 948, 11, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'B', N'A  ', N'how means, agent, instrument                                                    ', 7, 702, 7, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'b', N'P  ', N'comparative adverbial                                                           ', 8, 285, 3, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'b', N'X  ', N'how much, extent, degree                                                        ', 9, 260, 3, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'b', N'F  ', N'if, conditional                                                                 ', 10, 206, 2, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'b', N'G  ', N'general reference, concerning                                                   ', 11, 158, 2, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'b', N'B  ', N'attributive circumstantial participle                                           ', 12, 73, 1, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'NN ', N'negative                                                                        ', 13, 874, 10, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'C C', N'conjunctive adverbial                                                           ', 14, 529, 6, N'SELECT b.dfunc,b.class,b.lemma,COUNT(*),MIN(b.acfpair),MAX(b.acfpair) FROM gnt b,repsemfunc r WHERE r.report=b.report AND r.semfunc=b.semfunc AND r.advtype=''C C'' GROUP BY b.dfunc,b.class,b.lemma into cursor conjunctive_adverbials

conjunctive adverbials are a subset/type of adverbials with repsemfunc.advtyp=C C.
They are largely grel=ALSEV but also include class=PMT
Although they are all adverbial, they are not all conjunctive or conjunctions,
	but they all have a conjunctive semantic flavor.');

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'NN?', N'interrogative negative                                                          ', 15, 64, 1, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'TN ', N'temporal negative                                                               ', 16, 29, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'I  ', N'imperative                                                                      ', 17, 21, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'CNC', N'conjunctive negative                                                            ', 18, 21, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'R C', N'conjunctive result, so then                                                     ', 19, 19, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'? ?', N'interrogative                                                                   ', 20, 8, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'TN?', N'temporal interrogative negative                                                 ', 21, 5, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'T', N'MN ', N'negative of manner                                                              ', 22, 1, 0, NULL);

INSERT INTO [advtype] ([ADVTYPE1], [ADVTYPE], [DESCR], [ROWORD], [CNT], [PCT], [COMMENT]) VALUES (N'I', N'E  ', N'interruption                                                                    ', 23, 262, 3, NULL);

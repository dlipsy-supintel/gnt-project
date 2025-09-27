INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (3, N'A', N'A', 6342, N'article                                                                         ', NULL, 1, 66);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (4, N'J', N'J', 345, N'first attributive position attributive                                          ', NULL, 2, 4);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (7, N'j', N'J', 275, N'second attributive position attributive                                         ', NULL, 3, 3);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (2, N'P', N'P', 184, N'first predicate position attributive                                            ', N'First predicate position attributive occurs prior to the first article, and it must belong to one of the small set of predicate position attributive lexemes (lexeme.ppos=P) (adjectival or pronominal). Predicate position attributives may go either just before the first article or just before the second article, but not in both.', 4, 2);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (6, N'p', N'P', 125, N'second predicate position attributive                                           ', N'Second predicate position attributive occurs after the head and second position genitive prior to the second article, and it must belong to one of the small set of predicate position attributive lexemes (lexeme.ppos=P) (adjectival or pronominal). Predicate position attributives may go either just before the first article or just before the second article, but not in both.', 5, 1);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (8, N'o', N'O', 280, N'anarthrous attributive organizer (clause, participle or preposition)            ', N'Anarthrous organizers in station 11 are attributive relative clauses, anarthrous participles or anarthrous attributive PP. They go after the second position attributive but before the final appositive or other substantival in station 12. Note that adjectives are excluded from this anarthrous attributive position. Even though there are three distince types of organizers in station 11, they are not ordered within the station. Neither are they exclusive, like conjunction and genitive in station 1.
', 6, 3);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (2, N'0', N'G', 69, N'pre-articular genitive                                                          ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
If the genitive occurs in the outside stations 1 or 12, then the alternative conjunction or substantival modifier does not occur.

', 7, 1);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (5, N'G', N'G', 77, N'first position genitive                                                         ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
', 8, 1);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (6, N'g', N'G', 1629, N'second position genitive                                                        ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
', 9, 17);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (9, N'3', N'G', 6, N'rare post-second-article genitive                                               ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
If the genitive occurs in the outside stations 1 or 12, then the alternative conjunction or substantival modifier does not occur.
This exceptional genitive occurs only after some attributive that follows the head, and only on heads that have no prior modifiers except the article.


', 10, 0);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (1, N'R', N'S', 1, N'relative pendant to articular AUTOS, report=RPEND                               ', NULL, 11, 0);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (9, N's', N'S', 186, N'substantival position, appositive or epexegetical                               ', NULL, 12, 2);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (1, N'B', N'B', 85, N'adverbial modifier of articular substantival heads                              ', N'The adverbial modifier of the articular substantival head occurs after any conjunctions or prearticular genitive and before anything else.
Genitives are the most variable in their position, having two regular stations and sharing two additional stations. coordinating adverbs are the only other modifier type that may vary its station. There are only 6 such exceptions, and they are simply ignored, not even marked as exceptions, because adverbial modifiers are really peripheral to the internal structure of the articular phrase.

27May17 They are all adverbial except for the one RPEND to O AUTOS. 

Here is the list of adverbial coordinating conjunctions from lexeme.conjtyp:
SELECT * from lexeme WHERE conjtyp$''KkCX'' INTO CURSOR temp22
Here is the same list from gnt.mmarker
SELECT lemma,count(*) FROM gnt WHERE mmarker$''KkBb'' GROUP BY lemma INTO CURSOR temp21


SELECT a.lemma,l.conjtyp,count(*),r.asmtyppos,MAX(a.gntnum),MAX(a.report) FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma INNER JOIN report r ON a.report=r.report INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.art$''Aa2'' WHERE a.dfunc=''B'' AND a.rephfunc=''s''  GROUP BY a.lemma,l.conjtyp,r.asmtyppos INTO CURSOR temp23
', 13, 1);

INSERT INTO [asmtyppos] ([ASMPOS], [ASMTYPPOS], [ASMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (9, N'b', N'B', 3, N'adverbial subordinator clause modifying a verbal head noun (BVN)                ', NULL, 14, 0);

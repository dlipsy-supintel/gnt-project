INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'1', N'B', N'B', 86, N'leading adverbial modifier of articular substantival head                       ', N'The adverbial modifier of the articular substantival head occurs after any conjunctions or prearticular genitive and before anything else.
Genitives are the most variable in their position, having two regular stations and sharing two additional stations. coordinating adverbs are the only other modifier type that may vary its station. There are only 6 such exceptions, and they are simply ignored, not even marked as exceptions, because adverbial modifiers are really peripheral to the internal structure of the articular phrase.

27May17 They are all adverbial except for the one RPEND to O AUTOS. 

Here is the list of adverbial coordinating conjunctions from lexeme.conjtyp:
SELECT * from lexeme WHERE conjtyp$''KkCX'' INTO CURSOR temp22
Here is the same list from gnt.mmarker
SELECT lemma,count(*) FROM gnt WHERE mmarker$''KkBb'' GROUP BY lemma INTO CURSOR temp21


SELECT a.lemma,l.conjtyp,count(*),r.aphmtyppos,MAX(a.gntnum),MAX(a.report) FROM gnt a INNER JOIN lexeme l ON a.lemma=l.lemma INNER JOIN report r ON a.report=r.report INNER JOIN gnt h ON h.gntnum=a.hdptr AND h.art$''Aa2'' WHERE a.dfunc=''B'' AND a.rephfunc=''s''  GROUP BY a.lemma,l.conjtyp,r.aphmtyppos INTO CURSOR temp23
', 1, 3);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'1', N'0', N'G', 72, N'pre-articular genitive                                                          ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
If the genitive occurs in the outside stations 1 or 12, then the alternative conjunction or substantival modifier does not occur.

', 2, 2);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'1', N'P', N'P', 195, N'first predicate position (prearticular) attributive                             ', N'First predicate position attributive occurs prior to the first article, and it must belong to one of the small set of predicate position attributive lexemes (lexeme.ppos=P) (adjectival or pronominal). Predicate position attributives may go either just before the first article or just before the second article, but not in both.', 3, 6);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'1', N'R', N'S', 1, N'relative pendant to articular AUTOS, report=RPEND                               ', NULL, 4, 0);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'2', N'G', N'G', 81, N'first position genitive                                                         ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
', 5, 2);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'2', N'J', N'J', 356, N'first attributive position attributive                                          ', NULL, 6, 11);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'3', N'g', N'G', 1676, N'second position genitive                                                        ', N'The genitive has four optional positions, 1, 5 before the head and 6 (most frequent) and 9 (rare) after the head, although the articular structure almost never has genitive in two stations or even two genitives unless they are coordinated.
The second position genitive and the second predicate position attributive did both go in position 6 before 13Sep19 when p was separated into position 7. They seldom both occur on the same head, but when they do the trailing genitive comes first followed by the trailing predicate position attributive. By separating the position, the elimination of grel=JARTX was facilitated.

', 7, 50);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'3', N'p', N'P', 129, N'second predicate position attributive                                           ', N'Second predicate position attributive occurs after the head and second position genitive prior to the second article, and it must belong to one of the small set of predicate position attributive lexemes (lexeme.ppos=P) (adjectival or pronominal). Predicate position attributives may go either just before the first article or just before the second article, but not in both.
The second position genitive and the second predicate position attributive did both go in position 6 before 13Sep19 when p was separated into position 7. They seldom both occur on the same head, but when they do the trailing genitive comes first followed by the trailing predicate position attributive. By separating the position, the elimination of grel=JARTX was facilitated.

', 8, 4);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'4', N'3', N'G', 6, N'rare post-second-article genitive                                               ', N'The genitive has four optional stations, 1, 6 before the head and 7 (most frequent) and 12 (rare) after the head, although the articular structure almost never has genitive in two stations.
If the genitive occurs in the outside stations 1 or 12, then the alternative conjunction or substantival modifier does not occur.
This exceptional genitive occurs only after some attributive that follows the head, and only on heads that have no prior modifiers except the article.


', 9, 0);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'4', N'j', N'J', 283, N'second attributive position attributive                                         ', N'aphmtyppos=j second attributive is trailing attributive, like asmtyppos=p (second predicate position attrib) but complex.
It has three elements: J2 (which may be J2P), JPRPA, JR (which may be JPOA), all occurring frequently.
All three elements never occur on the same head, but sometimes any two do,
	almost always in that order,
But in CL 1:23 J2P-JR-J2P occur in that order, showing that the two (J2P and JR) are considered equivalent,
	even though syntactically they are not the same at all
	since one has the second position article while the other is an anarthrous organizer.
See aphmviolate.dbf to see the final resolution of the 9 former grel=JARTX into regular articular phrase modifiers done 13Sep19.

To make position 8 a little more complex, the other trailing attributive aphmtyppos=t 9tanglec anarthrous attributive participle)
	also occurs but under aphmtyppos=t, not j.
It can be separated into its own aphmtyppos since it is isolated, never occurring with any other trailing attributive.', 10, 8);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'4', N'n', N'N', 58, N'second attributive position attributive anarthrous PP                           ', NULL, 11, 2);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'4', N'r', N'R', 201, N'second attributive position attributive relative or subordinator clause         ', NULL, 12, 6);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'4', N't', N'T', 5, N'tangled anarthrous attributive participle report=JPA                            ', N'Prior to 13Sep19, the second position attributive had position 7 and the anarthrous organizer (RP, PP or anarthrous participle) had position 8. But on that date in the project to eliminate grel=JARTX (exceptions to the articular phrase modifier order), the following changes were made:
7p second predicate position attributive
8j second attributive position: 
	1 J2/J2P
	2 JPRPA
	3. JR/JOPOA
8t	tangled anarthrous attriutive participle (report=JPA)
This last category has only 5 members because if there is another possible report (e.g. CIROB) then that report will be chosen.
The 5 tangled trailing anarthrous attributive participles are somehow tangled with the head even though they are anarthrous exceptionally,
	and cannot be extricated.
', 13, 0);

INSERT INTO [aphmtyppos] ([APHMPOS], [APHMTYPPOS], [APHMTYP], [CNT], [DESCR], [COMMENT], [ROWORD], [PCT]) VALUES (N'5', N's', N'S', 202, N'appositive position, appositive or epexegetical                                 ', NULL, 14, 6);

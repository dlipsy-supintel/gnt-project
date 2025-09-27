INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NOMNL', N'nominal clause (subject or predicate occurs and a implies link verb)                                                    ', NULL, 500, 62, 1);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'CLONE', N'This elliptical supply has been cloned from another lexeme occurrence in the sentence (parsing may or may not match)    ', N'Clone (gnt.eljust=CLONE/CLON2/CLON3) is the second most common justification for supplying ellipsis (after nominal). It means that an existing lexeme in the nearby contex is duplicated in the structure because there are two parallel sets of dependents in the independent structure that require two different heads.
Prior to 25Feb19 I had a separate eljust=PARLL, but that was eliminated and changed to CLONE.


SELECT a.bkchapvers,ABS(a.gntnum2-b.gntnum2) as dist,a.ellips,a.gntnum ,a.gntnum2,b.gntnum as gntnumb,b.gntnum2,a.eljust FROM gnt a,gnt b WHERE a.ellips$''12'' AND a.point2=b.gntnum AND ABS(a.gntnum2-b.gntnum2)<100 AND EMPTY(a.eljust) INTO CURSOR cntxt

The distance between the words is less than 100.', 204, 25, 2);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'CLON2', N'cloned from the previous sentence or two                                                                                ', NULL, 23, 3, 3);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'CLON3', N'This elliptical supply is cloned from a cognate of the lemma occurring in this sentence (or close).                     ', NULL, 5, 0, 4);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'IDOU ', N'nominal clause authorized by IDOU                                                                                       ', NULL, 21, 3, 5);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'SALUT', N'This elliptical verb GRAFW organizes the salutation of the epistle into an independent clause.                          ', NULL, 15, 2, 6);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'DEI  ', N'NU period has no main indep fin verb, only (imperative) infin. DEI is supplied to make it a clause.                     ', NULL, 6, 1, 7);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'DEUTE', N'This supplied verbe makes DEUTE function as an imperative verb, even though DEUTE is an adverb.                         ', NULL, 3, 0, 8);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'STRIK', N'striking parallel in a passage in the same book                                                                         ', NULL, 1, 0, 9);

INSERT INTO [eljust] ([ELJUST], [DESCRIP], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'NOTES', N'This ellipsis is non-typical with justification in notes (fall-through status)                                          ', NULL, 23, 3, 10);

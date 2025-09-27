INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'u', N'both partners are upper and the first is not place: APP                         ', NULL, 270, 1, 1);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'm', N'the modifier has a modifier other than article: APP                             ', NULL, 241, 1, 2);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'n', N'applositve: the second partner is noun or personl pronoun                       ', NULL, 211, 1, 3);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'p', N'participial appositive ARCWN or not qualified as attributive                    ', NULL, 11, 0, 4);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'P', N'prepositional appositive EIS to IO                                              ', NULL, 7, 0, 5);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'f', N'appositive APPF to a relative  clause                                           ', NULL, 7, 0, 6);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N't', N'anarthrous trailing adjective modifying an articular head is appositive         ', N'This is essentially a definitional tautology since the policy is that trailing adjectivals of articular heads must be articular. The attrsjust for this violation is attrsjust=t', 7, 0, 7);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'c', N'adjective appositive with noun conjunct sibling                                 ', NULL, 5, 0, 8);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'j', N'trailing case-concordant adjective appositive to a noun non-concordant gend-numb', NULL, 4, 0, 9);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'd', N'duplicate word appositive                                                       ', NULL, 2, 0, 10);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N'k', N'EKASTOS appositive to personal pronoun                                          ', NULL, 2, 0, 11);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'Z', N's', N'appositive: modifier has noun conjunct sibling so must be substantival          ', NULL, 2, 0, 12);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'1', N'leading attributive before articulr head (catch all remainder)                  ', NULL, 19589, 82, 13);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'B', N'default for anarthrous head: attributive attrscale is less than head attrscale  ', NULL, 1886, 8, 14);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'2', N'trailing attributive before articulr head (catch all remainder)                 ', N'SELECT b.* FROM gnt a,gnt b,gnt c WHERE a.gntnum=b.hdptr AND a.senrn<b.senrn AND b.class=''A'' AND b.gntnum+1=c.gntnum AND c.case=''G'';
	AND a.class=''N'' AND c.case+c.gend<>b.case+b.case INTO CURSOR temp1
INDEX on gntnum TAG gntnum
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE attrsjust2 WITH ''2'' FOR temp1.gntnum>0
', 693, 3, 15);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'A', N'second position article                                                         ', N'Most pairs of substantival head and concordant modifier are just=N, either:
Noun: non-noun attributive; 
or Noun: noun appositive (because second)

A few are decided on other structurl grounds
	(e.g. second position participles or relative clause).

But  139 are decided by the attributive scale
	
SELECT dfunc,attrsjust,count(*) FROM gnt ;
	WHERE attrsjust>'' '' GROUP BY dfunc,attrsjust INTO CURSOR attrsjust_distrib

In this file, the reversal of attrscale where override just=M,V is revealed
and so is the count for the normal attrscale with that pair of classes.
SELECT a.class,b.class,b.just,a.attrscale,a.pronadj,a.prontyp,b.attrscale,b.pronadj,b.prontyp,count(*),;
	MIN(a.lemma),MAX(a.lemma),MIN(b.lemma),MAX(b.lemma) ;
	FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.just$''AMV''  ;
	GROUP BY a.class,b.class,b.just,a.attrscale,a.pronadj,a.prontyp,b.attrscale,b.pronadj,b.prontyp ;
	INTO CURSOR attrscale

At first glance RM 2: 1 W ANQRWPE PAS O KRINWN looks like it should not need override just=V (to indicate that KRINWN is appositive rather than attributive) because tha adjective PAS requires KRINWN to be substantival.
But that is circular reasoning. What prevents PAS from modifying ANQRWPE? How does the system know that PAS modifies KRINWN and not ANQRWPE? The answer is that the vocatative head cannot address every man explicitly, even though it addresses everyone implicitly. But that is too semantic and subtile to program. Compare CL 1:23 EN PASj KTISEI Tj UPO TON OURANON to see that an anarthrous head may have both PAS and second position modifier. Therefore, the everse autopopulate routine for just avoids this circularity and does not automatically count the trailing participle or adjective as a substantival just because it has an attributive modifier.

', 692, 3, 16);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'U', N'unparsed modifier of head fully concordant with article. irreg attrscale.       ', N'SELECT b.attrsjust2,b.* FROM gnt a,gnt b,gnt r WHERE a.gntnum=b.hdptr AND a.gntnum=r.hdptr AND r.class=''A''  AND b.case='' '' AND a.case=r.case AND a.gend=r.gend AND a.numb=r.numb AND (b.acfpair=''Js'' OR b.grel=''APP '') AND a.attrscale<=b.attrscale into cursor temp1', 351, 1, 17);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'O', N'AUTOS is attributive to OUTOS                                                   ', NULL, 12, 0, 18);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'3', N'third position articular attributive                                            ', NULL, 10, 0, 19);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'J', N'trailing anarthrous adjective modifies leading anarthrous adjective: attributive', NULL, 7, 0, 20);

INSERT INTO [attrsjust] ([ACDFUNC], [ATTRSJUST], [DESCR], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'J', N'T', N'anarthrous adjective with TOS modifies anarthrous adjective: attributive        ', NULL, 2, 0, 21);

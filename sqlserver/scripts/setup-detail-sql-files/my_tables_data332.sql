INSERT INTO [case] ([CASE], [CASENAME], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'N', N'nominative', NULL, 24752, 31, 1);

INSERT INTO [case] ([CASE], [CASENAME], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'G', N'genitive  ', NULL, 19642, 24, 2);

INSERT INTO [case] ([CASE], [CASENAME], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'D', N'dative    ', NULL, 12181, 15, 3);

INSERT INTO [case] ([CASE], [CASENAME], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'A', N'accusative', NULL, 23411, 29, 4);

INSERT INTO [case] ([CASE], [CASENAME], [COMMENT], [CNT], [PCT], [ROWORD]) VALUES (N'V', N'vocative  ', N'The vocative case is primarily functional, not morphological.  About 80% of the functionally vocatives words in the GNT are actually nominative. 
I changed all the GRAMCORD morphological nominatives that gramcord coded as case=V back to case=N, even though I give GREL=VOC functionally.

Morphological vocative occurs mainly in masculine signular second declension as a noun or adjective. There is one occurrence of an attributive vocative participle. No vocative form occurs in pronouns or articles. The vocative analogue in finite verbs or personal pronouns is the second person. The only femine vocatives are GUNAI and QUGATER. There are no neuter or plural vocative forms.


Most vocative cases are used as vocatives, but once in a while they have other functions as agreeing modifiers of vocatives. There are four attributive adjectives and an attributive parriciple and some appositives. The only other one is the object complement call vocative, report=OCALV.

SELECT subdecl,mlxdecl,class,COUNT(*),MIN(mword),MAX(mword) FROM parsedinfl WHERE case=''V'' GROUP BY subdecl,mlxdecl,class INTO CURSOR voc_distrib
***********
2Jun21 Not true:
GC changed all the voc=nom inflection cases from Gramcord into case=''N''

The NU GNT has 896 functional vocatives (SELECT * FROM gc2 WHERE ''V''$pars71).
573 of the 896 point to alternative nominative denormalized secondary rows for the same occurrence.
 [SELECT * FROM gc2 WHERE ''V''$pars71 AND seq<>seq1 AND seq1 in (SELECT seq FROM gc2 WHERE substr(pars71,7,1)=''N'' ]

SELECT gcchang,a.* FROM gnt a,gramcord_chang g,gc2 WHERE a.gntnum=g.gntnum AND gc2.seq=a.seq AND right(pars71,1)=''N'' AND a.class=''V''

*********2Jun21
GC did not chang any case V to N.
SELECT gcchang,a.* FROM gnt a,gramcord_chang g,gc2 WHERE a.gntnum=g.gntnum AND gc2.seq=a.seq AND right(pars71,1)=''N'' AND a.class=''V''
The nominative case was merely selected in the gc2.dbf between the N row and the V row (Gramcord always had both unless the form class was vocative, different from the nominative.)', 319, 0, 5);

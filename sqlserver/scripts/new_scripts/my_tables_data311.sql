INSERT INTO [artic] ([ARTIC], [ADESCR], [CNT], [COMMENT], [PCT]) VALUES (N'N', N'word must be anarthrous (not have article as a subordinate) art=3/blank         ', 193, NULL, 81);

INSERT INTO [artic] ([ARTIC], [ADESCR], [CNT], [COMMENT], [PCT]) VALUES (N'S', N'word must be articular or it must have an adjectival modifier (case>            ', 1, NULL, 0);

INSERT INTO [artic] ([ARTIC], [ADESCR], [CNT], [COMMENT], [PCT]) VALUES (N'Y', N'word must be articular (i.e. have an article as a subordinate) artp=A2a         ', 42, N'There are 6 definitins of articular.
SELECT artp,art,count(*) FROM gnt WHERE periodcmpl=1 AND (artp>'' '' OR art>'' '') GROUP BY artp,art

proximal artp=A
	(the head has an actual proximal article)
1	art=2	and it also has a second attributive position modifier that has an article--second article
2	art=A	it has no second attributive modifier
3	art=a	it is attributive

distal artp=blank (although these are articular in an elliptical sense, they are anarthrous in a proximal sense)
	(the head does not have an actual/proximal or ellipstical/shared/distal article modifier in the proximal hierarchy
4	art=2	it also has a second attributive position modifier that has an article--second article
5	art=A	it has no second attributive modifier
6	art=a	it is attributive

7	art=3	anarthrous but it has a second attributive position modifier that has an article--second article
	(the head has an elliptical/shared/distal articles modifier but no proximal article

SELECT artp,artp,count(*) FROM gnt WHERE periodcmpl=1 AND (artp>'' '' OR art>'' '') GROUP BY artp,art
SELECT a.art,r.artic,count(*),MIN(gntnum),MAX(gntnum) from gnt a,report r WHERE a.periodcmpl=1 AND a.report=r.report GROUP BY a.art,r.artic

report.artic=Y means that the word with that report must have art=A,2,a (sqlnum=98)
report.artic=N means that the word with that report must have art=3 or blank.

SELECT b.report,a.artp,a.art,b.artp,b.art,r.artic,r.sartic,r.articp,r.sarticp,count(*) FROM gnt a,gnt b,report r WHERE b.report=r.report AND a.gntnum=b.hdptr AND a.periodcmpl=1 AND (b.report=''J2'' OR b.report=''J3'') GROUP BY b.report,a.artp,a.art,b.artp,b.art,r.artic,r.sartic,r.articp,r.sarticp INTO CURSOR j2j3

	', 18);

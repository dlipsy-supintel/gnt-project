INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'agree   ', 18, N'4', 6);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'cnst    ', 69, N'old constructions: not used 19Jan16', 11);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'complet ', 8, N'1 done first (after preval)
', 1);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'ellips  ', 8, N'6', 8);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'hier    ', 61, N'hier is done by syntxsql2.prg not by syntxsql1.prg
SELECT DISTINCT LEFT(comment,1),callset from callset into cursor callset_order


However, sometimes in the past I have vacillated.
Originally hier was reserved for syntxsql2.prg but was later put in syntxsql1.prg as a compromise because those errors needed to show. These sql are basically done in both programs.
', 10);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'kaigrp1 ', 3, N'2', 4);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'normaliz', 427, N'7
This name NORMALIZE was given to seq''s that  enforce normalization rules on the tables and their relations to their columns. However, as it evolved, it grew to mean virtually any other sql that did not involve GNT. This is particularly inappropriate for the morphology sql''s (especially involving parsedinfl) under the name of normaliz. If the sql''s were properly parceled out into careful compartments, morphology would be its own callset. The only reason this confusing shortcut is tolerated is that under the present syntxsql enforcement process in syntxsql1/2.prg, the sorting is irrelevant since all constraints are enforced each run anyway and the order/organization is more or less irrelevant.


SELECT * from syntxsql WHERE callset=''normaliz'' AND ''gnt''$wholesql AND NOT ''exgntnum''$wholesql AND NOT ''cnstpart5'' $wholesql
', 9);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'preval  ', 41, N'0
The new fronted validation set 19Jan16
', 2);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'report  ', 8, N'3', 5);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'report1 ', 19, NULL, 3);

INSERT INTO [callset] ([CALLSET], [CNT], [COMMENT], [ROWORD]) VALUES (N'rpt     ', 683, N'5
rpt is the default constraint that operates against gnt.dbf
SELECT * from syntxsql WHERE callset=''rpt'' AND NOT ''gnt''$wholesql 
', 7);

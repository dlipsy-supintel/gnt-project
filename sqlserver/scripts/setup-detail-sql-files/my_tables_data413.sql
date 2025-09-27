INSERT INTO [drgoals] ([GOALNUM], [COMMENT], [GOAL]) VALUES (1, NULL, N'Each lexeme should have only one lemma/lemprofil                                                    ');

INSERT INTO [drgoals] ([GOALNUM], [COMMENT], [GOAL]) VALUES (2, N'SELECT lemma,count(*),MIN(lexart),MAX(lexart),count(distinct lexart) FROM lexeme GROUP BY lemma HAVING count(*)>1
', N'Each lemma/lemprofil should have only one lexeme (but see lexart)                                   ');

INSERT INTO [drgoals] ([GOALNUM], [COMMENT], [GOAL]) VALUES (3, NULL, N'Each lexeme should have only one lexeme fclass and lexeme subclass                                  ');

INSERT INTO [drgoals] ([GOALNUM], [COMMENT], [GOAL]) VALUES (4, NULL, N'Each lexeme subclass should have only one default function                                          ');

INSERT INTO [drgoals] ([GOALNUM], [COMMENT], [GOAL]) VALUES (5, NULL, N'Morphological class is the same a lexeme fclass except that verbal fclass is broken into f,n,p      ');

INSERT INTO [drgoals] ([GOALNUM], [COMMENT], [GOAL]) VALUES (6, N'10Jun10
SELECT fpair,report,count(*) FROM gnt WHERE class$''MP'' AND dfunc=''S'' AND art='' '' GROUP BY fpair,report
SELECT art,count(*),ROUND(count(*)/2.24,0) as pct FROM gnt WHERE class$''MP'' AND dfunc=''S'' GROUP BY art
54 of the 224 substantival PP are anarthrous (24%).
But  the majority, 29 of those, are GENPR, which I am forthwith changing to attributive, report name notwithstanding.
7 are app
In Jun 2010 the substantival IO PP and substantival DATOP PP were reverted to adverbial, where they have traditionally gone (I had made them substantival to be functionally consistent with the typical noun/pronoun IO--to elevate function to an independent position from class/morphology.)

In JN 7:40 EK TOU OCLOU elliptically means (TINES) EK TOU OCLOU (as contrasted with ALLOI TOU OCLOU.
Supplying the elliptical word TINES is not necessary because the anarthrous PP may be substantival per se, theoretically.
However, anarthrous substantival PP are rare and confusing, and I have a goal/policy of avoiding them. The high degree of ellipticality of NT Greek is indisputable in my mind, and no one will dispute that TINES is an appropriate understood word. Ellipses are only used because their explicit form is obvious.
', N'Reduce the number of anarthrous substantival PP as much as possible                                 ');

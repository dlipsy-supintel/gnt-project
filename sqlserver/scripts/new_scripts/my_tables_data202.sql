INSERT INTO [studies2] ([STUDY2], [COMMENT], [SQL], [PRK1STUD2]) VALUES (N'conjuncts that refer to the same source (Granville Sharp rule)                  ', NULL, N'SELECT kaigrp FROM gnt WHERE kaigrp>0 AND orefptr>0 AND upfunc=''S'' AND NOT class$''fnCTB'' GROUP BY kaigrp HAVING count(distinct orefptr)=1 AND count(*)>1
', 1);

INSERT INTO [studies2] ([STUDY2], [COMMENT], [SQL], [PRK1STUD2]) VALUES (N'can the attributive perfect participle KATJRTISMENA in RM 9:22 be middle?       ', N'Some exegetes (the Calvinists call them Arminians, though this is not an official or standard Arminian position) say that KATJRTISMENA is middle (and that it means that the vessles of wrath prepared themselves for destruction), whereas the usual passive translation implies that God was the preparer, which does not accord with what some people take to be the love of God or conduce to human responsibility, as Paul indicated.

How likely is it that  KATJRTISMENA is middle? And if so, how likely is it that it has the reflexive meaning the middle advocates assign it?
I side with Gramcord and all the translators in making it passive.

Let us start with the parsing facts as Gramcord interprets them. The difference between passive and active is morphologically objective, but the difference between middle and passive is contextually determined by Gramcord since their form is always identical. However, most of the Gramcord parsing decisions are undisputed.

First we see that KATARTIZW is clearly used in all three voices, which is unusual.
(Only 45 verbs of the 2647 verbs (2%) occuring more than once have all 3 voices).  The fact that it occurs elsewhere in the middle form lends initial encouragement to the middle participle interpretation.  The two times that KATARTIZW is used in the middle voice (aorist) are transitive with explicit non-reflexive direct object, with the the middle meaning "for myself" as usual.
"Out of the mouth of babes you prepared praise for yourself. You prepared a body for me, for your own purpose." And every active occurrance of KATARTIZW takes an explicit direct object.  The verb is as completely transitive as possible.

Next we see that the NT (the 20% that has been coded for syntax at this point) has 56 attributive perfect participles, 90% of them passive. less then 4% are middle. At random, the chances are more than 20 to 1 against the the middle interpretation.  It may also be seen by changing the query slightly that the attributive proportions are totally different from the adverbial and predicate adjective perfect participles, where the active and passive numbers are about equal.
I conclude that attributive perfect participles are uniquelly overwhelmingly passive.  If the query (the statistical count)  were strictly morphological and had overlooked the attributive function and lumped the perfect participles together, this critical fact of the distribution would have been completely obscured. 

The actual case is against the middle is even stronger.

The only 2 attributive middle perfect participles are in Rev 13 and both mean "wearing".  They take direct objects (or at least an accusative object).


* a list of all perfect middle participles
SELECT lemprofil,rchan,count(*) FROM gnt WHERE class=''p'' AND voic=''M'' AND tens=''R'' GROUP BY lemprofil,rchan INTO CURSOR temp1
We here observe that over 90 percent of the 32 perfect middle participles of any funciton mean something like "wearing".

So I conclude that most middle-passive perfect attributive participles are passive, not middle, and the few that are middle belong almost exclusively to a of "wearing" group, "putting something on for oneself". So the probability is statistically negligable that KATJRTISMENA is middle.

From the semantic perspective, this middle interpretation is based on a common misunderstanding of the Greek middle voice.  They think that middle is reflexive "he prepared himself".  We see in both of the middle occurrances of this verb that that is definitely not what the middle means because it always already has some other direct object (reflexive is never a second direct object). No translator translates them as reflexive. Grammarians are tireless in pointing out that the middle is not reflexive (though it may occasionally be translated that way for want of a middle English equivalent).  (But the point is still rejected by some anyway). It does not mean "he prepared himself". In Greek, reflexive is expressed with the active/middle transitive verb and the reflexive pronoun (EKATJRTISEN EAUTON). (PARECOMENOS SEAUTON TI 2:7) With a completely transitive verb like KARARTIZW, middle means "he prepared something for himself".  So the attributive perfect passive participle cannot be reflexive because it cannot take a reflexive direct object. (there are no attributive participles of any voice or tense that take the reflexive object EAUTON).  
(SELECT a.word,a.tens,b.word from gnt a, gnt b WHERE a.gntnum=b.hdptr AND a.class=''p'' AND a.rchan=''J'' AND b.report2=''REFLX'')  

So the final irony is that even if the arguer could have KATJRTISMENA be middle, it would not do him any good because it would not have the reflexive meaning he wants it to have anyway.  Without an explicit object it would be confusion.

', N'SELECT tens,voic,count(*) FROM gnt WHERE periodcmpl=1 AND rchan=''J'' AND class=''p'' GROUP BY tens,voic

SELECT rchan,voic,count(*) FROM gnt WHERE periodcmpl=1 AND tens=''R'' AND class=''p'' GROUP BY rchan,voic
', 2);

INSERT INTO [studies2] ([STUDY2], [COMMENT], [SQL], [PRK1STUD2]) VALUES (N'is there an operational dif between 2nd position attributive &appositives? yes. ', NULL, N'see sqlnum=339

SELECT b.rchan,b.class,b.upfunc,b.dnfunc,count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.report=''APP'' AND b.periodcmpl=1 GROUP BY b.rchan,b.upfunc,b.class,b.dnfunc


SELECT a.report,b.rchan,b.class,b.upfunc,b.dnfunc,b.report,MAX(b.gntnum),count(*) from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.report=''APP'' AND b.periodcmpl=1 GROUP BY a.report,b.rchan,b.upfunc,b.class,b.dnfunc,b.report

2nd position attributive participles (       267 as of 20% completed) never have genitives or adjectival qualifiers.
All participles that possibly can be made adjectival are so coded by me (report=J2P).
This is massive evidence that the Greek speakers did not consider these articular participles substantives.

Similarly,
I have not permitted any appositions of class=J .
As a control, only 3 such words that would be candidates for J2 actually do have adnomial modifiers (Gen or adj).
As another control, many appositives have adnomial modifiers (i.e. they are substantive adnomials that have adnomials).
So the fact that adjectival and participial adnomials do not have adnomials tends to put them in the adjectival function (functional adjectives cannot have modifiers except for the second position article).

', 3);

INSERT INTO [studies2] ([STUDY2], [COMMENT], [SQL], [PRK1STUD2]) VALUES (N'max length of the J1 phrase is 6 (thereafter shift to J2) see notes.dbf. JD 0: 1', NULL, NULL, 4);

INSERT INTO [studies2] ([STUDY2], [COMMENT], [SQL], [PRK1STUD2]) VALUES (N'adjective modify nearest agreeing candidate, exc restric. see notes.dbf JN 1:9  ', NULL, NULL, 5);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MT 5:17', N'MJ NOMISJTE, negative imperative, MJ QJSAURIZETE                                ', N'It is sometimes claimed that the second person NEGATIVE imperative is formed with the subjunctive, not the imperative mood. However this is actually only an option, not a general rule. In fact the majority of negative second person imperatives are formed with the imperative mood.

*There are 35 instances of imperatives with negative in the 25% of completed NT.
SELECT b.word,a.pers,a.* from gnt a,gnt b WHERE a.mood=''M'' AND a.gntnum=b.hdptr AND b.negmo=''M'' AND a.pers=''2'' AND a.mclauftyp=''m''

*There are 31 instatces of subjunctives with the negative, but some of these are not imperative.
SELECT b.word,a.pers,a.* from gnt a,gnt b WHERE a.mood=''S'' AND a.gntnum=b.hdptr AND b.negmo=''M'' AND a.pers=''2''

*however, only 5 of these are imperative functionally, and they are all singular
SELECT b.word,a.pers,a.* from gnt a,gnt b WHERE a.mood=''M'' AND a.gntnum=b.hdptr AND b.negmo=''M'' AND a.pers=''2'' AND a.mclauftyp=''m''

sele cnstmast
BROWSE LAST FOR INLIST(cnstnum,70,64,68,76,17,72,18,67,10,66,60,3,73)
BROWSE LAST FOR mclauftyp<>''q''
SELECT a.pers,a.numb,a.mood,a.tens,a.mclauftyp,b.acfpair,b.report,a.periodcmpl,MIN(c.cnstnum),MAX(c.cnstnum),count(*),MIN(a.gntnum),MAX(a.gntnum),MIN(a.bkchapvers),MAX(a.bkchapvers),MIN(b.word),MAX(b.word) from gnt a,gnt b,cnstpart5 c WHERE a.gntnum=b.hdptr AND b.negmo=''M'' AND a.pers=''2'' AND b.gntnum=c.gntnum GROUP BY a.pers,a.numb,a.mood,a.tens,a.mclauftyp,b.acfpair,b.report,a.periodcmpl INTO CURSOR temp2

In spite of these three ways, it appears that Greek negative aorist imperative can only be made with subjunctive mood.

imperative present or aorist positive (mclauftyp=m) is made with mood=M
imperative aorist negative is made with mood=S
', 1);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MT14: 7', N'shared dependent between superior and subordinate units                         ', N'AUTj', 2);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MT14:16', N'bracketed noun shows equivalence between elliptical O DE and O DE IJSOUS        ', NULL, 3);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MT14:17', N'EIMJ with only one conjunct=ONLY                                                ', NULL, 4);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MT19:16', N'participle may be considered adverbial, substantival or attributive             ', N'EIS ELQWN', 5);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MK11: 3', N'genitive AUTOU in swing position but not reporting to both nouns.               ', NULL, 6);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MK12:40', N'closeness of the articular participle to the RC                                 ', NULL, 7);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MK14: 3', N'KEFALJS omits the EPI from MT26: 7. adverbial use of noun same w/wo prep        ', NULL, 8);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'MK14: 8', N'typical ellipsis of the transitive DO. Greek is DIFFERENT from English in ellips', N'In English, PROELABEN needs the DO, but not in Greek. The point here is to weaken the literal hermaneutic, the part that condemns supplying ellipsis, which many seminaries emphasize, but which needs instead to be taken com grano salis rather than as a fundamental rule. I would like to write a book "when the literal KJ supplies the ellipsis in italics, it is not committing the sin of exegesis; rather it is commiting the grace of rendering good Greek into good 17th century English; and you should do likewise into 21st century English."


', 9);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'LK 1: 2', N'the closeness of the nom pred substantive and the subject                       ', N'The removal of GENOMENAI does not change the meaning of the clause, but it changes UPJRETAI from predicate nominative to subject.
', 10);

INSERT INTO [example] ([BKCHAPVERS], [EXAMPLE], [COMMENT], [PRK1EXMPL]) VALUES (N'LK 2: 2', N'semantic-lexical vs syntactical determination of function (GO/SUBJG)            ', N'The genitive absolute VP JGEMONEUONTOS has two dependent components, both singular genitive nouns, both following the verb. The GO is the place and the SUBJG is the person, lexical properies. The component functions are lexically determined. This verb will prefer person over place as subject in the subject-object pecking order. They are not determined by order or morphology or hierarchy or phrase membership.
', 11);

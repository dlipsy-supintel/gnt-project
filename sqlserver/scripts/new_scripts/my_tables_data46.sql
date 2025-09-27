INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AC        ', N'i', N'independent                                                                                         ', NULL, 1, 1, 9, 6);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AC        ', N'S', N'subject                                                                                             ', NULL, 2, 1, 9, 4);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AC        ', N'V', N'addressee                                                                                           ', NULL, 3, 1, 9, 5);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AC        ', N'L', N'complement                                                                                          ', N'I. Complements are (ac=L, acdfunc=O,P,R,T; acfpair=Os,OV,OP,PV,RV,TP,Tb), one of the two main types adjunct complements (adjunct, complement, ac=L,B). The other four minor adjunct complement types are subject, addressee, conjunctive and independent (ac=S,V,C,i). (see codes under colnam=AC)
There are 92 complement reports in 19 grel and 13 grel1 (SELECT * from report WHERE acdfunc$''ORPT'' ORDER BY roword3 INTO CURSOR complement_reports)

II. Complementary adjuncts are adjuncts that act like objects of verbs or mediated OP''s of PP''s (p.acfpair=BV) that act like objects of a verb (acfapir=OV) (even though the OP are already actual complements of the proposition) see repsemfunc.intimlev=A and ca=C/M.

', 4, 4, 36, 2);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AC        ', N'M', N'modifier/adjunct                                                                                    ', NULL, 5, 3, 27, 3);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AC        ', N'C', N'conjunctive                                                                                         ', NULL, 6, 1, 9, 1);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ACCENT    ', N'A', N'acute                                                                                               ', NULL, 1, 22441, 81, 7);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ACCENT    ', N'C', N'circumflex                                                                                          ', NULL, 2, 3801, 14, 8);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ACCENT    ', N'G', N'grave                                                                                               ', NULL, 3, 1440, 5, 9);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ACOLTYPE  ', N'A', N'parent alias                                                                                        ', NULL, 1, NULL, NULL, 18);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ACOLTYPE  ', N'B', N'both parent and child alias                                                                         ', NULL, 2, NULL, NULL, 19);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ACOLTYPE  ', N'a', N'child alias                                                                                         ', NULL, 3, NULL, NULL, 20);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ADVTYPE1  ', N'C', N'adverbial complement                                                                                ', NULL, 1, 1, 4, 23);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ADVTYPE1  ', N'2', N'mediator of an adverbial complement                                                                 ', NULL, 2, 1, 4, 21);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ADVTYPE1  ', N'B', N'basic adverbial                                                                                     ', NULL, 3, 5, 22, 22);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ADVTYPE1  ', N'b', N'secondary adverbial                                                                                 ', NULL, 4, 5, 22, 26);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ADVTYPE1  ', N'T', N'negative, interrogative, conjunctive                                                                ', NULL, 5, 10, 43, 25);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ADVTYPE1  ', N'I', N'interruption (emphatic, interjection, parenthesis)                                                  ', NULL, 6, 1, 4, 24);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AGREE     ', N'a', N'agree                                                                                               ', NULL, 1, 11, 24, 28);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AGREE     ', N'd', N'disagree                                                                                            ', NULL, 2, 32, 71, 29);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AGREE     ', N'?', N'not sure                                                                                            ', NULL, 3, 2, 4, 27);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ALTJUST   ', N'M', N'the MI verb is given preference as primary                                                          ', NULL, 1, 4, 33, 32);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ALTJUST   ', N'2', N'the second aorist is given preference as primary                                                    ', NULL, 2, 4, 33, 30);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ALTJUST   ', N'J', N'J see justification notes in larg_altjust                                                           ', NULL, 3, 4, 33, 31);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ALTLEM    ', N'A', N'this construction part has alternate lemprofil (stored in cnstlem.dbf under cnstnum-cnstpart)       ', NULL, 1, 29, 100, 33);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ALTREPORT ', N'A', N'this required construction part has a limited set of alternate reports in cnstpreport.dbf           ', NULL, 1, 146, 100, 34);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ANCTMINUS ', N'T', N'terminal ancestor table                                                                             ', NULL, 1, 691086, 94, 38);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ANCTMINUS ', N'C', N'circular (redundant) ancestor table above this                                                      ', NULL, 2, 37311, 5, 35);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ANCTMINUS ', N'P', N'pivot ancestor table                                                                                ', NULL, 3, 810, 0, 37);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ANCTMINUS ', N'O', N'open ancestor table line (expandable) (this segment is internal to another)                         ', NULL, 4, 8170, 1, 36);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORCJUG   ', N'1', N'first aorist (athematic)                                                                            ', NULL, 1, 13, 46, 39);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORCJUG   ', N'2', N'second aorist (thematic)                                                                            ', NULL, 2, 7, 25, 40);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORCJUG   ', N'3', N'third aorist (athematic)                                                                            ', NULL, 3, 7, 25, 41);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORCJUG   ', N'H', N'Hebrew                                                                                              ', NULL, 4, 1, 4, 42);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORISTTYP ', N'1', N'first aorist (athematic)                                                                            ', NULL, 1, 5, 38, 44);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORISTTYP ', N'2', N'second aorist (thematic)                                                                            ', NULL, 2, 3, 23, 45);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORISTTYP ', N'3', N'third aorist (athematic)                                                                            ', NULL, 3, 2, 15, 46);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AORISTTYP ', N'0', N'no aorist                                                                                           ', NULL, 4, 3, 23, 43);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AOX       ', N'A', N'mensigned word is substantival article O MEN/ O DE                                                  ', NULL, 1, 246, 61, 47);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AOX       ', N'O', N'mensigned word is demonstrativized relative pronoun OS MEN/ OS DE                                   ', NULL, 2, 15, 4, 48);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AOX       ', N'X', N'mensigned word is men constrastant other than article or relative pronoun                           ', NULL, 3, 111, 28, 50);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AOX       ', N'R', N'mensigned word is demonstrativized relative/correlative pronoun not functioning as RP               ', NULL, 4, 30, 7, 49);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'APHMPOS   ', N'1', N'first predicate position (prearticular)                                                             ', NULL, 1, 4, 29, 51);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'APHMPOS   ', N'2', N'first attributive position (between article and head)                                               ', NULL, 2, 2, 14, 52);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'APHMPOS   ', N'3', N'second predicate position (immediatlly post head)                                                   ', NULL, 3, 2, 14, 53);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'APHMPOS   ', N'4', N'second attributive position (post 2nd article)                                                      ', NULL, 4, 5, 36, 54);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'APHMPOS   ', N'5', N'appositive position (last)                                                                          ', NULL, 5, 1, 7, 55);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ART       ', N'A', N'articular substantival with no second position article                                              ', NULL, 1, 18397, 94, 59);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ART       ', N'2', N'articular substantival with second position article                                                 ', NULL, 2, 370, 2, 57);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ART       ', N'3', N'anarthrous substantival with third position article                                                 ', NULL, 3, 118, 1, 58);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ART       ', N'a', N'second or third position articular attributive                                                      ', N'The syntagma with art=''a'' is substantivized internally by the second article, but it is the only substantival syntagma that has the attributive dependent function (in its matrix).
Even internally it is more limited than the ordinary articular phrase in that it may not take any other substantivizers (attributives, genitives, appositives, relative clauses, epexegeticals) other than the article. However it may take objects or adverbs.', 4, 733, 4, 60);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ART       ', N' ', N'anarthrous substantival with no third position article                                              ', NULL, 5, 5, NULL, 56);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTICP    ', N'Y', N'yes word with this report must be proximally articular (artp=A)                                     ', NULL, 1, 18, 6, 63);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTICP    ', N'N', N'no, the word with this report must be proximally anarthrous (artp=blank)                            ', NULL, 2, 275, 94, 62);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTICP    ', N' ', N'the word with this report may or may not have an article                                            ', NULL, 3, NULL, NULL, 61);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTPNS    ', N'Y', N'yes, predicate nominative must be articular                                                         ', NULL, 1, 1, 5, 66);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTPNS    ', N'N', N'no, predicate nominative must be anarthrous                                                         ', NULL, 2, 9, 45, 65);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTPNS    ', N'B', N'predicate nominative may be articular or anarthrous                                                 ', NULL, 3, 10, 50, 64);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTSUBJ   ', N'N', N'no, subject must be anarthrous for this pnsjust                                                     ', NULL, 1, 13, 65, 68);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTSUBJ   ', N'B', N'pnsjust may have an articular or anarthrous subject                                                 ', NULL, 2, 5, 25, 67);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ARTSUBJ   ', N'Y', N'yes, subject must be articular for this pnsjust                                                     ', NULL, 3, 2, 10, 69);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASPECT    ', N'P', N'continuing                                                                                          ', NULL, 1, 2, 33, 71);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASPECT    ', N'A', N'indefinite                                                                                          ', NULL, 2, 2, 33, 70);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASPECT    ', N'R', N'completed                                                                                           ', NULL, 3, 2, 33, 72);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'S', N'syndeton conjunct                                                                                   ', NULL, 1, 3025, 55, 81);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'I', N'"asyndeton" initial conjunct with no conjunction                                                    ', NULL, 2, 2262, 41, 77);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'B', N'initial conjunct with initial BOTH                                                                  ', NULL, 3, 68, 1, 75);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'D', N'asyndeton conjunct as vehicle for distal dependent                                                  ', NULL, 4, 58, 1, 76);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'A', N'asyndeton negated conjunct                                                                          ', N'asyndeton refers to the noninitial conjunct, not to the whole coordinate construction.
It means that the noninitial conjunct lacks its own coordinating conjunction (they are never distal) or reverse negative conjunction and is not required to have one (report.reqkaigrp with asynd=R)', 5, 48, 1, 74);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'K', N'asyndeton conjunct of a coordinate construction whose last member is syndeton (English style)       ', NULL, 6, 27, 0, 78);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'#', N'asyndeton part of a compound number                                                                 ', NULL, 7, 21, 0, 73);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'P', N'asyndeton positive member of a                                                                      ', NULL, 8, 21, 0, 80);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ASYND     ', N'M', N'asyndeton conjunct coordinated by MALISTA                                                           ', NULL, 9, 3, 0, 79);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUG       ', N'a', N'the inflection is historic (tens=IAL) indicative (taking an augment)                                ', NULL, 1, 3961, 100, 82);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGEXCEP  ', N' ', N'The indicative augment AUG2 is regular for this AUG1-AUG2 (pair) imperfect/aurist/pluperfect        ', NULL, 1, NULL, NULL, 83);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGEXCEP  ', N'2', N'The indicative augment AUG2 is irregular for this AUG1-AUG2 (pair) imperfect/aurist/pluperfect      ', NULL, 2, 174, 100, 84);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'E', N'consonent-stem epselon augment                                                                      ', NULL, 1, 17, 28, 87);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'A', N'contracted epselon augment on vowel stem                                                            ', NULL, 2, 13, 21, 85);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'M', N'miscelaneous reasons                                                                                ', NULL, 3, 3, 5, 93);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'W', N'ORAW variant                                                                                        ', NULL, 4, 2, 3, 101);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'N', N'non-separable prefix EU is normally unaugmented                                                     ', NULL, 5, 1, 2, 94);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'S', N'original epsilon stem dropped epsilon in most inflections QELW, MELW, DUNATAMAI                     ', NULL, 6, 3, 5, 98);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'R', N'double augmented R                                                                                  ', NULL, 7, 1, 2, 97);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'G', N'exceptional seperable eu- on EUAGGELIZW                                                             ', NULL, 8, 1, 2, 89);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'L', N'unaugmented consonental plus perfect                                                                ', NULL, 9, 8, 13, 92);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'T', N'perfect Attic reduplication                                                                         ', NULL, 10, 1, 2, 99);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'D', N'doubled consonant needs no extra augment                                                            ', NULL, 11, 3, 5, 86);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'I', N'imperfect APEIMI/EISEIMI/EXEIMI                                                                     ', NULL, 12, 1, 2, 90);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'O', N'ANOIGW variant                                                                                      ', NULL, 13, 3, 5, 95);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'K', N'KATAGNUMI variant                                                                                   ', NULL, 14, 1, 2, 91);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'F', N'PROFJTEUW variant                                                                                   ', NULL, 15, 1, 2, 88);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'P', N'PROORWMJN                                                                                           ', NULL, 16, 1, 2, 96);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AUGTYP    ', N'U', N'upper case ei converts iota subscript to separate letter (editorial policy)                         ', NULL, 17, 1, 2, 100);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKDOMAIN', N'D', N'masculine-neuter plural dative regular third declension                                             ', NULL, 1, 153, 2, 103);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKDOMAIN', N'N', N'neuter singular (nom & accus) regular third declension (and vocative)                               ', NULL, 2, 474, 7, 106);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKDOMAIN', N'G', N'all other regular third declinsion not in one of the special 4 BGEND                                ', NULL, 3, 2025, 32, 104);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKDOMAIN', N'M', N'masculine/feminine singular nominative regular third declension (and vocative)                      ', NULL, 4, 1814, 29, 105);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKDOMAIN', N'1', N'back domain for decl=1/2 participles in MENOS & feminine 3-1-3 participles & adjectives like PASA   ', N'SELECT decl,backdomain,class,&xn as numb,&xg as gend,&xc as case,&xv as voic,btype,back FROM parsedinfl WHERE backdomain>'' '' INTO CURSOR temp1

SELECT decl,backdomain,case,numb,gend,class,count(*) FROM temp1 GROUP BY decl,backdomain,case,numb,gend,class INTO CURSOR temp2

backdomain=1 is for decl=1/2 participles and adjectives.
the other 4 are for decl=O: participles, adjectives, nouns, generic pronouns
', 5, 1886, 30, 102);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKEXCEP ', N'A', N'exceptional back=Ai- for btype=XJ                                                                   ', NULL, 1, 1, 3, 107);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKEXCEP ', N'B', N'exceptional blank back for btype=DS/NO                                                              ', NULL, 2, 5, 17, 108);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKEXCEP ', N'E', N'exceptional vocative back=E-R for btype=RD/RE                                                       ', NULL, 3, 4, 14, 109);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKEXCEP ', N'N', N'exceptional back=N for btype=NJ                                                                     ', NULL, 4, 1, 3, 110);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKEXCEP ', N'R', N'exceptional back=R for btype=RE                                                                     ', NULL, 5, 14, 48, 111);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BACKEXCEP ', N'W', N'exceptional back=W for btype=NO                                                                     ', NULL, 6, 4, 14, 112);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BASICUK   ', N'B', N'this column is the basic UK of this table and is a child or parent                                  ', N'The rule for basic UK is that each table has one and only one of them. and they are not greater than 26 bytes or 10 digits.
For the difference between basicuk=B/b (multiple/single occurrences in fcolnam), see sqlnum=1508, 1585.

', 1, 277, 73, 113);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BASICUK   ', N'b', N'this column is the basic UK of this table and only occurs on one file                               ', NULL, 2, 105, 27, 114);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BOBLIQ    ', N'O', N'oblique case adverbial                                                                              ', NULL, 1, 415, 100, 115);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BREATHER  ', N'S', N'smooth                                                                                              ', NULL, 1, 10303, 84, 117);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BREATHER  ', N'R', N'rough                                                                                               ', NULL, 2, 2012, 16, 116);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'G', N'active participle                                                                                   ', NULL, 1, 10, 17, 119);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'M', N'middle/passive  participle                                                                          ', NULL, 2, 11, 18, 121);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'V', N'vowel-stem regular 3rd declension number adjective                                                  ', NULL, 3, 2, 3, 127);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'Z', N'nominative Zeus which differs from DIOS in simplex                                                  ', NULL, 4, 1, 2, 130);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'X', N'gutteral stem regular 3rd declension noun/adjective                                                 ', NULL, 5, 6, 10, 128);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'Y', N'labial stem regular 3rd declension noun/adjective                                                   ', NULL, 6, 2, 3, 129);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'T', N'tau-stem regular 3rd declension noun/adjective                                                      ', NULL, 7, 6, 10, 125);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N't', N'nu-tau-stem regular 3rd declension noun                                                             ', NULL, 8, 2, 3, 131);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'D', N'delta-stem regular 3rd declension noun                                                              ', NULL, 9, 2, 3, 118);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'L', N'lambda-stem regular 3rd declension noun ALS                                                         ', NULL, 10, 1, 2, 120);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'R', N'rho-stem regular 3rd declension noun/adective                                                       ', NULL, 11, 7, 12, 124);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'Q', N'rho-nu-stem reguler 3rd declension noun/adective                                                    ', NULL, 12, 1, 2, 123);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'N', N'nu-stem regular 3rd declension noun/adjective                                                       ', NULL, 13, 8, 13, 122);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'BTYPE1    ', N'U', N'3rd declension noun/adective in US                                                                  ', NULL, 14, 1, 2, 126);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CA        ', N'C', N'immediate complementary adjunct of its head                                                         ', NULL, 1, 28, 56, 132);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CA        ', N'M', N'mediated (prepositional phrase) complementary adjunct of its head                                   ', NULL, 2, 22, 44, 133);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYP   ', N'3', N'proparoxytone (accute antepenult)                                                                   ', NULL, 1, 18162, 13, 135);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYP   ', N'A', N'paroxytone (accute penult)                                                                          ', NULL, 2, 28905, 21, 136);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYP   ', N'O', N'oxytone (accute ultima)                                                                             ', NULL, 3, 40676, 29, 138);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYP   ', N'C', N'properispomenon (circumflex penult)                                                                 ', NULL, 4, 7832, 6, 137);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYP   ', N'P', N'perispomenon (circumflex ultima)                                                                    ', NULL, 5, 24669, 18, 139);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYP   ', N' ', N'unaccented                                                                                          ', N'unaccented cacctyp=blank (101 inflections)
	There are 4 necessary and sufficient conditions for unaccented
	1 all unaccented clitic (TE,O, iacctyp=E/P, 64 inflections)
	2 all unaccented hebrew (ABBA, ELWI, iacctyp=H, 13 infelecitons)
	3 all elision of accented ultima (OUD, AF, elision>0 except TOUT, 20)
	4 all crasis (K,T, crasis>'' '', 4)
	Note that iacctyp=U if and only if cacctyp=blank and crasis or elision
		so that cacctyp=blank if and only if iacctyp=EPHU.
', 6, 17923, 13, 134);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N'O', N'oxytone proclitic                                                                                   ', NULL, 1, 123, 0, 142);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N' ', N'unacnted clitic or elided nonclitic                                                                 ', NULL, 2, 17923, 13, 140);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N'P', N'perispomenon elided nonclitic TOUT                                                                  ', NULL, 3, 17, NULL, 143);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N'o', N'oxytone nonclitic                                                                                   ', NULL, 4, 40025, 29, 146);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N'n', N'nonoxytone nonclitic                                                                                ', NULL, 5, 79345, 57, 145);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N'I', N'strong accented metaclitic: paroxytone if ESTIN, perispomenon if SOU/TINWN, oxytone otherwise       ', NULL, 6, 386, NULL, 141);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPC  ', N'e', N'weak accented metaclitic: perispomenon if TINWN, oxytone otherwise                                  ', NULL, 7, 348, NULL, 144);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP       ', N' ', N'lower case word                                                                                     ', NULL, 1, NULL, NULL, 155);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP       ', N'U', N'upper case word                                                                                     ', NULL, 2, 6940, 100, 156);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP3 ', N'1', N'break: ISOLATED accent inflection in iacctypduo. first member is not in any accent link or chain    ', NULL, 1, 46640, 34, 164);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP3 ', N'L', N'the inflections of this ajacent pair (iacctypduo) occur in an accent LINK                           ', NULL, 2, 54676, 40, 165);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP3 ', N'T', N'break: first accent inflection member of the adjacent pair (acctypduo) TERMINATES an accent chain   ', NULL, 3, 36851, 27, 166);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'E', N'second member is metaclitic but not unenclitic, first member is not grave, 5,6,8,9,10,11            ', N'SELECT enclinktyp,accrul2,caraptyp7,COUNT(*) FROM carap WHERE right(iacctypduo,1)$''Ee'' GROUP BY enclinktyp,accrul2,caraptyp7', 1, 3857, 3, 168);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'g', N'first member is grave and second member is accented strong enclitic                                 ', N'Old
*SELECT t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,t.accent,COUNT(*),a.cnt,a.linktyp5s FROM tempdbf1a t,accrul2 a WHERE a.accrul2=t.accrul2 AND (accent=''G'' AND iacctyp2$''eE'' OR ''g''$ a.linktyp5s) GROUP BY t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,t.accent,a.cnt,a.linktyp5s
*this seems squirlly making it depend on tempdbf1a and on accrul2.acclinktp5s
*What does this sql demonstrate? that acclinktp5 can be derived from other factors/determinants?

Apparently the real determinant is that the nonclitic is followed by an accented enclitic but not by 2 enclitics, else it would be throwback (acute)
because throwback acute is for all nonclitics followed by enclitic except this crivice
This SQL shows the 2 enclitics in a row as the discriminator
SELECT a.accrul2,a.iacctypduo,b.iacctypduo,COUNT(*) FROM tempdbf1a a,tempdbf1a b WHERE a.gntnum+1=b.gntnum AND a.iacctypduo$''Ne,NE'' AND a.cacctyp=''O'' GROUP BY a.accrul2,a.iacctypduo,b.iacctypduo
Interestingly there are 4 different reasons for the 56 acclinktp5=g: accrul2=4,6,8,9
So although it appears to be a small category it is nevertheless complex anyway and not quickly intuited.
It is the default after the unaccented enclitic (which is a complex category) and after the double enclitic (which is also a complex category rulewise)

So  although the determinants of the four acclinktyp5 per oxytone are technically solved albeit obscurely
	the new mystery is, how did the editors intuit this obscur set of criteria.
	The requirement is to ferret out a more intuitive formula.
	The first clue is in the accreas2 for the (enclitic) second member of the link, for example the 4,6,8 9, which are all strong enclitics.,
	whereas the throwback reasons are 1 and 10-13, which are all weak or unaccented enclitics.
So at least we have a terminological answer: acclinktp5=g is nonclitic oxytone followed by strong enclitic (not weak or unaccented)
	and we have circled/tied back to the 3 main categories of metaclitics.
It seams that strong enclitics do not throw back, only weak and unaccented. and then only the double weak, not the anapestic weak.
Double enclitic and double link are incompatible.
', 2, 56, 0, 173);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'G', N'grave 9,10                                                                                          ', N'SELECT t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,t.accent,COUNT(*),a.cnt,a.linktyp5s FROM tempdbf1a t,accrul2 a WHERE a.accrul2=t.accrul2 AND (accent=''G'' OR ''G''$ a.linktyp5s) GROUP BY t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,t.accent,a.cnt,a.linktyp5s
BROWSE LAST FOR acclinktp5<>''G''
', 3, 36340, 26, 169);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'P', N'initial unaccented proclitic                                                                        ', N'SELECT t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,COUNT(*),a.cnt,a.linktyp5s FROM tempdbf1a t,accrul2 a WHERE a.accrul2=t.accrul2 AND (iacctyp$''PUT'' OR ''1''$ a.linktyp5s) GROUP BY t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,a.cnt,a.linktyp5s', 4, 13045, 9, 170);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'U', N'unaccented elided                                                                                   ', N'SELECT t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,COUNT(*),a.cnt,a.linktyp5s ;
	FROM tempdbf1a t,accrul2 a WHERE a.accrul2=t.accrul2 AND (t.ipacctypdu$''PM,UM'' AND t.iacctyp2<>''I'' OR ''X''$ a.linktyp5s) ;
	GROUP BY t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,a.cnt,a.linktyp5s', 5, 1361, 1, 172);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'T', N'elided TOUT'' ESTIN                                                                                  ', NULL, 6, 17, 0, 171);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CARAPTYP7 ', N'B', N'break                                                                                               ', N'SELECT t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,COUNT(*),a.cnt,a.linktyp5s FROM tempdbf1a t,accrul2 a WHERE a.accrul2=t.accrul2 AND (t.linkbreak=''B'' OR ''B''$ a.linktyp5s) GROUP BY t.accrul2,t.iacctypduo,t.ipacctypdu,t.acclinktp5,a.cnt,a.linktyp5s
BROWSE LAST FOR acclinktp5<>''B''
', 7, 83491, 60, 167);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDER   ', N'N', N'nominative                                                                                          ', NULL, 1, 13443, 24, 180);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDER   ', N'G', N'genitive                                                                                            ', NULL, 2, 15011, 27, 179);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDER   ', N'D', N'dative                                                                                              ', NULL, 3, 9596, 17, 178);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDER   ', N'A', N'accusative                                                                                          ', NULL, 4, 17536, 32, 177);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDER   ', N'V', N'vocative                                                                                            ', NULL, 5, 78, 0, 181);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEGOV   ', N'G', N'genitive                                                                                            ', NULL, 1, 3919, 36, 190);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEGOV   ', N'D', N'dative                                                                                              ', NULL, 2, 3128, 28, 189);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEGOV   ', N'A', N'accusative                                                                                          ', NULL, 3, 3906, 36, 188);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEGOV   ', N'X', N'this occurrence of the preposition does not take an object                                          ', NULL, 4, 34, 0, 191);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEXCTYP ', N'A', N'attraction of relative (or interrogative) pronoun from own functional case to RC function case      ', N'On 28Oct2011, gnt.attrac was subsumed under gnt.casexcep
The three attraction exceptions were grouped under casexctyp=A in the casexcep.dbf master lookup table.

gnt.ATTRAC attraction of accusative relative/interrogative pronoun to gen/dat or (D->G)    
codes/values (from colvalc1.dbf):
G (A->G) accusative function of relative (or interrog) pronoun attracted to genitive case of the RC function
D (A->D) accusative function of relative (or interrog) pronoun attracted to dative case of the RC function   
g (D->G) dative function of relative (or interrog) pronoun attracted to genitive case of the RC function     

Maintenance:
This column will only need to have a value added when a new attraction is coded.

Reason for the column:
All cases of all declensional words must be explained syntactically, especially by report.rcase, which works with gnt.caseder.
	because one of the syntax TOC are organized by case.
Since attraction violates the normal case of the grammatical function of the relative pronoun in the RC,
	it occurs as a violation of the case rules and needs to be exempted as a justified exception.
There are two kinds of relative clause that cause attraction: substantival-indefinite and adjectival-definite.
The attraction of the case of the adjectival-definite RC (the actual case, not the caseder) is caused by the case of the antecedent.	
The attraction of the case of the substantival-indefinite RC (the actual case, not the caseder) is caused by the rcase of the report of the RC verb.
This is demonstrated by the fact that b.case=a.caseder, where b.case is the actual (attracted) case of the RP and a.caseder is the case assigned by the substantival function of the RC by its report.rcase. (One of the main characteristics that distinguishes substantival functions from adverbial/adjectival is the fixed case if played by a declensional word.)



*original programmatic population 25Oct2011
REPLACE attrac WITH ''G'' FOR LEFT(phras2,2)$''RP,QP'' AND caseder+case=''AG''
REPLACE attrac WITH ''D'' FOR LEFT(phras2,2)$''RP,QP'' AND caseder+case=''AD''
REPLACE attrac WITH ''g'' FOR LEFT(phras2,2)$''RP,QP'' AND caseder+case=''DG''
This programmatic population was made possible by the report.rcase, the autopopulation routines for caseder in gnt.prg, and various constraints in syntxsql involving relative pronouns, relative clauses and attraction specically.

attrac can not be an attribute of lexeme because, although attrac is restricted to two lexemes, most occurrences of those lexemes are not attracted.

**********study of the optional character of attraction
SELECT b.case,b.caseder,a.caseder,b.attrac,count(*),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b WHERE LEFT(b.phras2,2)$''RP,QP'' AND a.gntnum=b.rptr GROUP BY b.case,b.caseder,a.caseder,b.attrac

This sql shows that 
a. the Greeks tried hard to make the natural functional case of the RP the same as the natural functinal case of the RC (caseder_a=caseder_b).
b. no attraction occurs if the RC function is A/N
c. attraction is often not performed where it would be possible. The conclusion is that it is optional. Is there any required attraction? I doubt it.
d. attraction is practiced more thoroughly in substantival-indefinite RC than adjectival-definite RC.
	(For example all 7 possible A->G substantival attraction were performed, but only 14 of the 20 possible adjectival A->G attractions were actually performed.)
	(The reason for this difference, it is speculated, is that the function of the substantival RC are less obvious and need more help from the RP case to make it clear.)
SELECT a.caseder,b.caseder,b.case,b.attrac,a.dfunc,count(*),MIN(b.gntnum),MAX(b.gntnum) FROM gnt a,gnt b WHERE LEFT(b.phras2,2)$''RP,QP'' AND a.gntnum=b.rptr AND b.report<>''OP'' GROUP BY a.caseder,b.caseder,b.case,b.attrac,a.dfunc



', 1, 3, 27, 192);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEXCTYP ', N'O', N'occurrence exception to case inflection                                                             ', NULL, 2, 4, 36, 194);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEXCTYP ', N'L', N'lexical exception (fixed case) to case of the inflection                                            ', NULL, 3, 1, 9, 193);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEXCTYP ', N'V', N'nominative inflection as vocative                                                                   ', NULL, 4, 3, 27, 195);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CHILDNUM  ', N'1', N'child of a prime key                                                                                ', NULL, 1, 1, 7, 196);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CHILDNUM  ', N'2', N'child of a secondary parent key                                                                     ', NULL, 2, 1, 7, 197);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CHILDNUM  ', N'3', N'child of a secondary parent subset key                                                              ', NULL, 3, 1, 7, 198);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CHILDNUM  ', N'4', N'child of an unkeyed source                                                                          ', NULL, 4, 1, 7, 199);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CHILDNUM  ', N'C', N'code child of a code table                                                                          ', NULL, 5, 1, 7, 200);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CHILDNUM  ', N'N', N'not a child                                                                                         ', NULL, 6, 9, 64, 201);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CJUGV     ', N' ', N'unconjugated                                                                                        ', NULL, 1, NULL, NULL, 202);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CJUGV     ', N'V', N'conjugational                                                                                       ', NULL, 2, 2, 100, 203);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CLITICTYPE', N'P', N'proclitic standard lexical set member                                                               ', NULL, 1, 2, 20, 206);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CLITICTYPE', N'N', N'nonclitic standard lexical set member                                                               ', NULL, 2, 5, 50, 205);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CLITICTYPE', N'M', N'metaclitic standard lexical set member (inflections are enclitic or unenclitic)                     ', NULL, 3, 3, 30, 204);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPR      ', N'P', N'positive degree                                                                                     ', NULL, 1, 1178, 93, 208);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPR      ', N'C', N'comparative degree                                                                                  ', NULL, 2, 61, 5, 207);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPR      ', N'S', N'superlative degree                                                                                  ', NULL, 3, 21, 2, 209);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPRTYP   ', N'T', N'terminal comparative with no substantival or adverbial dependents                                   ', NULL, 1, 361, NULL, 213);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPRTYP   ', N'G', N'comparative taking a genitive comparative complement                                                ', NULL, 2, 32, NULL, 211);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPRTYP   ', N't', N'comparative taking J as a THAN operator whose comparative complement is a kaigrp coordinate         ', NULL, 3, 14, NULL, 215);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPRTYP   ', N'A', N'absolute comparative words like PRESBUTEROS used without comparative meaning                        ', NULL, 4, 8, NULL, 210);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPRTYP   ', N'p', N'comparative like MALLON in a rhetorical dative construction like "how much more" POSSW MALLON.      ', NULL, 5, 7, NULL, 214);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CMPRTYP   ', N'P', N'comparative taking a prepositional operator like PARA whose OP is the comparative complement        ', NULL, 6, 2, NULL, 212);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'N', N'negative construction                                                                               ', NULL, 1, 51, 48, 229);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'c', N'comparison                                                                                          ', NULL, 2, 9, 8, 232);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'E', N'each/distributive (EKASTOS, ANA, KAQEIS, DUO-DUO)                                                   ', NULL, 3, 9, 8, 224);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'K', N'Kai expression                                                                                      ', NULL, 4, 8, 7, 227);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'A', N'cognate accusitive                                                                                  ', NULL, 5, 7, 7, 221);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'D', N'marked pairs O DE , OS DE, TA TOU, OI MEN, IWANNJS  MEN, needing somegrp and phras2=CNTR/CLAS/MEN   ', NULL, 6, 5, 5, 223);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'G', N'EGENETO constructions                                                                               ', NULL, 7, 5, 5, 225);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'H', N'a loose group of constructions focused on hierarchy                                                 ', NULL, 8, 5, 5, 226);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'C', N'coordinate construction                                                                             ', NULL, 9, 4, 4, 222);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'S', N'subordinator expression                                                                             ', NULL, 10, 2, 2, 230);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'L', N'lexical (this construction completes the lexeme)                                                    ', NULL, 11, 1, 1, 228);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'a', N'attraction                                                                                          ', NULL, 12, 1, 1, 231);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTTYP   ', N'C', N'this construction requires gnt.kaigrp>0                                                             ', NULL, 1, 13, 100, 233);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTALL    ', N'A', N'count is potentially for all rows, not restricted to completed sentences                            ', NULL, 1, 105, 76, 234);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTALL    ', N'C', N'count is only for words in completed sentences                                                      ', NULL, 2, 33, 24, 235);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N'g', N'count of occurrences in GNT                                                                         ', NULL, 1, 125, NULL, 238);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N'x', N'count of cnt.colnum in fromfil stored in intofil.cnt                                                ', N'for decoding/explanation of the meaning of this particular count with cnttyp=x for any particular intofil-fromfil, see cnt.comment.', 2, 15, NULL, 242);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N'i', N'count of parsed inflections in parsedinfl.dbf                                                       ', NULL, 3, 8, NULL, 239);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N'f', N'count of files                                                                                      ', NULL, 4, 5, NULL, 237);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N'c', N'count of columns                                                                                    ', NULL, 5, 4, NULL, 236);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N'r', N'count of reports                                                                                    ', NULL, 6, 3, NULL, 240);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNTTYP    ', N's', N'count of syntxsql                                                                                   ', NULL, 7, 2, NULL, 241);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLORIG   ', N'm', N'manual (dynamic working toward static)                                                              ', NULL, 1, 1252, 43, 246);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLORIG   ', N'a', N'autopopulate programmatically by a program in prg.dbf (repeatable at any run)                       ', NULL, 2, 863, 29, 244);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLORIG   ', N's', N'FGEGNT system by some routine not in prg.dbf (closer to colorig=m than colorig=a) (semistatic)      ', N'colorig=s and colorig=m are on a continuum from manual to programmatic.
Sometimes colorig=s means that the repopulate routine is in colnam.dbf or fcolnam.dbf, even though there is no program in prg.dbf
Sometimes colorig=s means that the repopulate routine for the table is in filnam.dbf, even though there is no program in prg.dbf.
At other times the original generate routine for the table is in filnam or colnam or even fcolnam but it may have had some subsequent manual overrides.', 3, 795, 27, 247);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLORIG   ', N'x', N'column on FGEGNT source filnam (dbfcols.dbf or gc2.dbf) not requiring documentation (static)        ', N'These two tables are sources for inducting filnan/colnam into  GNTGC, but not formally part of the formal, active documented, normalized, constrained system per se.
dbfcol.dbf and filnam also fall somewhat in this external source category, but do not occur in fcolnam/colnam (for some reason?).

', 4, 21, 1, 248);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLORIG   ', N'g', N'gramcord type with some manual FGEGNT grammar code changes (semistatic)                             ', NULL, 5, 8, 0, 245);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLORIG   ', N'G', N'gramcord original (static)                                                                          ', NULL, 6, 6, 0, 243);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLTYP    ', N'C', N'character                                                                                           ', NULL, 1, 721, 64, 249);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLTYP    ', N'N', N'numeric                                                                                             ', NULL, 2, 368, 33, 253);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLTYP    ', N'M', N'memo                                                                                                ', NULL, 3, 35, 3, 252);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLTYP    ', N'D', N'date                                                                                                ', NULL, 4, 8, 1, 250);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COLTYP    ', N'L', N'logic (T/F)                                                                                         ', NULL, 5, NULL, NULL, 251);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJFUNC  ', N'K', N'coordinating conjunction                                                                            ', NULL, 1, NULL, NULL, 256);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJFUNC  ', N'C', N'main clause coordinating conjunction                                                                ', NULL, 2, NULL, NULL, 254);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJFUNC  ', N'I', N'main clause inferential conjunction                                                                 ', NULL, 3, NULL, NULL, 255);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJFUNC  ', N'S', N'subordinator                                                                                        ', NULL, 4, NULL, NULL, 259);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJFUNC  ', N'Q', N'interrogative subordinator                                                                          ', NULL, 5, NULL, NULL, 258);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJFUNC  ', N'M', N'MEN conjjunction                                                                                    ', NULL, 6, NULL, NULL, 257);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'1', N'conjunct negated by conjunction OUDE/OUTE                                                           ', NULL, 1, 61, 9, 260);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'2', N'conjunct negated by conjunction MJDE/MJTE                                                           ', NULL, 2, 28, 4, 261);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'3', N'conjunct negated by coordinate OU MONON in RNC                                                      ', NULL, 3, 25, 4, 262);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'4', N'conjunct negated by coordinate MJ MONON in RNC                                                      ', NULL, 4, 1, 0, 263);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'E', N'EI MJ (RNC)                                                                                         ', NULL, 5, 24, 4, 264);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'M', N'conjunct negated by non-conjunction negator with negmo=M                                            ', NULL, 6, 134, 20, 265);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'O', N'conjunct negated by non-conjunction negator with negmo=O                                            ', NULL, 7, 343, 51, 266);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'X', N'conjunct negated by mixed non-conjunction negators negmo=O/M                                        ', NULL, 8, 14, 2, 267);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'e', N'EI MJ OU (RNC) true double negative                                                                 ', NULL, 9, 1, 0, 268);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'm', N'negative conjunct with negmo=MJDEIS                                                                 ', NULL, 10, 18, 3, 269);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJNEG   ', N'o', N'negative conjunct with negmo=OUDEIS, OU, OUCI                                                       ', NULL, 11, 22, 3, 270);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'C', N'main coordinating and possibly regular coordinating conjunction                                     ', N'KAI, DE, J, ALLA are both main coordinating conjunctions and regular coordinating conjunctions that form coordinate constructions,
	but KAITOI and KAITOI are only coordinating conjunctions and never form coordinate constructions.', 1, 2, 18, 272);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'K', N'coordinating only                                                                                   ', NULL, 2, 1, 9, 274);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'I', N'inferential main                                                                                    ', NULL, 3, 1, 9, 273);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'S', N'subordinator                                                                                        ', NULL, 4, 4, 36, 277);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'Q', N'relative interrogative subordinator                                                                 ', NULL, 5, 1, 9, 276);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'M', N'MEN conjunction for contrastant list                                                                ', NULL, 6, 1, 9, 275);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP1  ', N'B', N'conjunction but not conjunctive                                                                     ', NULL, 7, 1, 9, 271);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'A', N'ALLA                                                                                                ', NULL, 1, 235, 8, 278);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'D', N'DE                                                                                                  ', NULL, 2, 297, 10, 279);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'E', N'EITA                                                                                                ', NULL, 3, 19, 1, 280);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'J', N'J/JPER                                                                                              ', NULL, 4, 108, 3, 281);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'K', N'KAI                                                                                                 ', NULL, 5, 2283, 74, 282);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'M', N'MJDE/MJTE                                                                                           ', NULL, 6, 28, 1, 283);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'O', N'OUDE/OUTE                                                                                           ', NULL, 7, 62, 2, 284);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'P', N'PLJN                                                                                                ', NULL, 8, 7, 0, 285);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONJTYP2  ', N'T', N'TE                                                                                                  ', NULL, 9, 54, 2, 286);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONVER    ', N'0', N'no dependent conversion: dfunc=lxclass                                                              ', NULL, 1, 385, 38, 287);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONVER    ', N'V', N'organizer standardization                                                                           ', NULL, 2, 318, 32, 289);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CONVER    ', N'C', N'standard conversion dfunc<>lxclass                                                                  ', NULL, 3, 306, 30, 288);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COORDADV  ', N'Y', N'this report is a coordinating adverbial                                                             ', NULL, 1, 14, 100, 291);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'COORDADV  ', N' ', N'this report is not a coordinating adverbial                                                         ', NULL, 2, NULL, NULL, 290);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CRASIS    ', N'1', N'first word of the crasis pair (either T or K followed by no space)                                  ', NULL, 1, 3, 17, 292);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CRASIS    ', N'2', N'second word of the crasis pair (starting with A or OU and having the breather)                      ', NULL, 2, 15, 83, 293);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DATOBJ    ', N'D', N'lexeme is licenced to serve as a dative objective                                                   ', NULL, 1, 17, 100, 294);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DECLADV   ', N'D', N'declensional report (every occurance needs case>'' '')                                                ', NULL, 1, 48, 76, 295);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DECLADV   ', N'd', N'declensional report, exclusively participial.                                                       ', NULL, 2, 15, 24, 296);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DECLD     ', N'D', N'declensional                                                                                        ', NULL, 1, 4, 100, 298);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DECLD     ', N' ', N'undeclined                                                                                          ', NULL, 2, NULL, NULL, 297);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DELSTAT   ', N' ', N'this colnam is on dbfcols.colnam. this filnam is in files with the right status.                    ', NULL, 1, NULL, NULL, 299);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DELSTAT   ', N'D', N'this colnam is missing from dbfcols.colnam or has a deleted status.this filnam is missing from files', NULL, 2, NULL, NULL, 300);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DETERM    ', N'S', N'specific determiner (including definite article, numbers, possessive adj, demonstratives)           ', N'lexeme.detrm=D is a licence that means that the occurrence with this lemma becomes a determiner if it has acdfunc=Js (attributive)', 1, 48, 62, 302);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DETERM    ', N'G', N'general determiner (including quantifier adjectives and general pronouns not demonstrative)         ', NULL, 2, 29, 38, 301);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DIERVOWL  ', N'i', N'the vowel with the dieresis is iota                                                                 ', NULL, 1, 96, 82, 303);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DIERVOWL  ', N'u', N'the vowel with the dieresis is upsilon                                                              ', NULL, 2, 21, 18, 304);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCIPL_BR', N'd', N'disciple of Jesus (one of the twelve apostles)                                                      ', NULL, 1, 17, 71, 307);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCIPL_BR', N'b', N'brother of Jesus                                                                                    ', NULL, 2, 5, 21, 306);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCIPL_BR', N'?', N'possibly a disicple or brother of Jesus                                                             ', NULL, 3, 2, 8, 305);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCTYP   ', N'd', N'dependent direct discourse                                                                          ', NULL, 1, 808, 50, 308);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCTYP   ', N'i', N'dependent indirect discourse                                                                        ', N'Note that although all indirect discourse is dependent (internal to the same sentence as the discourse expression control word), indirect discourse may still occur within extended discourse. It still is internal to the sentence containing its own discourse control word.', 2, 602, 37, 310);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCTYP   ', N'e', N'extended direct discourse                                                                           ', NULL, 3, 201, 12, 309);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCTYP1  ', N'C', N'communication                                                                                       ', NULL, 1, 67, 70, 311);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCTYP1  ', N'P', N'perception                                                                                          ', NULL, 2, 28, 29, 312);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISCTYP1  ', N'p', N'DOKEW perception with non-discourse exceptions                                                      ', NULL, 3, 1, 1, 313);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTLDEP  ', N'1', N'this word is a distal shared inferior of all the other conjuncts of the kaigrp along with its headwo', NULL, 1, 784, 87, 314);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTLDEP  ', N'2', N'this word is a distal shared inferior of all the other conjuncts of the kaigrp with kaisub=2        ', NULL, 2, 106, 12, 315);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTLDEP  ', N'3', N'this word is a distal shared inferior of all the other conjuncts of the kaigrp with kaisub=3        ', NULL, 3, 12, 1, 316);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTLHD   ', N'2', N'a shared inferior with shardinf=2 belongs to a subset of the conjuncts of the kaigrp with kaisub=2  ', NULL, 1, 177, 87, 317);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTLHD   ', N'3', N'a shared inferior with shardinf=3 belongs to a subset of the conjuncts of the kaigrp with kaisub=3  ', NULL, 2, 26, 13, 318);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTRIBTYP', N'v', N'this sql is a correlation view not containing a GROUP BY clause (=view)                             ', NULL, 1, 59, 24, 322);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTRIBTYP', N'd', N'this sql is a distribution containing a GROUP BY clause                                             ', NULL, 2, 171, 71, 319);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTRIBTYP', N'p', N'this comment has more than one SQL and needs to be run as a program                                 ', NULL, 3, 6, 2, 320);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DISTRIBTYP', N'u', N'this is a union sql                                                                                 ', NULL, 4, 5, 2, 321);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'-', N'Not rated                                                                                           ', NULL, 1, 6, 8, 323);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'2', N'very uncompatible with FGEGNT                                                                       ', NULL, 2, 1, 1, 324);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'3', N'uncompatible with FGEGNT                                                                            ', NULL, 3, 1, 1, 325);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'7', N'rather compatible with FGEGNT                                                                       ', NULL, 4, 3, 4, 326);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'8', N'quite compatible with FGEGNT                                                                        ', NULL, 5, 1, 1, 327);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'?', N'uncertain                                                                                           ', NULL, 6, 4, 5, 328);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'N', N'not compatible with FGEGNT                                                                          ', NULL, 7, 29, 37, 329);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DRCOMPAT  ', N'Y', N'compatible with FGEGNT                                                                              ', NULL, 8, 34, 43, 330);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DSCNTMINUS', N'T', N'terminal descendant table                                                                           ', NULL, 1, 602305, 82, 334);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DSCNTMINUS', N'C', N'circular (redundant) descendant table before this                                                   ', NULL, 2, 124652, 17, 331);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DSCNTMINUS', N'O', N'open descendent table line (expandable) (this segment is internal to another)                       ', NULL, 3, 6139, 1, 332);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'DSCNTMINUS', N'P', N'pivot descendant table                                                                              ', NULL, 4, 4281, 1, 333);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ELLIPS    ', N'1', N'word=word from point2  (point2=point3) [supplied exact from context] (may be EIMI)                  ', NULL, 1, 219, 27, 335);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ELLIPS    ', N'2', N'word<>word from point2 but it has the same lemma[supplied lemma from context] (may be EIMI)         ', NULL, 2, 60, 7, 336);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ELLIPS    ', N'3', N'word<>word from point2 and lemprofil is different, but conceptually the same [word equiv supplied fr', NULL, 3, 8, 1, 337);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ELLIPS    ', N'4', N'word is not EIMI and is not borrowed from context, it is invented. Real ellipsis.                   ', NULL, 4, 44, 5, 338);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ELLIPS    ', N'e', N'word is a form of EIMI, UPARCW or sometimes GINOMAI                                                 ', NULL, 5, 470, 59, 339);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EMPTYVAL  ', N'N', N'this column in this file (of fcolnam) may never be empty                                            ', NULL, 1, 1731, 59, 341);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EMPTYVAL  ', N'E', N'this column in this file (of fcolnam) may be empty sometimes                                        ', NULL, 2, 1215, 41, 340);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ENCLINKTP0', N'S', N'the second member of an enclitic link is strong but not unenclitic                                  ', NULL, 1, NULL, NULL, 344);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ENCLINKTP0', N'T', N'anapestic:the secnd member of an enclitic link is dissyllabic (after paroxytone), and accented ultim', NULL, 2, NULL, NULL, 345);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ENCLINKTP0', N'D', N'the second member of an enclitic link is accented enclitic followed by unaccented enclitic          ', NULL, 3, NULL, NULL, 342);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ENCLINKTP0', N'E', N'the second member of an enclitic link is unaccented                                                 ', NULL, 4, NULL, NULL, 343);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'W', N'adjectival/adverbial base of the WS-adverb                                                          ', NULL, 1, 90, 26, 356);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'C', N'positive of the comparative                                                                         ', NULL, 2, 59, 17, 349);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'N', N'adjective always occurs as a noun                                                                   ', NULL, 3, 48, 14, 354);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'A', N'alternate lemprofil, not found in lexeme.dbf                                                        ', NULL, 4, 43, 12, 347);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'F', N'adjective always occurs as noun except when modifying persons or countries                          ', NULL, 5, 26, 7, 350);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'B', N'adjective occurs as an adverb in this fixed form                                                    ', NULL, 6, 42, 12, 348);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'=', N'synonum lemprofil, conceptually belinging in same lexeme, but different in lexeme.dbf               ', NULL, 7, 18, 5, 346);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'M', N'morphologically different mlemma that is combined in another lexeme                                 ', NULL, 8, 12, 3, 353);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'S', N'positive of the superlative                                                                         ', NULL, 9, 11, 3, 355);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'H', N'homonyms                                                                                            ', NULL, 10, 1, 0, 351);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EQUALT    ', N'I', N'adjective occurs as a noun in this fixed form                                                       ', NULL, 11, 1, 0, 352);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EREF      ', N'E', N'this reference is elliptical. srcptr points to the head word but not to an individual source.       ', N'This was formerly erel=GELPG (2Jan13)', 1, 57, 55, 357);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EREF      ', N'P', N'partitive ellipsis,substantival pronoun is part of the source word, but not that specific individual', NULL, 2, 46, 45, 358);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ERRORORIG ', N'G', N'the error originated from Gramcord                                                                  ', NULL, 1, 1988, 25, 361);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ERRORORIG ', N'F', N'GNT GC made a system change                                                                         ', NULL, 2, 5550, 71, 360);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ERRORORIG ', N'B', N'the error originated from Bauer                                                                     ', NULL, 3, 272, 3, 359);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ERRORORIG ', N'N', N'the error originated from NU (Nestle-Aland, United Bible Society)                                   ', NULL, 4, 8, 0, 362);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EXCONJUNCT', N'P', N'positive conjunct                                                                                   ', NULL, 1, 12, 52, 363);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'EXCONJUNCT', N'X', N'excluded conjunct                                                                                   ', NULL, 2, 11, 48, 364);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'P', N'valid value unconditional unique parent key (vvtype=P/S)                                            ', NULL, 1, 0, NULL, 367);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'S', N'valid value conditional parent UK                                                                   ', NULL, 2, 5, NULL, 370);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'Q', N'valid value nonunique parent key                                                                    ', NULL, 11, 30, NULL, 368);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'p', N'valid value same name FK to unique parent key (vvtype=p/s)                                          ', NULL, 4, 745, NULL, 373);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'C', N'valid value FK code                                                                                 ', NULL, 9, 362, NULL, 365);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'a', N'valid value alias FK (acoltype=a)                                                                   ', NULL, 5, 253, NULL, 372);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N's', N'valid value FK to conditional parent UK                                                             ', NULL, 7, 4, NULL, 375);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'q', N'valid value same name FK to nonunique parent key                                                    ', NULL, 8, 48, NULL, 374);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'U', N'valid value unconditional unique nonparent key of 1 table (vvtype=1U)                               ', NULL, 3, 207, NULL, 371);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'N', N'valid value nonkey (logical or one-table nonunique, nonalias)                                       ', NULL, 10, 341, NULL, 366);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N't', N'reusable UK of multiple tables (vvtype=R,filuk=PU)                                                  ', NULL, 6, 251, NULL, 376);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FCKEYTYP  ', N'R', N'reusable nonkey (vvtype=R,filuk=N)                                                                  ', NULL, 12, 474, NULL, 369);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILORDTYP1', N'U', N'parent, dens, basic (like UK1)                                                                      ', NULL, 1, 2, 20, 381);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILORDTYP1', N'P', N'parent, non-dens                                                                                    ', NULL, 2, 2, 20, 379);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILORDTYP1', N'K', N'dens, basic, non-parent (like PRK1)                                                                 ', NULL, 3, 2, 20, 377);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILORDTYP1', N'R', N'dens, non-parent, nonbasic (like ROWORD)                                                            ', NULL, 4, 2, 20, 380);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILORDTYP1', N'N', N'non-parent, non-dense                                                                               ', NULL, 5, 2, 20, 378);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILUK     ', N'N', N'not a unique single-column unconditional UK for this file                                           ', NULL, 1, 2168, 74, 386);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILUK     ', N'U', N'secondary unique unconditional single-column UK but not primary on this particular file             ', NULL, 2, 457, 16, 389);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILUK     ', N'P', N'primary (unconditional) single-column UK on this particular file with uknum=1                       ', N'single-column unique keys (compord=0) on a file are divided into three levels
1 primary (uknum=1, which is also unconditional)
2 unique but not primary
3 unique on a subset (ukwhere)
see colnam.comment under colnam=FILUK for the conditions.
Most filuk stem directly from ukcolnam.dbf-uk.dbf, but some come directly from fcoltype and are not in ukcolnam at all.

Note the important distinction between unique keys from the file perspective in general (fcolnam.filuk) and unique keys specifically from the valid values perspective over the whole GNTGC system (fcolnam.vvfcoltype).

', 3, 292, 10, 387);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILUK     ', N'S', N'unique single-column UK on a subset (conditional) on this particular file                           ', N'see sqlnum=1730 for enforcement validation
', 4, 29, 1, 388);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N'p', N'explicit same name vallid value basic unconditional FK                                              ', N'explicit same name means UK=PUK
valid value basic FK means these are 1-col UK in FILNAM,PFILNAM
unconditional means that both uk have empty(ukwhere)', 1, 0, NULL, 394);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N's', N'FK to secondary UK                                                                                  ', NULL, 2, 0, NULL, 396);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N't', N'FK to conditional UK                                                                                ', NULL, 3, 4, NULL, 397);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N'a', N'FK alias to basic UK                                                                                ', NULL, 4, 238, NULL, 390);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N'c', N'code decided by code.dbf for the colnam                                                             ', NULL, 5, NULL, NULL, 391);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N'e', N'FK of extension table of master UK                                                                  ', N'Most extensions are subset selectors, but rarely the extension may be a strict extension
SELECT f.* FROM fkr f,filnam f1,filnam f2 ;
	WHERE f1.filnam=f.filnam AND f2.filnam=f.pfilnam and f.fkrtyp=''e'' and f1.cnt=f2.cnt
', 6, NULL, NULL, 392);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N'i', N'FK alias selfjoin to UK of the same table                                                           ', NULL, 7, NULL, NULL, 393);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKRTYP    ', N'q', N'"FK" to valid value source that is not UK of parent with vvtype=Q                                   ', NULL, 8, NULL, NULL, 395);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKTYP     ', N'p', N'explicit same name vallid value basic unconditional FK                                              ', NULL, 1, 639, NULL, 399);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKTYP     ', N's', N'FK to secondary UK                                                                                  ', NULL, 2, 105, NULL, 400);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKTYP     ', N't', N'FK to conditional UK                                                                                ', NULL, 3, 4, NULL, 401);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FKTYP     ', N'a', N'FK alias to basic UK                                                                                ', NULL, 4, 238, NULL, 398);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FOREIGN   ', N'F', N'foreign word (uninflected) probably Hebrew.                                                         ', NULL, 1, 11, 100, 402);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FRAGMENT  ', N'I', N'independent fragment                                                                                ', N'The definition of an independent fragment is any independent word in a commpleted sentence that is not a main clause.
*SELECT * FROM gnt WHERE periodcmpl=''P'' AND class>'' '' AND fragment<>''I'' AND claustyp<>''M'' and hdptr=0
*independent frag only if
*SELECT * FROM gnt WHERE periodcmpl=''P'' AND class>'' '' AND fragment=''I'' AND (claustyp=''M'' OR hdptr>0)
*independent frag if', 1, NULL, NULL, 405);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FRAGMENT  ', N'D', N'dependent direct discourse fragment                                                                 ', N'18Nov19 sqlnum=2016
Normally a dependent discourse fragment is any nonverbal report=DD or SUBJD or word in discourse quotes (AQ).
However, in MK 9:23 a DD subordinator clause occurs as a fragment because its subordinator is EI, not the complementizer OTI.
All 40 dependent discourse fragments are substantival.

This error indicates that some word is marked as a dependent discourse fragment (gnt.fragment=D) but does not meet the definition.

SELECT * FROM gnt WHERE fragment<>''D'' AND ((report$''SUBJD,DD   '' OR gntnum in (SELECT hdptr FROM gnt WHERE report=''AQ'')) AND lxclass<>''V'' ;
	OR (claustyp=''S'' AND report=''DD'' AND gntnum in (SELECT hdptr FROM gnt WHERE report=''SCONJ'' AND lemma<>''OTI ''))) into cursor (into1)', 2, NULL, NULL, 403);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FRAGMENT  ', N'E', N'dependent of a fragment. dependent has invalid rephfunc=V because head lxcat<>V                     ', NULL, 3, NULL, NULL, 404);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FUNCSYSTEM', N'H', N'Standard Hierarchy                                                                                  ', NULL, 1, 4, 80, 406);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FUNCSYSTEM', N'W', N'Conjunctive Web                                                                                     ', NULL, 2, 1, 20, 407);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'G4CLASS   ', N'f', N'finite verb                                                                                         ', NULL, 1, 1, 10, 409);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'G4CLASS   ', N'n', N'infinitive                                                                                          ', NULL, 2, 1, 10, 410);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'G4CLASS   ', N'd', N'declensional or articular unparsed (case>'' '' or art.case>'' '')                                       ', N'See note on g4class=d', 3, 5, 50, 408);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'G4CLASS   ', N'u', N'anarthrous unparsed (class=PMBITC)                                                                  ', N'Note that the status class.g4class=u means simply class=PMBITC (unparsed)
SELECT class,COUNT(*) FROM parsedinfl WHERE EMPTY(pars7) GROUP BY class

However gvdcc.g4class=u means unparsed AND anarthrous
	because if the verb object is articular then it is declensional, taking the case of its article.
For this reason, the ancestrial chain from an unparsed verb object in gnt.dbf via class is to v4class=u
	but the ancestral chain from the same word via gvdcc is to v4class=d. (not agreeing in value because of the definition)
Remember that class.g4class has no other system purpose than to support the gvdcc derivation of grel,
	so that the gvdcc definition takes precedence.
	
It is possible that true normalization would require removing g4class from class.dbf.
Also, the same definitional conflict occurs with v4class=d 
	where the word is declensional if articular, even if unparsed in itself.
The idea is that the article declensionalizes the unparsed word.
	', 4, 3, 30, 411);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'0', N'no accent,  no breather or smooth breather                                                          ', NULL, 1, 12090, 9, 412);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'1', N'acute,  no breather or smooth breather                                                              ', NULL, 2, 45014, 32, 413);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'2', N'grave,  no breather or smooth breather                                                              ', NULL, 3, 34421, 25, 414);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'3', N'circumflex,  no breather or smooth breather                                                         ', NULL, 4, 28160, 20, 415);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'5', N'no accent,  rough breather                                                                          ', NULL, 5, 5799, 4, 416);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'6', N'acute,  rough breather                                                                              ', NULL, 6, 6899, 5, 417);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'7', N'grave,  rough breather                                                                              ', NULL, 7, 2093, 2, 418);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCACC     ', N'8', N'circumflex,  rough breather                                                                         ', NULL, 8, 4456, 3, 419);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCHANG   ', N'L', N'lemma                                                                                               ', NULL, 1, 6319, 64, 423);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCHANG   ', N'C', N'class                                                                                               ', N'Distribution of class changes from Gramcord class to GNTGC class

SELECT gramclas1,class,count(*),count(distinct lemma),MIN(lemma),MAX(lemma) from gc2 a,gnt b,gramcord_chang g WHERE a.seq=b.seq AND b.gntnum=g.gntnum AND g.gcchang=''C'' GROUP BY gramclas1,class into cursor class_changes

The main class changes from Gramcord to GNTGC come from the separation of inherent class from contextual functional use into two separate attributes (class and dfunc/hfunc) in GNTGC.  The largest number are changing KAI from adverb ALSO to conjunction (the default fixed class). Another large group comes from changing the accusative adjectives that Gramcord and the rest of the traditional Greek students call adverbs back to their morphological adjective class. However, the largest number of lexeme changes over half, are nouns back to adjectives (within the nomen class) due to form class, in spite of usage.
No changes of verbs occurred except CRJ and IDOU and EAW  Changes to or from proper prepositions were very rare (objectless ANA, UPER). But changes between adverbs and adjectives or improper prepositions accounted for a quarter of the changed lexemes.

', 2, 3171, 32, 421);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCHANG   ', N'P', N'parsing changes other than person                                                                   ', N'The majority of these are PM voice changes on verb voice or NA case changes on neuter declensionals or MN gender changes on accusative pronouns concerning the reference.

SELECT b.class,b.lemma,b.ntword,a.pars71,b.pars7,a.seq,b.gntnum from gnt b,gc2 a,gramcord_chang c WHERE a.seq=b.seq AND b.gntnum=c.gntnum  AND c.gcchang=''P'' GROUP BY b.class,b.lemma,b.ntword,a.pars71,b.pars7,a.seq,b.gntnum
', 3, 263, 3, 424);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCHANG   ', N'3', N'person changes (mostly in AUTOS)                                                                    ', NULL, 4, 3, 0, 420);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCHANG   ', N'D', N'diacritical change (e.g accent) and upper/lower case                                                ', NULL, 5, 45, 0, 422);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCRASIS  ', N'C', N'the first word (T=TO or K=KAI) of a two-word crasis pair, no trailing space                         ', NULL, 1, 2, 20, 425);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCCRASIS  ', N'D', N'the 2nd word of the crasis pair, whose initial vowel contracts to ou or A                           ', NULL, 2, 8, 80, 426);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCELISION ', N'B', N'accent on 2nd letter                                                                                ', NULL, 1, 1, 10, 427);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCELISION ', N'C', N'accent on 3rd letter                                                                                ', NULL, 2, 4, 40, 428);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCELISION ', N'D', N'accent on 4th letter                                                                                ', NULL, 3, 4, 40, 429);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCELISION ', N'E', N'accent on 5th letter                                                                                ', NULL, 4, 1, 10, 430);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCRULABSGN', N'1', N'absolute rule                                                                                       ', N'GC rule absolute-general=1 (absolute in the scope)
Absolute rule means that the sqlnum SQL (wholesql) encounters no exceptions and does not contain any regular exception codes
	as conditions where the rule does not apply; errcnt=0
Of course the SQL itself already contains conditions in the where or having clause, which specify the scope of the rule.
The scope of the rule is the hit population (from grul.hitsql), which is essentially the converse of the validation SQL (wholesql).
', 1, 6, 40, 431);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCRULABSGN', N'2', N'absolute rule with regular syntactically determined exceptions                                      ', N'GC rule absolute-general=2 (conditional absolute rule in the scope with regular exceptions, leaving the rule still absolute because the exceptions are identified, predictable conditions.)
Absolute rule (gcrulabsgn=1) means that the sqlnum SQL (wholesql) encounters no exceptions and does not contain any regular exception codes
	as conditions where the rule does not apply; errcnt=0
Conditional absolute rule (gcrulabsgn=2) means that some off the SQL conditions are moved somewhat off-sql into exception codes
	but all such exception codes in sqlnumex are syntactically determined (sqlnumex.determined=.T.)
The exceptions are syntactically determined elsewhere by syntxexsql.sqlexsql or justreas.justsql,
	but the codes are embedded in the wholesql so that errcnt=0 still.
	 
The scope of the rule is the hit population (from grul.hitsql), which is essentially the converse of the validation SQL (syntxsql.wholesql),
	plus the sum of the sqlnumex,cnt for the regular exceptions to this rule.
	
', 2, 4, 27, 432);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCRULABSGN', N'3', N'general rule with some regular and some irregular exceptions                                        ', N'GC rule absolute-general=2 (conditional absolute rule in the scope with regular exceptions, leaving the rule still absolute because the exceptions are identified, predictable conditions.)
Absolute rule (gcrulabsgn=1) means that the sqlnum SQL (wholesql) encounters no exceptions and does not contain any regular exception codes
	as conditions where the rule does not apply; errcnt=0
Conditional absolute rule (gcrulabsgn=2) means that some off the SQL conditions are moved somewhat off-sql into exception codes
	but all such exception codes in sqlnumex are syntactically determined (sqlnumex.determined=.T.)
The exceptions are syntactically determined elsewhere by syntxexsql.sqlexsql or justreas.justsql,
	but the codes are embedded in the wholesql so that errcnt=0 still.
Mixed general rule (gcrul.gcrulabsgn=3) means that some of the SQL exception conditions embedded in wholesql
	are determined=.T. but others are determined=.F. (not syntactically predictable) for other exceptional conditions
	so that the rule is absolute for some exceptional conditions but general for others.
Errcnt=0 still.	
	
The scope of the rule is the hit population (from grul.hitsql), which is essentially the converse of the validation SQL (syntxsql.wholesql),
	plus the sum of the sqlnumex,cnt for the regular exceptions to this rule.
	
', 3, 2, 13, 433);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GCRULABSGN', N'4', N'general rule with unpredictable exceptions                                                          ', N'GC rule absolute-general=2 (conditional absolute rule in the scope with regular exceptions, leaving the rule still absolute because the exceptions are identified, predictable conditions.)
Absolute rule (gcrulabsgn=1) means that the sqlnum SQL (wholesql) encounters no exceptions and does not contain any regular exception codes
	as conditions where the rule does not apply; errcnt=0
Conditional absolute rule (gcrulabsgn=2) means that some off the SQL conditions are moved somewhat off-sql into exception codes
	but all such exception codes in sqlnumex are syntactically determined (sqlnumex.determined=.T.)
The exceptions are syntactically determined elsewhere by syntxexsql.sqlexsql or justreas.justsql,
	but the codes are embedded in the wholesql so that errcnt=0 still.
	 
The scope of the rule is the hit population (from grul.hitsql), which is essentially the converse of the validation SQL (syntxsql.wholesql),
	plus the sum of the sqlnumex,cnt for the regular exceptions to this rule.
	
', 4, 3, 20, 434);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N'#', N'plural singular gender agreement exception                                                          ', NULL, 1, 5, 23, 435);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N'N', N'neuter or case agreement exception                                                                  ', NULL, 2, 9, 41, 436);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N'S', N'gender agreement exception like solecism                                                            ', NULL, 3, 3, 14, 437);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N'X', N'gender agreement  exception on adjective fossilized into an adverb                                  ', NULL, 4, 1, 5, 438);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N'Y', N'predicate gender  agreement source exception                                                        ', NULL, 5, 2, 9, 439);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N's', N'natural gender according to sense: gender agreement exception                                       ', NULL, 6, 1, 5, 440);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GENDEXCEP1', N'y', N'elliptical source gender agreement exception                                                        ', NULL, 7, 1, 5, 441);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'N', N'noun                                                                                                ', NULL, 1, 29330, 21, 449);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'O', N'pronoun                                                                                             ', NULL, 2, 16612, 12, 450);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'A', N'article                                                                                             ', NULL, 3, 19981, 14, 442);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'J', N'adjective                                                                                           ', NULL, 4, 7938, 6, 447);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'V', N'verb                                                                                                ', NULL, 5, 28235, 20, 453);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'P', N'preposition                                                                                         ', NULL, 6, 10383, 7, 451);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'M', N'improper preposition                                                                                ', NULL, 7, 549, 0, 448);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'B', N'adverb                                                                                              ', NULL, 8, 3687, 3, 443);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'I', N'interjection                                                                                        ', NULL, 9, 316, 0, 446);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'T', N'particle                                                                                            ', NULL, 10, 3833, 3, 452);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'C', N'conjunction                                                                                         ', NULL, 11, 18192, 13, 444);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAMCLAS1 ', N'F', N'foreign                                                                                             ', NULL, 12, 23, 0, 445);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAVACUT  ', N'G', N'grave                                                                                               ', NULL, 1, 36290, NULL, 455);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAVACUT  ', N'A', N'oxytone acute                                                                                       ', NULL, 2, 4112, NULL, 454);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAVACUT  ', N'P', N'clitic, acute if oxyton before punctuation, grave if oxyton not before punctuation, nonoxytone othrw', NULL, 3, 330, NULL, 459);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GRAVACUT  ', N'N', N'never oxytone, not altered by accrul2, unaccented if clitic                                         ', NULL, 5, 97302, NULL, 456);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GTSTMT    ', N'M', N'gramatical tag is a morphological tag                                                               ', NULL, 1, 35, 6, 460);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'GTSTMT    ', N'S', N'grammatical tag is a syntactical tag (a construction)                                               ', NULL, 2, 559, 94, 461);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'0', N'no head conversion: rephfunc=hlxcat (default)                                                       ', NULL, 1, 62364, 92, 462);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'U', N'undetermined in uncompleted sentence                                                                ', NULL, 2, 1494, 2, 467);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'h', N'simple head conversion: rephfunc=head dfunc, not hlxcat                                             ', NULL, 3, 2934, 4, 468);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'A', N'double head conversion: second position article                                                     ', NULL, 4, 692, 1, 463);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'P', N'double head conversion: adj/adv heads taking prepositional/comparative object                       ', NULL, 5, 193, 0, 466);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'M', N'attributive or substantival modifier of nonsubstantive head which is used adverbially               ', NULL, 6, 98, 0, 465);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HCONVER   ', N'E', N'fragment in completed sentence                                                                      ', NULL, 7, 13, 0, 464);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HDDEPCOMP ', N'h', N'head component of the independent structure                                                         ', NULL, 1, 3358, 23, 470);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HDDEPCOMP ', N'd', N'dependent component of the intependent structure                                                    ', NULL, 2, 11135, 77, 469);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HINSTCNT  ', N'M', N'multiple occurrances for this homonym (MORIG,MCOPY)                                                 ', NULL, 1, 298, 100, 475);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INF       ', N' ', N'report may or may not have dependents                                                               ', NULL, 1, NULL, NULL, 476);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INF       ', N'D', N'syntagma: report must have dependents                                                               ', NULL, 2, 148, 56, 477);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INF       ', N'T', N'terminal report must not have dependents                                                            ', NULL, 3, 103, 39, 479);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INF       ', N'E', N'report virtually terminal, only allows dep.grel=EVER                                                ', NULL, 4, 11, 4, 478);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INHERTYP  ', N'I', N'pcolumn inherited from parent (not in child) not redundant                                          ', NULL, 1, 19208, 95, 480);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INHERTYP  ', N'N', N'pcolumn inherited from parent even though it is also in the child, false redundant,values different ', N'The reason for the false redundant potentially inheritable, potentially redundant column exists (with pcolnam in both tables with different values)
	is because even though they both refer to the same entity, they refer to the entity in a different table or context (which theoretically should be differentiated in fcolnam.comment)', 2, 212, 1, 482);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INHERTYP  ', N'K', N'pcolnam in parent and child, same values but not redundant or inherited because part of key         ', NULL, 3, 266, 1, 481);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INHERTYP  ', N'n', N'pcolnam in parent and child, different values, not redundant or inherited but part of different key ', NULL, 4, 27, 0, 485);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INHERTYP  ', N'R', N'pcolumn in parent and child, same values, redundant inherited column                                ', NULL, 5, 471, 2, 483);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INHERTYP  ', N'S', N'pcolnam in parent and child, also a subpart of a composit column in child doubly redundant inherited', NULL, 6, 98, 0, 484);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INITERM   ', N'A', N'a natural ancestor terminal of anclins having no parent in fkey1col                                 ', NULL, 1, 82, 22, 486);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INITERM   ', N'M', N'a medial table in fkey1col having both parent and child                                             ', NULL, 2, 153, 41, 488);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INITERM   ', N'D', N'a natural dependent terminal of anclins having no child (same name or alias) in fkey1col            ', NULL, 3, 113, 30, 487);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INITERM   ', N'N', N'an isolated table not in fkey1col having no parent or child                                         ', NULL, 4, 28, 7, 489);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROG  ', N'I', N'interrogative word occurrance                                                                       ', NULL, 1, 1081, 92, 491);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROG  ', N'q', N'NU question mark on interrog/exclam MCLAU with no interrogative word                                ', N'gnt.interrog=q only goes on mclauftyp=q/r/x but not on all of them.
The purpose of this redundant attribute on the question mark is to indicate that the mclauftyp=q/m/x does have a reason for being coded as interrogative, but the reason resides in the NU question mark and not in the interrogative subordinate word itself (gnt.interrog=I), which is absent in this particular instance.
In addition to specifying which interrogative/exclam/rhetorical main clauses lack the interrogative word, the gnt.interrog=q code imposes a discipline on the coder that the instance has been examined and a proper determination has been made. 
31Aug18 interrog=q was autopopulated at the end of qmarkimarker.prg', 2, 87, 7, 493);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROG  ', N'Q', N'interrogative parenthetical main verb subordinate to interrogative clause                           ', NULL, 3, 1, 0, 492);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROG  ', N' ', N'not an interrogative word                                                                           ', NULL, 4, NULL, NULL, 490);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROGAT', N'I', N'interrogative lexeme                                                                                ', N'There was another code gnt.interrog=i shared interrogative head  that had 7 occurrences, but 15Nov13 they were gone, so it was weeded from codes.
', 1, 15, 56, 495);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROGAT', N'i', N'interrogative word sometimes                                                                        ', NULL, 2, 12, 44, 496);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERROGAT', N' ', N'not an interrogative word                                                                           ', NULL, 3, NULL, NULL, 494);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERRUPT ', N'G', N'gapped structure                                                                                    ', NULL, 1, 10, 77, 497);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERRUPT ', N'P', N'structure interrupted by a postpositive interrupter only                                            ', NULL, 2, 2, 15, 498);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'INTERRUPT ', N'U', N'uninterrupted structure                                                                             ', NULL, 3, 1, 8, 499);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IOTASVOWL1', N'j', N'the first iota subscript vowel is eta                                                               ', NULL, 1, 658, 51, 501);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IOTASVOWL1', N'w', N'the first iota subscript vowel is omega                                                             ', NULL, 2, 440, 34, 502);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IOTASVOWL1', N'a', N'the first iota subscript vowel is alpha                                                             ', NULL, 3, 191, 15, 500);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IOTASVOWL2', N'j', N'the second iota subscript vowel is eta                                                              ', NULL, 1, 3, 60, 503);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IOTASVOWL2', N'w', N'the second iota subscript vowel is omega                                                            ', NULL, 2, 2, 40, 504);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP  ', N'M', N'metaclitic                                                                                          ', NULL, 1, 3, 30, 506);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP  ', N'P', N'proclitic                                                                                           ', NULL, 2, 2, 20, 508);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP  ', N'U', N'unaccented elided or crasis Greek nonclitic                                                         ', NULL, 3, 1, 10, 510);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP  ', N'T', N'accented elided TOUT                                                                                ', NULL, 4, 1, 10, 509);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP  ', N'N', N'accented nonclitic                                                                                  ', NULL, 5, 2, 20, 507);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP  ', N'H', N'unaccented Hebrew nonclitic                                                                         ', NULL, 6, 1, 10, 505);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP2 ', N'M', N'metaclitic                                                                                          ', NULL, 1, 5, 25, 513);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP2 ', N'P', N'proclitic                                                                                           ', NULL, 2, 5, 25, 515);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP2 ', N'U', N'unaccented elided Greek nonclitic                                                                   ', NULL, 3, 4, 20, 516);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP2 ', N'N', N'accented nonclitic                                                                                  ', NULL, 4, 4, 20, 514);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP2 ', N'H', N'unaccented Hebrew nonclitic                                                                         ', NULL, 5, 2, 10, 512);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IPACCTYP2 ', N' ', N'punctuation                                                                                         ', NULL, 6, NULL, NULL, 511);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ISOSYL    ', N'I', N'isosyllabic                                                                                         ', NULL, 1, NULL, NULL, 520);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ISOSYL    ', N'X', N'extended                                                                                            ', NULL, 2, NULL, NULL, 523);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ISOSYL    ', N'L', N'elided (TOUT'')                                                                                      ', NULL, 3, NULL, NULL, 521);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ISOSYL    ', N'N', N'not derived declensional                                                                            ', NULL, 4, NULL, NULL, 522);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'JSUBST    ', N'S', N'dproto-gend always has substantival function even though its class is adjective (upfunc=S,class=J)  ', NULL, 1, 54, 100, 526);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPFULL', N'K', N'this construction contains all conjunts and conjunctins of its kaigrp                               ', NULL, 1, 10, 100, 527);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPREQ ', N'K', N'this construction part requires gnt.kaigrp>0                                                        ', NULL, 1, 29, 100, 528);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'#', N'asyndeton coordination of numbers                                                                   ', NULL, 1, 16, 1, 529);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'3', N'OU MONON reverse negative kaigrp                                                                    ', NULL, 2, 25, 1, 530);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'4', N'MJ MONON reverse negative kaigrp                                                                    ', NULL, 3, 1, 0, 531);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'D', N'asyndeton coordinate construction distributes shared dependents                                     ', NULL, 4, 37, 2, 532);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'E', N'OUK/TIS EI MJ reverse negative kaigrp                                                               ', NULL, 5, 24, 1, 533);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'K', N'English style asyndeton coordinate construction with final KAI                                      ', NULL, 6, 14, 1, 534);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'M', N'asyndeton coordinate construction with MALISTA a especially b                                       ', NULL, 7, 3, 0, 535);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'N', N'kaigrp facilitates asyndeton negative coordination a not b                                          ', NULL, 8, 21, 1, 536);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'S', N'fully syndeton kaigrp                                                                               ', NULL, 9, 2188, 94, 537);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'KAIGRPTYP ', N'e', N'INA MJ EI MJ coordinate construciton                                                                ', NULL, 10, 1, 0, 538);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCLITICTYP', N'E', N'lexeme is enclitic (GE,POTE,POU,PWS,TE,TIS)                                                         ', NULL, 1, 6, 35, 544);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCLITICTYP', N'P', N'lexeme is proclitic (EI, EIS, EK, EN, OU, WS)                                                       ', NULL, 2, 6, 35, 545);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCLITICTYP', N'Q', N'some standard lexical sets of the lemma are always metaclitic (EGW/EIMI/FJMI/SU)                    ', NULL, 3, 4, 24, 546);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCLITICTYP', N'p', N'some standard lexical sets of the lexeme are proclitic (article)                                    ', NULL, 4, 1, 6, 547);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEADPART  ', N'*', N'The leading part of the construction, the cnstpart where gnt.cnstgrp=gnt.gntnum (optional)          ', NULL, 1, 85, 100, 548);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEEDYDIF  ', N'A', N'FGEGNT syntax agrees with Leedy diagram                                                             ', NULL, 1, 2, 20, 549);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEEDYDIF  ', N'D', N'FGEGNT syntax disagrees with Leedy diagram                                                          ', NULL, 2, 8, 80, 550);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMML     ', N'L', N'this inflection is a lemma for lexeme                                                               ', NULL, 1, 6162, 100, 551);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'A', N'active                                                                                              ', N'SELECT l.lemvoic,c.descr100,count(*),ROUND(count(*)/19.98, 0) as pct,sum(l.cnt),ROUND(sum(l.cnt)/289.23,0) as pct2,count(distinct lemma) FROM lexemev l,codes c WHERE c.code=l.lemvoic AND c.colnam=''LEMVOIC''  GROUP BY c.valord,l.lemvoic,c.descr100 into cursor lemvoic_distrib
', 1, 1740, 87, 552);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'a', N'virtually passive deponent in GNT (FOBEW, ZJMIOW), active lemma and active in wider Greek           ', N'Deponent is a statistical classification, not a semantic one.
Verbs with the passive voice may take objects, contrary to the English rules of passive.
In English, passive occurrences all have transitive lexemes, and intransitive lexemes have all active occurrences,
	i.e. all passives are transitive and all intransitives are inactive,
	so verb types are divided into link, transitive and intransitive
	and predicate types are 1.) link, 2.) transitive with object, 3.) passive transitive, 4. transitive or intransitive with no object (other than indirect)
If all occurrences in the litur', 2, 2, 0, 557);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'M', N'middle deponent                                                                                     ', N'virtual passive deponents are selected by the following routine

SELECT lemma,lexart,count(*) FROM gnt  WHERE lemma in (sele lemma FROM lexemev WHERE lemvoic=''A'')  AND lxclass=''V''  AND voic+tens<>''MP'' GROUP BY lemma,lexart HAVING MIN(voic)=''P'' AND count(*)>5 INTO CURSOR temp1

SELECT a.lemma,b.* from gnt a,gnt b WHERE a.gntnum=b.hdptr AND a.lemma in (sele lemma FROM temp1) AND b.case=''A'' AND b.hfunc=''V'' into cursor temp2
', 3, 186, 9, 553);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'S', N'middle semideponent in first principal part but active in some other parts (ERCOMAI,GINOMAI)        ', NULL, 4, 25, 1, 555);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'P', N'passive deponent                                                                                    ', N'It has no active forms and no middle forms except possible future.
', 5, 29, 1, 554);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'p', N'technical intransitive passive deponent in GNT with passive lemma,but possibly active in wider Greek', NULL, 6, 17, 1, 558);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC   ', N'X', N'middle-passive deponent with both voices having active meaning APOKRINOMAI                          ', NULL, 7, 1, 0, 556);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'A', N'all active                                                                                          ', NULL, 1, 873, 47, 560);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'M', N'all middle                                                                                          ', NULL, 2, 218, 12, 561);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'P', N'all passive                                                                                         ', NULL, 3, 202, 11, 562);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'a', N'active or middle                                                                                    ', NULL, 4, 81, 4, 564);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'X', N'active or passive                                                                                   ', NULL, 5, 389, 21, 563);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'x', N'middle or passive                                                                                   ', NULL, 6, 47, 3, 565);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEMVOIC2  ', N'3', N'all 3 voices                                                                                        ', NULL, 7, 44, 2, 559);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEXTYP    ', N'R', N'relative pronoun                                                                                    ', NULL, 1, 5, 56, 567);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LEXTYP    ', N'Q', N'interrogative relative pronouns                                                                     ', NULL, 2, 4, 44, 566);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINKIFGRAV', N'L', N'this iacctypduo is always a link                                                                    ', N'SELECT * FROM tempdbf1a WHERE iacctypduo in (SELECT iacctypduo FROM iacctypduo WHERE linkifgrav$''LP'') AND acchainwds=1 
link types=L/P do not go in isolated words.
The difference is that ALL EAN or  ALL EN (with iacctypduo=UN/UP with linkifgrav=P) may have embedded punctuation but the others  with linkifgrav=L,G
', 1, 29, 55, 570);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINKIFGRAV', N'B', N'this iacctypduo is a break, never a link                                                            ', N'linkifgrav=N/T means that this adjacent accent pair (iacctypduo) is never a link. It is a single word or the last word of an accent chain.
SELECT * FROM tempdbf1a WHERE iacctypduo in (SELECT iacctypduo FROM iacctypduo WHERE linkifgrav$''NT'') AND (acchainwds>1 AND accrn<acchainwds)
The last accent pair of the chain is not a link. It is a pair with a break.
The difference between N/T is that T is a single word with a period after it which breakes the chain,
	but the N break occurs without punctuation because these two  adjacent iacctyp are always broken and do never chain.', 2, 17, 32, 568);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINKIFGRAV', N'G', N'this iacctypduo is a link if the first member is oxytone grave but otherwise the chain breaks       ', N'SELECT * FROM tempdbf1a WHERE iacctypduo in (SELECT iacctypduo FROM iacctypduo WHERE linkifgrav$''G'') ;
	AND accent=''G'' AND (acchainwds=1 OR accrn=acchainwds)
*0
*This proves that if the accent is G and the linkifgrav=G for this inflection pair (iacctypduo) 
*	then the pair is always a link.

SELECT a.* FROM tempdbf1a a,tempdbf1a b WHERE a.iacctypduo in (SELECT iacctypduo FROM iacctypduo WHERE linkifgrav$''G'') ;
	AND  a.gntnum+1=b.gntnum AND a.accent<>''G'' AND a.acchainwds>1 AND a.accrn<a.acchainwds
*0
*this proves that if the inflection pair (iacctypduo) has linkifgrav=''G''  and the accent is not grave
*	then the pair is never a link.

iacctypduo.linkifgrav=G are the only pairs whose link/break status is conditional/contingent.
Together these prove that the adjacent pair (iacctypduo) with linkifgrav=G is a link if and only if the accent of the first potential member is grave.
The question of  the link/break status of the other 4 linkifgrav=NT,LP is already fixed absolutely and decided/determined unconditionally.', 3, 7, 13, 569);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINKV     ', N'n', N'head of WS is not a verb                                                                            ', NULL, 1, 448, 60, 572);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINKV     ', N'v', N'head verb of WS is non-link verb                                                                    ', NULL, 2, 227, 30, 573);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINKV     ', N'e', N'head verb of WS is a link verb                                                                      ', NULL, 3, 70, 9, 571);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LINSTCNT  ', N'M', N'The lemma has multiple occurrences in gnt                                                           ', NULL, 1, 335, 100, 574);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LOCTMP    ', N'L', N'local                                                                                               ', NULL, 1, 74, 30, 575);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LOCTMP    ', N'T', N'temporal                                                                                            ', NULL, 2, 175, 70, 576);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LONGBRAC  ', N'1', N'a word in the first long bracket, MK16: 8                                                           ', NULL, 1, 34, 8, 577);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LONGBRAC  ', N'2', N'a word in the second long bracket, MK16: 9-20                                                       ', NULL, 2, 174, 42, 578);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LONGBRAC  ', N'3', N'a word in the third long bracket, LK22:43-44                                                        ', NULL, 3, 26, 6, 579);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LONGBRAC  ', N'4', N'a word in the fourth long bracket, LK23:34                                                          ', NULL, 4, 12, 3, 580);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LONGBRAC  ', N'5', N'a word in the fifth long bracket, JN 7:53-JN 8:11 pericope of the adultress                         ', NULL, 5, 170, 41, 581);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LREQREP2  ', N'R', N'this lexeme requires gnt.report2                                                                    ', NULL, 1, 9, 100, 582);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LRSTYP    ', N'L', N'lemrepsem.lrstyp=L this lemma is in lexeme.lr=L licensed by the set of report-semfunc in lemrepsem  ', N'lemrepsem.lrstyp=L all lemmas-semfunc with this report must be in hlemrepsem
R all  ', 1, 868, 54, 584);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LRSTYP    ', N'R', N'lemrepsem.lrstyp=R/B this report is in report.rl=R/B                                                ', NULL, 2, 115, 7, 585);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LRSTYP    ', N'B', N'lemrepsem.lrstyp=B(oth) this lemma is in lexeme.lr=L and this report is in report.rl=R/B            ', NULL, 3, 628, 39, 583);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LSYNTMORPH', N'M', N'morphological = all inflections of the lexeme are unshared with other lexemes.                      ', NULL, 1, 6102, 99, 586);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LSYNTMORPH', N'S', N'syntactical = the lexeme has inflections shared with other lexemes                                  ', NULL, 2, 60, 1, 587);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'A', N'article                                                                                             ', N'class=A is only a marker for dfunc=''J''
', 1, 1, 1, 589);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'C', N'conjunctive                                                                                         ', NULL, 2, 49, 37, 591);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'B', N'remaining conjunctive (subordinator) not in other markertyp                                         ', NULL, 3, 2, 2, 590);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'P', N'proper preposition                                                                                  ', NULL, 4, 17, 13, 594);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'M', N'improper preposition                                                                                ', NULL, 5, 27, 20, 593);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'2', N'postpositive (class=C/T)                                                                            ', NULL, 6, 11, 8, 588);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'I', N'interrogative (class=BITo)                                                                          ', N'markertyp=I is only a marker if l.interrogat=I or l.interrogat=i and g.interrog=I', 7, 21, 16, 592);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LXMARKRTYP', N'R', N'relative pronoun                                                                                    ', NULL, 8, 5, 4, 595);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MANYONE   ', N'1', N'one-to-one between lxdtrmtyp and repset in lxdtrmtyp1                                               ', NULL, 1, 77, 75, 596);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MANYONE   ', N'm', N'many-to-many between lxdtrmtyp and repset in lxdtrmtyp1                                             ', NULL, 2, 25, 25, 597);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N'N', N'nominative                                                                                          ', NULL, 1, 8634, 50, 601);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N'G', N'genitive                                                                                            ', NULL, 2, 2198, 13, 600);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N'D', N'dative                                                                                              ', NULL, 3, 1649, 10, 599);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N'A', N'accusative                                                                                          ', NULL, 4, 3731, 22, 598);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N'V', N'vocative                                                                                            ', NULL, 5, 68, 0, 603);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N'U', N'ambiguous case in uninflected lexeme                                                                ', NULL, 6, 771, 4, 602);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCASE     ', N's', N'ambiguous third declension nominitive/accusitive case plural EIS                                    ', NULL, 7, 91, 1, 604);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCLAUFTYP ', N'd', N'declarative                                                                                         ', NULL, 1, 3253, 60, 605);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCLAUFTYP ', N'm', N'imperative                                                                                          ', NULL, 2, 1817, 33, 606);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCLAUFTYP ', N'q', N'interrogative                                                                                       ', NULL, 3, 332, 6, 607);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCLAUFTYP ', N'x', N'exclamatory                                                                                         ', NULL, 4, 16, 0, 609);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MCLAUFTYP ', N'r', N'rhetorical (interrogative, but can be coordinated with other sentences, meaning declarative)        ', NULL, 5, 34, 1, 608);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MDX       ', N'M', N'mensign is MEN                                                                                      ', NULL, 1, 67, 17, 614);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MDX       ', N'D', N'mensign is DE                                                                                       ', NULL, 2, 214, 53, 611);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MDX       ', N'A', N'mensign is genitive article after article TA TOU                                                    ', NULL, 3, 56, 14, 610);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MDX       ', N'G', N'mensign is anarthrous genitive of appositive article TO IWANNOU                                     ', NULL, 4, 24, 6, 612);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MDX       ', N'X', N'mensign is contrast sign other than MEN/DE                                                          ', NULL, 5, 11, 3, 615);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MDX       ', N'H', N'mensign independent matrix clause of rel/correl that thus becomes demonstrative                     ', NULL, 6, 30, 7, 613);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MENCNST1  ', N'M', N'MEN constructions 1-4                                                                               ', NULL, 1, 4, 50, 618);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MENCNST1  ', N'O', N'O-DE constructions 5,6                                                                              ', NULL, 2, 1, 13, 619);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MENCNST1  ', N'G', N'TA-TOU constructions 7,8                                                                            ', NULL, 3, 2, 25, 617);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MENCNST1  ', N'D', N'demonstrative relative/correlative pronoun construction 9                                           ', NULL, 4, 1, 13, 616);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'M', N'masculine                                                                                           ', NULL, 1, 7145, 42, 621);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'F', N'feminine                                                                                            ', NULL, 2, 4193, 25, 620);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'N', N'neuter                                                                                              ', NULL, 3, 2182, 13, 622);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'n', N'ambiguous gender in nominative/accusative masculine/neuter 1st/2nd decl                             ', NULL, 4, 1340, 8, 624);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'x', N'some 3rd decl dat/gen masc/fem                                                                      ', NULL, 5, 826, 5, 627);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'w', N'w ambiguous gender in plural genitive of some declensions                                           ', NULL, 6, 260, 2, 626);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'o', N'ambiguous gender for termin=ON and gend=M/N and subdecl3g=1J,1D,2J                                  ', NULL, 7, 382, 2, 625);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MGEND     ', N'U', N'uninflected declensional words                                                                      ', NULL, 8, 771, 5, 623);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIW       ', N'W', N'present omega verb                                                                                  ', NULL, 1, 16, 57, 630);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIW       ', N'M', N'present mi verb                                                                                     ', NULL, 2, 11, 39, 629);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIW       ', N'H', N'Hebrew verb                                                                                         ', NULL, 3, 1, 4, 628);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIWTYP    ', N'W', N'present omega verb                                                                                  ', NULL, 1, 8, 26, 634);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIWTYP    ', N'M', N'present mi verb                                                                                     ', NULL, 2, 13, 42, 633);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIWTYP    ', N'B', N'both omega and mi verbs                                                                             ', N'If miwtyp is an attribute of cjug and cjug is an attribute of mlexeme-ppart (which is true), how can some mlexeme have both MI and W?
SELECT t.mlemma,t.mart,t.ppart,MIN(c.miwtyp),MAX(c.miwtyp),MIN(t.cjug),MAX(t.cjug) FROM parsedinfl t,cjug c WHERE t.cjug=c.cjug GROUP BY t.mlemma,t.mart,t.ppart
consider ACREIOW ppart=1-cjug=o and miwtyp=W,   and ppart=6-cjug=6 and miwtyp=B.
The explanation is obviously that the attribute miwtyp is a cjug attribute, not actually an attribute of the mlexeme-ppart , 
	not one that tells its miw status as it would be natural to assume,
	(even though technically it actually qualifies as an inherited attribute of mlexeme-ppart because each mleeme-ppart only has one miwtyp).
It merely means that ppart6 cug=6 servees both MI and W verbs.', 3, 8, 26, 631);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MIWTYP    ', N'H', N'Hebrew verb                                                                                         ', NULL, 4, 2, 6, 632);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MJPOTETYP ', N'S', N'subordinator meaning "so that not" (lest)                                                           ', N'so that is either purpose or result: "in order that not", "with the result that not".
', 1, 19, 76, 637);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MJPOTETYP ', N'W', N'discourse complementizer "whether" for interrogative relative subordinate clauses                   ', NULL, 2, 3, 12, 638);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MJPOTETYP ', N'M', N'The NU editors have severed the clause with a period so that it cannot function as a subordinator.  ', NULL, 3, 1, 4, 635);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MJPOTETYP ', N'N', N'negative question                                                                                   ', NULL, 4, 1, 4, 636);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MJPOTETYP ', N's', N'combines adverbially with INA or EPEI to function as a subordinator meaning "so that not"           ', NULL, 5, 1, 4, 639);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MLEMML    ', N'L', N'this inflection is a lemma for mlexeme                                                              ', NULL, 1, 6344, 100, 640);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MOODTYP   ', N'i', N'indicative                                                                                          ', NULL, 1, 1, 17, 642);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MOODTYP   ', N'f', N'finite notindicative (subjunctive, imperative, optative)                                            ', NULL, 2, 3, 50, 641);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MOODTYP   ', N'n', N'infinitive                                                                                          ', NULL, 3, 1, 17, 643);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MOODTYP   ', N'p', N'participle                                                                                          ', NULL, 4, 1, 17, 644);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MPREPOPTYP', N'P', N'requires OP                                                                                         ', NULL, 1, 14, 52, 648);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MPREPOPTYP', N'S', N'may serve as SCONJ without OP                                                                       ', NULL, 2, 3, 11, 649);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MPREPOPTYP', N'O', N'may serve as OP without OP                                                                          ', NULL, 3, 5, 19, 647);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MPREPOPTYP', N'B', N'may serve as adverbial without OP                                                                   ', NULL, 4, 4, 15, 645);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MPREPOPTYP', N'J', N'may serve as attributive without OP                                                                 ', NULL, 5, 1, 4, 646);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MSLEMML   ', N'L', N'this inflection is a lemma for msmpl                                                                ', NULL, 1, 4195, 100, 650);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MVOIC     ', N'm', N'ambiguous middle/passive voice in pres/imperf/perf/pluperf tense                                    ', NULL, 1, 6885, 42, 654);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MVOIC     ', N'A', N'active                                                                                              ', NULL, 2, 5023, 31, 651);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MVOIC     ', N'P', N'passive                                                                                             ', NULL, 3, 3583, 22, 653);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'MVOIC     ', N'M', N'middle                                                                                              ', NULL, 4, 966, 6, 652);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGALLSOM ', N'P', N'positive, no occurrance of this construction_part is negative                                       ', NULL, 1, 112, 58, 656);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGALLSOM ', N'A', N'all occurrances of this construction-part are negative                                              ', NULL, 2, 72, 37, 655);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGALLSOM ', N'S', N'some occurrances of this construction-part are negative                                             ', NULL, 3, 9, 5, 657);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGELLIP  ', N'C', N'conjunctive negative elliptical report or construction part (NEC cnstnum 7,8,9,11,18,19)            ', NULL, 1, 11, 73, 659);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGELLIP  ', N'B', N'adverbial negative elliptical report or construction part (NEB cnstnum 12,13,14)                    ', NULL, 2, 4, 27, 658);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGJUNCT  ', N'P', N'positive conjunct                                                                                   ', NULL, 1, 640, 51, 661);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGJUNCT  ', N'N', N'negative conjunct                                                                                   ', NULL, 2, 621, 49, 660);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMO     ', N'O', N'inticative negative (OU)                                                                            ', NULL, 1, 12, 48, 663);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMO     ', N'M', N'non-indicative negative (MJ)                                                                        ', NULL, 2, 13, 52, 662);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NHCFUNC   ', N'P', N'head component with a prepositional nondefault head function                                        ', NULL, 1, 16, 20, 675);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NHCFUNC   ', N's', N'head component with a substantival nondefault head function                                         ', N'***********
The relation between functions and function sets: DFUNC, HFUNC, HCFUNCSET, DHCFUNC, NHCFUNC, FPAIR, (AC, ACFPAIR) 

Dependent function (DFUNC) goes in the row of the word (each dependent occurence only has one).
It is the function that the dependent has toward the head.
Head function (HFUNC) goes in the row of each dependent. (each head occurrence may have up to three different hcfunc).
It is the function that the head has toward one of its dependents
(hcfunc is an attribute of the dependent occurrence/row; it is a head component function of the head, although not a attribute in the head row.)
Hfunc is expanded to three more attributes by aggregating and puting the set of hfunc in the head row.

Head component function (HCFUNCSET) set is the head component of the occurrence
	or the pair of head components
	in the row of the head, not in the rows of the dependents.
If the head component function is non-default only (not matching the lexical category) it starts with a dash.
Besides the 17 natural combinations, hcfuncset=hfunc has T=terminal and F=fragment with no default head component function.
HCFUNCSET=default head component function (DHCFUNC)+nondefault head component function (NHCFUNC), all three in the head row of gnt.dbf.
All four functions are stored in gnt.dbf. 
If the head component functions are stored in their own rows, they have HC; if they are stored in the dependent row they have H in the name, not  component.
This is to alert the user that hcfunc is the function of the head stored in the dependent.
The head component functions do not count the occurrences (number of dependents with that hfunc), just the values.
Default means that the function matches the lexical category LXCAT. Nondefault means that the function has been converted or standardized to a different function from the lexical category.

ACDFUNC is dfunc broken down by adjunct-complement (AC), a common alternate dependent function system.
Function pair (FPAIR) is hfunc+dfunc, bidirectional, and ACFPAIR is fpair broken down by adjunct-complement, an alternate dfunc system.

SELECT h.cnt,h.pct,h.hcfuncset,h.dhcfunc,h.nhcfunc,h.descr,h.usctyp,u.descr from hcfuncset h, usctyp u WHERE h.usctyp=u.usctyp INTO CURSOR hcfuncset_view
*************', 2, 54, 68, 677);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NHCFUNC   ', N'2', N'head component with both prepositional and substantival nondefault head functions                   ', NULL, 3, 8, 10, 674);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NHCFUNC   ', N'b', N'conjunction with nondefault adverbial head function                                                 ', NULL, 4, 1, 1, 676);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'M', N'MI verb without present stem iota reduplication or NU suffix                                        ', NULL, 1, 321, 66, 681);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'L', N'long-vowel present stem with liquid stem may not have aorist                                        ', N'EGJMA and EURA are liquid stems that have first aorists, but their morphological simplex lacks the present. The point is that the ppart1/3 stems should generally be different. In the semantic simplex GAMEW/GAMISKW/GAMIZW/EURISKW, the present stem is altered from the root to differentiate it from the aorist stem.
', 2, 75, 15, 680);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'R', N'OIDA is a perfect simplex only and has 2 msmpl stem variants EIDW and ISA                           ', NULL, 3, 58, 12, 682);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'S', N'short-vowel present L stem with no doubling may not have aorist (MELW)                              ', NULL, 4, 19, 4, 683);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'K', N'W alternate (STJKW) for perfect ISTJMI with present meaning                                         ', NULL, 5, 7, 1, 679);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'A', N'W alternate (DUNOMAI) for non-reduplicating, non-NUMI MI-verb, which has no aorist.                 ', NULL, 6, 2, 0, 678);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NOAORJUST ', N'X', N'present already sigmatic                                                                            ', NULL, 7, 2, 0, 684);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NUMB      ', N'S', N'single                                                                                              ', NULL, 1, 70426, 70, 686);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NUMB      ', N'P', N'plural                                                                                              ', NULL, 2, 29791, 30, 685);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OPENCLOSE ', N'O', N'open membership, many members, new ones can be added and invented, inflected                        ', NULL, 1, 2, 33, 690);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OPENCLOSE ', N'C', N'closed (small set of known members)                                                                 ', NULL, 2, 3, 50, 689);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OPENCLOSE ', N'c', N'semiclosed (couple hundred members, may be expanded, but rarely)                                    ', NULL, 3, 1, 17, 691);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OPTREQ    ', N'R', N'required part in construction                                                                       ', NULL, 1, 221, 93, 693);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OPTREQ    ', N'O', N'optional part in construction                                                                       ', NULL, 2, 17, 7, 692);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ORD       ', N'1', N'headword must precede dependent, leading                                                            ', NULL, 1, 133, 58, 695);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ORD       ', N'2', N'dependent must precede headword, trailing                                                           ', NULL, 2, 78, 34, 696);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ORD       ', N'p', N'dependent must precede head unless postpositive                                                     ', N'29Aug19 ord=p was changed from ord=e and GREATLY expanded in report.ord.

SELECT b.report,l.postpos,COUNT(*),1 as ord FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND b.lemma=l.lemma  AND a.senrn<b.senrn GROUP BY b.report,l.postpos INTO CURSOR temp1
SELECT b.report,l.postpos,COUNT(*),2 as ord FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND b.lemma=l.lemma  AND a.senrn>b.senrn GROUP BY b.report,l.postpos INTO CURSOR temp2
', 3, 19, 8, 697);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ORD       ', N' ', N'dependent may either precede or follow headword                                                     ', NULL, 4, NULL, NULL, 694);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTHERELTYP', N'D', N'distal non-conflicting parent-child pair with coordinate parent, to change corresp.report           ', N'The purpose of otherreltyp=D is to change the distal report to a DIFFERENT report from the proximal report, probably because the distal coordinate is not licensed in the syntxsql validations to take the dependent with the proximal report. Not every SQL in syntxsql takes advantage of the distal pairs in corresp, but many do, particularly if the distal coordinate is in some construction that is defined by the distal report.
28Apr19 at this point there are a few otherreltyp=A/S but they are useless and not integrated or validated because their inclusion would be incompatible with the existing proximal and distal hierarchy because they would be ALTERNATE. There are 5 sqlnum for othereltyp=D but none for A/S.
Today I have added othereltyp=E (elliptical) for things like DO that are actual in one connection but also elliptical in another relation but one which is not distal with a coordinate.
The purpose of nondistal elliptical connection initially is to indicate that the elliptical head takes an elliptical DO dependent, which, if supplied, would have a new gntnum, but supplying elliptical dependents is against GC policy generally, but this is a kind of workaround. This otherrel will be checked by a sqlnum that checks lexemev.verbtype=t (a lexical attribute but not an occurence attribute), but it will not be included in an actual hierarchy or in chiefpd (at this point).

No otherels row ever adds or subtracts rows from corresp. Proximal rows are all added by hdptr and distal rows are added by distldep. In a way, corresp converts distal head-dependent pairs into proximal head-dependent pairs.
The purpose of the three row types in otherels.dbf
1. othereltyp=D makes the report in the distal parent-child pair in corresp have a different report from the proximal parent-child pair in corresp.dbf. This distal report will be validated by syntxsql SQL''s that use corresp. The main reason that otherels is necessary for GNTGC to function is because there is no other mechanism to get this critical distal report injected into corresp and thus into the syntxsql validation system where it needs to be. The other two purposes are interesting possibly but unvalidated and without system impact.
2. othereltyp=S proposes a new child-parent pair that is not in corresp, but could theoretically fit in corresp because it would be compatible with the existing hierarchy.
	If the implicit child is critical to licensing a construction with that implicit parent, then the child row must be duplicated and supplied elliptically in GNT.
	Required dependents cannot be accomplished by otherels. This explicit duplication of a child in GNT is rarely resorted to.
3. othereltyp=A proposes an alternate head for an existing child that could go in corresp INSTEAD of the existing gntnum-hdptr pair. It is incompatible with the existing hierarchy. The coder chooses othereltyp=S if the original and proposed parent-child pairs are simultaneously possible, but chooses othereltyp=A if they are either/or.

The semantic determinant of the choice between othereltyp=S/A.
With otherrels=D/S the child row is considered implicitly duplicated. If it were actually duplicated in GNT as a supplied ellipsis, the GNTGC proximal word hierarchy would be perserved intact, i.e. the new relation would become proximal. This is so because duplicating a child does not interfere with existing hierarchy.
In contrast otherrels=A gives one dependent two heads. It is is an alternate hierarchy INSTEAD of the current GNTGC proximal hierarchy. The child is not duplicated because duplication would destroy the meaning of the Greek. The additional/alternate dichotomy of A/DS is decided semantically, not syntactically.  The child does not have two different heads semantically. Two heads would destroy hierarchy. The child has two heads according to two incompatible interpretations. Either might be right, but they cannot both be right. Whether the choice is for otherrels=D/S or A, either option is available for any construction syntactically. The decisive factor between choosing otherrels=D/S is the semantic compatibility or incompatibility of the two options.
', 1, 10, 53, 699);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTHERELTYP', N'S', N'substitute distal parent-child pair where child is duplicated, but parent is not a coordinate (obsol', N'The purpose of otherreltyp=D is to change the distal report in corresp to a DIFFERENT report from the proximal report, probably because the distal coordinate is not licensed in the syntxsql validations to take the dependent with the proximal report. Not every SQL in syntxsql takes advantage of the distal pairs in corresp, but many do, particularly if the distal coordinate is in some construction that is defined by the distal report.
28Apr19 at this point there are a few otherreltyp=A/S but they are useless and not integrated or validated because their inclusion would be incompatible with the existing proximal and distal hierarchy because they would be ALTERNATE. There are 5 sqlnum for othereltyp=D but none for A/S.
Today I have added othereltyp=E (elliptical) for things like DO that are actual in one connection but also elliptical in another relation but one which is not distal with a coordinate.
The purpose of nondistal elliptical connection initially is to indicate that the elliptical head takes an elliptical DO dependent, which, if supplied, would have a new gntnum, but supplying elliptical dependents is against GC policy generally, but this is a kind of workaround. This otherrel will be checked by a sqlnum that checks lexemev.verbtype=t (a lexical attribute but not an occurence attribute), but it will not be included in an actual hierarchy or in chiefpd (at this point).

No otherels row ever adds or subtracts rows from corresp. Proximal rows are all added by hdptr and distal rows are added by distldep. In a way, corresp converts distal head-dependent pairs into proximal head-dependent pairs.
The purpose of the three row types in otherels.dbf
1. othereltyp=D makes the report in the distal parent-child pair in corresp have a different report from the proximal parent-child pair in corresp.dbf. This distal report will be validated by syntxsql SQL''s that use corresp. The main reason that otherels is necessary for GNTGC to function is because there is no other mechanism to get this critical distal report injected into corresp and thus into the syntxsql validation system where it needs to be. The other two purposes are interesting possibly but unvalidated and without system impact.
2. othereltyp=S proposes a new child-parent pair that is not in corresp, but could theoretically fit in corresp because it would be compatible with the existing hierarchy.
	If the implicit child is critical to licensing a construction with that implicit parent, then the child row must be duplicated and supplied elliptically in GNT.
	Required dependents cannot be accomplished by otherels. This explicit duplication of a child in GNT is rarely resorted to.
3. othereltyp=A proposes an alternate head for an existing child that could go in corresp INSTEAD of the existing gntnum-hdptr pair. It is incompatible with the existing hierarchy. The coder chooses othereltyp=S if the original and proposed parent-child pairs are simultaneously possible, but chooses othereltyp=A if they are either/or.

The semantic determinant of the choice between othereltyp=S/A.
With otherrels=D/S the child row is considered implicitly duplicated. If it were actually duplicated in GNT as a supplied ellipsis, the GNTGC proximal word hierarchy would be perserved intact, i.e. the new relation would become proximal. This is so because duplicating a child does not interfere with existing hierarchy.
In contrast otherrels=A gives one dependent two heads. It is is an alternate hierarchy INSTEAD of the current GNTGC proximal hierarchy. The child is not duplicated because duplication would destroy the meaning of the Greek. The additional/alternate dichotomy of A/DS is decided semantically, not syntactically.  The child does not have two different heads semantically. Two heads would destroy hierarchy. The child has two heads according to two incompatible interpretations. Either might be right, but they cannot both be right. Whether the choice is for otherrels=D/S or A, either option is available for any construction syntactically. The decisive factor between choosing otherrels=D/S is the semantic compatibility or incompatibility of the two options.
', 2, 4, 21, 701);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTHERELTYP', N'A', N'alternate head-child interpretaion pair that could be valid instead of the FGEGNT head choice (obsol', N'The purpose of otherreltyp=D is to change the distal report to a DIFFERENT report from the proximal report, probably because the distal coordinate is not licensed in the syntxsql validations to take the dependent with the proximal report. Not every SQL in syntxsql takes advantage of the distal pairs in corresp, but many do, particularly if the distal coordinate is in some construction that is defined by the distal report.
otherels.othereltyp=A/S are not used in constructing corresp.dbf 10Feb19
SELECT o.* FROM otherels o WHERE NOT exist (SELECT c.subgntnum FROM corresp c WHERE c.gntnum=o.gntnum AND c.subgntnum=o.subgntnum)
28Apr19 at this point there are a few otherreltyp=A/S but they are useless and not integrated or validated because their inclusion would be incompatible with the existing proximal and distal hierarchy because they would be ALTERNATE. There are 5 sqlnum for othereltyp=D but none for A/S.
Today I have added othereltyp=E (elliptical) for things like DO that are actual in one connection but also elliptical in another relation but one which is not distal with a coordinate.
The purpose of nondistal elliptical connection initially is to indicate that the elliptical head takes an elliptical DO dependent, which, if supplied, would have a new gntnum, but supplying elliptical dependents is against GC policy generally, but this is a kind of workaround. This otherrel will be checked by a sqlnum that checks lexemev.verbtype=t (a lexical attribute but not an occurence attribute), but it will not be included in an actual hierarchy or in chiefpd (at this point).

No otherels row ever adds or subtracts rows from corresp. Proximal rows are all added by hdptr and distal rows are added by distldep. In a way, corresp converts distal head-dependent pairs into proximal head-dependent pairs.
The purpose of the three row types in otherels.dbf
1. othereltyp=D makes the report in the distal parent-child pair in corresp have a different report from the proximal parent-child pair in corresp.dbf. This distal report will be validated by syntxsql SQL''s that use corresp. The main reason that otherels is necessary for GNTGC to function is because there is no other mechanism to get this critical distal report injected into corresp and thus into the syntxsql validation system where it needs to be. The other two purposes are interesting possibly but unvalidated and without system impact.
2. othereltyp=S proposes a new child-parent pair that is not in corresp, but could theoretically fit in corresp because it would be compatible with the existing hierarchy.
	If the implicit child is critical to licensing a construction with that implicit parent, then the child row must be duplicated and supplied elliptically in GNT.
	Required dependents cannot be accomplished by otherels. This explicit duplication of a child in GNT is rarely resorted to.
3. othereltyp=A proposes an alternate head for an existing child that could go in corresp INSTEAD of the existing gntnum-hdptr pair. It is incompatible with the existing hierarchy. The coder chooses othereltyp=S if the original and proposed parent-child pairs are simultaneously possible, but chooses othereltyp=A if they are either/or.

The semantic determinant of the choice between othereltyp=S/A.
With otherrels=D/S the child row is considered implicitly duplicated. If it were actually duplicated in GNT as a supplied ellipsis, the GNTGC proximal word hierarchy would be perserved intact, i.e. the new relation would become proximal. This is so because duplicating a child does not interfere with existing hierarchy.
In contrast otherrels=A gives one dependent two heads. It is is an alternate hierarchy INSTEAD of the current GNTGC proximal hierarchy. The child is not duplicated because duplication would destroy the meaning of the Greek. The additional/alternate dichotomy of A/DS is decided semantically, not syntactically.  The child does not have two different heads semantically. Two heads would destroy hierarchy. The child has two heads according to two incompatible interpretations. Either might be right, but they cannot both be right. Whether the choice is for otherrels=D/S or A, either option is available for any construction syntactically. The decisive factor between choosing otherrels=D/S is the semantic compatibility or incompatibility of the two options.
', 3, 3, 16, 698);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTHERELTYP', N'E', N'elliptical additional connection that elliptically exists between the head and a copy of dep (obsol)', N'28Apr19 at this point there are a few otherreltyp=A/S but they are useless and not integrated or validated because their inclusion would be incompatible with the existing proximal and distal hierarchy because they would be ALTERNATE. There are 5 sqlnum for othereltyp=D but none for A/S.
Today I have added othereltyp=E (elliptical) for things like DO that are actual in one connection but also elliptical in another relation but one which is not distal with a coordinate.
The purpose of nondistal elliptical connection initially is to indicate that the elliptical head takes an elliptical DO dependent, which, if supplied, would have a new gntnum, but supplying elliptical dependents is against GC policy generally, but this is a kind of workaround. This otherrel will be checked by a sqlnum that checks lexemev.verbtype=t (a lexical attribute but not an occurence attribute), but it will not be included in an actual hierarchy or in chiefpd (at this point).

Note that in the first example of otherels=E, MT13:29, the DO is in the swing position between the main verb and the subordinate verb,
	typically indicating by brachyology that it could be DO of both.', 4, 2, 11, 700);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTODIF    ', N'A', N'GC agrees with OtO                                                                                  ', NULL, 1, 1, 14, 702);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTODIF    ', N'D', N'GC syntax disagrees with OTO diagram                                                                ', NULL, 2, 6, 86, 703);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'1', N'finite                                                                                              ', N'tense-voice-mood-pers-numb', 1, 10934, 37, 708);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'2', N'infinitive                                                                                          ', N'tens-voic-mood', 2, 914, 3, 709);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'3', N'participle                                                                                          ', N'tens-voic-mood-gend-numb-case', 3, 4609, 16, 710);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'4', N'noun, adjective, generic pronoun                                                                    ', N'gend,numb,case declensional parsing order
Why does gender come before number?
Declensions naturally organize by termination into three levels subdecl,decl,mlxdecl. Normal grammar book declension is the middle level.
First, the order is gend-numb-case because basic declension (decl-subdecl) is by number-case, often independent of gender.
Obviously femine words can have second declensions that have the same terminations as the masculine ones.
And second because lexical declension (lxdecl/mlxdecl/mslxdecl) must integrate over three genders for class=JAOop. (all declensional classes except nouns).
Therefore the natural organization of declension is gend-numb-case, not numb-gend-case,
	so that each lexical declension may have three basic declensions.
The reason that many Greek grammars miss this fact is because they only do lexical declensions in a haphazard manner, e.g. as 2-1-2 or 3-1-3, not systematically.
But a thoroughgoing classification of lexical declension builds on the basic declensions (first, second, third) as presented in grammars,
	except that the basic declensions may occur in various lexical declensions in different combinations.
	

', 4, 12426, 42, 711);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'5', N'nongendered personal pronoun                                                                        ', N'numb,pers,case', 5, 43, 0, 712);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'6', N'gendered personal pronoun                                                                           ', N'gend-numb-pers-case', 6, 64, 0, 713);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSCLASS ', N'7', N'uninflected                                                                                         ', NULL, 7, 553, 2, 714);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSED    ', N'I', N'parsed                                                                                              ', NULL, 1, 3, 50, 715);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PARSED    ', N'U', N'unparsed                                                                                            ', NULL, 2, 3, 50, 716);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERCMPLREQ', N'N', N'the construction may occur in an uncompleted period                                                 ', NULL, 1, 26, 25, 723);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERCMPLREQ', N'C', N'the construction must occur in a completed period                                                   ', NULL, 2, 78, 75, 722);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERS      ', N'1', N'first person EGW/EMEIS                                                                              ', NULL, 1, 5753, 18, 724);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERS      ', N'2', N'second person SU/UMEIS                                                                              ', NULL, 2, 6557, 21, 725);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERS      ', N'3', N'third person AUTOS/AUTOI                                                                            ', NULL, 3, 18801, 60, 726);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERSP     ', N'P', N'personal                                                                                            ', NULL, 1, 2, 14, 728);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PERSP     ', N'I', N'impersonal                                                                                          ', NULL, 2, 12, 86, 727);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PKAIGRPTYP', N'E', N'potential coordinate construction with all explicit conjuncts in kaigrp.dbf                         ', NULL, 1, 2002, 54, 729);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PKAIGRPTYP', N'I', N'potential coordinate construction with all implicit conjuncts                                       ', NULL, 2, 1425, 38, 730);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PKAIGRPTYP', N'M', N'potential coordinate construction with mixed implicit and explicit conjuncts                        ', NULL, 3, 281, 8, 731);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PNSPRON   ', N'Y', N'yes, predicate nominative must be generic pronominal                                                ', NULL, 1, 6, 30, 733);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PNSPRON   ', N'N', N'no, predicate nominative must not be generic pronominal                                             ', NULL, 2, 14, 70, 732);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PNSSUBJ   ', N'Y', N'yes, this pnsjust requires a subject                                                                ', N'see syntxsql=1477,1478', 1, 10, 50, 736);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PNSSUBJ   ', N'N', N'no, this pnsjust must not have a subject                                                            ', N'see syntxsql=1477,1478', 2, 4, 20, 735);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PNSSUBJ   ', N'B', N'some words with this pnsjust have a subject and some do not                                         ', NULL, 3, 6, 30, 734);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPART     ', N'1', N'present and imperfect tenses                                                                        ', NULL, 1, 7238, 44, 737);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPART     ', N'2', N'future active and middle                                                                            ', NULL, 2, 952, 6, 738);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPART     ', N'3', N'aorist active and middle                                                                            ', NULL, 3, 5037, 31, 739);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPART     ', N'4', N'perfect and pluperfect active                                                                       ', NULL, 4, 577, 4, 740);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPART     ', N'5', N'perfect and pluperfect middle/passive                                                               ', NULL, 5, 961, 6, 741);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPART     ', N'6', N'future and aorist passive                                                                           ', NULL, 6, 1692, 10, 742);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPLEMML   ', N'L', N'this inflection is a lemma for ppsublexeme                                                          ', NULL, 1, 4701, 100, 743);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PPSLEMML  ', N'L', N'this inflection is a lemma for ppsmpl                                                               ', NULL, 1, 2465, 100, 744);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PREPPRFX  ', N'p', N'preposition dependent of a simplex verb that has a compound with that prepositional prefix (parallel', N'This as-if construction prepprfx=p is like prepprfx=P could be written if those prepositions were not redundant
sele b.prepprfx,a.lemma,b.report,b.lemma,b.gntnum,m.lemma from gnt a inner join gnt b on a.gntnum=b.hdptr and b.class=''P'' and a.lxclass=''V''  and b.acfpair=''BV'' INNER JOIN lexeme l ON a.lemma=l.lemma and EMPTY(l.lxprefix) left outer JOIN lexeme m ON a.sslemma=m.sslemma and b.lemma=m.lxprefix where not ISNULL(m.lemma) into cursor temp4
see sqlnum=2156 for the enforcement constraint (there is no weeding constraint)
This simplex construction has no overlap or pecking order with the other 5 prepositional prefix constructions because it is the only simplex one.

sele b.prepprfx,a.lemma,b.report,b.lemma,b.gntnum,m.lemma from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.class=''P'' and a.lxclass=''V''  and b.acfpair=''BV'' ;
	INNER JOIN lexeme l ON a.lemma=l.lemma and EMPTY(l.lxprefix) ;
	left outer JOIN lexeme m ON a.sslemma=m.sslemma and b.lemma=m.lxprefix ;
	where not ISNULL(m.lemma) into cursor temp4
', 1, 556, 54, 750);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PREPPRFX  ', N'C', N'genitive/dative case of object of a verb matches case governed by prepositional prefix of the verb  ', N'The case of the verb prepositional prefix governs the genitive or dative case of the object (dative, genitive accusative or indirect) of the verb
	(dependent is always acfpair=OV) according to the lemgov_opcase.
Genitive usually follows genitive verbtype, but dative is often merely indirect object and may be coincidence, not case alignment.
Prepprfx=Dd take preference over prepprfx=C.
The case is governed by the preposition, not by the verbtype, intuative as that might seem.

This phenomenon is interesting. It is as if the prepositional preposition of the verb had a long arm and reached right through the verb to its object and appropriated it as its own OP, as if its preposition were elliptical or optional. It never occurs with the adverbial prepositions. It shows that the prepositional morpheme and lexeme are interchangeable construction options.
In these instances the verb type=D/G also matches the casee of the object and the case governed by the prefix preposition. It is a tripple alignment.
The double accusative also occasionally occurs, but since accusative DO is so common, that double (tripple) alignment appears randon, since it also often does not occur.

Original autopopulation routine for this prepositional prefix construction (see codes for 
sele distinct b.prepprfx,b.gntnum,p.sprep,b.ntword,b.case,l.caseder,b.grel,b.report,a.lxclass,a.lemma from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.caseder$''GD'' and b.acfpair=''OV'' and not b.prepprfx$''Dd'';
	INNER  JOIN lexeme p ON a.lemma=p.lemma and a.lexart=p.lexart ;
	INNER JOIN lemgov_opcase l ON l.lemma=p.sprep and l.caseder=b.caseder and l.caseder+l.lemma<>''DPROS ''into cursor temp1
INDEX on gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp1
BROWSE LAST FOR prepprfx<>''C'' AND temp1.gntnum>0
This construction code gnt.prepprfx is maintained by sqlnum=2147', 2, 280, 27, 745);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PREPPRFX  ', N'D', N'double prepositional prefix of head and dependent                                                   ', N'17Feb21 original autopopulation routine of double prepositional prefix (gnt.prepprfx=''D'') where the object is not in the case governed by the prefix preposition of the head.
gnt.prepprfx D/d are both double prepositional prefix but differ in that in construction d is also construction C where the dependent takes the case governed by the head prefix preposition
prepprfx=D takes preference over C and prepprfx=d takes preference over D.

*SELECT b.* FROM gnt a,gnt b,lexeme l,lexeme m WHERE a.gntnum=b.hdptr AND a.uk1lex=l.uk1lex;
	AND b.uk1lex=m.uk1lex AND m.sprep>'' ''AND l.sprep=m.sprep into cursor temp1
*index on gntnum tag id
*sele gnt
*set rela to gntnum into temp1
*REPLACE prepprfx WITH ''d'' FOR temp1.gntnum>0 AND prepprfx=''C''
*REPLACE prepprfx WITH ''D'' FOR temp1.gntnum>0 AND prepprfx='' ''
*SELECT b.* FROM gnt a,gnt b,lexeme l,lexeme m WHERE a.gntnum=b.hdptr AND a.uk1lex=l.uk1lex;
	AND b.uk1lex=m.uk1lex AND m.sprep>'' ''AND l.sprep=m.sprep into cursor temp1

maintenance is performed in sqlnum=2145

SELECT b.prepprfx,a.class as aclass,a.lemma as alemma,b.caseder,b.case,ll.caseder,b.* FROM gnt a;
	INNER JOIN gnt b ON a.gntnum=b.hdptr INNER JOIN lexeme l ON a.uk1lex=l.uk1lex;
	INNER JOIN lexeme m ON b.uk1lex=m.uk1lex AND m.sprep>'' '' AND l.sprep=m.sprep LEFT OUTER JOIN lemgov_opcase ll ON  ;
	ll.lemma=l.sprep and ll.caseder=b.case AND ll.caseder+ll.lemma<>''DPROS '' WHERE ISNULL(ll.caseder) into cursor temp1
*84
index on gntnum tag id
sele gnt
set rela to gntnum into temp1
REPLACE prepprfx WITH ''d'' FOR temp1.gntnum>0 AND prepprfx=''C''
', 3, 84, NULL, 746);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PREPPRFX  ', N'P', N'prepositional pprefix same as preposition dependent                                                 ', N'17Feb21 autopopulation routine
This prepositional prefix construction differs from the other 4 in that the dependent is the matching preosition, not a word with the prefix.
All 5 constructions have a prepositional prefix on the head.

SELECT b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND a.uk1lex=l.uk1lex AND l.sprep>'' '' AND b.class=''P'';
	AND l.sprep>'' ''AND b.lemma=l.sprep into cursor temp1
SELECT b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum=b.hdptr AND a.uk1lex=l.uk1lex AND l.sprep>'' '' AND b.class=''P'';
	AND l.sprep>'' ''AND b.lemma=l.sprep into cursor temp1
INDEX on gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE ALL prepprfx WITH ''P'' FOR temp1.gntnum>0

see colnam.comment under colnam=PREPPRFX
The maintenance for this construction is sqlnum=1310
', 4, 175, 17, 747);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PREPPRFX  ', N'c', N'genitive ablative dependent of a verb with a prefix preposition governing genitive (c is subset of C', N'Like prepprfx=C, prepref=c always has a prepositional prefix verb head and the preposition governs the a genitive dependent according to lemgov_opcase,
	but the acfair of the dependent is adverbial BV instead of an object. Clearly distinguished from the other 4 prepositional prefix constructions.


see sqlnum=2146 for the enforcement constraint

17Feb21 autopopulate routine 
sele b.prepprfx,b.gntnum,p.sprep from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.caseder$''G'' and b.report$''ABLAT,GCMPV'' ;
	INNER  JOIN lexeme p ON a.lemma=p.lemma and a.lexart=p.lexart ;
	INNER JOIN lemgov_opcase l ON l.lemma=p.sprep and l.caseder=b.caseder into cursor temp1
*19 
sele distinct b.prepprfx,b.gntnum,p.sprep from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.caseder$''G'' and b.report$''ABLAT,GCMPV'' ;
	INNER  JOIN lexeme p ON a.lemma=p.lemma and a.lexart=p.lexart ;
	INNER JOIN lemgov_opcase l ON l.lemma=p.sprep and l.caseder=b.caseder into cursor temp1
*17
INDEX on gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp1
REPLACE prepprfx WITH ''c'' FOR temp1.gntnum>0

Note that while prepprfx=C is for all objects, prepprfx ignores most agreeing adverbial declensionals and only accepts the ablative reports ABLAT and GCMPV.
Prefprprfx is posted on the genitive dependent.
The validation maintenance for this construction is syntnum=2146

The restriction scope of this construction to the 2 genitive reports is arbitrary  and could easily be expanded to all acfair=BV (and probably should)
Or at least it could be extended to those declensional objects whose real case matches the lemgov_opcase.
Or at least it could be extended to those reports that have no conflicting prepprfx AGNTD,MEANS,GNABS,NBVG
sele a.lxclass,a.ntword,b.ntword,b.acfpair,b.prepprfx,b.gntnum,p.sprep,b.grel,b.report,b.case,b.caseder,l.caseder,b.class from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.caseder$''DG'' and b.acfpair=''BV'' ;
	INNER  JOIN lexeme p ON a.lemma=p.lemma and a.lexart=p.lexart ;
	INNER JOIN lemgov_opcase l ON l.lemma=p.sprep and l.caseder=b.caseder order by b.grel,b.report into cursor temp1
*184 but 40 of them are prepprfx= DdC already.


sele a.lxclass,a.ntword,b.ntword,b.acfpair,b.prepprfx,b.gntnum,p.sprep,b.grel,b.report,b.case,b.caseder,l.caseder,b.class from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.caseder$''DG'' and b.acfpair=''BV'' and b.report$''ABLAT,AGNTD,GCMPV,MEANS,MANNR,LOCGO'' and b.case=b.caseder;
	INNER  JOIN lexeme p ON a.lemma=p.lemma and a.lexart=p.lexart ;
	INNER JOIN lemgov_opcase l ON l.lemma=p.sprep and l.caseder=b.caseder order by b.grel,b.report into cursor temp1
*43
*7Jan22 the construction was expanded to include the reports above
sele a.lxclass,a.ntword,b.ntword,b.acfpair,b.prepprfx,b.gntnum,p.sprep,b.grel,b.report,b.case,b.caseder,l.caseder,b.class from gnt a ;
	inner join gnt b on a.gntnum=b.hdptr and b.caseder$''DG'' and b.acfpair=''BV'' and b.report$''ABLAT,AGNTD,GCMPV,MEANS,MANNR,LOCGO'' and b.case=b.caseder;
	INNER  JOIN lexeme p ON a.lemma=p.lemma and a.lexart=p.lexart ;
	INNER JOIN lemgov_opcase l ON l.lemma=p.sprep and l.caseder=b.caseder order by b.grel,b.report into cursor temp1
', 5, 17, 2, 748);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PREPPRFX  ', N'd', N'double prepositional prefix of head and dependent. also case match of object and construction c     ', N'SELECT COUNT(*),a.lxclass,b.prepprfx,b.acfpair,b.grel FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.prepprfx>'' '' GROUP BY b.prepprfx,b.acfpair,b.grel,a.lxclass
prepprfx=d is like D in having the same prepprfx on both the head and dependent but like C and unlike D the head governs the dependent case.


Prepositional prefix same as dependent preposition	P
Prepositional prefix same as dependent prefix			Dd
Prepositional prefix of verb governs dependent case	C(OV) c(BV) D(SV,OV,RV,Js,Zs,BV) d(OV,Zs,BV)

C MT12:10 INA KATJGORJSWSIN AUTOU so they could accuse him (any verbtype=g/G with a prepositional prfix governing genitive
	The object is coded There is only one prepositional prefix but both the verb and the preposition govern the case of the object.
D MK 7:13 Tj PAREDOSj j PAREDETE to the tradition which you were handed down. Simple double preposiitonal prefix 
	where the dependent lacks the case governed by the case governed  by the head prefix preposition (not a cross between D and C)
d MT 13:23 PARABOLJN PAREQJKEN coded on the dpendent. The prepprfx=d word is object of the double preposition construction and in the cased governed by the head.
d HB11:33 EPETUCON   EPAGGELIWN  they gained the promises: double prepositional prefix and prepositional prefix governing the case of the object. 
	(both constructions prepprfx=C and D)

*Maintenance validation for newly coded sentences.
sqlnum=2145 is the validation for both prefprfx=Dd (double prepositional prefix)

Original autopopulation routine
*SELECT b.prepprfx,a.class as aclass,a.lemma as alemma,b.caseder,b.case,ll.caseder,b.* FROM gnt a;
	INNER JOIN gnt b ON a.gntnum=b.hdptr INNER JOIN lexeme l ON a.uk1lex=l.uk1lex;
	INNER JOIN lexeme m ON b.uk1lex=m.uk1lex LEFT OUTER JOIN lemgov_opcase ll ON m.sprep>'' '' AND l.sprep=m.sprep ;
	AND ll.lemma=l.sprep and ll.caseder=b.caseder WHERE NOT ISNULL(ll.caseder) into cursor temp2
SELECT b.prepprfx,a.class as aclass,a.lemma as alemma,b.caseder,b.case,ll.caseder,b.* FROM gnt a;
	INNER JOIN gnt b ON a.gntnum=b.hdptr INNER JOIN lexeme l ON a.uk1lex=l.uk1lex;
	INNER JOIN lexeme m ON b.uk1lex=m.uk1lex LEFT OUTER JOIN lemgov_opcase ll ON m.sprep>'' '' AND l.sprep=m.sprep ;
	AND ll.lemma=l.sprep and ll.caseder=b.case AND ll.caseder+ll.lemma<>''DPROS '' WHERE NOT ISNULL(ll.caseder) into cursor temp2
INDEX on gntnum TAG id
SELECT gnt
SET RELATION TO gntnum INTO temp2
REPLACE prepprfx WITH ''d'' FOR temp2.gntnum>0
SELECT prepprfx,hclass,class,COUNT(*) FROM gnt WHERE prepprfx>'' '' GROUP BY prepprfx,hclass,class


SELECT prepprfx,hclass,class,COUNT(*) FROM gnt WHERE prefprfx>'' '' GROUP BY prepprfx,hclass,class
SELECT prepprfx,COUNT(*) FROM gnt WHERE prepprfx>'' '' GROUP BY prepprfx
', 6, 13, NULL, 749);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'1', N'primary program                                                                                     ', NULL, 1, 2, 1, 751);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'2', N'secondary program                                                                                   ', NULL, 2, 4, 3, 752);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'A', N'autopopulate                                                                                        ', NULL, 3, 8, 6, 753);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'C', N'syntax coding                                                                                       ', NULL, 4, 3, 2, 754);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'H', N'holding program from which to copy command-line sql or prg sets                                     ', NULL, 5, 1, 1, 755);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'I', N'incomplete under development                                                                        ', NULL, 6, 3, 2, 756);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'L', N'lexical (subset of morphological)                                                                   ', NULL, 7, 2, 1, 757);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'M', N'morphological                                                                                       ', NULL, 8, 3, 2, 758);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'N', N'normalization utilities                                                                             ', NULL, 9, 9, 6, 759);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'O', N'obsolete                                                                                            ', NULL, 10, 2, 1, 760);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'S', N'subroutine                                                                                          ', NULL, 11, 1, 1, 761);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'T', N'TOC and user interface and construction (const)                                                     ', NULL, 12, 21, 15, 762);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'U', N'utility                                                                                             ', NULL, 13, 77, 54, 763);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'X', N'syntxsql related programs                                                                           ', NULL, 14, 2, 1, 764);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRGTYP    ', N'Y', N'system                                                                                              ', NULL, 15, 4, 3, 765);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV    ', N'G', N'gen-dat primitive                                                                                   ', NULL, 1, NULL, NULL, 767);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV    ', N'N', N'nom-acc-voc primitive                                                                               ', NULL, 2, NULL, NULL, 768);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV    ', N' ', N'non-primitive                                                                                       ', NULL, 3, NULL, NULL, 766);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV2   ', N'G', N'inflections in this accent rule are gen-dat primative inflections                                   ', NULL, 1, NULL, NULL, 770);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV2   ', N'X', N'inflections in this accent rule are nom-acc-voc primative or non-primative                          ', NULL, 2, NULL, NULL, 772);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV2   ', N'N', N'inflections in this accent rule are nom-acc-voc primative                                           ', NULL, 3, NULL, NULL, 771);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRMITV2   ', N' ', N'inflections in this accent rule contain no primative inflections                                    ', NULL, 4, NULL, NULL, 769);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONADJ   ', N'v', N'passive verbal                                                                                      ', NULL, 1, 131, 66, 777);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONADJ   ', N'n', N'numbers                                                                                             ', NULL, 2, 40, 20, 773);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONADJ   ', N'o', N'ordinal                                                                                             ', NULL, 3, 13, 7, 774);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONADJ   ', N'q', N'quantifiers (PAS,                                                                                   ', NULL, 4, 10, 5, 776);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONADJ   ', N'p', N'personal adjectives (EMOS,IDIOS)                                                                    ', NULL, 5, 5, 3, 775);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONOMINAL', N'O', N'pronominal category                                                                                 ', NULL, 1, 3, 100, 778);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'P', N'personal pronoun                                                                                    ', NULL, 1, 5, 16, 783);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'X', N'reflexive pronoun                                                                                   ', NULL, 2, 3, 10, 788);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'L', N'reciprocal pronoun                                                                                  ', NULL, 3, 1, 3, 782);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'S', N'intensive pronoun (same/itself/identity)                                                            ', N'Normally reflexive pronouns refer to substantival uses "he hid himself".
However this reflexive AUTOS as "himself" is always attributive "God himself did it".
I
', 4, 1, 3, 786);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'D', N'demonstrative pronoun                                                                               ', NULL, 5, 6, 19, 780);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'R', N'relative pronoun                                                                                    ', NULL, 6, 2, 6, 785);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'C', N'correlative pronoun                                                                                 ', NULL, 7, 3, 10, 779);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'Q', N'interrogative pronoun                                                                               ', NULL, 8, 5, 16, 784);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'I', N'indefinite pronoun/article                                                                          ', NULL, 9, 1, 3, 781);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP   ', N'T', N'quantitative pronoun                                                                                ', NULL, 10, 4, 13, 787);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'P', N'personal                                                                                            ', NULL, 1, 11085, 67, 793);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'X', N'reflexive                                                                                           ', NULL, 2, 412, 2, 795);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'D', N'demonstrative                                                                                       ', NULL, 3, 1294, 8, 791);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'R', N'relative                                                                                            ', NULL, 4, 1513, 9, 794);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'I', N'indefinite                                                                                          ', NULL, 5, 1095, 7, 792);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'C', N'correlative                                                                                         ', NULL, 6, 129, 1, 790);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP1  ', N'A', N'adjectival                                                                                          ', NULL, 7, 1084, 7, 789);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'1', N'first person                                                                                        ', NULL, 1, 2721, 16, 796);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'2', N'second person                                                                                       ', NULL, 2, 3006, 18, 797);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'3', N'third person                                                                                        ', NULL, 3, 5476, 33, 798);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'C', N'reciprocal                                                                                          ', NULL, 4, 100, 1, 799);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'D', N'demonstrative                                                                                       ', NULL, 5, 786, 5, 800);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'E', N'substantival demonstrative                                                                          ', NULL, 6, 1294, 8, 801);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'F', N'indefinite TIS                                                                                      ', NULL, 7, 543, 3, 802);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'G', N'interrogative                                                                                       ', NULL, 8, 620, 4, 803);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'I', N'intensive                                                                                           ', NULL, 9, 379, 2, 804);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PRONTYP2  ', N'R', N'relative                                                                                            ', NULL, 10, 1687, 10, 805);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PROX      ', N'1', N'proximal                                                                                            ', NULL, 1, 48944, 98, 806);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PROX      ', N'2', N'distal with shardinf=1 (distal dependent of all the conjuncts of the coordinate module)             ', NULL, 2, 1015, 2, 807);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PROX      ', N'3', N'distal with shardinf>1 (distal dependent of a subset of the coordinate module conjuncts)            ', NULL, 3, 140, 0, 808);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'c', N'contract present stem                                                                               ', NULL, 1, 4905, 30, 819);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'W', N'present stem is W                                                                                   ', NULL, 2, 4569, 28, 818);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'i', N'iota reduplicated present stem in W                                                                 ', NULL, 3, 392, 2, 820);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'C', N'capped present stem                                                                                 ', NULL, 4, 2059, 13, 810);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'L', N'liquid L present stem with doubled LL                                                               ', NULL, 5, 451, 3, 812);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'l', N'exceptional short undoubled liqued EL present stem                                                  ', NULL, 6, 42, 0, 821);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'N', N'present single-N stem with short vowel                                                              ', NULL, 7, 416, 3, 814);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'n', N'lengthened AIN present                                                                              ', NULL, 8, 219, 1, 822);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'R', N'present single-R stem with short vowel                                                              ', NULL, 9, 43, 0, 815);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'r', N'lengthened AIR/EIR present                                                                          ', NULL, 10, 265, 2, 823);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'x', N'present stem<>aorist stem                                                                           ', NULL, 11, 755, 5, 824);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'S', N'suppletive (present stem root<>aorist root)                                                         ', NULL, 12, 1053, 6, 816);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'M', N'MI verb                                                                                             ', NULL, 13, 1001, 6, 813);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'U', N'present is NUMI/LLUMI                                                                               ', NULL, 14, 224, 1, 817);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'4', N'perfect ssmpl with no present ppart1                                                                ', NULL, 15, 58, 0, 809);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM1    ', N'H', N'Hebrew/Aramaic transliterated verb                                                                  ', NULL, 16, 5, 0, 811);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'0', N'no aorist                                                                                           ', NULL, 1, 2, 5, 825);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'2', N'second aorist (all thematic) none sigmatic except EPESON                                            ', NULL, 2, 7, 18, 826);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'3', N'third aorist                                                                                        ', NULL, 3, 2, 5, 827);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'4', N'perfect verb with no present, no aorist                                                             ', NULL, 4, 1, 3, 828);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'D', N'direct first aorist (not liquid, nonsigmatic first aorist, athematic in alpha)                      ', NULL, 5, 3, 8, 829);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'H', N'Hebrew/Aramaic transliterated verb                                                                  ', NULL, 6, 1, 3, 830);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'L', N'liquid aorist L (short vowel, nonsigmatic first aorist, athematic in alpha)                         ', NULL, 7, 1, 3, 831);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'N', N'liquid aorist N (short vowel, nonsigmatic first aorist, athematic in alpha)                         ', NULL, 8, 3, 8, 832);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'R', N'liquid aorist R (short vowel, nonsigmatic first aorist, athematic in alpha)                         ', NULL, 9, 2, 5, 833);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'l', N'liquid aorist EL (lengthened to EILA, nonsigmatic first aorist, athematic alpha                     ', NULL, 10, 2, 5, 834);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'n', N'liquid aorist EN (lengthened to EINA, nonsigmatic first aorist, athematic alpha                     ', NULL, 11, 3, 8, 835);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N'r', N'liquid aorist ER (lengthened to EIRA, nonsigmatic first aorist, athematic alpha                     ', NULL, 12, 2, 5, 836);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N's', N'sigmatic first aorist                                                                               ', NULL, 13, 10, 25, 837);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PSTEM3    ', N't', N'sigmatic second aorist (EPESON)                                                                     ', NULL, 14, 1, 3, 838);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PTCLEMML  ', N'L', N'this inflection is a lemma for ptcsublexeme                                                         ', NULL, 1, 2017, 100, 839);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PTCSLEMML ', N'L', N'this inflection is a lemma for ptcsmpl                                                              ', NULL, 1, 1213, 100, 840);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'1', N'interrog struc identified by proximal interrog marker but not by qmark                              ', NULL, 1, 60, 16, 841);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'2', N'interrog struc identified by proximal interrog marker and by unshared qmark                         ', NULL, 2, 221, 59, 842);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'3', N'interrog struc identified by proximal interrog marker and by shared qmark                           ', NULL, 3, 2, 1, 843);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'4', N'interrog struct identified by unshared internal qmark but not by interrog word                      ', NULL, 4, 73, 19, 844);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'5', N'interrog struc identified by distal interrog marker but not by qmark                                ', NULL, 5, 5, 1, 845);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'6', N'interrog struc identified by question mark on conjunct sibling                                      ', NULL, 6, 14, 4, 846);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QDERIVMETH', N'7', N'interrog struc (parenthetic) identified by the interrog struc of matrix verb                        ', NULL, 7, 1, 0, 847);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QNOT      ', N'1', N'a non-discourse member of a level-1 discourse structure headed by quot1                             ', NULL, 1, 32, 63, 848);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QNOT      ', N'2', N'a non-discourse member of a level-2 discourse structure headed by quot2                             ', NULL, 2, 19, 37, 849);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QTYP      ', N't', N'words in angle brackets <> (t)                                                                      ', N'The differences for the values of QTYP is not known to me.', 1, 81, 79, 853);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QTYP      ', N'y', N'words in angle brackets <> (y)                                                                      ', NULL, 2, 17, 17, 854);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QTYP      ', N'n', N'words in angle brackets <> (n)                                                                      ', NULL, 3, 2, 2, 852);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QTYP      ', N'?', N'words in angle brackets <> (?)                                                                      ', NULL, 4, 1, 1, 850);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'QTYP      ', N'd', N'words in angle brackets <> (d)                                                                      ', NULL, 5, 1, 1, 851);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RDISCOURS ', N'c', N'discours=d if claustyp=M.  discours=i if claustyp=S/R/Q. discours=blank if claustyp=blank           ', N'see sqlnum=1104 ', 1, 14, 41, 857);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RDISCOURS ', N'D', N'discours=d for claustyp=R/blank, i if claustyp=S unless ipers>'' ''                                   ', NULL, 2, 10, 29, 855);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RDISCOURS ', N'I', N'rdiscours=i discours=I                                                                              ', NULL, 3, 10, 29, 856);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REALGAP   ', N'R', N'real gap                                                                                            ', NULL, 1, 14, 78, 859);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REALGAP   ', N'N', N'not a real gap (apparent gap, generated by the syntax hierarchy system/policies)                    ', NULL, 2, 4, 22, 858);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'C', N'consonental perfect epsilon reduplication                                                           ', NULL, 1, 827, 44, 870);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'I', N'Iora reduplication on present stem                                                                  ', NULL, 2, 280, 15, 873);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'D', N'double consonnental perfect epsilon reduplication                                                   ', NULL, 3, 250, 13, 871);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'V', N'AEO vowel lengthening perfect epsilon reduplication                                                 ', NULL, 4, 225, 12, 877);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'A', N'Attic reduplication                                                                                 ', NULL, 5, 133, 7, 869);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'F', N'EI perfect epsilon rediplication with possible digamma                                              ', NULL, 6, 83, 4, 872);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'L', N'long vowerl non-changing perfect epsilon reduplication                                              ', NULL, 7, 47, 2, 874);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'N', N'non changing perfect epsilon reduplication                                                          ', NULL, 8, 40, 2, 875);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REDUPLIC  ', N'R', N'ERR perfect epsilon reduplication for R                                                             ', NULL, 9, 9, 0, 876);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REFADVSW  ', N'1', N'yes, this adverbial report/lexeme requires gnt.refadv>0                                             ', N'The reports all have dfunc=B.
The lexemes in gnt only need refadv>0 if dfunc=B.', 1, 19, 5, 879);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REFADVSW  ', N'2', N'this adverbial report has gnt.refadv>0 if and only if licensed by lexeme.refadvsw=1                 ', N'report.refadvsw=2 means that that this gnt.report must have refadv>0 if lexeme.refadvsw=1 and may have gnt.refadv>0 if lexeme.refadvsw=2 and must have gnt.refadv=0 if lexeme.refadvsw=0
lexeme.refadvsw=2 means that this occurrence must have refadv>0 if report.refadvsw=1 and may have gnt.refadv if report.refadvsw=2 and must have gnt.refadv=0 if report.refacfsw=0.

So r.refadvsw-l.refadvsw patterns 10,01,11,12,21 are required gnt.refadv>0, but patterns 22 are optional, and patterns 00,02,20 are required gnt.refadvsw=0.
These requirements for refadv are fully enforced by sqlnum=508 and 1077


SELECT a.gntnum,a.refadv>0 as refadv,r.refadvsw as rref,l.refadvsw as lref,a.report,a.lemma,periodcmpl FROM gnt a,report r,lexeme l WHERE a.report=r.report AND a.lemma=l.lemma AND a.lexart=l.lexart INTO CURSOR temp1
BROWSE last
SELECT periodcmpl,refadv,rref,lref,count(*),MIN(gntnum),MAX(gntnum) FROM temp1 GROUP BY periodcmpl,refadv,rref,lref INTO CURSOR temp2
', 2, 13, 3, 880);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REFADVSW  ', N'0', N'no, this adverbial report/lexeme requires gnt.refadv=0                                              ', NULL, 3, 383, 92, 878);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REQCNST   ', N'R', N'when this report occurs in gnt.dbf, it must also have a row in cnstpart5.dbf                        ', N'*column added 30sep2011
', 1, 76, 18, 882);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'REQCNST   ', N'N', N'this report does not require a construction in cnstpart.dbf for every occurrence in gnt.dbf         ', NULL, 2, 339, 82, 881);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RESOLVED  ', N'y', N'yes, resolved (blank are probably also resolved)                                                    ', NULL, 1, 13, 45, 884);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RESOLVED  ', N'n', N'no, not yet resolved                                                                                ', NULL, 2, 11, 38, 883);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RL        ', N'R', N'report.rl=R/B: all report in gnt with this report are licenced by lemma+report+semfunc in lemrepsem ', N'R means that every lemma-semfunc with this report in gnt must occur in lemrepsem to licence it.
H means that every a.lemma-b.semfunc with this b.report in gnt a-gnt b must occur in hlemrepsem to licence it.
B = R & H, requireing every b.lemma-b.semfunc with this b.report to be in lemrepsem
			and requiring every a.lemma-b.semfunmc with this b.report to be in hlemrepsem
', 1, 138, 57, 887);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RL        ', N'H', N'report.rl=H/B: all gnt.report with this report licensed by head lemma+report+semfunc in hlemrepsem  ', N'R means that every lemma-semfunc with this report in gnt must occur in lemrepsem to licence it.
H means that every a.lemma-b.semfunc with this b.report in gnt a-gnt b must occur in hlemrepsem to licence it.
B = R & H, requireing every b.lemma-b.semfunc with this b.report to be in lemrepsem
			and requiring every a.lemma-b.semfunmc with this b.report to be in hlemrepsem
', 2, 96, 40, 886);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RL        ', N'B', N'report.lr=B: report+semfunc+lemma in lemrepsem. report+semfunc+head lemma in hlemrepsem             ', N'R means that every lemma-semfunc with this report in gnt must occur in lemrepsem to licence it.
H means that every a.lemma-b.semfunc with this b.report in gnt a-gnt b must occur in hlemrepsem to licence it.
B = R & H, requireing every b.lemma-b.semfunc with this b.report to be in lemrepsem
			and requiring every a.lemma-b.semfunmc with this b.report to be in hlemrepsem
', 3, 9, 4, 885);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SARTIC    ', N'Y', N'head is strongly articular (art=A2)                                                                 ', NULL, 1, 57, 40, 890);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SARTIC    ', N'N', N'head is strongly anarthrous (art=3/blank)                                                           ', NULL, 2, 86, 60, 889);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SARTIC    ', N' ', N'head may be either articular or anarthrous (or could not be articular)                              ', NULL, 3, NULL, NULL, 888);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SARTICP   ', N'Y', N'the head of this report must be proximately articular (artp=A)                                      ', NULL, 1, 49, 34, 893);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SARTICP   ', N'N', N'the head of this report must be proximately anarthrous (artp=blank)                                 ', NULL, 2, 94, 66, 892);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SARTICP   ', N' ', N'the head of this report may be articular or anarthrous                                              ', NULL, 3, NULL, NULL, 891);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCONJUNCT ', N' ', N'this report may or may not have a conjunct as its headword                                          ', NULL, 1, NULL, NULL, 894);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCONJUNCT ', N'N', N'this report must not have a conjunct as its headword                                                ', NULL, 2, 72, 75, 895);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCONJUNCT ', N'Y', N'this report must have a conjunct as its headword                                                    ', NULL, 3, 24, 25, 896);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCTRTYP   ', N'h', N'head sector of a structure with or without gaps or interruptions                                    ', N'sctrtyp used to include 
sctrtyp=u head sector in an ungapped structure (which may however have a postpositive and detachment)       
sctrtyp=s (postpositive) separator in a structure without gaps       
but these were removed from codes 15Nov13 after the zones were removed and the gap system was simplified.
', 1, 159206, 94, 899);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCTRTYP   ', N'd', N'structure detachment (sector detached from structure head by a gap or postpositive interrupter)     ', NULL, 2, 7270, 4, 897);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCTRTYP   ', N'g', N'structure gap(nonpostpositive interrupters=nonmember between the first and last word of the structur', NULL, 3, 2110, 1, 898);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SCTRTYP   ', N'p', N'postpositive interrupter only (max 2 per sector)                                                    ', NULL, 4, 614, 0, 900);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SECAUG    ', N'2', N'second augmentation for this lxproto-ppart and an irregular (secondary) augmentation method         ', NULL, 1, 20, 71, 901);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SECAUG    ', N'9', N'second augmentation for this lxproto-ppart but not an irregular (secondary) augmentation method     ', NULL, 2, 8, 29, 902);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SECRET    ', N'Y', N'yes, the identification of the head in the relation by the source is secret                         ', NULL, 1, 1, 7, 904);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SECRET    ', N'N', N'no, the identification of the head in the relation by the source is not secret                      ', NULL, 2, 13, 93, 903);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N's', N'substitute the (original) source for (in stead of) the repetion -- state 1-5                        ', NULL, 1, 15, 63, 912);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'c', N'conditional supply of the subject, if it is elliptical=implicit, or not if the subject is explicit. ', NULL, 2, 4, 17, 907);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'i', N'indefinite (no substitution) stage 0                                                                ', NULL, 3, 3, 13, 909);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'v', N'vague (interpretitive) qualification                                                                ', NULL, 4, NULL, NULL, 913);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'0', N'this is a specific original individual. not a reference.  (gntnum=srcptr)                           ', NULL, 5, 2, 8, 905);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'p', N'partitive pronoun/adjective is self referenced (adj or gen) by its own explicit dependent. (no subst', NULL, 6, NULL, NULL, 910);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'q', N'referenced by its own dependent                                                                     ', NULL, 7, NULL, NULL, 911);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'P', N'elliptical partitive (no substitution), elliptical version of p]                                    ', NULL, 8, NULL, NULL, 906);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEP       ', N'e', N'elliptical: add "source" (as headword) to the substantive adjective (no substitution). word borrowin', NULL, 9, NULL, NULL, 908);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEQG      ', N'G', N'yes, this gc2.seq (alternate) is used by gnt.seq                                                    ', NULL, 1, 156519, 99, 914);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEQG      ', N'N', N'no, this gc2.seq (alternate) is NOT used by gnt.seq                                                 ', NULL, 2, 1962, 1, 915);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEQI      ', N'I', N'yes, this gc2.seq (alternate) is used by inst.seq2                                                  ', NULL, 1, 137998, 87, 916);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SEQI      ', N'N', N'no, this gc2.seq (alternate) is NOT used by inst.seq2                                               ', NULL, 2, 20483, 13, 917);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SIGMATIC3 ', N'S', N'sigmatic ppart3 stem suffix (first aorist plus EPESON)                                              ', NULL, 1, 3, 23, 921);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SIGMATIC3 ', N'L', N'liquid aorist ppart3 on nonsigmatic liquid stem                                                     ', NULL, 2, 2, 15, 920);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SIGMATIC3 ', N'A', N'asigmatic ppart3 no stem suffix (direct 1st aorist, not sigmatic or liquid) & all 2nd and 3rd aorist', NULL, 3, 5, 38, 919);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SIGMATIC3 ', N'0', N'Hebrew or no ppart3                                                                                 ', NULL, 4, 3, 23, 918);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SLINKV    ', N'E', N'gnt.vt (verb type) of the head must be "e" (equitive=link) for this report                          ', NULL, 1, 27, 23, 922);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SLINKV    ', N'N', N'gnt.vt (verb type) of the head must not be "e" (equitive=link) for this report                      ', NULL, 2, 89, 77, 923);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'C', N'conjugated finite and infinite verb                                                                 ', NULL, 1, 65, 16, 928);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'B', N'conjugated and declined participle                                                                  ', NULL, 2, 49, 12, 927);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'1', N'declined noun, generic participle or adjective                                                      ', NULL, 3, 112, 27, 924);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'2', N'declined personal pronoun                                                                           ', NULL, 4, 8, 2, 925);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'3', N'declined article                                                                                    ', NULL, 5, 8, 2, 926);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'U', N'unparsed preposition, adverb, conjunction                                                           ', NULL, 6, 108, 26, 930);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SOLPARSTYP', N'M', N'mixed parsing type or independent                                                                   ', NULL, 7, 65, 16, 929);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SSLEMML   ', N'L', N'this inflection is a lemma for ssmpl                                                                ', NULL, 1, 4052, 100, 931);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'STRONGADV ', N'B', N'lexeme that may be used as either a coordinate adverbial or an adverbial of a noun                  ', NULL, 1, 14, 54, 932);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'STRONGADV ', N'C', N'lexeme that may be used as a coordinate adverbial (class=BCJT of nonverbal)                         ', N'Adverbial modifiers of nonverbal conjuncts (215) are divided into two  parts:
1. the 17 licensed lexemes of class=BCJT 95% licensed by lexeme.strongadv=C/B
2. unlicensed class=NPf 5%

SELECT b.class,b.fragment,b.lemma,l.strongadv,COUNT(*) FROM gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND b.lexart=l.lexart AND a.gntnum=b.hdptr AND a.kaigrp>0 AND a.lxclass<>''V'' AND b.dfunc=''B'' GROUP BY b.class,b.lemma,l.strongadv,b.fragment INTO CURSOR adverbial_modifiers_of_nonverbal_conjncts
SELECT b.class,b.fragment,COUNT(*),COUNT(distinct b.lemma),MIN(l.strongadv),MAX(l.strongadv),MIN(b.lemma),MAX(b.lemma) FROM gnt a,gnt b,lexeme l WHERE b.lemma=l.lemma AND b.lexart=l.lexart AND a.gntnum=b.hdptr AND a.kaigrp>0 AND a.lxclass<>''V'' AND b.dfunc=''B'' GROUP BY b.class,b.fragment INTO CURSOR adverbial_modifiers_of_nonverbal_conjncts
', 2, 7, 27, 933);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'STRONGADV ', N'N', N'lexeme that may be used as a nonverbal adverbial of a noun or personal pronoun (acfpair=Bs)         ', N'All 19 lexemes that have acfpair=Bs (except finite verbs) are lexically licensed by lexeme.strongadv=B/N.
They all have unparsed class=BCJT.
SELECT l.strongadv,b.class,b.lemma,COUNT(*),b.hclass FROM gnt b,lexeme l ;
	WHERE l.lemma=b.lemma AND b.acfpair=''Bs'' ;
	GROUP BY l.strongadv,b.class,b.lemma,b.hclass INTO CURSOR adverbials_of_substantivals_acfpair_Bs
', 3, 5, 19, 934);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SUBJAO    ', N'Y', N'infinitive with this report may have a subja/subjo                                                  ', NULL, 1, 18, 56, 936);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SUBJAO    ', N'N', N'infinitive with this report may not have a subja/subjo                                              ', NULL, 2, 14, 44, 935);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SUBJPRON  ', N'O', N'subject of predicate nominative must be generic or personal pronoun                                 ', NULL, 1, 3, 15, 939);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SUBJPRON  ', N'B', N'subject of predicate nominative may be pronominal or not                                            ', NULL, 2, 3, 15, 937);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SUBJPRON  ', N'N', N'no, subject of predicate nominative must not be generic pronominal                                  ', NULL, 3, 14, 70, 938);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N's', N'syntax                                                                                              ', NULL, 1, 128, 49, 945);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'm', N'morphology                                                                                          ', NULL, 2, NULL, NULL, 943);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'?', N'term type not yet determined (column coding project partly finished)                                ', NULL, 3, 126, 48, 940);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'l', N'general linguistics term (not specific to FGEGNT syntax)                                            ', NULL, 4, 2, 1, 942);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'r', N'RDB (relational data base) term, technical, not for public consumption                              ', NULL, 5, 5, 2, 944);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'g', N'GNT Grammatical Commentary (GNTGC)                                                                  ', NULL, 6, NULL, NULL, 941);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'u', N'user interface (part of GNTGC)                                                                      ', NULL, 7, NULL, NULL, 946);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TERMTYP   ', N'x', N'obsolete                                                                                            ', NULL, 8, 1, 0, 947);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'THEMATIC  ', N'T', N'thematic                                                                                            ', NULL, 1, 9, 29, 950);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'THEMATIC  ', N'A', N'athematic                                                                                           ', NULL, 2, 20, 65, 948);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'THEMATIC  ', N'H', N'Hebrew verb                                                                                         ', NULL, 3, 2, 6, 949);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TISJUST   ', N'N', N'interrogative TIS is subject of non-link verb                                                       ', NULL, 1, 23, 62, 952);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TISJUST   ', N'T', N'interrogative TIS is subject of ESTIN because it has PNJ                                            ', NULL, 2, 8, 22, 954);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TISJUST   ', N'E', N'interrogative TIS is subject of ESTIN because there is no other candidate and TIS is indefinite     ', NULL, 3, 3, 8, 951);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TISJUST   ', N'S', N'interrogative TI is subject of ESTIN in TI EMOI KAI SOI what do we have in common                   ', NULL, 4, 3, 8, 953);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TMP       ', N'T', N'temporal lexeme (for licencencing)                                                                  ', NULL, 1, 175, 100, 955);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TONIC     ', N'P', N'polytonic                                                                                           ', NULL, 1, 88, 59, 958);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TONIC     ', N'M', N'monotonic                                                                                           ', NULL, 2, 59, 40, 957);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TONIC     ', N'4', N'two utf8 codes for one character: accent and letter                                                 ', NULL, 3, 1, 1, 956);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRANSIN   ', N'T', N'transitive predtyp                                                                                  ', NULL, 1, 2, 25, 959);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRANSIN   ', N'i', N'intransitive predtyp                                                                                ', NULL, 2, 6, 75, 960);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUEPASS  ', N'P', N'true passive (passive voice of active/middle lemma, not passive or semi)                            ', NULL, 1, 3113, 100, 961);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUNKEXCEP', N' ', N'regular trunk (matches the trunk of other forms with this ppart-aug)                                ', NULL, 1, NULL, NULL, 962);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUNKEXCEP', N'5', N'ppart=5 assimilation of an unaugmented ptrunk ending in consonant as it merges with termin M/T/SQ   ', N'*former descr100 for trunkexcep=A
standard inflection but different from the primary standard trunk (like 2nd aorist passv imperative ', 2, 18, 26, 963);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUNKEXCEP', N'I', N'trunk I- in ssmpl EIMI 2 (to go) merges with termin ei-MI-                                          ', NULL, 3, 8, 11, 964);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUNKEXCEP', N'T', N'exceptional trunk (second trunk) for nonverbs                                                       ', NULL, 4, 44, 63, 965);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUPAS    ', N'P', N'this report requires a true passive head (a.gnt.truepass=P)                                         ', NULL, 1, 23, 20, 967);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TRUPAS    ', N'N', N'this report is not for a true passive head                                                          ', NULL, 2, 94, 80, 966);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TYP2      ', N'P', N'first duplicate parsing (e.g. nominative)                                                           ', NULL, 1, 901, 32, 970);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TYP2      ', N'S', N'second duplicate parsing (e.g. vocative)                                                            ', NULL, 2, 902, 32, 972);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TYP2      ', N'Q', N'words in angle brackets <>                                                                          ', NULL, 3, 748, 26, 971);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TYP2      ', N'C', N'first lemma of the crasis                                                                           ', NULL, 4, 147, 5, 968);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'TYP2      ', N'D', N'second lemma of the crasis                                                                          ', NULL, 5, 147, 5, 969);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N'u', N'unique                                                                                              ', NULL, 1, 183, 71, 981);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N'b', N'block                                                                                               ', NULL, 2, 62, 24, 977);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N'a', N'accute apostrophe                                                                                   ', NULL, 3, 3, 1, 976);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N'd', N'dash                                                                                                ', NULL, 4, 2, 1, 978);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N'l', N'lower L or upper i                                                                                  ', NULL, 5, 2, 1, 979);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N's', N'space                                                                                               ', NULL, 6, 2, 1, 980);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UNIQAPPEAR', N'{', N'this greekkey is the gliph for asciinum=91 and 123                                                  ', NULL, 7, 2, 1, 982);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'UPPER     ', N'U', N'upper case word                                                                                     ', NULL, 1, 4832, 100, 983);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VALIDATE  ', N'S', N'this policy is validated by the syntxsql SQL''s given in the xref codpolsqlnum.sqlnum                ', NULL, 1, 78, 84, 986);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VALIDATE  ', N'N', N'this policy is verbal with has no supporting validation                                             ', NULL, 2, 12, 13, 984);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VALIDATE  ', N'P', N'this policy is validated by SQL''s in codpoloutlin.comment                                           ', NULL, 3, 3, 3, 985);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VERBTYPE1 ', N't', N'transitive                                                                                          ', NULL, 1, 9, 64, 989);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VERBTYPE1 ', N'i', N'intransitive                                                                                        ', NULL, 2, 4, 29, 988);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VERBTYPE1 ', N'e', N'link                                                                                                ', NULL, 3, 1, 7, 987);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'A', N'all lexemes in NT                                                                                   ', NULL, 1, 108, 45, 990);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'D', N'all lexemes in NT with coded dependent function (statistically distorted)                           ', NULL, 2, 46, 19, 991);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'P', N'all lexemes in NT from completely coded sentences (statistically representative)                    ', NULL, 3, 63, 26, 992);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'S', N'system view not counting GNT occurrences                                                            ', NULL, 4, 18, 7, 994);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'd', N'coded discourse                                                                                     ', NULL, 5, 2, 1, 995);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'R', N'coded reference                                                                                     ', NULL, 6, 2, 1, 993);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VIEWSCOPE ', N'p', N'coded policies                                                                                      ', NULL, 7, 2, 1, 996);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'm', N'main clause head component                                                                          ', NULL, 1, 4108, 15, 1007);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N's', N'subordinator clause head component                                                                  ', NULL, 2, 1353, 5, 1012);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'r', N'relative clause head component                                                                      ', NULL, 3, 648, 2, 1011);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'q', N'interrogative relative clause head component                                                        ', NULL, 4, 61, 0, 1010);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'i', N'interrogative subordinator clause head component                                                    ', NULL, 5, 32, 0, 1006);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'p', N'participial phrase head component                                                                   ', NULL, 6, 2075, 7, 1009);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'n', N'infinitival phrase head component                                                                   ', NULL, 7, 723, 3, 1008);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'B', N'adverbial dependent component                                                                       ', NULL, 8, 4953, 18, 998);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'C', N'conjunctive dependent component                                                                     ', NULL, 9, 4430, 16, 999);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'O', N'object dependent component                                                                          ', NULL, 10, 4373, 16, 1001);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'S', N'subject dependent component                                                                         ', NULL, 11, 3206, 11, 1003);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'P', N'predicate complement dependent component                                                            ', NULL, 12, 1143, 4, 1002);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'A', N'articular dependent component                                                                       ', NULL, 13, 768, 3, 997);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'V', N'vocative dependent component                                                                        ', NULL, 14, 167, 1, 1004);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'J', N'nonarticular attributive dependent component                                                        ', NULL, 15, 64, 0, 1000);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPFCOMPON ', N'Z', N'substantival modifier dependent component                                                           ', NULL, 16, 27, 0, 1005);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N'm', N'main clause                                                                                         ', NULL, 1, 62, 26, 1014);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N's', N'subordinator clause                                                                                 ', NULL, 2, 22, 9, 1019);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N'r', N'relative clause                                                                                     ', NULL, 3, 30, 12, 1018);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N'q', N'interrogative pronoun subordinate clause                                                            ', NULL, 4, 16, 7, 1017);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N'i', N'interrogative subordinator clause                                                                   ', NULL, 5, 12, 5, 1013);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N'p', N'participial phrase                                                                                  ', NULL, 6, 60, 25, 1016);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VPTYP     ', N'n', N'infinitival phrase                                                                                  ', NULL, 7, 41, 17, 1015);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'S', N'in ppart=1 the SS on gutteral stems: in ppart=3 the sigmatic, including implicit on liquid stems    ', NULL, 1, 550, 81, 1024);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'N', N'in ppart=1 the nasal suffix like N or AN                                                            ', NULL, 2, 31, 5, 1023);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'T', N'in ppart=1 the T suffix on labial stems                                                             ', NULL, 3, 18, 3, 1025);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'L', N'in ppart=1 the doubling of the lamda                                                                ', NULL, 4, 10, 1, 1022);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'n', N'in ppart=1 the NN or NNU suffix                                                                     ', NULL, 5, 10, 1, 1027);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'Z', N'in ppart=1 the Z suffix over gutteral stems                                                         ', NULL, 6, 6, 1, 1026);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'K', N'in ppart=3 this stands for the kappa termin of EDWKA/EQJKA/JKA; for ppart=1 this is the SK suffix   ', NULL, 7, 23, 3, 1021);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N's', N'in ppart=5 or 6, the extra sigma suffix                                                             ', NULL, 8, 29, 4, 1028);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VSSUFFIX  ', N'J', N'Eta in ebjn, estjn, ppart=3 (cjug=s)                                                                ', NULL, 9, 2, 0, 1020);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVPARSOURC', N'N', N'not a valid value source except possibly a one-table colnam as vv source for itself                 ', NULL, 1, 10, 71, 1029);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVPARSOURC', N'P', N'valid value same-name parent with UK                                                                ', NULL, 2, 3, 21, 1030);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVPARSOURC', N'S', N'valid value source with no UK                                                                       ', NULL, 3, 1, 7, 1031);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'WDSPERPART', N'1', N'max one occurrance of this part per cnstgrp-cnstnum                                                 ', NULL, 1, 230, 97, 1038);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'WDSPERPART', N'M', N'possibly more than one occurrance of this part per cnstgrp-cnstnum                                  ', NULL, 2, 8, 3, 1039);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'WWRELTYP  ', N'1', N'selfjoin pointer of wwrel within gnt.dbf                                                            ', N'wwreltyp=1,2,3 are the three types of wwrel in wwrel.dbf and provide direction to wwrelval.prg to autogenerate the basic validation SQLs, added 7Sepa7.
In wwreltyp=1, the two gntnum alias columns (colnam,grpcolnam) both occur in gnt.', 1, 20, 43, 1040);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'WWRELTYP  ', N'2', N'gnt occurrence pointer of colnam to grpcolnam                                                       ', N'wwreltyp=1,2,3 are the three types of wwrel in wwrel.dbf and provide direction to wwrelval.prg to autogenerate the basic validation SQLs, added 7Sepa7.
In wwreltyp=2, the two gntnum alias columns (colnam,grpcolnam) both occur in non-gnt but refer to two different rows of gnt 
	with some kind of relation, 
	usually head-dependent secondary relations,
	although not full connections with grel except for filnam=CORRESP.
', 2, 20, 43, 1041);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'WWRELTYP  ', N'3', N'relative seq member number within grpcolnam                                                         ', N'wwreltyp=1,2,3 are the three types of wwrel in wwrel.dbf and provide direction to wwrelval.prg to autogenerate the basic validation SQLs, added 7Sepa7.
Although wwreltyp=3, unlike 1,2, lacks colnam as an alias of gntnum/2, nevertheless it provides the bases of 
	first member	&colnam=1
	next member	a.&colnam+1=b.&colnam
	previous member a.&colnam+1=b.&colnam
which is a precise wwrel between two occurrences within the grpcolnam
because colnam ends with RN and is a dense ordinal number within grpcolnam starting with 1 and incrementing by 1
as created in autopopulation in syntxsql1.prg and as enforced by grel
', 3, 6, 13, 1042);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'1', N'negated=mvptr=hdptr                                                                                 ', NULL, 1, NULL, NULL, 664);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'M', N'negated=mvptr<>hdptr                                                                                ', N'SELECT a.kaigrp,h.kaigrp,m.* FROM negreln m INNER JOIN gnt c ON c.gntnum=m.gntnum ;
	INNER JOIN gnt h ON h.gntnum=c.hdptr;
	INNER JOIN gnt a ON a.gntnum=c.mvptr WHERE m.negreltyp2=''M''
This shows that the only place the 12 mvptr<>hdptr are negated 
	is if mvptr is a conjunct but hdptr is not
	because negatives try to negate conjuncts
	in negative-positive coordinate constructions.
	', 3, NULL, NULL, 672);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'H', N'negated=hdptr<>mvptr                                                                                ', NULL, 2, NULL, NULL, 671);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'=', N'self negating negative                                                                              ', N'SELECT n.gntnum=n.neghd,g.negmo,n.*,g.* FROM negrel n INNER JOIN gnt g ON g.gntnum=n.gntnum ;
	WHERE (n.gntnum=n.neghd OR g.report$''PNS  DD   SUBJD'' AND g.negmo>'' '') AND n.negreltyp$''AaBb''
*There are 18 self negating negatives (neghd=gntnum)
negreltyp2=C conjunct negatives, not superiors are significant because they and the self negating (negreltyp2=''=''
	are the only negated (4%)  (besides the extra D/E) that are not superiors of the negative.

There are 10 gntnum=negrel self substantival negating negatives, all with report=PNS,DD,SUBJD
	because those do not negate the the verb.
Self negating negatives have neghd=ntnum. There are only 18 of them. They are only OU/OUCI=no or OUDEIS/MJDEIS and only substantival.
They are in 4 reports/constructions (PNS, DD, SUBJD or OUDEN EI MJ reverse negative cnstnum=18.
SELECT g.* FROM gnt g LEFT OUTER JOIN negrel n ON n.gntnum=g.gntnum AND n.gntnum=n.neghd AND n.negreltyp$''ABa'';
	WHERE g.periodcmpl=''P'' AND g.negmo$''MO'' AND g.report$''PNS  ,DD   ,SUBJD'' and ISNULL(n.gntnum)
*0
SELECT g.* FROM gnt g LEFT OUTER JOIN negrel n ON n.gntnum=g.gntnum AND n.gntnum=n.neghd AND n.negreltyp$''ABa'';
	WHERE g.periodcmpl=''P'' AND g.negmo$''MO'' AND g.report$''PNS  ,DD   ,SUBJD'' and NOT ISNULL(n.gntnum)
*All ngative PNS,DD,SUBJD are self negating.
*10 (all are negreltyp=1A, or 1a. Some are conjuncts and some not. None is an OUDEN EI MJ conjunct. All are OU/OUCI=no except 1 OUDEN=PNS.
  

*All negative SUBJ, SUBJA, DO, DOSUN are self negating if they are initial conjuncts in an OUDEIS/MJDEIS EI/EAN MJ construction (cnstnum=18)
All are negreltyp=1A or 2B.

SELECT n.*,e.lemma,b.gntnum,g.kaigrp,g.kaigrp=g.gntnum,g.negmo,g.dfunc,g.report,g.lemma,n.* FROM negrel n ;
	INNER JOIN gnt g ON g.gntnum=n.gntnum AND g.kaigrp=g.gntnum ;
	LEFT OUTER JOIN gnt b ON g.kaigrp=b.kaigrp AND g.senrn<b.senrn;
	LEFT OUTER JOIN gnt e ON e.hdptr=b.gntnum AND (e.lemma=''EI '' OR e.lemma=''EAN '') AND e.class=''C'';
	WHERE n.gntnum=n.neghd  AND NOT ISNULL(e.gntnum)
*8
* substantival self negating negative initial conjuncts to the OUDEN EI MJ coordinate construction. Some negative report SUBJ/DO.
Since the negative conjunct points to itself in a negative alternating coordinate construction.


There are 8 more for OUDEN in OUDEN EI MI reverse negative constructions.


***********The complete negative and positive SQL for all 18 is a union
Logical structure of the union
n.negreltyp2=''='' means that this is a self negating negative with neghd=gntnum.
a is the negative. b is the initial negative conunct of the OUDENA conjunct. n is the negative negating itself.
In the first branch, the condition is in the where clause. In the second branch the condition is in inner join b clause.
In poth branches the 2 conclusions are in the left outer join join clause which is confirmed in the where clause.
The union performs 2 different sufficient checks in 1 union.
SELECT a.bkchapvers,a.gntnum,a.report,a.lemma,n.* FROM gnt a;
	LEFT OUTER JOIN negrel n ON n.gntnum=a.gntnum AND n.negreltyp$''AaB'' AND n.neghd=n.gntnum AND n.negreltyp2=''='';
	WHERE a.negmo>'' '' AND a.report$''PNS  DD   SUBJD'' AND a.periodcmpl=''P'' AND NOT ISNULL(n.gntnum);
UNION SELECT distinct a.bkchapvers,a.gntnum,a.report,a.lemma,n.* FROM gnt a;
	INNER JOIN gnt b ON b.kaigrp=a.kaigrp AND a.kaigrp=a.gntnum AND a.dfunc=''S'';
	LEFT OUTER JOIN negrel n ON n.gntnum=a.gntnum AND n.negreltyp$''AaB'' AND n.neghd=n.gntnum AND n.negreltyp2=''='' ;
	WHERE a.negmo$''MO'' AND a.periodcmpl=''P'' AND NOT ISNULL(n.gntnum)
The trick with the second branch of this union (not even requiring the EI MJ components even though that is the real condition)
	is that all initial negative conjuncts happen to be in the OUDEN EI MJ construction (cnstnum=18)
	except for one DD OU=no in JN 7:12, which is already in the first branch anyway.
	So together they find all 18 self negating negatives.
One caviat is that there is an uncompleted negative PNS which will be a 19th self negating negative but is not coded as self negating yet in its negrel
	because the negrel is not really for uncompleted because too many parts are uncoded to identify the attributes of the constructions reliably..
*18
SELECT a.bkchapvers,a.gntnum,a.report,a.lemma,n.* FROM gnt a;
	LEFT OUTER JOIN negrel n ON n.gntnum=a.gntnum AND n.negreltyp$''AaB'' AND n.neghd=n.gntnum AND n.negreltyp2=''='';
	WHERE a.negmo>'' '' AND a.report$''PNS  DD   SUBJD'' AND a.periodcmpl=''P'' AND ISNULL(n.gntnum);
UNION SELECT distinct a.bkchapvers,a.gntnum,a.report,a.lemma,n.* FROM gnt a;
	INNER JOIN gnt b ON b.kaigrp=a.kaigrp AND a.kaigrp=a.gntnum AND a.dfunc=''S'';
	LEFT OUTER JOIN negrel n ON n.gntnum=a.gntnum AND n.negreltyp$''AaB'' AND n.neghd=n.gntnum AND n.negreltyp2=''='';
	WHERE a.negmo$''MO'' AND a.periodcmpl=''P'' AND ISNULL(n.gntnum)
*0 I finally got the union right (fast) by making the inner join conditions different for the 2 branches
*There are currently no unions in syntxsql.wholesql but this one is legitimate.
This is the sufficient condition for negreltyp2=C (if the negative report=PND,DD,SUBJ or is the initial conjunct, then it is self joining negreltyp2=''='' and neghd=gnt

This is the necessary condition for self negating negatives(if the negative is self negating then the 2 conditions are met (i.e no self negating outside the conditions
SELECT n.* FROM negrel n INNER JOIN gnt b ON n.gntnum=b.gntnum AND b.negmo$''MO'' AND b.periodcmpl=''P'' ;
	LEFT OUTER JOIN gnt a ON a.kaigrp=a.gntnum AND a.kaigrp=b.kaigrp;
	WHERE n.gntnum=n.neghd AND n.negreltyp$''ABab'' AND n.negreltyp2=''='' AND NOT b.report$''PNS  DD   SUBJD'' AND EMPTY(b.gntnum)
0
This is the positive hit for the necessary condition
SELECT n.* FROM negrel n INNER JOIN gnt b ON n.gntnum=b.gntnum AND b.negmo$''MO'' AND b.periodcmpl=''P'' ;
	LEFT OUTER JOIN gnt a ON a.kaigrp=a.gntnum AND a.kaigrp=b.kaigrp;
	WHERE n.gntnum=n.neghd AND n.negreltyp$''ABab'' AND n.negreltyp2=''='' AND (b.report$''PNS  DD   SUBJD'' OR not EMPTY(b.gntnum))
*18

SELECT n.negreltyp2,c.descr100,n.negreltyp,nn.descr,COUNT(*) ;
	FROM negrel n,negreltyp nn,codes c WHERE c.colnam=''NEGRELTYP2'' AND c.code=n.negreltyp2 AND n.negreltyp=nn.negreltyp ;
	GROUP BY c.valord,n.negreltyp2,n.negreltyp,nn.descr,c.descr100 INTO CURSOR negreltyp2_distrib
', 6, NULL, NULL, 668);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'2', N'negated=mvptr of mvptr (mvptr2)                                                                     ', NULL, 5, NULL, NULL, 665);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'3', N'negated of uncompleted <> hdptr <> (mvptr=0)                                                        ', NULL, 9, NULL, NULL, 666);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'D', N'non superior distal negated conjunct                                                                ', N'SELECT n.*,c.distldep,c.* FROM negrel n,gnt c WHERE n.gntnum=c.gntnum AND n.negreltyp$''DE'' AND c.distldep>'' ''
*36 nonsuperior distal negated conjunct', 7, NULL, NULL, 669);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'E', N'non superior nondistal negated conjunct                                                             ', N'SELECT n.*,c.distldep,c.* FROM negrel n,gnt c WHERE n.gntnum=c.gntnum AND n.negreltyp$''DE'' AND c.distldep='' ''
*36 ', 8, NULL, NULL, 670);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'c', N'conjunct negated, grandfather                                                                       ', NULL, 4, NULL, NULL, 673);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELTYP2', N'4', N'non superior nmcv is the discourse control verb of the negated independent fragment                 ', NULL, 10, 3, 27, 667);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCACCTYP  ', N'3', N'derived declensional morphological lemma is proparoxytone                                           ', NULL, 1, NULL, NULL, 539);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCACCTYP  ', N'A', N'derived declensional morphological lemma is paroxytone                                              ', NULL, 2, NULL, NULL, 540);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCACCTYP  ', N'C', N'derived declensional morphological lemma is properispomenon                                         ', NULL, 3, NULL, NULL, 541);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCACCTYP  ', N'O', N'derived declensional morphological lemma is oxytone                                                 ', NULL, 4, NULL, NULL, 542);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'LCACCTYP  ', N'P', N'derived declensional morphological lemma is perispomenon                                            ', NULL, 5, NULL, NULL, 543);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMODET  ', N'O', N'fixed OU construction                                                                               ', N'SELECT b.* FROM gnt b INNER JOIN gnt v ON b.negmo>'' '' AND b.mvptr=v.gntnum INNER JOIN gntneg gn ON b.gntnum=gn.gntnum;
	INNER JOIN CNSTNUMM C ON C.CNSTNUMM=GN.CNSTNUMM AND c.cnstmtyp$''MO'';
	WHERE b.negmo<>c.cnstmtyp
', 2, 114, 10, 219);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMODET  ', N'M', N'fixed MJ construction                                                                               ', N'SELECT b.* FROM gnt b INNER JOIN gnt v ON b.negmo>'' '' AND b.mvptr=v.gntnum INNER JOIN gntneg gn ON b.gntnum=gn.gntnum;
	INNER JOIN CNSTNUMM C ON C.CNSTNUMM=GN.CNSTNUMM AND c.cnstmtyp$''MO'';
	WHERE b.negmo<>c.cnstmtyp
', 3, 94, 8, 218);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMODET  ', N'1', N'negative construction follows negative mood rule 1                                                  ', N'SELECT b.* FROM gnt b INNER JOIN gnt v ON b.negmo>'' '' AND b.mvptr=v.gntnum INNER JOIN gntneg gn ON b.gntnum=gn.gntnum;
	INNER JOIN CNSTNUMM C ON C.CNSTNUMM=GN.CNSTNUMM AND c.cnstmtyp=''1'';
	WHERE NOT b.negmo+v.mood$''OI,MN,MP,MS,MM,MO''
However 1Aug24 negmodet=1 =negmorul1 was modified from comparing/deriving NEGMO from mvptr mood,
	to comparing it with (deriving it from) mvptr2 (the mvptr of the mvptr) mood in case of  report.unitaryv for mvptr (see cnstn.prg), basically bypassing the former issues of the negative mood control verb in the cnstn system.
This unfinished development note was written as the cnstn0=1 section (EI MJ) constructions (cnstn.dbf) were being completed for all GNT (completed or not) in cnstn.prg. see comment under cnstn0.cnstn0=1
', 1, 862, 73, 216);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMODET  ', N'X', N'QNEQ or classical, not fixed or nmr1                                                                ', NULL, 4, 93, 8, 220);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGMODET  ', N'F', N'negative follower construction                                                                      ', NULL, 5, 12, 1, 217);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'JSANINTRAN', N'I', N'intransitive                                                                                        ', NULL, 1, NULL, NULL, 524);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'JSANINTRAN', N'T', N'transitive                                                                                          ', NULL, 2, NULL, NULL, 525);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTOFUNC   ', N'A', N'agree                                                                                               ', NULL, 3, NULL, NULL, 704);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTOFUNC   ', N'D', N'disagree                                                                                            ', NULL, 4, NULL, NULL, 706);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTOFUNC   ', N'd', N'default?                                                                                            ', N'fomerly before 27Mar23 (when otofunc was converted to vvtype=C) the "code" was otofucn=df, but I can find no decode for otofunc
 ', 1, NULL, NULL, 707);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'OTOFUNC   ', N'C', N'compare?                                                                                            ', N' 27Mar23 (when otofunc was converted to vvtype=C) the "code" was otofucn=C, but I can find no decode for otofunc
I really don''t remember what C stands for.', 2, NULL, NULL, 705);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'WWRELTYP  ', N'a', N'this colnam has an alias decode label                                                               ', NULL, 4, NULL, NULL, 1043);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PDESTYP   ', N'A', N'all rows of the descendant heir table inherit the anestor column                                    ', NULL, 1, NULL, NULL, 718);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PDESTYP   ', N'B', N'all rows of the descenant heir table with non-empty FKs inherit the ancestor column                 ', NULL, 2, NULL, NULL, 719);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PDESTYP   ', N'C', N'ancestor table & inheritence col subselects a subset of descendent heir table rows with nonempty FK ', NULL, 3, NULL, NULL, 720);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PDESTYP   ', N'E', N'all rows of the ancestor table are empty, no real inheritence                                       ', NULL, 4, NULL, NULL, 721);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'PDESTYP   ', N'0', N'no inheritence. the rows of the ancestor table that match the FK of the heir table have empty column', NULL, 5, NULL, NULL, 717);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILTYP    ', N'C', N'core table with UK as its valid value source                                                        ', NULL, 1, NULL, NULL, 383);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILTYP    ', N'E', N'same name extension table (may be subset extension)                                                 ', NULL, 2, NULL, NULL, 384);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILTYP    ', N'A', N'alias extension table                                                                               ', NULL, 3, NULL, NULL, 382);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'FILTYP    ', N'S', N'extension table with different basic UK from its parent                                             ', NULL, 4, NULL, NULL, 385);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N'K', N'SK                                                                                                  ', NULL, 1, NULL, NULL, 157);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N'N', N'N                                                                                                   ', NULL, 2, NULL, NULL, 158);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N'T', N'T                                                                                                   ', NULL, 3, NULL, NULL, 159);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N'U', N'NU (LU) on MI verbs                                                                                 ', NULL, 4, NULL, NULL, 160);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N'Z', N'Z for gutteral                                                                                      ', NULL, 5, NULL, NULL, 161);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N'n', N'AN                                                                                                  ', NULL, 6, NULL, NULL, 162);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CAP1      ', N's', N'SS for gutteral                                                                                     ', NULL, 7, NULL, NULL, 163);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECESDFLT ', N'N', N'nondefault non contextual accet rule in accclass.dbf                                                ', NULL, 1, 46, NULL, 865);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECESDFLT ', N'd', N'default accent rule with exceptions                                                                 ', NULL, 2, 42, NULL, 867);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECESDFLT ', N'L', N'rote lemma                                                                                          ', NULL, 3, 22, NULL, 864);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECESDFLT ', N'D', N'absolute accent default rule                                                                        ', NULL, 4, 17, NULL, 863);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECESDFLT ', N'X', N'rote non lemma                                                                                      ', NULL, 5, 14, NULL, 866);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECESDFLT ', N'x', N'rote non lemma with exceptions                                                                      ', NULL, 6, 7, NULL, 868);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASE2     ', N'N', N'this accent class must have case=N, A, V. It is a determinant in ddattrib for  acccsect=5           ', NULL, 1, NULL, NULL, 175);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASE2     ', N'G', N'this accent class must have case=G, D. It is a determinant in ddattrib for acccsect=5               ', NULL, 2, NULL, NULL, 174);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASE2     ', N'X', N'case is not a determinant of cacctyp for this accclass                                              ', NULL, 3, NULL, NULL, 176);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ULT2      ', N'S', N'short ultima for this derived declensional accent class                                             ', NULL, 1, NULL, NULL, 974);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ULT2      ', N'L', N'long ultima for this derived declensional accent class                                              ', NULL, 2, NULL, NULL, 973);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'ULT2      ', N'X', N'this derived declensional accent class (in ddattrib) has mixed long and short ultima                ', NULL, 3, NULL, NULL, 975);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'3', N'proparoxytone                                                                                       ', NULL, 1, NULL, NULL, 148);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'A', N'paroxytone                                                                                          ', NULL, 2, NULL, NULL, 149);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'C', N'properispomenon                                                                                     ', NULL, 3, NULL, NULL, 150);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'O', N'oxytone                                                                                             ', NULL, 4, NULL, NULL, 152);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'P', N'perispomenon                                                                                        ', NULL, 5, NULL, NULL, 153);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'R', N'recessive                                                                                           ', NULL, 6, NULL, NULL, 154);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'L', N'clitic                                                                                              ', NULL, 8, NULL, NULL, 151);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVRLABLTP1', N'1', N'UK is readable or has a description or is a roword                                                  ', NULL, 1, NULL, NULL, 1032);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVRLABLTP1', N'2', N'UK is a dual or alias or multicolumn each with its decodde                                          ', NULL, 2, NULL, NULL, 1033);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVRLABLTP1', N'3', N'code list. althouh there is no row label, it is a list of one code.colnam, each with decode         ', NULL, 3, NULL, NULL, 1034);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVRLABLTP1', N'4', N'self interpreting label                                                                             ', NULL, 4, NULL, NULL, 1035);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVRLABLTP1', N'5', N'reusable,                                                                                           ', NULL, 5, NULL, NULL, 1036);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'VVRLABLTP1', N'6', N'no label                                                                                            ', NULL, 6, NULL, NULL, 1037);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N' ', N'unaccented                                                                                          ', NULL, 9, NULL, NULL, 147);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECES2    ', N'R', N'recessive inflection                                                                                ', NULL, 1, NULL, NULL, 862);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECES2    ', N'N', N'non recessive inflection                                                                            ', NULL, 2, NULL, NULL, 861);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'RECES2    ', N'2', N'mixed, both, this accsylshft has some recessive and some non recessive inflections                  ', NULL, 3, NULL, NULL, 860);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDRCTYP', N'=', N'normal case=caseder                                                                                 ', NULL, 1, 51066, NULL, 182);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDRCTYP', N'A', N'assigned caseder, case='' ''                                                                          ', NULL, 2, 4371, NULL, 183);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDRCTYP', N'X', N'contradictory caseder<>case and casexcep>'' ''                                                        ', NULL, 6, 40, NULL, 185);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDRCTYP', N'a', N'assigned casexcep, case='' '' and casexcep>'' ''                                                        ', NULL, 5, 1, NULL, 186);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDRCTYP', N'x', N'normal excption, case=caseder and casexcep>'' ''                                                      ', NULL, 4, 209, NULL, 187);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CASEDRCTYP', N'D', N'contradictory direct discourse, case<>caseder                                                       ', NULL, 3, 13, NULL, 184);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HEADTYP   ', N'D', N'proximal dependent via hdptr                                                                        ', NULL, 1, NULL, NULL, 471);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HEADTYP   ', N'd', N'distal dependdent via corresp.prox=2                                                                ', NULL, 4, NULL, NULL, 474);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HEADTYP   ', N'T', N'object complement of a direct object via octhanptr                                                  ', NULL, 2, NULL, NULL, 473);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'HEADTYP   ', N'S', N'circumstantial participle sibling a.hdptr=b.hdptr                                                   ', NULL, 3, NULL, NULL, 472);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NUMBH     ', N'S', N'singular head                                                                                       ', NULL, 1, NULL, NULL, 688);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NUMBH     ', N'P', N'plural head                                                                                         ', NULL, 2, NULL, NULL, 687);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELI   ', N'I', N'this negreln row is an interogator row (usually from QNEG) not a negator row                        ', N'27Mar24 these 2 non negator negren rows are programmed by negreln.prg and make conjunct.negjunct positive in the conjunct autogeneration routine in syntxsql1.prg

Note that with negreli=I (interrogative) The neghd is technical but the negreli kind of undoes the negator action and the negated status.

SELECT negreli,negreltyp,COUNT(*) FROM tempdbf1 WHERE negreli>'' '' GROUP BY negreli,negreltyp
', 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'NEGRELI   ', N'D', N'this negreln row is a discourse quote substantival negative which does not negate its control verb  ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AFTB4     ', N'1', N'look at the preaccent type pair (including following preaccent) to determine contextual accrul2     ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AFTB4     ', N'2', N'look at the previous preaccent type pair (including previous preaccent) to find contextual accrul2  ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AFTB4     ', N'x', N'exceptional contextual accrul2. look at previous preaccent type to find accrul2. rote               ', NULL, 4, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AFTB4     ', N'e', N'editorial (emphatic) contextual accrul2. look at previous preaccent to find accrul2. rote           ', NULL, 3, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'AFTB4     ', N'X', N'exceptional contextual accrul2. look at following preaccent type to find accrul2. rote              ', NULL, 5, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CACCTYPR  ', N'r', N'isomorhic isotonic                                                                                  ', NULL, 7, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTKAI   ', N'K', N'this negative construction is coordinate and cnstn5.cnstgrp=kaigrp                                  ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENDIS', N'1', N'adjacent                                                                                            ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENDIS', N'P', N'only separated by postpositive                                                                      ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENDIS', N'3', N'separated by more than postpositive                                                                 ', NULL, 3, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENTYP', N'A', N'EAN-MJ                                                                                              ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENTYP', N'I', N'EI-MJ                                                                                               ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENTYP', N'4', N'EI-OU                                                                                               ', NULL, 3, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SENCMPL   ', N'C', N'all this cnstn cnstgrp in complete sentences                                                        ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SENCMPL   ', N'U', N'all this cnstn cnstgrps in  uncompleted sentences                                                   ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SENCMPL   ', N'X', N'some of these cnstn cnstgrps in completed sentences, some in uncompleted, mixed                     ', NULL, 3, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTNENTYP', N'2', N'EAN-OU                                                                                              ', NULL, 4, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SRELTYP   ', N'G', N'srel=grel                                                                                           ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SRELTYP   ', N'S', N'adverbial srel=semfunc                                                                              ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'SRELTYP   ', N'N', N'adverbial srel is 1 of the 4 catch all ASLIK, ADVRB, BIO, BOBJ (complementary adjunct)              ', NULL, 3, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTMTYP  ', N'1', N'negative construction follows negative mood rule 1                                                  ', NULL, NULL, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTMTYP  ', N'O', N'fixed OU construction                                                                               ', NULL, NULL, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTMTYP  ', N'M', N'fixed MJ construction                                                                               ', NULL, NULL, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'CNSTMTYP  ', N'F', N'negative follower construction                                                                      ', NULL, NULL, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IFTYP     ', N'X', N'if=except (report=CEB)                                                                              ', NULL, 1, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IFTYP     ', N'S', N'if=subordinator (report=SCONJ)                                                                      ', NULL, 2, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IFTYP     ', N'O', N'if=otherwise (report=OTHRW                                                                          ', NULL, 3, NULL, NULL, NULL);

INSERT INTO [codes] ([COLNAM], [CODE], [DESCR100], [COMMENT], [VALORD], [CNTINCOL], [PCTINCOL], [PRK1CODES]) VALUES (N'IFTYP     ', N'M', N'if=main interrogtive adverbial  (report=BEI for oath)                                               ', NULL, 4, NULL, NULL, NULL);

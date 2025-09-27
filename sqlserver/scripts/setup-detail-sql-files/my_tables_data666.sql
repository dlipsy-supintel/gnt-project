INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'C', 1, N'ls', N'pred complement (subject complement). 1 (substantival) link                ', 429, 5, N'There is some question if subject (predicate) complements of active verbs should precede other complements like the DO in the fallthru order.
SELECT a.* from gnt a,gnt b WHERE a.chiefpd=b.gntnum AND b.report$''PCJC ,PNSC ''
At this point only 3 subject complements of active verbs are selected as the chief predicate dependent. Although sometimes the selection is not the only possiblity, these three do not seem to be wrong. It seems easier to leave the principle of putting the predicate complement first (acdfunc=R) before the regular objects (acdfunc=''O'').

');

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'C', 2, N'lg', N'pred complement (subject complement). 2 (genitive) link                    ', 25, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'C', 3, N'lj', N'pred complement (subject complement). 3 (adjectival) link                  ', 326, 4, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'C', 4, N'lp', N'helping link verb to periphrastic participle. 4 (prepositinal) link        ', 95, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'I', 5, N'li', N'indirect obj. 5 link                                                       ', 82, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 6, N'lw', N'intrans pred WS complement (subject complement). 6 link                    ', 31, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'O', 7, N'os', N'transitiv. 1 obj complement (substantival)                                 ', 71, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'O', 8, N'oj', N'transitiv. 2 obj complement (adjectival)                                   ', 123, 1, N'Note that the chief predicate complement gnt.chiefpd points to the object complement, not the DO, although both must be dependent components of the VP and it is natural to consider the DO the more important of the two. The predtypes oj and os are not intended to convey the idea that the object complement is more important than the object. Since the object complement cannot occur without an object, these two predtyp (oj,os) are criptic methods of identifying two dependent components simultaneously, not just one chief component as in all the other predtyp.
Many predtyp, such as the helping verbs with predtyp=2p and 2n identify constructions with features from both the dependent and the head. But no other predtyp takes criteria from two different kinds of dependent components.
');

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 9, N'dd', N'transitiv. 3 main claus complement, mostly dir discours                    ', 407, 4, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 10, N'id', N'transitiv. 4 subordinator claus complem, mostly indir discours             ', 269, 3, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 11, N'fc', N'transitiv. 5 with other clausal complements                                ', 7, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 12, N'in', N'transitiv. 6 infin indir discours                                          ', 102, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 13, N'2n', N'transitiv. 7 helping verb to periphrastic infinitive                       ', 101, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 14, N'nc', N'transitiv. 8 subst infin object                                            ', 108, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 15, N'do', N'transitiv. 9 accusative direct obj                                         ', 2517, 28, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 16, N'go', N'transitiv. 10 genitive object                                              ', 91, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'T', 17, N'dt', N'transitiv. 11 dative object                                                ', 164, 2, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'C', 18, N'cs', N'with substantival predicate complement                                     ', 36, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'C', 19, N'cj', N'with adjectival predicate complement                                       ', 31, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'I', 20, N'io', N'indirect object                                                            ', 318, 3, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'I', 21, N'md', N'intrans/motion with declensional destination (=IO)                         ', 15, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'p', 22, N'pd', N'passive transitive with dative agent                                       ', 32, 0, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'p', 23, N'pp', N'passive transitive with prepositional agent                                ', 90, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'i', 24, N'bc', N'intrans/chief predicate prepositional argument (argum=A)                   ', 14, 0, N'bc is one of the few predtyp that does not come directly from report. gnt.predtyp=bc is triggered in chiefpd by report2=ARGUM.
');

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'i', 25, N'mp', N'intrans/link with prepositional for (EIS/PROS/EPI=IO),usually motion/mdest ', 516, 6, N'predtyp=mp is coded on verbs whose highest fall-through dependent is EIS/PROS/EPI with report=BPIO.
BPIO is frequently used with report=MDEST for verbtyp=m (motion) (hence the name predtyp=mp).
With other verbs, such as EIMI, it is frequently equivalent to IO or belonging.
However, even here BPIO often has other meanings like purpose:

');

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 26, N'bw', N'1 adverbial ws                                                             ', 23, 0, N'note the difference between this adverbial WS with report=''WSPTC/WSVN and the WS link complement in predtyp=we with report=WC and WCP.
Note that predtyp=bw does not include the transparent WS, which are considered to be in the virtually bare category of predtyp=no along with negative and conjunctions.

');

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 27, N'bf', N'2 adverbial clause                                                         ', 259, 3, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 28, N'bn', N'3 adverbial infin                                                          ', 51, 1, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 29, N'bp', N'4 adverbial particip                                                       ', 174, 2, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 30, N'bN', N'5 adverbial noun                                                           ', 106, 1, N'Note that grel=BSUBS is a very common adverbial category that essentially operates like a prepositional phrase without the preposition, and since it is accusative it actually shades into the complement DO and only differs from it by the intransitivity of the verb.
SELECT class,case,art,count(*) FROM gnt WHERE grel=''BSUBS'' GROUP BY class,case,art
It is composed 60% of nouns and 30% of adverbial adjectives, which Gramcord and other grammarians would have classed as adverbs if they were accusative and anarthrous.
But this predtyp ordering of bB before bw puts these adverbial nouns, particularly the nouns of general reference, above the PP on the fall-through order, as is appropriate.

This sql shows that no PP have been preferred as chievpd over adverbial nouns, except the IO type EIS/PROS/EPI intentionally
SELECT b.grel,a.predtyp2,c.word,b.word,p.descr,a.* from gnt a,gnt b,predtyp2 p,gnt c WHERE a.chiefpd=c.gntnum AND c.lxclass<>''V'' AND a.predtyp2=p.predtyp2 AND a.periodcmpl=''P'' AND a.gntnum=b.hdptr AND  b.class=''N'' AND b.dfunc=''B'' AND a.chiefpd<>b.gntnum INTO CURSOR temp1

SELECT b.grel,a.predtyp2,c.word,b.word,p.descr,a.* from gnt a,gnt b,predtyp2 p,gnt c WHERE a.chiefpd=c.gntnum AND c.class$''PM'' AND a.predtyp2=p.predtyp2 AND a.periodcmpl=''P'' AND a.gntnum=b.hdptr AND  b.class=''N'' AND b.semfunc=''CNCRN'' AND a.chiefpd<>b.gntnum INTO CURSOR temp1
');

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'a', 31, N'bB', N'6 adverbial                                                                ', 1046, 12, NULL);

INSERT INTO [predtyp] ([ADJCOMP], [FTHRUORD], [PREDTYP], [PREDDESCR], [CNT], [PCT], [COMMENT]) VALUES (N'b', 32, N'no', N'virtually bare(nothing but conj/neg/parenthesis)                           ', 1348, 15, N'BROWSE LAST FOR predtyp=''no'' AND bconjunctv<>''Y'' AND rbneg<>''N''

The grammatical relations with hfunc=V that are not counted as worthy of any predicate value in determining the chief predicate dependents are conjunctive or loose connections like
parenthesis
interjection
particle
each');

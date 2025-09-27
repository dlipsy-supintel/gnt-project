INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'ii', N'ICLAU', N'independent clause                                                              ', NULL, 6, 1, 2571);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'B    ', N'generic adverbial                                                               ', NULL, 27, 36, 4916);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'BART ', N'articular adverbial/preposition used adverbially                                ', NULL, 2, 45, 31);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'BCV  ', N'conjunctive adverbial to a verb                                                 ', NULL, 3, 41, 135);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'BSUBS', N'declensional adverbial                                                          ', NULL, 31, 39, 604);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'CIR  ', N'circumstantial participle (and GNABS)                                           ', NULL, 18, 37, 853);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'BINF ', N'adverbial infinitive of a verb                                                  ', NULL, 5, 40, 114);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'NEG  ', N'negative adverbial                                                              ', NULL, 4, 38, 655);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'OCB  ', N'adverbial "object complement"                                                   ', NULL, 2, 44, 24);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'PAREN', N'parenthetic                                                                     ', NULL, 6, 42, 76);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'BV', N'WS   ', N'WS meaning AS                                                                   ', NULL, 9, 43, 125);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Bb', N'Bb   ', N'adverbial modifying another adverbial                                           ', NULL, 22, 46, 105);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Bj', N'T    ', N'particle adverbial to an adjectival                                             ', NULL, 1, 35, 11);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Bj', N'Bj   ', N'adverbial to an adjectival                                                      ', NULL, 13, 33, 110);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Bs', N'BCS  ', N'conjunctive adverb to a substantival                                            ', NULL, 3, 32, 11);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Bs', N'Bs   ', N'adverbial modifier of a substantival                                            ', NULL, 2, 31, 34);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'CV', N'MCONJ', N'main conjunction                                                                ', N'All conjunctive functions fall into one of 3 groups: coordinating, subordinating and main.
Coordinating and subordinating functions are highly regulated, but the main conjunctive function operates more like a unique main adverb.

These are identified in report.greport2 as CCONJ,SCONJ,MCONJ.
SELECT r.greport2,r.report,count(*) FROM report r,gcvers5 a WHERE a.report=r.report AND a.cmplsen=1 AND r.upfunc=''C'' GROUP BY r.greport2,r.report

A lexical characteristic of lexemes that serve as conjunctions of finite verbs is lexeme.FCONJ, its finite conjunction status.

SELECT r.fconj,r.lemma,count(*) FROM lexeme r,gcvers5 a WHERE a.lemma=r.lemma AND a.lexart=r.lexart AND a.cmplsen=1 AND r.lxclass=''C'' GROUP BY r.fconj,r.lemma


This does not address coording conjunctions. It merely tells whether it is a subordinating conjunction or main conjunciton if it is not a coordinating conjunction and it depends on a finite headword.

When KAI/DE/J are in the both position of a main clause (reporting to the first main clause in the compound), then it is MCONJ. Otherwise it is CCONJ.  This is different from conjunctions of other conjunction groups, where KAI as both is a coordinating conjunction also like the linking conjunctions.  The reason for this difference in treatment is that main conjunctions are also of the subordinating type, like OUN or GAR (SEE WSTE or OTI). A second reason is that both is repeted (e.g. KAI-KAI). Although KAI as main conjunction may be repeated, often it is not. The compound sentence may start with a main KAI/DE and then transition to a coordinating ALLA. The both construction does not do this.


', 1, 49, 2630);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'CV', N'SCONJ', N'subordinating conjunction                                                       ', NULL, 4, 50, 1357);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'JZ', N'A    ', N'articular                                                                       ', NULL, 6, 27, 19253);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'JZ', N'J    ', N'attributive adjectival                                                          ', NULL, 36, 28, 3680);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'JR', N'OCJ  ', N'adjectival object complement                                                    ', NULL, 3, 30, 142);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'JR', N'PCJ  ', N'adjectival predicate complement                                                 ', NULL, 14, 29, 498);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'CINF ', N'complementary infinitive                                                        ', NULL, 9, 17, 205);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'DATOB', N'dative object of a verb                                                         ', NULL, 2, 18, 228);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'DD   ', N'direct discourse                                                                ', NULL, 1, 15, 536);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'DO   ', N'direct object                                                                   ', NULL, 11, 13, 3294);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'GO   ', N'genitive object of a verb                                                       ', NULL, 3, 19, 138);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'ID   ', N'indirect discourse                                                              ', NULL, 3, 16, 349);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OV', N'IO   ', N'indirect object                                                                 ', NULL, 4, 14, 959);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SR', N'OCS  ', N'substantival object complement                                                  ', NULL, 6, 21, 83);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SR', N'PCS  ', N'substantival predicate complement                                               ', N'Question: what are the common non-link control verbs of predicate complements (that would usually take a non-link complement).
SELECT l.verbtype,a.lemprofil,a.voic,count(*) FROM gcvers5 a,gcvers5 b,report r,lexemev l WHERE a.lemprofil=l.lemprofil AND NOT a.vt$''ec'' AND a.recnum=b.suptr AND b.report=r.report AND r.greport=''PC '' GROUP BY l.verbtype,a.lemprofil,a.voic
The answer is that aside from KALEW, LEGW and EURISKW, they are not common.
', 16, 20, 600);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SV', N'SUBJ ', N'subject of a finite verb or infinitive                                          ', NULL, 10, 11, 3777);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'VV', N'VOC  ', N'vocative of address, perenthetic, neither subject nor predicate                 ', NULL, 2, 12, 190);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'OP', N'OP   ', N'object of preposition                                                           ', NULL, 4, 22, 10103);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SZ', N'APP  ', N'appositive                                                                      ', NULL, 14, 3, 707);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SZ', N'EPEX ', N'epexegetical (also this cleft and namely) appositive with classh$''Oo'' OR classd$', N'the epexegetical modifier differs from the appositive 
1 it is finite or an infinitive
2 or its headword is a pronoun, so the headword needs the (restrictive?) epegetical modifier', 21, 4, 265);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SZ', N'GEN  ', N'genitive modifier of a substantive                                              ', N'Genitive modifier of a substantival head.


Why is "genitive modifier" such a hard concept as a grammatical relation (like OP) for English grammarians of the NT

From the English perspective, genitive is a parsing category (morphological) not a grammatical relation (syntactical). There is no genitive grammatical relation in English because the only grammatical relation for genitive in English is possessive (God''s love contains a possessive/subjective relation between the head and modifier). Conversely, English the of-PP (as in "love of God") that translates the broad Greek genitive has no general grammatical name in English. It exists, but is nameless.  There is no debate about objective and subjective genitives in English because "love of god" is not a genitive at all, and it is hard to debate something nameless. Most grammarians believe in univeral grammar and syntax to a large extent. But all they wind up doing is imposing the grammar and syntax of English on other languages where it does not fit. (There is no genitive grammatical relation in English, so why should there be one in Greek. There is no nominative relation in Greek.)

Why does Greek Syntax, unlike English, need a genitive grammatical relation in addition to the genitive case?
Many parsing genitives are not used as functional genitives, and sometimes functional genitives are not headed by declensional genitives. The morphological and syntactic genitives overlap often but frequently do not coincide.

Wallace provides an excellent outline of genitive functions in his Intermediate Greek Grammar

Here are 29 (768 occurrences) grammatical relations with declensional genitive that are not genitive grammatical relations.
SELECT * from report where (report=''GEN'' OR rcase=''G'') AND greport2<>''GEN ''
SELECT count(*) FROM gcvers5 WHERE report in (SELECT report from report where (report=''GEN'' OR rcase=''G'') AND greport2<>''GEN '')


Here are 15 occurrences of genitive grammatical relation by prepositions APO/EK or by relative clauses (or even an articular adverb):
SELECT a.* FROM gcvers5 a,report r WHERE a.report=r.report AND r.greport2=''GEN'' AND case='' ''

', 9, 2, 4661);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SZ', N'NPEND', N'nominative pendant, modifier of the resumptive pronoun                          ', NULL, 4, 5, 63);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SZ', N'SSMOD', N'other substantival declensional modifier/object of a substantival               ', NULL, 4, 6, 21);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Ob', N'GCMPB', N'genitive comparative complement of an adverbial                                 ', NULL, 1, 26, 2);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Ob', N'OBJB ', N'object of an adverbial                                                          ', NULL, 3, 24, 39);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Ob', N'THC  ', N'than complement                                                                 ', NULL, 2, 25, 11);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Ob', N'WC   ', N'WS complement                                                                   ', NULL, 2, 23, 158);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Oj', N'DATJJ', N'dative object of an adjectival                                                  ', NULL, 2, 8, 42);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Oj', N'GCMPJ', N'genitive comparative complement of an adjectival                                ', NULL, 2, 9, 69);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Oj', N'GENJ ', N'genitive object of an adjectival                                                ', NULL, 2, 10, 15);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'SZ', N'IDAG ', N'indirect discourse complement of an agent                                       ', NULL, 1, 7, 5);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Bc', N'Bc   ', N'adverbial AN modifying an adverbial                                             ', NULL, 2, 51, 14);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Cs', N'CONJS', N'coordinating conjunction to substantival head                                   ', NULL, NULL, NULL, NULL);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Cj', N'CONJJ', N'coordinating conjunction to adjectival head                                     ', NULL, NULL, NULL, NULL);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'CV', N'CONJV', N'coordinating conjunction to verbal head                                         ', NULL, NULL, NULL, NULL);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'Cb', N'CONJB', N'coordinating conjunction to adverbal head                                       ', NULL, NULL, NULL, NULL);

INSERT INTO [greport2] ([GREPORT1], [GREPORT2], [DESCR], [COMMENT], [CNT_REPORT], [ROWORD], [CNT]) VALUES (N'ii', N'IFRAG', N'independent fragment                                                            ', NULL, NULL, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'ii', N'i', N'i', N'independent                                                                     ', NULL, 1, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Ss', N'S', N's', N'substantival modifier of a substantive/substantivized (genitive, appositive)    ', NULL, 2, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Sj', N'S', N'j', N'object of an adjective                                                          ', NULL, 3, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'SV', N'S', N'V', N'substantival complement of a verb(subject, object, discourse/infinitiv complemnt', NULL, 4, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'SP', N'S', N'P', N'object of a preposition                                                         ', NULL, 5, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Sb', N'S', N'b', N'object of an adverb                                                             ', NULL, 6, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Js', N'J', N's', N'attributive adjectival (substantivizer)                                         ', NULL, 7, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'JV', N'J', N'V', N'predicate adjectival (and object complement adjective)                          ', NULL, 8, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bs', N'B', N's', N'adverbial modifier of a substantive                                             ', N'Bs is the most controversial and objectionable fpair (functional pair). Is it legitimate? Can anything legitimately modify a substantival adverbially? Is not a modifyer of a substantival adjectival (attributive) or substantival (e.g. genitive/appositive) by definition?
An adverb is definied in the dictionary as modifying a verb, adverb or adjective, not a substantival (noun).

fpair=Bs is the least used channel (under 1%)
fpair=Bs is primarily (invented) for conjunctions and particles that modify substantivals but are adverbial 
	adverbial KAI and its accompanying negativess, modifying a substantival.
	WS modifying a substantival
	MEN modifying
SELECT class,lemprofil,count(*) FROM gcvers5 WHERE fpair=''Bs'' GROUP BY class,lemprofil
	
Adverbial KAI is a conjunctive adverb (see report.conjunctv). KAI (class=C) is 90% conjunctive (AND) and 10% adverbial (ALSO). Its conjunctive meaning is usually coordinating two words/structures of the same function under the same headword. The adverbial ALSO function also coordinates two similar words/structures, but not with the same function or headword. Although KAI=ALSO in this function is adverbial, it does not have a verbal headword. So it cannot have the normal channels=B/X/Y.

SELECT b.dncat,b.dnclass,b.report,r.bconjunctv,count(*) FROM gcvers5 b,report r WHERE b.report=r.report AND b.fpair=''Bs'' GROUP BY b.dncat,b.dnclass,b.report,r.bconjunctv
BROWSE LAST FOR report<>''MENS'' AND bconjunctv<>''Y''

********** 31Jul2010 In defense of keeping fpair=Bs even with the alternate unilateral safety valve cx (upfunc=c)
Leedy diagrams MALISTA frankly as a modifier of a noun.
And everyone thinks of it as adverbial.
So the old saw that an adverb modifies a verb, adjective or adverb is crap.
In fact it modifies everything, because the only other thing is a substantival,
and it occasionally modifies that too.
So what is wrong with being honest in the fpair???????????
And saying the thing that everybody is afraid to admit.
', 9, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bj', N'B', N'j', N'adverbial modifier of an adjective                                              ', NULL, 10, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'BV', N'B', N'V', N'adverb of a verb                                                                ', NULL, 11, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bb', N'B', N'b', N'adverbial modifier of an adverb                                                 ', NULL, 12, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bx', N'B', N'x', N'unilateral "conjunctive" adverb                                                 ', NULL, 14, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Cx', N'C', N'x', N'coordinating conjunctive, unilateral                                            ', NULL, 16, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bc', N'B', N'c', N'unilateral conjunctive web dependent (12 AN/EAN report=EVER)                    ', NULL, 13, NULL, NULL);

INSERT INTO [fpairr] ([FPAIRR], [UPFUNC], [DNFUNCR], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'CV', N'C', N'V', N'main or subordinating conjunctive                                               ', N'prior to 21Oct2011, all conjunctions had frel=Cx.
', 15, NULL, NULL);

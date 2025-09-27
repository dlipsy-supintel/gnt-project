INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'ii', N'i', N'i', N'independent                                                                     ', NULL, 1, 3358, 7);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'SV', N'S', N'V', N'substantival subject or complement of a verb(object, discours/infinitiv/pred nom', NULL, 2, 9866, 22);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'SP', N'S', N'P', N'object of a preposition                                                         ', NULL, 3, 4067, 9);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Ss', N'S', N's', N'substantival modifier of a substantive/substantivized (genitive, appositive)    ', NULL, 4, 3656, 8);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Sb', N'S', N'b', N'object of an adverb                                                             ', NULL, 5, 113, 0);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'JV', N'J', N'V', N'predicate adjectival (and object complement adjective)                          ', NULL, 6, 702, 2);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Js', N'J', N's', N'attributive adjectival (substantivizer)                                         ', NULL, 7, 9310, 21);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'BV', N'B', N'V', N'adverb of a verb                                                                ', NULL, 8, 7835, 17);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'BP', N'B', N'P', N'adverbial modifier of a preposition                                             ', NULL, 9, 138, 0);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bs', N'B', N's', N'adverbial modifier of a substantive                                             ', N'Bs is the most controversial and objectionable fpair (functional pair). Is it legitimate? Can anything legitimately modify a substantival adverbially? Is not a modifyer of a substantival adjectival (attributive) or substantival (e.g. genitive/appositive) by definition?
An adverb is definied in the dictionary as modifying a verb, adverb or adjective, not a substantival (noun).

fpair=Bs is the least used channel (under 1%)
fpair=Bs is primarily (invented) for conjunctions and particles that modify substantivals but are adverbial 
	adverbial KAI and its accompanying negativess, modifying a substantival.
	WS modifying a substantival
	MEN modifying
SELECT class,lemma,count(*) FROM gnt WHERE fpair=''Bs'' GROUP BY class,lemma
	
Adverbial KAI is a coordinating adverb (see report.conjunctv). KAI (class=C) is 90% conjunctive (AND) and 10% adverbial (ALSO). Its conjunctive meaning is usually coordinating two words/structures of the same function under the same head. The adverbial ALSO function also coordinates two similar words/structures, but not with the same function or head. Although KAI=ALSO in this function is adverbial, it does not have a verbal head. So it cannot have the normal channels=B/X/Y.

SELECT b.dncat,b.dnclass,b.report,r.bconjunctv,count(*) FROM gnt b,report r WHERE b.report=r.report AND b.fpair=''Bs'' GROUP BY b.dncat,b.dnclass,b.report,r.bconjunctv
BROWSE LAST FOR report<>''MENS'' AND bconjunctv<>''Y''

********** 31Jul2010 In defense of keeping fpair=Bs even with the alternate head-unspecified safety valve cx (dfunc=c)
Leedy diagrams MALISTA frankly as a modifier of a noun.
And everyone thinks of it as adverbial.
So the old saw that an adverb modifies a verb, adjective or adverb is crap.
In fact it modifies everything, because the only other thing is a substantival,
and it occasionally modifies that too.
So what is wrong with being honest in the fpair???????????
And saying the thing that everybody is afraid to admit.
', 10, 231, 1);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bj', N'B', N'j', N'adverbial modifier of an adjective                                              ', NULL, 11, 196, 1);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bb', N'B', N'b', N'adverbial modifier of an adverb                                                 ', NULL, 12, 48, 0);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Bc', N'B', N'c', N'coordinating adverbial EVER modifying a conjunction                             ', NULL, 13, 9, 0);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'CV', N'C', N'V', N'conjunctive modifier of a verbal                                                ', NULL, 14, 4487, 10);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'CP', N'C', N'P', N'conjunctive modifier of a preposition                                           ', NULL, 15, 206, 0);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Cs', N'C', N's', N'conjunctive modifier of a substantival                                          ', NULL, 16, 762, 2);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Cj', N'C', N'j', N'conjunctive modifier of a adjectival                                            ', NULL, 17, 180, 0);

INSERT INTO [fpair] ([FPAIR], [DFUNC], [REPHFUNC], [RDESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'Cb', N'C', N'b', N'conjunctive modifier of a adverbial                                             ', NULL, 18, 30, 0);

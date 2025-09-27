INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'1', N'SV', N'S', N'V', N'substantival complement of a verb(subject, object, discourse/infinitiv complemnt', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'2', N'SP', N'S', N'P', N'object of a preposition                                                         ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'3', N'Ss', N'S', N's', N'substantival modifier of a substantive (genitive, appositive)                   ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'4', N'Sb', N'S', N'b', N'object of an adverb                                                             ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'5', N'Sj', N'S', N'j', N'object of an adjective                                                          ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'B', N'BV', N'B', N'V', N'adverb of a verb                                                                ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'J', N'Js', N'J', N's', N'attributive adjective                                                           ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'R', N'JV', N'J', N'V', N'predicate adjective (and object complement adjective)                           ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'X', N'Bb', N'B', N'b', N'adverbial modifier of an adverb                                                 ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'Y', N'Bj', N'B', N'j', N'adverbial modifier of an adjective                                              ', NULL);

INSERT INTO [rchan] ([RCHAN], [FREL], [UPFUNC], [DNFUNC], [RDESCR], [COMMENT]) VALUES (N'Z', N'Bs', N'B', N's', N'adverbial modifier of a substantive                                             ', N'Z is the most controversial and objectionable rchan (functional pair). Is it legitimate? Can anything legitimately modify a substantival adverbially? Is not a modifyer of a substantival adjectival (attributive) or substantival (e.g. genitive/appositive) by definition?
An adverb is definied in the dictionary as modifying a verb, adverb or adjective, not a substantival (noun).

Rchan=Z is the least used channel (under 1%)
rchan=Z is primarily (invented) for conjunctions and particles that modify substantivals but are adverbial 
	adverbial KAI and its accompanying negativess, modifying a substantival.
	WS modifying a substantival
	MEN modifying
SELECT class,lemprofil,count(*) FROM gcvers5 WHERE rchan=''Z'' GROUP BY class,lemprofil
	
Adverbial KAI is a conjunctive adverb (see report.conjunctv). KAI (class=C) is 90% conjunctive (AND) and 10% adverbial (ALSO). Its conjunctive meaning is usually coordinating two words/structures of the same function under the same headword. The adverbial ALSO function also coordinates two similar words/structures, but not with the same function or headword. Although KAI=ALSO in this function is adverbial, it does not have a verbal headword. So it cannot have the normal channels=B/X/Y.

SELECT b.dncat,b.dnclass,b.report,r.bconjunctv,count(*) FROM gcvers5 b,report r WHERE b.report=r.report AND b.rchan=''Z'' GROUP BY b.dncat,b.dnclass,b.report,r.bconjunctv
BROWSE LAST FOR report<>''MENS'' AND bconjunctv<>''Y''
');

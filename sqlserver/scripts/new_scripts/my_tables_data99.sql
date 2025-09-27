INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'phrase                                                                          ', N'two words or two phrases (defined recursively) joined by the merg/ merger operation.
R:phrase=DR:structure or semistructure, mostly', 66, N'7', NULL, 1);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'syntactical structure                                                           ', N'how words are merged to form phrases and sentences, represented by a tree diagram
R:syntactical structure=DR structure diagram', 66, N'2', NULL, 2);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'merge=join (2 constituents into a phrase)                                       ', NULL, 66, N'-', NULL, 3);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'head                                                                            ', N'in the phrase (binary join) one component is the head.
It is listed first, or drawn first in the diagram.
The head is the key word which determines the grammatical and sematnic properties of the phrase
R:head=DR:head of a structure.', 67, N'Y', NULL, 4);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'projection = headed phrase                                                      ', N'A projection of a head is the head and some of its dependents, though not necessarily all.
(I assume that a projection is a kind of phrase)
[R:projection=DR:semistructure.]', 67, N'Y', NULL, 5);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'constituent                                                                     ', N'one of the two parts that are merged into a phrase
a binary pairwise merger operation combines two constituents together to form a larger constituent', 67, N'Y', NULL, 6);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'complement                                                                      ', N'Radford is vague here.
1. the generalization of the DO
2. the other constituent of the phrase that completes the head.
"The head of a projection/phrase determines the grammatical properties of its complement":
	e.g transitive, accusative', 67, N'Y', NULL, 7);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'determiners                                                                     ', N'The, this, that, 
But see Radford''s failed proof of determiners in gramsourc_critiq.dbf', 41, N'-', NULL, 8);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'qualifiers                                                                      ', N'most, some, many, no, every, all, each, several

qualifiers cannot be stacked like adjectives, and they come first in English
"Both the students" can have a qualifier and a determiner.', 41, N'-', NULL, 9);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'arguments                                                                       ', N'subjects and complements are arguments of the predicate.', 3, N'-', NULL, 10);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'complement clause                                                               ', N'R: complement clause=GC:indirect discourse clause is an example, but GC calls it an indirect discourse object', 4, N'7', NULL, 11);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'5 grammatical categories                                                        ', N'5 grammatical categories     
Verb
Preposition
Noun
Adverb
Adjective', 33, N'8', NULL, 12);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'modifier                                                                        ', N'nouns can modify nouns in compound NP. p34', 34, N'?', NULL, 13);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'complementizer                                                                  ', N'Radford fails to define them but they are subordinators for substantive finite clause:
That, If, (whether?) For (with infinitive)
', 52, N'N', NULL, 14);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'T=Tense-marker (finite aux and TO with infin)                                   ', NULL, 61, N'N', NULL, 15);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'TP tensor phrase                                                                ', N'The TP for finite clause is compatible with Greek.
I also break the periphrastic (infinite) verb off into a substructure.
However, the TO is not Greek at all. It is anti-UG.', 68, N'3', NULL, 16);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'VP=verb phrase                                                                  ', NULL, 68, N'Y', NULL, 17);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'Headedness Principle                                                            ', N'Every syntactical structure is a projection of a head.
This is cool but Radford marginalizes and evades the difficulties of conjunctions that do not even follow this principle.  He does not even include conjunctions in his consideration of grammatical categories!', 70, N'7', NULL, 18);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'Binary Principle                                                                ', N'every syntactical structure is binary branching.
Notice that Radford is cagy about what a syntactical structure is.
The big problem is conjunctions, which he mostly avoids like the plague, even though they are ubiquitous.
', 69, N'N', NULL, 19);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'S=Radford rejects symbol for clau                                               ', NULL, 71, N'Y', NULL, 20);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'T''=X-bar=predicate=intermediat projection(very bad                              ', N'This is the very essence of the difference between a node grammar and a word grammar, and why the word grammar is simpler and more elegant and the node grammar is klutzier. The word grammar is that there is a one-to-one correspondence between words and phrase nodes.  The node grammar multiplies the nodes because it wants to make each one binary.  It is not simpler just because each node has two components in the join. That is just a ritual.  It introduces an extra requirement to arbitrarily decide which component is merged first.  

The tense auxiliary like ARE has two projections T'' intermediate proj and TP the maximal projection: the largest constituent headed by the tense auxiliary ARE. 
[note Radford does not actually define the maximal projection but it is the head plus all its immediate and remote dependents (which Radford does not actually define or name either)(like most CS grammarians, he is warry of giving the non-head constituent a consistent name.)]
Radford knows that this complexity requires justification "why should tense auxiliaries require two different projections?" He gets his authority from the guru (Chomsky 1982 p. 10).
It is a consequence of a principle of UG known as the Extended Projection Principle EPP:
A finite tense constituent T must be extended into a TP projection containing a subject.

[Philosophically this justification is inane because it is just an authoritative restatement of the assertion with no justification]  The DR Grammar rejects it completely because it rejects the binary branching principle.  It is a lot of useless complication that causes extra problems.

Of course the EPP principle purporting to be necessitated by UG will make Greek grammarians scoff at his ignorance because Greek does not follow that subject requirement. It is parochial to English. Half of the Greek clauses lack explicit subjects in the clause anyway.  This just represents a collosal failure at the heart of CS grammar.  Why would Greek grammarians adopt this kind of juvenile system?', 72, N'N', NULL, 21);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'minimalist purpose                                                              ', N'"The essential spirit of Minimalism is to reduce the theoretical apparatus which we use to describe syntactical structure to a minimum. "

[This type of thinking is maddeningly irrational.  Can''t he count?  Reducing the number of constituents for each node and simultaneously multiplying the number of nodes is a net zero.  You squeeze the baloon in one place and it bulges out in another. There is no net reduction or simplification, just shifting and hiding.]

Again "because linear information is redundant (in the sense that it can be predicted from the hierarchical structure by simple word-order rules)"
Radford dares to write this following the EEP principle from UG!
But it is pathetically parochial to order-dependent languages like English. It is simply nonsense in an inflexional linguage like Greek. Order is not predictable.', 73, N'N', NULL, 22);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'maximal projection=head and all dependents                                      ', NULL, 72, N'Y', NULL, 23);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'head, dependent                                                                 ', NULL, 87, N'Y', NULL, 24);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'dependency grammar (relations)                                                  ', NULL, 86, N'Y', NULL, 25);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'adjunct vs. argument (=complements?)                                            ', N'GC uses adjunct-complement but rejects argument.
', 87, N'Y', NULL, 26);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'Hudson word grammar conjunction "node"                                          ', NULL, 87, N'N', NULL, 27);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HM   ', N'lexical class                                                                   ', N'6.1
	nominal		subject, complement	roles
	verbal			finite, predicator		process
	adverbial		adjunct				circumsance
	preposition 
	conjunctive
', 0, N'Y', NULL, 28);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HM   ', N'complement of preposition = OP                                                  ', N'GC calls it an object of preposition, not a complement', 0, N'Y', NULL, 29);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'prepositional verb (English) e.g. decide on                                     ', NULL, 114, N'-', NULL, 30);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'(immediate) constituent diagram = phrase structure tree                         ', N'However, note on p118, VV is able to put two words in a single lexical category. 
WARNING: ultimate constituents (terminal nodes) may also branch', 115, N'Y', NULL, 31);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'head, P is the head of PP. head dominates                                       ', NULL, 116, N'Y', NULL, 32);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'branches - the component lines from the CS node                                 ', N'branching nodes have more than one branch (constituent)
non-branching nodes have only one component
', 116, N'Y', NULL, 33);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'ultimate constituents = words = lexical categories = terminal nodes             ', NULL, 116, N'N', NULL, 34);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'syntactical category=non-terminal nodes                                         ', NULL, 116, N'N', NULL, 35);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'4 major syntactical categories=4maj lex cat: N,V,J,P                            ', N'how did the adverb/adjunct disappear?', 116, N'N', NULL, 36);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'Binary Principle. VV rejects it. in CS diagrams                                 ', NULL, 117, N'Y', NULL, 37);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'constituent = node dominating all subconstituents (=DR structure if lex)        ', N'On p117, all the matrix node constituents 
	1.) have a lexical constituent 
	2.) that is also the head of the matrix constituent. 
In this the constituents meet the definition of DR structures.  Only the S=clause does not have a lexical constituent.', 117, N'N', NULL, 38);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'dincontinuous constituent (no-crossing-cond=non-tangling)widely assumed         ', N'He is hesitant and inconclusive on this issue', 118, N'?', NULL, 39);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'intermediate nominal constituent = N''=N-bar                                     ', N'DR grammar focuses on structures (=maximal projections) in 1-1 correspondence with words.  However, the the X-bar would correspond to a DR concept of a semistructure', 122, N'N', NULL, 40);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'maximal projection of the head=N'''' (violates own definition)                    ', N'on p 123 VanValin claimsthat N'''' and V'''' are termed "maximal projections of the head".
But on p131, he uses N'''' for a multiheaded coordinate construction!', 123, N'Y', NULL, 41);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'deverbal nominal = verbal noun phrase                                           ', NULL, 124, N'Y', NULL, 42);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'form class = phrase (name)?                                                     ', NULL, 124, N'N', NULL, 43);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'x-bar schema                                                                    ', N'XP=X'''' (maximal projection)
(Spec)+X'' (det/aux)+intermediate projection
	(Mod)+X'' (adj/adv)+intermediate projection
		(CMPL)+X (argument/DO/GEN/adjPP)+lexical category, e.g. Verb/Noun
		
SPEC = determiner/possessor
Maximal projection

SPEC	MOD	N		P	DET	N
Det		Adj					
the		long	proof	of	the		theorem
Aux		Adv		V			DET	N
has 	quickly	proved		the		theorem', 125, N'N', NULL, 44);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'sentense S=clause                                                               ', NULL, 131, N'N', NULL, 45);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'AUX includes TO (Radford does same)                                             ', NULL, 134, N'-', NULL, 46);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'negative is adverb                                                              ', NULL, 135, N'Y', NULL, 47);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'nul-complementizer (imitating the relative pronoun)                             ', N'This is the clever immaginary trick that Radford uses to avoid placing the verb over the relative pronoun or vice versa and still amazingly hold the headedness principle and the maximal projection of the head.', 227, N'N', NULL, 48);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'relative pronoun who/what is defined as a complementizer!                       ', N'Anyone in Greek knows that the relative pronoun is declensional because it plays various substantive roles. A complementizer is not an inflected word.
Who is even one of the inflected words in English.  Calling what a complementizer in English might be forgivable if VV did not know other languages. But calling inflected WHO a complementizer is just bizarre. He is driven to a desparate solution by some other shaky assumptions he has made and wants to cary through.
', 135, N'N', NULL, 49);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'ultimate constituent--word                                                      ', NULL, 20, N'N', NULL, 50);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'immediate constituent--dependent structure                                      ', NULL, 20, N'Y', NULL, 51);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'interruption definition of constituent (=non-tangling)                          ', N'This grammar is good according to its author because its coherence gives evidence that the lines of separation have been drawn in the right place, (although of course it is a non-normative grammar and as an orwellian grammar, by definition it would not be right to characterize right as a normative word.)

A constituent "can be anywhere in the clause it modifies, provided that it does not interrupt a constituent."
This is quite parochial to English and does not apply nearly as much to Greek.
', 20, N'N', NULL, 52);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'syntactical category (= lexical class/category)                                 ', N'Parts of speach

Syntactic category is a spectacularly inappropriate (and offbeat) term for parts of speach because the lexical class/categories stress the fact that these are word properties, more or less independent of syntax.
The term does contain a grain of truth in that the actual parts of speach are essentially proto-function anyway. But the term still muddies the water along the continuum from lexical class to contextual function.

noun
verb
adj
adv
prep
determinative
subordinator
cordinator
interjection
', 22, N'N', NULL, 53);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'phrasal categories                                                              ', N'clause 		(no def. example with finite verb. my guess is that the example is misleading)
verb phrase 	VP
noun phrase 	NP
nominal 		Nom (this is the intermediate projection minus the determinant)
adjective phrase AdjP
adverb phrase AdvP
prep phrase	PP
determinative phrase DP
', 23, N'Y', NULL, 54);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'clausal head (HP does not have one)                                             ', NULL, 23, N'N', NULL, 55);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'grammatical functions                                                           ', N'HP is a structural grammar, not a relational grammar. As such, for HP, "grammatical functions are the roles the constituents play in the larger units that they belong to."
Unit, belong, in, are set terms--phrase terms.  HP is a phrase grammar. Hierarchy is a mere matter of cities in counties in states in countries in worlds in galaxies.
In contrast, in the DR grammar, functions occur in pairs inside binary, word-word relations, which in turn, define the same phrases that the phrase grammars start with as their primatives. To be specific, in structural grammar a grammatical function may or may not relate to a particular partner word. The modifier probably does. But the subject or DO or predicator function relates to the constituent as a whole.  However,mitigating the absolute setness of this onesided picture, CS node grammarians have sometimes half hartedly smuggled back headedness and binary joins into their system, which can often imperfectly reintroduce the equivalent of binary orderdered relations which are the building blocks of the relational grammars like DR grammar.
', 23, N'N', NULL, 56);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'does every phrase have a head and dependent(s)? HP is cagy.                     ', N'Heads and dependents
There is a set of functions that to a large extent apply in the same way withing all phrasal categories. The first division we make is between head and the various dependents that can combine with it.

[here we see HP introducing an idea, that often applies, but probably sometimes does not apply]  Absolute commitments are foreign and virtually impossible for baby boomer romantics.  They are very fussy about masses of detail, but hate to be pinned down in case they want to change their mind.  Fluid ideas are fun but rigid consistency is rigor mortus, and work.

', 24, N'N', NULL, 57);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'objective genitive is called a complement                                       ', NULL, 24, N'Y', NULL, 58);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'adjectival relative clause is called a modifier                                 ', NULL, 24, N'Y', NULL, 59);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'article is called a determiner                                                  ', NULL, 24, N'N', NULL, 60);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'head governs complements                                                        ', N'The term governs is way too vague. GC rejects complements in this sense as too vague.
', 24, N'Y', NULL, 61);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'dependent of a head = complement of a head (implicit)                           ', N'Terrible language, rejected by GC.', 24, N'?', NULL, 62);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'determiner (determinative, article, possess gen)                                ', NULL, 24, N'N', NULL, 63);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'non-headed constructions: coordinate and supplemental                           ', N'This is a very good explicit exception list.
I only wish HP could state that it is exhaustive.
That would tighten down their system.

How does the DR differ?
DR does not bunch the coordinated conjuncts into a phrase represented by a node before tying it up to its head, the way most CS diagrams do.
DR avoids the coordinate node, or compound phrase or conjunctive construction or whatever you want to call the non-headed word group.
Instead, each conjunct sib reports directly to the ', 24, N'Y', NULL, 64);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'singulary/binary branching (if the phrase/constituent has 1 or 2 words)         ', NULL, 24, N'Y', NULL, 65);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'is a clause a structure? maybe.                                                 ', N'HP has some strong statements here. But they are still ambiguous, and actually inaccurate.
He says "Sentence is not a  syntactical category term comparable to clause, and does not figure in our constituent structure representation.
This is a very poor sentence. We do not care what figures in. We want actual definitions.
Suppose that a sentences is a set of one or more coordinated main indepnedent clauses (as it is usually defined).
Syntax includes hypotaxis and parataxis, subordination and coordination.  So the coordination aspect of the compound sentence is certainly a syntax matter. So his actual statement is wrong. Now if HP is trying to say that a clause is strictly hierarchical and single headed, than that would be a very good thing. But then instead of beating about the bush, he should come rignt out and be much more articulate and precise about it so that we do not suspect a left turn somewhere up ahead.

HP is right in stating that the refusal to distinguish fully and precisely between sentence and clause is maddeningly pervasive in the grammatical literature. I hope he is on the right track to doing better, even though he is not off to a good start in the clarity department.
', 24, N'?', NULL, 66);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'clause includes participial and infinitival phrases (shown by example)          ', NULL, 47, N'N', NULL, 67);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'gap=placeholder for the DO relative pronoun                                     ', N'see prenucleus for the misuse if the imaginary gap in HP relative clause modeling.

But note that HP is so enamored with this gauche idea that he has spread it to "explain" inversions in interrogative sentences as well (p.50). He does not know that inversion is not a regular or necessary interrogative strategy in Greek.', 49, N'N', NULL, 68);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'prenucleus position (the whole HP rel pron model is very bad) major issue       ', N'According to HP, the prenucleus position is the relative pronoun before the subject of the relative clause (in English of course, because all this has no relevence to Greek. there is no prenucleus position or nucleus in Greek.) HP continue, "Within this nuclear clause there is no overt object present. But the prenuclear WHAT is UNDERSTOOD as object, and this excludes the possibility of inserting a direct object after BOUGHT...We represent this by having the object realized by a GAP, an abstract elementthat is OCINDEXEDwith WHAT (i.i annotated with the same subscript index here ''i'') this DEVICE indicates that while WHAT is in prenuclear position, it also functions in a secondary or derivative sense as object of bought."

     "Note that it would not be satisfactory to replace the ''prenucleus'' label by ''object'' and simply dispense with the object element on the fight of BOUGHT. Functions we have said, are relational concepts and ''object'' is a relation between an NP and a VP construction. Directly labelling WHAT as object would not show that it is object of the VP headed by BOUGHT. This can be seen more easily by considering such an example as "what Max said Liz bought". What is in prenuclear position in the clause whose ultimate head is the verb said, but it is understood as object of BOUGHT, not SAID. "

     Not a single one of these sentences is true in Greek or makes sense. The position of the relative pronoun was set thousands of years ago and has not changed. It is not influenced by where modern English grammarians, who do not root the language in its history, think it should go. From the Greek perspective, lacking the order restraints and having the inflexional signals, it is extremely difficult to comprehend the difficulties that HP sense and that motivate them to invent this incredibly elaborate, complex, imaginary solution for some kind of problem that does not even exist in Greek.  Certainly there is no problem in Greek making the DO go in front of the clause or any need for a gap or a prenucleus or a coindex or other subscript or other annotation.  Greek would not be "dispensing" with what was not there in the first place anyway.  What is apparently unthinkably unsatisfactory to PN appears quite normal in Greek: the DO precedes the subject. And actually, if you read English poetry or archaic or Scottish writing, fronting of the DO is a very common and comprehensible syntactical phenomon.  Lots of children who grew up listing to the King James Bible at church understand it quite readily. The second relative clause that NP produce also presents no difficulty at all in Greek and really none to the average King James reader who is used to fronted direct objects. It does not demonstrate the insurmountable difficulty that NP allege with labeling WHAT as the DO or identifying the DO head.

The DR grammar has such a simple solution: the whole substantive relative clause functions as the DO, not just the WHAT word.  The relative pronoun WHAT is obviously the DO of SAID. But the whole clause (what Max said) is the DO of BOUGHT. In that way SAID is the immediate head of WHAT (the one that governs its accusative case) and WHAT does not need any antecedent since substantive relative clauses are indefinite. WHAT is not the DO of BOUGHT, as HP supposes that it must be. (WHAT Max said) is the DO of Bought. In that way BOUGHT is the remote head of WHAT, just as SAID is its immediate head. Here is the diagram:

1	what	DO		->3
2	Max	SUBJ	->3
3	said	PRED 	........DO	->5
4	Liz		SUBJ	->5
5	bought	PRED	...........................Sentence.
This 5-word sentence contains only one word-group besides the whole independent clause, namely the relative clause "what max said" which functions as the DO of BOUGHT.  That is all there is to it. There is no gap or prenucleus or moving or deleting or tangling or disorder or any problem requiring anything imaginary or pretend to solve.  Perhaps HP never considered making the verb SAID represent the relative clause and having the whole relative clause play the substantive role of DO.  They need to get out of the CS rut.  The hypercomplex "solution" they present is pretty much identical to Radford''s movement theory mutatis mutandis. But the DR solution is completely in keeping with the rest of grammar when it calls an indirect discourse content clause the (substantive) DO of the discourse control verb. In the sentences "Liz knew that Max won" or "Liz knew what Max won", "that Max won" and "what Max won" are indirect discourse clause that serve as the object of "said".  In the one case the discourse clause is a content clause and in the other case it is an interrogative clause that substitutes for the relative phrase "the thing that Max won".  The point is that the whole clause "that Max won" is regularly considered a discourse and it does not need to come as a surprise that the whole relative/interrogative clause "what Max won" may similarly serve as a substantive DO.  Consider the sentence "Whoever came first he rewarded."  Of course we do not think that "whoever" is the DO of rewarded. What is the DO of transitive rewarded? Naturally it is "whoever came". "Whovever came" is a substantive relative clause, which, as a whole clause plays the role of DO, IN SPITE OF THE FACT THAT "whoever" is nominative and would need to be accusative "whomever" if it were the DO.  "Whoever" CANNOT BE the DO. So why does HP insist that "what" by itself needs to be the DO. It is not. The real DO is the whole relative clause. In Greek this is particularly obvious because either substantive or adjectival relative clauses are exactly equvalent to substantive or adjectival participles.  In Greek we would say "The-coming-first (accusative) he rewarded. The whole accusative phrase "the coming first" is obviously the DO. In the same way the whole indefinite substantival relative clause "whoever came first" is the DO.  This is so obvious in Greek with its conspicuous cases.  English had all the cases too. And it still has some of them. And its relative clauses still preserve the original Indoeuropean order. The whole thing is rooted in classical understanding, and modern Grammarians have nothing to contribute. They do not even relate to its origens or respect them.  

It should be noted that although prenucleus is not a term in Trask, gap is.  And the movement model of Radford is virtually identical only animated. Huddleston inherited a large background of thinking on the relative clause subject from his CS milieu.  It is in the air.  Van Valin had a very cluged relative clause model. And Huddleston''s was very poor, basicly putting the DO over its verb!  What could they have been thinking? In all the I.E. languages the antecedent imposes the gender and the number on the relative pronoun, and the relation with the clausal verb or preposition imposes the case. Conspicuously the relative pronoun has two heads. And conspicuously the solution for two heads in a hierarchical system is up the chain of command: one is more immediate and one is more remote.', 48, N'N', NULL, 69);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'cononical form of the clause=finite                                             ', NULL, 51, N'N', NULL, 70);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'complex intransitive (HP horrible name for the common OC)                       ', NULL, 53, N'Y', NULL, 71);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'PP can be a complement of a verb (to me)                                        ', N'In GC an anarthrous PP may not be a complement.', 53, N'Y', NULL, 72);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'select (the verb refer selects the prep TO as its complement)                   ', N'Gerpy jargon.', 54, N'Y', NULL, 73);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'R    ', N'wh-movement (used in R''s relative clause theory)                                ', N'Movement is an imaginary construct used with relative clauses with some strong similarities to GAP used for the same purpose by Huddleston. 
Clunky as they are, both Gap and Movement are industrial strength grammar terms found in Trask.

Movement rule "In a derivatinal theory of grammar, any rule that relates two sequential levels of  representation in such a way that a constituent present in one place at one level is present in a different ;lace at the other level. Movement rules were introduced into syntax by Chomsky (1957)" Used in TG and GB. Virtually all other theories of grammar reject the use of movement rules and there have been suggestions that they could be dispensed with in GB as well.

Note that Radford devotes nearly half of his book to kinds of movement (chapters 5-8 plus other places.)
', 223, N'N', NULL, 74);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'subject is a complement (external to the predicate)                             ', N'Gerpy jargon.', 53, N'Y', NULL, 75);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'V    ', N'subcategorization (complement ideas) like HP select and R license               ', N'Subcategorization is a valid idea in functional grammar, approved by GC.
GC uses the term "license" but rejects "select"', 156, N'Y', NULL, 76);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'external dependents (JPPOS)                                                     ', N'These attributive modifiers precede the article', 55, N'Y', NULL, 77);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'peripheral modifier                                                             ', NULL, 55, N'Y', NULL, 78);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'HP   ', N'fused heads (see EREL) substantival adjectives                                  ', N'This is apparently gerpy nonstandard terminology when used this way. The phenomenon of substantival adjectives or pronouns (elliptically referring to some generic noun, either a dependent, partitive or somewhere else) is common enough, but does not need this garage mechanic name. The term fused does occur in Trask but has a morphological, not syntactical meaning.
', 56, N'Y', NULL, 79);

INSERT INTO [gramsourc_def] ([SOURCE], [GTERM], [GTERM_DEF], [PAGE], [DRCOMPAT], [COMMENT], [PRK1GSDEF]) VALUES (N'OTO  ', N'object complement is called an adjunct                                          ', N'A=adjunct OC, C=complement
Mt 1:20 A
Appears to be a mistake caused by the programmatic algorythm.
', NULL, N' ', NULL, 80);

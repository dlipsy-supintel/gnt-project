INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'conjunctive category                                        ', N'Conjunctions are divided into three:
1. coordinating conjunctions, which connect sib conjuncts of a coordinate construction in a binary manner
2. subordinating conjunctions, which connect two clauses of a different rank.
3. main clause conjunctions, even including subordinating ones like GAR, which point vaguely to a connection with a previous sentence. These are syntactically inert.
In addition to report conjunctions, there are other connections such as the men group, or asyndeton connections.
Also there are "adverbial" conjunctions ALSO that connect two words more loosely.

Difference between general connections and proximal/distal relations (example predicate subject)
Conjunctions facilitate connections, but connections more often occur without conjunctions than with them.  
Connection and association are generals word that may indicate nothing more than membership in the same phrase.
In contrast, in the word grammar, proximal and distal relation is a hierarchical binary connection between a dependent, representing its structure, and its head.  These particular associates or partners are ordered or differentiated. They are not merely fellow members or parts of a phrase.  In the noun-adjective or noun-article relation, the noun dominates morphologically because it imposes its parsing on the adjectival or articular ending.  In the verb-adverb relation, the verb heads because of its power and complexity and because of the adverb''s contingency.  In my system, there is no subject-predicate relation unfortunately, because the predicate is a construction, not a word or structure. The predicate is defined derivatively as the VP minus the subject structure. The subject and predicate have a connection as the two parts of the partition of a clause (or to some extent an infinitival VP), but they do not have a proximal relation in the word grammar sense.

***
Coordinating conjunction
The coordinating conjunction identifies connection between two words: the conjuncts before and after the conjunction.  It is clear that this is not a hierarchical relation like a verb having three DO''s because if there are three conjuncts to connect then there are at least two conjunctions.  In Greek, neither one of the conjunctions relates to the whole coordinate construction the way the verb relates to the three DO conjuncts, although in English one conjunction may serve all three conjuncts. So it is clear in Greek that the conjunction is essentially a binary connector, not a group connector or superior, although it occasionally serves as such.  Therefore, the conjunction can not be the superior of the conjunct. It cannot be the subordinate of both of them either. It cannot connect two superiors because each word has only one superior. Therefore, in this respect, the before and after pointers of the coordinating conjunction should be non-hierarchical, extra-hierarchical (outside the hierarchy).  But that solution violates another requirement of the hierarchical relations (hdptr), namely that all the subordinates via the chain of command be members of the structure. The only member that is given a regular anomilous status, the extrinsic status, is the dependent coordinating conjunction. All the other more remote conjunctions down the laddar are intrinsic. The intrinsic/extrinsic status of the coordinating conjunction depends on its proximity to the structure definer.  Even if the two lateral connections of the coordinating conjunction are identified (antpt or conjptr, and hdptr), the hierarchical relation of the conjunction needs to be identified explicitly in the regular hierarchical place for the purpose of identifying phrasal membership.

***
Subordinating conjunction
Subordinating (clausal) conjunctions are quite different from coordinating conjunctions because they connect elements at two different levels and as such in some respect seem to be connected with two VP''s of different levels.  Even though the conjptr identifies the higher level VP, the proximal hdptr hierarchy does not connect the higher VP immediately to the subordinating conjunction.  Coordinating conjunctions do not intervene hierarchically between the connected words but subordinating conjunctions do. It seems intuitively that the dependent clause verb should have hdptr pointing to the conjunction and the conjunction should have hdptr pointing to the superior clause verb.  It is anoying to find the conjunction that joins the two placed under the lower one. 

However, the hdptr of the conjunction, unlike the other 6 lexical categories, only indicates structure membership, not hierarchical order.  The subordinating conjunction is a member of both groups. Since hierarchy exists largely outside any conjunctions, conjunctions are outside the regular hierarchy. Coordinating conjuncions form a lateral web connecting sibs.  Subordinating conjunctions form a parallel web between clauses of two levels. The actual conjunctive relation, mediated by the conjunction, is expressed by conjptr-hdptr as found in the conjunction row.
', NULL, N'    ', 52, NULL, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'discourse structure, discourse expression                   ', N'A discourse expression is a set of words in an independent clause that is considered the direct or indirect discourse and is controled by a single control word, usually a verb of communication or perception.
The discourse expression is not necessarily a structure or uninterrupted.
The extended discourse expression contains any subsequent sentences that continue the original expression and are conceptually, though not syntactically, controled by the initial discourse control word.


Aug 08
MT 8:8 O EKATONTARCOS EFJ "OUK EIMI IKANOS.. ALLA MONO EIPE LOGw KAI IAQJSETAI O MAIS MOU"
EFJ is the discourse control word
The three coordinated discourse structures (main clauses) of EFJ are:
OUK EIMI IKANOS..    (headed by EIMI)
ALLA MONO EIPE LOGw  (headed by EIPE)
KAI IAQJSETAI O MAIS MOU (headed by IAQJSETAI).
All the words in all 3 structures have EFJ as their discourse superior (their quot1 points to the gntnum of EFJ).
(EFJ is the head of EIMI, but not of IKANOS).
The discourse expression for EFJ includes all the words in all three discourse structures, but not EKATONTARCOS or EFJ, which are a non-discourse part of the EFJ structure.
Quot1/quot2/quot3 identify all words of the discourse expression, whether dependent or extended.  The discourse expression may be a structure, either full or bare, or a coordinate construction, but is not necessarily any of those.

Independent and dependent discourse structures.
A discourse structure is a structure whose head has a discorse identifier.  There are 3 discourse identifier:
1. 	report$''DD   ,ID   ,IDN  ,IDNA ,SUBJD,PNIDN''  (including all instances of phras2=''FRAG'' ) [dependent]
2.	discours>'' '' [dependent]
3.	eqptr>0 [independent] (rarely eqptr2>0, also independent)
If eqptr>0, the discourse is independent (hdptr=0) and eqptr points to the discourse control verb in a previous independent structure (isn).  Otherwise, the discourse is dependent (hdptr>0) and hdptr points to the discourse control verb.  

Discourse expression.
A discourse expression of a discourse control verb consists of all the words of all the discourse structures whose heads have that discourse control verb (see the 3 discourse identifiers above), except report=AC/AQ are exempted from the expression as are any supressions coded by qnot=1. So there there are sometimes words in a discourse structure that are not in the discourse block.  The discourse block is the purpose of the system.  For direct discourse it would be in quotes.  The discourse structure is only a mechanism to define and identify the block. 

Levels of discourse and discoures block identifiers.
Discourse can occur within higher a level discourse, up to 3 levels. (He said that they heard that) The discourse words of a block are identified by discptr.prg automatically placing the discourse control word gntnum in the proper level: quot1/quot2/quot3.  All discourse in quot2/quot3 is dependent (hdptr>0 and hdptr=discourse control word gntnum) (except the very rare eqptr2).   Normally all the members of a discourse structure are part of the discourse block, identified by the gntnum of the discourse control word.  At the first level, this gntnum is placed in the quot1 of each word of the discourse block by discptr.prg. Second and third level discourse is placed in quot2 and quot3.  The discourse block usually starts in the discourse control word isn as dependent (but not always). Then it may extend to subsequent isn''s as independent. The independent isn may be in the same senp or a different one,and the block may extend over whole chapters.  Although the block is contained in the set of the discourse structures, there may be suppressed words that are in the discourse structure but excluded from the discourse block. These are marked by qnot=1 or by report=AC or report=AQ.

', NULL, N'    ', 102, NULL, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'rules of the FGEGNT grammar                                 ', N'The GNTGC (dependent relation) Grammar is a word grammar (focusing first on functional binary hierarchical relations between individual words) that also focuses on diagramming the sentence and finally focuses on the phrases created by these relations.

1. every word in the NT, except independent words, is a dependent (=subordinate) and has
	a. a unique head 
	b. a unique grammatical relation (with that head). this dependent relation is binary and ordered.
	c. a grammatical function toward its head, the function being a property of the relation (each relation contains 2 partners and 2 functions)
	d. a class (parts of speach, and category)
	e. a (dependent) use relating the category to the occurance function since words sometimes function differently from their category
	f. a head head component function (from the head down to the dependent), the dependent and head component function-pair identifies one of the 13 functional relations.
	(the relation is a heavily developed feature of the GNTGC in which both partners play a significant role)
	(in contrast, grammatical relations are typically to phrases, or have an abstract unspecified partner.)
2. every word heads and defines a structure, consisting of itself and all its dependents. A structure corresponds to a maximal projection in CS X-bar theory.
	words with no dependents are basic and their structures are only technical
3. following point 1, every word with a dependent is a head of each head relation with each of its dependents
	following point 2, the word is also the head of its structure consisting of itself and all its dependents and all remote dependents down the chain of command.
	the dependent relations form a chain of command in which all but the basic and independent words play both the dependent and head uses.
	each structure has only one head. there is no multiheaded structure. (this follows from the definition of a structure),
	e.g. if the clause is a structure the verb must be over the subject or the subject over the verb.
	no word can head more or less than one structure. (this follows from the definition of a structure) 
	(this eliminates all CS and Reed-Kellogg (RK) systems from being word grammars)
	the structure head represents its head.
	structures are phrases that contain words and they also contain other structures. (this follows from the definition of a structure)
	the second superior of the structure is the head of the structure head.
	the relation between the two words is the same as the relations between their two structures
	and is also the same as the relation between the dependent structure and its second superior
	and is also the same as the relation between the dependent word and its matrix.  This is what head representing its structure means.
4. the GNTGC is necessarily verb-dominant. There is a one-to-one relation between finite verbs and clauses. The verb heads the subject.
	there are no compound predicates in the clause. (the so-called compound predicate is just a compound clause with a shared subject).
	The verb of the subordinator clause heads its subordinator. Subordinate clauses usually relate directly to their head clauses.  Special provisions are made for coordinating conjunctions and their conjuncts since coordination is antihierarchical. 
	Coordination is essentially a secondary, word-economy (elliptical) phenomenon.
5. coordination (parataxis) inherently violates hierarchy (hypotaxis). coordinate constructions (multiheaded) cannot be structures (single-headed),
	without a dubious sytax model change that makes the first conjunct the representative and head of the second one.
	All systems need to model conjuncts and coordinate conjunctions.  GNTGC does this by individually subordinating each conjunct directly to the common head and subording the conjunctions to their individual conjuncts. For example the compound subject does not function as THE subject structure as it does in most other systems.



How does the GNTGC compare to the CS node grammar trees and the traditional Reed-Kellogg syntax diagram, and how do Lexham and Opentext fit in with those three systems? 

Features						GNTGC,  Reed-Kellogg,	Radford CS	X-bar,		OpenText,	Lexham
---------------------------------------------------------------------------------------------------------------------------------------------------  GNTGC=RK,	Logos=CS
tree lines join words/phrase-nod	word		word				phrase			phrase		phrase		phrase
word is hdwd of 2 phrase-nodes	no			no					yes				yes			yes			yes
claus headed by particip/infin		no			no					yes				some		yes			yes
head over dep physically			yes			yes if hdwd exist	no				no			no			no (secret hierarchy)	
noun over adj  physically			yes			yes 				no				no			no			no
---------------------------------------------------------------------------------------------------------------------------------------------------  GNTGC=Radford,	Logos=RK
Multiheaded phrases				no			yes					no				some		yes			yes
Verb over subject	theoretically	yes			no					yes				some		no			no
verb over subject physically		yes			no					no				no			no			no
all words have head				yes			no					yes				some		no			no
verb over object physically		yes			even				even			some		even		even
verb over object theoretically		yes			yes					yes				yes			yes			yes
---------------------------------------------------------------------------------------------------------------------------------------------------  Simplified GNTGC (word-phrase-node 1-to-1)
diagrammed hierarchy = theoret	yes			no					no				no			no			no
more nodes than words			no			yes					yes				yes			yes			yes
---------------------------------------------------------------------------------------------------------------------------------------------------  individual differences
preposition over object			yes			yes					yes				some		no			yes
rel pronoun DO over verb			under		even				yes				some		yes			yes
subordinator over verb			no			yes					yes				some		yes			yes	
rel claus must have rel pronoun	yes			yes					yes				yes			yes			no
article over noun					no			no					yes				some		no			no
determin/demonstr over noun	no			no					yes				some		no			no
coord conjunctn over conjunct	under		over				under			various	even		even
conjuncts parallel					yes			yes					no				yes			yes			yes
binary branching					no			no					yes				some		no			no
Mostly OpenText=Cascadia.

The word grammar is the simplest (the smallest number of phrase nodes) and most consistent.  The Reed-Kellog along with OpenText and Lexham have both single-headed and multi-headed phrases in the diagram. Many X-bar trees also have this with conjunctions. GNTGC and Radford only have single-headed phrases.  All of the systems except GNTGC and Reed-Kellog allow a word to head more than one phrase at different levels.  Only GNTGC keeps the physical diagram hierarchy consistent with the theoretical hierarchy.  Only GNTGC has a one-to-one relation between words and phrases (and their nodes). (In all node grammars, including all CS grammars, the hierarchy connects phrase nodes and nodes take on a phrase life of their own that does not exactly correspond to indivisual words.)

******old verbage below
A word grammar like the GNTGC is fundamentally different from a node grammar and from the traditional Reed Kellogg organization.  OpenText and Lexham are two different blends of the node grammars and the Reed Kellog, but neither is like the word grammar.  In the word grammar every phrase is represented by a single word. The tree structure lines always join words. In a node grammar, like Radford''s (Minimalist Grammar) and the dominant X-bar theory constituent structures taught at the universities, the tree structure joins phrase nodes, which never represent individual words, but often have heads.  The same word may be associated with more than one head.

like Lexham or Opentext   Those grammars create multiheaded phrases that go in the hierarchy.  
For example, the subject and predicate are joined in the CS clause, but the clause lacks a unique head. Likewise, a multiheaded compound DO reports to its head verb.  Such multiheaded components are represented by a node rather than by a word, as in the word grammar. Likewise we often see one word heading two different phrases in the CS diagram. 


For example, a noun may be joined with an adjective into an N-bar phrase. Then that phrase may be joined binarily with an article to find the NP phrase, the maximal projection. The same noun is head of both phrases, at different levels, a complexity that cannot happen in the word grammar.  In the Reed Kellog diagram we see the clause line placing the subject and verb and its complements on the same (non-hierarchical) level. This is essentially a multiheaded organization.  The word grammar hierarchy is simpler and more consistent in its organization than either the CS node grammars or the traditional Reed Kellogg organization, but it represents the same information.  It will also be noted that only the GNTGC diagram is fully hierarchical.  The Reed Kellogg diagram is obviously not hierarchical in its clause baseline.  The CS diagrams all have the strange pecularity of putting the adjective on the same level with its head. Neither the Lexham nor the Opentext diagrams fully conform to the traditional CS diagram nor to the Reed-Kellogg. They mix some features of both.  But both are hierarchically incomplete because they fail to connect some of the parts of the sentence hierarchically. Some parts hover indecisively.
	
', NULL, N'R   ', 119, NULL, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'form class                                                  ', N'Classes in GNTGC are form classes, unlike the Gramcord classes. They are lexical, morphological and functional, unlike the Gramcord classes.

GNTGC CLASS/CATEGORY are morphological (form class), lexical, functional. Each class has one unique category.
Morphological:	Class is based on morphology over function (neuter adjectives used as adverbs still have the class/category = J, not B as in Gramcord) Each class has only one category, but cat=V has 3 morphological classes f/n/p. cat=P has class=P/M
				cat=S has class=N/O, cat=J has class=J/A/o.
				So they are called FORM CLASS and FORM CATEGORY. (morphological=form)
Lexical:			Each lexeme has only one class/category (not as in Gramcord)
Functional		Each class/category has only one inherent (predominant) function (not as in Gramcord).
Classical		Each class (morphological-lexical class) has only one category/default function (Gramcord does not use categories).

Van Valin p. 12
"In modern linguistics, the determination of the category of a word is not based on its meaning but rather on its morphsyntactical behavior, i.e. the elements it cooccurs with and the morphosyntactical environment(s) it occurs in. Meaning is not irrelevant to the function of a word, but it does not reliably predict it either. The term which is used to refer to classes based on their morphosyntactical properties is FORM CLASS. 


SELECT gramclas1,lxclass,count(*) from gnt WHERE lxclass>'' '' GROUP BY gramclas1,lxclass INTO CURSOR change_from_gramcord
SELECT gramclas1,count(*),sum(IIF(lxclass<>gramclas1,1,0)) as chang,ROUND(sum(IIF(lxclass<>gramclas1,1,0))*100/count(*),2) as pct from gnt WHERE lxclass>'' '' GROUP BY gramclas1 INTO CURSOR change_pct
Changes from Gramcord to GNTGC were 10% to 33% for O, M, B, I, T.
Changes were below 3% for A, C, J, N, P, V.
The reasons for change were all three: morphological, lexical, functional.

Although category is morphological, lxclass is lexical but not entirely morphological, and CLASS is morphological but not entirely lexical.
Within verbs, morphological and lexical class cannot both occur in the same atttribute so there are two different classes, one a subset of the other.
Class is not lexical because the same lexeme has three different morhological classes.
Functional class is not morphological because the same functional class has three different morphological classes.

LEXEME and the LEMMA.
In conjunction with the morphological-lexical-functional class/category project (converting Gramcord class to GNTGC class/category), many changes were made in the lexeme identifier lemma.  These are recorded in gramcord_change.dbf
Sometimes Gramcord included adverbs and adjectives under the same lemma in grouping comparatives. They needed to be separated.

SELECT a.gramclas1,a.lxclass,count(*),count(distinct b.lemma) from gnt a,gramcord_change b WHERE a.gntnum=b.gntnum AND b.chfield=''lemma'' GROUP BY a.gramclas1,a.lxclass into cursor gramcord_change_lemma_distrib

SELECT a.gramclas1,a.lxclass,b.lemma1,b.lemma,count(*) from gnt a,gramcord_change b WHERE a.gntnum=b.gntnum AND b.chfield=''lemma'' GROUP BY a.gramclas1,a.lxclass,b.lemma1,b.lemma into cursor gramcord_change_lemma_distrib

Definitions
lexical = one something per lexeme. lxclass, cat (function) but not class
	(functional class is lexical but morphological class is not lexical because verbal lexemes have class=f/n/p) 
funcitonal = one function per something. class,lxclass,cat, lexeme (this may be either head or dependent function)
morphological = one of the 5 parsing sets per something. class but not lxclass/cat/lexeme
categorical = one category per something. lexeme, class, function
lxclassical=one functional class per something.	lexime.

Gramcord only has one attribute (gramclass) (plus mood and person) where GNTGC has 4/5 class,lxclass,cat,dfunc,hfunc
Gramclass is not lexical because 100 lemma have more than one gramclass.
Gramclass is not functional/categorical/lxclassical because pronouns are mostly substantival and partly adjectival (in both directions)
	and substantivals may not have any adjectival occurrances.
	(Verbs and prepositions have mixed standard dependent functions but they do have verbal and preposiitonal head component functions).
Gramclass is not morphological because it only n/f/p are all in Gramclass=V, and because adjectival forms are classed as adverbs, etc
				
				class lxclass cat	function	lexeme. nonverbal lexeme (x=yes, N=no, -= identity)
Lexical			N		x	x	x		-			-
Functional		x		x	x	-		x			x
Categorical		x		x	-	x		x			x
lxclassical		x		-	N	N		x			x			
Morphological	x		N	N	N		N			x

rules
Each class has one morphology (see the 5 parsing sets).
Each class/lxclass has one category.
Each class has one lxclass.
Each category has one characteristic function.
Each lexeme has one lxclass/category
Lexeme is morphological (form class) first and functional second.

class is morphological, functional (categorical) not lexical
lxclass is lexical, functional (categorical) not morphological
category is functional, lexical, not morphological

The term form category is sloppy, horrible actually, because category J has two form classes and category V has 3.
And technically even closed  uninflected class=B/I/T are different form classes by lexeme.

**********************
parsing sets (for inflected classes):
7 parsing factors tense-voice-mood-person-number-case-gender
	3 main parsing indicators:
		a. aspect-voice = conjugational.
		b. case=declensional
		c. person=personal
	4 secondary parsing indicators
		tense, mood, number, gender are secondary, and tense is somewhat secondary.
	mood is scondary since infinitive/participle are really only morphological classes, not moods. so it is not really verb-wide.
	gender usually goes with case, but some personal pronouns lack it.
	number is not ever a discriminator since all inflected classes except infintives have it.
	technically tense is not as broad as voice because subjunctive, imperative, optative only have aspect, not tense.

The 5 inflected parsing sets naturally divide words into 6 basic natural morphological classes.
INFLECTED
1	NoJA	case						for N and some O, gender is a property of the lexeme, 
										but for JoA and some O, gender is merely an attribute of the occurance
2	O		case	person
3	p		case				voice
4	n							voice
5	f				person		voice
UNINFLECTED		PMBITC

(N is morphologically differentiated from JAo by having fixed gender.)
(closed classes OoA are morphologiclly differentiated from NJ by lexeme)
(closed classes PMITC are morphologically differentiated from eachother and B by lexeme)
', N'2010-07-22', N'    ', 157, NULL, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'the four main structure name systems                        ', N'Substantival structure/phrase - a structure whose dependent function is substantival up toward its head in its matrix.
Substantive structure/phrase - a structure whoes head has a substantive head component function with one of its dependents.
Noun structure/phrase - a structure whose head is a noun.
Nominal structure/phrase/clause - a clause whose link verb is elliptical.

How does GNTGC terminlogy compare to the industry standards? There are no industry standards. Terminology in the grammar world is an individualistic mess, as Trask explains, in spite of the fact that most people there think that they know preciselely what they are talking about and that everyone else who reads their work will too, without even needing to provide definitions. The industry usually uses the therm phrase instead of structure. (Structure is just a particular well-defined kind of phrase which includes a single head and all its dependents, so you can substitute the therm phrase for structure if you want, if you remember that the therm phrase is more vague than structure) The terms noun phrase (NP) substantival phrase, substantive phrase and nominal phrase all occur frequently in grammar works,  very frequently interchangeably and with definition. This interchangeability is the trouble and source of confusion, because in GNTGC none of them exactly means the same thing as the other, (although they frequently overlap) because there are examples of any of the four kinds that is not one of the other three kinds. Confusing overlap with identity without sorting it out is a sure way to confuse students.

', N'2011-04-10', N'    ', 162, 1, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'lemma, lexeme, inflection, keyword, paradigm lemma          ', N'see ebook f17r5
', N'2011-05-01', N'    ', 164, 5, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'structure/phrase/syntagma                                   ', N'Phrases and syntagmas are specific kinds of structures (the general term).
1. A structure is a word plus all its subordinates (if any) in the the proximal hierarchy.
2. A phrase is a structure considered from the perspective of a.) its lexical category or b.) its dependent function.
3. A syntagma is a structure with dependents considered from the perspective of its default and nondefault head component functions.
2a. The substantive phrase is a structure headed by a noun or personal pronoun and may or may not have dependents.
2b. The substantival phrase is structure with a substantival dependent function in its matrix (i.e. toward its head).
3. The substantival syntagma is a structure with at least one dependent toward which it has a substantival head component function.
TO TRITON (the third time) is a substantival syntagma (because the head component function of TRITON toward TO is substantival) that is neither a substantive phrase (it is an adjective phrase because headed by an adjective) nor a substantival phrase (it is an adverbial pharase because it funcitons adverbially). To put it a different way, the article TO first substantivizes the adjective TRITON so that it is a substantival syntagma in itself, i.e. what some would call (confusingly) a NP. Then the phrase is used adverbially in its occurence in its clause.


lexical category: phrase
dependint funcion: phrase
head component function (with dependent): syntagma

Since there are three different descriptive categories (lexical, dependent function and head component function) of structures and only two terms (syntagma and phrase) and since syntagma does not even describe a one-word (terminal) structures from a head component function perspective, the word "phrase" is doubled up between lexical and dependent funciton and differentiated by the adjectives (verb, preposition, substantive, adjective, adverb, conjunction phrase; verbal, prepositional, substantival, adjectival, adverbial, conjunctive phrase)

TO TRITON is not called an adjectival phrase even though it is headed by an adjective (because adjectival is a function). And it is not called a substantival phrase, even though its head component has a substantival function (because phrase does not describe head component function).

"Substantivized" is a syntagmatic term. Most structures are verb phrases, preposition(al) phrases or substantive (or substantivized) phrases. ', NULL, N'    ', 166, NULL, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'organize vs control vs govern vs head                       ', N'See osc.dbf (organizer-standard-conjunctive)
All lexical and functional categories (lxcat, dfunc, hfunc) are broken into three kinds 
					lexical			functional
	1 organizer 	verb			verbal
					preposition	prepositional
	2 standard		substantive	substantival
					adjective		adjectival
					adverb			adverbal
	3 conjunctive	conjunction	conjunctive
Use comparison (dusc, husc) compares the functional side with lexical category. GNTGC class inherits the OCS breakdown from lexical class which gets it from lexical category, but the other class systems (nomen, traditional, Thrax, Latin and Gramcord) are not under the lxclass-lxcat-OCS system.


*3Oct15 all obsolete below
The term "organizer" refers to one of the three function types, and by extension lexical categories. Verbs and prepositions (verbal and prepositional) are organizer categories. Substantive, adjective and adverb (substantival, adjectival, adverbial) are standard (morphological or functional) categories, in the hierarchy.  A conjunction is in the conjunctive category, either functional or morphological, in the conjunctive web.

The term "organize" refers to words that take objects (verbs, prepositions, adjectives, adverbs, pronouns ) and help impose case or the chief PP''s that a particular verb governs (although here the word take is preferred over govern). 

Verbs also CONTROL DISCOURSE. A verb is either licenced as a discourse control verb or not (some are licensed for infinitival discourse and some for noninfinitival, but crossover is rare). Other words besides verbs are sometimes discourse control words. Subordinators also GOVERN moods, although subordinator is functional, not strictly morphological term.

The term head refers to the head partner of a head-dependent relation between two words, especially a grammatical relation. The verb heads its object. The substantival heads its attributive or genitive modifier/adjunct. The gramatical relations are a division of the six functions. This head-dependent relation also identifies the head component and dependent component in a structure.

The dependent in an organizer or standard relation is subordinate to the head. However dependent in the conjunctive web mearely means "in" the structure, not  really subordinate. The subordinator is IN the clause as a marker to mark the clause as a subordinator clause, but is not really subordinate to it because it governs the clause mood. The coordinating conjunction is "in" the conjunct but not subordinate to it. It is between two conjuncts in the conjunctive web. 

Most head-dependent relations have a dominant partner, the head. But the coordinating relation, the conjunct head only contains the coordinating conjunction as a marker to mark it as a conjunct, it does not organize it. In the tree, the coordinating conjunction may occupy a place below the conjunct in space-crunched diagrams, but conceptually it occuries a place in a web between two conjuncts. in the tree, the subordinator may occupy a place below the verb, meaning that it is IN the clause as a marker, but conceptually it actually occupies a place above the verb in the conjunctive web connecting the verb to its head. Graphically it would ideally be placed (in parentheses) right IN the middle of the connector edge rather than at a node end, if there were nice graphic technogology to render that image.

Prepositions and prepositional adjectives and adverbs GOVERN cases. Verbs GOVERN favorite prepositions that intermediate intermediated complements. Transitive verbs GOVERN cases for dative or genitive instead of accusative. 



', N'2015-03-10', N'    ', 170, NULL, N' ', NULL);

INSERT INTO [dterm] ([DTERM], [DEFINITION], [REVDATE], [REVTYP], [DTID], [CC], [TERMTYP], [IMPORT]) VALUES (N'conjunctive lexeme                                          ', N'a conjunctive lexime, or conjunctive for short, is a conjunction or a lexeme used conjunctively (lexeme.conjtyp>'' ''). Nonconjunction conjunctives have class adverb, particle or improper preposition.

', N'2017-05-19', N'    ', 173, NULL, N' ', 5);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'see synonym (Lexical) licensing.
', N'(lexical) government                                                                                                                                  ', 1);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'colnam=uslinkag  (hfunc,cat,dfunc) (low head component function, category, dependent function)
a classification of the relation between two relations, helping to identify oddities.
see definition.term="hfunc match, correspondence" for the 3-part attribute uslinkag', N'category-function2 triattributes                                                                                                                      ', 2);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'A chain (of command) is a terminal word plus all its superiors. A chain is the union of a series of one or more head-dependent pairs without interruption from a terminal word up to an independent word. The number of words in a chain is the rank of the terminal word plus 1.
The independent structure is the union of its chains.

The chain is named by its terminal word. The independent structure with five terminals has five chains.
All the words above a particular member word in a chain are its direct superiors, and all the words below are its direct subordinates.
The immediate word above the member is its head and the immediate word below the member in the chain is its dependent.

System observations:
Chain is a theoretical concept in FGETNT, usful for placing concepts like rank, superior, subordinate, remote, immediate, relative rank in context. However a chain column (or terminal column) could not be normalized in any existing table like hierpair. There there is no chain column or table in GNTGC because chain is not an operational feature of GNTGC used in constraints as rank is. There is a huge number of chains, and the average word is in 6.77 different chains and some words are in hundreds of chains. And that is only absolute chains (in independent structures). The number of relative chains in substructures would be much larger.




Substructures are composed of relative chains, from the head down to the terminal. 
The relative chains is a subset of a chain containing a terminal word but no independent word. The chain contains a terminal at the bottom, but the head of the relative chain is the head of the substructure. The substructure/component is the union of its relative chains. The GNTGC does not produce a relative chain table because it is even more intractable than a chain table.


Independent, terminal , chain and rank are absolute terms in the NT, but dependent, substructure, component and subordinate are relative terms.


Sql to generate the chain member table. (essentially a betweenness concept).
SELECT a.gntnum as hdntwdnum,a.subgntnum as ntwdnum,b.subgntnum as terminal FROM hierpair a,hierpair b;
	WHERE a.subgntnum=b.gntnum AND NOT b.subgntnum in (sele hdptr FROM gnt);
	INTO CURSOR chainmemb
SELECT ntwdnum,count(*) FROM chainmemb GROUP BY ntwdnum INTO CURSOR temp1
SELECT avg(cnt),MIN(cnt),MAX(cnt) FROM temp1

', N'chain                                                                                                                                                 ', 3);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'15Jun09 I added revdate/revtype
I removed the word inversion because the relation between two functions is obscure.
I added the distinct function count, functional profile (41), role profile (a summary 12), role type (6).
', N'change history review                                                                                                                                 ', 4);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'CS=constituent structure.
The worst term of oprobium in the CS world is traditional.  Most CS grammarians seem to be heavily adicted to puffing themselves up by looking down on their benighted predecessors as nearly as I can tell.  Origianally the term traditional meant anti-classical.  However, CS has now been around for 40 years, and the later CS innovators are applying the term openly to the old-fashioned earlier CS believers.  Radford warns severely against the traditionalists who cling to the old ways.  He wants then to try to overcome their prejudices that they acquired in their early days 20 years ago when they were trained in the old traditional CS ways.  Huddleston and Michael Horton says the same thing about Reed Kellogg diagrammers. But it is quite clear that Radford is condemning Huddleston and Horton as traditional.  It does not take any brains to figure out that soon Radford will also be relegated to the historic waste basket.  Apply it to yourself. Richard Young thinks he is now in fashion when he adopts the modern CS diagrams.  However, the elete vanguard is now castigating Young as traditional.  He cannot win the game he is playing.  The chances that he can keep up to date is nil unless he keeps reading their stuff and changing his books, and even then the changers are not in agreement.  The CS promoters'' only concensus is on the tree shape.  And contrary to what you might think, the pleas of Radford not to get stuck in the old ways do not refer to minor tinkering.  They are fundamental changes.  So how are they all still called CS grammarians through all these endless rounds change?  (They do not all call themselves this of course. Terminology changes amoung postmoderns is perpetual.)  The answer is the little inverted V''s with the phrase labels.  If you don''t look at the details, all their diagrams have the same look.  In a nutshell, the one thing that none of them ever abandon is the anti-hierarchical tree error.  NT diagrammers are naive to think that they can jump into this arena and be safely in the scholarly vanguard.  They are better off creating their own, inflectional-friendly trees and systems.

 
', N'CS is perpeturally out of date                                                                                                                        ', 5);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The GNTGC word grammar connects words and their phrases directly to eachother with relation lines. The CS grammar connects words to eachother indirectly by lines that intersect at phrase nodes. However, both trees may use nodes above and original-order linear words below.

The word relation is semantically different in the two systems. In the word grammar, relation is an ordered, hierarchical relation, at least in the organizational sense. In the CS grammar, relation merely means undifferentiated connection or association.  (This is historically true in the extreme rebellion against classical grammar, but lately the CS grammarians have budged a little in claiming that constituents need a head and complement, although they typically omit the labels and the identification in the text.) Even in the upper eshelons where node connects to node, which seem hierarchical, the hierarchy is merely egalitarian subset membership, not dominance.  (However in rereading Huddlestone, I discovered that dominance had been smuggled back into the structure, although those actual hierarchical lines were deliberately omitted and in fact the order dimension of the relation was actively concealed by putting the pair on the same level. I now view the CS grammar as an active PC conceilment of the inherent hierarchical character.).
(Likewise Radford p67 starts talking about merging, in PC language, and showing them on the same level with no direct line between but in a symmetrical diagram, then soon goes on to designate one of the components as head, ie superior. Radford is more systematic than Trask or anyone else I have seen.).

In the GNTGC word grammar, in an independent structure with 19 words, there are exactly 18 grammatical relations, all of an identical type, between a dependent (as the representative of its structure if it is not basic) and a head.  The only word that does not participate as a dependent in any relation is the one independent word, the apex of the pyramid, normally a main independent finite verb.

In a CS grammar, in contrast, first there are 19 relation lines connecting words to nodes and showing initial phrase membership of the words, and second a variable set of higher phrase-phrase relation lines connecting nodes to nodes and indicating the membership of subset phrases in larger superset phrases.

Reed Kellogg diagramming (also with relational connector lines of sorts) also identifies relations. It is closer to the word grammar than to the CS grammar, but I have also seen Reed Kellogg diagramming with nodes.  In my opinion, the diagramming with nodes bordered on artwork since it lacked the node phrase labels that the CS grammar furnishes.  The meaning of the nodes in Reed Kellogg diagramming is not always well regulated or well defined.', N'CS,constituent str,grammar phrase-phrase relations                                                                                                    ', 6);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Relaitons or functions may be characterized 
	1. relational direction or point of reference:		up/down = dependent/head
	2. functional type									organizer/standard/conjunction
	3. degree of generality							general/specific
	4. degree of variance								variable with occurrence, inveriable=lexical class/category
	
Note that although lexical category has a functional dimension, it is only the default function, not necessarily the actual function of every occurrence.
', N'dimensions of functions                                                                                                                               ', 7);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The main selling point of CS grammar is the claim that it is based on emperical tests using grammaticality (what native speakers will allow).  Is the claim true? Does this make CS grammar better GNTGC?  Hardly because the GNTGC structures are already virtually all maximal projections in CS grammar anyway, their best kind, so if they are good enough for CS they are good enough for GNTGC.  Beyond that, it is obvious that the phrase "based on" is loos.  It certainly does not mean that they are determined by the tests, or that the tests have any rigor, because when different branches of CS create different structures, they all claim that theirs are based on tests.  First, most of the tests just "prove" what people already think anyway.  Second, many of the tests I see are about word order and work in English because it is order-dependent, but many of the results of grammaticality are simply invalid in Greek, for example the requirement that the V-bar projection of the clause have a subject.  Some of the tests fail, as Radford demonstrates, but they keep the consitiuents anyway.  Some of the consituents do not pass the tests.  When different CS schools come to different conclusions, they both claim to perform tests.  Radford is a little more forthright in explaining that grammar is a construct, invented by its creators, to explain grammatical phenomena.  Some constructs do it better than others, but even there the judgment is relative.  But even though Radford has some lines about grammar being ultimately based on constructs in his book because he wants his CS readers to get over the idea that the older CS was gospel,  nevertheless he still majors on the same BS abour empirical 
', N'do grammaticality tests make CS better than DR?                                                                                                       ', 8);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'GNTGC Dependent relations grammars
CS Component structure grammars
Normal college linguistics course texts like OBrady at MSU do not identify themselves as CS grammars or use the term constituent (Trask does).  They simply use the term phrase, loosely.  But they draw the standard CS trees like Trask, Van Valin, Huddleston, Palmer, Logos,  Radford and Young, not like Gramcord, Brooks and Winbery, Vitto, and the Reed Kellogg.  These trees are all alike except for a few details. They all use the secret hierarchy everywhere.  The texts pay lip service to the need for head-dependent (modifier/complement/argument etc) in all constituents, except possibly coordinate, and they all fail to label it except in the trivial cases, and "forget" to identify it in the text.

The Dependency grammars do not really have a standard tree, and some of them reject diagrams and trees outright.  However, they, like the CS but unlike the Reed Kellogg, maintain the original word order.  Yet the word relation arrows are quite easily translated into good trees and good phrases. They obey the one-head-word rule. However in inflectional Greek they do not obey the non-tangling rule.  In text presenting I use rhematic sectioning.  However I have a node model with lexical category and function labels that works more smoothely than the CS model, I think.
', N'DR grammar/CS grammar                                                                                                                                 ', 9);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'the relational direction or functional direction is dependent(up) from the perspective of the dependent, and head (down) from the perspective of the head
Functions only have one direction, but relations have two.
Class and category have no relational or functional direction.
', N'functional direction                                                                                                                                  ', 10);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Hierarchy in GNTGC arranges all words in the independent strucure (usaully a main clause) into a well-formed hierarchy with heads or head nodes above the dependents, and the substructures or their nodes formed by the words participate in the same comprehensive clearcut hierarchy.

In contrast, although the CS tree has a node tree that displays more constituents than the GNTGC structures, nevertheless, many of the hierarchies (most of them actually) are conceiled.  Since it is obviously hierarchical, students are fooled into thinking that it displays the complete hierarchy. The Reed Kellogg diagrammar knew that the adjective goes under its head noun hierarchically. But the CS diagrammer refuses to reveal this morphological fact in his tree. (He sometimes acknowledges it in the text, but rarely does he even acknowledge it in the tree labels, let alone the structural branches and nodes.)  This retained historical peevishness against classical hierarchy is not accidental. It is symptomatic of an endemic historic mistake that CS had about hierarchy and has only partly corrected.  CS grammar may use the word hierarchy poetically to describe the appearance of its tree, but not as a technical term. Any technical definition of hierarchy is avoided like the plague by all CS grammarians, as a kind of heresy of betrayal to the errors of tradition.  And specifically, the idea is confined to the phrasal half of grammar, not the functional relational half.  The thing that is put in hierarchies is phrases, NP, VP, etc.  The relations are supposed to be intuitive and secondary to phrases, not needing lables.

Yet after a while, CS grammarians were forced to admit that their original pretentious claims against traditional hierarchy, as embodied in their rediculous anticlassical marxist tree, were completely wrong.  So when they reintroduced it, they called it headedness and pretended that it was a new discovery that traditional diagrammers were only vaguely aware of, if at all.  So every time you see a CS tree or read about the dominant X-bar projections of heads, think klutzy pedantic secret hierarchy.  Sometimes the new is just mutations, not imrovements destined to survive the test of time.  The seeds of destruction are in the CS tree.  Sometimes more complex is actually worse becuase it is unnecessary.  Even the claimed minimalist impulse in modern syntax is phony because the old dependent relation that they rejected is actually more streamlined and minimalist.  The CS tree has obtained a vertual stranglehold on modern grammar.  Yet it is doomed to the dust bin because it is phony and it is phony specifically in its complexity and conceilment.  It conceils hierarchy (read headedness) that its creators mistakenly denied but its modern theoriticians now most widely admit is actually necessary for grammar.  What the modern practicianers have still mostly failed to admit is that the hierarchy is not strictly test-driven but is a mixture of empirical and conventional and that the conventional rules, even the ones that the old oppressor traditionalists made up, are OK.
', N'hierachy in CS usage                                                                                                                                  ', 11);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The following is a distribution of direct relations 
	organized by the head component function
	(not counting 7% independent finite verbs and 13% conjunctions)
It shows what head component function (virtually = class) goes OVER what dependent function (does not = class).

*6 major chanels and 2 minor chanels					dependent class breakdown
verb over 51%												verb	prep	subst	adv		neg	adj
	subject			10%	1*							1%				8%						1%
	DO, IO,pred nom	18%	1* (also discourse)		4%				13%					1%
	adverb				22%	B*							8%		9%		1%		3%		3%
	pred nom adj		1%		R
preposition over
	object				11%	2*
substantive over 36%
	gen/app			10%	3*							1%				9%
	adjective			8%		J*							2%		1%		1%						3%
	article				18%	A*
2nd pos adj over
	(2nd pos art)		1%		a

*5 exceptional functional relations
Adverb over
	object				0		4
	adverb				0		X
Adjective over
	object				0		5
	adverb				0		Y
Verbal noun over
	adverb				0		Z
	
Pecularities of this GNTGC system
1. The second position articles are related to the second position attributives, as if they were appositives.
	(note that this does not actually change the distribution of head relations, except to remove the adjectival function from the head distribution,
	(since the substantive head is usally articular anyway.) (fpair=a)
2. The subordinator is subordinated to its subordinate clause finite verb (as in many systems) rather than being placed between the two clauses.
	(the 8% of verbal-class adverbial dependents of the verb include 3% that are subordinator clauses, i.e. the adverbial clause is headed by a finite verb.
	(if this 3% where headed by the subordinator, they would essentially be coordinating adverbials rather than verbal adverbs like infinitives and circumstantial participles.)
The purpose of this ffC hierarchy model is: to make the subordinator clause a clause, i.e. headed by a finite verb, like any other clause. I start with 2 irreducable facts a.) in everyone''s thinking, the subordinator clause will contain the subordinator, b.) in language itself the clause is the main fact of a subordinator clause, so finite verb is the primary defining feature, while subordinator is attributive, identifying a kind of clause. (a clause must be headed by a 



conjunctive and articular functions are always basic
SELECT hfunc,fpair,dfunc,count(*),ROUND(count(*)*100/27661,0) from gnt WHERE hdptr>0 AND periodcmpl>0 AND fpair>'' '' AND report<>''SUBJ''GROUP BY hfunc,fpair,dfunc

SELECT count(*) from gnt WHERE hdptr>0 AND periodcmpl>0 AND fpair>'' ''
27661

SELECT count(*) FROM gnt WHERE periodcmpl=1 AND gramclas>'' ''
     34903
SELECT count(*) FROM gnt WHERE periodcmpl=1 AND gramclas>'' '' AND dfunc=''I''
      2575
SELECT count(*),count(*)*100/34903 FROM gnt WHERE periodcmpl=1 AND gramclas>'' '' AND dfunc=''I''
7%, 13%
In addition to the distribution of head component functions, about 7% of the words are independent finite verbs (not engaged in any dependent relation).
	and 13% have conjunctive functions.
', N'hierarchy (what function goes over what)                                                                                                              ', 12);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Modern implicit-hierarchy tree, (relational) explicit-hierarchy tree, traditional partial hierarchy diagram

The thing about "modern" is that many people assume that it is a crushing argument of superiority because thousands of experts obviously could not all be fooled, they think. But there are a lot of things that used to be modern that are not any more, and a lot of the current modern things will not remain modern. Some old-fashioned out-of-date things never come back, but others do.

In the broad spectrum, the history of diagramming grammatical relations and structures has made one major shift: from the Reed Kellogg diagrams to the modern phrase marker (constituent structure) tree diagrams.  The modern tree diagrams were first drawn by the followers of Bloomfield in the 30''s and 40''s, but did not become ubiquitous until the 60''s.  They did not become widely known to NT Greek diagrammers for another 40 years until about the 21st century.  The modern diagrams are also called node diagrams because the tree hierarchy itself (a two dimensional grid) consists of phrase nodes connected by constituent lines, placed above the one-dimensional horizontal linear string of words at the bottom.   Note that the  graph, diagram or tree is not only a graphic depiction of the syntactical organization of the sentence. Differences in the tree represent actual differences in the model organization itself.  The discussion of the tree structure goes far deeper than visual communication.


A little-acknowledged feature of the modern constituent diagrams is that they have a two hierarchies: an explicit one and an implicit one.  The nodes (representing phrases) are connected to eacher hierarcically with constituent lines.  However two constituents immediately under the same node (in the same phrase) have a non-graphic hierarchical relation between themselves: head and dependent.  This second hierarchical relation is "understood" and defined verbally, but omitted from the graphical representation of the structure, even though it is clearly a structural feature.  It is like the Swedish bosses who carry their documents to work in lunch pails so they will not look different from the workers and arouse class resentment.  Everyone knows who the bosses are, but they have removed the invidious insignia.  To the average retrograde Reed Kellogg diagrammer, who put the adjective under the noun, the PC constituent structure tree, which puts the adjective on a par with the noun, represents an academic degeneration.  The old diagrammer knows that the adjective takes its case, gender and number from the head noun, and not vice versa. The hierarchal order of dominance is morphologically inherent and unmistakably objective.  It looks like a case of twentieth century egalitarian multiculturalists imposing their weltanschaung on language structures developed by people two or many millenia ago who probably thought quite frankly about social and syntactical hierarchy.  So when the old fashioned diagrammer looks at the modern phrase marker tree, he knows he should be modern and scientific, but has the vague feeling that he is being sucked into a postmodern managed system of questionable tendencies.  The implicit-hierarchy term is designed to help hone that suspecion into a precise and unevadable expression.  The Reed Kellogg diagrammers suspect that they are being railroaded by eggheads into an agenda or perspective that neither they nor the first century Christians shared. The way I put it, the implicit hierarchy tree is cluttered with postmodern ideas that where foreign to first century Koine speakers, and therefore it obscures rather than clarifies the speakers'' intent.

In contrast, the tree diagrams of the dependent grammar (of grammatical relations) uses actual words in the tree instead of phrase nodes.  Every word (except the one independent word) in the non-compound sentence has exactly one relaion with its one superior, and the this set of grammatical relations defines the phrasal structure.  So the head noun is on one level above the attributive modifier. The word tree is more like the old Reed Kellog model in this respect, except a little simpler and more radical.  If the non-compound sentence (with one independent verb) has k words, its word tree has k-1 hierarchical relations lines, each with a head at the upper end and a dependent at the lower end.  The traditional Reed Kellogg diagram was never consistently hierarchical because of a variety of special symbols, and the use of the base line containing the subject, predicator, direct object and predicate or object complements.
The explicit-hierarchy tree represents the same information but in a more completely hierarchical format. The subject, objects and complement are drawn under the verb as dependents.

All three diagramming systems are dual-hierarchy.  They all depict both relational and phrasal hierarchies.  The grammatical relational hierarchies may be between two words, a word and a phrase or between two phrases.  The phrasal hierarchies are merely subset partitions of the sentence terratory, like geographic parcels, sections, townships, counties and states, although the phrases may also have type labels.  All of these stystem are, as the generative grammarians like to say, merely taxonomic, not explanitory. The taxonomists however prefer to avoid the merky speculative waters of the generative grammarians.

Here is a sense in which my explicit hierarchy tree is not as thorough-going as it could be.  After I designed the radical hierarchy for all words alike, I backtracked and separated out the conjunctive web.  I do not want the conjunctions to actually be over the conjuncts in a hierarchical sense.  But everyone puts them over the conjuncts because they are conveniently thought of as being the organizers of the subordinate and coordinate constructions, which in turn are thought of as structural entities.  They may be phrasal entities indeed. But the head does not relate to the coordinate construction as an entity. It relates immediately to the individual conjuncts. Conjunctions may facilitate that relation but are both optional and transparent to it. So the "convenient" representation of the conjunctive construction as an entity or component in the relational hierarchy is false from the relational perspective.  The coordinate construction is only an entity in the conceptional phrasal hierarchy, not the relational hierarchy. That phrasal hierarchy is not primarily a relational hierachy. It is a subset hierarchy which usually but not always happens to have relations. The question is this: which dominates? The relations or the phrases? Which is derived from which?  Conjunctions are simply the most massive conflict here between relational and constituent hierarchy. That is why almost all the implicit hierarchy trees that I see carefully choose the 25% of Greek sentences that lack the 800 lb gorilla of coordinating conjunctions (they are happy with complementizers and subordinators, subordinating conjunctions).  Another example of the conflict is the bar-constituents.  For the implicit hierarchy system, the adjective-noun constituents combine to form a higher node-constituent-phrase, which node in turn combines with the article to form a higher level constituent-node-phrase.  In contrast, the relation, article, relates directly to the head noun. It may easily be thought of as either the article for the head noun, or as the article for the noun phrase, interchangeably without exception. So in the word tree, the article does not relate to a smaller constituent consisting of the adjective-noun.  There is not even any such phrase (structure) in the relational model. The single-hierarchy relational tree is simpler and more streemlined.  Simpler is better than complex in the eyes of both pragmatic people and model designers with an preference for elegance, as long as it accomplishes the desired goals. (Of course every system, no matter how cluttered, may accomplish some goal that no simpler system accomplishes.)

The traditional diagrammers want hierarchy in the adjective-noun relation but not in the subject-verb relation.  The implicit-hierarchy rams the horizontal relation down to the adjective-noun, where it certainly does not belong.  The explicit-hierarchy tree elevates the hierarchical relation up to the subject-predicate, where it is disputed.  The implicit hierarchy starts with relations and derives phrases (but not all of them). The explicit hierarchy system starts with constituent phrases and allows relational labeling, but miss-uses some of them (as does the Reed Kellogg sometimes).(?)

What about the conjunctive web?  My motivation for splitting the conjunctive web from the relational hierarchy is to silence the debate concerning the hierarchical position of the conjunctions themselves, both in phrases and relations. First they obscure the relation because the relation is about the conjuncts, not the conjunctions.  Second, the hierarchy of the conjunctions (as opposed to the conjuncts) is dubious and rather unimportant, and the reasons for assigning them to different spots are various. Third, the "intuitive" superior organizer hierarchical posisions do not correspond well to the character of the phrase structures to which they might be assigned. (The subordinator would naturally belong to the dependent clause, but it is objectionable to make it the clause head as both the implicit hierarchy and traditional diagrams do because it is merely a typing factor of the clause and not the defining characteristic. The finite verb is the most essential defining element of any clause.) Fourth, the coordinating and even subordinating conjunctions are lesser members of the conjunct than all the other members, even the remote coordinating conjunctions, of the structure.  They are half in and half out.  In short, the conjunctions are a thorough anomily in both the relational and the phrasal worlds of syntax.  It is better to consign them to a limbo where, depending on the perspective, they may or may not be considered a member, and they may be considered above, below or beside the conjuncts.  To put it another way, their relational and phrasal positions are not fixed, and their diagrammatic position is merely conventional, not actually representing either of the two relations.

The Reed Kellog has a hierarchy that sometimes devolves into artwork because of the extended connections. Sometimes the hierarchy is vertical and sometimes horizontal. The diagramming uses the conjunctive web somewhat as I do. The conjuncts are often put on lines successively under eachother with individual connective conjunctions between them off to the left.  The head may be connected to the conjunction node or sometimes directly to the conjunct.  The binary conjunction is never put below the conjunct, where I think it belongs, (because my relationally defined structures bypass the coordinate construction as a structure, and I want the subordinating conjunction to belong to the dependent clause but not to head/represent it). So frankly, the traditional diagrammars are likely to object as much to my explicit hierarchy tree as to modern implicit hierarchy tree.  I can not really call it a single-hierarchy tree since I have a parallel conjunctive web.  This is what I say. The explicit hierarchy tree (like the modern dual hierarchy and the traditional partial hierarchy trees) represents both the relational and phrasal hierarchy. However unlike the others, the conjuntions in the explicit tree are placed in conventional positions and do not necessarily represent either relational hierarchy or phrasal membership. Furthermore, there may be important phrases, such as the predicate, or the noun phrase minus the appositive, that are represented in the dual hierarchy diagram but not in the explicit hierarchy diagram. 
', N'im/explicit-hierarchy(constituent/word tree diagrm                                                                                                    ', 13);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'An immediate pair is a head and its dependent, without necessarily identifying the grammatical relation.
Immediate pair is a synonym for head-dependent pair.
When all the immediate pairs from an independent word down to all its terminal words are joined, they form an independent structure.
', N'immediate pair                                                                                                                                        ', 14);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The imposer imposes case or gender or number on word that is not its direct dependent.
DO/GO is imposer of OC gender and number
SUBJ is imposer of PN/PA gender and number
PN is imposer of SUBJ if PN has class=N and SUBJ has class=O
the comparandum is the imposer of the WC case (WS comparatum)
These are indirect relations (not in the standard hierarchy).
', N'imposer of morphological dominance                                                                                                                    ', 15);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The indefinite or pronoun or verb (finite or infinitive or genitive absolute participle) is one whose source (anticedent/subject) is indefinite (osrcptr=9).
', N'indefinite pronoun/verb                                                                                                                               ', 16);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Constituent Structure (CS) from the perspective of Greek sentence syntax.

Like much of postmodernism, CS not entirely rational. CS grammar is an alluring trap for NT Greek studies.
It is not that the CS tree is often completely wrong. It is just not the best for Greek.

CS diagram history
CS was developed around the 1930''s apparently by the students of Bloomfield. By the late 1960''s CS trees became the standard diagramming technique that most current grammar schools have adopted to replace the old standard Reed Kellogg diagrams that had been developed around the time of the Civil War.  There are many schools of modern grammar, but in the English speaking world the large majority of them currently use the CS trees. In the 1990''s the Reed Kellogg diagrams were still being used widely in New Testament (NT) Greek studies, as for example in the Gramcord manual.  Starting around 2000 the use of constituent structure diagrams became popular in the NT Greek community as a replacement for the Reed Kellogg diagrams, as for example in the Logos softward.  They hope they are participating in modern advancements.

CS, dependent and Reed Kellogg.
The Reed Kellogg diagrams were better than CS, especially for Greek, in that they openly depicted the hierarchical relations that CS diagrams deliberately and mistakenly conceil. However, although modern NT Greek studies is undergoing a slow transistion from Reed Kellogg to CS diagrams, the short-run outcome of that conflict is a foregone conclusion in favor of the modern. To be honest, the Reed Kellogg diagrams had a lot of licence that was not acknowledged and a lot of unnecessary complexity. Nodes would appear whose meaning was unclear. Conjunctions would appear variously arranged. And word order was not respected. Even though CS diagrams are not standardized, they are more standardized than Reed Kellogg. Reed Kellogg will never make a widespread comeback. Useful as they are, I would not use them. This article is about a different conflict, which is less well-known to the NT Greek community: the struggle between the dominant phrase-based CS grammar and the more classical relation-based or dependent grammar. My Greek NT syntax project follows the dependent grammar in its derivation, but certainly not in its anti-phrasal extreme.

CS is anti-classical (i.e. non-inflectional).
Ironically, Anti-classical CS grammar and the univeral grammar (UG) is actually particular to order-dependent English grammar. Many modern English speaking grammarians like Noam Chomsky, who use CS, claim to be developing a UG.  Continentals tend to follow somewhat but are attracted to a different kind of grammar involving grammatical relations rather than constituents.  After several centuries, English grammar, now using CS, is still in the middle of a full-scale rebellion against the yoke of classical grammar.  Even their latest writings are still laced with comparisons between the old traditional (read classical) grammar and the new improved modern grammar.  Under the serface of this roiling grammar war is the fact that English, a primarily non-inflected order-dependent language, evolved etymologically from two inflected languages, Germanic and Latin.  Although many of the concepts like subjects, adverbs and adjects are quite similar in both types of languages, the grammatical differences are profound in detail because the main method for identifying grammatical relations is different.  So the claim of English-speaking CS grammars to represent UG is profoundly ironic since they are so heavily invested in order dependent rules like nontangling constituents, which are not universal and do not apply to classical languages like Greek the same way.  Huddleston and Radford contain large numbers of grammatical decisions based on order limits that apply in English but not in Greek. Finally, it is profoundly ironic that classical NT greek studies should buy into the UG claim of CS and adopt the anti-classical CS grammar when the traditional classical grammar is better suited to classical Koine.  The fact that CS grammar is so heavily invested in word order and lightly in morphology should be a red flag to Greek students against ungarded adoption of CS.  Greek students who want to adopt modern techniques may think that thay can addopt the CG notation without getting sucked into the underlying assumptions that the notation was designed to express.  It is not a safe idea.

Benefits of CS
Modern is usually tempory but still very attractive to many. In spite of the fact that CS grammars and their tree are temporary (in the grammatical long run) and will be abandoned like Reed Kellogg, especially in Greek, the dialogue has been good.  CS grammar has focused on a lot of detail that needs to be examined.  And the CS grammar respect for the original sentence word order that the Reed Kellogg diagrams rearranged should be retained in the post-CS trees like the dependent diagram.

Underlying extremist currents of the CS and dependent-relation (GNTGC) grammars.
Grammar has a profoundly relational basis and a profoundly phrasal basis. CS grammar tends to focus on the phrase (constituent) and ignore, downplay or denegrate the relation. GNTGC tends to do the opposite. Both of these excesses are unnecessary and unconstructive.  In general, a grammar may start from either aspect and derive the other. A good grammar should wind up encompassing both aspects on a full scale, regardless of its starting point.

The secret hierarchy of CS (its achilles heel) and the dual hierarchy of CS
Everyone can see right away from the tree that CS is hierarchical. This connects with intuition and is good because language has a strong hierarchical dimension.  Phrases of the sentence divide iteratively into subphrases. Each branching node in the tree represents a phrasal component that in turn breaks into subcomponents. The general hierarchial tree rule is that every constituent node has only one parent node, the node for its matrix constituent.  The continuous (ungapped) phrase aspect of the "UG" CS tree will naturally cause profound conflict for the Greek adopters of CS for many years to come since Greek is an inflectional language and does not need to obey the order-dependent assumptions of CS.  However, there is another landmine in the CS tree that the Reed Kellogg practicioner will initially find disturbing but will generally not be able to fully articulate right away in his awe of the modern techniques. Besides the conspicuous hierarchy in the CS tree, there is a secret hierarchy: the head-dependent hierarchy tucked away in the verbal description, maybe, but not in the visible tree.  The newcomer to CS trees may observe that the nodes are normally binary branching.  Each constituent (phrase) breaks into two subconstituents. In the purist CS schools, binary branching hardens into a rule. (See Michael Palmer).  There is widespread agreement among CS current users that most CS branching nodes (whether binary or not) must have a head conponent/word and a dependent component, usually a complement, adjunct, specifier, determiner, qualifier or supplement. (The exception is the non-hierarchical coordinating conjunction constituent, where chaos generally reigns in the current CS school. But the example CS trees usually try to avoid this messy area although half of NT Greek sentences contain coordinating conjunctions.) The salient, and actually most bizarre feature of the CS tree is that it diagrams the head-dependent hierarchy on a level par with no branch line between them and without even any hierarchical labeling.  Most CS diagrams, although obviously very hierarchical, withhold this critical hierarchical information completely.  When the verbless or N-bar constituent is diagrammed, its two subconstituents, the adjective and its noun, are drawn on the same level instead of putting the adjective under the noun.  The artical, not an N-bar constituent, is connected at a higher node level.  Any Reed Kellog diagrammar would correctly put the adjective under the noun because the morphology demonstrates its subordination conclusively.  But the frustrated diagrammer convert from Reed Kellogg to CS trees is not allowed by CS rules to do this or even label this obvious hierarchical fact. (This is one demonstration of the radical anti-relational subcurrent in CS grammar.) 

What does the secret CS hierarchy have to hide?
To the raw convert from Reed Kellogg to CS trees, the vast CS grammar field appears to be a formidable monument of scholarly agreement, but it is not. One of the bold CS claims is that its constituents, unlike the traditional phrases, are objectively determined based on a variety of tests.  Tests for empirical constituents involve which phrases may participate in word-order rearrangements, sentence fragments and conjunctive coordination, for example. Unfortunately for the CS claims, some of their constituents, like some of the X-bar constituents, do not pass these tests. And the tests are vague enough and creative enough so that the developers do not always agree on the results.  In particular, although CS grammarians give many reasons for deciding which constituent is heads or dependents, the CS practice is not scientific enough to allow them to come to agreement on everything. For example, Huddleston claims that the clausal verb is head over the subordinator, that, in the content clause. But Radford claims the opposite.  They both give a list of reasons. Some call the THAT a complementizer and the other subordinating conjunctions subordinators, but others claim that all those subordinators are actually prepositions (yes this is common for CS grammarians according to the Trask dictionary, shocking as it may be to classical Greek grammarians to classify IF HE COMES as a prepositional phrase).  Since the CS tree almost universally avoids labeling the secret hierarchy of head-dependent, dispite the fact that the CS grammarians are generally ageed that this hierarchy is important, the reader is left to sift through the literature to find out which binary component is head and which is dependent.  However, one of the negative advantages of the secret hierarchy aspects of the CS tree for the CS diagrammers is that this confusion can be hidden from the unsuspecting novice.  Huddleston and Radford draw the same content clause constituent tree.  Nobody knows that they have opposite conceptions of the hierarchy, which is therefore obviously not scientific or emperically based.  The rationalization that Radford gives for making the subordinator head over the clause is pointedly irrational and inconsistent with his opposite choice in the matter of subject and predicate. But few will notice this confusion because the hierarchy is conventional, (inherently incabable of being finally decided emperically) and because the CS tree hides his choice anyway.  Actually, the CS empirical tests are useful and instructive and should be respected. The point here is that the studies do not provide a scientific basis for the components and they certainly do not justify the inherent secret hierarchy in CS tree.  The secret hierarchy is the achilles heel of the whole CS tree system and one place where the old Reed Kellogg diagram is better.  That the critics have not already started chopping away at this heel in a major way is a testimony to the lemming aspect of scholarly fad waves.

How does the hierarchical CS tree obscure the actual hierarchy?
Consider the sentence "we are disciples."  The CS tree makes ARE and DISCIPLES the ultimate subcomponents of the lower, predicate node component, with ARE as head and DISCIPLES as dependent complement.  At the higher level, CS joins the subject component WE with the predicate component to form the sentence node.  The predicate is almost universally considered the head in CS grammar and the subject is its complement.  From the usual CS perspective the finite verb ARE is the head of the highest component, the sentence or independent clause.  Yet there is no indication of this important hierarchical convention in the CS tree. The highest head is buried down under the lower node.  Coming at the problem from a different angle, we see that the finite verb is the hierarchical head of both phrasal components, both nodes.  From the dependent relation perspective, this two-node structure is obscuring, unnecessarily redundant and inelegantly complex and therefore slower to grasp. From the relational perspective, agreeing with the CS convention of puting the finite verb as head over its subject, the subject WE and predicate nominative DISCIPLES are both immediate complements (dependents) of the finite verb. So the simpler GNTGC one-node structure with labeled relations gives a clearer picture of the sentence structure.  The blunt question that the GNTGC diagrammer and the Reed Kellogg diagrammer have for the CS diagrammer is, Since the tree is hierarchical, why not put the head over the dependent?  In the wave of awe over modern methods, as buttressed by vast tomes on CS grammar, the CS diagrammer is not usually challenged quite so directly.  However if he is, the answer lies in his underlying desire to upgrade the constituent phrase as primary and downgrade the grammatical relation as derivative. This is like upgrading the hand and downgrading the foot when you should upgrade both. Technically, the CS diagram could become equivalent to the GNTGC diagram with proper labeling so that they woud contain the same information tough in different format. But a recurrent purist theme in the CS grammars is the desire to minimize labeling. A major irony in CS diagramming is that CS grammarians aim at minimalist (streemlined) prepesentation, yet the CS tree is inherently and irreducably more complex than the GNTGC digramming.  This is an inescapable system limit. The GNTGC diagram of a 17 word clause will always have 16 phrase nodes. The CS diagram, no matter how minimalist, will never have less than 16 but almost always more, depending on the complexity. Certainly the binary branching purist CS tree will have more nodes in general. The balance between the diagramming formats is not totally one-sided.  All system choices have trade-offs. One theoretical advantage of the CS tree over the GNTGC tree is that it explicitly indentifies the predicate. In the traditional English defintion of the finite clause, the required components are the subject and the predicate. The CS grammars, which are supposedly UG but actually taylored to English, incorporate this requirement in the form of the S-bar component (the predicate) which inherently requires the subject. The irony of this UG feature built into CS is that Greek does not require an explicit subject and a large minority of of the NT clauses (somewhere approaching half) lack the explicit subject. (Obviously the usual S-bar  requirement in CS is ill-suited to classical inflectional Koine). Therefore the English-language advantage of the explicit predicate node is not binding for Greek. In any case, unlike the secret hierarchy in the CS tree, the predicate is not hidden in the GNTGC tree. It is simply the node-identified the matrix clause minus the node-identified subject component.  
On balance, the GNTGC tree is somewhat better tailored to inflectional Koine than the CS tree.

CS is a different representation. But does CS and its tree actually cause mistakes in Greek?
Yes, due to its anti-classical bias. 
Consider John 4:32  But He said to them, "I have food to eat that you do not know about."
John 4:32  o de eipen autois egw brwsin exw fagein hn umeis ouk oidate.
In Greek, HN is a relative pronoun and EXW is the head verb of the relative clause.
Huddleston acknowledges that JN is in a relative clause, but denies that THAT is a relative pronoun, because it looks like the subordinator THAT to him in modern English, and he ignores the Germanic inflectional origin of English . Having thus denied the historic moorings of English, he feels forced to invent a gap to take the place of the "missing" direct object, which he inserts into the tree.  According to Trask, gap idea is standard in CS grammar.  The whole CS field is generally married to a theory of relative clauses called fused head, which makes no sense in Greek. Since it is pervasive in CS grammar, the conflict with inflectional languages will never be resolved. (It demonstrates how thousand of experts and PhDs can be wrong about UG and how unsafe it is to play it safe.) Of course no Koine student could acquiesce to this kind of foolery (Richard Young was not).  It is simply klutzy and unhistorical.  It is obvious to the classical student that JN is both a relative pronoun and the direct object of EXW and there is no gap.  But Huddleston is unable to admit that THAT is the direct object because it looks like the subordinate conjunction, and because it precedes the subject.  Having rebelled against classical inflectional determination, he is completely dependent on order. For the Greek student, CS grammar is sometimes a hostile terratory of anti-classical imagination.  The Greek student will find himself forced to apply the tree in ways that violate the rules of the owners, who in turn will scoff at his misunderstandings.  While it may be possible to make a conscious decision to ignore the rules of the language creators, why should the Koine diagrammer even bother with a system that forces him to conceil the natural hierarchical relations of most of the constituents by putting them on a level, and for reasons that do not coincide with his interests?  Probably it is a combination of the desire for the safety, prestige and selling power of being in the scholarly vanguard, a lack of awareness of the negatives, and a lack of known available better alternatives.  The relational model was first described in 1959 by Tesniers and dependent and word grammars have been described by others such as Richard Hudson.  I have made some adaptions of it to the Greek NT, and the node tree that I use is not quite like the ones I have seen, but the primary feature of one node-structure-relation per word is common to GNTGCs that use diagrams.', N'indictment of constituent structure                                                                                                                   ', 17);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Reed Kellogg was right after all: the the adjective does go under the noun.
(note that Cascadia has rectified this defect 75% with a tiny asterisk)

What unites all the warring factions of CS grammar? It is a little thing: the constituent merge structure (that ubiquitous little CS inverted V-tree that falsifies the inequality of the sisters).

The first principle of mimalist CS grammar, according to Radford, is the universality of headedness, the principle of inequality between sisters. Every constituent needs a head. Of course such hierarchy was originally denied and vituperated by the radical founding fathers of  CS, Noam and the boys, maybe even Bloomfield. And the little upsidedown V was conspicuously designed back then in the dawn of CS to advertize the denial of relational hierarchy to the protesting traditionalists. But the unsavory brute fact of domination is inescabable and must be acknowledged by cooler X-bar projection heads nowdays. The head sister constituent is merged with her not-head sister to generate their mother, the matrix constituent.  Even though one sister, the head, dominates her special sister, this cruel embarassment must be conceiled from the unsuspecting general public by misportraying the two sisters on an egalitarian par as if non-discriminatory equality actually existed between them.  Who is the head anyway? Whoever or whomever you want.  We are living in liberated postmodern days.  In the NP system, the noun plays the head over the article. But in the DP system (determiner), the roles are reversed.  But both of these politiclly correct socialistic CS variant schools use the same universal CS trademark structure, the inverted V, to conceil the ugly and offenisve aspect of personal hierarchy and dominance between words.  Both opposites claim the halo of objective grammaticality tests. But that is the beauty of the little upside-down V.  Even though it mean different things to different insiders, it says the same thing to outsiders, who are fooled into thinking that there is some body of empirical scholarly agreement. For all CS grammarians, the idea of openly abandoning their emblem and switching and diagramming the cultural superiority of the head sister is unmulticultural, i.e., unspeakably barbaric and regressively Reed Kellogg.  In fact, we just do not ever talk about that taboo subject.  The first, unspoken, unbreakable rule of CS grammar is: never put the adjective under the noun.  That would be the ultimate bretrayal to Reed Kellogg traditionalists--something like an admission that everything the vaste CS enterprise ever stood for from the beginning was a bust. We can argue about everything else. But here we must hold the line for unity sake. Otherwise the fundamentalist classicalist hoards will overrun us and burn our libraries.

What mistake did the original CS''ers use to justify their initial and never-ending rebellion against relational hierarchy of inflectional classical grammar?  It was the behavioralistic idea that the phrase was the real syntactical McCoy and the grammatical relation was, like the mind, a derived epiphenomenon.  For them, the only real hierarchy was phrasal algebra: sets and subsets, constituents merging to form bigger constituents. Relational hierarchy between individual words within phrases was capitalistic or neocolonialist or chauvinist.  Later, when they recognized that syntax is a construct and that grammatical systems are more elegant and econimical with hierarchy, they smuggled the second, (relational not phrasal) hierarchy back in under a different name (headedness), but adamantly refused to allow this discovery of their mistake to influence their symbolic and diagrammatic identity: the anithierarchical inverted V.  Most of the popular university-level course texts on lignuistics that teach the universality of headedness in constituent projection inconsistently tow the party line and refuse to disclose to the students the rules of the whichness of binary headedness.  They confine their disclosure to a few examples. That arcana is reserved for the cadre, who alone are allowed to learn the unreasuring truth that they are wandering in a non-empirical wilderness without any fixed inherent rules, just us existential chickens awaiting a new Chomsky.
', N'irreduceable flaw of all CS grammar                                                                                                                   ', 18);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Eight levels of function/grammatical relation groupings/breakdowns
There is a continuum of 8 group level terms from functions at the top to specific grammatical relations at the bottom.

Functions are groupings of grammatical relations. Specific funcitons are functions subdivided by head specifiers, which are named after the 6 lexical categories and usually follow the head lexical category. The 8 levels of function/grammatical relation are not quite hierarchical subsets of eachother because the two nonspecific grammatical relations are not quite under the specific function, i.e 7 of them have more than one specific funciton. Substantival and adjectival grammatical relations are all specific. Conjunctive grammatical relations are not. Some adverbial grammatical relations are specific and others are not.

*two cascades of 4
1 function*													f						4 dfunc
	2 AC function*											f	AC					9 acdfunc
		group grammatical relation						g						37 grel1 (7 are not specific)
			3 grammatical relation*					 	g						58 grel (7 are not specific)
	4 specific function										f			specific	18 fpair
		5 specific AC function*							f	AC		specific	23 acfpair
				group specific grammatical relation		g	AC		specific	90 hgrel
					6. specific grammatical relation*		g	AC		specific	414 report

54 of the 61 gramatical relations are specific, including all substantival and adjectival and some adverbial. 
The 54 and these 7 expand to 90 group specific grammatical relations which expand to 414 specific grammatical relations. 		
Conceptually one cascade of 7 applies to most of the grammatical relations, (ignoring the  7 non-specific grammatical relations):
1 function*														f						4 dfunc
	2 AC function*												f	AC					9 acdfunc
		5 specific AC function*								f	AC		specific	23 acfpair
			group grammatical relation						g						36 grel1 (7 are not specific)
				3 grammatical relation*				 		g						61 grel (7 are not specific)
					group specific grammatical relation		g	AC		specific	90 hgrel
						6. specific grammatical relation*		g	AC		specific	414 report

1 function*													f						4 dfunc
	2 AC function*											f	AC					9 acdfunc
		group grammatical relation						g						36 grel1 (7 are not specific)
			3 grammatical relation*					 	g						61 grel (7 are not specific)
		5 specific AC function*							f	AC		specific	23 acfpair
				group specific grammatical relation		g	AC		specific	90 hgrel
					6. specific grammatical relation*		g	AC		specific	414 report
', N'levels of functions                                                                                                                                   ', 19);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Naming conventions for phrasal names (terms). (The phrase names are themselves generally noun phrases).
Phrases may have either generic or specific names.
Consider the the names for the following  (substantival) OP''s:
								specific (lexical, head class) name	generic name
1. JN 6:39 EN Tj ESCATj JMERa		attributive articular NP, 			attributive articular SbvlP, articular phrase
2. JA 5: 8 EN ESCATj JMERa			attributive anarthrous NP
3. JN 11:9 EN Tj JMERa				articular NP				
4. MT 6:34 EIS TJN AURION			substantival articular AdvP,		articular SbvlP
5. LK 2:49 EN TOIS TOU PATROS	art(icle) phrase					SbvlP (functionally the OP phrsae, TOIS TOU PATROS, is substantival, but lexically headed by an article)
6. RM 13:9 EN Tw "AGAPJSEIS TON PLJSION SOU" articular clause	articular SbvlP

1 is an articular noun phrase NP.  1 and 2 are NP, and 1,3 and 4 are articular phrases.
NP is a specific name and articular NP is also a specific name that designignates a kind of NP.
Obviously both AP and NP are appropriate designations for 1, and some grammarians use either. But they are not equally good.
NP is the primary name while AP is merely a generic name. If we were to pick one or the other we would pick NP, not AP
because NP identifies the more important characteristic of the articular NP (many AP, like 4, are not even NP, although they all function as NP''s,
but lexical class precedes functional attribute in order of identification importance).


Order of attributes in the name: most important (right, innermost) to least important (left, outermost) 
The primary lexical attribute (head lexical class) of the phrase go innermost (leftmost) in the specific name, preceeded by less essential lexical attributes,
	preceded by functional attributes, preceeded (rightmost, outermost) by other characteristics.
Generic names also follow this order, but are not necessarily complete and may omit part of the name, for example the lexical class.

Phrase is not a content word (it contains no lexical class constraint).
Structure requires hierarchy and singleheadedness, but otherwise does not disclose lexical class or function or other structure characteristics.
However, clause is a lexical term that requires a finite verb as a head.
Unit is a lexical term that requires a verbal or prepositional head.
Section is a lexical term that requires a verbal head.
Each phrase name has one noun head (as opposed to an adnominal compound noun modifier).
If the noun is a lexical content term,
	then the term MUST identify the defining characteristic of the phrase.
	
	

*get a good example with article, with 	
SELECT a.lemma,a.case,a.gend,a.numb,b.lemma FROM gnt a,gnt b WHERE a.class=''N'' AND a.art$'' A'' AND a.gntnum=b.hdptr AND b.report=''J1'' AND b.class=''J'' GROUP BY a.lemma,a.case,a.gend,a.numb,b.lemma HAVING count(distinct a.art)>1 INTO CURSOR temp1
', N'naming conventions for phrases                                                                                                                        ', 20);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Nouns may be substantival or adverbial in their VP, but are not adjectival to any head.
Nouns may be objects of verbs (fpair=SV) or they may modify verbs adverbially (fpair=BV)
The same is occasionally true for adjectives (fpair=Sb), adverbs (fpair=Sb), or nouns (Ss very rare).
Nouns are objects of prepositions (fpair=SP) but never may modify prepositions adverbially.
Nouns may be predicate complements of the link or nonlink verb, including object complements SV.
Nouns may be subjects or vocatives.
acdfunc=S,O,R,M,B,V


*Obsolete below prior to 1Jul10 when functional relation was changed to functional relation.
************************************************
What is a functional relation 1 relation and what is the difference between functional relation 1 and functional relation B nouns?
(They both take a verbal head).
Most nouns retain their substantival dependent function (functional relation SV,SP,Ss mostly). 
Only a very few noun have an adverbial function (functional relation BV).
Essentially the answer is the argument/adjunct distinction between required and optional.
(Arguments are often called complements, and adjuncts to verbs are mostly called adverbs).
functional relation 1 relations are primarily subject, direct object, indirect object, pred nom substantival.
	Others are GO, DATOB, OC. (who/what)
functional relation BV nouns generally answer adverbial questions: where when how why.
They are generally translated and conceived of as if they were governed by an understood preposition (and hence are naturally adverbial).
It will be obseved that there is a gray area between DATOB and dative nouns used adverbially,
	but an attempt has been made to remove all adverbial uses of nouns from DATOB.
The argument/adjunct distinction is useful, but not precisely differentiated in all instances.
', N'nouns:objects, pred complements,modifiers,adjuncts                                                                                                    ', 21);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'*SNOoAJVpnfPMBITC fixed listing order of class, category, function


	14 class			6 function/category	u=unparsed, d=declensional, c=conjugational
S						substantival					s	standard		dependent/head		parsed
N	noun*									d		s
O	personal pronoun*					d		s
--------------------------------------------------
o	generic pronoun						d		s
A	article									d		s
J	adjective*			adjectival			d		s
--------------------------------------------------
p	participle (J)							dc		o	organizer		head only
V	verb*				verbal				c		o	
n	infinitive (N)							c		o
f	finite verb (O)							c		o
---------------------------------------------------------------------------------------------------------------------------------------------------
P	proper preposition*	prepositional		u		o										unparsed
M 	improper preposition						u		o
--------------------------------------------------
B	adverb*				adverbial			u		s	standard		dependent/head
I	interjection								u		s
T	particle									u		s
--------------------------------------------------	
C	conjunction*			conjunctive		u		c	conjunctive		dependent only
*7 main classes

14 symbols are used for morphological class, functional class, (all classes), category, functions (dfunc/hfunc).
Many of the symbols like JVPBC are reused for class and category/function.
The symbols all come from GRAMCORD codes except S.
Whether the symbols refer to class, category or function, they are kept in the fixed order to associate like entities together.
The symbols sjb are also used for hfunc, analogous to SJB for dfunc, so that each function is unique, whether dependent or head.
Although the (lexical) category and (occurrance) function symbols correspond, they may differ by use.
For example the JB dependent use refers to a categorical adjective lexeme like PRWTOS used adverbially in a particular occurrance like PRWTON.



', N'order of listing class,category,function                                                                                                              ', 22);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The definer/head of a structure/component/unit/section is its highest ranking word, the word that defines the structure.
The second superior (head of the definer) is OUTSIDE the structure immediately above it having one higher rank.

******comparison of rhematic sectioning terminology with structure terminology .


					unit frame (2x3)					structure block (1s3)
			head line			foreign line				
	unit (3 section types)								structure (2 sector types)
		head section (usually verbal)									head sector (contains structure head)
		(head-line) detachment	outlier				detachment
	interruption											interruption (gap or postpositive interrupter)
		home interruption		foreign interruption		
	frame edge				frame edge				postpositive interrupter phrases (embedded inside a region)

frames, lines, blocks, sections, (detachments), interruptions, frame edges and postpositive interrupter phrases are all continuous.
units are (possibly) discontinuous with continuous sections.
structures are (possibly) discontinuous (interrupted) with continuous regions (except for postpositive interrupters).
regions (head regions and structure detachments) may have embedded postpositive interrupters but are otherwise continuous.
sectors are continuous.

The frame consists of a series of alternating sections and interruptions, with possible frame edges at one or both ends, 
	all contained in one home line and 0-to-many foreign lines in a continuous unit frame.
The block has 3 patterns: 0-1-2 gaps: region, region-interruption-region, region-interruption-region-interruption-region (rare).
units always have exactly one head section and zero-to-many detachments (home or foreign).
Structures always have exactly one head region/sector and zero-to-many detachments.
The number of detachments and interruptions is virtually the same (except for possible line adjustments).

(reserve the term home for position of the section with respect to the line, not for regions)
[note that although verbal sections and head regions have one head (they are hierarchical phrases)
	both unit detachments and structure detachments may have one or more heads. they are not hierarchical phrases]
', N'organizer/definer of unit/structure                                                                                                                   ', 23);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Reverent amatures like Michael Palmer (and O''Grady who wrote the MSU Linguistic text) shill the line that CS grammar is better than fall guy, traditional grammar, (read classical grammar) because it focuses on objective consituents.  Allegedly, constituents must pass a set of grammaticality tests (what people can say as determined by native speakers, who know), tests such as ellipsis, pro-forms, order transposition, coordination.  Only prime tunas pass the test. Sorry Charlie.  Palmer toys with CS trees and X-bar projections.  The tests are often the coup de grace that convinces readers that CS is tops.

However, insiders like Radford who deal with X-bar fundamentally come right out and say that the intermediate constituent is not grammatically viable as a stand-alone phrase.  This is not rocket science. Everyone knows it anyway.  The predicate cannot stand alone. It cannot reorder in English. It has no pro-form.  Yet it is always a constituent of the clause (an intermediate projection) in the dominant X-bar system.  Radford calls the intermediate projection incomplete p72.  Only complete fragments can be used to answer questions.  Incedentally, the N-bar noun? (without the article) is considered incomplete by Radford, although Palmer claims it passes the test.  Why is the test obvously phony (it cannot be passed and not passed)?  Because the test is made out of context.  There are anarthrous noun phrases that do pass the test. But a particular articular noun phrase is articular because the auther is refering to a specific and pre-known instance, and therefore the article cannot be stripped from the phrasal answer IN THIS INSTANCE.  We weave back and forth between specific and general and in so doing can prove anything we want.  Bottom line: all the tests are actually interesting. They give us understanding about systems of grammar. But they are only a take-off point, not determinative of heads and constituents.

And the irony is that they do not even work for CS. The GNTGC uses only maximal projections, which are the most testable. The more dubious constituents that GNTGC omits are the intermediate projections of all CS trees that Radford shows are not complete (pass the test).  Much of the talk about tests is used by enthusiasts to sell the CS system to the unsuspecting.
', N'phoniness of CS grammaticality tests                                                                                                                  ', 24);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The primary columns of a table are the key columns
Peripheral columns are redundant (from a parent), programmatically derivable from the system,  and statistical columns.
Name column gives the name of the entity. There may be other equivalent unique keys. Comment columns contain vital info about the row.
Property colums are the columns that contain attributes of the entity represented by the key.
Property columns are often foreign keys for a master lookup table that contains the valid values,
	or summary generalizations of the entity, constrained to a parent table.
', N'property columns                                                                                                                                      ', 25);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Richard Young, Intermediate New Testament Greek, Nashville, 1994
He attempts 4 constituent structure trees on pages 208-211.

Rules he brakes:
1. Fails to adhere to the binary branching rule
	(fails to set the predicate as a separate component from the subject ) all 4
2. This failure causes him to need to put functional labels SU and DO on the constituent nodes
3. He labels the complemnt of OIDAMEN (we know) a DO.  Huddleston strenuously objects.
4. He puts the relative pronoun HN as a DO on the same level as the rest of the relative clause.
	(Van Valin, Huddleston, Radford all diagram the relative clause differently from this, and from eachother)
	In fact I have never seen any CS diagrammer use this reasonable approach.

Essentially, modern constituent structure (CS) grammar is hostile to classical grammar. It created the CS tree to express its own grammar.  When a classical language (Koine) diagrammer adopts CS diagramming, he will invariable break a variety of rules established by the creators.  People who do not know the rules well will think that the diagrammer is following a generally accepted scholarly practice and be impressed with the modern diagram. People who know the rules well will think that the rules are being misapplied in many ways.  This tension is unresolvable and will never end.  It is actually worse than that.  First, there will never be a standardization of the ways in which Greek CS diagrammers may break the rules set by the CS tree creators. Second, a careful reader of current CS grammars will find that they are not standardized either, although their range of variance is less than the deviations of the Greek CS diagrammers.

Since the CS tree has a secret hierarchy and does not show dependencies properly in its hierarchy anyway, it would be better for Greek tree diagrammers to step right out of the anti-classical boobytrapped CS arena and use a GNTGC tree that is simpler, unambiguously defined and specifically taylored to the classical inflectional language.
', N'R Young''s attemp at NT constituent structure                                                                                                          ', 26);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Reference is a binary hierarchical relation between the source and the repetition.
Reference is the main counterpart to the grammatical relations, which are organized by verbs.
(A finite verb is a repetition in the sense of its incorporated pronoun)
If the repetition is a pronoun or finite or infinite verb, the source and repetition are antecedent and anaphor.

Outline of the Reference System:
Sources and repetitions:
1. Substantial (substantive)
	a. specific named (N) [refnam.dbf, refid, with ig=iI]
		A. multioccurance (M)
			a. original (O)
			b. copy (C)
			c. synonym (S)
		B. single occurrance (1)
	b. generic (G) (may be lower or upper with refid and ig=G)
2. pronominal (substantival)
	a. anaphoric (P)
	b. indefinite (I)
3.	verbal (finite, infinitive)
	a. anaphoric (V)
	b. indefinite (T=they)
	
The -> is the direction of reference (child to parent), not propagation (source to repitition)
possible reference relations stages
1.	CS->O,S->1 (copy/synonym=multioccurance)  [MCOPY,MSYNN]	GPIVO->N
2.	G->N (generic)														NGPIVO->G
3.	IT->none (indefinite)  								[IDFP,IDFV]
4.	PV->all (anaphoric)
', N'reference outline,substantial,generic,multioccuran                                                                                                    ', 27);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'GNTGC always uses the term anaphor (not refernce/referent) for the word that refers to a reference source, 
and GNTGC use the term reference source (not antecedent) for the word/phrase to which the anaphor refers.
Some grammars use the reference for the anaphor and the terms reference, referent or antecedent for the reference source, but GNTGC rejects all three terms as ambiguous.
The reference source may occur prior to the anaphor (anaphoric), after the anaphor (proleptic, as in the this cleft) or it may be self-defining in context (deictic).

Don''t use the terms referent-reference for an individual word or phrase.
The term refererent and reference are irreparably confused. They are a source of endless mixup.
They are ruined both definitionally and etymologically. All who employ these terms embark on a journy of interminable clarification and misunderstanding.
Start with the dictionary definition of referent. It is both the thing that is referred to and the thing that refers to the thing that is referred to.
This unmitigated ambiguity stems from the Latin ''ent'', meaning "ing" or agent, being used to signify something that is the passive object, which should be "referate".
But since the Latin verb referre is a suppletive, the passive participle of referre is relate, which is used actively in English as a synonum for refer.
The term reference suffers from the same hopeless double meaning. The reference in a publication is listed with the item that makes the reference.
But the reference is also identified as the source item from which the referenced item derives.  Etymologically, the term reference is active, while the reference object that is referred to should be called by a passive term.  
**************
So the general term "reference" is confined to the general subject of one word (the anaphor) referring to another word (the source).

The term "reference source" in GNTGC refers to the source of a substantival pronoun (not merely a relative pronoun).
Since the personal pronoun is compounded in the Greek finite verb, the explicit or implicit subject (as opposed to the pronominal subject) of a finite verb is also a reference source. However the idea of subject is extended to all verbs (including infinitives and participles). Adverbial participles (such as circumstantial) usually have their subject the same as the helping (finite) verb. Predicate adjectival participles (such as periphrastic or predicate nominative) do the same.  Attributive participles usually identify the head as the subject (srcptr=hdptr). Substantival participles are usually self-identifying (srcptr=gntnum).

The terms antecedent and anaphor suffer from a lesser etymological confusion (but not definitional confusion) because they may be proleptic (referring to a subsequent source) instead of anaphoric only (referring to a preceding source). The anaphor is the pointer word which refers (back or forward) to the antecedent, the pointee word (the source).

Often in traditional grammar, the term antecedent is confined to relative pronouns. But in modern grammar it is often the original of all pronouns.  And in Greek, since verbs contain pronominal endings, the term is extended to the subjects of finite verbs as well.  And since infinitives have a kind of subject, it is extended to them as well.  And since adjectives like "the saints", that modify elliptical nouns, like "believers", serve as substantivals, it refers to substantival adjectives and participles as well. So all of those may be anaphors for antecedents. Even articles often serve as pronouns and adverbs sometimes serve as adjectives and all these may become anaphors with antecedents. Antededents do not always trace back ultimately to specific named original individuals, groups, or entities or clausal propositions or discourse. Antecedents may be indefinite "they" "one" "someone" interrogative "which" or "what" or "who" or indefinite "whoever" or "all" of some unspecified group.

The etymological confusion of antecedent and anaphor stems from the order prefixes (ante, ana, re). The etymology suggests that the antecedent must precede "go before" the anaphor, which literally "refers back".  But actually the anaphor may precede the antecedent if they are both in the same sentence.  The antecedent may occur in a previous sentence but not in a sentence after the anaphor.  The order restrictions are not reciprocal.  Some grammarians want to restrict antecedent and anaphor to the etymological order, but this is not the modern practice or the practice of the GNTGC.

', N'referent, reference, antecedent, anaphor,source                                                                                                       ', 28);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Subordinating and coordinating conjunctions are involved in two relations:
1. their dependent relation that they HAVE with their own structural head (hdptr)
2. the grammatical relation that they FACILITATE between two other words (partners):
	a. the coordinating relationship between two sibling conjuncts of almost any class or function
	b. the subordinating relation between the matrix verb and the dependent clause finite verb.
Main conjunctions (coordinating or subordinating) and adverbial conjunctions (indeed, then, also, even) do not facilitate a specific intra-sentence facilitated relation.

Most (not all) diagrammers like to put the conjunctions between the facilitated partners.
I prefer to put them consistently under the phrasal head.  However, in deference to the prevailing custom, I might be willing to diagram these kinds of conjunctions in their facilitating position (between the partners) rather than their phrasal position, even though coordinating adverbials and main conjunctions (which do not have partners in the sentence) are necessarily and inconsistently positioned in the phrasal position below the phrasal head.', N'relational facilitation of conjunctions                                                                                                               ', 29);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'use=relationship between the word''s category and its function (the two parts of one of the word''s uses):
(the use is also a part of a grammatical relation, which is a relation between 2 words, including their 2 uses)
The idea of a use as part of a relation between two words is well understood in grammar,
but the idea of a use as a relation between a category and a function is my own idea that I have not seen elsewhere,
	although it is extensively developed in the GNTGC, and well founded.
The discussion that follows ignores the conjunctive web, and conjunctive functions, which can be separated out from the standard hierarchy.
(category=standard/organizer. function=Standard/Organizer)
(this 2x2 would make 4 cells, except that standard category cannot be an organizer)
(The direction, head/dependent), is a third dimension/attribute of use besides category and function).
(a forth dimension is that the occurrance function is same/different from category)
(All uses are organizer, independent and conjunctive or one of 4 common types, ZRST.)						cat-func-dir

7 use types:
I	independent "use" - the "dependent" has no superior. this is a pseudo-use/pseudo-function.			UID'',SID''

S	standard use (dependent or head) - the standard category keeps the original standard function			SSD:,SSC:
R	replacement (dependent or head) - the standard category has a non-original standard function			SSD:,SSC:
Z	standardization (dependent only) - the organizer category has a (non-original) standard function (the norm)	USD''
D	downstandardization (head only) - the organizer category has a (non-original) standard function				USC.
O	organizer use (head only) - the organizer category keeps its original organizer function						UOC.

C    the function (and usually the category) is conjunction														xxD
(standard categories and dependent uses are both impossible with organizer functions)
See statistical chart syntprojlog.rtf Dec 30, 07.
(WSD are normal but RT are exceptional (5% level))

Examples:
I	MT 5:12	CAIRETE,     MT 1:1 BIBLOS in BIBLOS GENESEWS (title). independent organizer word or standard word.
Z	MT 5:12	O MISQOS (both standard words retain their original standard function toward eachother,  dependent/head)
R	RM13: 9	PLJSION in Tw AGAPJSEIS TON PLJSION SOU has a standard category (adverb) but  functions as a 
				different standard function (substantival)
				(both in its dependent relation with AGAPJSEIS and its head relations with TON and SOU)
S	MT 2:8		EURJTE in EPAN DE EURJTE APAGGEILATE MOI is a finite VP but has a normal standard function 
				as a temproal adverb (as head of its dependent clause) in its dependent relation with APAGGEILATE.
T	RM 13: 9	Articular finite VP AGAPJSEIS has a standard function (substantival) 
				in its head relation to its article.
D	MT 2:8		APAGEILATE, a finite VP, retains its normal organizer function in its head relation with EURJTE.
C	MT 5:12	KAI in KAI AGALLIASGQ



', N'replacement,standardization,downstandardization                                                                                                       ', 30);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The scope of the NT syntax project is very ambitious.  All the grammars I have seen, even extensive ones like Wallace, only deal with a small number of examples that fit their systems.  There are numerous gray-area passages in the NT that most of the grammars seem to prefer to avoid because they are not clear illustrations. (Wallace does include a smattering of contested passages, but only a tiny fraction of the gray areas.)  Basically, their exemplary grammars have not passed the comprehensive test.  In contrast, I would like to do a grammar that comprehends every passage of the NT.  Every passage will be classified.  The NT-wide grammar will not be able to duck any passage.  If there are singular grammatical phenomena, they will have a unique coding.  And the common or more common syntactical configurations will allow the reviewer (the reader/student) to review all similar configurations to get a comparison.   Any particular configuration will need to pass the SQL constraints.  The coded NT data base will allow statistical analysis and statistical distributions.', N'scope of the NT syntax project                                                                                                                        ', 31);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Is the CS head a constituent that is objectively justified or one that is selected by the preference of the system definer? Certainly it is the latter.  All CS BSers give rationalizations for their choices as if they were objective. However the better ones like Radford drop the hint that they are prefferences. He regularly says, I see no reason why the complementizer should not be taken as head, following modern studies."  He includes the usual sucker appeal to progress. But he leaves wiggleroom for the discerning who see through the advertizing malarky of progress and objectivity.

What is the phony semantic trick for objectifying arbitrary selections?
Radford shows it.
If you want the noun to be head over the "sister of the head"  (the vast CS kingdom has no consistent name for this critical entity, but this one everyone understands clearly.) Then you call the matrix phrase a NP, after the head noun.  Conversely if you like the determiner (read article, demonstrative etc) to be head over the noun because your system wants the head to come first, then you CALL the matrix constituent a DP, after the determiner head.  Slick, no?

Now Radford is no minor slouch.  He wrote the book Minimalist Syntax.  This is somewhere close to the heart of the sprawling CS mega-enterprise.  Radford cites Chomsky reverently many, many times, detailing his knowledge of the year by year progress of Chomsky''s fecundity.

 ', N'semantic phoniness of CS headedness                                                                                                                   ', 32);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'In an inflected language like Greek, the word, to the extent that it refers to something more general than the occurrance, encompasses many occurrances and many forms (inflections with their attributes). Unlike in English, word (lexis not logos) in the parsed part of Greek is a group concept.  Generally, the word can be divided into 6 levels of generalization above the occurrance (although only 5 of these levels are used in the GNTGC).  The level of word defines the domain/extent of the forms included in the word.  It is helpful to see that the levels of words are objective, not arbitrary and conceptual, and that they are approximate, with numerous sublevels inbetween, based on forms and atttributes. The objective part is based on statistical jumps in the counts. There are not simple jumps/steps between the levels, but there is certainly not any kind of continuum from occurrance to simplex. So the inflectional level actually involves standardization as a separate level. And there are mini levels of standardization, involving a number of variables.  However, the difference between the most and least standardized inflection is only a few percentage points, so they are all lumped together at one inflection level.  It is obvious that the ppart contains different declensions and sets for active and middle participles, that fills out level 4 of the word. It may not often be considered  that the break between augmented and unaugmented inflections causes a similar jump in the word level.

 
 
1. OCCURRANCE		each occurrance of a word in the NT (including elliptical words, alternately)
2. occurrance INFLECTION includes elision, crasis, spelling, movable nu/movable sigma, all spelling differences within inparsed lexemes
e. the standardized inflection (form)		
3. the instance = inflection + 7-dimensional parsing (the instance is ignored as a separate level of word in GNTGC)
4. the indicative augmented ppart (trunk) within the ssmpl (generally there are 2: the augmented trunk per ssmpl-ppart-ptrunk.)
	(an alternate path for participles between the ppart level 5 and inflection level 2/3 is the declhdwd with voic.)
5. the general ppart (ptrunk/ppmlemma)
6. the semantic lexeme (lemma-lexart) with the prefix, closely the same as the morphological lexeme (lxprefix+ssmpl)
7. the simplex (morphological) a generalization of the lexeme over the heads, ignoring the prefix.

This outline of the levels of the word is constructed for finite verbs (and participles) because they are the most complex conceptually. The other declensional items skip 4 and 5 and just substitute the declhdwd, which is usually the same as the lexeme level 6 (lemma-lexart or lxprefix-ssmpl. The unparsed classes (PMBITC) merely have occurrances and lexemes and possibly a simplex.
', N'seven levels of words                                                                                                                                 ', 33);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Structure properties are identical to and inhereted from the definer (head) properties:
1. category (ABCJPSV)
2. function/relation/report/use/functional relation (=dependent function/relation of the definer) (property of dependent structures)
3. standardization (of standard function/relation for organizer category, for VP/PP only, not standard structures) 
	(this property is the main justification for the third relationship axis: organizer-standard)

Not structural property:
1. head relation/report/functional relation
2. head component function of the organizer structure in general, although individual structures often have only one head component function because they happen to have only one dependent (or only one kind of dependent).
Technically, the head component function of a standard structure is a property, identical to the dependent function, but this assertion says less than property 2 above and adds almost nothing to it. Generally head properties are insignificant compared to dependent properties.

*********head Statistics so far at 15%
There are 2 kinds of head relation/report/functional relation/function that heads have with their dependents: (standard with function SBJ, and derective with function VP). A word has only one dependent relation/report/functional relation/function, and a standard (cat=SBJ) word''s one head component function (SBJ) is the same as its one dependent function. But a given organizer word may have two of the 5 head component functions, one of each kind. Regardless of which kinds of head or dependent functions a word has (the one kind, the other kind or both kinds), it has only one function of each kind.
A word (verb) may have up to 4 down functional relations plus its up functional relation.
A word instance may have up to 6 down reports (kinds of relations) plus its own up report.
A word instance may have up to 15 dependents (immediate proximal down relations).
Eph 1:15-19 has over 100 words (subordinates=immediate and remote hierarchical relations) in one clause under one main head verb PAUOMAI

down report (6 of 160), down functional relation (4 of 7), function (2), function kind (2) are 4 successive generalizations of relations (15).
Down (head) functions are tricky because the down function that is a property of a word is its head downfunction, not its own multiple down functions.

***************

Although words and relations have dependent and head component functions/relations, and words define structures and represent them,  still, structures do not have any head component function/relation at all.  Even the definer word itself in general does not have a unique head component function as a property (it has several, and they are different, consisting of both kinds, standard and direction).  Therefore, the function/relation/report/functional relation of the structure IS the dependent function of its definer.  Therefore there is no distinction between dependent and head for structures because structures do not head other structures the way words head eachother.

Then the structure relation is between a structure and its definer head, not between two structures? yes no.  The relation could be between the structures of the two relational words.  How do we choose.  It is important because the structure report is stored with every word.  In that report, the structure is the dependent, but is the head a word or a structure?? Presumabably it does not matter which. Either may be possible.  
Why is it legitimate to say that the structure inherits its definer dependent relation, but not its definer head relations? The definer''s dependent relation is unique and representative, but the head relation is not representative of the whole structure. If the definer has rank 3, it may represent words of rank 4 5 and 6 in its structure.  Even the unit may have several ranks. The definer relations with the immediate lower rank is not more important to the structure than the more remote relations of the structure.  The head relations of the definer are swamped into meaningless by the number and varying ranks, as far as the structure is concerned.



(3. the head component function of the standard structure is also a property)
(this is why standard/standard are fundamentally different from organizer/direction)




Does the standard/standard-organizer/direction distinction really matter?
No, not at the elementary level. Syntax can be studied without it, because with phrases/structures the head component function does not matter much because it is a property of an individual relation not a property of the structure, and that distinction is a head component function distinction.

Try again: the justification of the distinction is standardization, which does matter, since every dependent organizer structure has standardization as a property while standard structures remain standard structures, with replacement (nondefault use) only a minor possibility.


', N'structure properties                                                                                                                                  ', 34);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'A phrase grammer identifies what words go together in what phrases (clauses, structures etc). In a word grammar, each non-isolated word is in one or more head-dependent pairs (relations), and each word in each relation is either the head or the dependent.  So the word grammar establishes definitions (which are to some extent conventional rather than inherent)  defining which kind of word plays the head and dependent in each kind of relation.  The phrase grammar (set definitions and set relations) can be derived derectly from the word grammar (standard hierarchy), but not vice versa. The word grammar can be derived directly from (is essentially identical to) proximal dependent relations (ordered word pairs). Each dependent word has exactly one proximal dependent relation.

In the word grammar model, every word (except basic words) defines a phrase (called a structure) consisting of itself and all its immediate and remote subordinates. The structure is not determined empirically, the way Michael Palmer attempts to justify constituent phrases in the constituent structure grammar (where words relate to eacher thru nodes rather than directly).

An example is the PP with the participial OP.  The preposition is over the participle while the article or DO of the preposition is under the participle.  All are placed in the PP.  The word grammar provides an objective definition of "what goes" in each phrase, i.e. structure membership.

1. verbs over subject and substantival complements (DO, IO, pred nom, object complements)
	(even when the complements are relative pronouns or interrogative pronouns used as relatives)(chan 1)
	Verbs are also over substantivals adjuncts like today, or adverbial dative nouns of means or cause. (chan B)
2. verbs over adverbs (adverbial phrases, nom circumstantial participles etc) including relative adverbs like where.
	verbs over adverbial prepositional phrases and oblique case nouns used adverbially (chan B)
	Also verbs organize predicate complements (chan R)
	Also when the adverb applies to an adverb or adjective, that is the head (chan X, Y)
3. substantives over adjectives, articles, other modifiers 
		(e.g. genitive, possessive, appositive, epexegetical, nom pend, adjectival prepositional phrases
		oblique case circumstantial participles)
	the adjective in the second attributive position (the appositional position) over the second article.
	adjective over the adjectival adverbs (modifying adjectives) (chan J, A, a)
	However, when adjectives or adverbs take complements/objects (uncommon) they are over the object (chan 5,4)
4. prepositions over objects of prepositions (even when the OP is infinitival) (chan 2)
5. conjuncts over conjunctions (chan C)??
	(even subordinate clausal verbs over the subordinating conjunctions)
	Frequently simple sentences also have main conjunctions. They are subordinate to the main verb.
	Coordinating conjunctions are one of the most complex issues of the hierarchal word grammar and one of the most common elements of Greek syntax, which is focused heavily on word economy.
	Conjunctions are always basic (having no dependents) in my system. If they were superior to the conjunct, they would be outside the conjunct structure. But even though they are always subordinate, they are still, by special exceptional definition, OUTSIDE their matrix (the conjunct they depend on) (in the sense that they do not belong to its core), although the same conjunction is back INSIDE the core of the matrix of the conjunct because the exclusion only applies to immediate conjunctions of the structure head.
	(Note that the hierarchical status of all functional conjunctions is only a technicality.  Conjunctions belong to the conjunctive web and not to the proximal/distal hierarchy. The only reason that conjunctions are technically included in the hierarchy via hdptr is to facilitate structure (phrase) membership.  Both the hierarchy and the conjunctive web are integrated in the phrase/structure grammar.
6. the only other hierarchical/subordination/hypotaxis/over rule involves substantival adnominals, mainly genitives and appositives (including clausal appositives, termed epexegetical in the reports). (chan 3).

Very brief justification of the level rules.
	
Traditionally in diagramming, main clause conjunctions, subordinating conjunctions and coordinating conjunctions have been drawn above the conjuncts as if heading them, and connected directly to the subordinate word.  Likewise, subordination lines have been drawn directly from the relative pronouns to the antecedents.  These subordinations have been eliminated from GNTGC for a number of reasons, eliminating phrase layers and promoting verbs to the majority of independent positions.  It is cleaner to make the relative pronoun report correctly to its verb and to make the whole relative clause report to its antecedent. It is consistent to treat the subordinating conjunction clauses in a similar manner, letting the subordinate conjunction be a typing factor in the clause rather than a head.  The subordination of main conjunctions is more consistent in a verb-dominated system than vice versa. The subordination of conjunctions is even more useful in non-verbal coordinate constructions where there may be an absence or irregular number of conjuctions, and where shared subordinate could not report to the conjunctions anyway. A possible objection to this subordination rule is that the conjunction becomes part of the conjunct phrase just as an adjective or article is, but ordinarily, verbal conjunctions (reporting to the head verb) are not considered to be members of the structure on a par with other words with standard dependent relations, but rather external connectors set apart with connective relations to the head.   In any case, the subordination of all conjunctions (so that they never function as heads) is a mere technicality (to facilitate structure membership) since the conjunctions are part of the conjunctive web rather than the (proximal) hierarchy.  Their link relations (whether coordinate or subordinating) between two proximal words forms a separate system of head-dependent pairs outside the ordered hierarchy to which all the other words belong.

The subordination of OP to the prepositions was difficult in light of the common practice of keeping the PP in one phrase, even though OP subordination to preposition is analogous to the object subordination to the verb.  The difficulty increases when we see that the infinitival OP is much like the subordinate adverbial clause.  However, the OP and the PP are really two distinct recognized structure phrases with different grammatical roles to their superiors.  As such they need two different defining words for their structures. In the word grammar, no word can define more than one structure, whether at the same level or different. Therefore the OP could not serve as the definer for the OP phrase and the PP phrase. [This is especially evident in the compound OP construction where one conjunct is a participle and one is not and so the conjuncts occur at different levels which would conflict the superior preposition. (1C10:28)  There, poor preposition DIA would need to depend on both the participial and non-participial OP (one proximally and one distally) and hence it would be in two different structures at two different levels. However this proxomal/distal level conflict already occurs anyway. Consider RV19: 5 PANTES OI DOULOI AUTOU KAI OI FOBOUMENOI AUTON, OI MIKROI KAI OI MEGALOI. The shared appositional subordinate MIKROI complements the participle proximally at one level and DOULOI distally at a higher level.] [So while the second reason is complex and not very good, the first reason (the need to distintuish the PP definer and structure from the OP definer and structure) seems simple and adequate.]
Consider RV16:18 to see the difficulty of inverting OP and prep.
OIOS OUK EGENETO AF OU ANQRWPOS EGENETO EPI TJS GJS. EGENETO as the head of the relative clause is the OP of AF. So AF and GJS would modify EGENETO and EPI would modify its O.P. EPI.  It is an extended mess. Making EGENETO the definer of both the relative clause and the prepositional phrase would bog down my streemlined system extensively.  Another traditional reason for making the object subordinate is that the preposition seems to impose its case on its object, the way the noun does to its adjective or article.
 
One may remember that the order in the word grammar is conventional, not necessarily an inherent property of the language. It is a tool that may be defined in a way that facilitates the desirable phrase grammar results.  It is important to emphasize that the hierarchy is organizational, not value oriented.  The verb is not more important than the subject. The convential understanding that the predicate predicates something about the subject, which is prior, is compatible with the syntactical decision to subordinate the subject to the verb, the clause head verb. There are a number of reasons for preferring this hierarchy. The verb contains the person of the subject already and hence many clauses lack the explicit subject. Although many verbless clauses lack the explicit verb, the default verb is simply EIMI.
A cluster of objects already orbit the verb.  It is intuitively natural to add the subject as one more satelite, the chief one. Under this model, a conjunction of finite verbs creates a complex clause coordinate construction, but a conjunction of subjects does not.
', N'subordination rules in the word grammar                                                                                                               ', 35);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'lexical (invariant, lexeme)
	1 class/category
syntactical (occurrence)
	2 dependent function/grammatical relation
	3 head component function

Understanding the three aspects of the word is necessary to follow the GNTGC explanations.

', N'syntactical perspectives (3)                                                                                                                          ', 36);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'rhematic (verbal) unit includes verbless head units with no explicit verb.
The modern "standard" considers finite clauses, infinitive and participial phrases and verbless clauses all as clauses.
However, contemporary grammarians would probably class a verbless clause as finite if they read Greek or Latin.
', N'terminology objections against my DR                                                                                                                  ', 37);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The five points of literalism (as wishfully practiced by many literalists, particularly those of the literal hermaneutic).

1. One and only one English word for each Greek word.
2. The same English word for each occurrance of any Greek word.
3. The same parsing and class (parts of speach/category) for the Greek and English word.
4. The same order of Greek and English words
5. A preference for diachronic (etymological) translations over synchronistic translations.
Generally a rejection of dynamic equivalence and idiomatic renderings.
King-James-only literalists also add a 6th point: the preference for archaic terms in the KJ over the modern translations, even when the terms have partly or mostly lost the connotations they had four hundred years ago.

There are two meanings of literal. The original meaning, as practiced by the KJ translators, is to render the Greek meaning as closely as possible into English, desiring to follow the first four points, but only to the point of not violating good English.  This meaning is not opposed to dynamic equivalency, with often occurs in KJ.  It simply makes some effort to avoid dynamic equivalency.  The second meaning of literalism is given above.  The KJ-only literalists are simply confused. They cannot have it both ways.  The KJ often does not follow the 5 points.  And modern translations should also often depart from the 5 points too.

In practice, the literalists can never even come close to the 5 points because languages are idiomatic.  They can come closser and closer to their goal as their translations become worse and worse English.  But even the most zealous all must make violations in the majority of verses.  And they have many dynamic equivelences which they exempt by not calling them DE.  (e.g. TWN PROFITWN AUTOU as "his prophets"). The worst examples of the tradeoff only approach 50% of the verses being literal.  The idea that a translation is literal in any remotely absolute sense is absurd.  Literalism is just a relative term. There are degrees of literalism.  When critics accuse translations of not being literal (in an absolute expression) they are somewhat hypocritical because they are not always literal either.  What they should say is that they would PREFER (a matter of taste) a MORE (relative) literal translation.  However, it is quite valid to criticize a translation for being misleading or inaccurate. All translation without exception is a distortion because the (extensive) connotations of words in the two languages are seldom identical, especially in context.


', N'the 5 points of literalism                                                                                                                            ', 38);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'A node is the graphical representation of a phrase/structure/projection/constuent formed where two constituent LINES meet at a point.
In a node grammar, a single word may have more than one node (i.e. it may head more than one projection).
In some node grammars that do not follow the headedness principle, some nodes may not even have a head/head because the phrase is multiheaded).
In a word grammar, each word defines, heads and represents one and only one structure and is associated with only one node.
In either the node or word grammars, the basic words may have their nodes at the bottom, not represented by the point where two constituent lines merge.
Basic words do not head any word groups (multi-word structures or phrases).
The word grammar has the same number of words as nodes. Every word grammar node is a node grammar node.
But the node grammar has extra nodes (phrases) not found in the word grammar.
The nodes from the word grammar that correspond to nodes in the node grammar are called maximal projection nodes in the node grammars.
There are two kinds of node grammars: partial and full.  CS grammar is a full node grammar. Each phrase has a node and a head.
However Reed-Kellogg and Halliday (followed by OTO) are examples of partial node grammars.', N'the dif between node grammar and word grammar                                                                                                         ', 39);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Words occur at 4 primary levels: the occurrence word and the standardized word, the standardized parsed word (in paradigms) and the lemma of the lexeme.
The occurrance factors are the grave accent for oxytone (dependent on following punctuation), the elision and crasis, and the enclitic throwback accent, possibly a second accent.  In their standardized form all enclitics are accentless and no word has a second accent or grave.  The morphology is particularly active at the occurrance level for KAI and the prepositions. There are two kinds of crasis, changing of letters and the mixing of two words without the intervening space.

Standardized forms of the parsed word are as they would appear out of context in their regular declension or conjugation paradigms.  Standardized unparsed words are as they would appear in vocabularies or paradigms.
1. the spelling (the letters)
2. the rough breather for vowels.
3. the standardized accent type (properispomenon-perispomenon or oxytone-paroxytone-proparoxytone or accentless) not considering the grave oxytone except for indefinite TI\S by lexicon convention). 
4. the accent position (by letter from the front, or by syllable from the back)
5. the upper case of the lexeme (not an inflectional property per se).
6. one or possibly two iota subscripts
7. the dieresis

Standardized words start with the inflection/form and go up to the lemma at the lexeme level, and even beyond to groupings of lexemes. Inbetween are declensional lemmas and conjugational lemmas for each principal part. The simplex (minus the prepositional and other prefix) is another dimension of lemma forms.
', N'the factors of word morphology (form inflection)                                                                                                      ', 40);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The CS tree is a retained historic error about hierarchy (trendily known as headedness).

In my view, the most revealing entry in Trask is the definition of head.

The jist of it is that in their English-dependent (ironically termed Universal Grammar) adolescent zeal to reject everything classical, the creators of CS grammar and CS trees totally rejected the relational notion of gramatical dependent in favor of the phrasal aspect of grammar (constituents, sets and subsets).  So, to express their anticlassical rebellion, they created the quintessential CS tree tradmark: the secret hierarchy: the component structure part of phrase grammar: the binary merge of the head and dependent.  Only in their anti-hierarchical marxist zeal, they refused to even call them head and dependent. (They still never use the term dependent, avoid it like the plague. However they are so chaoticly postmodern that the more modern branch of the industry,  the X-bar influenced, cannot agree on the term. They call it complement, modifier, adjunct, you name it. Even minimalist Radford, who has rational tendencies, cannot get adjunction and complementation separated out.)  To put it crudely, the CS tree structure defiently puts the noun and adjective on an egalitarian level, calculated to shock the classical Reed Kellogg diagrammer.  If you think that provocative tweeking is not a feature of scholars, think again. All trendy modernists deligt in shocking and mocking  "traditionalists", here read classical grammarians.  The trademark of constituent structure is the secret hierarchy of the CS grammar and its TREE.

However, as they grew up somewhat, systematic rationalistic ideas that had been gleefully consigned to the historical wast basket began to overtake some of their hap-hazzard, anti-classical, pragmatic, emperical ideas. (Read first, O Gee, classical inflectional based grammar does not fit order-dependent English.) (Second read, O Gee, maybe we do need some kind of hierarchical order in here besides the sequential order of words in phrases after all.)   Of course the new-old inherent hierarchical "discovery" could not be called by the old-fashioned classical names.  So the CS grammarians invented the X-bar theory of intermediate and maximal projections of heads.  Much of it is just terminology-slinging, of course. Every old fashioned Reed Kellogg diagrammer knows that you add subordinate adjectives to nouns to form bigger phrases, and so on up the laddar to the main clause.  But they do not use the x-bar projected headedness jargon that modern scholars use to fool people into believing that they have discovered something or are keepers of the inner sanctum.

Here is the dirty little secret about the secret hierarchy.
Even though the CS (read secret hierarchy) had been originally designed graphically to deny hierarchy and provoke classical hierarchical believers, when the CS grammarians grew up a little and reintroduced hierarchy back into a somewhat rational system, THEY STILL RETAINED THE OLD ANTIHIERARCHICAL CONSTITUENT STRUCTURE AND ITS TREE, which was no longer appropriate.

That is actually the gentle indictment.  The true condition of CS and its tree is quite a bit murkier than that.  First remember the basic contradiction: the anachronistic CS tree shows no hierarchy between head and dependent, but the modern X-bar type theory insists that every or most constituents are headed, and that constituents are "projections" of the head.  "Projection" is a typical gerpy pseudo-pedantic word for phrase with a structure, a word I would not use, except to communicate with the indoctrinated.  But the agreement on which subconstituents of the matrix constituent (the CS) is head and dependent is in chaos. Everybody understands, usually, that nouns and verbs are heads of adjectives, articles, appositives, adverbs and direct objects.  There is some concensus that verbs are heads of subjects and prepositions are heads of their objects.  However, when it comes to subordinating conjunctions, "complementizers" relative clauses, etc, the heard of hierarchical headedness, confusion reigns.  Huddleston''s idea of THAT is an example of supreme confusion.  As a complementizer (the function that creates the substantival clauses that he calles content clauses), he makes it the dependent.  As a subordinator meaning "in order that" Huddleston makes THAT a preposition (yes he actually does and it is common amoung trendy CS grammarians according to Trask).  However, as a relative pronoun, Huddleston abandons all Indoeuropean history and the historical connection that English has to Greek and other such languages, and claims that THAT is not a relative pronoun. It is a complementizer.  Then, to replace the function of the relative pronoun such as the DO, that H immagines is missing, he invents a gap.  Trask admits that this fiction is also common (admittedly English does actually have relative clauses without THAT that do have gaps or ellipsis).  However, not satisfied with the current trendiness, Huddleston makes up another pseudo-technical term "fused". This signifies that THAT plays two grammatical rolls: the relativizer and the DO function in the clause.  Even though Huddleston''s tome is over 1800 pages, we appear to be dealing more with a postmodern catalog of English empirical observations rather than an integrated system in the classical sense.  It has the perky postmodern stile of terminology profusion that uses definitions sometimes and sometimes omits them or uses words in ways that do not fit the formal definition. (Compared to other postmoderns he may be a paragon of clarity, but that is a low comparison base.)

Now consiser the subtrafuge of the anachronistic anti-hierarchical CS tree.  Even though the modern X-bar vanguard of CS grammar insists on the headedness principle of consituents, the minimalist impulse of the CS purists insist on not even labeling the head.  There is a large, but hypocrical advantage to this double standard.  Radford and Huddleston can draw the same tree of a content clause, even though they disagree on the crucial decesion of the head, which is the foundation of all modern CS grammar that accepts projections.  CS grammar is not satisfied to merely hide the inequality of headedness behind its anachronistic tree structure.  It insists on erasing the head label as well. Some people do put the labels on to help, but these people are not classed as the top cadre.  To put it another way, the CS tree started out as an in-your-face rebellion against hierarchy. But after they discovered that they were flat wrong, they smuggled back the hierarchy into the verbal description in the X-bar projection.  But they defiantly retained the (not anachronistic) constituent representation (tree) that emboddied their original error.   To put it as bluntly as possible, aside from the adolescent value of rebellion, the original CS tree drawers would never have invented the CS tree structure that they did if they had not been so immature. If they had known what current CS systematic theoreticians know understand (the headedness principle) they would have put the head over the dependent in their tree just as Reed Kellogg did.  The CS tree is a retained historic error.

What is the fraud that the CS grammar (original and current) rests on?  It is that CS grammar has escaped the earthly bonds of arbitrary convention and is empirically scientific, unlike traditional grammar.  First, let us acknowledge with thanks the empirical test-based work that CS grammar does in English, though much more rarely in inflectional languages (Van Valin is well aware of inflectional languages, but does not challenge the order-bound CS grammar norms in major ways). However, real grammar, including CS grammar, has both an empirical basis and an irreducable, inescapable conventional dimension. (Surprise, surprise, the system maker gets to make the system rules. He uses facts, but in the end he puts his volitional and idational stamp on the terms and axioms.)  The dimension goes beyond mere endless semantic variations in terminology.  The reason that grammarians cannot finally decide if the subject or verb is the head is that there are arguments both ways.  Most grammarians, myself included, make the verb the head and the subject the complement, for organizational reasons. In Greek it is especailly easy since a much larger number of Greek clauses lack an explicit subject than an explicit verb in the clause.  Still, the number of the verb is determined by the number of the subject.  The determination simply does not go the other direction, regardless of the argumentitive inginuity.  There are grounds both ways. Headedness is often not an inherent fact that could possibly be discovered empirically.  It is a convention with some empirical facts in its favor and others against.  CS grammarians hate to admit this.  It soulds so much like the traditional grammar that they think they have outgrown.  Why is this empirical and vocabulary emphasis a fraud. It is used to induce students to buy into the CS system that are not inherently legitimate.  My position is quite simple.  Reed Kellogg, CS and GNTGC systems are all still legitimate systems to describe the sentence structure and will continue to be so.  But they were and all based on conventional rules.  We may agree to put the subordinator over or under the dependent clause verb.  Neither schema is dictated by facts.  The choices are motivated by some facts which turn into arguments for and against, and some people take more observations about grammaticality into consideration.  But in the end, they are irreducably the system makers'' own conventions, which may rightfully be rejected.  Since there is outright misrepresentation of the hierarchical conventions within CS, which explicitly basis its projections on the hierarchical conventions, there is ample reason to reject the CS tree altoghether in favor of the open GNTGC tree.  The erronious CS tree did contain a contorted element of truth.  Hierarchy or headedness is conventional, not strictly empirical.  That was not the CS error. The CS error was to imagine that a grammar could be constructed (they could construct one) without hierarchical convention.  When later CS grammarians began to understand the need for order in the wealther of conflicting empirical tests, they reintroduced convention, although secretly, and incompletely, so that they would not need to admit to themselves or anyone else that their foundational criticism of classical grammar was flat wrong.

And this is the final stupidity in the series of ironies.  Even though the marxist CS tree and its anti-hierarchical consitiuent structure did not well represent order-dependent Enghish (and was a step backward from the Reed Kellog in that respect) as discovered by later CS grammarians, it was an even worse representation of inflectional Greek.  Yet the trendy Greek diagrammers want to adopt it because the CS community has thousands of scholars and books and research and academic connections that the young Greek students believe intuitively make it better, never once suspecting the drawbacks.

GNTGC certainly does not deny the empirical intermediate constituents, like the predicate.  It simply considers these to be of a less well-defined and more disputable hierarchical level and hence makes a simpler, cleaner, conventional system that does not bog down in endless empirical arguments.  It does not matter what grammaticality testers think up, in GNTGC the finite verb is the definitional, conventional head of the clause.  Consider the matter of auxiliaries and helping verbs.  It is a can of worms in CS grammar.  Some versions make the finite verb aught to be the head of the infinive "to be". Others make it the dependent specifier or auxiliary with "be" as the head.  Both of these ideas are plausible as a system convention. Emperics will never decide. And most of the emperical tests are in English and seem inapplicable to Greek with its numerous morphological distinctions lacking in Greek (a single lexical verb may have literally hundreds of potential inflectional forms).  Why is this a can of worms for CS.  Consider the passive, which is ofen pariphrastic in Greek as in English.  Certainly the verbal idea is in the passive participle, not the the finite helping verb "to be", and so the participle has a good claim to be the head over the auxiliary.  Yet in a more complex link sentence, the anarthrous adverbial participle may function as a nominative predicate complement, which is certainly a dependent of the verb "to be" just as any such adjective.  And the essential element of any clause is the finite verb.  So the finite verb of "to be" has a good claim to be the head of the participle here.  It is impossible to settle such endless questions without convention (read system rules).  Perpetual delight in rebellion against rules gets old sometime after people grow up, although old hippies never really do.  Systems that claim to escape these limits are ignorant.  A better system is to try to base the conventions on some experiencial observations of grammaticality, but to define the assumptions and axioms clearly and openly so that any one who wants can use the system.  The objectors may mentally convert the heads and terms into their own easily because the conventions are stated explicitly up front. This is where CS fails.  Its fundamental headedness conventions are still headden to this day.  And the antihierarchical CS tree is the chief instrument of conceilment.

Trask is unlike most CS grammarians.  He sees through the BS.  

Head: that element of a constituent which is syntactically CENTRAL. [probably Trask means word or phrase by element.]

The noun books is usually regarded as the head of the NP (though see alternative view suggested under determiner phrase.)

Traditional grammarians recognized a rather inexplicit and limited notion of heads; the notion was developed by the American structuralists and extended to most constituents.
[comment: Here even Trask falls into the gratuitous de rigour bashing CS grammarians do of traditionalists.  The obvious fact is that traditional Reed Kellogg diagrammers had a more well developed idea of hierarchy than CS diagrammers did. They just did not use the new headedness jargon.]

Early generative grammar [ commentary: read Noam Chomsky and the ancesters of all present CS grammar] effectively abandoned the notion [of head] for some years, but since the rise of the X-bar system in the 1970''s, the conecept of head has increasingly been seen as syntactically central.  Today, almost all constituents are generally regarded as projections of lexical heads. 

[Comment.  Here Trask delicately exposes the central fraud of CS grammar.  It was born in rebellion against classical hierarchy, as if it was useless or mistaken. But later its perpitrators discovered that its central bogy man was actually necessary to organize a proper grammar.  So they (re-) "discovered" the thing thay had originally "discovered" was unnecessary. But they pretended that their error correction was a new discovery.  What they actually "discovered" was nothing but a new name for the old thing that their capitalist fall guies had known about and used all along.]

There remains, however, considerable disagreement as to which categories are heads; see Muysken (1982) for a survey of conflicting views. 

[Out comes the ugly truth.  Not only was the original anti-hierarchal, anti-classical CS pretense false. The second CS pretence of discovering (discoverability) the hierarchy empirically was also falsified by the squabbling chaos.  If headedness was actually discoverably, all of the CS children would come to the same universal fact-based conclusions, but they do not. Although modern (X-bar like) CS grammar all adopts hierarchy (under a different name) without ever admitting that CS was born in anti-hierarchality, and pretend CS is making new discoveries, and although the CS field survayer can tell you that there is persistent disagreement over the main specifics of headedness, yet still all its modern books are laced with the phony claim that constituents are based on tests, which not everybody agrees on in the literature.  Michael Palmer wrote a whole book on it, one of the few NT Greek books centered on CS.  And some of the tests pertain not only to the content of phrases, but the dominance of headedness.  Radford, for example includes a paragraph on reasons for his selecting complementers to head the complement that is a case study in "classically" postmodern irrational rationalization.  It perports to be objective and has the form of rationality. But it is essentially illogical.  It fools most modern students, who also go to marxist schools that tend to denigrate logic as colonial cultural chauvinism.]


Incidentally, the depths of Michael Palmer''s personal pedantic phoniness are almost as unspeakable as his slavish admiration of the CS false claims.  He is obviously a very widely read scholar, and his bibliography is extensive. The cover is full of praise for a man who has made a new discovery (the intermediate X-bar constituent of the NP in Greek). Palmer pretentiously claims to make this discovery himself in his book, one of many little steps that will need to occur in the long uphill climb to accumulated scholarly knowledge of syntax.   He has the audacity to claim this in a public book that anyone may read.  He counts on the Greek scholars to be so backward that they will have no training in modern CS linguistics.  But the painful fact is that the intermediate X-bar of the NP was invented (not discovered) by the X-bar creaters thirty years ago in their UG (universal grammar)  not just for English.  It is identical in Greek and English.  Palmer not only did not discover it. He did not even adapt it. He plagerized it whole cloth out of books he devoured and assimilated, but was unable to assess critically. Then he left this obvious falsehood in a book for posterity to see. Embarassing.  Palmer''s uncritical example, though not his specific claim, is a caution to the legion of new  Greek NT adopters of CS like Richard Young or OpenText?.', N'Trask, torturous hist of head in constituent struc                                                                                                    ', 41);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'comprehensive ebook, function/grammatical relation vs class, 3.) indexing
     Ideally, if this GNTGC (program) is constructed correctely, it would be a more useful resourse for a person studying N.T. grammar and syntax than any other GNT grammar in some important ways.  This, of course, sounds like a preposterously arrogant statement for an author to make.  It is obvious that the fulfilment of this very exalted goal is quite unlikely.  However, the reason that the improbable could happen is due to the comprehensive concept of the GNTGC plan itself.  In fact, I am virtually certain that some grammar and syntax program in the future will be organized at least in part along the lines of my GNTGC and its concepts and will completely supersede any presently existing resource in comprehensive usefulness.

Complete Syntax Grammar Teaching Tool (outlining all syntax features and indexing all NT examples)
     In explaining the ebook newness of the GNTGC, let us start with the extreme inadequacies of ALL existing NT syntax resourses, (except Logos'' Cascadia/Lexham in concept).  First, every (syntax) grammar uses examples to teach and illustrate distilled principles.  It is then up to the student/reader to apply the stated principles to the verious passages as they are encountered.   Naturally, the author focuses attention on the rules rather than the exceptions, which is pedagogically necessary. He picks examples that clearly illustrate the phenomenon.  He avoids unclear expressions as examples.  The irony of this is that grammars are mostly about the easy passages.  But the more advanced students need help with the harder passages, not the easy ones.  Even in advanced grammars like Blass-Debrunner and Wallace, which consider exceptional passages extensively, they only consider a sampling of the hard passages, omitting any comprehensive list of them. In fact, they avoid any comprehensive list of the supposedly easy principles even more.  Take the concept of the objective and subjective genitive.  Wallace gives only a tiny fraction of the instances.  But many of them are debatable.  Different students would come up with different lists, quite wideley different lists. And this is true inspite of the fact that Wallace is exceptionally helpful in providing distinguishing criteria.  
     This is the rather shocking truth that I find and others do too, I am sure:  I own most of the common standard NT grammars, including big thick ones like Robertson''s Word Pictures and his grammar, Wallace, and Moulton and Turner; yet the majority of hard passages that I want explained are missing from ALL of them. The Majority! All! It is frustrating. Often the verse that I am studying does occur in some of them. But when I follow the scripture index to the grammar section, the feature that is discussed and illustrated in that verse is some common feature, not the hard feature that I am puzzling over.
     There are NT-wide books, like Zerwick and Robertson''s Word Pictures, that organize grammatical observations by verse.  But frankly they omit MOST of the difficult constructions or special expressions.  Even if they comment on a thousand of them, many times that many escape their attention. Such books do not contain any systematic classifications of the constructions or grammatical principles. It is impossible to put such a thing in any book.
     Next, there are verse by verse commentaries on individual books of the NT, many of them over a thousand pages. These often contain many insighteful helps on grammatical aspects of the passages.  They are never comprehensive. They are never even close to being comprehensive.  Even if they are specifically designed to focus on the grammar and syntax and have the word "syntax" in the title, such as Parsons and Culy, they only address the selection of issues that the author considers important enoung to warrent taking up space, or that he may be interested in for that particular passage, or consider controversial.
     In short, there is not the remotest possiblity than any book or set of volumes, even the size of Kittel (which is not a grammar) or of Owen''s Analytical Key (which is a wonderful translation and lexical parsing guide but not about the NT or syntax), could do a comprehensive job of including all the grammatical and syntactical features of the NT.
     This brings us to the electronic forms of the NT with grammatical assistance.  The original and still premier example of parsing is Gramcord, and its Accordance program. Gramcord has the kind of comprehensiveness that the GNTGC aims at. Every word in the NT is parsed. All are indexed by verse and by lemma. The sequential order of the words in the verses is programmatically identified (word order is a significant feature of syntax). All the examples of any particular word parsing can be immediately identified and distributions can be immediately produced.  And Gramcord even delves into the syntax area by supplying typing information beyond the parsing level, like what kind or pronoun or conjunction or negative the word is or whether is interrogative.  And of course the electronically available NU punctuation is also very useful in identifying some syntax features.  These lexical parsing details are also directly available in Greek NT programs like Logos or Heavenword by Gleason Archer.
     However, parsing and word categories (morphology) are not grammatical relations (syntax).  Grammatical relations and syntax involve relations between two words (and then beyond that between words and their phrases).  Parsing focuses on objective properties of the individual word occurrance in context.  Lexical parsing and syntax are imtimately related as basis and development.  Yet lexical parsing is qualitatively different from syntax.  In my opinion, most, if not all syntax grammars are organized primarily around vocabulary, class and parsing categories, as if syntax is an extension of parsing and morphology and can best be understood from that perspective. This brings us to a second main way that this GNTGC differs from most predecessors.  I do not consider syntax to be an extension of parsing. I do not consider syntax to be best organized under parsing categories.  I consider the parsing organization of most NT grammars to be an inadequacy.  It is not a mistake. It is just an inadequacy.  This organization fails to recognize that relational syntax is a quantum leap up from lexical parsing, not merely an evolutionary extension of it.  The confusion arrises naturally because of the major dependency of syntax on morphology.
     What is the organizational difference between morphology and syntax, besides the obvious difference between one and many?  It is functional relation.  The specialty of Greek NT grammar makes the same mistake that much of whole modern constituent component (CS) grammar makes. It conflates lexical parsing categories with syntactical functions.  We see this for example in all the modern constituent component tree diagrams where the categories like NP or VP are labeled, but their functions are downplayed and the functional labels are omitted or rudamentary of present.  This is because CS grammar wants to downplay grammatical relations and emphasize the mechanical joining calculus of subcomponent memvership.  Historically the NT grammarians do not share the problematic modern CS orientation usually, (except that Logos and more and more of the grammars are tending to adopt it).  Their reason for reductively organizing syntax under morphology lables is simply that that is their habit of organizing.  Howver, the habit encourages the mistaken belief that syntax is an extension of morphology, whereas it is a separate discipline that uses morphology.

Difference between function and morphology (including lexical classificaiton/category/parts of speach)
     There is a good reason to organize syntax along functional lines as distinct from morphological lines.   When the passages are coded comprehensively, the statistics show that the divergence between morphology and function is much greater that generally acknowledged. Its proportions excede the exceptional level. The whole topic of the difference between the original inherent parsing category of the lexical word and the functional way it ends up being used in the sentence is not systematically treated in any NT work (by systematically I mean indexed NT-wide).  And the related topic of how a number of words do not posses a stable inherent morphological class/category/part-of-speach is also not systematically treated.  The GNTGC intends to address these issues. To view the morphology-syntax difference from another perspective, morphological category is sometimes not even an inherent lexical category at all. It does not possess the contextual independence that the objectivizers often want to claim. In fact, lexical category is essentially a proto-function. It is a starting point from which functional variations may be improvised.  
     For example the 20% of the new testament consists of two words: the article and the conjunction KAI. But neither one of these have a consistent function. The article can be used as a pronoun (e.g. OI DE), and KAI can be used as an adverb (e.g. ALSO) as well as a conjunction.  Is KAI a conjunction or an adverb?  It is not a properly posed question. 10% of the time Gramcord classifies it as an adverb and 90% as a conjunction.  It is an extreme, but common exmple of a word that has no consistent inherent class/category.  This washes out the very sand foundation of the CS grammar and the morphologically based syntax.  They base their syntax explicitly and emphatically on supposedly objective morphology. So it is better to think of the morphology-syntax difference as a continuum rather than a categorical divide. But it goes a little farther than that. Usually grammarians who organize syntax by morphology (they all do) think of morphology first and syntax as being built on a morphological foundation.  However I go farther than that and claim the the order is circular to some extent. The morphology (the parsing tags) are based on syntax to some extent! This is a kind of heresy in CS circles when applied to parts of speach classification.  It is obvious in minor but common parsing cases like the neuter accusative and nominative where the forms are identical.  But it is even true about the the major word class like KAI. An adjective is still classed by Gramcord as an adjective when it is used functionally as a substantive. But when the same adjective is used as an adverb, it changes its class from adjective to adverb!  In a way it is an old trick to change the name to cover up the fact that something that is supposed to be the same is actually different. So we begin to see the blurry edges of parsing and syntactical function, and even the circularity of the dependency between the two.  Even though the order is mixed, I still agree with the common concept that morphology is generally prior to syntax, but my point is to quantify the suprpising extent to which the flow goes in the opposite direction.

Comprehensive syntax index linking the syntax instruction to all the NT syntax examples.
     Now to return from the difference of the non-morphologically based syntax back to the issue of inadequate comprehensiveness, let us consider a their issue of index. No book provides anything more than a tiny syntax index to the syntactical phenomena in the NT. It simply cannot.  And electronic resources like Accord or Heavenword and the palm pilot NT Greek texts that provide parsing hardly scratch the surface of syntax. So the third main difference between the GNTGC and most other resources in terms of scope and design is the comprehensive NT-wide syntax index.  Logos software, partly based on the syntax work of open text org, begins to address syntax in a NT-wide comprehensive indexed manner, as the GNTGC intends to do.  So that product (and its Open Text Org product from McMasters) is the main resource that is comparable in aim to the GNTGC. (And of course the difference between the Logos existing product and my conceptual product is also night and day).


Comparison between GNTGC and Logos.
(This section needs to be completely rewritten now that I have purchased Logos, Dec 08. For example, OTO-Halliday retain the non-hierarchical flat clause organization of Reed Kellogg rather than the complete hierarchy of CS diagramming and GNTGC diagramming.  There is a lot of equivalence between systems that needs to be recognized.  A main difference is QC and the focus on the objective, programmatically  enforced coding and syntax rules. And the word grammar has a 1-1 relation between words and relations/functions and structures, in which the head and its relation always represents the structure and its relation.)
     So then we come down to examining the difference between the GNTGC syntax grammar and Logos, a wonderful product.  Both aim at a syntactical comprehensiveness that does not exist elsewhere yet. In a nutshell the difference is the difference between the Greek-hostile CS grammar adopted by Logos and the Greek-friendly classical relational grammar.  Of course, there are many, many feature differences between the two in the individual grammatical relations that are classified and indexed and in the organization of them. And the GNTGC contains an extensive referencing system and discourse tracking system and rhematic sectioning that is not in Logos.  The extensive and strictly controlled use of ellipsis to reveal the implicit grammatical function of words by the GNTGC is another major difference. 
     But a fundamental difference between Logos and the GNTGC is the relational grammar. It is an internal difference, not completely apparent on the surface of the product. In brief, in the GNTGC, every word in the NT places its gramatical relation in the context of its relation to its one single other, hierarchically superior word in the NT. (Of course the the relations are bidirectional and words often have multiple relations with their dependents, and the single independent word of every independent clause does not have any superior.) Most of the vaste set of relations in the GNTGC swirl around the exhaustive set of binary relation in which the functions of both words are critical and may vary from their lexical categories.  It may be true that the CS grammar of Logos and the GNTGC frequently arrive at the same results.  But often they do not.  And totally different internal organizations make the methods and potentials of studies quite different.  The differences are also quite apparent in their outworking, as for example the defference between the Logos CS tree diagrams and the GNTGC diagrams.
', N'How my GNT GC grammar is different from all others NT grammar-syntax resources, and in what way its aims are better than any of them.                 ', 42);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'see es_class_history.odt

The historical development cycle of the 7 classes (of course there are other variants)
The two good properties to watch for in a class system are:
1. lexical class. Each lexeme has one, not several classes.
2. functional (categorical) class. Each class has one main category, not more.
	(in essence the lexical category supercedes the class and the class is just a morphological breakdown)
In systems with these two properties (designed for inflected languages like Greek and not for uninflected languages like English), each lexeme has a single lemma and a single class, and the class has a single category function.  The occurrance of the lexeme has particular dependency or head component functions that may correspond to the category or differ from it.  Syntactical function (along with morphology) is considered an original component of class, not a later development built on it.
6 historical class systems: thraxclass,latclass,tclass,gramclas,lxclass & class
nomclass is merely the theoretical class parent of all 6 historical classes.
lxcat is only the parent of lxclass/class, which is why none of the NT grammars before GNTGC are FG.

According to Trask, class is a word category based on function and morphology. According to him most modern grammarians have abandoned the word class (I do not find this to be true in NTGreek), because of the confusion, and use the term lexical category instead. However it must be said that the modern grammarians have not cleared up the confusion by substituting a different term. Rather, modern grammarians have increased the confusion for inflected Greek.

16Nov09 (extensively revised 20Dec09)

THRAXCLASS.DBF (8 classes)
The first classical classes were described by Dionysius Thrax in the second century BC (8 original classical Thrax classes).
N	nomen (noun and adjective)
O	pronomen
A	article
p	participle
V	verb (finite and infinite)
B	adverb	(including improper prepositions, interjection, particle)
C	conjunction

nomclass.DBF (7 classes) combine thraxclass (participle with the verb). [a theoretical set]
Since most of the classes were lexical (the same lexeme=word belongs to one class)  grammarians thought of combining participles with verbs to form 7 lexical classes, where participles are a subclass of the verb, not listed separately in the lexicon. Each lexeme belonged to one class, generally.  (7 lexeme classes) All the class systems fall under nomclass as an ancestor. However traxclass and clasclass (classical class) are not lexical class systems because they have 2 classes for verbs.


GRAMCLAS.DBF
Classical grammarians added the interjection class. Thrax had divided the nomina functionally into NOMEN SUBSTANTIVUS and NOMEN ADJECTIVUS because the same word could often play either functional role.  Traditional grammarians also noticed that this functional divide tended to coincide with a morphological divied. Some nomina conformed their gender in concord (adjectives) and some did not (nouns).  Some lexemes could play both roles (adjectives) but some nomina (nouns) could never play the adjectival modifier. About 1765, adjectives were adopted as a separate class and this has become the traditional system as adopted by Gramcord.


Clasclass.DBF (classical 9 classes) divide thraxclass or clasclass8.
[15Aug12 this table was eliminated because it is not historic and confuses the narrative line]
Other classical grammarians, while accepting the division between nouns and adjectives, wanted to preserve the original Thrax system of making the participle a separate class because of its dual nature: conjugational and declentional. In order to do this, they were willing to sacrifice the purity of the lexeme class required by the lexicons.
This isssue continues in Greek studies. Some people think participles are verbs and some do not.  DR grammar (and most modern grammar systems) come down squarely against Thrax, making participles a subclass of verbs.


Modern grammarians worldwide, under the influence of uninflected English, have largely abandoned the lexeme classes and gone to occurrence classes. English is more or less forced to do this because of the large number of class crossovers. But classical inflected grammar, which also has a large number of functional crossovers, is not forced to do this.

GRAMCLAS.DBF (11 classes) divide clasclass8.
Gramcord tried to use the classes in accordance with tradional practice.  Gramcord adopted the functional division between adverbial adverbs and prepositional adverbs (improper prepositions). They also added another pair of popular minor divisions of the adverb, particles and interjections. Whether these are considered a different class or a subclass is unimportant (there are of course lots of subclasses within the classes, such as coordinating and subordinating conjunctions, that could be promoted to the class level according to the whims of individuals.)
  
A word should be said here about lexeme classes and occurrance classes. In grammar theory, class is part of morphology and function is part of syntax, and morphology precedes and syntax is built on morphology, and Gramcord was doing morpholological tags, not syntax.  This theory has persisted and expanded in modern times, even though it is clearly wrong because class has an irreducibly syntactical component.  Modern English does not actually have a lexeme class for many words. Its "class" must be determined by its use in context. "Love" may be a verb or noun depending on its use in the sentence. This is called occurrance class (a covert name for function) rather than lexeme class. The word "she" has a lexeme class. It is always a pronoun. English has many words that have no lexeme class. Greek is much more friendly to lexeme classes, but not with all lexemes. The point here is that usually Gramcord followed the lexeme class method, but sometimes they followed the modern occurrance class. The common word KAI is usually coded as a conjunction, but 10% of the time it is coded as an adverb. This is an occurrance class (a covert syntactical function) rather than a morphological feature of the lexeme. Some adjectives like IOUDAIOS were always coded as a adjectives even though they played both adjectival and substantival roles (lexeme class). Others like EFESIOS were classed as adjectives when they played the the adjectival role but as nouns when they played the substantival role (occurrance class). If an adverb was used as a noun, it still kept its adverb class (lexeme class). But if an adjective was used as an adverb, even though it kept its adjectival form, it was reclassified as an adverb (occurrance class).  The DR grammar regularized this inconsistency by giving each lexeme one lexeme class.
It should be noted that the GRAMCLAS carried in the class hierarchy is only the Gramclass type (the 11 classes). But the content has been altered to make it a lexical class (one class per lexeme) because theoretically the Gramcord class system may be entirely lexeme class or mixed with occurrance class. The original gramclass is also retained, but not compabible with the other classes on any given lexeme, because DR grammar eliminated the occurrance classes.

CLASS.DBF (14 pragmatic classes) divide lxclass. divide thraxclass.
Class is like lxclass except that it divides verbs into finite verbs participles, and infinitives, somewhat the way Thrax did. It is still a functional class like lxclass and lxclass10, but obviously, like nomclass, it is no longer a lexeme class (each lexeme has one class).  In this way the circle of classes is completed. The 14 pragmatic classes are a breakdown of the original Thrax classes.

Comparison of the cycle of 7 classes by the two good properties.
				lexeme class	default function (category)   count
THRAXCLASS	no				no								8
ClasclasS9	no				no								9
nomclass		yes				no								7
ClasclasS8	yes	??			no								8
GRAMCLAS	yes	??			no								11
lxclass10	yes				yes									10
lxclass		yes				yes									12
CLASS			no				yes								14

The ?? means that there were some tendency to occurrance classes , to cross the line between lexeme class and occurrrance function/class. These systems can be made to have lexeme classes, but in practice have mixed lexeme and occurrence classes.
', N'The historic development of class                                                                                                                     ', 43);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Greek Reed Kellog diagrams make a sharp distinction between direct objects (treated as complements on the base line) and indirect objects (treated like adverbs under the verb section of the base line. Reed Kellogg was developed for English, not Greek. In English, there is a sharp distinction between direct objects and indirect object syntax, which is most often prepositional, with the preposition "to" or "for".  But for Greek this distinction is pounding a square peg into a round hole. It does not fit Greek.  Complements of Greek verbs may be accusative, dative or genitive. The dative object and the indirect object are identical in form and case.

ERIC B. SOWELL "Guide to Basic Greek Diagramming"
http://www.oocities.com/fuzzyh/greekdiagram.pdf
Very well written, with a good understanding of the three standard functions.

cat	class	dfunc

S	NO		SB (can never be adjectival)
J	oAJ	SBJ
V	V=nfp	SBJ
P	PM		SBJC
B	BIT		SBJC
C	C		BC (can never be substantival or adjectival)



In Dr Syntax, the epegetical structures are a subkind of appositive in which the structure is (anarthrous) verbal (finite or infinitve but not paticipial), or the head is pronominal. (Pronouns need explaining (not appositives) because pronouns are inherently contentless and substitutionary.) Appositives and epexegetical structure are alike in supplying more information (clarification, explanation, categorization) about substantive heads, and both coming at the end of all the modifiers, after any predicate position or second position attributives or genitives (although the infrequent relative or nominative pendent is also like a proleptic appositive/epexegetical to a pronoun).

The desire to classify the epexegetical clause as attributive, on the analogy of the relative clauses, stems from an incomplete understanding of syntax terminology. Both attributive and epegetical (acfpair=Js,Zs) are modifiers (adjuncts) of the subtantival head, and as such are quite similar in function and even in form when caseless. However, it is a mistake to think of all caseless modifiers of the substantival (including epexegetical) as attributive.



', N'Why epexegetical is substantival and not adjectival (weakness of Reed Kellog)                                                                         ', 44);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'My view of modern grammatical terminology (the machete of precise definition).

Generally, most modern (postmodern) grammar from the last hundred years or more is incoherent and immature and irresponsible. This is due to the romantic postmodern preference for intuition and insight and fresh, warm fuzziness over precision. The one thing that generally characterizes modern grammar is sloppy and imprecise definitions (whether the definitions are profuse or nonexistent). Of course the terms modern and postmodern are rediculous because there have always been plenty of romantic technical people equally hostile to rigor in all ages.  They use terminology as a club or magic wand to impress and suggest authority more than to state experimentally tested results with precision.


Below is a typical example of modern/postmordern romantic technical sloppiness from Wikipedia (http://en.wikipedia.org/wiki/Adjunct_%28grammar%29) 17Apr11, quoted verbatim.

************* quoted section:
In linguistics, an adjunct is an optional, or structurally dispensable, part of a sentence that, when removed, will not affect the remainder of the sentence.[1] A more detailed definition of an adjunct is its attribute as a modifying form, word, or phrase which depends on another form, word, or phrase, being an element of clause structure with adverbial function.[2]

A simple example of this is as follows:

Take the sentence John killed Bill in Central Park on Sunday. In this sentence:

   1. John is the Subject
   2. killed is the Predicator
   3. Bill is the Object
   4. in Central Park is the first Adjunct
   5. on Sunday is the second Adjunct[3]

An adverbial adjunct is a sentence element that usually establishes the circumstances in which the action or state expressed by the verb take place.

The following sentence uses adjuncts of time and place:

    Yesterday, Lorna saw the dog in the garden.

Notice that this example is ambiguous between whether the adjunct "in the garden" modifies the verb "saw" (in which case it is Lorna who saw the dog while she was in the garden) or the noun "the dog" (in which case it is the dog who is in the garden).

This definition can be extended to include adjuncts that modify nouns or other parts of speech (see noun adjunct):

    The large dog in the garden is very friendly.

Adjuncts are always extranuclear; that is, removing an adjunct leaves a grammatically well-formed sentence. It is for this reason that "is very friendly" in the sentence above is not an adjunct; though it is adjectival, it acts as the predicate and its removal would render the sentence meaningless. However, optional complements are also often removable, so not all removable elements are adjuncts. They are contrasted with complements, which are elements directly selected by another element.

************** end of quoted section

Critique of the incoherence of the internet definition.
Most university educated readers will find this definition helpful though incomplete but not wrong. Nevertheless it is 100% illogical and inconherent. This definition is full of both technical vocabulary (like linguistics, structurally, sentence, attribute, modifying form, element, clause, function, circumstances, state, definition, parts of speach, extranuclear, grammatically well-formed, predicate, complements, contrast, directly selected) and also full of the kind of insightful, helpful, explanatory material that postmodern educators admire and require. It even includes the subtle nuances, like the ambiguous modification, that these educators love as clarifying the deep complexity of their subject. However, shockingly to these definition-ful education majors, it is still just incoherent sound bites signifying nothing. Characteristically, it lacks the most elementary requirement of sound thinking, consistent logic. It is attractive, expensive clothing covering a very sick body.

First it starts by defining the adjunct as an optional, dispensible part of the sentence. This would be an adequate start if it supplied defined tests for "optional", but typically we get nothing but examples, so as to allow intuition to operate. Next it contrasts the adjunct with the complement (the non-adjunct).  This contrast is very proper to round out the concept of adjunct. Then, with indescribable stupidity, in the second to the last sentence the central concept of the definition, is 100% demolished, nullified and rendenred meaningless by adding the offhand observation that sometimes the complements are optional too. Basically the whole article is virtually pointless.

Then, in the very last sentence the author veers in a completely unprepared direction with a completely undefined term (directly selected by another element), which is the true "definition" of adjunct/complement. But this definition hides behind undefined gobledegook. Most people will ignore that sentence because they do not know what it means. How could they? And if they are intelligent, they will probably assume that the author does not himself really know what it means operationally anyway, or that the operational definition is just a long arbitrary debatable catelogue, not produced by coherent thinkers anyway. The devil is in the details, and deceit lurks in generalities. "directly selected" is not a definition because definitions have to be defined. It is probably just an opaque cover for some anonymous grammarian''s incomplete, half-baked personal list derived from fuzzy intuition.


Typically, the postmodern definer feels not the least bit of guilt or personal requirement to mitigate this devastating destruction of his core definition.  If the writer had been trained in logic and valued it first, he would think of this definition as a bridge that cars would fall throu. It is a fraud because it misrepresents itself as accomplishing a purpose, but instead he thinks of it as possibly needing improvement, because his values are not Christian and he lacks logical integrity.

Why is the typical postmodern romantic so comfortable with this type of mindlessness, whether reader or writer? He or she does not actually think (logically). He or she merely associates and verbalizes and then feels educated if there is mastery at the regurgitation exam level. An extensive series of sound bytes has been substituted for thinking. The string of vocabulary is so programmed in the educational system that it simply burries thinking, which is just gone almost entirely.  (Logical) thinking is burried so deep under so many layers of indoctrination by the education process that the educated person does not even notice that it is missing.  The professors are not alarmed because they lack Christian values. This type of programmatic carnage is ubiquitous in our modern sound byte books from the universities and internet and communications culture. It is endemic in grammatical and syntactical literature. My approach in DR Grammar to this environment is like escaping from a dark, dense impending jungle of conflicting, sloppy terminology everywhere, hacking my way out vigorously with a big machate of precise definition, backed up by a battery of programmatic constraints to insure that my money is where my mouth is.  The Christian suspects himself of hypocracy and self delusion more than he suspects others, and fears it, and wants to test and eradicate it, and keeps going back to get rid of more and more weeds, which spring up unbidden.



*to confirm the slippriness of the adjunct/complement analysis, see the following pdf article
The Dual Analysis of Adjuncts/Complements in Categorial Grammar
David Dowty
Ohio State University
dowty@ling.ohio-state.edu

http://www.ling.ohio-state.edu/~dowty/papers/degruyter.8x11.pdf
********
The distinction between COMPLEMENTS and ADJUNCTS has a long tradition in grammatical theory, and it is also
included in some way or other in most current formal linguistic theories. But it is a highly vexed distinction for
several reasons, one of which is that no diagnostic criteria have emerged that will reliably distinguish adjuncts from
complements in all cases�too many examples seem to fall into the crack between the two categories, no matter how
theorists wrestle with them.
In this paper, I will argue that this empirical diagnostic �problem� is, in fact, precisely what we should expect
to find in natural language, when a proper understanding of the adjunct/complement distinction is achieved: the key
hypothesis is that a complete grammar should provide a DUAL ANALYSIS of every complement as an adjunct, and
potentially, an analysis of any adjunct as a complement. What this means and why it is motivated by linguistic
evidence will be discussed in detail.


*comment by DK Kenaga
This particular postmodern author has actually noticed the hole in the definition (no reliable diagnostic criteria in all cases) and is slightly bothered by it.  Not to worry however. We have an answer that does not reject the given distinction. This is precisely what we should expect from a natural language. Contradictory data do not invalidate the hypothesis, which in that world is inherently nonfalsifiable (that would be non-multicultural, gasp). Instead we procede to the beloved mystical solution of all romantics. Up is really down and down is really up when you go far enough, and each dimension encompasses the other, and all is one. AUM AUM.The duality is true from our limited perspective, but so is the advaita true, ultimately. We need to leave our petty constricted notions of dead white western logic behind and plunge fearlessly into the great beyond in the interest of true science and knowledge. AUM. AUM. But why did this individual not know about the directly selected rabbit out of the hat? There is no mention of it in his article on the new Categorial Grammar (not just plain old grammar, mind you, but Categorial), although probably his subcategorizing is along the same lines. But since he subcategorizes adverbs, not just complements. He wrecks the whole distinction.









', N'Why modern grammar is incoherent and immature                                                                                                         ', 45);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The six pillars (main parts) of GNTGC
1. syntactical hierarchy of the word grammar as given in the diagram/tree.
2. constructions, including especially grammatical relations, and their generalizations to functions
3. use (dependent and head): the comparison of invariant lexical category (containing lexical and morphological class) with the variable head and dependent functional category of the occurrence (including adjunct-complement adfpair).
4. sectioning of the verbal units
5. TOC (table of contents) as the indexing and organization (bypassing query construction) of topics like verb types, structure types, predicate types, constructions, grammatical relations, adjunct-complement functional pairs, use, articular phrases, relative clause types, negatives, conjunctives, lexemes (including associated licensing), attributive scale, form class, gramcord changes, gapping etc. including links, orders and distribution stats.
6. epages (open office with unicode) including topic articles like comparisons with other systems
	(occurrence page, programmatically constructed, the window to all data with the occurrence)

7. referencing
8. discourse

9. coding policies
10. verse notes
11. computerized system (normalized tables, columns, UK, Fkey, programs)
12. morphology lexeme/simplex/inflections/declension/conjugation/parsing
13. constraints, grammatical rules
14. dictionary of terms
15. indexing of words in epages', N'The 6 pillars (main ideas/foundations) of FGEGNT                                                                                                      ', 46);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The ubiquitous circular type of lexical and functional category (class) in NTG grammar runs like this.
A noun is a person, place or thing. Substantival means used like a noun.
But this is circular. Is a preposition really a thing? Are not preposition and prepositional both concepts?
And since nouns are frequently used adverbially in Greek, then the definition is misleading since substantival is not adverbial. Modern grammarians are only superficially functional because they think that morphological class is primary and function follows from it. But the opposite is the case. Lexical classes of words were invented to serve functions in sentences. Functions are primatives in language, not deduced from class according to FG theory.  Class follows function, not vice versa.

Consequently, the proper way to define lexical category (class), according to functional grammar, is to start by defining function in terms of grammatical relations, and then proceed to define lexical class of the lexeme from a combination of the inflectional forms and statistical distribution of function. A wrinkle in this process is that organizer lexical categories are defined by their predominant head component function (since they have no inherent dependent function), whereas standard and conjunctive lexical categories are defined by their predominant dependent function.

This distribution shows that dependent function is defined precisely by the grammatical relations in sentences first:
SELECT b.dfunc,a.acdfunc,a.grel1,b.grel,count(*) FROM gnt b,report a WHERE a.report=b.report  GROUP BY b.dfunc,a.acdfunc,a.grel1,b.grel INTO CURSOR grel_def_of_dfunc

This distribution shows that standard and conjunctive lexical categories are defined by their most frequent (default) dependent functions
SELECT lxcat,dfunc,count(*) FROM gnt WHERE NOT dfunc$'' i''  GROUP BY lxcat,dfunc

This distribution shows that organizer lexical categories are defined by their most frequent (default) head component functions:
SELECT hlxcat,hfunc,count(*) FROM gnt WHERE NOT EMPTY(hlxcat)  GROUP BY hlxcat,hfunc



', N'Noncircular operational (functional) definition of lexical category                                                                                   ', 47);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The determiner class is a postmodern class. The determiner is postmodern because it is always sloppily defined (as far as I have ever seen), and sloppy definitions are the essence of postmodernism. There is not really any use for the determiner in inflected Greek grammar, but since postmodern people are taught to think that if something is recent it is better than the old, out-of-date stuff, even if it is irrational, therefore GNTGC has included a determiner (lexeme.determ=G/S) so that these poor souls will not feel that something is left out. Some people call determiners specifiers because the techncial impressiveness of a vague concept is enhanced if it has several names. Normally articles that talk about determiners or specifiers assure us that they are in all languages but work differently in each language, as if these authors actually knew many languages. Frequently the determiner function descends to the morpheme level and does not even apply to real words. It is all very amazing hocus pocus and too technical for ordinary people to master. Although learners-by-example can easily identify some examples, they will be uncertain about others, especially in languages besides English.





Here is a very typical article about determiners on the erudite website 
(http://www.edurite.com/kbase/determinant-example) 8Sep12

A determiner is a noun-modifier that expresses the reference of a noun or noun-phrase in the context, rather than attributes expressed by adjectives. This function is usually performed by articles, demonstratives, possessive determiners, or quantifiers.

In most Indo-European languages, determiners are either independent words or clitics that precede the rest of the noun-phrase. In other languages, determiners are prefixed or suffixed to the noun, or even change the noun''s form. For example, in Swedishbok "book", when definite, becomes boken "the book" (suffixed definite articles are common in Scandinavian languages).

Some constructions, such as those that use names of school subjects ("Physics uses mathematics"), don''t use a determiner. This condition is called the "zero determiner" instance.

X-bar theory contends that every noun has a corresponding determiner. In a case where a noun does not have a pronounced determiner, X-bar theory hypothesizes the presence of a zero article.

Determiners, in English, form a closed class of words that number about 50 (not counting the cardinal numerals) and include:

Alternative determiners: another,other, somebodyelse,different
Articles: a, an,the
Cardinal numbers: zero,one,two,fifty,infinite, etc.
Degree determiners/Partitive determiners: many,much,few,little,several,most
Demonstratives: this,that,these,those,which
Disjunctive determiners: either,neither
Distributive determiners: each,every
Elective determiners: any,either,whichever

[DKK comment. First the "grammarians" have mixed class and function. Next they pretend that they have a closed class, but if they did have only 50 words they could easily list them. But you can be sure that no two grammarians would come up with the same list except by collusion because there is no careful definition. Next they feel no need to give any justification for why some words from various established casses should be culled out to form a new class. This is because the more postmodern education students receive, the dumber they are and the less they doubt professors. The determiner inventers know that these dumb students will mostly not question the validity of their invention. They realize that postmodern students cannot think and will not even notice their absurdities. For example determiner suffixes are not mentioned in Indo-European, and boken is not at all an example of a suffix in one of the other languages because Sweedish is Indo-European. And the invisibible zero article, which the authors assure us is "present" anyway even though we cannot see it, is about as present as the emperor''s invisible cloths. Science wants Occam''s rasor, but they have thrown out both. The only reason they could even imagine anyone would be dumb enough to swallow the invisible but present zero article is because they themselves have trained their students to be so gullible. Some determiner systems break them down into specific and general, which can somewhat correspond to the idea of definite and indefinite articles, but other systems mix them in together.]

Here is another typical description of determiners from The British Council (http://learnenglish.britishcouncil.org/en/english-grammar/determiners-and-quantifiers) 

General and specific determiners

Determiners are words which come at the beginning of the noun phrase.

They tell us whether the noun phrase is specific or general.

Determiners are either specific or general
Specific determiners:

The specific determiners are:

    the definite article: the
    possessives: my, your, his, her, its; our, their, whose
    demonstratives: this, that, these, those
    interrogatives: which

We use a specific determiner when we believe the listener/reader knows exactly what we are referring to:

Can you pass me the salt please?
Look at those lovely flowers.
Thank you very much for your letter.
Whose coat is this?
General determiners:

The general determiners are:

    a; an; any; another; other; what


[DKK comment: Like most such lists, it consists of nothing but example including adjectives, numbers, articles and pronouns (various classes, open and closed) mixing adjectival and substantival classes with various declensions with no regard to form class. If there is a formal definition, it has no relevence to inflected Greek.  If determiners merely comprised a part of some class, they could be identified as a subclass. But since they include parts of three classes they cannot be combined into one class in GNTGC, which has a more careful definition of form classes based on classical grammar. The ieda of form class is unfamiliar to postmodern, uninflected-English speaking grammarians, who enjoy inventing new classes at the expense of their bewildered but gullible students.]


There are probably no sites in existence that deviate from the postmodern system of only giving examples.
Many sites are careful to warn that their list is not exhaustive, but what they fail to disclose is that they are incapable of providing such a list even they pretend that it is a closed class.


From the Learn English website 
http://www.learnenglish.de/grammar/determinertext.htm

The specific determiners are:
the definite article : the
demonstratives : this, that, these, those
possessives : my, your, his, her, its, our, their

For example:-

"The dog barked at the boy."
"These apples are rotten."
"Their bus was late."

You use general determiners to talk about people or things without saying exactly who or what they are.

The general determiners are:
the indefinite articles : a, an

a few
a little
all
another
any
	both
each
either
enough
every 	few
fewer
less
little
many
more
most
much 	
neither
no
other
several
some 
[DKK  comment. This website pretends to give them all but forgot the numbers]

Huddleston has an 1800 page Grammar of English and starts right away with determiners, but never gives anything but examples.
Halliday interchanges the terms determiner and deictic. Then he gives many examples of deictics that are adjectives  but not found in the other lists of determiners by other authors.


http://www.phon.ucl.ac.uk/home/dick/enc2010/articles/determiner.htm
This site pretends to have a complete list of all determiners, but they lack a number of them that others give. Inconsistently they include substantival personal pronouns like you and us that are not attributive or noun modifiers at all. They are having fun inventing their own reality. It is a typical postmodern exercise.
', N'The postmodern determiner class                                                                                                                       ', 48);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'SELECT ord,count(*),ROUND(count(*)/651.79,0) as pct FROM gnt a,report b WHERE a.report=b.report AND hdptr>0 GROUP BY ord

No required order 39%
head must come first 26%
dependent must come first 35
This shows that about 60% of Greek grammatical relations are order driven by occurrence. This means that the order of the dependent and head are fixed. Frequent examples are articles, coordinating conjunctions and prepositions.

APP 1%
OP 16%
A 30%
K 4%
MCONJ 2%

However, this 60% figure is artificial. It includes GEN, IO, BSUBS, CIR, DD, DO, SUBJ, J under certain conditions.

The conclusion is that since articular and prepositional relations make up about 46% of all relations, they are the cause of order-drivenness in Greek. But the rest is artificial, caused by the GNTGC report coding method which distinguishes GEN1 from GEN2 and POPR1and POPR2 and J1 from J2 and JPP1 from JPP2. So aside from the 46% (which is common to Greek and English) the assertion that Greek is relatively order-free compared to English is largely true. However the positions of the modifiers of the substantival syntagma show that the common components of the common substantival syntagma are far from orderfree.
', N'To what extent is Greek order-driven like English instead of having syntax determined by inflection?                                                  ', 49);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Policies concerning completed periods
1. if any finite verb in a period is complete (with report) then all must be complete (sqlnum=30)


Policies concerning incomplete sentences or phrases
Distribution of fragments, including discourse status
SELECT report,phras2,class,discours,count(*) FROM gnt WHERE ''FRAG''$phras2 OR ''FRAG''$report GROUP BY phras2,report,class,discours INTO CURSOR fragdist



The GNTGC coding policy concerning nominal or other sentences or clauses that are without an explicit finite verb is to supply the ellipsis in order to be able to code the structure hierarchy. The primary exception is for discourse fragments, either within a sentence headed by a discourse head, or independent fragments within an extended discourse. 

SELECT count(*),a.ellips,a.eljust,e.descrip FROM gnt a,eljust e WHERE a.eljust=e.eljust GROUP BY a.ellips,a.eljust,e.descrip
', N'Incomplete sentences, ellipsis, anacolouthon, fragments                                                                                               ', 50);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The Wikipedia entry for X-Bar http://en.wikipedia.org/wiki/X-bar
Originally, CS grammar wanted to focus on the observable structure of sentences.  The ultimate components of each component node were actual words with lexical categories.  However, as CS grammar eventually wanted to deal with other phenomena such as (assumed) ellipsis and even functions usually reserved for morphemes or word properties such as inflection or tense.  Such additional input to the basic words of the clause are called SLOTS. (I use them for dual functions, but mine are more conservative).

In the Wikipedia entery for X-Bar there is a slot for inflection, reserved for the present tense MARKER.  And in fact, the clause is called IP at the top.  To me, this is the ultimate irony.  Modern (supposedly UG) CS grammar was born in rebellion against traditional classical grammar especially since English is order dependent (a fixation of all CS grammar) and classical grammar indicates grammatical relations, tense, mood etc via inflection.  Now, after rejecting the classical grammar which focused on inflection, the CS grammarians discover that it was not a good idea to ignore inflection after all and they reintroduce it as if it was their discovery, but in a more klutzy way.

One of the typical slots is for I=inflection.
Here is a typical site that includes a slot for the tense of an IP.
http://www.sp.uconn.edu/~li101is1/FALL03/10-15.pdf

Simpler Syntax (Culicover) says of these slots: what they (SS) are doing amounts to a ''''recorrection'''' of certain unhelpful and complexifying directions generative grammar has taken since the mid 1960s  [DKK note: i.e. during most of its existence since Chomsky]

Submark clauses:
1. relative pronouns RCLAU
2. interrogative pronouns QCLAU (there are also a few interrogative conjunctions or adverbs)
3. subordinators = subordinating conjunctions, like OTI or INA
Submark clauses are the converse of main.

There are a number of surbmark clauses (not main) of all three types that are DD, although DD direct discourse is dependent, not independent.
', N'X-bar and slots                                                                                                                                       ', 51);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The word grammar somewhat blurs the distinction between the word and the structure it represents/defines. In relations, the dependent word represents a structure, while the head component functions as an individual word. The relation is between a dependent structure (or at least a dependent as representative of its structure) and a head, not merely between two words or between two structures.

In the normal head relation, the organizer head relates down to its dependent/object as an individual verb or preposition.  In contrast, organizer words always relate up to their head as a representative of the phrasal VP/PP they define. Even though the medial standard word normally retains its same original function in both directions, it still relates to its dependents as an individual word and to its head as the representative of its structure (phrase).

There could be exceptions to this neat division (relating as individual word down, as phrasal representative up).
In the exceptional report=AC, the article substantivizes its finite verbal head.  This substantivization affects the verb''s relation with its head, but not its relation with its dependents.  Does the article apply to the individual head or to the whole phrase?  As exasperating as it may seem, the question does not need to be answered in order to operate the system.  If it does need to be answered, it may be answered arbitrarily in a clean, systematic way by saying that every head relates to all its dependents as an individual word, and every dependent relates directly to its head as a representative of its own structure.  (29Jul09 But consider the report.wholestruc.) In short, phrases do not relate to phrases (except in the set-subset way). And words do not relate just as individual words up to their head or as words up to a superior phrase. And heads do not relate as phrases down to their dependents. In fact no two words ever relate to eachother alone, except that when the dependent is basic, the word and its one-word phrasal structure are identical.  So it may be said that relations are between a dependent as the phrasal representative of its structure, and the head as an individual word.

Michael Palmer in his N-bar book has an embarassing section in which he accuses A T Robertson of failing to identify the difference between a noun and a noun phrase.  The reason Robertson considered that distinction irrelevant is that the noun always serves as a representative of its own phrase in its relation to the noun''s head.  The reason Palmer thinks that this is inadequate is that he believes that the definition of the noun phrase must be determined empirically.  For example in the phrase O AGAQOS ANQRWPOS, Palmer believes that AGAQOS ANQRWPOS is a legitimate component, but O ANQRWPOS is not (the articular node branches above the adjectival node), even though both types of components occur as fragments (distribution evidence).  In contrast, I believe that Palmer would be unable to aduce evidence that necessitates his particular node model, that I could not reduce to relative subjective preference.  As much as he talked about the need for evidence, he certainly did not even attempt to justify his model in his n-bar book.

Let us consider some additional cases.  My GNTGC word grammar places the article dependent on a par with the appositional dependent. GNTGCs do not obey the binary branching rule of CS.  The CS tree would place the appositional node above (more remote from) the articular node, in the node tree, as if the whole appositional phrase complemented the whole noun/substantival phrase.  Isn''t something being lost in my word grammar that fails to prepresent this type of differential clossness of the dependents (Feb 08 see intimlev that addresses it)?

Consider the distribution of substantival dependents (dependents, complements, adnominals):
1. article							4051
2. genitive/possesive pronoun	1773
3. adj (1st, 2nd pos)				1739 (including relative, participial and prepositional)
4. appositive						340
5. epexetical (verbal app)			194 (clausal or infinitive appositives)
6. nominative pendent			45
a few stragglers				JACC,DATJ,GCMP,WSJ (about 35 in all)
All dependents (dependent structures) of substantival heads fall in 6 main types.
Obviously the last three exhibit a greater degree of separation (especially physically) than the first three.
And within the adjectives, the VP exhibit more separation than the standard structures.
Beyond that, statistics could be compiled about structural continuity or interruption.
Beyond that, I personally am unaware of what sorts of nuances the differential and more subjective dependent could "solve" that the simpler and sturdier word grammar hierarchy does not solve that would make it more powerful, explanatory, integrative and appealing. Definitions are inherently somewhat arbetrary, but still upfront and objective. But I personally find the dependent positions arbitrary in detail and so not objective.  I would have to see that issue addressed much more seriously than is done in Palmer''s n-bar book, and I would need to see some more weighty advantages, to compensate for the objectivity of the word grammar before I would switch to the dependent.
My maximal projection GNTGC approach to the staged X-bar binary construction of components is a more nuanced continuum of relative intimacy that does the same thing, but more flexibly.

SELECT r.fpair,r.dfunc,r.hfunc,r.greport,MIN(r.report),MAX(r.report),count(distinct r.report),count(*) from gnt a,report r WHERE r.hfunc=''S'' AND a.report=r.report AND periodcmpl=1 GROUP BY r.fpair,r.dfunc,r.hfunc,r.greport
', N'Michael Parmer (poor)                                                                                                                                 ', 52);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'My GNTGC uses the noun head instead of head (referring to a word but not to a phrase).
It is equivalent to part of what CS grammar calls head, but not to another meaning.

CS grammar uses the term head to refer either to the lexical head (a word) of a constituent, or to the head constituent of the matrix constituent (a phrase).
In CS, a constituent that is an intermediate projection may have a head constituent (subpart) that has the same lexical head as the maximal projection. For example barn is the lexical head of the maximal projection "the red barn" and of the intermediate N-bar projection (noun?) "red barn".

My grammar never uses the term head to refer to a phrase, structure or constituent.  It is IMPOSSIBLE for GNTGC to contain any structure that even COULD be CALLED a head constituent.  It is not a semantic issue, as is so common in postmodern CS grammar.  Specifically, and perhaps shockingly, the predicate, an essential component of the definition of a clause, is not a structure in the GNTGC.  The clause does have a predicte, and it is easily recognized in the GNTGC tree. But it is not a structure, even though it has a head, because the subject is its dependent complement (here I side with most CS moderns).  Neither is the apodosis or the coordinate conjunction (which does not even have a head).

My GNTGC (which must necessarily reject the binary branching principle of constituents) does not use any intermediate projections or any head structures. All structures are "maximal projections" in the sense that all of the subconstituents of a word fall immediately or remotely under the only one constituent headed by the word.  In other words every GNTGC word has only one structure whereas CS words may have (be head of) two constituent structures/projections.

The implication here is that the immediate subconstituents of a constituent (structure) are often quite different from the immediate substructures (dependents) of a GNTGC structure.  CS has both more and less immediate constituents.  With Binary branching, obviously they have less subconstituents, because an GNTGC structure may easily have six or more immediate substructures. However CS constituents also have intermediate projection constituents that GNTGC structure lacks.  The constituent structure of a maximal projection of a constituent with a specifier is always different from the maximal projection of the same GNTGC structure.

', N'Comparison of head in FGEGNT and CS grammar                                                                                                           ', 53);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The GNTGC structure (the phrase containint the head and all its subordinates) contains the same words as the CS constituent called the maximal projection of the head, although it is often structured differently.
The two main constituents of the binary branching maximal projection of the head are the dependent specifier constituent and the head X-bar constituent. The X-bar is an intermediate component, not containing all the subordinates of the head. The maximal projection and its subset X-bar share the same lexical head.  This is impossible in the GNTGC structure since only one structure exists for any given word. (By the way, typically the X-bar users are inconsistent in their terminology.  Some have several layers of X-bar X'' capped by XP, the max proj.  Others have X'', X'''', X'''''' and reject the XP (phrasal) notation.)
The reason that the gerpy pedantic terms x-bar, intermediate projection and maximal projection of the head were introduced by CS, as if thay had discovered something, is that they had originally rejected hierarchy and then when they discovered that they were mistaken and needed to reintroduce it, they could not use the classical hierarchical terms they had rejected because then it would be obvous that they not only had discovered nothing new but that, even worse, they had simply been ignorant in their anti-classical invective.
In its plethora of ever-changing jargon, CS is your typical social science trying to look like real science.', N'CS grammar                                                                                                                                            ', 54);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Conjunctions (invariant lexical class) are usually conjunctive (function of the NT occurrence). Conjunctive function is generally 1.) coordinating like KAI or 2.) subordinating like INA, although some conjunctions are only 3.) main like GAR. Conjunctions may also be adverbial but never substantival or adjectival.

A coordinate construction is a set of two or more components, sibling words (and their structures) called conjuncts, reporting to the same head and having the same general grammitacal relation (report.kairep) to the head, all marked in gnt with the same kaigrp. The head of the conjuncts is never in the coordinate construction; so a coordinate construction is a construction, never a structure. The siblings (conjuncts) are usually joined by conjunctive coordinating conjunctions (dfunc=C, marked with report=K and the same kaigpr). The coordinators (conjunctive coordinating conjunctions) are also "in" the coordinate construction as dependents of the conjuncts). If conjuncts need to be coordinated even though they lack conjunctions, they are explicitly identified as asyndeton conjuncts (asynd=A).   Normally conjunctions attatch conjuncts sequentially to the construction.  The conjunctions are generally considered to be binary, attaching one coordinate at a time to the construction.  Sometimes there is a leading conjunction (a dependent of the first conjunct), either untranslated or sometimes translated as BOTH.  Coordinating conjunctions always precede the conjunct except for the postpositive DE/TE.

The purpose of coordinate constructions is economy of language (or ellipsis).  Although the verb takes only one direct object, a coordinate construction may substitute for the DO.  This is equivalent to a coordinate construction of organizer structures each with the same verb repeated but different DO''s.

The term construction is chosen to correspond with structure. Most phrases of grammar are either (single-headed) structures or semistructures, or (multiheaded) coordinate constructions.  The structures and semistructures are pyramids or cones with a single apex while the coordinate constructions are frustra of cones or pyramids.

Coordinate constructions enable distal dependents (also called shared dependents) via gnt.sharedinf and gnt.distlhd. A distal dependent of a coordinate is the dependent of a coordinate sibling (enabled by shared inf). Distal dependents violate hierarchy. However they are essential to syntax. For example anarthrous structures have different syntax from articular structures, but often coordinates share the article (placed on only the first), but all coordinates are effectively articular. Similarly other dependents such as markers like subordinators or relative pronouns may be shared. Corresp.dbf is a table of all the proximal head-dependent pairs coded in gnt via a.gntnum=b.hdptr, plus all the distal head-dependent pairs. Corresp is autogenerated each run of syntxsql1.prg. In a few cases, the same dependent may have a proximal report in gnt and a distal report in otherels.dbf that is injected into corresp.dbf.', N'coordinate construction, conjunct                                                                                                                     ', 55);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Constituent structure (CS) grammar is one of the numerous modern grammars that are diagrammed with the constituent structure (hierarchical) tree. Most popular modern grammars use this tree. People make a mistake when they underestimate the diagram, especially people who do not like diagrams.  The diagram illustrates (and later determines) the fundamental way that the grammar is structured in the grammarian''s mind and then in expression.

The distinguishing feature of the CS tree is that it puts the adjective (or any dependent) and its head on the same vertical level,  two equal constituents of the same node-phrase, whereas classical grammar draws a diagram with the adjective under the head (typically a noun).  The model is the join process to form successive phrase sets. CS grammar has become dominated by the X-bar theory. In that theory, one of the (usually binary) constituents dominates as the head and the other is subordinate as the dependent/modifier/etc.  But that theoretical hierarchy is usually conceiled (implicit in theory but not revealed by the tree structure or labeling). If it is made explicit, it requires labels. These labels are usually missing due to minimalist goals. But in no case does CS grammar allows the diagram lines and levels to express the natural hierarchal dependent. CS grammar is trapped by its tree in a perpetual adolescent rebelion against classical (inflection based) grammar and cannot acknowledge the fact that its tree has a historical mistake.  There was more to classical grammar''s grammatical relations than generations of rebel grammarians understood.

History.
Many of the early drawers of CS trees nievely hoped to bypass grammatical relations and substitute lexical categories like VP and diagrammatic relations to derive the hierarchical relations. So they drew the egalitarian diagrams with the head and dependent on the same level in rebellion against classical inflectional hierarchy. When cooler heads eventually prevailed and the need for the head-dependent hierarchy was recognized in syntax, they attemped to remedy the deficiency by supplying head/dependent labels, sporadically. But they never corrected the basic egalitarian design mistake of the CS tree join to reflect the natural hierarchy. Now they are stuck with the immature design.  But Greek students do not need to be stuck with it.

Defect 1.
CS grammar pretends to be test-based and emiperical. It has lots of tests.  This is like software advertizements that claim thousands of  features.  The feature count is meaningless unless they are features you need. The empirical tests do not actually prove that the CS hierarchy is right. The determination of the grammatical hierarchy (which constituent is head and which is dependent) that underlies most CS grammar is not empirically based, contrary to the advertizement. This is proved incontrovertably by the fact that different CS grammars make different choices for the constituent head. For example some take the complementizer to be the head while some make the verb to be head of the dependent clause. Some even take the article to be the head of the noun phrase on the theory that it comes first and initates the NP (there are many other subjective CS variants) (Subjective does not mean arbitrary).  Although Radford does the usual bragging about how his modern CS grammar is test-based and empirical, he still blurts out the damning truth that all grammar is a "construct". What he means to admit is that grammar is a theoretical system that attempts to provide a comprehensive, uniform, economical (and hopefilly simple and elegant ) explanation of the grammatical phenomena. So the grammarian has subjective options.  The options must not contradict empirical facts, but they are not otherwise determined by empirical facts. No amount of empericism can determine that classical or CS grammar is wrong. One of the options is head/dependent. That is not entirely an empirical fact and never will be. Should the verb be over the subject or vice versa.  The way you draw the hierarchy in the tree is clearly NOT determined by empirical facts. It is a theoretical decision, influenced by various considerations.

Defect 2.
CS grammar typically pretends that word class/category (parts of speach) is objective and that word function is derivative and secondary, and CS grammar embodies this misunderstanding in its CS tree.  CS grammar mostly has an explicit or underlying hostility to function and erases functional labels from the tree.  Instead of "subject" it will almost always use the categorical node lable NP (noun phrase). Again, this results from a confusion over what is objective and subjective (like the emperical tests). Many words fall in several categories. For example KAI may be a conjunction or adverb. Its category is not lexical or objective. Love may be a noun or verb. The damning fact for CS grammar is that although many words have a unique lexical (objective) category, many other words require (subjective) context to determine the category. The context is function (how the word is used in its syntactical setting). So in general, category is not lexically objective and is not independent of function. Quite simply category is the initial phase of function.  "The saints" is a noun because context puts the lexical adjective in a substantival function.  Although this syntactical reasignment of lexical categories to different functions occurs somewhat in non-inflexional English, it is endemic in inflexional Greek.  So once again the modern CS pretence to being more objective, as embodied in its diagram, is spurious.  The CS prejudice against grammatical function is enforced by the common CS algebraic view of phrasal relations as set-theory word-sets contained within word-sets rather than as focused on the grammatical relations of the phrases with eachother. It is all pseudo-objectivity.

Defect 3.
The secret grammatical hierarchy error.
CS grammar never admits its adolescent hierarchical error embodied in its hierarchical tree with the adjective on the same level with its head. As long as it is CS grammar, without fundamentally redesigning its tree, it can never outgrow this error. After rebelling against the perceived tyranny of classical (read traditional) grammar for a hundred years, CS grammarians embodied their mistaken pseudo-objective view of hierarchy in their CS tree in the mid 20th century as a complete symbolic rejection of the classical Reed Kellogg diagraming that persisted in NT Greek grammar up to the end of the 20th century.  Foolishly, the modern greek syntax diagrammers like Logos (OpenText/Cascadia) have abandoned the natural classic diagram hierarchy and succumbed to the CS tree, at least partially, on the pathetic theory that modern is better. (Even any Darwinian can tell you that most new mutations are worse, and that the actual improvements need to prove themselves with time, not merely with faddish herd academic acceptance).
The fact that the adjective is hierarchically subordinate to its head is morphologically objective in an inflectional language like Greek where the adjective derives its case, gender and number from the noun, not vice versa.  But CS grammar was born in an English rebellion against classical inflecitonal grammar and wanted to defy the classical (traditional) concept of relational hierarchy. Instead, it substituted a pseudo-algebraic set theory of the hierarchy of phrase boxes within phrase boxes. One phrase was hierarchically above the other because it contained (had even more words than) the other.  The CS phrase node is the expression of joining unlabeled undiferentiated constituents into larger constituents (sets).  Set theory seemed magically objective to the CS founders as opposed to relational theory, which seemed darkly subjective.  But syntactical grammar is on a functional/relational teather that no pretence of objectivity can escape.  The CS theoretical grammar can be and was historically constructed without grammatical hierarchy.  But it is so impoverished that eventually the CS grammarians mostly had to admit that, yes, the idea of grammatical hierarchy (head and dependent) within the components of the same node is so useful in explaining the grammatical phenomena that we need it in our theory.  It is now most widely taken as a requirement in CS grammar that one of the components is the head.  The popular maximal projection theory is predicated on the requirement of a grammatical head component.

But what does this clutzy complexity of the maximal projection and the conceiled hierarchy boil down to.  If the CS hierarchical tree diagrammers had drawn the adjective under the head where it belongs in the first place, they would not need the maximal projections because there would not be any other kind of nodes. Constituents are not merely equal members joined in a set phrase as the CS tree portrays. Instead, the hierarchical grammatical relations between the constituents is the underlying reason that the phrase hierarchy exists in the first place. And this hierarchy is derived from function, not merely category.  CS grammar is forever trapped in its historic mistake of antifunctional pseudo-objectivity.  It has tacitly admitted that it was wrong about the uselessness of grammatical hierarchy (as opposed to "objective" phrase hierarchy), by surreptititiously reintroducing the fundamental requirement of the head constituent.  But if it redrew its tree in accordance with its somewhat more mature theory, it would have to admit that the entire hieriarchical basis of CS grammar had taken a bad fork in the road.  To admit that the Reed Kellogg diagramm is a better explanation of the Greek hierarchical facts than the CS tree is simply for the CS grammar to commit suicide.  It is time for the funeral, but of course with academic momentum that will not happen for a long time if ever.  And of course CS grammar will never be dead because even an inferior grammar is not objectively wrong. It just does not serve as well.  
Logos and much of modern NT grammar is not wrong in substituting the CS tree. It is simply going backward when it thinks it is going forward.  Sometimes the old parents are wiser than the adult children, but the inner child of the past cannot see that.
', N'constituent structure grammar (3 defects)                                                                                                             ', 56);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The structure in the word grammar (dependent grammar, relational grammar) is different from the constituent in one of the prevailing modern Chomskian-type constituent structure grammars, which usually use the same constituent structure diagrams, developed by Bloomfield or his followers in the 1930''s and 1940''s.  Of course there is a great difference between the structuralist grammars and the generative grammars. However they both use constituent structures and constituent structure diagrams.

So there are three general methods of sentence organization, as identified by the diagrams.
1. The Reed Kellogg diagrams as known by most NT diagrammers throughout the 20th century.
2. The constituent structure diagrams (node diagrams) known in most English speaking grammar works now.
3. The word structure diagrams which may be used with the relational grammars.
4. Halliday (and OTO after him) is shy about diagrams. He approaches RK in the clause line and CS for word groups.
	OTO in Logos uses the vertical Reed Kellogg non-hierarchical line for the VP, but CS for the substantival structures below the clause line.

(As an odd problem, word grammars, like Richard Hudson''s, often reject any kind of serious diagramming, even the natural hierarchical ones, in favor of curved arrows connecting words in a linear sentence.)

Both my system (a GNTGC relational grammar) and the constituent structure grammars use grammatical relations and structures.  Here is Trask''s definition of structure (which also works in constituent structures):

*****
Syntagmatic relation: a relation between two elements of a single structure (e.g. between the verb and its object).
Structure: set of syntagmatic relations among the elements of a sentence or subpart of it (the way the subparts are put together).
Constituent: part of the sentence, syntactical unit within the sentence structure identified by its behavior in tests using criteria like displacement, coordination, ellipsis and pro-form antecedent. In the tree diagram, the constituent is represented as a branch dominated by a single node.  Usually only a continuous sequence dependents as a constituent.
*********
Main differneces:
Every constituent with one head is a structure. However only maximal projections are GNTGC structures. Constituents that are Intermediate projections, not containing all their subordinates, are not GNTGC structures. These all are multiple concentric proper subset constituents with the same head.  So GNTGC has one structure per word, while CS usually has more but never less. CS components have heads and head components (which may be multiword structures), supposedly always, but GNTGC structures never have head structures, they only have heads.  Probably the main difference between GNTGC structures and CS component/structures is the unlabeled trademark secret hierarchy (head-dependent).  GNTGC is definitionally hierarchical for every word, even conjunctions.  But the CS tree often conceils large parts of its hierarchy by putting the head and dependent constituents on a level with no relational label.  Finally CS grammar is essentially hostile to inflectional classical grammar and order dependent in a way that does not work for Greek.
Why does constituent structure (CS) grammar favor intermediate projections (the x-bar)? It provides a method for grading the words of the maximal projection according to their degree of inner and outer intimacy, and their scope.  Some words seem to apply to the whole projection/structure. Others seem to apply only to the particularly to the head and not to the whole structure. In the English NP "this big thing", "this" seems to apply to "big-thing" not just to "thing", but "big" seems to apply directly to "thing" only. However, the Greek construction "this the thing the big" messes up this subjective perception.  Here the "the" is closer to "thing" than "this" is. And "big" seems more removed from "thing" than it does in English.  English grammar is big on determiners. But generally determiners like "this" or "all" or possessive pronouns (MOU) require articles in Greek, so the Greek "articular" serves for most of determiner-land in English UG, and the whole concept of determiners is of little value in Greek. Gasp.




*******
Take a typical verbless sentence with four explicit (TIS METOCH DIKAIOSUNh ANOMIa) and one implicit (ESTIN) non-conjunctive words:
2Cor 6:14 TIS GAR METOCH DIKAIOSUNh KAI ANOMIa?
The CS tree generally rejects this sentence because the constituent (TIS METOCH) is discontinuous and fails one of the main requirements for constituenthood in the so-called UG (universal grammar).   But suppose we chuck out the continuity requirement for inflected Greek.  Normally coordinating conjunctions like KAI are a serious problem for the CS tree system because the so-called UG requires components to be paired, containing one head and one dependent. What to do with the triad DIKAIOSUNj KAI ANOMIa?  Suppose we also chuck out the binary rule of the modern UG/constituent structure grammar.  Then, besides the sentence conjunction GAR and the implicit verb ESTIN, we are left with phrases: the nominative subject METOCH and the dative indirect objects: DIKAIOSUNj KAI ANOMIa. After forming the indirect object constituent by coordination, the CS tree combines the indirect object with the implicit verb ESTIN to form the predicate constituent. Then it forms the sentence by combining the predicate and subject: four multiword constituents (nodes) (besides the individual words) in a hierarchy of three layers: subject, predicate, compound indirect object and the clause.  The GNTGC tree, in contrast, has two multiword structures (the subject and the sentence) at two levels.  Each of the two one-word direct objects hooks immediately to the implicit verb which represents the sentence.  The predicate of this sentence, although not a structure, is identified implicitly as the supplement of the subject.  The CS tree sentence has four (non-conjunctive) members: verb, subject and the two indirect objects. The noun phrase has two words.  The only relations in the sentence are the noun-adjective, the verb-subject and the verb-direct-object (twice).  Both trees need to make some provision for the two conjunctions.  While the GNTGC tree has only four relation lines each connecting a dependent word up to its head, the CS tree has 8 non-conjunctive constituent lines each connecting up to one of the four nodes.  The CS tree for this sentence is twice as elaborate as the GNTGC tree and fails to demonstrate the obvious hierarchical feature of the interrogative adjective TIS taking its case from the head noun METOCH.
The relative simplicity and streamlined lack of clutter illustrates why the GNTGC tree is more suited to demonstrating the relations and phrases of the NT Greek  sentence than the CS (constituent structure phrase marker) tree is.

Note that in the non-graphic data base, the nodes are equivalent to rows and the relational branches are equivalent to normalized pointers (foreign parent keys) in the child records.  The organization is somewhat different from most normalized data bases in that the child rows relate back up to parent rows in the same table. However the strict tree hierarchy prevails as in the normalized system with each row (except the independent rows) having exactly one parent row.  (The data base simply does not reflect some intermediate constituents usually X-bar.)

The practical compromise.
I have made a practical compromise (in the data base) between the three worlds, relational, phrasal and conjunctive. I have created the hdptr (superior pointer) that combines them all as if they were compatible.  I have consistently ordered the relational pairs so that no functional conjunction (coordinating, complementizing, subordinating) ever heads any dependent in hdptr (no hdptr ever points to a conjunction), although the conjunctions have their own separate pointers telling what conjunct pairs they link.  The conjunction is basic, like the functional article. Its hdptr points to the head of the structure in which I want the conjunction to appear, IIFF I want any immediate conjunctions to appear in the phrase (that IF is an option, not a requirement). Since the hdptr would be used to construct the tree, the same is said about the position of the conjunction in the tree.  The position of the conjunction in the tree is not determined by its hdptr, the way hdptr determines the positions for all other categories.  Its tree position is conventional: it does not represent either its relational or phrasal position. Personally, on the tree, I would favor drawing a node vertically between the coordinate conjuncts and their head  I would bring all the conjunct relation lines up together at the node before the head. The one stem line from the node up to the head would be labeled with the relation. But it would be UNDERSTOOD that the conjuncts were not actually related to the head as a group. (That is just a fiction to emphasize the coordinate construction in the tree). The actual relations would still be from the individual conjuncts throught the node up to the headowrd (the lines become bundled in one cable at the node). All relations would still be word to word. The conjunctions themselves would occur laterally between the conjuncts on the same horizontal level, with horizontal WEB lines (not hierarchical relational lines) connecting. So if there were 3 conjuncts and 2 conjunctions, there would be four horizontal web lines (of a distinctively different symbology from the vertical/diagonal relational lines.

Coordinate, subordinate and complementizing relations are actually triadic, not binary. They involve the two conjuncts plus the explicit link. While coordinate conjuncts are same-level sibs and the subordinate conjuncts have a direct hierarchical relation, the relation between the conjunctions themselves and the conjuncts is not hierarchical.  It is merely phrasal.  And even then it is detachably phrasal.  The phrasal conjunction in its phrase has a different, more tentative member status from all the other phrasal members. It is a provisional, extrinsic member. Any lower conjunctions of the structure that do not relate directly to the structure head are fully intrinsic to the phrase.

As for the arrows, I never liked the direction of all the tree diagrams and word diagrams from top down to the dependents, although the direction may seem arbitrary at first. This direction violates the sensible normalization direction where the child row contain the one parent foreign key that points up to the parent.  The old pointer set structure pointing down from the parent to multiple child rows whose keys were stored in the parent row was mostly abandoned in the early days of data processing.  Millions of normalized child tables around the world have their pointer pointing up to the parent row.  Even though the word relations put the parent and child rows in the same table, the normalization direction of pointing remains the same.

The GNTGC structure could be described simply for CS users as one (non-binary) maximal perjection per word, in which the head is graphically differentiated from its dependent, with no x-bar joins, so that every node is a word and every word is a node.

In the GNTGC word syntax one word always goes graphically over the other, whereas in CS the graphics fail to differentiate. Both LOOK hierarchical. But word grammar IS hierarchal in its visual depiction of the word-word hierarchy wherase from the beginning the CS trees deliberately conceiled that non-egalitarian hierarchy that they despised, and they still conceil it, even though most could not express the reason.
', N'GNT GC structure is different from CS constituent                                                                                                     ', 57);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'In English, the verb doninates the predicate, but the subject and predicate are equal in dominance over the clause. However, in Greek the finite verb IS both subject and head of the predicate. The greek personal verb is always a bi-class compound word containing the subject morpheme. In English grammar, the focus of the sentence is on the balance between the subject and predicate. English grammar is sloppy in its terminology, and when it says sentence it could mean simple sentence, not compound sentence, which means independent clause. However what English grammar is really talking about with subject and predicate is any clause, not merely a simple sentence. The same division occurs for subordinate and relative clauses. In English and in Greek, the subject and predicate are the two main, equal parts of the clause. In English, unlike in Greek, the subject is always separate from the verb and in some ways dominates it.

In English the separate explicit subject MUST occur in every declarative or interrogative clause, although it is often implicit in imperative or exclamatory clause. However most sentences are declarative. In contrast, in Greek the pronoun is compounded into the finite verb, which indicates everything the English personal pronouns do except theird person gender.  So half of NT clauses lack a separate subject outside the verb itself. In other words, by the English rules, the Greek verb IS the explicit subject, just as much as the nominative personal pronoun is the subject in English. So by the English rules, since the verb is both the subject and the head of the predicate, it is the head of the clause. The number of the subject and verb must agree, although that fact does not show dominance.

The dominance of the subject over the predicate is a natural concept since the subject represents the topic that the speaker has selected, the issue that he is subjecting to observation, whereas the predicate resents the assertion that the speaker makes about that selected topic. Therefore, the decision of GNTGC to select the verb as the head of the subject seems unnatural because GNTGC locates the subject differently from the English reader of the Greek sentence. In the nominative pendant clause, "The Lord, he is good", the English grammarian will always choose "he" as the subject. GNTGC is merely doing the same. For GNTGC, all explicit subjects in Greek are nominative pendants, subordinate elucidations of the subject morpheme buried in the verb. All clauses in Greek with explicit subjects are merely a kind of nominative pendants clause, even if the subject is a pronoun. "SU EI. "You yourself are the one." In Greek the "yourself" is the "subject", not the compounded "You". The "You" exists as in implicit morpheme in the verb. The English student does not know these facts because he is not taught that the Greek verb, unlike the English verb, is bi-class and that the verb termination in the inflection is actually a nominative pronoun. If the English grammar student did understand these morpheme facts, he would realized that by the English grammar rules, the Greek personal verb must head both equal parts of the clause: the predicate and the optional nominative pendant elucidation of the explicit pronominal subject. With the bi-class understanding of Greek personal verb morphology, the GNTGC head-dependent order becomes natural and inevitable.







1. Clearly subject dominates finite verb numerically in the third person.  The number of the finite verb (or genitive absolute participle) is determined/imposed by the subject. It would be sophistry to try to maintain that they both have number and co-determine, or that the number is merely an agreement marker.
2. Clearly the subject transmits and imposes its gender through to verb to the predicate nominative adjective, the anarthrous circumstantial participle and the periphrastic participle. Clearly this flow of morphological dominance runs opposite the organizational hierarchy.
3. Clearly the DO transmits and imposes its gender to the OCJ or OCJP directly up to the verb and then down, contrary to the standard hierarchy order.
Some models try to bypass this by making the OCJ a kind of modifier to the DO.  This will not do because the attributive relation is syntactically differentiated from the predicate relation by the language, even if the attributive and predicate dominance is morphologically identical.  Grammatical relations are determined both by morphology and syntactical arrangement (pattern). The predicate position and OC position is different from the 


The order of morphological dominance is opposite the standard organizational hierarchy in the relation between subject-verb.
1. Clearly subject dominates finite verb numerically in the third person.  The number of the finite verb (or genitive absolute participle) is determined/imposed by the subject. It would be sophistry to try to maintain that they both have number and co-determine, or that the number is merely an agreement marker.
2. Clearly the subject transmits and imposes its gender through to verb to the predicate nominative adjective, the anarthrous circumstantial participle and the periphrastic participle. Clearly this flow of morphological dominance runs opposite the organizational hierarchy.
3. Clearly the DO transmits and imposes its gender to the OCJ or OCJP directly up to the verb and then down, contrary to the standard hierarchy order.
Some models try to bypass this by making the OCJ a kind of modifier to the DO.  This will not do because the attributive relation is syntactically differentiated from the predicate relation by the language, even if the attributive and predicate dominance is morphologically identical.  Grammatical relations are determined both by morphology and syntactical arrangement (pattern). The predicate position and OC position is different from the 

There is an irreducable difference between attribution and predication, even at the subordinate OC level.

Since dominance flows both ways between the subject and the verb, and even between the DO and the OC,
	these could potentially be diagrammed with a clause line rather than hierarchy.
But the angles of the programmatic diagram branches would be greatly complicated by lines parallel to the base.

', N'subject over clause vs organizational control by verb                                                                                                 ', 58);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The coordinating conjunction (modernly called just conjunction) joins two conjuncts that must be sibs.  The term conjunct refers both to words and to the structures they represent as heads. The coordinate construction is a non-structure expression consisting of the conjuncts, including their conjunctions.  Even if the sib head were included in a phrase, the result would still often not be a structure since often some but not all sibs participate in the coordinate construction.  Generally the sibs could not all participate because they are of different kinds.

In the majority of grammatical schemas treating coordinate conjunctions, the coordinate construction becomes a constituent in the hierarchy of constituents, superceding the individual (structural) conjuncts and modifying the sib head. This creates a minimum of three layers of constituents.  Where there are several conjuncts and the typical CS constituent binary rule applies, the construction must contain multiple constituents at multiple levels.  In all constituent structure (CS) diagrams I have seen, the presenters avoid coordinate conjunctions since they are so messy and artificial looking.  However the artificiality extends to the grammatical relation even more than the phrase relations.  In reality (as opposed to the CS tree practice), even though the children do form a group, the relation between a parent and the children is not mediated by some group entity.  The parent does not relate the the group, which in turn relates to the individual children. The parent has an important immediate relation with each individual child. It is a major reason for preferring the dependent grammar over the constuent struture grammar. This factor is even more relevent in Greek, where the conjunction is strictly a binary operator and there are normally k-1 conjunctions for k conjuncts, than in English where each coordinate construction normally has only one representative conjunction (between the final 2 conjuncts).

A large percent of the NT falls within coordinate constructions.  The whole set of constituent structure grammars is tied up in knots with conjunctions.  CS grammar experts use the term "coordinate structure" to describe them. But structure is a fudge word that is normally just a higher constituent (a well defined and diagrammed word corresponding to a phrase).  Constituents always have a head and a dependent, excpet for the case of the coordinate structure.  Probably the most recognizable, distinctive feature of all the constituent structure grammars (CS grammars) is the constituent diagram.  This is what appears deceptive to me about this defining element, the constituent structure.  The two elements of the constituent are placed on a level without any straight line connecting them. Instead, they both connect diagonally up to a common node, representing the phrase.  Yet, secretly, the two level elements do actually have a drastic hierarchical relation.  It is understood, though not admitted diagrammatically, that one is the dominant head and the other is the submissive dependent.  This is like Sweedish socialism where the boss wears the the blue collar like the factory worker. Se brings hir paperwork to work in the lunch pail so se vill not appear different from the hoi polloi.  It is the same old non-egalitarian hierarchy that has always been required to make society work in a differentially talented world, but the big advance is secretivity (reverse hypocracy), as if anybody didn''t know who was calling the shots anyway and as if secrecy every stopped the dread resentment that the dread ubermeister Marx threatens from the eternal tomb to punish with.

In the rare cases that I have seen where the constituent structure diagrammers dare to draw coordinate structures, (Van Valin, but not Redmond or Huddleston of course), they draw a non-binary constituent with a little conjunction line hanging straight down in the middle from the node with the word AND hanging from it, with the actual conjuncts on either side.  This is highly artificial from the Greek perspective, since the NT often uses a half dozen conjunctions in one single coordinate construction.  It is also artificial since the elements are not of the same kind. And it is most artificial since it violates the normal head requirement of the constituent. (the conjunct elements are level.)  

The conjunctive web (netword).
Conjunctions are one of the major components of the word economy system, which is even more prevalent in Greek than in English. They differ from other words in that they facilitate a relation between words that is frequently accomplished with or without a conjunction.  In a sense, they live in a shaddow world, behind the main show.  If they accomplish their connection or word economy, they may retire and the content-filled relational world, with the correct connections directly diagrammed, may shine on its own without the conjunctions.  This is only a partially true picture since the conjunctions, both coordinating and subordinating, have some content also. Yet the whole picture of the conjunctions as a parallel world that facilitates the relational world but does not directly inhabit it is a good approximation.  Let the conjunctions participate in the phrasal sets and relationships and memberships, but not directly in the primary hierarchical (grammatical/syntactical) relations.  Therefore, I have essentially constructed three worlds in the GNTGC:
1. the proximal and distal binary hierarchies, including organizer and standard words but excluding conjunctions.
2. the conjunctive web, a triadic parallel world where the hierarchical relations are mediated
3. the phrasal world of derived structures in which both lexical categories and functions participate.
(Of course there are also the reference and discourse worlds, that transcend the sentence confines.)

[Note 31Oct08. In spite of the attempt to separate the conjunctive web from the grammatical hierarchies, the conjunctions still seem to fit solidly in the grammatical hierarchy with a conjunctive relation to their head (fpair=C, dfunc=C). In what sense are functional conjunctions not in the binary hierarchy? I do not see it.]

The parallel triadic conjunctive web is my way of dealing with the massive antihierarchical disruption emanating from the word-economy measure of conjunctions, a disruption that the constituent structure grammars dread, avoid and hide. Ironically the Chomsky-based constituent structure grammars (cs was apparently first made big by Bloomfield long before Chomsky) that I see everywhere make bold claims about the UG (universal grammar) and their inateness; but most of their examples are in English, an uninflected order dependent language.  They are heavily biased to phrasal continuity, parochial non-tangling, word-order precedence etc.  I find that everything about the UG favors English and not Greek. Greek instead avails itself of inflectional means to impose and signal relations that permits the gapping of structures (different from order flexibility), which although not common, is not rare either. Grammar is requied to map linear sequences of words into a two dimensional grid of constituent structures (relations). The primary tool in Chomskyan UG and constituent structures and English is juxtaposition. In Greek inflection plays a decisive role. This allows a relaxing of the juxtaposition dependent that tethers UG and Chomsky and his legion of Enlish speaking followers on both sides of the Atlantic.  In contrast, the more inflected continental world is more inclined to dependent grammar.

My implementation of the conjunctions (separating them off from the main hierarchical relations into a parallel web/network of their own) appears radical at first. But they both reunite and participate in the diagrammatic visible phrase world. In fact merely sticking the conjunctions at the basic rank in the relational hierarchy allows them to be constrained programmatically and organized in the same grid with the regular hierarchy. The separation between the hierarchical relational and phrasal world are almost entirely conceptual, not operational or in the storage.  They allow the talking points: the complementizers and subordinators and conjunctions that constituent structuralists (node diagrammarians) always put on top have now in the GNTGC actually been moved by onto the bottom (where they belong). They have merely been shifted to a parallel universe, which allows them to "appear" anywhere on the diagram and in the expected place in the phrase breakdown.  The main purpose of my parallel conjunctive web is to avoid the tide of conventional prejudice against the subordination decision.  It is seen in practice that, as Trask states "Coordinate structures are unusual among syntactical structures in a number of respects: many theories of grammar posit special machinery to cope with them. See Payne (1985b)." Trask p 64.  The main way that I have seen is mostly to evade the whole vaste subject, especially almost entirely in the diagrams, and if forced to deal with it, to confine the examples to the simplest cases and avoid the complexities.  One of the obvious issues that is not dealt with at all is the shared subordinates of the conjuncts. I estimate this phenomenon at about the 5% level, with 5% of all words being shared. Coordination is an aberration from hierarchy, occurring on a lateral plane. But Shared subordinates is a direct clash with any hierarchy or any tree properties whatsoever.  I have never seen a peep from the constituent structuralists about this important phenomenon that I need to address in the NT syntax.  It is not only a phenomenon in itself but is one of the big USES of conjunctions.  This dimension of coordination in the word economy should be addressed.

Almost half of conjuncts are clauses. Over a quarter are nouns.', N'conjunctive web. coord construction not structure                                                                                                     ', 59);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Oddly, the best place to start with criteria for binary relational hierarchy is phrasal naming conventions because it is integrative.

     Phrasal naming conventions and the relation between the phrase name *(see footnote on phrase vs. structure) and the head class
     
Hierarchy in word-word relations is intimately tied to the phrasal naming conventions since relational hierarchy defines the phrases/structures in dependent relation (GNTGC) grammar, which is a word grammar. GNTGC integrates binary grammatical relations with phrasal memvership. The phrases/structures are defined by and represented by the single head of the structure, the highest ranking control word in all the relations of the phrase, which consists of all the immediate and remote dependents of the head down the chains of command.  Since the head defines and represents the structure and its character, the structure is always named primarily after the most essential characteristic of the head, its class.  The term "phrase" or "structure" has no essential characteristics. So the first, innermost modifier of the term "phrase" describes the class of its head. For example the preposition heads the prepositional phrase. The phrase/structure is always named first after its head class. The term "clause" is a synonym for finite clause or finite verb structure. The clause does already have a primary definitional requirement: a finite verb. So all clauses of any type must be headed by a finite verb since that identifies their most essential character.  Participial, infinitival, prepositional and noun phrases must be headed by participles, infinitives, prepositions and nouns. The character of the head determines and defines the character of its structure, internally, though not specifically its function in the matrix.  Even if clauses were definied as structures headed by any type of verb, in accordance with an anticlassical modern trend, that definition would not change the naming and hierarchy principle at all. Clauses would still always need to be headed by a verb.  As a consequence, relative pronouns and subordinators cannot head clauses, just a nouns may not head PP. Structures may have secondary attributes, for example articular phrases can include noun phrases and participial phrases and even clauses. But their whole name puts the definitional attribute for the principle kind innermost and then the secondary subtype outermost. For example articular participial phrase is a kind of articular phrase. It could not be called a participial articular phrase. The article is in the phrase but not its head. Similarly phrases may be named after their specific or general function, but only secondarily.  For example a substantival or subject phrase may be a noun phrase (NP) or articular PP or a subordinator clause. It would be called a substantival articular PP or a substantival subordinator clause, but not a participial substantival artricular phrase.

General determinants of head dominance over the dependent word in binary, hierarchical, grammatical relations:
order of general organizational hierarchy: VPSJBAC. Each class(category) above controls all lower classes more often than it is dependent.

1. morphological dominance:
	a. noun (pronoun) over
		1. article [some grammar systems make the article head of the articular phrase] all articles are basic (most articles are terminal)
		2. determinant [some grammar systems make the determinant head of the determinant phrase] all demonstrative pronouns are basic
		3. attributive adjective (including adjectival participle)
		[in all these cases, the dependent word inherently has flexible gender, number, case and conforms to agree with the head]
		[furthermore, this extends to other articular head classes (e.g. TOUTWN TWN EPANAGKES) 
		where TOUTWN follows gen pl of TWN, though the substantivized adverbialized adjective retains its single fossilized inflection]
		4. by consistency and extension, the noun is over any word or phrase with attributive function, including PP or rel clause.
		5. the noun is also over any substantival genitive, including the possessive pronoun
		6. the noun is over any adnominal substantival, especially the appositive, including epexegetical clauses
	b. preposition over
		object (because the preposition imposes a particular case or case per meaning. [some grammar systems like OTO put the object over the preposition]
		by extension, prepositions are over non-declensional objects
	c. antecedent over 
		attributive (definite) relative clause. antecedent imposes gender and number on rel pronoun,  even case where attraction attempts to agree with the head
		(this is consistent with a3. above)
	d. second position adjective over
		second/third position article, on the analogy of the adjective being a substantival appositive (1a6) [however this accord is not necessarily imposed by adjective on art]
		[some systems might make the second article modify the substantival head directly, so that it has 2 adjectives. That variation is OK too, but does not group the articles as closely with their respective adjectives.]
2. verb directly over 
	a.	subject  [some traditional grammar systems like Reed Kellog and OTO do not establish an order in this relation] any type of phrase
	b.	other substantival complements/objects such as the IO,DO,GO,DATOB,predicate nominative, object complement 
		(any class of word or phrase including indefinite relative clauses)
		[some traditional grammar systems like Reed Kellog and OTO do not establish an order in this relation]
		Verbs frequently contain the seeds of control over the complements they govern, organizing the cases and prepositions of the predicate.
	c.	by extension, substantival verbal complements such as discourse and infinitival objects (including interrogative clauses)
	d.	by extension of the predicate nominative, the predicate adjective and the object complement adjective corresponding to the DO.
	e.	adverb (adjunct) including prepositional phrases, adverbial clauses, participles and infinitives, and noun adverbs of time, place, means etc, negative particles
	f.	by extension, verbal nouns are over their genitive subjects, objectives and adverbs, such as adverbial phrases (consistent with a5. above)
	Verb over adverb is universal. Verb over subject and complements occurs in most hierarchical grammar systems
		that establish order in these relations.
	In Greek putting verb over subject is done because the verbal status is absolute (the starting point of analysis) as opposed to the deduced status of the subject, and half of the verbs lack explicit in-clause subjects while the number of verbless clauses (other than verbless clauses with the implied ESTIN) is very small.
	Furthermore, the verb frequently governes certain expected complements such as predicate nominative, direct object, dative object
	or particular prepositions.  From this we see that the verb has the most inherent power to organize the clause or VP.
	Furthermore, the verb (or the implied verb) is the defining factor for the clause or VP.
	g.	relative and interrogative pronoun
		if a relative pronoun is an object of a preposition in a definite relative clause, then both the preposition and the antecedent are heads of the relative pronoun.
		in a hierarchical system no word can have two immediate heads. The methods for resolving this dilemma are quite creative and often incomplete among grammar systems. The GNTGC solves it simply by making the OP the immediate head and the antecedent the remote suberior, up the chain of command.
		The preposition is head of the relative pronoun. The clausal finite verb is head of the preposition. And the antecedent is head of the clause.
		This is appropriate since the whole clause, not just the relative pronoun, modifies the antecedent. And the finite verb represents the whole relative clause.  As in all syntax systems, the clause is the most important structure. And in GNTGC all clauses, relative, interrogative, subordinator and main, are structured the same, headed by their defining finite verb, the representative of the clause.  Interrogative clauses with interrogative pronouns follow the same pattern.
		[many grammar systems put the relative pronoun over the relative clause verb regardless of its relation (e.g. DO or OP) to the relative clause]
3. substantival objects (=complements) under
	a.	of a verb
	b.	of a preposition (proper or improper)
		note that prepositions operate as extensions of verbs, sometimes as compound  prefixes, sometimes detached and sometimes as both.
	c.	of an adjective (exceptional)
	d.	of an adverb (exceptional) -- an extension of improper prepositions
	e.	verbal noun (is over the objective genitive) consistent with 1a5 and 2e above.
		note that objective genitives include not only accusative objects but dative, genitive and prepositional complements as well.
4.	modifiers under (standard grammatical system hierarchy)
	a. adverbs under (usually)
		1. verbs
		2. adverbs
		3. adjectives, that they modify
5.	all conjunctions (coordinators, adverbial subordinators, substantival complementizers) are basic--under the lowest conjunct
	The reason for subordinating the conjunction in the phrase (structure) is that the conjunction joins the phrase(conjunct) rather than defines it
		because a phrase is named first after the class of its head (the key definer of the phrase)
		and none of these phrases(conjuncts) can properly  be named conjunctive phrases or subordinator phrases because their main character is not conjunctive.
		(for example an articular noun phrase can be named second after its article, which is not the phrasal head, because it is named after the noun first)
		These are consistent and helpful features of the language assisting clarity of understanding. The most important attribute goes innermost.
		Phrase does not involve a particular attribute, but clause does: finite verb.
		The lesser attributes form part of the outer name.  The attributive (outer, dependent) is subordinate to the essential (innermost, head).
	This particularly applies to the subordinator clause, which is only a clause because it is headed by the finite verb,
	and would cease to be a clause if it were headed by the subordinator (between the main and subordinate clause).
	It is often supposed that a subordinator should head a subordinator clause the way that a preposition heads a PP.
	But the preposition takes a prepositional object (a substantival) while the subordinator does not take a subordinator object (the clause is not a substantival).
	Theoretically the OP could be called the prepositional object, after its second superior, even it does not contain the preposition, because an object is substantival.
	By analogy, theoretically the subordinate clause, not containing a subordinator, but with a subordinator head, could be called the clause of a subordinator,
	or a subordinator clause, on the analogy of articular object. But this is a misuse of the term subordinator clause as would be universally understood.
	The subordinate clause would automatically be understood as a clause that contains the subordinator (ask anyone to write the subordinate clause and see)
	while the OP is a NP that does not contain the preposition.
	The subordinator clause is a kind of clause, but the PP is not a kind of prepositional object.
	If the subordinator were over the clause, there would be two VP, the clause-cum-subordinator and the clause-sine-subordinator, each defined by its head.
	But then the clause-cum-subordinator would be a subordinator phrase, not a clause, because it would be headed by a subordinator class word not a finite verb.
	The reductio ad absurdum based on the supposed subordinator-headed clause leads to too many phrases and a contradiction in the naming conventions.
	In contrast, if the subordinator is a dependent of the subordinator clause, there can be no subordinator phrase because the subordinator has no dependents, 
	and there is only one phrase/structure: the subordinator clause headed by the finite verb, which is a kind of clause, as it should be.
	Looking at another way, we see that the subordinator is a mediator of two clauses that may more cleanly be thought of as directly interacting (the clause and its subordinate clause).  Its job is to facilitate the primary relation, not to create additional phrases/structures.
	In the subordinator-over-finite-verb model, it could theoretically be argued that the subordinator turns the clause into a substantival object, and the subordinator phrase itself is then adverbial or substantival just like any PP may be.  The defect in this attempted analogy is that the preposition never turns its clausal OP into a substantival.  There is always another subordination marker that does that job inside the clause.  If the OP is a RC, the relative pronoun does it. If the OP is an infinitive, the infinitive is already inherently a verbal noun and probably is articular besides.  So operationally the PP is inherently and irreducably different from the subordinator clause.
Observations about why some grammar system hierarchies are better than others.
       First we see that some systems are only partially hierarchical. Reed-Kellogg and Halliday (with OTO) do not rank the clausal mainline elements (subject , verb,direct object, predicate nominative, even perhaps the adverbs/adjucts). Halliday also does not rank the preposition and its OP, athough OTO does.  While there are reasons for avoiding such rankings, considering them arbitrary and unnecessary, nothing is lost by ranking them (the ranked and unranked systems are very easily interchangeable) and something is gained by ranking them: the simplicity of sentence-wide consistent treatement.  Consistently hierarchical systems have a simpler diagram and less artwork and specialized signals.
       Next we see that some of the grammatical systems with open hierarchies additionally have a secret hierarchy (the head-dependent classification that usually remains unlabeled).  All constituent structure (CS) systems, even including Halliday and OTO, contain the secret hierarchy.  This can be spotted immediately were the adjective is put on the same level with the head.  The node symbolizes the join into a set, not a hierarchy. The hierarchy that is apparent in the tree is not a relational hierarchy. It is a subset-superset alternate representation. It could as well be represented by a series of concentric boxes in boxes. This visible hierachy of these systems ignores the morphological dominance, perhaps as an egalitarian protest against chauvinistic class discrimination.  But as with all communes, the hierarchy is still well intact. The systems that reject the CS dual hierarchy are more open and natural, less secretive.
     Next there is a major difference between the word grammars like Richard Hudson''s or the GNTGC, and the node grammars.  Node grammars have a number of nodes representing phrases, and the real hierarchical lines join nodes. In contrast, word grammars have one-to-one correspondence between words and structures so that each phrase/structure is represented by a single word, and no word represents two different phrases. (In CS x-bar language, each structure is a maximal projection). Therefore the word grammar simplifies the number of nodes and phrases and the phrase structure.
     Finally, we see that one of the main stimuli for divergent choices of hierarchy, and therefore phrase heads, is the tension between the start-marker of the phrase and the phrase definer.  Logically the definer is the head. But visually the starter is more conspicuous.  For example, Richard Hudson and Radford make the article the head over its noun if there is an article.  They do the same for the determiner.  Likewise, Huddleston makes the subordinator of the adverbial clause the head. He calls it a preposition. So the adverbial clause becomes a prepositional phrase, which is also adverbial. However for substantival subordinator clauses, which he calls content clauses, he subordinates the subordinator to the finite verb. He calls the subordinator a complementizer. In contrast, Radford subordinates all finite verbs to the subordinator if there is one.  While such naming conventions are fairly intuitive, especially in English, they violate both the conventions of language and often morphological dominance. From a morphological standpoint we see that calling a noun phrase after its article voilates the natural direction of agreement, which is imposed from the noun onto the article or determiner.  Secondly, the marker naming convention violates the consistent character of the phrase.  A noun phrase is a noun phrase whether it has an article or determiner or not. It generally functions the same way, although there are some differences.  Lingustically, such naming conventions and their corresponding hierarchical conventions confuse the incidental for the essential.  They do not serve the learner as well as the essentially named and headed phrases.  We see the second point with the direct discourse clause. In Greek it may have the subordinator or not. Its definition is determined by the person change relating to the addressor and addressee.  The direct discourse is still direct discourse whether the subordinator is present or not. The subordinator is incedental. The finite verb and person change are essential.  Putting the subordinator over the clause artificially makes two different kinds of clause where essentially only one exists.  In fact that hierarchical choice is so severe that the clause ceases from being a clause, except in violation of the naming conventions.  In summary, it is best to see what the essential character of the phrase is and if the head is not determined by morphological imposition, then make the essential defining word the head. Make the incidental words subordinate so that they can be attributes of the main idea.  To see this in operation, consider OTO''s choice to make the preposition a specifier, after a number of CS grammars. It did not follow Halliday, who made the PP nonheaded. And it did not follow the start marker. And it did not follow the traditional or majority hierarchy with the preposition over the object. It did not follow the naming convention for PP, putting the preposition in charge. It had three unfortunate consequences. First it invalidated the name OP, object of preposition, which everyone understands in many languages. Next it disintegrated the PP into a number of kinds of phrases. The OP is often not a noun, and the phrase is named after the head class. So some of what used to be PP are now prepositional phrases or adjectival phrases or pronominal phrase in OTO.  Finally, it significantly mixed the functional character of the noun phrase.  Most noun phrases have a substantival function while most PP have an adverbial function. Since the number of PP is very significant in the NT, by converting most of the PP to NP, OTO now made many NP adverbial, whereas naturally that percentage is very small.  Many modern grammar system builders are comfortable tinkering with the hierarchy in a variety of ways. But are the consequences good for the users who need to invest time learning?

Trying to repair the PP analogy with the fact that a discourse control verb may make the discourse clause into a discourse object still runs into an immutable objection.
In a word grammar, the head of the phrase/structure is the difiner of the structure, and its representative, the word that embodies the most essential class-like characteristic of the phrase itself (not just in its relation to its matrix). Every kind of clause is a clause first (i.e. headed by a finite verb) and a kind of clause second, as a secondary attribute.  So while theoretically the subordinator clause could be a clause without the subordinator, in practice that is a violation of the desired analogy anyway with the PP which contains its preposition. PP can be called a PP only because preposition is its principal definining characteristic. While subordinator could be the principal defining characteristic of a subordinator phrase, it simply can never be the principal defining characteristic of any clause.


Hierarchy and coordination. (hypotaxis and parataxis).
In itself, coordination (a lateral phenomenon) does not interfere with hierarchy (a vertical phenomenon).  It merly identifies lateral connections, weaving across the vertical/diagonal connection lines of hierarchy without actually disrupting them.  The place where coordination begins to actively interfere with hierarchy is the area of shared subordinates. This is actually ellipsis not explicit hierarchy. Consider MT13:23 OUTOS ESTIN O TON LOGON AKOUWN KAI SUNIES. It is important to know when words like SUNIES are articular, even if only ellliptically so.  The article O obviously modifies AKOUWN. If it also modified SUNIES, it would depart from the strict rules of hierarchy. To circumvent this requirement, we invent the trick of the standard (proximal) hierarchy, which is strictly hierarchal, and the (elliptical) distal hierarchy, which is extrahierarchical and facilitates the shared subordinates like the article O.  Shared subordinates can only be shared with conjunctive sibs, words that report to the same head, have the same general function, and are joined by a conjunction, at least implicitly.
If two subjects are coordinated with KAI, they may each be considered to depend directly from their common verbal head, thus preserving hierarchy. But alternatively, many grammar systems perfer to group the subjects first into a multiheaded (nonstructural) group which jointly then depends on the verbal head.  Such a system is common in node grammars.

*(footnote on phrase vs. structure)
In the grammatical literature, the terms phrase and structure are used loosely in a variety of ways.  In GNTGC, the term structure is defined precisely and simply as a word and all its dependents. The structure is single-headed and strictly hierarchical, like a computer directory tree. (In CS terms, it is a maximal projection) In contrast, a phrase is generally not well defined and may be multiheaded, as for example the conjuncts joined by coordinate conjunctions, or it may lack some of its dependents.  

In spite of this, the terms NP,PP,VP generally refer to structures. When discussing phrase names in the general literature, the prevailing practice is to mean structures as defined by GNTGC. So NP, VP, AdjP, AdvP, etc., usually refer to phrases that meet the criteria of structures and are headed by nouns, verbs, adjectives and adverbs.  However, sometimes CS grammarians use these terms to refer to something more (e.g. multiheaded phrases) or less (heads with some but not all of their dependents).  But since terms like NP or PP are so familiar, we employ them anyway for structures, with the proviso that we are excluding the meanings that violate the structure definition.', N'criteria for determining organizational hierarchy                                                                                                     ', 60);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Mar 13, 2008
I have more thoughts about what a tree represents, conjunctive relations and structure.

I am thinking again that all words, including conjunctions, may have proximal relations (primary binary hypotactic).

1. Subordinating conjunctions have a primary triadic relation (for the tree) and a secondary proximal relation.
Subordinating conjunctions have binary hypotactical relations and triadic (link) relations (they relate to two others).
If a subordinating conjunction formed an intermediate head-dependent pair up with its head clause and another relation down with its dependent clause, then it might be like a preposition between its head and its object(s).  The relation between the head and object of a preposition is intermediate, not immediate. A verbal object is still not the head of the PP. Most people see the preposition and the subordinating conjunction as analogous in hierarchy, relation and structure.   Preposition-PP: subordinating conjunction: dependent clause.  Why don''t I??
It is pragmatic.  The natural case of the adjectival or substantival PP, if it had a case which it does not, differs from the natural case of the prepositional object, when it has a case, governed by the preposition.  I want two different structures, headed by two different words, with two different sets of attributes such as lexical category and function.  In constituent structure, the same word is often head of several levels of constituents.  In the word grammar, any given word may be head of only one structure.  It is a stark difference.  In contrast, the subordinate conjunction does not take an object. There are not two different phrases: one without the conjunction and one including the conjunction. Such a distinction seems pedantic and top-heavy, the very kind of extra layers that I am trying to simplify and streamline. If there were two different structures, they would function identically.  If the structure is determined relationally, then what is the relation between a subordinating conjunction and its clause? Complementizing?  That seems artificial to me.
Basically I am looking for one-structure-one-function.  This is different from constituents.  The adjective-noun is a constituent noun phrase which in turn combines with the article to make a noun phrase (maybe with a bar or double bar).  But they do not each have a separate function.  There may be multiple levels of these constituents in the full subject. If the head of the noun phrase is the subject of a verb, many of these constituents do not even have a functional (relational) label in the grammar.  In contrast, an apposition is a noun phrase that complements a noun which may be a subject. The noun may also have an adjective. The noun itself may be the simple subject, while the whole structure, including the apposition, may be the complete subject.  But I do not have a relational name or a structure for the noun-adjective, or the article-adjective-noun, as a phrase apart from the complete subject.  I do not have a predicate apart from the clause that contains the subject, if there is a subject. I do not have an apodosis that does not contain the protasis.

Now I call the link relation of the subordinating conjunction a triadic relation.  Essentially prepositions and subordinating conjunctions both have binary hypotactic relations and triadic relations, or linking relations. The link relation of the preposition relates its head to its object. It is a composition of the PP relation and the OP relation, with the middle term of the preposition eliminated.  The subordinating conjunction does not have an object, but it usually links the superior clause to the subordinate one.  However, that "link" already exists in the binary dependent relation of the dependent clause verb (which has only one head: usually the verb of the superior clause).  subordinating conjunction clauses with subordinating conjunctions may also be substantival or epexegetical (adjectival?) , in which case their head is not a verb.
In short, due to the two-relational nature of the PP and the one-relational nature of the subordinating conjunction clause, although they both have one triadic relation composed of two binary relations, the triadic relation of the conjunction is primary while the binary relation is primary form the preposition.  In the conjunction, the lower triadic term is the head of the binary relation, but in the preposition, the upper triadic term is the head of the binary relation. It seems objectionably inconsistent.  It seems objectionably complicated. And it seems objectionably counter-conventional.  Can the imposition of such a system really be justified.  I go back to the relational structures.  I want an OP and a PP because they are familiar phrase structures with two familiar functions. I do not want a two structures for the subordinating conjunction clause because there are not two different relational entities. In my system, the relation comes first and the structure is programmatically derived from it. It uses structures but does not start from the constituents. Constituent grammar in its extreme form reminds me of behavioral (rat) psychology.  It is formal.  Formal is good but not the essence.  I do not have constituents that perform tests.  The constituent tests appear invalid to me anyway on systematic grounds.  For example the NP-bar is said to pass a constituent test such as fragment or coordination.  Such NP phrases occur without the article.  But I say that THAT PARTICULAR articular phrase does not and would not occur in Greek without the article.  Even though the noun phrase NP often occurs with and without the article, they refer to a previously known or new topic.  If the noun needs the article, the speaker would not use that noun in a fragment or conjunction without the article.  The general occurance tests are invalid for the particular phrasal constituent. And there is no distributional test because the articular order is fixed.  So the constituent tests are somewhat artificial anyway.  My structures obey these tests, such as the conjunctive test, in general anyway.  It is one of the constraints.

To put it differently, even though there are independent clauses, there is no independent clause inside the subordinating conjunction clause, even though there is an intrinsic clause inside the subordinating conjunction clause.  But there is an OP structure inside the PP structure.  These phrasal differences are relationally (functionally) driven. My grammar is relationally driven, not phrasally driven.

Coordinate conjunctions have a primary phrasal membership relation.  Their binary proximal relation is distinctly secondary.  Constituent construction trees generally put them as a constituent under the group head, on a level par with the conjuncts.  I would tend to put the conjunctions below the conjuncts and draw a conjunctive (dotted) lateral (horizontal) web lines between the conjuncts.  An alternate is to draw a conjunctive node.

In spite of those facts and considerations, I want two or three non-proximal representations on my tree:
1. the subordinating conjunctions should appear in their triadic position between the superior and dependent clause, in the clausal phrase at the top somehow, even though they are not the head of the clause.
2. coordinate constructions need to be identified diagrammatically, even though they are not proximal structures.
3. main (clausal) conjunctions should be represented separately (although they are closer to adverbs).
In this case, the main conjunction can be included as an dependent of the verb, like an adverb, following the proximal hdptr, even though these conjunctions quite similar to clausal coordinate conjunctions.

I propose a different kind of line (maybe dotted) for the parallel subordinating relations, and for the lateral coordinating relations.
', N'tree structures and the conjunctive web                                                                                                               ', 61);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Aside from the lexical or ultimate node at the bottom of the hierarchy, a node is a point where two or more structure branches (lines) join from below.
The branches (edges) connect two nodes, one on each end of the branch line.
(However, in some systems (most CS systems) a node does not always represent a join but may represents only one immediate constituent from below.)
(Essentially this kind of non-branching node just provides a mark to attach another level of label).
In some systems, the node always represents a consistuent in a hierarchical syntax system. However, the definition of a constituent varies.
Frequently the constituent is a phrase structure, representing a head and some or all of its dependent words.
The branches lead down to the immediate constituents that are being joined at the node to form the matrix constituent.
In binary branching systems (common in CS) nodes never join more than two branches below.
So in the binary branching system, the usual node has two branches below and one above.
In any hierarchical system, each node (constituent) may have at most one branch above.
Constituents with no branches(nodes) above are independent. Otherwise they are dependent/subordinate.
In wellformed hierarchies, each node has one head. The headedness principle states that each node (phrase structure) has exactly one head.
Generally a labeling system indicates which immediate constituent is head of the matrix constituent.
OTO does not follow the headedness principle and its nodes do not always represent structures.
Many hyerarchical systems that normally follow the headedness principle sometimes depart from it in the case of coordinate conjunctions.
A node (phrase structure) that represents a head and all its immediate and remote dependents is called a maximal projection.
A word grammar like GNTGC imposes the additional constraint that all nodes are maximal projections.
In this kind of system a one-to-one correspondents exists between words, nodes and phrases. Every word is head of one phrase (consisting of itself and all its dependents, if any), and no word is head of two different phrases.  Word grammars are very rare.  The main word grammar, by Richard Hudson, does not use tree diagrams.


', N'node                                                                                                                                                  ', 62);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The three axes of relation: 
	category (organizer=VP,standard=BJS), (cat=part of speach=approx lexical class is essentially a proto/dominant function)
	function (organizer=VP, standard=BJS), 
	hierarchy (head, dependent), two main dimensions each

(these 3 are axes of syntax, but the underlying axis is the relation between word and structure: phrase is higher than word)

Inherent Word properties (dominant lexical character):
1. Category/class (organizer, standard)

Word properties in a particular relation:
1. Function (organizer, standard) [also use named after the function]
2. Hierarchy/order (dependent depends on, head heads) (subordinate, superior commands) (up, down)

Hierarchical Relation properties
1. functional relation (organizer, standard, named derivatively after the head component function)
(the standard head use is further broken into: downstandardized, standardized, replaced).

A general relation has 5 parts:
	1. head lexical category (organizer or standard)
	2. head component functional category (organizer or standard) (used to name the relation/functional relation)
	3. dependent category( organizer or standard)
	4. dependent function (standard)
	5. the relation name (functions are unique to the name, but categories are not)
	(uses are derivative)
(of course a particular relation also has two particular words with word numbers, gntnum, and a specific report,
but the 2 functions are determined by the 1 report)

uses (a category-function pair of attributes for a word):
Category					Function
	Organizer				Organizer (head only)
		V verbal			
		P prepositional		
	Standard				Standard (all dependent functions are perfomance)
		S substantival		
		B adverbial
		J adjectival
		A (articular is dependent only)
	Conjunctive
		C (coordinating or subordinating)
		
Categories are proto-functions. Words usually serve in the (7) original (default) functions that correspond to their (7) categories, but they frequently serve in other functions by standardization, downstandardization or replacement.  Particularly, dependent organizers always serve in standard uses.  Organizer functions are only for organizer heads.  Relations and functional relations can be designated by their head component functions. However, reports, which are also relations, are named from the dependent perspective.

Relations/functional relations:
	Organizer
		1	SV**	adverbal
		B	BV**	adverbal & adverbial
		R	JV*		adverbal
		2	SP**	adprepositional
	standard
		3	SS**	adsubstantival
		J	JS**	adsubstantival
		A	AS**	adsubstantival
		a	AJ* (technical, articles in second position
		4	SJ		
		5	SB		adadverbial
		X	BB		adadverbial
		Y	BJ		adadjectival
		Z	BS		adsubstantival

Even though every relation/functional relation is bidirectional, a relation is an up relations or down relations (head and dependent relations) with respect to either of the words in relation.  Both up and down categories are almost inherent word properties, regardless of syntax.  The dependent function/use of a relation is a property of the (dependent) word in its NT setting (syntax). [This is rather startling, since it belongs to the head. But it is not a PROPERTY of the head because the head may have other and different head component functions.] The head component function/use/relation is not quite a property of the head. This is a fact because a organizer head may have two different head component functions/relations:  organizer toward one of its dependents and converted standard toward another dependent, for example. Otherwise function is often also a property of dependents and standard heads, because all its functions may be original.', N'3 axes of relations (4 axes of syntax)                                                                                                                ', 63);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Kinds of relations
I. dependent or head (immediate) binary hierarchical relations

example of		GNTGC
relation value	column	relation name				function name

subject					report	grammatical relation			grammatical function
substantival				dfunc	general dependent relation	general dependent function
substantivized	hfunc		head relation							head component function

subject or substantival	dependent relation					dependent function
any of the three			syntactical relation					syntactical function
subject or verbal			component relation					component function
subject-verbal				functional relation


standard relations/functions substantival,adjectival,adverbial,substantivized (adjectival head, adverbial head)
child-parent relation between the master table and child via foreign keys 
	(The partners have an immediate hierarchical relation even if they do not have an identified grammatical relation.)
mediatory relation=mediatory grammatical relation like conjunctive (report=K), which mediates/facilatates the intended (sibling) relation between a conjunct and its prior conjunct in the coordinated construction.

exceptional grammatical relation in which the head relation remains unspecified (mostly conjunctive, because the relation is not so restricted, because the head relation does not influence the grammatical relation)
normal grammatical relation in which the the particular head relation is specified/required.
proximal relation=grammatical relation in the proximal hierarchy
distal relation=grammatical relation in the distal hierarchy in an elliptical construction
standardized relation in which the relation is standard but does not correspond to the default lexical category.

II. relations between two partners/parts of a construction (remember that many grammatical relations are between two partners of a construction.
trinary relation (construction involving three parts)
mediatory relation=mediatory grammatical relation like conjunctive (report=K), which mediates/facilatates the intended (sibling) relation between a conjunct and its prior conjunct in the coordinated construction.
distal relation, but using the same terms as in I. above.
conjuncts of a coordinate construction (kaigrp)(sib, not ordered, not binary) kaigrp=gntnum of min(gntnum2)
somegrp (binary) somgrp=gntnum of min(gntnum2)
mengrp	(multiterm)
the 2 elliptical pointers and the negative give relations
The relative pointers relate the relative and interrogative pronouns to their clause head verb.


III. generally any two members of any set have some kind of relation
sibling relation (between two words with the shared head)

IV. remote relation (in the chain of command)
direct relation
remote superior, remote subordinate


V.antecedent relation is important.
VI. The discourse relations are helpful especially with extended discourse.

', N'kinds of relation                                                                                                                                     ', 64);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Conjunctions are divided into three:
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
', N'conjunctive category                                                                                                                                  ', 65);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'A discourse expression is a set of words in an independent clause that is considered the direct or indirect discourse and is controled by a single control word, usually a verb of communication or perception.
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

', N'discourse structure, discourse expression                                                                                                             ', 66);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'The GNTGC (dependent relation) Grammar is a word grammar (focusing first on functional binary hierarchical relations between individual words) that also focuses on diagramming the sentence and finally focuses on the phrases created by these relations.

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
	
', N'rules of the FGEGNT grammar                                                                                                                           ', 67);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Classes in GNTGC are form classes, unlike the Gramcord classes. They are lexical, morphological and functional, unlike the Gramcord classes.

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
morphological = one of the 5 sets of parsing categories per something. class but not lxclass/cat/lexeme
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
Each class has one morphology (see the 5 sets of parsing categories).
Each class/lxclass has one category.
Each class has one lxclass.
Each category has one characteristic function.
Each lexeme has one lxclass/category
Lexeme is morphological (form class) first and functional second.

class is morphological, functional (categorical) not lexical
lxclass is lexical, functional (categorical) not morphological
category is functional, lexical, not morphological

The term form category is sloppy, horrible actually, because category J has two form classes and category V has 3.
And technically even closed  unparsed class=B/I/T are different form classes by lexeme.

**********************
sets of parsing categories (for parsed classes):
7 parsing factors tense-voice-mood-person-number-case-gender
	3 main parsing indicators:
		a. aspect-voice = conjugational.
		b. case=declensional
		c. person=personal
	4 secondary parsing indicators
		tense, mood, number, gender are secondary, and tense is somewhat secondary.
	mood is scondary since infinitive/participle are really only morphological classes, not moods. so it is not really verb-wide.
	gender usually goes with case, but some personal pronouns lack it.
	number is not ever a discriminator since all parsed classes except infintives have it.
	technically tense is not as broad as voice because subjunctive, imperative, optative only have aspect, not tense.

The 5 parsed sets of parsing categories naturally divide words into 6 basic natural morphological classes.
parsed
1	NoJA	case						for N and some O, gender is a property of the lexeme, 
										but for JoA and some O, gender is merely an attribute of the occurance
2	O		case	person
3	p		case				voice
4	n							voice
5	f				person		voice
UNparsed		PMBITC

(N is morphologically differentiated from JAo by having fixed gender.)
(closed classes OoA are morphologiclly differentiated from NJ by lexeme)
(closed classes PMITC are morphologically differentiated from eachother and B by lexeme)
', N'form class                                                                                                                                            ', 68);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Substantival structure/phrase - a structure whose dependent function is substantival up toward its head in its matrix.
Substantive structure/phrase - a structure whoes head has a substantive head component function with one of its dependents.
Noun structure/phrase - a structure whose head is a noun.
Nominal structure/phrase/clause - a clause whose link verb is elliptical.

How does GNTGC terminlogy compare to the industry standards? There are no industry standards. Terminology in the grammar world is an individualistic mess, as Trask explains, in spite of the fact that most people there think that they know preciselely what they are talking about and that everyone else who reads their work will too, without even needing to provide definitions. The industry usually uses the therm phrase instead of structure. (Structure is just a particular well-defined kind of phrase which includes a single head and all its dependents, so you can substitute the therm phrase for structure if you want, if you remember that the therm phrase is more vague than structure) The terms noun phrase (NP) substantival phrase, substantive phrase and nominal phrase all occur frequently in grammar works,  very frequently interchangeably and with definition. This interchangeability is the trouble and source of confusion, because in GNTGC none of them exactly means the same thing as the other, (although they frequently overlap) because there are examples of any of the four kinds that is not one of the other three kinds. Confusing overlap with identity without sorting it out is a sure way to confuse students.

', N'the four main structure name systems                                                                                                                  ', 69);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'see ebook f17r5
', N'lemma, lexeme, inflection, keyword, paradigm lemma                                                                                                    ', 70);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'Phrases and syntagmas are specific kinds of structures (the general term).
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

"Substantivized" is a syntagmatic term. Most structures are verb phrases, preposition(al) phrases or substantive (or substantivized) phrases. ', N'structure/phrase/syntagma                                                                                                                             ', 71);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'See osc.dbf (organizer-standard-conjunctive)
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



', N'organize vs control vs govern vs head                                                                                                                 ', 72);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'a conjunctive lexime, or conjunctive for short, is a conjunction or a lexeme used conjunctively (lexeme.conjtyp>'' ''). Nonconjunction conjunctives have class adverb, particle or improper preposition.

', N'conjunctive lexeme                                                                                                                                    ', 73);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'A LEXEME (also called lexical item) is a set of word forms (inflections) represented by a LEMMA, the dictionary form (cononcial form), having one lexical class.
The word "but" has one lemma, but can be a verb, a conjunction or a noun. These are three lexemes. There are many multi-class (multi-lexeme) lemmas in English. But in Greek there are very few (I only found 5). In Greek, class is a property of the lemma-lexart and not a part of the key (the required identifier of the lexeme, as it is in English). The usual definition of the lexeme focuses on one lexicon entry (identified by lemma-lexart in GNTGC but by lemma-class in Gramcord and the English dictionary).  In any case, a lexeme only has one lexical class.  But lexemes are broken into sublexemes by morphology (conjugation, declension, person). Here the finite verb form POIOUSIN and participle form POIOUSIN belongs to two different morphological sublexemes even they belong to the same lexical lexeme. Otherwise expressed, the participle is a parsing class but not a lexical class. The lexicon class is broader than the inflection class (or subclass). The participle is a sublexical class (parsing class). Classical Greeks did not have lexemes (they did not even separate the words in writing) and the Thras classes were not lexical classes. The Greek word LOGOS definitely does not refer to a lexeme or lexical word (LEXIS is the term for a vocabulary word).


PRASSEI is a form (inflection) of the lexeme whose lemma is PRASSW.
The conjugation (for verbs) or the declension (for nouns, pronouns, articles and participles) lists the forms (inflections) of the lexeme.
The words conjugation and declension are also used for a particular type, as in second declension, exemplified by a paradigm.
The OCCURRANCE of a word in the NT refers to a particular instance of a lexeme in its context.
Even though every occurrance of PRASSW represents the same word (lexeme), there is something unique about each occurrance. A syntax data base has a master table with an entry for each lexeme, just as a dictionary does, but it also has a NT table with an entry for each occurance, just as a morphologically tagged copy of the NT does.  So the term lexeme represents both the set of forms (inflections) and the set of occurrances.
The term WORD is used in grammar to refer to either lexeme, inflection or occurrance. There are three answers to the question, how many words are there in the NT, 138168 or 17642 or 5465, approximately.

Lemma and lexeme
The correspondence between lexeme and lemma is very close, normally one-to-one in Greek, but not exactly.  Normally one lemma corresponds to one lexicon entry and one lexeme, and each lexeme has only one lemma. But there are a few variations both ways. The approximation 5430 represents the fact that generally each lexeme has a unique lemma, but rarely two lexemes have the same lemma. BATOS may be the feminine thorn bush, or the masculine measure, two lexemes with one lemma.  If the lemma included the article, the lemmas might be unique except that the bush meaning may also be masculine. Language is not mathematics. DOULOS may be the masculine noun slave or the neuter slave. These could be two different lemmas (one ending in OS and one ending in ON) or one lemma with two classes (noun and adjective, as in Gramcord) or one with the article and one without (as in Bauer).  PLOUTOS may be either the second declension word  with genitive PLOUTOU or the third declension word with genitive PLOUTEWS. Usually it is counted as one lexeme with one lemma (if the article is not counted as part of the lemma) and one meaning, but two declensions with two paradigms. There are several words like that with variants.  The same lexeme may have variants from a different inflection which may be considered to have a different paradigm head. For example the feminine noun ALABASTROS may occur as neuter, and so also have paradigm ALABASTRON, two lemmas for one lexeme.  Similarly IEROSOLUMA, LUSTRA and GOMORRA may be first declension feminine or second declension neuter and so have different paradigms with different lemmas, but they are considered a single lexeme, even though the uninflected IERUSALJM is considered a different lexeme with the same meaning. The problem of lemmas and lexemes is more accute with uninflected words, like KAI, which may be used as conjunction or adverb.  Is it one lexeme with two classes, one lexeme with one class and two functions, or two lexemes with one class each?  The first and third option are occurrance classes because the lexical decision concerning the class (as part of the lexeme) varies from occurrance to occurrance depending on the context. The second option (one lemma, one class, one lexeme) is the lexeme class because the occurrance function is a property of the occurrance, not the lexeme, and is tracked and designated separately from the lexeme.  In this regard, English, the language of most grammatical theory, is starkly different from inflected Greek because English has many lemmas with more than one potential class while Greek has only a few (Gramcord lists only a little over a hundred lemmas with more than one class).




Trask Definitions: 
PARADIGM=set of inflected forms exhibited by some class of lexical items, (e.g. declensional forms or a class of nouns or conjugated forms of a class of verbs) often represented by a typical (lexical) item.
(DKK note. A paradigm is an example of the class that identifies the terminations of the class. It is not the representative, the way lemma is the representative of a lexeme. Apparently a class here is a declension or conjugation, a grouping of lexical item with the same endings, a subset of a lexical category, generally having at most one form per set of parsing categories, e.g. feminine dative plural regular third declension noun, although not necessarily a unique form.)

LEXICAL CATEGORY (part of speach, word class) Any one of the dozen or so classes into which lexical items of a language are divided by their morphological and syntactical behaviour, such as Noun, Verb, Adjective, Determiner and Preposition.
LEXICAL ITEM (lexeme) A word regarded as a comparatively abstract object 
	which has a more-or-less consistent meaning 
	or function 
	but which possibly vary in form for grammatical purposes.
(DKK note. This definition is typically vague, ambiguous and frustrating. The word love operates as a verb and a noun. Loves is a form of both, but loved is a form of the verb, but not of the noun.  So is love one lexical item because it has one meaning, or two lexical items because it has two functions???? The definition of lexical category suggests that possibly the lexical items only have one lexical category. But the OR between meaning and function in the definition of lexical item virtually guarantees that a lexical item may sometimes have more than one meaning or function, though not both. But different lexical categories are differentiated by different functions. What kind of functions may differ within a lexical item if it has only one lexical category????  This ambiguity is heightened by the fact that Trask associates lexical with lexicon, and lexical entry with a lexical item. But the one entry in the dictionary gives love as a noun or verb under different subunits of the same entry. An attempt at resolving this ambiguity is to say that dictionary entries may have more than one lexical entry, that there is a one-to-one correspondence between lexical items and lexical entries, and that each item (lexeme) has only one lexical category, which is a grouping of lexical items, so that love is two lexical entries, even if it is only one dictionary entry. However, that does not resolve whether IOUDAIOS is a noun or adjective when functioning substantivally, or whether it represents one lexical item or two. Bauer seems to make substantival PONJROS and adjectival PONJROS one lexical item with two functions, but substantival DOULOS and adjectival DOULOS two lexical items with two functions. The tacit conspiracy among grammarians seems to be that it is OK to allow love to be considered one or two lexical items if we do not talk about it, and it is even more OK to make saint and holy one lexical item and even talk about it, but it is also OK arbitrarily to make Jew an adjective as a lexical category and Pharasee a noun as long as we do not talk about it, as Bauer and Gramcord do, but it is also OK to class AGIOS as both noun and adjective as Louwe and Nida do, making lexical category an occurrance class rather than a lexeme class.)
NONE OF THIS RESLOVES WHETHER LEXICAL CATEGORY IN GENERAL USAGE IS A LEXEME CATEGORY OR AN OCCURANCE CATEGORY, ESPECIALLY AMONG THE NOMINA.  And even if it is a lexeme category, it is still an occurrance category in one sense because the occurrance must be examined in context to determine the lexeme category.

*this shows that percentage of  occurrance function that matches the category for a lexeme class 
SELECT DISTINCT MIN(cat),MAX(cat),word,MIN(lemma),MAX(lemma),count(*) FROM gnt WHERE NOT ''(''$word GROUP BY word HAVING count(distinct lemma+cat)>1 INTO CURSOR temp1

SELECT min_cat,max_cat,count(*) FROM temp1 GROUP BY min_cat,max_cat

*this shows that most deviation from the category is from adjectival (class=Jop) to substantival (function=S).
because in the classical system of determining class, substivantization of nomina is syntactical but other class shifts are grammatical.


**Determination of class.
The determination of class is complicated and varries from lexicon to lexicon.  For example, Bauer and Gramcord call IOUDAIOS (a Jew) an adjective after the classical system of lexeme class, but Louw and Nida call it a noun after the modern English system of occurrance class. (95% of occurrances of IOUDAIOS are used as nouns in the NT).  The grammatical method of identifying the noun is to call its class noun whever it is used as a noun. The syntactical method of identifying the class is to identify the function and keep the original lexeme class. So in the classical system, Jew is a substantivized adjective. Bauer and Gramcord follow a mixture of the classical and modern systems.  For them, Epicurean is a noun and Stoic is an adjective. Christian is an adjective but Pharisee is a noun.  They have one foot in both camps. When they count nouns and adjectives, it is uncertain what is really being counted. 
     As Trask points out, morphology as well as function  contributes to class. A participle is a class that is primarily morphological. It has a verb stem with certain recognizable suffixes and a declensional ending. Its functional role in towards its matrix structure (or head) is adverbial, substantival or adjectival, but not having any of the three in the majority of occurrances.  In Bauer and Gramcord ETEROS is a pronoun but in OTO, LOGOS and Louw and Nida ETEROS is an adjective.
     Now consider the adjective ESCATOS, last. If it modifies a masculine noun that serves DO, its form is ESCATON. However, if ESCATON serves as an adverb, this time Bauer and Gramcord grammaticalize the class and make its class=adverb, rather than leaving it as an adverbialized adjective the way they do sometimes with substantivized adjectives.  Now consider SJMERON, today. It is an adverb. But in the phrase "let the morrow take for the things of the morrow" it is used as a noun. But here Bauer and Gramcord do not grammaticalize its noun status. They leave it as a substantivized adverb.  Now consider the Sabbath, a noun. But in the dative phrases TOIS SABBASIN "on the sabboth" it is used adverbially, referring to time.  But Bauer and Gramcord do not grammaticalize its adverb status, the way they do with ESCATOS.  Instead they leave it as an adverbialized noun.  When an infinitive is used as a subject, even though it is a verbal noun, its class is never changed from infinitive to noun.  Likewise for any participle or finite verb. These all form part of the hidden norms of how functional shifts are treated in the traditional class system, which Louw and Nida and the modern grammars violate, but which students encounter everywere in the Bible morphology programs and books. What is behind this maze of inconsistencies between grammatical and syntactical classifications and functions?
     The classical system actually did not have nouns. They only had nomina, which included nouns and adjectives.  Nomina could function as nouns (nomen substantivum) or as adjectives (nomen adjectivum) without changing their class (nomen).
The classical system did not distinguish between nomen substantivum as a lexeme designation or as an occurrance designation. That can of worms was left to later grammarians, who tended to focus on one or three genders, as seen in Bauer''s entry format.  However, the distinction was imperfect, because some adjectives only can have one gender, and some nouns have more than one gender.
     The function shift occurs where the class of the word normally or morphologically has one function but is used in a perticular context with a different function. In general, function shifts are grammaticallized in the majority of shifts (for example the adverb PRWTON) but they are handled syntactically in the primary classical shift from generic nomen (adjective) to substantive.  Most function shifts that occur in Gramcord are from adjectives, or generic pronouns, or participels, which are verbal adjectives, to the substantival role.  However this cannot be apparent in the Gramcord statistics because there is no attribute for function that identifies a substantivized adjective (what would be called a noun in the modern occurrance class system).

How has GNTGC resolved these ambiguities and various classification systems. The answer is one lexical class (under one lexical category) with a unique lemma for each lexeme, and an functionally directed occurrance functions for each occurrance. The form KAI always belongs to the same lexeme KAI in every occurrance, with the same lemma and the same class and category (conjunctive) and the same meaning (coordinating two somethings) and the same syntax rule (positioning sequentially between them). But it has various occurrance translations. And it has different occurrance functions, conjunctive (AND) and adverbial (ALSO etc).  This set of constraints is impossible in inflected English because there are not enough inflections to serve as lemmas for the various classes. In Greek the noun love and the verb love are essentially the same except for the ending. The inflection APOKALUYEI may be either a noun or a verb, like the word LOVE in English, and class/lexeme must be determined contextually, as in English. But unlike English, Greek has two different lemmas APOKALUPTW and APOKALUYIS for the lexemes.  But most inflections in Greek (over 99%) point unambiguously to a single lemma and lexeme. This luxury is unimaginible in English.  English is doomed to operate with a large number of occurrance classes. But the GNTGC overcomes the occurrance class with three strategies (besides the fact that most inflections already point to a single lemma for a single lexeme).
1. even if the inflection is ambiguous (rare) and its lexeme needs to be detremined by context, the lemma is unambiguous (e.g. APOKALUPTW and APOKALUYIS).  The form OU with the circumflex may be an adverb or a relative pronoun, but the lemma is different.
2. even if the occurrance function is different for the lemma, the lexical class can remain unique (O AGAQOS can remain an adjective class even when it is used substantivally, without becoming a noun). This method is not general available in the modern class system (if the occurrance function changes the class changes) but is sporadically available in the traditional system (Gramcord or Bauer). The GNTGC lexical category and class system has merely carried it out systematically, because it has the syntactical resources of occurrance function separate from lexical class/category unavailable to a lexicon or a morphological data base. AGE is listed separately as an imperative used as an interjection by BAUER, but Gramcord makes its class=I, not V. Newman lists it under the verb lemma and does not call it an interjection but just translates it.




', N'occurrance class,lexeme class,lexical class, Bauer                                                                                                    ', 74);

INSERT INTO [syntxarticles] ([ARTICLE], [TITLE], [PRK1STXA]) VALUES (N'For a simpler method of resolving accrul.cacctyps into individual cacctyp per inflection,
	see the 6 accrul.acctresol program codes.
There are 2 kinds of accents: 1.) absolute accent rules (accrul) specifying accent types (accrul.cacctyp=oxytone, paroxytone, proparoxytone, perispomenon, properispomenon, none)  outlined in accent.dbf (count=100 rules) for all inflectinos (but clitics are all lumped into 100) (accrul per GNT inflection is stored in parsedinfl.accrul) but accrul is cryptic because cacctyps sometimes have more than one cacctyp to resolve (start with absolute accents before contextual because these accents are determined independent of position in the GNT) and 2.) contextual accent rules (accrul2.dbf, count=25) indicate clitic accents, the grave/accute resolution for oxytone and second accents (always acute on the ultima).

The 100 absolute accent rules are ivied into 4 types (dfltreces=X,A,G,D). dfltreces is the determinant to resolve cacctyps per accrul (using cacctyps.prg) to cacctyp per inflection within the accrul.
4% of accrul by inflections have fltreces=X(exceptional learn by rote, which means that they do not follow any rule), and these are to learn by heart first .. Many of the 29 "rules" have complex cacctyps like ACOP but that is irrelevant because the accent types need to be memorized individually anyway.
23% of accrules (50 rules), including all infinitives and participial lemmas, are absolute absolute (no exceptions to the rules dfltreces=A).
Most of these give only one option for cacctyps=cacctyp, but AC is determined by long/short penult, 3A is recessive and CP is determined by the ultima length.
30% of inflections (18 rules) are governed by general rules, dfltreces=G (the stated rule in descr is generally true but might be preempted by dfltreces=X/A with lower accrul number in the accrul0 section).
These all have one cacctyps except for derived isotonic accrul=68 with cacctyps=3AC, which is decied by the lemma accent.
42% of inflections (3 rules) default to recessive (fltreces=D). These 3 have multiple cacctyps, but only one recessive fit per inflection.


Accrul2 is stored in carap.dbf (contextual accent rule accent pair (which may or may not be links) but never excede the sentence.', N'how to get oriented with GC accents                                                                                                                   ', 75);

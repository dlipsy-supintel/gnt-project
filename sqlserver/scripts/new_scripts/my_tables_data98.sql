INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'R    ', N'Radford''s constituent labels openly identify this constituent is the head of the matrix constituent.
The matrix constituent prase name is named after the head constituent class, which is generally a word rather than a word group, because his system is right branching, and he generally chooses the first element of the phrase (e.g. the article) to head the phrase.
Radford has retained the CS bad habit of putting the head and dependent on a level but circumvented the CS secrecy by supplying a labeling system that reveals the head anyway.  It is convoluted, but better than nothing, though not as good as a straightforward hierarchy like the true hierarchy DR tree.

So in "to help you"
TP:[T:to +VP:[V:help+PRN:you]]  The matrix phrase name TP identifies T:to as head.

Note. Radford pretends to universality. But then he immediately descends to English when he make the preposition to the head of the infinitive, just because there is usually no operational infinitive in English without the word to, even though the Greek or Latin infinitive is morphologically defined.  It does not even work in English. "Help bring the dog in" contains an infinitive without to. Modals also lack to. But "I gave it to you" has the to but no infinitive. To is neither a necessary nor sufficient condition for the infinitive. It is a bad operational test. "To be" is labeled a TP, but "To me"  is labeled a PP. "To drink" may be either a TP or a PP. It is inconsistent and subjective. ', N'Why secret hierarchy in Radford is not secret, even though he uses CS tree(VanValin too)p110        ', NULL, 1);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'R    ', N'Radford has noticed that infinitives are periphrastic, consisting of a more or less constant particle TO and a verbal part that looks just like a finite verb. So he makes the verbal part a VP and the combination with the TO a TP (tensor phrase).  This just does not work in Greek because there is no TO and the verbal part of the infinitive in Greek cannot be put in the same category with a finite verb. One is a clause and the other is an infP.', N'English based model of infinitive, Non-UG method of structuring periphrastic verbs                  ', NULL, 2);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'R    ', NULL, N'see p 73 for terrible ignorance and irrationality for the whole minimalist system                   ', NULL, 3);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'R    ', NULL, N'in spite of Radford''s irrationality, he is better, clearer CS system builder, except Van Valin      ', NULL, 4);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'R    ', N'Coordination Proof for determiners?

Classical grammarians did not know about determiners.  Of course it is fun for scholars to "discover" features or categories of language that the original literary speakers of the language themselves did not know about.  How intelligent. But could the "discoveries" be anachronistic when applied to Greek?  Just as English grammarians have been rebelling against classical grammar for hundreds of years, modern students of NT Koine need to rebel against the "discoveries" of modern English grammarians, even when they drop the UG word.

Radford talks about UG in this section and claims that determiners are valid phrase constituents as demonstrated by coordination evidence from constraint (48).

Here is proof that the constraint fails extensively in Greek.
SELECT kaigrp,count(*),MIN(art),MAX(art) FROM gnt WHERE kaityp='' '' AND periodcmpl=1 GROUP BY kaigrp HAVING count(distinct art)>1

Clearly if the proof can be used for the determiner category in English it is fair to use it against the category in Greek.
', N'coordination test of determinants in English (48) fails in Greek (why determiners are not Greek)    ', 86, 5);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'R    ', N'"to whom you can relate" p 223
In order to diagram ordinary relative clauses, Radford resorts to a hyper-complex moving model involving pied-piping, wh-movement, deleting, attracting and the null-C, with the "to whom" word appearing twice, once where it actually is and once where perhaps it is supposed to be (but crossed off).  As he explains "The [WH, EPP] features of the null C attract the closest maximal projection with the wh-word -- i.e. the bold-printed relative pronoun WHO (which is the maximal projection of the wh-word  WHO).  WHO then moves to spec-CP, thereby deleting the [WH,EPP] features of C and so forming the CP (80) below: [cp WHO [c null-WH-crossed off epp-crossed off][tp YOU[t CAN][vp[v RELATE][pp [TO] WHO-crossed off]]]]."

c(p) = complementizer (phrase)
t(p) = tensor phrase
v(p) = verb phrase
pp =p repositional phrase
EPP = Extended Projection Principle
wh = one of those wh-words like who

I was not really able to follow all the imaginary action exactly, but then I did not feel the need to invest that much time in such a complex explanation for something so simple.

On p 227 he diagrams "with which I can write". He introduces a nul-C complementizer (which is not really there) and he repeats the preposition "with which" twice, once in the original order and again inside the TP, where he thinks it has moved from, only crossed off to show that he has deleted it, after duplicating it there. He explains " In (both finite and non-finite) relative clauses in which other material is pied-piped along with the relative pronoun when it moves to the front of the relative clause, the relative pronoun cannot be null but rather must be overtly spelled out--as we see from the contrast below (where the strikethrough is used to denote a ''silent'' relative pronoun with a null spellout, and traces of moved wh-pronouns are ommitted):" Then he gives the Relative Pronoun Spellout Condition/RPSC: (107) "A relative pronoun occupying the spec-CP position in a relative clause is given a nul spellout at PF (optionally in a finite clause, obligatorily in a non-finiet clause)"

The phrase "gobbledegook" and the image of animated cartoons come to mind. All that commotion can be imagined by a fertile mind. But good systems eliminate clutter.

****************************************
"with which I can write"
Here is how (trinary-branching) DR grammar models it.

0	something 	pronomial DO of head "need" in the main clause (as the antecedent of the relative clause, "something" is the head of a pronomial phrase)
1	with			preposition (heads the PP) modifies the infinitive "write" 5 adverbially (instrumental)
2	which			relative pronoun (case determined by OP function) functions as OP of prep "to" 2 (and functions indirectly as anaphor of the antecedent "something")
3	I	 			pronomial subject of the main verb "can" 4
4	can			finite modal helping verb (head of the relative clause) which adjectivally modifies the antecedent "something" 0.
5	write			infinitival (head of the verbal unit) an adverbial dependent (or possibly complement) of the fin verb "can" 4

So the whole relative clause headed by "can" modifies "something" adjectivally. The OP "which" has "to" as its immediate prepositional head and "write" and "can" as intermediate heads up the chain of command in the relative clause, and then, "something" as its andecedent remote head. "Something" is also the immediate (matrix) head of the adjectival relative clause and of the RC''s head and representative "can".

The relative clause "with which I can write" is an adjectival version of the main clause "I can write with it".  "It" or "which" are anaphors pointing to the antecedent "something". "Which" goes through the chain of command to get to its antecedent.
These are ordinary plain-talk ideas that high-schoolers who have done Reed-Kellogg diagramming can understand. The explanations do not leave anything out. They can be diagrammed simply with four phrase nodes (something, to, can, write). Each word labels 1.) its head, 2.) its lexical class, 3.) its function and 4.) its phrase type. The heads connections indentify both the binary grammatical relations between dependent and head, and by extension the members of each phrase (PronP, PP, clause, InfP.

0	something	.............................
1	with		......->5(intersects the 4-line to get to 5)
2	which		->1
3	I			->4
4	can		......................->0
5	write		..............->4
Of course "with" tangles with "can" in order to reach its head "write". This greatly disturbs Radford in English, an order-driven language, and causes the attracting, moving and deleting theories (a variant of the common CS gap theries for relative pronouns). But tangling occurs all the time in Greek. The inflections supply the connections that English lacks. Classical Greek syntax is simpler than English because it does not need to "explain" tangling. Word order is not its life-breath. That is one of the reasons modern CS grammar theory and diagramming practices are not as well-suited to the inflexional Koine NT as the classically-spirited but strictly hierarchical DR diagram.

', N'relative clause. way too animated and convoluted                                                    ', 223, 6);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', N'"Verb not only determines the case of its direct term arguments, it also specifies the number of dependents and in many instances some of their properties.
e.g. thinks req subj to be animate, sentient being.  elapse takes a subject that refers to some period of time.
Requirements which a verb IMPOSES on its arguments are called selectional restrictions.', N'reason for head: it selects its dependents & may determine morphsyntactical properties              ', 87, 7);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', N'substitution (pro-form: pronoun, pro-VP=did, pro-PP=there/then)
permutation (order)
coordination', N'primary tests for constituency                                                                      ', 111, 8);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'HM   ', N'6.4.3
***Interestingly, Halliday agrees with me (not OTO) in making PP a clauselike structure
***He makes PP different from all other phrases, which he calls word groups, not phrases, contra prevailing convention. 

"the process/predicator function is performed by a preposition and not by a verb"
"we have explained a preposition as a minor verb"
"On the interpersonal dimension it functions as a minor Predicator having a nominal group as its Complement
"4.3 p121 and 5.7 p280 this is felt to be essentially no different from the Complement of a full predicator. prepositional complements increasingly tend to have the same potential for becoming Subject.
''This floor shouldn''t be walked on" related to phrasal verbs
across the lake = crossing the lake
near/adjoining the house, without/not wearing a hat, about concerning the trial
regarding, considering, including can be considered participles or prepositions
p361 prepositional phrases have no logical structure as Head and Modifier
In this respect they are clause-like.
We interpret the PP as a kind of minor clause--which is what it is.
', N'prepositions are process words, minor verbs (DR makes verb/prep=organizers)                         ', NULL, 9);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', NULL, N'V is multilingual (UG). R,HL,HT,W are not. Their claims to UG are comical.(e.g.non-tangling)        ', NULL, 10);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', NULL, N'uses CS trinary branching specifically to differentiate prep argument from prep adjunct (doubious)  ', 117, 11);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', N'It is clear on p 131 that Van Valin rejects the headedness principle for intermediate projection constituents.
It is equally clear on p123 that he accepts the headedness principle for maximal projection constituents. 
Is he confused?
He is cagy. He does not technically violate it immediately because he brings in the shared article/adjective.
He is clearly cagy since he totally avoids the test case where the conjuncts have no shared attribute.
He skirts this major pitfall of CS grammar. Coward.
CS grammar LOOKS hierarchical. But the pea-shell maze of nodes hides the lack of lexical hierarchy just as surely as the secret hierarchy does.', N'conjunctive node/phrase non-headed:makes N'',N'''',NP etc into non DR structure (inconsistent)         ', 131, 12);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', NULL, N'S=clau-sine-complementizer. S''=clau-cum-complementizer. Both assoc with term clause.                ', 133, 13);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', NULL, N'DOSUN dedision avoided with trinary constituent, making fin and infin equal!                        ', 134, 14);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', N'see figure 4.25a p135
1. In the secret hierarchy (visable structural) VV joins the constituents THAT and SAW (or at least the S that represents saw) equally into one new comstituent node on the SAME level, as all CS diagrammers do.
2. In the label hierarchy, VV shows that the SAW-clause is over THAT by making their constituent S''.
3. However, there is no representation of either kind that THAT functions as the DO of SAW.  This is first order syntactical derelection of duty.  The evasion is pressured by the squeeze of the structural model.
4. Since THAT is DO, it is part of the SAW-predicate and should be in it, but is not.  Why does VV get stuck in such violations of definitions? It is because the CS treatments of relative clauses in general is defective, not just this one.

', N'tricks with the two hierarchies (relative pronoun)                                                  ', 135, 15);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', N'Figure 4.25b claims that SAW ME is a sentense (S). But VV''s definition of a S=clause requires a subject, but VV has pulled the subject out of the predicate in his CS diagram because he wants it to be a COMPLEMENTIZER, because it is a relative pronoun.
Why does he get sucked into such a clear violation of his own definition and then fail to mention the obvious problem as if it were''n there?  It is because the whole CS basis of relative clauses is rotten.  Most of the modern grammars flounder on the relative clause.  They get backed into some reductio ad adsurdum like this by their poor set of assumptions.', N'violation of definition of S for relative clause                                                    ', 135, 16);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'V    ', N'The main clause needs a subject.
The predicate of the main clause includes its DO.
But when we come the the RC,
	those elements may be pulled out of the RC and its predicate and called complementizers.

This is off-breat idiosyncratic terminology.
To be frank, most of the modern and postmodern major English-speaking grammarians feel free to take orwrllian stabs at conventional terminology. They think they are seeing that no one has ever seen before and providing a better solution. Actually they are failing to see what lots of people have seen before and providing a confusion factor.
', N'RC double standards                                                                                 ', 135, 17);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'W    ', N'Major Similarities.
1. Word-phrase are 1-1.
DR and Word grammar have wholy embrased simple word-word hierarchy.  In this they are different from a most other grammars, modern and classical.  Especailly they contrast with all node grammars. Radford and CS grammar tend to embrace the headedness principle. This means that they tend to have lexical categories as the head of each phrase node. In this they are more hierarchically rigorous than many node grammars such as Halliday and Van Valin and Huddleston. But they generally fall short with conjunctions as do DR and Word grammar to a lesser degree. But Radford, X-bar and CS grammar do not confine lexical words to one phrase each. Onlly DR and word grammars have a 1-1 relation between word and phrase.

2. functional first before phrasal
DR and Word grammars place relations first and make phrasal sets derivative. In consrast, all structural and node grammars like CS make lexical items and phrases first and downplay grammatical functions/roles.

3. the secret hierarchy
DR and Word grammars avoid the dual hierarchy of all the node grammars

Major Differences
1. For some reason, Hudson dislikes and avoids phrasal ideas and hierarchical tree diagrams. I simply do not understand this avoidance, which I see as emotional rather than rational. The fact is that a complete phrasal/set world and a complete set of hierarchical tree diagrams can be directly derived from the grammatical dependency relations.

2. Hudson is a typical English grammarian in his focus on order. In this he is structural like most modern CS grammarians. Salient examples of this visual emphasis over essence are his article or determiner over noun hierarchies, or relative pronoun over verb.  Even many of the CS node grammarians are skiddish about shifting over into such a structuralist extreme. Consequently, a number of Hudson''s hierarchy decisions conflict with the more classical DR grammar.
', N'observations on similarities and dif between DR grammar and Hudson''s word grammar                   ', NULL, 18);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'OTO  ', N'OTO does not recognize organizational hierarchy of the immediate components of the verbal phrase (which they call a clause). Each component is normally S, subject, P, predicator, C, complement, or A, adjunct. They may allso be cj, conjunction or add, addressee.  These components are of equal rank, similar to the Reed-Kellogg base line, except that OTO also extends to adverbs, and indirect objects (which RK subordinates) and conjunctions (which RK puts on platforms).

The OTO web phrase (box) diagrams do not diagram all phrase structures, just some of them, including all multi-word noun phrases.  The web clause (box) diagrams do not diagram phrases at all.

Neither OTO clause diagram (web or Logos) connects all the clauses in a sentence. Many of the clauses do not have predicators. The "clause" parts are separated by  dotted lines accross the page. No branch crosses the dotted line to show relation.  Coordination syntax is generally avoided altogether in OTO.

The OTO Logos clause diagram does not diagram some of the phrases that the web phrase diagram shows.  Therefore it is necessary to suplement Logos Clause view with the Web phrase view.

A very disturbing practice of the Logos clause diagram is the joining of all df immediate subordinates into one node. The same is done for sp.  This type of join destroys the phrase structure of the node because the resulting join is non-headed. For this reason:
1. many nodes do not represent any phrase structure at all
2. many phrase structures do not have any node at all.
Halliday is already opposed to CS structure at the clause level (and within the PP). But OTO is even more hostile to the normal CS headedness principle than Halliday.

The strange practice of putting the OP over the preposition can be equivalenced.
The non-hierarchical clause can be equivalenced to hierarchical structures by putting P over S, C, A.  And the failure of the Logos clause view can be overcome by looking at the web phrase box diagram.  However the frequent lack of connections between parts of the sentence, especially the frequent discourse, cannot be overcome.  And the extreme reductionism of all the many (200-300 in DR grammar) relational functions to only 4 makes a very crude tool for identifying syntax relations.', N'Web OTO phrase analysis not available in Logos                                                      ', NULL, 19);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'OTO  ', N'This pecular first public NT-wide syntax project is certainly not the last word in syntax. Stanly Porter is the promoter of the peculiar temporal deixis and this syntax project follows suit.  I encourage innovation when it is a clear improvement. Modern scholars are quite conscious of their liberty to introduce model novelties, but they often are not very sensitive to the drawbacks of these novelties.

OTO is a rough, overgeneralized syntax model and set of decisions. Its rule that any chain from the ultimate word to the independent node can only have one head (OTO: hd, wg) is simply bizarre. Everyone knows that some phrases with heads contain other phrases with heads. Look at Rom 4:12 to see an example of the mess this restriction creates.  This is not a modern improvement. Everyone in diagramming knows that word-groups (phrases like NP) are iterative.   OTO''s failure to accommodate this obvious fact and cram each cain into the procrustian bed of one word group must have been motivated by some considerations. My guess is that it was indentation space on the diagram (see the clause diagram in Logos, not available on the web view).  OTO has invented so many label nodes that took up so much horizontal real estate on the screen that they felt constrained to artificially restrict the full set of labels to one per chain.  In general, since most of those labels are unnecessary, the solution would have been to get rid of all the wg and hd nodes altogether. However OTO ruined this option by creating ganglion nodes for sp. They artificially joined all sp modifiers into an artificial node, ruining actual valid phrase nodes in the process. (Note that this defect was fortunately not carried out in the web box diagram for the phrase view).

OTO often fails to make the syntactical parts of the sentence. This is an very serious fault since it is the prime purpose of syntax.  And I do not see any evidence of OTO intending to change its model (over the last two years). The isolated parts that should be related float in separate compartments. OTO frequently sticks the PC label (with its uncrossable dashed lines) on fragments of stentences that should be integrated.  It fails to connect most discourse, even indirect, hypotactically.  The fact that its blue dashed connections often only appear if the mouse is hovered over the word just addes to the insubstantiality, incompleteness and sketchiness of the syntax project. This impression is increased by the fact that the blue dashed lines and illusive indentations have a nebulous, indefinite meaning (sometimes coordinate, sometimes subordinate).  The total silence on the web about all these obvious problems is surreal when contrasted with the enthusiasm for it.

OTO''s decision to lump all phrasal components into four+ types (specifier, qualifier, definer, relator) is a very porous net.  A grand overview as an alternate or supplement to details is fine. But overviews without any details is pretty nervy. Most of us cannot see what is gained by lumping articles and prepositions into the same category. It borders on capricious.

Similarly the decision to follow Halliday in throwing all clause elements into one of four bins (subject, predicator, complement, adjunct) plus a few strays like conjunction or vocative, is so crude.  Again, there is nothing wrong with an overview, but the overview without the details is just an unfinished job.  The attempt to cast this incompleteness in the category of a traditional versus modern difference is bogus. Possibly the bins are so big that they avoid controvercy because who knows for sure what should go in those big bins. But you have to think that Mr Porter and company are people who are comfortable defying most peoples'' expectations.  

Lexham is apparently trying to rectify some of these problem, but it is only a third of the way through after all this time, and apparently has QC and manpower problems of its own.


http://divinity2.mcmaster.ca/OpenText/blog/2005/09/26', N'OTO general observation                                                                             ', NULL, 20);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'OTO  ', N'http://www.supakoo.com/rick/papers/SBL%202006%20Paper%20Handout.pdf
There are various places where OTO find themselves forced to refer to OP or PP because they do not have any valid terms to substitute for the ones their OP-over-preposition (i.e. prepositional specifier) has destroyed.

How has OTO destroyed the terms. Since the OP is over the preposition, it cannot be its object in any traditional sense of the term.  Likewise, since phrases are named after the class of their head term (e.g. NP, VP, PP) by convention in all modern CS syntax works (thousands of students learn this model at universities),  a phrase headed by a noun (=the OTO PP) cannot legitimately be called a PP because it is obviously now a NP.

The noun-over-preposition is a bad model. The terminolgical quagmire is a consequence. OTO wants to present the look-and-feel of modern constituent structure (CS) grammar, to impress customers. But the suggestion of CS authority behind its squirrely choices is invalidated because OTO does not actually respect the integrity of CS. OTO is a CS violator, not a CS-justified application.

Web example of the articular preposition problem in OTO.
Mike Aubrey

http://evepheso.wordpress.com/2008/02/25/


http://evepheso.wordpress.com/category/language/linguistics/grammar/syntax/#_ftnref1_7796

"But this example suggests that what we actually have is a substantival participial clause functioning in the attributive position of the Noun Phrase."

Note that Aubrey''s dispute is not at all against the noun-over-preposition problem or any effect of it. It is a mere quibble from my perspective. His dispute is at what point the article should be hooked into the substantival participle (he says above the first position PP). I would agree with that if I were into multiple nodes per head, as they both are. It shows that the PP is closer to the verb than the article. As a word-word grammarian, I have a completely different method (functional) of separating out the two types of dependency.  As for the point that this is a first position attributive by analogy, I totally disagree.  At first glance, it is a plausible analogy. But I have proof that that is a false analogy.


The "1st position" PP of an articular participle is NOT a first position attributive of the substantival participle!  Instead, the PP relates up to the participle as to a verb. This is proved when we substitute a DO for the PP. The DO cannot be attributive.

Aubry, claiming that Porter is too traditional, is even more out in left field than Porter.

A legitimate criticism might be brought against my functional distinctions (hfunc=V/S) that they do not manifest themselves in the diagram!  My first diagram included class-dfunc. possibly it would need to include hfunc, one more letter. (dfunc+hfunc==rchan). This in turn might be criticized as obscure compared to the clear diagram nodes. Why am I so set on the one-node-per-word??  Is simplicity/unnecessary really that strong?


Jan 28 I could not find the diagrams.
http://evepheso.wordpress.com/category/language/linguistics/grammar/syntax/
http://blog.logos.com/archives/2008/02/greek_syntax_article_introducting_prepositional_ph.html
http://bibleandtech.blogspot.com/2008/02/greek-syntax-search-using-logos-article.html

**has a diagram, but the one I saw before is gone!
http://evepheso.wordpress.com/2008/02/25/the-greek-article-preposition/

**this is the one I was looking for with the diagram
http://evepheso.wordpress.com/2009/01/02/opentextorg-traditional-grammar/#_ftnref1_7796
http://evepheso.wordpress.com/2009/01/02/opentextorg-traditional-grammar/#comment-5364

my comment.
If you think of the predicator ????????? as head term of the clause, you can see that you have only moved the article connection higher up in the same ?????????-NP as you intended. But Opentext.org separates the word group nodes from the clause "nodes" for a real reason. A participle is a hybrid: a declensional verb. ????????? relates to some dependents like DO or PP as a verb. It relates to other dependents like the article as a substantive. So they have two node slots for one verb. That is the reason that Opentext.org hooked the PP(relator) above and the article below and crossed the branches. Your rearrangement would be valid if all nodes were equal. It is typical of Constituent Structure diagramming, but it violates Opentext.org''s and Halliday''s basic organization. You are unraveling their whole ball of yarn and want them to start over on a different basis. Bonne chance mon ami.

second comment
Mike,
I too would do the whole thing differently.
And articulate, and perform QC, and attach analysis with evidence, too, if only I had a little more time.

As Fitzgerald said,
Ah, Love! could you and I with Him conspire
To grasp this sorry Scheme of Things Entire,
    Would not we shatter it to bits--and then
Re-mould it nearer to the Heart''s desire!
XCIX THE RUB�IY�T OF OMAR KHAYY�M

But what Omar, like all lost romantics who do not acknowledge the fall of Adam, did not acknowledge was that his friend, although agreeing with him on the shattering bit, would not have agreed with him in the re-moulding phase. And neither would He.

Not being a defender of Opentext.org, I only wanted to make the tiny point that it does have a coherent perspective that leads to a different structure that cannot be mixed with your traditional constituent structure norms. Hooking the article at the EC "node" is like boring a new shoelace hole in your church shoes. The fact that you redesigned a different shoe does not invalidate the design you bought. 

The hybrid nature of the participle is a morphological fact. The visible tense sign ?e identifies the word as a denizen of the conjugational realm, specifically belonging to the sixth principal part, a pacifist principality, which also confines tense. But the ?ta-morpheme classifies the word as a denizen of the declensional realm, probably a masculine accusative singular, specifically one of the third declension paradigms. Evidence for the normal substantivizer function of the article and the adverbial (to-the-verb) function of the PP is plentiful. Opentext.org is different, and its quality control is frontier level, but its organization is not completely loopy and can often be equivalenced to something closer to our heart''s desire. We are unlikely find an unassailable syntax model here below, so in trying to pick a better one we want to weigh as many of the competing arguments as we can understand.

Sorry about the inappropriate use of the term NP, which is often supposed to refer to the lexical class noun of the head term. I was using it loosely as a nominal phrase, in the common manner of referring to the phrase function, here as an appositive because the second position attributive, which your example isolates, is structured as an appositive is. It would be better called a second position attributive adjectival phrase, functionally, and lexically a participial phrase (VP or clause in the modern English sense).

Anyway, please keep up your good work.

third comment

Mike,
Just a pickup on your seminal observations.

Abstract ideas blow with the wind. But the best are grounded. The noun and the verb are the suns; and adjectives, articles, pronouns, participles and adverbs are satellites that float around but are attracted to one of the leaders, explicitly or elliptically. Sure, the case morphemes are agreement markers, but which sun do they agree with?  In German, Latin, Sanskrit, whatever, they agree with the noun predominantly, the declensional sun, not primarily with the verb, and in Greek not at all. And what kind of agreement? Verbs and nouns both have number. Verbs may occasionally have gender as in Hebrew sometimes. But only nouns and their followers have case. The morphemes are visible, not abstract. So the language has drawn some kinds of lines in the sand. If we blur them more than the original is blurred, our models get blurry. Even the so-called adverbial participle is directly samesubj with the nominative subject, or some other declensional substantive. The Greek participle cannot shed its declensional limits.

As for phrase nodes in models and diagrams, the multiplication of them to make various grammatical points is a plague of clutter. Sometimes it can degenerate into artwork. I personally have abandoned all models involving multiple nodes per word, like constituent structure, x-bar and Opentext.org, and have gone to the word grammar model of the minimalist, one-to-one correspondence between phrase nodes and words. It has more discipline and ruggedness. But I do not reject Reed-Kellogg or other diagramming tools.

****************forth comment
I would like to respond to both threads: the participle and the word grammar.

Sometimes an exchange drifts. Here is a logical recap of the participle thread.
1. You moved a declensional modifier in an Opentext.org (OTO) diagram up to modify the participial clause the way constituent structure (CS) diagrammers do, violating the opentext.org norms.
2. I said that you can do that in the CS model, but OTO has a basis within the language for creating a model that divides its "nodes" into two separate kinds, the clause and word group, and for drawing a boundary line between them that cannot be crossed.
3. You said you do not see a basis for that boundary, denying the legitimacy of the OTO divided model.
4. I said that the participle, the verb from your example, has two ways of relating to its dependents: as a verb and as a substantive.  The verb way goes with the clause components. The substantive way goes with the modifiers of the word group.
5. You, abstracter and obliterator of distinctions, said that you did not see the two natures of the hybrid participle, denying the legitimacy of OTO''s division.
6. I said that besides being attested functionally, the two natures are a morphological fact. the participle has a verb morpheme and a declensional morpheme.
7. You abstracted and said you do not see the declensional morpheme as declensional. For you, it is just an agreement marker, still denying the legitimacy of OTO''s division. This kind of abstracting of one characteristic to deny another is not logical. It is like saying that a blue house is not really blue, it is essentially just a house.
8. I said that even though case is an agreement marker, it is still declensional. Case endings pattern on nouns. Tense signs pattern on verbs. Different. Two, not one same, deep properties of the language.
9. You responded without addressing this chain of claims. You have not agreed that case is declensional. You have not agreed that the participle is a hybrid. You have not agreed that it has two ways of relating to its dependents. You have not agreed that OTO has a legitimate basis for dividing the "nodes" for the participle into clauses and word groups.
10. It is not a question of appreciation for OTO''s general value. I am not saying you are too critical. And I am not asking you to adopt OTO''s division in a model. I would not adopt it. I vote with you for the equality of nodes. I am only asking you to acknowledge that there are real verb-declensional boundaries in the language that provide a real legitimacy for the OTO discriminating model itself. You can hit on OTO. I would. OTO is like President Bush. He protected us from another 9-11 for 7 years. The criticism that he did not use the bully pulpit to communicate is legitimate, but the criticism that his protection measures were bad is not self evident just because we do not see it. Your statements that OTO should have volumes of documentation, justification and theory to back up its individual and global decisions is right on. Then we could engage. But the criticism that the divided model is not well grounded is not self evident just because you do not see it. You need to hit OTO for the right reasons and only the right reasons.

New thread direction: the phrase nodes in the model.
I also looked at Richard Hudson on the web, although I have not read his books. He had plenty of examples so that his system of hierarchy was identifiable. In general I was very impressed with the system of constructing the concentric series of phrase set containments out of individual word-word relations. However, specifically, his aversion to tree diagramming is simply bizarre since the word grammar is well adapted to that kind of diagramming and the diagram is very important. Second, it was a typical English order-dependent model, ignoring the inflectional signals for syntax that all the inflected languages use. He indulged in the typical kind of foolishness you see among English grammarians who pretend to UG (universal grammar), for example making the article head of the noun because it was the article phrase initiator.

According to Trask, the word grammar is a dependency grammar, first fully developed by Tesniere(1959). It focuses on word-word relations to structure grammar. It is a counterpart to constituent structure, which focuses on constructing bigger phrases from littler ones. Also closely connected with dependency grammar in my mind is relational grammar, which takes a similar approach, focusing on hierarchy built from relations. It was started by Perlmutter in the 70''s, but is apparently more specialized.  Anyway, when I said word grammar, I was just thinking of it as a representative of the dependency or relational grammar model that builds the structure from ordered word-word relations rather than from the CS join.

', N'cases where OTO refers to PP and OP even though their model has invalidated the terms. Aubrey       ', NULL, 21);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'RBT  ', N'Dr. Robertson''s morphology is very fine. His "syntax" is the main part of his huge book. It is OK as far as it goes, but it primarily just an extension of morphology (accidence). A list of the TOC from syntax (part II) mustly just a repeat of the accidence (part III) TOC. Robertson, like Wallace, Porter and the others, does not even conceive of the difference between class and function in any systematic way behond some ad hoc observations, or of centering his syntax on grammatical relations.

Testing and completeness.
Robertson''s observations are often vague, sage and evidence of his broad experience. His book contains many clear-thinking correct observations. He had some crude statistical methods at his disposal. But he lived in an age before computers and could not perform actual programmatic tests of his intuition. So his ideas were not tested programmatically. Testing reshapes the expression of ideas because it ruthlessly lops off the weak, half-baked part of intuition.  Testing (programmatic constraints) forces a precision that experienced and informed intuition (a very very good thing in itself but incomplete) can never conceive. Jesus was a steely-eyed tester in the midst of us self-deceiving hypocrits. By their fruits ye shall know them. Either make the tree good and the fruit good or make both bad. The idea of saving  faith and personal unrighteousness (one common interpretation of sola fide based on the believe that we will only be judged for salvation on Christ''s imputed righteousness) was scorned by our Lord.
', N'The defective morphological organization of Robertson''s (and all modern) syntax.                    ', NULL, 22);

INSERT INTO [gramsourc_critiq] ([SOURCE], [COMMENT], [ISSUE], [PAGE], [PRK1ISSU]) VALUES (N'RBT  ', N'Robertson follows the terrible, long-held grammatical tradition of confusing the sentence with the independent clause, and defining by example only, not by operational definition. An operational definition is one that can be tested because it supplies the tests.  He defines the sentence in terms of subject and predicate and then adds that some sentences do not have subjects and some do not have predicates. This is romantic jibberish, not operational clear-thinking. Like all romantics, he hides behind the wonderful complexity of the thing. We can get glimpses of it, but ultimately it is so sublime as to be ineffable, he intones. There is nothing wrong with philosophy and examples. But there is something wrong with stopping there and being satisfied, without making the effort to find operational definitions and devising operational tests.

A sentence and a clause both have a subject and predicate, at least implicitly. What is the difference between sentences and clauses. He is silent. We know the difference between the dependent and independent clause. But like most romantic grammarians, he never clarifies the difference between the independent clause and the sentence. And when he speaks of the properties of sentences, he should be calling them independent clauses. Sure, he says that compound sentences can be a concatenation of indpendent clause. But there is no operational test in any of this. First he says that the sentence is defined by the subject and predicate. But then he admits (tacitly) that the sentence can have many subjects and many predicates. So the definition is sloppy. So what is the difference between a sentence and a paragraph, which also has some unity and many subjects and many predicates? Or what is the difference between a sentence and a single clause with a compound predicate? He does not know. He does not say. There are no tests. It is all fuzzy gresswork. He has not even thought about supplying operational tests. As a romantic, he does not even feel the poverty of his logic. He is intelligent. He could at least try to do the work if he felt the requirement. But he does not do it because he does not feel the requirement. So he does not even try. He is so easily satisfied with the romantic sop of the mystical limits of ineffibility. What is his alternative? He could say to himself, I will see if I can devise operational definitions with tests that at least stand up to mind-tests. I am afraid of blabbering nonsense that people can see through. If I cannot do it successfully, I will keep silent. If he had that kind of integrity, he would not spout high-sounding nonsense about sentences without holding his feet to the fire of operational definitions that consistently stand up to the tests he has provided. The definition does not even need to hold always. It can be demoted to a useful valid general rule and still retain integrity if a short exhaustive list of exceptions is supplied. This is the proper way to deal with the human irregularities in SOME parts of language, because there are MANY rules that can be formulated and tested exhaustively that have NO EXCEPTIONS. Aftre making the syntax rule, you are required to state explicitly whether is is absolute or general, and if so, what the few exceptions are. Else it is not any kind of rule at all and should not even be stated.








', N'Lacks the definitional distinction between the sentence and the independent clause.                 ', NULL, 23);

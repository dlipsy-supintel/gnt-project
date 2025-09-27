INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'e', N'e', N'link (equative/copulative) (EIMI, GINOMAI, UPARCW)                              ', NULL, 1, 3720, 13);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N't', N'case transitive governing accusative direct object including discourse DO       ', N'Although Greek verbs are transitive, Greek is a highly elliptical language. The transitive verb may have an explicit or implicit object. But Greek is more elliptical than English.
Greek can say "you may think it but not say", with the "it" object understood on the second verb because they did not want to repeat it.
But English must express the "it" because English is more demandingly explicit and less elliptical.
verbtype=t must have actual DO subordinate
SELECT l.* FROM lexemev l WHERE l.verbtype=''t'' AND NOT l.lemma in (SELECT a.lemma FROM gnt a ;
	INNER JOIN corresp c ON a.gntnum=c.gntnum INNER JOIN gnt b on c.subgntnum=b.gntnum AND b.grel=''DO '' ) AND NOT l.lemma in ;
	(SELECT x.lemma FROM gnt x,gnt y WHERE x.gntnum=y.hdptr AND y.acfpair=''OV'' AND y.grel=''DO '')
*0
', 2, 17750, 61);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'T', N'case transitive but with no actual direct object occurrance in the NT           ', NULL, 3, 360, 1);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'f', N'noncase transitive taking discourse object but not taking case object (t nodo)  ', NULL, 7, 505, 1);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'n', N'noncase transitive taking nondiscours infinitival object NC only                ', NULL, 8, 37, 0);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'h', N'noncase transitive unitary helping verb (DUNAMAI)of nondiscourse infinitival obj', N'periphrastic helping verbs to infinitive comlements take perifrastic infinitive complements (report=PERFN)
SELECT h.report,l.* FROM lexemev l LEFT OUTER JOIN hlemrepsem h ON h.lemma=l.lemma AND h.report$''PERFN'' WHERE verbtype=''h''

SELECT b.acfpair,b.grel,b.report,b.class,a.lemma,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.lxclass$''V'' AND a.lemma in (sele lemma FROM lexemev WHERE verbtype=''h'') AND b.report<>''SUBJ'' GROUP BY b.acfpair,b.grel,b.class,b.report,a.lemma


This error indicates that one of the four verbs with verbtype=h, that govern periphrastic infinitives, takes some predicate verb other than an infinitive with report=PERFN.
Of course hlempresem already licenses PERFN to these four head verbs.
However this sqlnum=275 restricts the four verbs to only taking PERFN as predicate verb dependents, 
	i.e., they may not take participles or finite verbs or any other kind of infinitives.
It is a stark and frequent rule, demonstrating the objective existence of the verbtyp=h.
', 9, 445, 2);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'd', N'case transitive governing dative object DATOB (not IO)                          ', N'SELECT a.lemma,b.grel,b.report,COUNT(*),b.class FROM gnt a,gnt b, lexemev l,verbtype v WHERE l.lemma=a.lemma AND a.gntnum=b.hdptr AND l.verbtype=v.verbtype AND b.acfpair=''OV''  AND l.verbtype$''d''  AND b.report<>''DATOB'' GROUP BY a.lemma,b.grel,b.report,b.class
The only accusative acfpair=OV that verbtype=d allows besides DATB is report=ID/IDN

SELECT l.* FROM lexemev l WHERE l.verbtype$''dD'' and l.cnt>0 AND NOT l.lemma in (SELECT a.lemma FROM gnt a ;
	INNER JOIN corresp c ON a.gntnum=c.gntnum INNER JOIN gnt b on c.subgntnum=b.gntnum AND b.grel=''DATOB'' ) AND NOT l.lemma in ;
	(SELECT x.lemma FROM gnt x,gnt y WHERE x.gntnum=y.hdptr AND y.acfpair=''OV'' AND y.grel=''DATOB'')
*every verb  with verbtype=dD must have some actual dependent grel=DATOB', 6, 907, 4);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'g', N'case transitive verb governing genitive object GO                               ', N'SELECT l.* FROM lexemev l WHERE l.verbtype$''gG'' and l.cnt>0 AND NOT l.lemma in (SELECT a.lemma FROM gnt a ;
	INNER JOIN corresp c ON a.gntnum=c.gntnum INNER JOIN gnt b on c.subgntnum=b.gntnum AND b.grel=''GO '' ) AND NOT l.lemma in ;
	(SELECT x.lemma FROM gnt x,gnt y WHERE x.gntnum=y.hdptr AND y.acfpair=''OV'' AND y.grel=''GO '')
*verbtype=gG must have actual grel=GO dependent.
It should be readily conceded that although GO is classified as an object of the verb (with verbtype=g)
	it might also sometimes reasonably be regarded as ablative adverbial (often intirectly governed by the prepositional prefix of the verb).
For example AKOUW governs the genitive, but this could be regarded as elliptical HE HEARD (the words) FROM HIM, or HE HEARD HIS (speach).
The coding of verbtype and report as g/G and GO is not intended to take a stand on which side of the adjunct/complement divide these constructions actually fall on, but merely to give a predictable and consistent coding policy.
The reader/student/exegete may feel free to take the alternate position in any particular instance and regard these constructions as adverbial (adjunct)
', 5, 304, 1);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'G', N'case transitive verb governing genitive object but also taking accusative DO    ', N'Verbs that take genitive or accusative often take the accusative of the thing and genitive of the person.
For example hearing hears accusative sound but genitive person.
Praying prays FOR the accusative but TO (from?) the genitive.
Although the lexeme may take either case, the occurrence may not.
SELECT a.* FROM gnt a,gnt b WHERE a.grel=''GO ''and b.grel=''DO '' AND a.hdptr=b.hdptr
', 4, 599, 2);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'i', N'm', N'intransitive motion verb (taking dative MDESTobject of destination)             ', N'The only passive verb of motion is the members of the simplex family PROEUOMAI (see sqlnum=204)
Therefore report=MDEST has svoic=''N'', meaning that the head verb of MDEST must be active or middle.

Verbs of motion are intransitive. Their IO, if they have one, is reported as MDEST (destination of motion).
However, only eight of the 125 verbs of motion have dative destinations. Even the number of occurrences of MDEST is only 22. It is not a major category.
(In spite of the Latin accusative of destination and Robertson''s idea of accusative of destination, the Greek does not generally use the accusative of destination with verbs. It uses accusative of destination with prepositions.)
However, 38 out of the 125 take BPIO-MDEST, increasing the plausibility of the category of verbs of motion.
19 of the 39 sslemma take one or the other of the two MDEST complementaries, giving the category a little more legitimacy.
No verb of motion ever takes IO (by report or semfunc) of either type. No verb other than verbs of motion ever takes MDEST of either type.
22 of the 407 intransitive verbs take one of the two types IO
The fact that no verb of motion ever takes report=''IO'' or semfunc=IO, is the deciding factor to distinguish them from ordinary intransitive verbs. It is semantic.
The semantic difference in behavior between verbs of motion and other verbs, including intransitive, is most clearly seen in report=BPIO,
	where over 200 verbs of motion have semfunc=MDEST, but other verbs (lartely transitive) have report=IO.
These are large distinct populations with no crossover, large enough to justify the category of verb of motion as distinct from other intransitives.
The category itself of verbtype=m is not particularly controversial as a subcategory of intransitive, particularly in light of the BPIO evidence.

However, the category of MDEST is controversial since report=MDEST is dative (complement of verb) since there are only  22 occurrences as evidence
	whereas semfunc=MDEST is accusative (complement of preposition) with 220 occurrences so far.
The difficulty of the MDEST category is compounded by the fact that Robertson does not identify it (alhough he has a number of dative categories)
	but he does identify the accusative category of destination of motion for verbs (although he admits that neither the NT nor LXX contains definite instances).
As a comparative linguist he gives the frequent use of accusative destination of motion in Latin, Sanskrit and other Indoeuropean languages.
However, in spite of Robertson I will be bold. 22 to 0 odds in accusitive pronouns is sufficient evidence within a category of verbs of motion to establish MDEST, which is already well established. Those 22 occurrances are semantic, definitely having the meaning of destination of motion. The linguistic phenomenon is real.
Semfunc=LOC never occurs with case=D. Dative with the locative meaning only occurs as a dependent of a verb of motion and always has report=MDEST.

	



Note that although GINOMAI is a link verb (verbtype=e) it sometimes has the "come" meaning and may take MDEST.
Note that many verbtype=mM also take semfunc=LOC (with an MDEST idea) for report=B (not dative and not BPIO) with b.class$BPMC.


SELECT a.lemma,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''MDEST'' GROUP BY a.lemma
8
SELECT * from lexemev WHERE verbtype$''mM''
125
SELECT a.lemma,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.semfunc=''MDEST'' GROUP BY a.lemma
38

SELECT * from lexemev WHERE verbtype$''mM''

SELECT DISTINCT sslemma from lexemev WHERE verbtype$''mM''
*39

SELECT a.sslemma,count(*) FROM gnt a,gnt b WHERE a.gntnum=b.hdptr AND b.report=''BPIO'' AND b.semfunc=''MDEST'' GROUP BY a.sslemma INTO CURSOR temp2
*17

SELECT a.lemma,b.* from gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=b.lexart AND l.verbtype$''i'' AND (b.report=''IO'' or ''IO''$b.semfunc)
33
SELECT DISTINCT a.lemma from gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=b.lexart AND l.verbtype$''i'' AND (b.report=''IO'' or ''IO''$b.semfunc)
22

SELECT l.verbtype,b.semfunc,count(*),MIN(b.gntnum),MAX(b.gntnum) from gnt a,gnt b,lexemev l WHERE a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=b.lexart AND b.report=''BPIO'' GROUP BY b.semfunc,l.verbtype

*verbs of motion never take accusatives (either complements or adverbial) other than adverbial adjectives
sele a.lemma,b.* from gnt a,gnt b,lexemev l where a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=b.lexart AND b.case=''A'' AND verbtype$''Mm'' and not b.class$''JA'' and b.report<>''SUBJ''
*whereas there are 12 occurrances of accusative pronouns with intransitive verbs (generally TI or O). None is MDEST.
sele a.lemma,b.* from gnt a,gnt b,lexemev l where a.gntnum=b.hdptr AND a.lemma=l.lemma AND a.lexart=b.lexart AND b.case=''A'' AND verbtype$''i'' and  b.class$''o'' and b.report<>''SUBJ''
SELECT l.* FROM lexemev l WHERE l.verbtype$''Mm'' and l.cnt>0 AND NOT l.lemma in (SELECT a.lemma FROM gnt a ;
	INNER JOIN corresp c ON a.gntnum=c.gntnum INNER JOIN gnt b on c.subgntnum=b.gntnum AND b.report=''MDEST'' ) AND NOT l.lemma in ;
	(SELECT x.lemma FROM gnt x,gnt y WHERE x.gntnum=y.hdptr AND y.acfpair=''OV'' AND y.report=''MDEST'')
Many verbtype=mM lack actual instances of the MDEST dependent', 11, 2390, 8);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'i', N'M', N'intransitive motion verb theoretically taking dative object of destination      ', NULL, 12, 44, 0);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'i', N'3', N'intransitive 3rd person                                                         ', NULL, 14, 49, 0);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N'i', N'i', N'intransitive (not taking direct, dative or genitive object but possibly indirect', NULL, 13, 1843, 7);

INSERT INTO [verbtype] ([VERBTYPE1], [VERBTYPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT]) VALUES (N't', N'H', N'noncase transitive unitary DOKEW of nondiscourse infinitival obj,+intrans       ', NULL, 10, 28, NULL);

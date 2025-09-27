INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'A', N'articular                                                                       ', 19298, 38, 1, N'

Development of this documentation was continued on the MAC with pages which handles Greek UTF8 22Sep18.
The following SQLs support section G Article position and number, which were not copied over into the MAC article the way the ones below were.

comparison of the order of articular articles with the non-postpositive conjunctives or adverbial conjunctions
any kind of article may have a conjunctive forerunner.
but only AC,ART2 on the participle or ARTI before BOTH may have a following conjunctive or adverbial conjunction marker ( tiny pool of maybe 50 instances)
otherwise, all conjunctive adverbial conjunction markers are also forerunners of the regular articles A,ART,nonparticipial ART2, non-both ARTI.
415
The order of strict markers is always exacttly controled except for the one optional infinitive-both.
but adverbial conjunctions only 
For report=AC, the conjunctive falls either place and the adverbial falls inside. (6 after)
for the ART2 on the participle, the conjunctive precedes the article the adverbial follows (4)
For BOTH may go on either side of the infinitival article ARTI (1 after)
Otherwise, all conjunctives or adverbial conjunctions always precede the 


*conjunctive or adverbial conjunction markers as forerunners of the articular marker (the norm)
SELECT b.gntnum2-a.gntnum2 as relpos,b.lemma as blemma,b.dfunc as bdfunc,b.report as breport,a.* from gnt a,gnt b WHERE a.class=''A'' AND a.acfpair=''Js'' AND (b.dfunc=''C'' OR b.dfunc=''B'' AND b.class=''C'') and a.sibrn>b.sibrn AND a.hdptr=b.hdptr INTO CURSOR temp11
*415

*articular marker forerunners before nonpostpositive conjunctive or adverbial conjunction markers (the exception)

SELECT b.gntnum2-a.gntnum2 as relpos,b.lemma as blemma,b.dfunc as bdfunc,b.report as breport,a.* from gnt a,gnt b,gnt h,lexeme l WHERE b.lemma=l.lemma AND l.postpos='' '' AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND (b.dfunc=''C'' OR b.dfunc=''B'' AND b.class=''C'') and a.sibrn<b.sibrn AND a.hdptr=b.hdptr AND b.gntnum2<h.gntnum2 INTO CURSOR temp12
*11
*6 of the 11 are clausal articles (report=AC) with clausal conjunctions where the article MUST come first 
*1 of the 11 is BOTH after an infinitival article (report=ARTI)
*4 of the 11 are adverbial  KAI after the second position articular participle where it is a rule that only the coordinating conjunctive may precede ART2.
Conjunctive marker and adverbial conjunction marker may never precede the regular articular marker (report=A/ART 92%)

SELECT report,bdfunc,hclass,COUNT(*) FROM temp11 GROUP BY report,bdfunc,hclass
SELECT report,bdfunc,hclass,COUNT(*),MIN(gntnum),MAX(gntnum) FROM temp11 GROUP BY report,bdfunc,hclass






Examination of inclusive forerunners in the structure block, as opposed to strict forerunners in the phrase. (from strucbloc instead of hierpair.strucrn)
SELECT s.gntnum2-a.gntnum2 as pos,s.* FROM gnt a,strucbloc s WHERE a.gntnum=s.subgntnum AND a.class=''A'' AND a.acfpair=''Js'' AND a.hdptr=s.gntnum INTO CURSOR temp1
SELECT pos,COUNT(*),min(gntnum),max(gntnum) FROM temp1  GROUP BY pos into cursor temp2
*no, these are merely positions of the head

*articles in 2nd,3rd,4th position in their matrix.
SELECT s.* FROM gnt a,hierpair s WHERE a.gntnum=s.subgntnum AND a.class=''A'' AND a.acfpair=''Js'' AND a.hdptr=s.gntnum AND s.strucrn>1 INTO CURSOR temp1
SELECT z.mnrec2,s.subgntnum2-z.mnrec2 as ablockpos,s.* FROM gnt a,hierpair s,strucstats z ;
	WHERE a.gntnum=s.subgntnum AND a.class=''A'' AND a.acfpair=''Js'' AND a.hdptr=s.gntnum AND s.strucrn>1 ;
	and z.gntnum2=s.gntnum2 INTO CURSOR temp1
*b.subgntnum is the article
*b.gntnum is the articular phrase head
*s.subgntnum is the forerunner interrupter
*s.gntnum=b.gntnum is the block head of the article and the forerunner interrupter.

SELECT b.subgntnum as agntnum,b.subgntnum2 as agntnum2,s.*,a.* ;
	FROM gnt a,temp1 b,strucbloc s ;
	WHERE b.gntnum=s.gntnum AND a.gntnum=s.subgntnum ;
	AND a.gntnum2<b.subgntnum2 AND s.sctrtyp<>''h'' INTO CURSOR temp2
SELECT b.hdptr,a.hdptr,a.* FROM gnt a,gnt b WHERE a.gntnum2+1=b.gntnum2 AND a.lemma=''O '' AND b.lemma=''KAI ''  INTO CURSOR temp2

*SELECT a.word,a.gntnum,a.report,b.word,b.gntnum,b.dfunc,b.report,h.dfunc,h.* FROM gnt a,gnt b,gnt h WHERE a.class=''A'' AND a.acfpair=''Js'' AND h.gntnum=a.hdptr AND h.gntnum=b.hdptr AND b.lemma=''KAI '' ;
	AND a.gntnum2<b.gntnum2 AND b.gntnum2<h.gntnum2 INTO CURSOR sixregokai

**************************************

Markers are un;arsed words or pronouns like articles, prepositions, postpositives, conjunctives, interrogatives, relative pronouns, and adverbial conjunctions, that come near the beginning (usually first or second) of the multi-word phrase and mark its type so that the hearer/reader will expect what is to follow. About 39% of all GNT words are  markers even though they are only about 2% of the lexemes. Although all markers have a commonality (marking their phrase usually as the first or second word and at most by the sixth word), the different marker types behave differently and are complex. Therefore, the exact definition of markers will be the list of marker types, and each marker type will be defined syntactically and operationally in a definite and objective way. For example this series of marker articles begins with the articular marker. The articular marker is an article that is used attributively. Prepositional markers are prepositions that take objects.


Markers are a syntactical category that have a lexical foundation. The marker vocabulary (potential markers) is small (124 lexemes) and easy to master.
Markers are actual occurrences in the GNT, but marker lexemes are marker potential that may be used as markers or not in a particular occurrence. Markers can only be understood in multiword phrases because they mark phrases, signalling that a new phrase has started. A terminal word does not mark itself because one is always first of one, but most markers are terminal themselves. The question for markers is "in what phrase?". Actual markers do not exist as abstract words like conjunctions and prepositions just because they are marker lexemes.


Almost half of GNT words have at least one dependent and define a multi-word phrase (a hierarchical structure) and may contain one or more markers of the phrase. The marker may be the head of the phrase it marks (prepositions) or a dependent (articular or postpositive) or even a remote subordinate (relative pronouns and interrogatives). All dependent phrases are substantival, adjectival, adverbial or conjunctive, although conjunctive phrases are seldom multiword. Among the most common multiword phrases are the verb phrase (VP), the prepositional phrase (PP) and the articular phrase. The majority of these are marked by markers.


SELECT .f. as verb,.f. as prep,0 as art,0 as conj,s.strucsiz,a.* FROM strucstats s,gnt a WHERE a.gntnum2=s.gntnum2 and s.strucsiz>1 AND gntnum<400000 into dbf tempdbf1
*20881

REPLACE .f. WITH 1 FOR lxclass=''V''$''MP''

SELECT a.* FROM tempdbf1 a WHERE a.gntnum in (SELECT hdptr FROM gnt WHERE grel=''A '') INTO CURSOR temp1

index on gntnum tag gntnum
sele tempdbf1 
set relation to gntnum into temp1
replace all art with 1 for temp1.gntnum>0
replace all art with 2 for temp1.gntnum>0 and class=''N''
return



Markers are critical elements of Greek syntax that signal the embedded hierarchal phrase structure within phrases inherent in the Greek language; markers are identified by the syntax diagram and have their syntactical properties described for the student in GNT GC.  Markers are used in all four major functions: 1.) substantival 5% (largely relative pronouns), 2.) adjectivel 40% (largely articular), 3.) adverbial 23% (largely conjunctions), and 4.) conjunctive 32%. They have many grammatical relations.


The article is the most frequent marker (35%). Some markers have two marker types (dual marker natures) for the same word. For example conjunctives DE, GAR, OUN are also postpositives. Structures often have more than one marker, all competing to come first or second. In  Philippians 1:29, the infinitival phrase ALLA KAI TO UPER AUTON PASCEIN "but even to suffer for him" starts with four markers in a row. (UPER marks a different phrase from the first three.) A common construction in the GNT is an article followed by a postpositive like TOUS DE. About 5% of the GNT articles are in this construction, where the postpositive conjunction interrupts the articular phrase and usually does not belong to it. Acts 28:7 starts with 5 markers in a row EN DE TOIS PERI TON TOPON EKEINON "now among those who lived near that place"



SELECT * FROM gnt WHERE periodcmpl=''P'' AND class>'' ''
*44154 completed words
SELECT * FROM gnt WHERE periodcmpl=''P'' AND class>'' '' AND gntnum in (SELECT gntnum FROM marker_xref)
*17055
WAIT WINDOW  17055/441.54
*39%
SELECT * FROM lexeme WHERE cnt>0
*5451 lexemes
SELECT distinct lemma FROM gnt WHERE gntnum in (SELECT gntnum FROM marker_xref)
*124 marker lexemes
WAIT WINDOW 124/54.51
*2.27%

SELECT a.marker,COUNT(*),ROUND(COUNT(*)/183.3,0) as pct FROM marker_xref a,gnt b WHERE a.gntnum=b.gntnum AND b.periodcmpl=''P'' GROUP BY a.marker INTO CURSOR marker_distrib
*35% of markers are articles.
SELECT h.gntnum FROM hierpair h,gnt a,marker_xref m WHERE a.gntnum=m.gntnum AND h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND strucrn<6 GROUP BY h.gntnum HAVING COUNT(distinct a.gntnum)>3
SELECT * FROM gnt WHERE class=''A''
*19874 articles
SELECT b.* FROM gnt a,gnt b,lexeme l WHERE a.gntnum+1=b.gntnum AND a.class=''A'' AND b.lemma=l.lemma AND l.postpos=''P''
*946 articles are followed by postpositives
WAIT WINDOW 946/198.74
*5%

SELECT b.lemma,COUNT(*) FROM gnt a,gnt b,lexeme l WHERE a.gntnum+1=b.gntnum AND a.class=''A'' AND b.lemma=l.lemma AND l.postpos=''P'' GROUP BY b.lemma

SELECT a.gntnum2,a.* FROM temp1 a,temp1 b,temp1 c, temp1 d, temp1 e WHERE a.senp=b.senp AND a.gntnum2+1=b.gntnum2 AND b.gntnum2+1=c.gntnum2 AND c.gntnum2+1=d.gntnum2 AND d.gntnum2+1=e.gntnum2
*4



A. Two Definitions of Forerunner.
Since markers tend to come first or second in the phrases they mark, the first question is what words may exceptionally precede the marker in its phrase? Markes and forerunners are syntactical, not merely lexical, and only exist in the context of syntactical, hierarchal phrases. There are two kinds of forerunners, strict and inclusive. The strict forerunner is a word in the phrase that precedes the marker. However, not all phrases are continuous segments the way independent clauses are continuous. 6.5% of multi-word phrases are interrupted by words from other phrases; they are often interrupted by postpositives markers. 

So the inclusive definition of a forerunner is a word from the first word of the marker phrase up to but not including the marker itself. Some of the inclusive forerunners are in the phrase and some are interruptions. Consider Matthew 1:18 TOU DE IJSOU CHRISTOU J GENESIS OUTWS JN starting with two markers TOU and DE but also containing the marker J. The matrix heads of TOU, DE, J are IJSOU, GENESIS, JN respectively. So TOU has no forerunner and TOU is the only forerunner of DE in the clause.   TOU DE IJSOU CHRISTOU are all the inclusive forerunners of J in the GENESIS phrase, putting J in position 6 in the block. However, only  TOU IJSOU CHRISTOU are the strict forerunners of J because DE is not in the phrase, putting J in position 5 of the phrase; DE is an interruption from a larger,  more inclusive phrase, the VP JN. Although some phrases have two markers, the usual reason for two markers in a row is that they mark two different phrases. The phrases may be one inside the other or consecutive.

Even though markers come "first" or "second" in their phrase, they may also be last if the phrase is short enough. Consider Acts 26:2 MALISTA GNWSTJN ONTA SE PANTWN TWN KATA IOUDAIOUS EQNWN TE KAI JTJMATSN "especially since you are an expert in all the issues concerning both the Jews themselves and their controvercies." The genitive phrase headed by EQNWN is PANTWN TWN KATA IOUDAIOUS EQNWN TE, ending in the postpositive coordinating marker TE in position 6. 

Note that TE KAI are consecutive conjunctive markers and TE comes before KAI, but TE is neither a strict nor an inclusive forerunner of KAI. SE is also a postpositive marker that comes before KATA, a prepositional marker, but is also not a forerunner. They are not forerunners because they precede the first word of the phrase. Understanding of markers and forerunners does not come from observing mere sequences of words. Identifying markers and forerunners depends on identifying syntactical phrases. Although marker has a lexical basis, it is a syntactical category, not strictly a lexical one. Although there are only 124 lexemes that may be markers, not every instance of the potential markers is an actual marker. Not all articles are markers. Most prepositions are markers of PP, but in 2 Corinthians 11:23, EGW UPER "I moreso" the potential marker UPER is not an actual marker because it is terminal and lacks a PP to mark.




SELECT s.strucsiz,h.gntnum as hgntnum,a.* FROM hierpair h,strucstats s,gnt a WHERE s.gntnum2=h.gntnum2 AND h.strucrn=s.strucsiz AND a.gntnum=h.subgntnum AND h.relrank>0 AND a.gntnum in (SELECT gntnum FROM marker_xref) INTO CURSOR marker_last

SELECT marker,s.strucsiz,h.gntnum as hgntnum,a.* FROM hierpair h,strucstats s,gnt a,marker_xref m WHERE s.gntnum2=h.gntnum2 AND h.strucrn=s.strucsiz AND a.gntnum=h.subgntnum AND h.relrank>0 AND a.gntnum=m.gntnum INTO CURSOR marker_last2



SELECT gntnum FROM strucbloc GROUP BY gntnum
*44154
SELECT gntnum FROM strucbloc GROUP BY gntnum HAVING COUNT(*)>1
*20893
SELECT * FROM strucbloc
SELECT gntnum FROM strucbloc GROUP BY gntnum HAVING MAX(sctr)>1
*1366
WAIT WINDOW 1366/208.93
*6.54




B. The articular grammatical relations (reports)
There are 6389 articular articles in the sentence-completed part of GNT, all attributive to a substantival head (acfpair=Js, grel=A) and all preceding the head. Besides the articular articles, there are also 109 substantival articles in the completed sentences that serve as subjects, direct objects, etc., and even an adverbial article. (see sections I, J below)

SELECT * FROM gnt WHERE class=''A'' AND dfunc=''Js'' AND periodcmpl=''P''
*6397
SELECT * FROM gnt WHERE class=''A'' AND dfunc<>''Js'' AND periodcmpl=''P''
110
SELECT H.* FROM hierpair h,gnt a WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js''
SELECT dfunc,count (*) FROM gnt WHERE periodcmpl=''P'' AND class=''A'' AND acfpair<>''Js'' GROUP BY dfunc
*109,1
SELECT dfunc,grel,count (*) FROM gnt WHERE periodcmpl=''P'' AND class=''A'' AND acfpair<>''Js'' GROUP BY dfunc,grel

The distribution of the 6 articular reports is:
A 		article to declensional head 								90%
ART2	second position article 									5%
ART	substantivizing article to nonverbal,nondeclensional 	2%
ARTI	infinitival article 											2%
AC		clausal article 												0%
AQ		quote article on articular discourse fragment			0%

SELECT a.report,COUNT(*),ROUND(COUNT(*)/63.82,0) as pct FROM hierpair h,gnt a WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' GROUP BY a.report

C. Article accordance.
95% of articles have declensional heads (class: noun, adjective, pronoun, participle).

SELECT a.* FROM gnt a LEFT OUTER JOIN gnt h ON a.hdptr=h.gntnum WHERE a.class=''A'' AND a.acfpair=''Js'' AND a.periodcmpl=''P''
*6397
SELECT a.* FROM gnt a LEFT OUTER JOIN gnt h ON a.hdptr=h.gntnum AND h.case>'' '' WHERE a.class=''A'' AND a.acfpair=''Js'' AND a.periodcmpl=''P'' AND NOT ISNULL(h.case)
*6045
WAIT WINDOW 6045/6397
*94%

All but 5 (less than 0.1%) of the articles with declensional heads are fully concordant on case, number, gender. The 5 exceptions are interesting. EGGUS and MAKRAN are used as fossilized prepositions or adverbs that are then substantivalized. JMAS lacks gender. MIKRON in John16:18 is quoted in the original case and gender. Finally in RM11: 4, St. Paul mocks Baal as a woman by giving him the femine article. This is, of course, unbelievably sexist, biggoted, misogynist,  non-multicultural, intolerant, patriarchal, discriminatory, racist, supremacist, hateful, offensive and insensative of Paul and disrespectful of other religions. No wonder they wanted to kill him.The translators generaly pass over this indiscression in embarrassed silence, not wanting to bring the Bible into ill repute with the upper class cultural Marxist world, which might want to stamp out Christianity even faster than it already does, if possible.

In the other 5% of the articular phrases where the head is not declined, the article supplies the case of the function (grammatical relation) that the article identifies the gender and number that the head needs. All substantival and adjectival grammatical relations (reports) have a specific case, which can be seen with the report.

SELECT a.* FROM gnt a LEFT OUTER JOIN gnt h ON a.hdptr=h.gntnum AND h.case>'' '' WHERE a.class=''A'' AND a.acfpair=''Js'' AND a.periodcmpl=''P'' AND NOT ISNULL(h.case) into cursor temp1
6045
SELECT a.* FROM gnt a LEFT OUTER JOIN gnt h ON a.hdptr=h.gntnum AND h.case>'' '' AND a.case=h.case AND a.numb=h.numb AND a.gend=h.gend WHERE a.class=''A'' AND a.acfpair=''Js'' AND a.periodcmpl=''P'' AND NOT ISNULL(h.case) into cursor temp2
*6040
SELECT a.* FROM gnt a LEFT OUTER JOIN gnt h ON a.hdptr=h.gntnum AND h.case>'' '' AND a.case=h.case AND a.numb=h.numb AND a.gend=h.gend WHERE a.class=''A'' AND a.acfpair=''Js'' AND a.periodcmpl=''P'' AND ISNULL(h.case)
*356
SELECT * FROM temp1 WHERE NOT gntnum in (SELECT gntnum FROM temp2)
*5

 
D. Type of structure marked (substantivized) by the article
Articles are matrix markers; they mark their matrix, i.e. the structure of their head and tend to come first in the matrix.
This contrasts, for example, with prepositions, which mark their own PP, or with relative or relative interrogative pronouns, which mark the relative or interrogative clauses. Postpositives are like articles in marking the matrix, but different in never coming first.

E. Head
The matrixes (head structures) are articular structures, which may be substantival (92%) or adverbial (3%) but not adjectival except for second posiiton attributives (ART2 5%). The heads are 76% nouns, 10% participles, 9% adjectives, 3% prepositions, 2% infinitives, 1% pronouns, although all classes except articles and conjunctions are substantivized by articles occasionally. 


SELECT dfunc,COUNT(*),ROUND(COUNT(*)/63.82,0) as pct FROM gnt WHERE periodcmpl=''P'' AND gntnum in (SELECT hdptr FROM gnt where class=''A'' AND acfpair=''Js'') GROUP BY dfunc
SELECT hclass,COUNT(*),ROUND(COUNT(*)/63.82,0) as pct FROM gnt WHERE periodcmpl=''P'' AND class=''A'' AND acfpair=''Js'' GROUP BY hclass



F. Forerunner position and composiition
The normal position of the article in its matrix is first (89%). 11% of articles have forerunners (proleptic words in the matrix that precede the article). This normal first position and low forerunner rate differs starkly from postpositives, which have normal position 2 and a 100% forerunner rate.
 
SELECT COUNT(*),ROUND(COUNT(*)/63.82,0) as pct,SUM(IIF(h.strucrn>1,1,0))as forerun FROM hierpair h,gnt a WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js''
*6086 completed articular articles
SELECT COUNT(*),ROUND(COUNT(*)/63.82,0) as pct,SUM(IIF(h.strucrn>1,1,0))as forerun FROM hierpair h,gnt a WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1
*681 with forerunners (11%)

Of those articular markers that have forerunners (in the head phrase before the article), 92% have 1 forerunner, 7% have 2, and 1% have 3, no more.

SELECT h.strucrn-1,COUNT(*),ROUND(COUNT(*)/6.81,0) as pct FROM hierpair h,gnt a WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 GROUP BY h.strucrn into cursor percent_of_forerunners_by_number
SELECT i.strucrn,f.dfunc,COUNT(*),MIN(f.gntnum),MAX(f.gntnum),ROUND(COUNT(*)/7.43,0) as pct FROM hierpair h,gnt a,hierpair i,gnt f WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 AND i.gntnum=h.gntnum AND i.strucrn<h.strucrn AND i.subgntnum=f.gntnum GROUP BY i.strucrn,f.dfunc into cursor distribution_of_forerunners_by_position


SELECT h.strucrn-1,COUNT(*),ROUND(COUNT(*)/6.81,0) as pct FROM hierpair h,gnt a WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 GROUP BY h.strucrn into cursor distribution_of_articular_forerunner_positions
*1 92%, 2 7%, 3 1%


The general picture of forerunners to the article is confined mostly to other markers, predicate position attributives or genitives. 63% of forerunners to articles are themselves other markers. 45% of these 748 forerunners are non-postpositive coordinating conjunction markers like KAI (in position 1), which generally precede the article marker in the marker pecking order to be first. 27% are predicate position attributives, especially PAS. 18% are adverbial conjunctions like KAI meaning also, which are largely markers that come before the article. 11% are leading substantivals (mostly genitives) before the article.  

SELECT f.* FROM hierpair h,gnt a,hierpair i,gnt f WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 AND i.gntnum=h.gntnum AND i.strucrn<h.strucrn AND i.subgntnum=f.gntnum i
*748 forerunners

SELECT f.dfunc,COUNT(*),ROUND(COUNT(*)/7.43,0) as pct FROM hierpair h,gnt a,hierpair i,gnt f WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 AND i.gntnum=h.gntnum AND i.strucrn<h.strucrn AND i.subgntnum=f.gntnum GROUP BY f.dfunc
*45,27,18,11%


SELECT f.* FROM hierpair h,gnt a,hierpair i,gnt f WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 AND i.gntnum=h.gntnum AND i.strucrn<h.strucrn AND i.subgntnum=f.gntnum AND f.gntnum in (SELECT gntnum FROM marker_xref)
*449 of the 748 forerunners are themselves also markers
WAIT WINDOW 449/7.48
*60% of forerunners are markers.

Students are often taught that the Greek word order is flexible. For example the article appears both immediately before and after KAI in the GNT. And this is true for the open classes (nouns, verbs, adjectives and to some extent adverbs) which contain most of the vocabulary. However, students are seldom taught the subtile inflexibilities of Greek word order that occur with the closed classes (article, pronouns, prepositions, particles, interjections, conjunctions). KAI-O occurs 1571 times in the coded part of the GNT, but O-KAI only occurs 10 times consecutively. So at first it seems like a flexibility with a strong preference for conjunction before article. However, on closer inspection we see that all O-KAI order occurs only in second position attributive participles or articular infinitives or quote articles to a finite verb. It never occurs on the ordinary articular phrase. 

In second position attributive participles and the infinitive KAI modifies the verb as ALSO. The only other case is 1Peter 5:2, the appositive O KAI TJS MELLOUSJS APOKALUPTESQAI DOXIS KOINWNOS "a partaker also of the glory that is also about to be revealed. Here KAI modifies DOXJS before its article TJS, not KOINWNOS after its article O, even though it appears immediately after O. The explanation is the DOXIS phrase (first position genitive) within the KOINWNOS phrase. So the rule that adverbial KAI never precedes its article on the same phrase remains absolute. Understanding of the pattern comes when we look at the sequence of forerunners in the phrase rather than mere non-syntactical sequences of marker lexemes.




These three types of articles (report=AC, ART2, ARTI) have rigidly controled forerunners. They must be conjunctive (dfunc=C) or the conjunctive sequence OU MONON ALLA KAI.

The quote article must always come first. And the other two differentiate between the adverbial KAI (after) and the conjunctive KAI (before). So it turns out after careful examination, surprisingly, that the order of KAI and the article, both markers, is rigidly dedermined with no flexibility. The sample size is so large that the claim that this is an absolute rule for KAI-article order probably cannot be challenged as a random error of small sample size.


SELECT a.* FROM gnt a,gnt b WHERE a.grel=''A '' AND a.hdptr=b.gntnum AND (a.report=''AC   '' OR a.report=''ARTI'' OR a.report=''ART2  '' AND b.class=''p'') AND a.periodcmpl=''P''

SELECT a.* FROM gnt a,gnt b WHERE a.gntnum2+1=b.gntnum2 AND b.lemma=''O '' AND a.lemma=''KAI ''  INTO CURSOR temp2
*1571
SELECT a.* FROM gnt a,gnt b WHERE a.gntnum2+1=b.gntnum2 AND a.lemma=''O '' AND b.lemma=''KAI ''  INTO CURSOR temp2
*10

It is instructive to see OS KAI (which occurs 50 times), which often looks like the article O-KAI, and is also a pair of markers. Trailing KAI is always adverbial (EVEN/ALSO) or BOTH. KAI-OS occurs 75 times in that order; leading KAI is always coordinating (AND). There is no confusion. The order, syntax and semantics are precise, not flexible.

SELECT a.dfunc,COUNT(*),MIN(b.gntnum),MIN(b.report) FROM gnt a,gnt b WHERE a.gntnum2+1=b.gntnum2 AND b.lemma=''OS '' AND a.lemma=''KAI ''  GROUP BY a.dfunc INTO CURSOR temp2
*50 leading KAI before OS is always coordinating
SELECT b.dfunc,COUNT(*),MIN(b.gntnum),MIN(b.report) FROM gnt a,gnt b WHERE a.gntnum2+1=b.gntnum2 AND a.lemma=''OS '' AND b.lemma=''KAI ''  GROUP BY b.dfunc INTO CURSOR temp2
*74 trailing KAI after OS is always adverbial (or BOTH)

Note that even though KAI and DE are conjunctive markers, KAI precedes the article (KAI TOUS) while DE often follows it  (TOUS DE). This is because DE has two marker natures, conjunctive and postpositive, and the postpositive nature trumps the conjunctive nature.


Forerunners are never heads of the article.   97% of forerunners are siblings of the article, but 24 are dependents of another forerunner:
SELECT f.* FROM hierpair h,gnt a,hierpair i,gnt f WHERE h.subgntnum=a.gntnum AND h.gntnum=a.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND h.strucrn>1 AND i.gntnum=h.gntnum AND i.strucrn<h.strucrn AND i.subgntnum=f.gntnum AND f.hdptr<>a.hdptr

Substantival and adjectival forerunners (genitive and predicate position attributive) never both occur on the same articular phrase. The instances 2 or 3 forerunners generally involve conjunctive or adverbial forerunners. There is only one instance where 2 predicate position attributives modify the same articular head ( APANTES OUTOI OI LALUNTES in AC 2: 7).

 SELECT d.gntnum FROM gnt a,gnt b, gnt d WHERE d.gntnum=a.hdptr AND d.gntnum=b.hdptr AND a.class=''A'' AND a.acfpair=''Js'' AND a.gntnum2<d.gntnum2 AND b.dfunc$''JS'' AND b.class<>''A'' AND b.gntnum2<a.gntnum2 GROUP BY d.gntnum HAVING COUNT(*)>1
SELECT gnt
BROWSE LAST FOR gntnum= 74505 OR hdptr= 74505


G. words intervening between article and its head
88% of articles immediately precede the head, but up to 7 words may intervene between the article and its noun head, or up to 12 words between the article and its participle head. 

SELECT s.gntnum2-s.subgntnum2-1 as dist1,a.gntnum,a.hdptr,a.hclass,s.* FROM gnt a ;
	INNER JOIN strucbloc s ON a.gntnum=s.subgntnum AND a.hdptr=s.gntnum ;
	WHERE a.class=''A'' AND a.acfpair=''Js'' INTO CURSOR temp1
*6389
SELECT dist1,COUNT(*),ROUND(COUNT(*)/63.89,0) as ptc,MIN(hclass),MAX(hclass) FROM temp1 GROUP BY dist1
SELECT dist1,hclass,COUNT(*),ROUND(COUNT(*)/63.89,0) as ptc FROM temp1 GROUP BY hclass,dist1

H. Interruptions between article and head
203 (3%) of the 6389 of the articular phrases are interrupted between the article and the head, often by postpositive DE, GAR, OUN.
18% of the intervening words are markers.

SELECT sctrtyp,COUNT(*) FROM temp1 GROUP BY sctrtyp
*203 of the 6389 sectors are detachments (interrupted)
SELECT h.subgntnum2-s.subgntnum2,i.* FROM strucbloc s INNER JOIN gnt a on a.gntnum=s.subgntnum AND a.hdptr=s.gntnum INNER JOIN strucbloc h ON a.hdptr=h.gntnum AND h.gntnum=h.subgntnum INNER JOIN strucbloc i ON a.hdptr=i.gntnum AND i.subgntnum2>a.gntnum2 AND h.subgntnum2>i.subgntnum2 WHERE a.class=''A'' AND a.acfpair=''Js'' INTO CURSOR temp23
*1144
SELECT sctrtyp,COUNT(*) FROM temp23 GROUP BY sctrtyp

I. The O-DE construction
The article-DE/MEN construction occurs 764 times in the GNT. It is similar to the OS-DE construction which occurs 78 times which often looks about the same and often has the same dual funciton. Of the 720 coded O-DE/MEN constructoins, 77% are articular and 23% are substantival, although they look the same at first in isolation from their context. Most of the 168 substantival articles in this construction are nominative subjects of personal, but a few are accusative DOs. Sometimes O DE simply means HE, but often it is used to mean THIS ONE as contrasted by the MEN contrastant. The conjunctions are usually conjunctive but occasionally adverbial.

*In 11 instances of the 168 substantival O MEN the phrase headed by O. In 100 they are siblings. In 57 the O phrase and the MEN/DE phrase differ. Even though they are adjacent and in the same construction, usually are not a phrase. Only one of these 168 substantival articles other than the 11 O-MEN have dependents. This substantival article is mostly terminal,  and terminal words cannot be markers of their terminal phrase.
 

*



SELECT a.word,a.report,a.hdptr,b.* FROM gnt a,gnt b WHERE a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum
*764

SELECT a.word,a.report,a.hdptr,b.* FROM gnt a,gnt b WHERE a.lemma=''OS '' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum
*78
SELECT a.lemma,a.dfunc,COUNT(*),round(COUNT(*)/7.2,0) as pct FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum GROUP BY a.lemma,a.dfunc
*77%, 23%, 552, 168
SELECT a.lemma,a.dfunc,COUNT(*),round(COUNT(*)/7.2,0) as pct FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum GROUP BY a.lemma,a.dfunc

SELECT  a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum AND a.dfunc=''S''
*168
SELECT  a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum AND a.dfunc=''S'' AND a.gntnum=b.hdptr
*11
SELECT  a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum AND a.dfunc=''S'' AND a.hdptr=b.hdptr
*100
SELECT  a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum AND a.dfunc=''S'' AND a.hdptr<>b.hdptr AND a.gntnum<>b.hdptr
*57

SELECT a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum
*720
SELECT a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum AND a.gntnum=b.hdptr
*10 OI MEN
SELECT b.lemma,b.report, a.* FROM gnt a,gnt b WHERE a.dfunc>'' '' AND a.class=''A'' AND LEFT(b.lemma,4)$''DE  ,MEN '' AND a.gntnum+1=b.gntnum AND a.hdptr=b.hdptr
*110

J. The TA-TOU construction.
SELECT a.gntnum2<b.gntnum2 as first,b.lemma as slemma,b.dfunc as sdfunc,b.class as sclass,b.grel as sgrel,a.* FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.class=''A'' AND a.dfunc=''S'' INTO CURSOR substantival_article_syntagma
*105
SELECT first,sclass,sdfunc,COUNT(*),MIN(slemma),max(slemma),COUNT(distinct slemma) FROM substantival_article_syntagma GROUP BY first,sclass,sdfunc

SELECT a.gntnum2<b.gntnum2 as first,b.* FROM gnt a,gnt b  WHERE a.gntnum=b.hdptr AND a.class=''A'' AND a.dfunc=''S'' INTO CURSOR substantival_article_syntagma2
*105

SELECT dfunc,grel,COUNT(*) FROM substantival_article_syntagma2 GROUP BY dfunc,grel

SELECT distinct gntnum FROM substantival_article_syntagma
*90 (11 of these substantival article syntagmas are the O-MEN
SELECT distinct gntnum FROM substantival_article_syntagma WHERE sgrel=''GEN'' into cursor TATOU
*79 are real TATOU article phrases.
SELECT * FROM substantival_article_syntagma WHERE sgrel=''GEN'' into cursor TATOU2
*79
SELECT * FROM substantival_article_syntagma2 WHERE grel=''GEN'' into cursor TATOU3
*79
SELECT distinct hdptr FROM substantival_article_syntagma2 WHERE grel=''GEN'' into cursor TATOU4
*79
SELECT * FROM substantival_article_syntagma2 WHERE grel=''GEN'' AND periodcmpl=''P'' into cursor TATOU5
*54 of them are in completed sentences
');

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'C', N'conjunctive                                                                     ', 4452, 25, 2, N'Phrases never have 3 conjunctions. The only time a phrase may have two conjunctions is if one is coordinating (or BOTH) and the other is a main conjunction or subordinator, in that order.
SELECT hdptr,MIN(gntnum),MAX(gntnum),MIN(grel+report),MAX(grel+report) FROM gnt WHERE dfunc=''C'' and hdptr>0 GROUP BY hdptr
5679
SELECT hdptr,MIN(gntnum),MAX(gntnum),MIN(grel+report),MAX(grel+report) FROM gnt WHERE dfunc=''C''  and hdptr>0 GROUP BY hdptr HAVING COUNT(*)>1
38, 0.67% have two conjunctions (less than 1%)

SELECT hdptr,MIN(gntnum),MAX(gntnum),MIN(grel+report),MAX(grel+report) FROM gnt WHERE (dfunc=''C'' OR dfunc=''B'' AND class=''C'') and hdptr>0 GROUP BY hdptr


run temp276 to produce tempdbf1
SELECT a.* FROM gnt a INNER JOIN tempdbf1 b ON a.gntnum=b.gntnum and b.marker2=''C'' AND b.blocpos>5;
	LEFT OUTER JOIN strucbloc s ON b.mgntnum=s.gntnum AND s.sctrtyp$''pg'' WHERE ISNULL(s.sctrtyp)
This shows 4 conjunctive markers that are buried deep in the uninterrupted matrix (the marker phrase).
 Three of them have phrase2=RESUM, which indicates an oblique pendant.
 One of them is on OUTE with report=BOTH, which is operating as a negative BOTH,
 and the same matrix already has an MCONJ marker. Question: is BOTH always a legit marker?
 ');

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'6', N'interrogative conjunctive IC                                                    ', 28, NULL, 3, NULL);

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'B', N'adverbial conjunction                                                           ', 454, 3, 4, N'Compare adverbial conjunction markers with coordinating adverbials in intimlev
SELECT class,lemma,dfunc,grel,marker,COUNT(*) FROM gnt WHERE marker$''B5'' GROUP BY class,lemma,dfunc,grel,marker INTO CURSOR advconj
');

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'5', N'interrogative adverbial IB                                                      ', 11, 0, 5, NULL);

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'P', N'preposition with OP                                                             ', 4217, 22, 6, N'run temp276.prg to get tempdbf1

SELECT  b.blocpos,a.* FROM gnt a INNER JOIN tempdbf1 b ON a.gntnum=b.gntnum and b.marker2=''B'' AND b.blocpos>5;
	LEFT OUTER JOIN strucbloc s ON b.mgntnum=s.gntnum AND s.sctrtyp$''pg'' WHERE ISNULL(s.sctrtyp)
*this show 18 uninterrupted matricies (marker phrases) of adverbial conjunctions that come from position  6-21 in the phrase.
This is a weak marker. 10% failure rate. There are 150 phrases with the adverbial conjunctive in positions 1-5.

');

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'2', N'postpositive                                                                    ', 77, NULL, 7, NULL);

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'4', N'postpositive conjunctive 2C                                                     ', 1416, 8, 8, NULL);

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'3', N'postpositive adverbial 2B                                                       ', 5, NULL, 9, NULL);

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'R', N'relative pronoun                                                                ', 582, 3, 10, NULL);

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'I', N'interrogative                                                                   ', 330, 2, 11, N'
SELECT * FROM gnt WHERE periodcmpl=''P'' AND interrog=''I''
*361 interrogatives in completed sentences
SELECT mgntnum FROM imarkerxr GROUP BY mgntnum HAVING COUNT(*)>1
*each interrogative has at most exactly one main clause/ifrag with clauftyp=q/r/x.

SELECT periodcmpl,* FROM gnt WHERE interrog=''I'' AND periodcmpl=''P'' AND gntnum in (SELECT gntnum FROM marker_xref)
SELECT fragment,periodcmpl,* FROM gnt WHERE interrog=''I'' AND periodcmpl=''P'' AND gntnum in (SELECT gntnum FROM marker_xref WHERE marker=''I'')
*359
SELECT fragment,periodcmpl,* FROM gnt WHERE interrog=''I'' AND periodcmpl=''P'' AND NOT gntnum in (SELECT gntnum FROM marker_xref where marker=''I'')
*all completed interrogative words (gnt.interrog=I) are in marker_xref where marker=I except the two with gnt.fragment=I
*2 ifrag not in marker_xref

SELECT b.*,a.qstructyp,a.qderivmeth FROM qmarkimarker a,imarkerxr b,gnt g WHERE a.mgntnum=b.mgntnum AND b.imarker=g.gntnum AND b.mgntnum=g.mcptr
*271

SELECT a.* FROM gnt a LEFT OUTER JOIN imarkerxr i ON gntnum=i.imarker WHERE a.interrog=''I'' AND a.report<>''QCONJ'' AND a.rptr=0 AND NOT (a.periodcmpl=''P'' AND NOT ISNULL(i.imarker)) AND a.periodcmpl<>'' ''
1 POSw MALON gntnum=131321 
Kinds of gnt.interrog according to marker phrase.
1. report=QCONJ		marker phrase=phrase (HDPTR, but this always=MCPTR)
2. rptr>0				marker phrase=interrogative relative clause (MCPTR=rptr)
3. imarkerxr.gnt		interrogative pronoun in an interrogative (MCPTR)
4. marker=I 			and not imarkerxr but periodcompl (1 case elliptical exclammatory clause POSSw MALON) (can also use MCPTR)
3. periodcmpl='' ''		unknown, could be MCPTR
4. gntnum=imarker


*note that a number of times mcptr <> hdptr and even mcptr<>mvptr
SELECT gnt
BROWSE LAST FOR class<>''f'' AND mcptr>0 AND gntnum=mcptr
BROWSE LAST FOR mcptr>0 AND gntnum=mcptr

*two case where interrog=I and not QCONJ and not rptr and mcptr>0 but gntnum-mcptr is not in imarkerxr
SELECT a.fragment,a.hdptr,a.mcptr,a.periodcmpl,a.* FROM gnt a WHERE a.interrog=''I'' AND a.report<>''QCONJ'' AND a.rptr=0 AND a.mcptr>0 AND NOT exist (SELECT i.imarker FROM imarkerxr i WHERE a.gntnum=i.imarker AND a.mcptr=i.mgntnum)
MT19:18 POIAS 12778 a discourse fragment=D does not mark its discourse control verb LEGEI which is not interrogative: therefore it is not a marker
PM 0:16 POSw 131323 MALON is used eliptically and its matrix clause is not interrogative: therefore it is not a marker.
The first interrogative word above is in imarkerxr but with itself as its mgntnum while its mcptr is LEGEI.
While it might be possible to consider the discourse fragment as marking itself rather than its matrix clause,
	the discourse fragment itself is terminal and a termanal phrase cannot be a marker.
Therefore POIAS is exceptional and should be removed from both imarkerxr and marker_xref.
But is that really true? If a terminal discourse phrase, fragment or not, is interrogative (there are 4 such), should it not have mgntnum in markimarker?
SELECT m.*,a.* FROM gnt a,qmarkimarker m WHERE a.gntnum=m.mgntnum AND depcnt=0
SELECT * FROM gnt WHERE mclauftyp$''qrx'' AND depcnt=0 AND report>'' ''
SELECT x.mgntnum,a.interrog,m.*,a.* FROM gnt a INNER JOIN qmarkimarker m on a.gntnum=m.mgntnum LEFT OUTER JOIN imarkerxr x ON a.gntnum=x.imarker where depcnt=0
Clearly these four terminal structures are all interrogative with mclauftyp=qr
And clearly POIAS is its own marker (I.e. marks itself, the head of its own terminal phrase,
	although the "markers" of the other three are question marks, not marker words.
SELECT * FROM gnt WHERE interrog=''I'' AND periodcmpl=''P'' AND hdptr=0

*here are two nonterminal anomalies, discourse iphrags (fragment=I) where the interrogative phrase marks itself (just like a preposition and like POIAS)
SELECT interrog,dfunc,fragment,class,depcnt,eqptr,* FROM gnt WHERE class$''CBPFAoO'' AND periodcmpl=''P'' AND hdptr=0 INTO CURSOR temp1
SELECT * FROM temp1 WHERE NOT gntnum in (SELECT gntnum FROM marker_xref)
in fact, here are 11 independent markers that are not in marker_xref! (the 2 interrogative and 9 prepositions; there are no class=M)
	which all mark themselves (like all prepositions)
SELECT interrog,dfunc,fragment,class,depcnt,eqptr,* FROM gnt WHERE class$''CBPFAoO'' AND periodcmpl=''P'' AND hdptr=0 INTO CURSOR temp1
SELECT * FROM temp1 WHERE NOT gntnum in (SELECT gntnum FROM marker_xref)


So clearly POIAS involves two major violations:
	1. A marker marks a terminal word (POIAS)
	2. An interrogative marker marks itself (it is a phrase marker), not its matrix head, which exists but is not even an interrogative phrase.
Conclusion four changes to make:
	1. need to change the definition of a marker to include this one terminal marker phrase (unlike any other marker phrase) which marks itself (like a preposition)
	2. need to include 3 independent interrogative phrases in marker_xref
	3. need to have two kinds of interrogative markers, in marker_xref marking itself (phrase marker, 3 members) and I marking its matrix.
	4. need to include independent PP in marker_xref.
	5. need to exclude POSw MALLON from marker_xref
	

is not even in imarkerxr because there is no corresponding mclauftyp=qrx and its matrix clause is not qrx.


the second is in imarker but mgntnum points to itself, not to its matrix clause.
 They both need to be removed from marker_xref, and the second one needs to be removed from imarker_xref because it is not an interrogative marker.
 
 
 *two ifrag cases that do not appear in ');

INSERT INTO [marker] ([MARKER], [DESCR], [CNT], [PCT], [ROWORD], [COMMENT]) VALUES (N'i', N'isolated interrogative fragment                                                 ', 4, NULL, 12, NULL);

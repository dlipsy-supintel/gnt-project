INSERT INTO [cat] ([LXCAT], [FCAT], [LXCATNAME], [FCATNAME], [CATTYP], [INFLECTED], [IHFUNC], [DFUNC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'S', N'S', N'substantive   ', N'substantival  ', N'standard    ', N'I', N's', N'S', 3, NULL, 39741, 29);

INSERT INTO [cat] ([LXCAT], [FCAT], [LXCATNAME], [FCATNAME], [CATTYP], [INFLECTED], [IHFUNC], [DFUNC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'J', N'J', N'adjective     ', N'adjectival    ', N'standard    ', N'I', N'j', N'J', 4, NULL, 33845, 24);

INSERT INTO [cat] ([LXCAT], [FCAT], [LXCATNAME], [FCATNAME], [CATTYP], [INFLECTED], [IHFUNC], [DFUNC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'V', N'V', N'verb          ', N'verbal        ', N'organizer   ', N'I', N'V', N' ', 1, NULL, 28920, 21);

INSERT INTO [cat] ([LXCAT], [FCAT], [LXCATNAME], [FCATNAME], [CATTYP], [INFLECTED], [IHFUNC], [DFUNC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'P', N'P', N'preposition   ', N'prepositional ', N'organizer   ', N'U', N'P', N' ', 2, NULL, 10986, 8);

INSERT INTO [cat] ([LXCAT], [FCAT], [LXCATNAME], [FCATNAME], [CATTYP], [INFLECTED], [IHFUNC], [DFUNC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'B', N'B', N'adverb        ', N'adverbial     ', N'standard    ', N'U', N'b', N'B', 5, N'Overview of dependent adverbial categories by lexical category (class)

Class				% of adverbial has this class		% of this class is adverbial
Uninflected		(69%)								
	preposition	40%							85%
	particles		13%(mostly negatives)		95%
	adverb			10%							85%
	conjunction	5% (mostly KAI=also)			8%
	interjections	1%								90%
Declensional		(17%)	
	participial		10% (mostly circumstantial)	43%
	noun			4%								4%
	adjective		2%								6%
	pronoun		1% (mostly relative OS/TI)	6%
Conjugational		(14%)					
	clause			12%							36%
	infinitive		2%								21%

How to read the two % columns of the table: "40% of adverbials are prepositions by lexical category (class) and 85% of prepositions are adverbial."
Prepositions, negatives and adverbs are mostly adverbial. Verbs are frequently adverbial. nouns, adjectives, pronouns and conjunctions are occasionally adverbial.
This table shows the lexical composition of words and their structures with adverbial dependent functions. It also shows the degree to which those lexical categories are used adverbially.

	
SELECT count(*),ROUND(count(*)/78,0) as ptc FROM gnt WHERE dfunc$''B'' AND periodcmpl=1
*7801 adverbial words/structures in completed sentences	

*first column of percent	
SELECT lxcat,class,count(*),ROUND(count(*)/78,0) as ptc FROM gnt WHERE dfunc$''B'' AND periodcmpl=1 '' GROUP BY lxcat,class INTO CURSOR adverbial_by_class

*second column of percent
SELECT lxcat,class,count(*),sum(IIF(dfunc=''B'',1,0)) as adv,ROUND(sum(IIF(dfunc=''B'',1,0))/78,0) as ptc,ROUND(sum(IIF(dfunc=''B'',1,0))*100/count(*),0)  as ptcadv FROM gnt WHERE class>'' '' AND periodcmpl=1 AND dfunc$''SJBC'' GROUP BY lxcat,class


*breakdown factors for negatives
*dfunc
negative RBNEG
equative VT', 6674, 5);

INSERT INTO [cat] ([LXCAT], [FCAT], [LXCATNAME], [FCATNAME], [CATTYP], [INFLECTED], [IHFUNC], [DFUNC], [ROWORD], [COMMENT], [CNT], [PCT]) VALUES (N'C', N'C', N'conjunction   ', N'conjunctive   ', N'conjunctive ', N'U', N'c', N'C', 6, NULL, 18812, 14);

INSERT INTO [lxcat] ([LXCAT], [LXCATNAME], [PARSED], [OSC], [ROWORD], [COMMENT], [CNT], [PCT], [DEFDFUNC], [DHCFUNC], [CATSTRUC], [CATSTRUNAM]) VALUES (N'V', N'verb          ', N'I', N'O', 1, NULL, 28937, 21, N' ', N'V', N'VP    ', N'verb phrase           ');

INSERT INTO [lxcat] ([LXCAT], [LXCATNAME], [PARSED], [OSC], [ROWORD], [COMMENT], [CNT], [PCT], [DEFDFUNC], [DHCFUNC], [CATSTRUC], [CATSTRUNAM]) VALUES (N'P', N'preposition   ', N'U', N'O', 2, NULL, 10955, 8, N' ', N'P', N'PrepP ', N'preposition phrase    ');

INSERT INTO [lxcat] ([LXCAT], [LXCATNAME], [PARSED], [OSC], [ROWORD], [COMMENT], [CNT], [PCT], [DEFDFUNC], [DHCFUNC], [CATSTRUC], [CATSTRUNAM]) VALUES (N'S', N'substantive   ', N'I', N'S', 3, NULL, 39494, 28, N'S', N's', N'SbstvP', N'substantive phrase    ');

INSERT INTO [lxcat] ([LXCAT], [LXCATNAME], [PARSED], [OSC], [ROWORD], [COMMENT], [CNT], [PCT], [DEFDFUNC], [DHCFUNC], [CATSTRUC], [CATSTRUNAM]) VALUES (N'J', N'adjective     ', N'I', N'S', 4, NULL, 34091, 25, N'J', N'j', N'AdjP  ', N'adjective phrase      ');

INSERT INTO [lxcat] ([LXCAT], [LXCATNAME], [PARSED], [OSC], [ROWORD], [COMMENT], [CNT], [PCT], [DEFDFUNC], [DHCFUNC], [CATSTRUC], [CATSTRUNAM]) VALUES (N'B', N'adverb        ', N'U', N'S', 5, N'Overview of dependent adverbial functions by lexical category (class)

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
equative VT', 6497, 5, N'B', N'b', N'AdvP  ', N'adverb phrase         ');

INSERT INTO [lxcat] ([LXCAT], [LXCATNAME], [PARSED], [OSC], [ROWORD], [COMMENT], [CNT], [PCT], [DEFDFUNC], [DHCFUNC], [CATSTRUC], [CATSTRUNAM]) VALUES (N'C', N'conjunction   ', N'U', N'C', 6, NULL, 19017, 14, N'C', N'c', N'ConjP ', N'conjunction phrase    ');

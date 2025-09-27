INSERT INTO [stdm] ([STDM], [DESCR], [COMMENT], [ROWORD]) VALUES (N'S', N'standard inflection for both mlexeme                                            ', NULL, 1);

INSERT INTO [stdm] ([STDM], [DESCR], [COMMENT], [ROWORD]) VALUES (N'R', N'regular contract inflection occurrence but not standard                         ', NULL, 2);

INSERT INTO [stdm] ([STDM], [DESCR], [COMMENT], [ROWORD]) VALUES (N'2', N'regular second inflection occurrence but not standard for lexeme/mlexeme        ', NULL, 3);

INSERT INTO [stdm] ([STDM], [DESCR], [COMMENT], [ROWORD]) VALUES (N'C', N'contextual variant inflection occurrence                                        ', NULL, 4);

INSERT INTO [stdm] ([STDM], [DESCR], [COMMENT], [ROWORD]) VALUES (N'I', N'irregular inflection occurrence                                                 ', N'Normally no irregularities are allowed to occur in the lemma parsing of the morphological lexeme (e.g. in MSN of the masculine noun). Irregularities in other parsing forms of the morphological lexeme may occur in other parsing categories, but if an irregularity appears to occur in the lemma parsing, then it is normally time to create a separate morphological or lexical lexeme. A stark preference is given to creating a new lexeme over an irregular form in the lemma parsing.
This prohibition against irregularities does not apply to contextual variants, which are common, or to regular forms of the contract verb as opposed to the artificial lemma form.

The prohibition against irregular forms in the lemma parsing is so strict that there are only 8 exceptions.
SELECT b.stdm,a.stdm,b.mword,a.* from parsedinfl a,parsedinfl b WHERE a.lemml=''L'' AND b.lemml='' '' AND a.pars7=b.pars7 AND a.mart=b.mart AND a.mlemma=b.mlemma AND a.mword<>b.mword AND NOT b.stdm$''CR''

SELECT n.descr,b.mword,b.nstreas,a.* from parsedinfl a,parsedinfl b,nstreas n WHERE b.nstreas=n.nstreas AND a.mlemma=b.mlemma AND a.pars7=b.pars7 AND a.mart=b.mart AND a.stdm=''S'' AND b.stdm=''I''


I  Four unparsed lexemes with 5 minor variant forms but the same meanings are not made into new lexemes
SELECT mword,stdm,class from parsedinfl WHERE mlemma+mart in (SELECT mlemma+mart FROM parsedinfl WHERE NOT stdm$''RC'' AND class$''PMBITC'' GROUP BY mlemma,mart HAVING count(*)>1) AND NOT stdm$''RC''
	1. ACRI-ACRIS
	2-3. ENEKEN-ENEKA-EINEKEN
	4. MECRI-MECRIS
	5. OUTWS-OUTW
	There is nothing special about these four semantic lexemes, and they could easily be made into separate morphological lexemes.
	Howewver there are no other morphological lexemes of any parsed classes.
	So it seems unnecessarily complex to create such a complexity
	for these four lexemes when the classificaiton could simply be irregular (i.e. not contextually predicted).
II. Two verbs
	1. OIMAI is a contraction of OIOMAI. It cannot serve as the regular lemma of any verb because there is no such ending.
		So it could not head a lexeme. So it is just irregular, not the lemma of a new lexeme.
		The only way to actually create a lexeme for OIMAI would be to create a new declension for one word, 
		which would be absurd because declensions only have meaning for sets of endings that are common to different lexemes.
	2. DIDW could conceivably serve as the head of a new lexeme. But no other candidate forms occur in the NT that could be part of such a lexeme.
		The iota-reduplication DID makes it a dead givaway as part of the present stem of DIDWMI.
		And the W makes it a dead givaway as first person singular, although the first guess would be subjunctive, not indicative.
III. The noun GOLGOQA has a NU occurrence with the accent and another one without accent
	which GNTGC considers an artificial editor introduced irregularity, not a real one,
	and hence combines the two forms into one lexeme with an irregular FSN form.
	At first it would appear that this was an editing error on the part of the NU editors except that they apparently attempt to make the absurd claim
	that they are following the authority of the ancient texts in this inconsistency
	and that those scribes made this distinction intentionally and correctly, even though ancient texts generally lacked accents anyway.
	There are 7 Hebrew nouns that NU prints without accent. Three of them only occur in the unaccented form and have no inconsistency.
	ELI occurs in both accented and unaccented form, but with different meanings and so from different lexemes. TALIQA and RABBOUNI also occur
	with and without accents, but this inconsistency does not occur in the lemma parsing and does not cause the dilemma under consideration.
	GOLGOQA is the only lemma form that has this editor-chosen irregularity.
	
			
	', 5);

INSERT INTO [stdm] ([STDM], [DESCR], [COMMENT], [ROWORD]) VALUES (N'x', N'inflections that are not-standard and do not occur in the original NT           ', NULL, 6);

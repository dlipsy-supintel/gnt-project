INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'inflection     ', N'contextual', N'word      ', N'wordu     ', N'kwaccpos=ASC(SUBSTR(wprofil,2,1))-64', N'chrtran(LEFT(wprofil,1),''013568'','' AC AC'') 
But if gcvers5.grave=G, then the accent is grave. This info was derived from gcvers2.dbf, because later developments had already "standardized the grave (except TIS), to accute (oxytone).', N'ASC(SUBSTR(wprofil,5,1))-64          ', N'breather=R for LEFT(wprofil,1)$''568''
breather=S for LEFT(wprofil,1)$''023''
except 0 with nobreather=N has no breather for ABBA
The breather position is the first vowel (or R), unless the word starts with a diphthong.', N'byte 3 of gcvers5.orig', N'accent type 2 is always accute (for the contextual inflection) because it is a throwback from the enclitic.
', N'ASC(SUBSTR(wprofil,3,1))-64 && position of the iota subscript
', N'ASC(SUBSTR(wprofil,4,1))-64 && position of the iota subscript 2
', N'upper     ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'inflection     ', N'standard  ', N'iword2    ', N'iwordu    ', N'the standardized infleciton accent position is the same as the contextual accent position if iptr=recnum.
kwaccpos=ASC(SUBSTR(wprofil,2,1))-64
But if iptr<>recnum then the accent  position is determined by wprofil of the iptr.
', N'the standardized inflection accent is the same as the contextual accent if iptr=recnum.
chrtran(LEFT(wprofil,1),''013568'','' AC AC'')
the standardized inflection breather is the same as the contextual breather if iptr=recnum.
But if iptr<>recnum then the accent is determined by wprofil of the iptr.
Note that although indefinite TI\S has the grave conventionally, in DR morphology it bears no accent, like all enclitics.
So there is no grave in the standard inflection.

', N'ASC(SUBSTR(wprofil,5,1))-64          ', N'the standardized inflection breather is the same as the contextual breather if iptr=recnum.
breather=R for LEFT(wprofil,1)$''568''
breather=S for LEFT(wprofil,1)$''023''
except 0 with nobreather=N has no breather for ABBA
But if iptr<>recnum then the breather is determined by wprofil/nobreather of the iptr.
The breather position is the first vowel (or R), unless the word starts with a diphthong.
', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'ASC(SUBSTR(wprofil,3,1))-64 && position of the iota subscript
', N'kwiotasub2=ASC(SUBSTR(wprofil,4,1))-64 && position of the iota subscript 2
', N'upper     ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'lexeme         ', N'semantic  ', N'lemprofil ', N'lemu      ', N'position 22 of lemprofil', N'position 21 of lemprofil', N'dieresis are indiated in lemprofil by lower case u/i (Other letters are upper case except lower ase a/w/j, which stand for iota subscript)
', N'breather=R for LEFT(lemprofil,21,1)$''568''
breather=S for LEFT(lemprofil,21,1)''0123''
except 0 with nobreather=N has no breather for ABBA
The breather position is the first vowel (or R), unless the word starts with a diphthong.', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'iota subscripts are indiated in lemprofil by lower case a/j/w (Other letters are upper case except lower ase i/u, which stand for dieresis)
', N'lexemes and semplexes do not have iotasub 2', N'upper     ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'lexeme         ', N'declension', N'declhdwd  ', N'declhdwdu ', N'byte 2, declacc', N'byte 1 declacc', N'lower case i/u', N'byte 1, declacc', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'lower case a/j/w', N'lexemes and semplexes do not have iotasub 2', N'upper     ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'lexeme         ', N'simplex   ', N'dproto    ', N'dprotou   ', N'byte 2, lxacc', N'byte 1, dacc', N'lower case i/u', N'byte 1, dacc', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'lower case a/j/w', N'lexemes and semplexes do not have iotasub 2', N'upper     ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'lexeme         ', N'simplex   ', N'lxproto   ', N'lxprotou  ', N'byte 2, lxacc', N'byte 1, lxacc', N'lower case i/u', N'byte 1, lxacc', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'lower case a/j/w', N'lexemes and semplexes do not have iotasub 2', N'upper     ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'simplex        ', N'          ', N'dproto    ', N'dprotou   ', N'byte 2, dacc', N'byte 1, dacc', N'lower case i/u', N'byte 1, dacc', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'lower case a/j/w', N'lexemes and semplexes do not have iotasub 2', N'lxupper   ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'simplex        ', N'          ', N'lxproto   ', N'lxprotou  ', N'byte 2, lxacc', N'byte 1, lxacc', N'lower case i/u', N'byte 1, lxacc', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'There is no accent2 for the standard infleciton or any lemma except the contextual inflection', N'lower case a/j/w', N'lexemes and semplexes do not have iotasub 2', N'lxupper   ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'simplex        ', N'          ', N'ppproto   ', N'ppprotou  ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'-         ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'lexeme         ', N'conjugatio', N'pparthdwd ', N'pparthdwu ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'-         ');

INSERT INTO [asciimorph] ([LEMMATYPE], [LEMMATYP2], [ASCIIWORD], [UTF8WORD], [ACCPOS1], [ACCTYP1], [DIERESIS1], [BREETHER], [ACCPOS2], [ACCTYP2], [IOTASUB1], [IOTASUB2], [UPPER]) VALUES (N'lexeme         ', N'simplex   ', N'ppproto   ', N'ppprotou  ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, N'          ');

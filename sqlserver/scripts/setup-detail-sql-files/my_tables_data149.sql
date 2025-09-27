INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'r', N'regular form of contract lemma points to standard form with contract vowel      ', 160, 0, N'R', N'R', N'SELECT d.stdm,c.* from nstword a,gnt b,parsedinfl c,nstreas d WHERE a.nstreas=d.nstreas AND a.nstword=b.ntword AND a.stword=b.stword AND a.nstword=c.mword AND b.pars7=c.pars7 AND b.sslemma=c.sslemma AND a.nstreas=''Y''
*nstreas=Y are the contracted first person sgl of contract verbs. They are nonstandard because the lexicon lemma with the explicit (uncontracted) vowel is standard.
*they are regular but not standard and not seconds for trunk, aug, cjug.
', 1);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'Z', N'regular second-trunk                                                            ', 23, 0, N'2', N' ', N'SELECT d.stdm,c.* from nstword a,gnt b,parsedinfl c,nstreas d WHERE a.nstreas=d.nstreas AND a.nstword=b.ntword AND a.stword=b.stword AND a.nstword=c.mword AND b.pars7=c.pars7 AND b.sslemma=c.sslemma AND a.nstreas=''Z'' AND EMPTY(secjug+secptrunk+secaug)
*nstreas=Z are all stdm=R and are all seconds and have a standard inflection for the mlexeme-pars7 that is more standard, but  are not contextual or irregular.

', 2);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'G', N'grave on oxytone followed by non-punctuation or enclitic                        ', 35273, 77, N'C', N' ', N'SELECT * from nstword where SUBSTR(nstword,21,1)$''27'' AND NOT ''G''$nstreas+nstreas2 AND NOT nstreas in (SELECT b.nstreas FROM stdm a,nstreas b WHERE a.stdm=b.stdm AND a.roword>=3)', 3);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'c', N'conventional standard form of the enclitic word                                 ', 3802, 8, N'C', N' ', NULL, 4);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'U', N'editorial upper case for paragraph start or quote (not lexical as in proper noun', 1970, 4, N'C', N' ', N'SELECT * from nstword WHERE ''U''$nstreas+nstreas2 AND NOT (SUBSTR(nstword,23)=''U'' AND SUBSTR(stword,23)<>''U'')', 5);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'E', N'elision (contextual inflection has the elision mark at the end) (unparsed)      ', 1206, 3, N'C', N' ', N'SELECT * from nstword where SUBSTR(nstword,25,1)>'' '' AND NOT ''E''$nstreas+nstreas2', 6);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'V', N'regular synatctic vowel variant EX of EK or OUK/OUC of OU                       ', 1153, 3, N'C', N' ', N'SELECT * from nstword WHERE nstreas=''V'' AND NOT LEFT(nstword,4)$''EX  ,OUK ,OUC ''', 7);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'2', N'second accent (enclitic throwback)                                              ', 1080, 2, N'C', N' ', N'SELECT * from nstword where SUBSTR(nstword,24,1)>'' '' AND NOT ''2''$nstreas+nstreas2', 8);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'L', N'clitic with throwback accent from following enclitic, or nonenclitic variariant ', 431, 1, N'C', N' ', NULL, 9);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'B', N'recessive (nonenclitic) ESTIN                                                   ', 156, 0, N'C', N' ', N'SELECT * from nstword WHERE nstword=''ESTIN               1A'' AND nstreas<>''B''

the B debate.
I am hung up on the stdm=B for recessive ESTIN
Why did I put it there, all alone? I am sure there was a good reason, but I wrote absolutely nothing down about it. No entry in codes with the rest, nothing in syntprojlog, nothing.
nstreas-stdm is definitely not contextual (stdm=C)
It is not regular or standard (stdm=S2R)
It is not an irregularity stdm=I
That is the answer. It does not fit any of the 5 nonstandard definitions.
The closest one is I (nstreas=W is uninflected variant) or nstreas=u, unaccented variant)
But those are random whereas B is intentional, but not entirely contextual, although it is nearly contextual.
What would it hurt if I called it contextual?
I looked back to 22Oct12 and saw that I had coded B with stdm=M (minor irregularity, a category I have since eliminated). So it is half way between stdm=I and C.
I will overcome my qualms and call it C, even though that is not precise because it is nearly contextual and the main thing is that it is nonstandard. Why not call it 2 (a regular second conjugation)?
Well that is a complete violation of the definition secjug-secptrunk-secaug.
No one thinks of it as irregular. I am stuck with C, although C means contextually DETERMINED.
Well, recessive ESTIN is 95% contextually determined. That will have to be good enough.
', 10);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'C', N'first crasis word (KAI) followed by no space (unparsed)                         ', 143, 0, N'C', N' ', N'SELECT * from nstword where SUBSTR(nstword,26,1)=''C'' AND NOT ''C''$nstreas+nstreas2', 11);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'D', N'second crasis word (with contracted first vowel and smooth breather)            ', 130, 0, N'C', N' ', N'SELECT * from nstword where SUBSTR(nstword,26,1)=''D'' AND NOT ''D''$nstreas+nstreas2', 12);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'K', N'first crasis word TO/TOUTO inflected                                            ', 21, 0, N'C', N'K', NULL, 13);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'J', N'contextual variant of a regular form of a contract lemma                        ', 17, 0, N'C', N'J', NULL, 14);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'N', N'missing the movable NU before a vowel                                           ', 48, 0, N'I', N'N', N'SELECT * from nstword WHERE ''N''$nstreas+nstreas2 AND stword<>ALLTRIM(LEFT(nstword,20))+''N'' AND NOT nstword=''ISASI''', 15);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'e', N'conventional termination exception                                              ', 29, 0, N'I', N'e', NULL, 16);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'O', N'termin belongs to different conjugation/declension                              ', 19, 0, N'I', N'O', NULL, 17);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'I', N'unique termination (with recognizable parsing like OSAN)                        ', 14, NULL, N'I', N' ', NULL, 18);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'P', N'irregular adjective termination (and back) contraction                          ', 13, 0, N'I', N'P', NULL, 19);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'Q', N'irregular trunk contraction                                                     ', 9, 0, N'I', N' ', NULL, 20);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'a', N'double augment                                                                  ', 4, 0, N'I', N' ', NULL, 21);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N't', N'feminine termination on unparsed Hebrew place lemma (GOLGOQA/LUDDA/BJQSAiDA)    ', 4, 0, N'I', N't', N'SELECT * from nstword WHERE nstreas=''T'' AND NOT (LEFT(nstword,20)<>LEFT(stword,20) AND nstword in (sele mword FROM parsedinfl WHERE decl=''IA''))', 22);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'p', N'irregular noun-verb termination (and back) contraction                          ', 3, 0, N'I', N'p', NULL, 23);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'S', N'movable sigma variant (unparsed)                                                ', 3, 0, N'I', N' ', N'SELECT * from nstword WHERE nstreas=''S'' AND NOT (stword in (sele lemma FROM lexeme WHERE lxclass$''MB'') AND (nstword=ALLTRIM(LEFT(stword,20))+''S'' OR stword=ALLTRIM(LEFT(nstword,20))+''S''))', 24);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'f', N'a femine form of a 222 adjective                                                ', 2, 0, N'I', N'f', NULL, 25);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'u', N'unaccented variant of an accented lexeme                                        ', 2, 0, N'I', N' ', N'SELECT * from nstword WHERE nstreas=''u'' AND NOT SUBSTR(nstword,21,1)=''9''', 26);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'F', N'Eta femine form of a 222 adjective                                              ', 2, 0, N'I', N'F', NULL, 27);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'i', N'Nestle-Aland elevated iota subscript with upper case Eta, for upper j           ', 1, 0, N'I', N' ', N'SELECT * from nstword WHERE ''i''$nstreas AND NOT ''JI''$nstword', 28);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'H', N'unexplained rough breather                                                      ', 1, 0, N'I', N' ', N'SELECT * from nstword WHERE nstreas=''H'' AND NOT ( SUBSTR(nstword,21,1)$''5678'' AND SUBSTR(stword,21,1)$''0123'')', 29);

INSERT INTO [nstreas] ([NSTREAS], [DESCR], [CNT], [PCT], [STDM], [TERMEXCEP], [COMMENT], [ROWORD]) VALUES (N'W', N'uninlected variant of inflected noun                                            ', 1, 0, N'I', N'W', NULL, 30);

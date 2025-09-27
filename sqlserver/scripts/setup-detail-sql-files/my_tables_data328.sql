INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'0', N'smoothe breather on initial vowel/diphthong but none on consonant,  no accent   ', N'The diacrit6 section of the standard inflection may also be viewed in the table diacrit6.dbf.
The positions of the diacritical marks and case in the inflection occur on all uniform 26-byte format ASCII columns of inflections:
mword
cword
stword
sslemma
lemma
mslemma
mlemma
vslemma
ppslemma
pplemma
ptcslemma
ptclemma

The separate column (diacrit6 also exists in diacrit6.dbf, a table of all possible combinations and their expanded attributes as in infl.dbf)
Note that in addition to the 6 attributes in diacrit6 (breather, first/second accent, case, crasis, elision)
two other inflection attributes (dieresis and elision) occur in the body of the inflection (first 20 bytes) as lower case i/u and a/j/w respectively.

Note that the last 3 bytes (2nd accent, crasis, elision) and the grave only appear in contextual inflections, not standardized ones.

');

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'1', N'smoothe breather on initial vowel/diphthong but none on consonant, accute       ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'2', N'smoothe breather on initial vowel/diphthong but none on consonant, grave        ', N'grave may only occur on contextual occurrence: cword or mword with stnst=N.');

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'3', N'smoothe breather on initial vowel/diphthong but none on consonant, circumflex   ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'5', N'rough breather on initial vowel/diphthong/R but none on consonant,  no accent   ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'6', N'rough breather on initial vowel/diphthong/R but none on consonant,  accute      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'7', N'rough breather on initial vowel/diphthong/R but none on consonant,  grave       ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'8', N'rough breather on initial vowel/diphthong/R but none on consonant,  circumflex  ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'breather_1st_accent      ', 21, N'9', N'no breather and  no accent                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'first_accent_position    ', 22, N'R', N'R stands for range of letter positions from A=1 to N=14                         ', N'if breather_1st_accent = 0/5/9 then first_accent_position is empty.
Otherwise first_accent_position must be A-N.
');

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'upper_case               ', 23, N'U', N'upper case                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'upper_case               ', 23, N' ', N'lower case                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'second_accent_position   ', 24, N'R', N'R stands for range of letter positions from A=1 to N=14 of 2nd accent (accute)  ', N'Trace Gramcord accent changes directly from the original gc.dbf through gcvers5.dbf to the final parsedinfl.dbf, bypassing intermediates like gcvers3.orig;
6Apr11

SELECT b.seq,b.verse,a.accupos2,SUBSTR(c.mword,24,1) from gc a,gcvers5 b,parsedinfl c WHERE a.seq=b.seq  and b.cword=c.mword AND b.pars7=c.pars7 AND b.sslemma=c.sslemma AND c.stnst=''N'' AND a.accupos2<>SUBSTR(c.mword,24,1)
At this time 6Apr11, there are only three second accent changes, two in JN 7:29, both confirmed by examining NA.
HB 4: 6 puts the enclitic throwback on the proparoxytone APOLEIPETAI   before enclitic TINAS.

At one point, I thought that any proparoxytine followed by an enclitic need a enclitic (second) throwback accent (two accents on one word). On this basis I identified APOLEIPETAI in HB 4: 6 as missing the secondary accent. However, then I realized that the enclitic accent was on the dissyllabic enclitic itself and could not be in both places. This is the only place in the NT where a dissyllabic enclitic follows a proparoxytone. 
SELECT x.mword,b.cword,a.* from gcvers5 a,gcvers5 b,infl x, parsedinfl y WHERE a.recnum+1=b.recnum;
	AND a.cword=x.mword and x.cacctyp=''3'';
	AND b.cword=y.mword AND b.pars7=y.pars7 AND b.sslemma=y.sslemma AND y.stnst=''N'';
	and b.clitic=''E''
Then I realized that this check was mistaken and there are 300 such cases, all with the enclitic throw back accent.
So I am quite sure NU had an error here although they seldom do. See sqlnum=873.

');

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'crasis                   ', 25, N'C', N'the first word (T=TO or K=KAI) of a two-word crasis pair, no trailing space     ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'crasis                   ', 25, N'D', N'the 2nd word of the crasis pair, whose initial vowel contracts to ou or A       ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'MWORD                         ', N'elision                  ', 26, N'R', N'Range of positions (1 posion after the end of the inflection) for elision mark  ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'tens                     ', 1, N'P', N'present                                                                         ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'tens                     ', 1, N'I', N'inperfect                                                                       ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'tens                     ', 1, N'F', N'future                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'tens                     ', 1, N'A', N'aorist                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'tens                     ', 1, N'R', N'perfect                                                                         ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'tens                     ', 1, N'L', N'pluperfect                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'voic                     ', 2, N'A', N'active                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'voic                     ', 2, N'M', N'middle                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'voic                     ', 2, N'P', N'passive                                                                         ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'mood                     ', 3, N'I', N'indicative                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'mood                     ', 3, N'S', N'subjunctive                                                                     ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'mood                     ', 3, N'O', N'optative                                                                        ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'mood                     ', 3, N'M', N'imperative                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'mood                     ', 3, N'N', N'infinitive                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'mood                     ', 3, N'P', N'participle                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'pers                     ', 4, N'1', N'first                                                                           ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'pers                     ', 4, N'2', N'second                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'pers                     ', 4, N'3', N'third                                                                           ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'numb                     ', 5, N'S', N'singular                                                                        ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'numb                     ', 5, N'P', N'plural                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'gend                     ', 6, N'M', N'masculine                                                                       ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'gend                     ', 6, N'F', N'feminine                                                                        ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'gend                     ', 6, N'N', N'neuter                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'case                     ', 7, N'N', N'nominative                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'case                     ', 7, N'G', N'genitive                                                                        ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'case                     ', 7, N'D', N'dative                                                                          ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'case                     ', 7, N'A', N'accusative                                                                      ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'PARS7                         ', N'case                     ', 7, N'V', N'vocative                                                                        ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'sslemma                  ', 1, N'1', N'ssmpl.sslemma                                                                   ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'lemma                    ', 2, N'2', N'lexeme.lemma                                                                    ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'mslemma                  ', 3, N'3', N'msmpl.mslemma                                                                   ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'mlemma                   ', 4, N'4', N'mlexeme.mlemma                                                                  ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'ppslemma                 ', 5, N'5', N'ppsmpl.ppslemma                                                                 ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'pplemma                  ', 6, N'6', N'ppsublexeme.ppslemma                                                            ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'ptcslemma                ', 7, N'7', N'ptcsmpl.ptcslemma                                                               ', NULL);

INSERT INTO [byteval] ([COLNAM], [ATTRNAM], [BYTEPOS], [ATTRCODE], [DESCR], [COMMENT]) VALUES (N'LEMMAID                       ', N'ptclemma                 ', 8, N'8', N'ptcsublexeme.ptclemma                                                           ', NULL);

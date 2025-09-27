INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'1', N'all cells of this gntcolnam are empty iif periodcmpl is empty                   ', N'A cell with a nonempty value in a table is a particular row (e.g. identified by gnt.period=x) and column (e.g., identified by colnam=IS)
This is a perfunctory validation because all colnam.columns with gntscope=1 in GNT rows with gnt.periodcmpl=P are autopopulated by syntxsql2.prg
SELECT c.gntscope,c.longname,f.autopopula FROM colnam c,fcolnam f WHERE c.colnam=f.colnam AND c.gntscope=''1''

We have already assertained that all gnt.periodcmpl per gnt.period are either P or blank.
', 1, 5, NULL, N'periodcmpl=''P''', N'periodcmpl=''P''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'2', N'col nonempty on completed words                                                 ', N'This scope validation is redundant since its population is autopoulated
SELECT c.gntscope,c.longname,f.filnam,f.colnam,f.autopopula FROM colnam c,fcolnam f WHERE c.colnam=f.colnam AND c.gntscope=''2'' AND f.filnam=''G''
', 2, 5, NULL, N'periodcmpl=''P'' AND class>'' ''', N'periodcmpl=''P'' AND class>'' ''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'b', N'this colnam is part of a dualfkey with gnt as child and is validated by dualfkey', NULL, 3, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'4', N'col nonempty iif syntagma head (gntnum in (sele hdptr from gnt))                ', N'This scope validation is redundant since its population is autopoulated
SELECT c.gntscope,c.longname,f.filnam,f.colnam,f.autopopula FROM colnam c,fcolnam f WHERE c.colnam=f.colnam AND c.gntscope=''4'' AND f.filnam=''G''
', 4, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'5', N'col nonempty iif class>'' '' (all words)                                          ', NULL, 5, 12, NULL, N'class>'' ''', N'class>'' ''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'6', N'col nonempty iif not empty(ellipsis)                                            ', NULL, 6, 3, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'7', N'col ellips nonempty iif gntnum>=200000 and gntnum<400000                        ', NULL, 7, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'8', N'col nonempty iif dependent (hdptr>0) and completed (periodcmpl=P)               ', NULL, 8, 5, NULL, N'hdptr>0 and periodcmpl=''P''', N'hdptr>0 and periodcmpl=''P''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'C', N'rcase>'' ''                                                                       ', N'gntscope=C for caseder and casedernum.
caseder is mainly taken from report.rcase (in casedernum=2), and report must be nonempty
The followin reports are all rcase>'' '' but also scattered other reports.
SELECT * FROM report WHERE (dfunc$''JS'' OR grel$''BSUBS,CIR  ,GNABS,BART '' ) AND EMPTY(rcase)
2 thirds of words with report have rcase.
', 9, 1, NULL, N'report in (SELECT report FROM report WHERE rcase>'' '')', N'report in (SELECT report FROM report WHERE rcase>'' '')', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'D', N'conditional discourse on completed*                                             ', NULL, 10, 5, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'E', N'address on all original (nonelliptical) words*                                  ', NULL, 11, 2, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'F', N'col nonempty iif completed finite verb                                          ', NULL, 12, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'a', N'absolute syntactical on all report                                              ', NULL, 13, 14, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'H', N'absolute syntactical on all dependent (hdptr>0)                                 ', NULL, 14, 6, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'M', N'mclauftyp coded if clauftyp=M or fragment=DI                                    ', NULL, 15, 4, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'O', N'operational colnam with no scope edits. skip*                                   ', N'colnam.gntscope=O (undefined=no formulaic syntactical and morpholoical conditions for the population of potentially attributed occurrences)
	 is unfortunately the most common gntscope for valid value attributes of GNT, for example art.
The natural scope of art is dfunc=S, and all substantival dependent function occurrences are either articular or potentially articular but actually anarthrous.
However, additionally, second article attributives are also articular phrases (similar to appositives but case-accordant).
And Greeks often use nouns and personal pronouns (substantive) adverbially so that the dfunc of the inherently substantival phrase is adverbial
	as it undergoes conversion (the actual dfunc departs from the default dfunc of the lexical class).
The Greeks even go further. They slap an article on an adverb but use the articular phrase adverbially, as if the phrase undergoes a double conversion
	from adverbial to substantival and back to adverbial again.
This idiomatic habit makes it impossible to predict the scope of occurrences that are potentially articular (as opposed to the phrases that are actually articular)
	and hense to identify the scope of anarthrous phrases (as opposed to the actually anarthrous, which is every phrase with no proximal or distal article)
A sensible definition of anarthrous phrase is any substantival phrase without a proximal or distal article, including phrases with the third position articular modifier. (about 2 thirds of the substantival phrases). Certainly conjunctive or independent words or phrases are never articular. 
This definition of anarthrous preserves the relative proportions of articular-anarthrous at 2 thirds)
The alternateve literal definition of anarthrous as all phrases without the proximal or distal article severely distorts the proportions of articular/anarthrous.
SELECT art,dfunc,COUNT(*) FROM gnt WHERE (dfunc=''S'' OR art>'' '') AND periodcmpl=''P'' GROUP BY art,dfunc
SELECT dfunc,SUM(IIF(art$''A2a'',1,0)) as artcnt,COUNT(*) FROM gnt WHERE periodcmpl=''P'' AND class>'' '' GROUP BY dfunc
*Note that attributive and adverbial articular phrases augment the default substantival articular phrases by a significant 8.5%
', 16, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'R', N'conditional reference on all words*                                             ', N'These words are not edited for emptyval by gntscope because they are edited by the 3 referencing system programs.
Half of them are autopopulated by AUTOOSRCPTR or REFCLASS', 17, 17, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'S', N'semfunc>'' '' in repsemfunc                                                       ', NULL, 18, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'U', N'undeveloped empty attribute                                                     ', NULL, 19, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'V', N'col nonempty iif completed verb                                                 ', NULL, 20, 2, NULL, N'periodcmpl=''P'' and lxclass=''V''', N'periodcmpl=''P'' and lxclass=''V''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'X', N'no syntactical scope. the necessary scope is a very small portion of the suffici', N'9Jun20
I have started a new project fcolnam.emptyname for the label of each of the empty rows in gnt for fcolnam.emptyval=E for filnam=GNTNUM.
Since is will make all the empty columns in gnt have a valid value, it will offload some of the pressure to supply the valid values for all of the columns.
By including blanks as valid values in all of these columns of GNT, splits the valid value validation into 2 areas
	1. the valid values of the nonblank values against vvsourcfil/codes/logical or vvtype=N for nonreusable.
	2. which rows may/must have blanks (scope)
It gets rid of the confusion over whether the blanks are valid values.

Probably it should be extended to all blanks, but there are a thousand more of them now unlabeled, about a third.

The 163 attributes (columns) of GNT (fcolnam.filnam=GNT) are not fully defined until their scope is defined.
Since some GNT rows are merely punctuation rows, only 14 of the columns are valid for all the rows  (fcolnam.emptyval=N). 
An additional 12 columns/attributes are valid for all word rows (with class>'' '') (gntscope=5).
The remaining 127 columns identify only some subset of GNT.dbf, but numerous different subsets.
For some columns, empty() (0 or blank) is a null value, meaning that the attribute does not apply to this subset,
Sometimes empty() means out of scope, and other times it merely means a subset of the words without that value.
For punctuation rows of GNT, empty(case) means that the attribute does not apply to this subset.
For word rows of GNT.dbf, empty(case) means that this class is nondeclensional (8 of the 14 classes are nondeclensional). 
So here empty is a meaningful valid value of word (nondeclensional), unlike in the punctuation rows.



Scope is a normalization subset of the GNT rows that has the particular column/attribute (for which a value is appropriate).
GNT is a non-third detree normalized table has many different scopes or valid subsets depending on attribute subsets.
Sometimes several attributes/columns belong to the same scope and sometimes only one column belongs to a particular scope.
Each attribute/column/scope has two scopes, an upper (necessary) and a lower (sufficient) bound (brackets)
Sometimes the sufficient (required) scope is the same as the necessary (licensed) scope (i.e. the condition is if and only if) 
	but sometimes the two scopes are different.
If the two scopes are too far apart, it is meaningless.
If the ratio of the two scopes is too large, the scopes are meaningless and the attribute is without meaningful objective syntactical scope. (gntscope=X)
Hopefully the two scopes may be identified objectively by a set of other attributes besides the scope column itself.

Take the example of gnt.eptr.
Half of the classes have some eptr>0 and half don''t. So class could serve as a poor lower upper bound.
But the ratio of eptr>0 to the upper bound is less than 1% and so this would qualify as gntscope=X.
A few eptr>0 are non-declensional, but their default grammatical role default case exists, so they may be considered to be default declensional by caseder.
However this proposed upper bound (necessary condition) suffers from the same low density defect as class and disqualifies it as a scope candidate.
There might be some better necessary condition that comes closer to predicting the subset population but I can''t think of what it would be.
So the GNT attribute is classified as unscopable with gntscope=X.


', 21, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'Y', N'uk1hlrs is coded if report+head.lemma in hlemrepsem                             ', NULL, 22, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'a', N'scope of longbrac                                                               ', N'I checked this with colnam.gntscope=a
I checked that code in vvscope and it is missing.
At this point in time, even though the code is used once, it is worthless as a scope validation, inoperative.
Basically the only possible validation is against GC, but that only needs to be done once, maybe similar to seq.
coded on GNT.LONGBRAC', 23, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'b', N'word with marker needs mfptr>0                                                  ', NULL, 24, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'e', N'absolute syntax on all words except enclitic and transform*                     ', NULL, 25, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'f', N'fragment                                                                        ', NULL, 26, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'g', N'casegov                                                                         ', NULL, 27, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'h', N'syntactical within dependent                                                    ', NULL, 28, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'm', N'conditional morphological*                                                      ', NULL, 29, 12, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'p', N'words with dependent with acfpair=OP*                                           ', NULL, 30, 1, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'v', N'col nonempty iif verb                                                           ', NULL, 31, 4, NULL, N'lxclass=''V''', N'lxclass=''V''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'w', N'nhcfunc is a component of hcfuncset                                             ', NULL, 32, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'x', N'uk1lrs is coded iif report+lemma in lemrepsem                                   ', NULL, 33, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'y', N'uk1hlrs is coded iif report+head.lemma in hlemrepsem                            ', NULL, 34, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'z', N'uk1ppla is coded for all lexeme with predpos=P and report>'' ''                   ', NULL, 35, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'c', N'conjunctive                                                                     ', NULL, NULL, NULL, NULL, N'dfunc=''C''', N'dfunc=''C''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'd', N'colnam ART                                                                      ', N'SELECT a.art,* FROM gnt a WHERE a.art>'' '' AND NOT a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b ;
	WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'');
	AND NOT a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'');
 	AND NOT a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J'' ;
	AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'')
	
There are 3 gnt.art=Aa23 conditions
1	the article is on the head or distal and in corresp
2	the article is proximally on the head whether the head via hdptr even if the head lacks report and is not in corresp
3.	the trailing attributive or distal trailing attributive is on the head (corresp subgntnum and has dependent with report=ART2

*Union equivalent of sql1
SELECT a.gntnum FROM gnt a WHERE a.art>'' '' AND NOT a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b ;
	WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'');
	UNION  SELECT a.gntnum from gnt a where a.art>'' '' AND NOT a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'');
 	UNION  SELECT a.gntnum from gnt a where a.art>'' '' AND NOT a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J'' ;
	AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'')

*union negative of sql1
SELECT a.gntnum FROM gnt a WHERE a.art='' '' AND a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b ;
	WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'');
	UNION  SELECT a.gntnum from gnt a where a.art='' '' AND a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'');
 	UNION  SELECT a.gntnum from gnt a where a.art='' '' AND a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J'' ;
	AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'') into cursor temp2
*0
*unsegmented union negative of sql1=sql2
SELECT a.gntnum FROM gnt a WHERE a.art='' '' AND a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'') UNION  SELECT a.gntnum from gnt a where a.art='' '' AND a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'') UNION  SELECT a.gntnum from gnt a where a.art='' '' AND a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J''  AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'') into cursor temp2

*The attempt to put this long string into a variable fails (no reason given) but it is obvious that the asignment to variable statement has exceeded some limit.
*I tried the OR version of the positive AND NOT and that also failed in the temp413 execution. I am stymied.
*And the catch is that this variable colnam ART is autopopulated by syntxsql1.prg anyway and does not actually need the gntscope validation check.
*I think that the next step is to go to the program execution alternative of executing 
x="SELECT a.gntnum FROM gnt a WHERE a.art='' '' AND a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'') UNION  SELECT a.gntnum from gnt a where a.art='' '' AND a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'') UNION  SELECT a.gntnum from gnt a where a.art='' '' AND a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J''  AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'') into cursor temp2"
', NULL, NULL, NULL, N'SELECT a.art,* FROM gnt a WHERE a.art>'' '' AND NOT a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'') AND NOT a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'') AND NOT a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J'' AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'') into cursor temp1', N'SELECT a.art,* FROM gnt a WHERE a.art='' '' AND (a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b WHERE b.gntnum=c.subgntnum AND b.class=''A'' AND b.dfunc=''J'') OR a.gntnum in (SELECT b.hdptr FROM gnt b WHERE b.class=''A'' AND b.dfunc=''J'') OR a.gntnum in (SELECT c.gntnum FROM corresp c,gnt b,gnt d WHERE d.gntnum=c.subgntnum AND d.dfunc=''J'' AND d.gntnum=b.hdptr AND b.class=''A'' AND b.report=''ART2'')) into cursor temp2', True);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'3', N'the gnt colnam lacks emptyval edit but is part of a multicol dualfkey           ', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'G', N'dfunc>'' ''                                                                       ', NULL, NULL, NULL, NULL, N'report>'' ''', N'report>'' ''', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'i', N'gnt.gend>'' ''                                                                    ', NULL, 36, NULL, NULL, N'gend>'' '' ', N'gend>'' '' ', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'j', N'gnt.numb>'' ''                                                                    ', NULL, NULL, NULL, NULL, N'numb>'' '' ', N'numb>'' '' ', NULL);

INSERT INTO [gntscope] ([GNTSCOPE], [DESCR], [COMMENT], [ROWORD], [CNT], [PCT], [GNTSCOSQL1], [GNTSCOSQL2], [NOBUILD]) VALUES (N'k', N'refadv                                                                          ', N'see sqlnum=508, 1077, 2023', NULL, NULL, NULL, N'sele r.refadvsw,a.* from gnt a,report r where a.report=r.report AND r.refadvsw<''1''  AND a.refadv>0 AND a.hdptr>0 into cursor temp1', N'sele a.* from gnt a,report r,lexeme l where a.lemma=l.lemma and a.lexart=l.lexart and a.report=r.report AND(r.refadvsw=''1'' or l.refadvsw=''1'') AND a.refadv=0 AND a.hdptr>0 into cursor temp2', True);

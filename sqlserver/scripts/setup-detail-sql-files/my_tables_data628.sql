INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (51, 71236, N'Although oxytone FJSIN may be enclitic, they are made oxytone by context. However, these four oxytone enclitic do not have any contextual rule to cause them to become oxytone, or any other kind of rule. There are plenty of other FJSIN followed by punctuation (even by colon) that are accentless.  There is no particular reason to support emphasis, the catch-all explanation for unaccountable accents. The Patriarchal and TR follows the normal rules and does not accent them.
GNTGC had two choices: 1.) to code these four as nonenclitic (like oxytone ESTE), or 2.) to code FJSIN as an always-enclitic NT inflection and make these four accent exceptions. GNTGC chose the always enclitic (like the majority of enclitics) and not variable (even though it has four irregularities).

');

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (51, 81252, NULL);

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (51, 89679, NULL);

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (51, 90705, NULL);

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (1, 98410, N'run accrul.prg and temp124 to get tempdbf1e.dbf

SELECT ntword,clitic,cliticx,accrul,accrul2,periodcmpl,predtyp2,accent,count(*),MIN(gntnum),MAX(gntnum) from tempdbf1e WHERE periodcmpl=1 and lemma=''EIMI '' AND pars7=''PAI3S'' GROUP BY ntword,clitic,cliticx,accrul,accrul2,periodcmpl,predtyp2,accent
');

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (50, 100553, N'RM13: 1
All nonenclitic instances are licensed by one of five accrul 101,102,103,104,105.
There is no case of an emphatic nonenclitic ESTIN. This verse is certainly not one. 
There is no real room for deviating from the objective standards.
NU treats this as an exist verb (even though it has a conditional clause as its predicate)
because perhaps it could be translated as exists.
However, the actual ESTIN is not predicateless.
And more important, its meaning is not predicateless.
It has a positive meaning that all authority is under God, hardly predicateless.
It appears to be an NU deviation from the objective standard and the Patriarchal and TR do not agree with this mistake.
An author like Carson allows the editors latitude to make some kind of judgment call, but subjectivity is postmodern.
It is a cover for inconsistency and arbitrariness.
The Bible tests by public criteria and holds the tested accountable.  
Subjectivity belongs to eating preferences, and objectivity belongs to analysis.
Don''t tacitly enable subjectivity in syntax as if it were erudite and too deep to explain and mysterious. 
At least confine it with appropriate labels.  Adhere to transparency.
Semfunc is somewhat useful and somewhat subjective, and is labeled as such.

');

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (52, 118877, N'28Mar13
TR is missing ESTE
According to the TR rules, if this second ESTE had been explicit, it would be accentless after ALLA. These rules are confirmed by Hansen and Quinn. But Smyth gives a different set of rules under which ESTE is oxytone after ALLA. NU is inconsistent, but generally follows the TR rules. There is no particular reason for emphasis here.


It appears that the NU inherited its accents from WH, who took them from the TR. However when WH followed the rule of lexio longior instead of lexio brevior because the Alexandrian text had a word that was elliptical in the Byzantine, they sometimes stuck the absolute inflection in without adjusting the accent contextually. In this case, the extra enclitic ESTE does not mean exist and does not follows OUK or punctuation or paroxytone, and there is no sufficient reason to assign it any accent. It should be removed.
25Mar13
This charge against NU may be going overboard. I have discovered that the TR and Patriarchal do not use enclitic status for the subjective purpose of editor emphasis. That unfortunate eisegetic practice was introduced by the modern Alexandrian editors.  This is probably one of those instances of subjective editor interjection.  The criticism still stands, however, because they should not have introduced such subjectivity into the NT and even if they did the editors do not have a published set of objective enclitic rules that they can be tested on.

');

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (2, 142835, N'Byzantine and TR follow the regular rule of existence.
The NU editors may have thought that WRA was the predicate nominative of an it-cleft.
But Greek does not have an it cleft. WRA is the subject and ESTIN has no predicate (predtyp=13)
So it is EXIST (the last hour IS) ans should be nonencletic (strong).
1J 2:18
SELECT ntword,clitic,cliticx,accrul,accrul2,periodcmpl,predtyp2,accent,count(*),MIN(gntnum),MAX(gntnum) from tempdbf1e WHERE periodcmpl=1 and lemma=''EIMI '' AND pars7=''PAI3S'' GROUP BY ntword,clitic,cliticx,accrul,accrul2,periodcmpl,predtyp2,accent

.
');

INSERT INTO [nuacc_clitirreg] ([NUACIRREG], [GNTNUM], [COMMENT]) VALUES (NULL, 156050, N'Previously NU had the  neuter participle APODIDOUN perispomenon as if it were contract (but it is MI)
Then in the 27th edition they decided that it was oxytone so changed it to oxytone accute according to conjugation,
but accute is a contextual mistake since it does not precede punctuation or enclitic.
Nonclitic oxytone before nonclitic should be grave unless the first word is TI/S or INATI.
');
